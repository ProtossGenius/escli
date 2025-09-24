#!/bin/bash

# This script uninstalls the local Elasticsearch environment set up by setup_es.sh.

# --- Configuration ---
ES_VERSION="8.13.4" # Must match the version used in setup_es.sh
ES_DIR="elasticsearch-$ES_VERSION"
ES_HOME="$PWD/$ES_DIR"

echo "--- Uninstalling Elasticsearch v$ES_VERSION ---"

# 1. Warn the user to stop Elasticsearch
echo "IMPORTANT: Please ensure Elasticsearch is NOT running before proceeding."
echo "If it is running, stop it (e.g., by pressing Ctrl+C in the terminal where it's running)."
read -p "Press Enter to continue with uninstallation, or Ctrl+C to cancel..."

# 2. Remove the Elasticsearch directory
if [ -d "$ES_HOME" ]; then
    echo "Removing Elasticsearch installation directory: $ES_HOME..."
    rm -rf "$ES_HOME"
    if [ $? -ne 0 ]; then
        echo "Error: Failed to remove Elasticsearch directory."
        exit 1
    fi
else
    echo "Elasticsearch directory not found at $ES_HOME. Nothing to remove."
fi

# 3. Remove the downloaded archive
if [ -f "$ES_DIR-linux-x86_64.tar.gz" ]; then
    echo "Removing downloaded Elasticsearch archive: $ES_DIR-linux-x86_64.tar.gz..."
    rm "$ES_DIR-linux-x86_64.tar.gz"
    if [ $? -ne 0 ]; then
        echo "Error: Failed to remove Elasticsearch archive."
        exit 1
    fi
else
    echo "Elasticsearch archive not found. Nothing to remove."
fi

echo "--- Uninstallation Complete! ---"
