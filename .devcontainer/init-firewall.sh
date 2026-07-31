#!/usr/bin/env bash
#
# Applies a default-deny egress policy to the dev container.
#
# Purpose: skills imported from the web are untrusted content. Container
# isolation limits filesystem blast radius; this firewall limits where code or
# tooling running in the container can send data. Only the destinations needed
# for GitHub, Copilot, VS Code and package installation are reachable.
#
# Re-run this script after changing the allowlist or when a provider rotates
# addresses. It resolves domains to addresses at run time, so the resulting
# ipset is a snapshot rather than a permanently accurate record.

set -euo pipefail
IFS=$'\n\t'

if [[ "$(id -u)" -ne 0 ]]; then
    echo "ERROR: must run as root, e.g. sudo init-firewall.sh" >&2
    exit 1
fi

# Destinations reachable from the container. Add entries here deliberately:
# every addition widens the path available for data to leave the sandbox.
ALLOWED_DOMAINS=(
    # GitHub Copilot
    "api.githubcopilot.com"
    "api.individual.githubcopilot.com"
    "api.business.githubcopilot.com"
    "api.enterprise.githubcopilot.com"
    "copilot-proxy.githubusercontent.com"
    "copilot-telemetry.githubusercontent.com"
    "default.exp-tas.com"
    # VS Code server and extensions. Extension assets are served from
    # per-publisher hosts under *.vsassets.io, which cannot be pre-resolved as
    # a wildcard. Only the publishers used by devcontainer.json are listed; add
    # "<publisher>.gallery.vsassets.io" and "<publisher>.gallerycdn.vsassets.io"
    # here and re-run this script if another extension fails to install.
    "update.code.visualstudio.com"
    "marketplace.visualstudio.com"
    "vscode.download.prss.microsoft.com"
    "github.gallery.vsassets.io"
    "github.gallerycdn.vsassets.io"
    "davidanson.gallery.vsassets.io"
    "davidanson.gallerycdn.vsassets.io"
    # Package installation
    "registry.npmjs.org"
    # socat relay targets and backend services. Add relay destinations here.
    # For example, if socat relays to internal services, add their domains:
    # "internal-service.example.com"
    # "backend-api.lab.local"
)

echo "Resetting firewall state..."
iptables -F
iptables -X
iptables -t nat -F
iptables -t nat -X
iptables -t mangle -F
iptables -t mangle -X
ipset destroy allowed-domains 2>/dev/null || true

# DNS and loopback are permitted before the default DROP policy is set,
# otherwise name resolution below could not complete.
iptables -A OUTPUT -p udp --dport 53 -j ACCEPT
iptables -A INPUT -p udp --sport 53 -j ACCEPT
iptables -A OUTPUT -p tcp --dport 53 -j ACCEPT
iptables -A INPUT -p tcp --sport 53 -j ACCEPT
iptables -A OUTPUT -o lo -j ACCEPT
iptables -A INPUT -i lo -j ACCEPT

ipset create allowed-domains hash:net family inet

add_cidr() {
    local cidr="$1"
    if [[ "$cidr" =~ ^[0-9]{1,3}(\.[0-9]{1,3}){3}(/[0-9]{1,2})?$ ]]; then
        ipset add allowed-domains "$cidr" -exist
    fi
}

echo "Adding GitHub service ranges..."
gh_meta="$(curl -fsSL --max-time 20 https://api.github.com/meta || true)"
if [[ -n "$gh_meta" ]]; then
    while read -r cidr; do
        add_cidr "$cidr"
    done < <(echo "$gh_meta" \
        | jq -r '[.web[]?, .api[]?, .git[]?, .packages[]?] | .[] | select(contains(":") | not)')
else
    echo "WARNING: could not fetch api.github.com/meta; GitHub ranges skipped" >&2
fi

echo "Resolving allowlisted domains..."
for domain in "${ALLOWED_DOMAINS[@]}"; do
    ips="$(dig +short A "$domain" | grep -E '^[0-9]+(\.[0-9]+){3}$' || true)"
    if [[ -z "$ips" ]]; then
        echo "WARNING: no IPv4 address resolved for $domain" >&2
        continue
    fi
    while read -r ip; do
        add_cidr "$ip"
    done <<< "$ips"
done

# Allow the host subnet so the VS Code client can reach the server process.
host_ip="$(ip route show default | awk '/default/ {print $3; exit}')"
if [[ -n "${host_ip:-}" ]]; then
    host_network="${host_ip%.*}.0/24"
    echo "Allowing host network $host_network..."
    iptables -A INPUT -s "$host_network" -j ACCEPT
    iptables -A OUTPUT -d "$host_network" -j ACCEPT
fi

iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A OUTPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A OUTPUT -m set --match-set allowed-domains dst -j ACCEPT

iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -P OUTPUT DROP

# Verify the policy actually holds, so a silent failure cannot be mistaken for
# a working sandbox.
echo "Verifying policy..."
if curl -fsS --max-time 5 https://example.com >/dev/null 2>&1; then
    echo "ERROR: reached a blocked destination; egress policy is not effective" >&2
    exit 1
fi
if ! curl -fsS --max-time 15 https://api.github.com/zen >/dev/null 2>&1; then
    echo "ERROR: cannot reach an allowlisted destination; policy is too strict" >&2
    exit 1
fi

echo "Firewall active: default-deny egress with explicit allowlist."
