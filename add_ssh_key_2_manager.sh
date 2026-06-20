#!/bin/bash

show_help() {
    cat << EOF
 SSH Key Adder

Usage: ssh-add-key [KEY_PATH]

Adds SSH key to the agent and shows current identities.

Arguments:
  KEY_PATH        Path to the private SSH key file
  -h, --help      Show this help message

Examples:
  ssh-add-key /c/Users/slava/.ssh/my_github_key
  ssh-add-key ~/.ssh/id_rsa
  ssh-add-key ~/.ssh/id_ed25519

Environment variables:
  SSH_KEY_PATH    Used if argument is not provided
EOF
}

if [[ "$1" == "-h" ]] || [[ "$1" == "--help" ]]; then
    show_help
    return
fi

if [ -n "$1" ]; then
    SSH_KEY_PATH="$1"
elif [ -n "$SSH_KEY_PATH" ]; then
    echo "Using key from SSH_KEY_PATH environment variable"
else
    echo "Error: SSH key path not specified"
    echo "Usage: ssh-add-key /path/to/key or set SSH_KEY_PATH"
    echo "For help: ssh-add-key -h"
    return
fi

if [[ "$SSH_KEY_PATH" == *":"* ]] || [[ "$SSH_KEY_PATH" == *"\\"* ]]; then
    SSH_KEY_PATH=$(cygpath -u "$SSH_KEY_PATH" 2>/dev/null || echo "$SSH_KEY_PATH")
fi

if [ ! -f "$SSH_KEY_PATH" ]; then
    echo "Error: key file not found: $SSH_KEY_PATH"
    echo "Check the path"
    return
fi

if [ ! -r "$SSH_KEY_PATH" ]; then
    echo "Error: no read permission for file: $SSH_KEY_PATH"
    return
fi

echo "Using key: $SSH_KEY_PATH"

if [ -z "$SSH_AGENT_PID" ]; then
    echo "Starting ssh-agent..."
    eval "$(ssh-agent -s)" > /dev/null 2>&1
    echo "SSH-agent started with PID: $SSH_AGENT_PID"
else
    echo "SSH-agent already running (PID: $SSH_AGENT_PID)"
fi

if ssh-add "$SSH_KEY_PATH" 2>/dev/null; then
    echo "SSH key successfully added: $SSH_KEY_PATH"
else
    echo "Error: failed to add key"
    echo "Possible reasons:"
    echo "  - Incorrect password (if key is password protected)"
    echo "  - Key has incorrect format"
    echo "  - Key already added"
    return
fi

echo -e "\n Current identities in agent:"
ssh-add -l

echo -e "\n To test GitHub connection run:"
echo "   ssh -T git@github.com"