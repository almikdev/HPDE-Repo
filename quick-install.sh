#!/bin/bash
set -e

HOST="almikdev.github.io"
REPO="HPDE-Repo"
REPO_URL="http://$HOST/$REPO"

echo "=== установка hpde ==="

if command -v apt &> /dev/null; then
    echo "обнаружен debian/ubuntu — ставим через apt..."
    echo "deb [trusted=yes] $REPO_URL ./" | sudo tee /etc/apt/sources.list.d/hpde.list > /dev/null
    sudo apt update
    sudo apt install -y hpde
else
    echo "обнаружен другой дистрибутив — качаем универсальный архив..."
    TMP_DIR=$(mktemp -d)
    curl -L "$REPO_URL/hpde-universal.tar.gz" -o "$TMP_DIR/hpde.tar.gz"
    tar -xzf "$TMP_DIR/hpde.tar.gz" -C "$TMP_DIR"
    cd "$TMP_DIR/hpde-universal"
    chmod +x ./install.sh
    ./install.sh
    rm -rf "$TMP_DIR"
fi

echo "готово перезагрузи пк и выбери hfde на экране входа"
