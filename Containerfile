FROM ubuntu:24.04

# Set environment variables
ENV DEBIAN_FRONTEND=noninteractive \
    HOME=/root \
    SHELL=/bin/bash

# Install base dependencies
RUN apt-get update && apt-get install -y \
    curl \
    git \
    build-essential \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Install Node.js (required for pi)
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs && \
    rm -rf /var/lib/apt/lists/*

# Install pi-coding-agent globally
RUN npm install -g @mariozechner/pi-coding-agent

# Install uv (Python package manager)
RUN curl -LsSf https://astral.sh/uv/install.sh | sh && \
    mv /root/.local/bin/uv /usr/local/bin/uv && \
    mv /root/.local/bin/uvx /usr/local/bin/uvx

# Install Rust via rustup
RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y && \
    . "$HOME/.cargo/env" && \
    echo 'source $HOME/.cargo/env' >> /root/.bashrc

# Add cargo to PATH
ENV PATH="/root/.cargo/bin:${PATH}"

# Set up working directory
WORKDIR /root

# Default command is pi with any passed arguments
ENTRYPOINT ["pi"]
CMD []
