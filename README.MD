# NixOS system configurations

This repository contains a Nix flake for managing the author's NixOS machines. It uses `nixpkgs` from the `nixos-26.11` channel and keeps host-specific settings separate from reusable system modules.

## Repository layout

```text
flake.nix                  Flake inputs and NixOS host definitions
hosts/gaming/              Active gaming workstation configuration and hardware
hosts/desktop/              Desktop host configuration with AMD/ROCm and gaming support
hosts/server/               Headless server skeleton with SSH and Docker support
modules/                   Reusable base, desktop, gaming, GPU, and developer modules
home/                      Home Manager user configuration
flake.lock                 Pinned flake input versions
```

The enabled flake outputs are `nixosConfigurations.gaming`, `nixosConfigurations.desktop`, and `nixosConfigurations.server`. The desktop target imports AMD/ROCm and gaming support, but still needs its machine-specific `hosts/desktop/hardware-configuration.nix` before it can be built. The server has a headless SSH/Docker skeleton, uses `x86_64-linux` as a temporary platform setting, and still needs `hosts/server/hardware-configuration.nix`; AI and GPU modules are intentionally left commented there.

## Requirements

- A NixOS system with flakes and the `nix-command` feature enabled.
- This checkout available on the machine being configured.
- Root privileges for commands that change the system.

The gaming host enables unfree packages, Docker, Steam and other gaming tools, NVIDIA graphics support, and developer utilities. Home Manager is integrated into each host and intentionally configures the same normal user, `user`, across the homelab. Each host configuration must define that account, and `home/home.nix` contains its shared user environment.

The desktop host additionally enables the AI module: Ollama with the ROCm package, Open WebUI on `127.0.0.1:8080`, the Aider coding assistant, and Hermes Agent from its upstream flake. Hermes's browser dashboard and Kanban interface are enabled on `http://127.0.0.1:9119`. The Ollama models directory is managed by the service under `/var/lib/ollama` by default.

The Plasma desktop includes a vaporwave wallpaper, translucent/blurred KWin effects, neon Kitty and Starship styling, and desktop system-monitor widgets for CPU, memory, GPU load, and VRAM where KSystemStats exposes those sensors. SDDM keeps the Breeze login UI but uses the same vaporwave wallpaper for a consistent pre- and post-login look. `amdgpu_top` is also available for detailed AMD GPU telemetry.

AI service credentials are intentionally not stored in this repository. Configure Hermes credentials through `services.hermes-agent.environmentFiles` using a root-owned, mode-600 file or a secrets manager before relying on the gateway.

## Common commands

Run these from the repository root.

Inspect the available outputs:

```sh
nix flake show
```

Evaluate the flake and run its checks:

```sh
nix flake check
```

Build the gaming system without activating it:

```sh
nix build .#nixosConfigurations.gaming.config.system.build.toplevel
```

Apply the gaming configuration and make it the current booted system:

```sh
sudo nixos-rebuild switch --flake .#gaming
```

Apply the desktop configuration:

```sh
sudo nixos-rebuild switch --flake .#desktop
```

Build and select it for the next boot only:

```sh
sudo nixos-rebuild boot --flake .#gaming
```

Try the configuration for the current boot without making it the default boot entry:

```sh
sudo nixos-rebuild test --flake .#gaming
```

Update the pinned `nixpkgs` input, then review the resulting `flake.lock` change:

```sh
nix flake update
```

To roll back to the previous generation after an activation, use:

```sh
sudo nixos-rebuild switch --rollback
```

If flakes are not enabled globally on the machine yet, prefix commands with:

```sh
--extra-experimental-features 'nix-command flakes'
```

For example:

```sh
sudo nixos-rebuild switch --flake .#gaming --extra-experimental-features 'nix-command flakes'
```

## Adding or enabling a host

1. Add or generate the host's `hardware-configuration.nix` under `hosts/<name>/`.
2. Create its host configuration and import the modules it needs.
3. Add an entry to `nixosConfigurations` in `flake.nix`, for example:

   ```nix
   desktop = mkHost ./hosts/desktop/configuration.nix;
   ```

4. Validate and apply it with `nix flake check` and `sudo nixos-rebuild switch --flake .#desktop`.

Hardware configuration files are machine-specific and should generally be regenerated with `nixos-generate-config` when moving this setup to new hardware.
