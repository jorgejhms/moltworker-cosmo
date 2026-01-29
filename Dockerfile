FROM docker.io/cloudflare/sandbox:0.7.0-python

# Install Node.js 22 (required by clawdbot) and rsync (for R2 backup sync)
# The base image has Node 20, we need to replace it with Node 22
# Using direct binary download for reliability
ENV NODE_VERSION=22.13.1
RUN apt-get update && apt-get install -y xz-utils ca-certificates rsync \
    && curl -fsSLk https://nodejs.org/dist/v${NODE_VERSION}/node-v${NODE_VERSION}-linux-x64.tar.xz -o /tmp/node.tar.xz \
    && tar -xJf /tmp/node.tar.xz -C /usr/local --strip-components=1 \
    && rm /tmp/node.tar.xz \
    && node --version \
    && npm --version

# Install Python dependencies for Cosmo skills
# - googleapis: For direct Gmail API access (redinfor-job-scraper)
# - google-auth-oauthlib: For Gmail authentication
RUN pip install --no-cache-dir \
    google-api-python-client==2.154.0 \
    google-auth-httplib2==0.2.0 \
    google-auth-oauthlib==1.2.1

# Install pnpm globally
RUN npm install -g pnpm

# Install moltbot (CLI is still named clawdbot until upstream renames)
# Pin to specific version for reproducible builds
RUN npm install -g clawdbot@2026.1.24-3 \
    && clawdbot --version

# Create moltbot directories (paths still use clawdbot until upstream renames)
# Templates are stored in /root/.clawdbot-templates for initialization
RUN mkdir -p /root/.clawdbot \
    && mkdir -p /root/.clawdbot-templates \
    && mkdir -p /root/clawd \
    && mkdir -p /root/clawd/skills \
    && mkdir -p /root/clawd/memory

# NOTE: Container is kept CLEAN - no hardcoded data
# All data (skills, config, memory) lives in R2 bucket
# R2 will be the source of truth for all Cosmo data

# Set working directory
WORKDIR /root/clawd

# Expose the gateway port
EXPOSE 18789
