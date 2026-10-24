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

- [ ] create provisioning script when all you have is a fresh Archlinux box with a root
  user. it should at least:
  - create the user account + home directory
  - give the account passwordless sudo (`alice ALL=(ALL:ALL) NOPASSWD: ALL`)
  - install basic deps (above)
  - switch to the account and clone the repo, run `make`
- [ ] run chsh to change default shell to fish
