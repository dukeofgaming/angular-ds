
ARG UBUNTU_VERSION=24.04

FROM ubuntu:${UBUNTU_VERSION}

ARG PYTHON_VERSION_MAJOR=3
ARG PYTHON_VERSION_MINOR=13
ARG PYTHON_VERSION_PATCH=9
ARG NODE_VERSION=24.11
ARG NVM_VERSION=v0.40.1

# Avoid interactive prompts during package installs
ENV DEBIAN_FRONTEND=noninteractive

# Set PATH to include /usr/local/bin for all subsequent commands
ENV PATH="/usr/local/bin:$PATH"

# Update and install basic tools
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        build-essential \
        curl \
        git \
        sudo \
        vim \
    && rm -rf /var/lib/apt/lists/*

# Python 3.13.9
ENV PYTHON_VERSION_MAJOR=${PYTHON_VERSION_MAJOR}
ENV PYTHON_VERSION_MINOR=${PYTHON_VERSION_MINOR}
ENV PYTHON_VERSION_PATCH=${PYTHON_VERSION_PATCH}
ENV PYTHON_VERSION=${PYTHON_VERSION_MAJOR}.${PYTHON_VERSION_MINOR}.${PYTHON_VERSION_PATCH}

COPY install_python.sh /tmp/install_python.sh
RUN chmod +x /tmp/install_python.sh \
    && /tmp/install_python.sh

# Node.js
ENV NODE_VERSION=${NODE_VERSION}
ENV NVM_VERSION=${NVM_VERSION}

COPY install_node.sh /tmp/install_node.sh
RUN chmod +x /tmp/install_node.sh \
    && /tmp/install_node.sh

# TypeScript
COPY install_typescript.sh /tmp/install_typescript.sh
RUN chmod +x /tmp/install_typescript.sh \
    && /tmp/install_typescript.sh

# Playwright
COPY install_playwright.sh /tmp/install_playwright.sh
RUN chmod +x /tmp/install_playwright.sh \
    && /tmp/install_playwright.sh

# Angular CLI
COPY install_angular.sh /tmp/install_angular.sh
RUN chmod +x /tmp/install_angular.sh \
    && /tmp/install_angular.sh

# RUN wget -q https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb \
#     && apt-get update \
#     && apt-get install -y ./google-chrome-stable_current_amd64.deb \
#     && rm google-chrome-stable_current_amd64.deb 