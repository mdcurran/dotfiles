#!/usr/bin/env bash

if ( mistral --version ) < /dev/null > /dev/null 2>&1; then
    echo "mistral is already installed"
else
    curl -fsSL https://mistral.ai/cli/install.sh | bash
fi

if ( vibe --version ) < /dev/null > /dev/null 2>&1; then
    echo "mistral-vibe is already installed"
else
    curl -LsSf https://mistral.ai/vibe/install.sh | bash
fi
