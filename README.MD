# NixOS configurations

This repository uses a Nix flake to manage four NixOS hosts. Shared system settings live in `modules/`, and the shared Home Manager configuration lives in `home/`.

## Hosts

| Flake target | Host file | Configuration |
| --- | --- | --- |
| `gaming` | `hosts/gaming/configuration.nix` | Plasma desktop, NVIDIA graphics, Steam and gaming tools, developer tools, and local AI services. |
| `desktop` | `hosts/desktop/configuration.nix` | Plasma desktop, AMD graphics with ROCm, gaming and developer tools, and local AI services. |
| `server` | `hosts/server/configuration.nix` | Headless NixOS server with SSH, QEMU/KVM, libvirt, and Cockpit VM management. The referenced `hosts/server/hardware-configuration.nix` must be generated before building. |
| `backup-server` | `hosts/backup-server/configuration.nix` | Headless SSH/ZFS backup host at `192.168.10.203`, with rsync, scheduled ZFS scrubs, and Cockpit ZFS management. A machine-specific hardware file still needs to be added. |

All hosts are configured for `x86_64-linux` in `flake.nix`. The server target can be changed there if its hardware uses another architecture. Home Manager is enabled on the gaming and desktop hosts for the `user` account; it is disabled on the server.

## Repository layout

```text
flake.nix                       Flake inputs and host outputs
hosts/gaming/                   Gaming workstation configuration and hardware
hosts/desktop/                  Desktop configuration and hardware
hosts/server/                   Server configuration (hardware file needed)
hosts/backup-server/            Headless ZFS/rsync backup server configuration
modules/base.nix                Shared user, networking, Docker, locale, and tools
modules/virtualisation.nix      QEMU/KVM, libvirt, and Cockpit Machines web UI
modules/desktop.nix             Plasma desktop, SDDM, and desktop utilities
modules/gaming.nix              Steam, compatibility tools, and game settings
modules/nvidia.nix              NVIDIA graphics and container support
modules/amd-rocm.nix            AMD graphics and ROCm support
modules/ai-tools.nix            Ollama, Open WebUI, Hermes Agent, and AI tools
modules/dev-tools.nix           Development utilities
home/home.nix                   Shared Home Manager programs and Plasma setup
home/assets/                    Home Manager assets, including the wallpaper
flake.lock                      Locked flake input revisions
```

The gaming and desktop hosts import `base.nix`, `desktop.nix`, `gaming.nix`, `dev-tools.nix`, and `ai-tools.nix`. Gaming additionally imports `nvidia.nix`; desktop imports `amd-rocm.nix`. The server imports `base.nix` and `virtualisation.nix`, enables OpenSSH, and adds the `user` account to the `libvirtd` group. The backup server imports only `base.nix`, disables Docker, enables ZFS scrubbing/TRIM, provides `rsync` for transfers over SSH, and exposes Cockpit with the `cockpit-zfs` plugin at `https://192.168.10.203:9090`.

After activating the server configuration, manage VMs in Cockpit at `https://<server-address>:9090` using a server account. The Machines plugin connects to the server's libvirt service. Log out and back in after activation so the new `libvirtd` group membership applies. Cockpit's service module opens its web port in the firewall.

The AI module runs Ollama, Open WebUI at `127.0.0.1:8080`, and the Hermes dashboard at `127.0.0.1:9119`. The desktop selects the ROCm Ollama package. Hermes credentials are not stored in this repository; configure `services.hermes-agent.environmentFiles` with an appropriate secrets file on a host that needs credentials.

The Home Manager configuration installs common shell and CLI tools, Kitty, Starship, and Plasma settings. It also installs the repository's `vaporwave-hacker.svg` wallpaper and configures desktop system-monitor widgets.

## Requirements

- NixOS with flakes enabled (`nix-command` and `flakes` are enabled by the base module).
- This repository available on the target machine.
- Root privileges to activate a system configuration.
- A generated hardware configuration for the server before building that target.

## Common commands

Run commands from the repository root.

Show flake outputs:

```sh
nix flake show
```

Evaluate the flake:

```sh
nix flake check
```

Build a host without activating it:

```sh
nix build .#nixosConfigurations.gaming.config.system.build.toplevel
nix build .#nixosConfigurations.desktop.config.system.build.toplevel
nix build .#nixosConfigurations.backup-server.config.system.build.toplevel
```

Apply a host configuration:

```sh
sudo nixos-rebuild switch --flake .#gaming
sudo nixos-rebuild switch --flake .#desktop
sudo nixos-rebuild switch --flake .#server
sudo nixos-rebuild switch --flake .#backup-server
```

To build or activate the server, first generate `hosts/server/hardware-configuration.nix` on the server and add it to the repository.

Other useful rebuild modes:

```sh
sudo nixos-rebuild boot --flake .#gaming  # Select for the next boot
sudo nixos-rebuild test --flake .#gaming  # Activate for this boot only
sudo nixos-rebuild switch --rollback      # Return to the previous generation
```

Update the locked inputs and review the resulting `flake.lock` changes:

```sh
nix flake update
```

If flakes are not enabled for the current Nix invocation, add `--extra-experimental-features 'nix-command flakes'` to the Nix command.

## Adding a host

1. Generate the new machine's `hardware-configuration.nix` under `hosts/<name>/`.
2. Add a host configuration that imports the hardware file and required modules.
3. Add a `nixosConfigurations.<name>` entry in `flake.nix`, selecting the correct system architecture.
4. Evaluate and build the new target before activating it with `nixos-rebuild`.

Hardware configuration files are machine-specific. Regenerate them when moving a host configuration to different hardware.
