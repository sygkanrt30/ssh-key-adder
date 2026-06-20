# SSH Key Adder

A lightweight bash utility that simplifies adding SSH keys to the ssh-agent with clear feedback and error handling.

## Features

- Automatic ssh-agent startup if not already running
- Flexible key specification via argument or SSH_KEY_PATH environment variable
- Cross-platform - works on Linux, macOS, and Windows (Git Bash/Cygwin)
- Safety checks - validates file existence and read permissions
- Clear output showing current identities after adding
- Built-in help with -h or --help

## Installation

Download the script:
```bash
curl -o ~/bin/ssh-add-key https://raw.githubusercontent.com/your-username/ssh-key-adder/main/ssh-add-key
```

Make it executable:
```bash
chmod +x ~/bin/ssh-add-key
```

Add to PATH (add to .bashrc/.zshrc for persistence):
```bash
export PATH="$HOME/bin:$PATH"
```

Alternatively, clone the repository:
```bash
git clone https://github.com/your-username/ssh-key-adder.git
cp ssh-key-adder/ssh-add-key /usr/local/bin/
chmod +x /usr/local/bin/ssh-add-key
```

## Usage

Basic usage:
```bash
ssh-add-key ~/.ssh/id_rsa
```

Add key with Windows path (Git Bash):
```bash
ssh-add-key /c/Users/username/.ssh/my_github_key
```

Use environment variable:
```bash
export SSH_KEY_PATH=~/.ssh/id_ed25519
ssh-add-key
```

Show help:
```bash
ssh-add-key -h
# or
ssh-add-key --help
```

## Examples

Add your default RSA key:
```bash
ssh-add-key ~/.ssh/id_rsa
```

Add an Ed25519 key for GitHub:
```bash
ssh-add-key ~/.ssh/id_ed25519
```

Add a custom key from Windows path:
```bash
ssh-add-key "C:\Users\username\.ssh\custom_key"
```

## Environment Variables

| Variable | Description |
|----------|-------------|
| `SSH_KEY_PATH` | Default key path to use when no argument is provided |
| `SSH_AGENT_PID` | Used to check if ssh-agent is already running |

## Troubleshooting

**Error: key file not found**
```bash
# Verify the path is correct
ls -la ~/.ssh/
```

**Error: failed to add key**
- Ensure the key format is correct (RSA, Ed25519, etc.)
- Check if the key is password-protected and enter the correct passphrase
- Verify the key isn't already added:
```bash
ssh-add -l
```

**ssh-agent not found**
- Install OpenSSH client:
  - Ubuntu/Debian: `sudo apt install openssh-client`
  - macOS: Already installed
  - Windows: Install Git Bash or Cygwin

## Testing GitHub Connection

After adding your key, test it with GitHub:
```bash
ssh -T git@github.com
```
You should see:
```
Hi username! You've successfully authenticated...
```

## Contributing

Contributions are welcome! Feel free to:
- Report bugs via [Issues](https://github.com/your-username/ssh-key-adder/issues)
- Submit feature requests
- Open pull requests

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Author

**Yanin Vyacheslav**

## Support

If this script helped you, consider giving it a star on GitHub! ⭐
