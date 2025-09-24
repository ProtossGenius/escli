#!/bin/bash

# This script sets up a local Elasticsearch environment.

# --- Configuration ---
ES_VERSION="8.13.4" # You can change this to your desired Elasticsearch version
ES_DIR="elasticsearch-$ES_VERSION"
ES_HOME="$PWD/$ES_DIR"
DOWNLOAD_URL="https://artifacts.elastic.co/downloads/elasticsearch/$ES_DIR-linux-x86_64.tar.gz"

echo "--- Setting up Elasticsearch v$ES_VERSION ---"

# 1. Download Elasticsearch
if [ ! -f "$ES_DIR-linux-x86_64.tar.gz" ]; then
    echo "Downloading Elasticsearch from $DOWNLOAD_URL..."
    curl -L -O "$DOWNLOAD_URL"
    if [ $? -ne 0 ]; then
        echo "Error: Failed to download Elasticsearch. Please check the version and URL."
        exit 1
    fi
else
    echo "Elasticsearch archive already exists."
fi

# 2. Extract Elasticsearch
if [ ! -d "$ES_DIR" ]; then
    echo "Extracting Elasticsearch to $ES_HOME..."
    tar -xzf "$ES_DIR-linux-x86_64.tar.gz"
    if [ $? -ne 0 ]; then
        echo "Error: Failed to extract Elasticsearch."
        exit 1
    fi
else
    echo "Elasticsearch directory already exists."
fi

echo ""
echo "--- Setup Complete! ---"
echo "Elasticsearch is extracted to: $ES_HOME"
echo ""
echo "To start Elasticsearch, navigate to its directory and run:"
echo "cd $ES_HOME"
echo "bin/elasticsearch"
echo ""
echo "You can access Elasticsearch at http://localhost:9200 once it's running."
echo "Remember to stop Elasticsearch (Ctrl+C in the terminal where it's running) before uninstalling."
