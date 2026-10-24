# Ephemeral Coding Agent Sandbox

A reproducible dev environment for ephemeral Incus VMs, configured using
[blarg](https://github.com/pcrockett/blarg) and external modules from
[blarg-targets](https://github.com/pcrockett/blarg-targets).

## Getting Started
1. Create an Arch Linux VM with Incus:
   ```bash
   incus launch images:archlinux sandbox
   ```
2. Enter the VM:
   ```bash
   incus exec sandbox -- bash
   ```
3. Install prerequisites:
   ```bash
   pacman -S --noconfirm git make
   ```
4. Clone this repo and run `make`:
   ```bash
   git clone <your-repo-url> ~/sandbox
   cd ~/sandbox
   ```
5. Configure environment variables:
   ```bash
   cp .envrc.template .envrc
   # Edit .envrc to set PUBLIC_EMAIL and PUBLIC_NAME
   ```
6. Run the setup:
   ```bash
   make
   ```

## TODO

- [ ] migrate this repo to use the new `blarg --ssh` functionality
