# Use Ubuntu as base
FROM ubuntu:20.04

# Set non-interactive installation
ENV DEBIAN_FRONTEND=noninteractive

# Install necessary dependencies
RUN apt-get update && apt-get install -y \
    wget \
    curl \
    unzip \
    openjdk-11-jdk-headless \
    && rm -rf /var/lib/apt/lists/*

# Download Ant Media Server Community Edition
# Replace the URL with the latest community version from antmedia.io
RUN wget https://github.com/ant-media/Ant-Media-Server/releases/download/ams-v2.9.0/ant-media-server-community-2.9.0-20240417_1535.zip \
    && unzip ant-media-server-community-*.zip -d /usr/local/ \
    && mv /usr/local/ant-media-server-* /usr/local/ant-media-server \
    && rm ant-media-server-community-*.zip

WORKDIR /usr/local/ant-media-server

# Start the server
CMD ["./start.sh"]
