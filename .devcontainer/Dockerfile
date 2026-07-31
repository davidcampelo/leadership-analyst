FROM mcr.microsoft.com/devcontainers/base:debian-12

# Tooling required by the egress firewall and by the repository's Markdown and
# link validation checks. Kept intentionally small: this repository is a
# Markdown knowledge base, not an application build.
RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        bubblewrap \
        ca-certificates \
        curl \
        dnsutils \
        ipset \
        iproute2 \
        iptables \
        jq \
        socat \
    && rm -rf /var/lib/apt/lists/*

# The firewall script is owned by root and lives outside the workspace so that
# workspace content, including imported third-party skills, cannot modify the
# sandbox policy that constrains it.
COPY init-firewall.sh /usr/local/bin/init-firewall.sh
RUN chmod 0755 /usr/local/bin/init-firewall.sh \
    && echo 'vscode ALL=(root) NOPASSWD: /usr/local/bin/init-firewall.sh' \
        > /etc/sudoers.d/init-firewall \
    && chmod 0440 /etc/sudoers.d/init-firewall

USER vscode
