# nixos

My personal NixOS configuration, built around **flake-parts**, the **dendritic pattern**, and **tack** for flake input management.

The flake currently defines two personal `x86_64-linux` hosts:

- **`solstice`** — my daily-driver laptop, using LUKS + LVM.
- **`helios`** — my mini PC, using LVM. (dead, drive died and everything is going downhill)

These are examples of how I compose the modules, not generic installation targets.

## Structure

The repository separates reusable feature modules from host composition:

| Path | Purpose |
|---|---|
| `flake.nix` | Loads the Tack-managed inputs and initializes Flake-parts |
| `.tack/pins.toml` | Declares flake inputs, URLs, follows, and Tack settings |
| `.tack/pins.lock.json` | Generated lock data for the pinned inputs; update it with Tack |
| `.tack/default.nix` | Generated Tack resolver used by `flake.nix`; don't edit by hand |
| `modules/meta.nix` | Central metadata for the owner and system state version |
| `hosts/common.nix` | Shared module composition used by the hosts |
| `hosts/solstice/` | Solstice host definition and machine-specific configuration |
| `hosts/helios/` | Helios host definition and machine-specific configuration (doesn't exist anymore, died on me) |
| `modules/core/` | Bootloader, kernel, keyboard, Nix settings, system settings, Tack integration |
| `modules/services/` | System services such as audio, networking, greeter, and scheduler |
| `modules/programs/` | Desktop, CLI, and Qt-related configuration |
| `modules/home/` | Home Manager configuration for desktop, terminal, packages, Git, and user directories |
| `modules/host-only/` | Host-scoped configuration such as secrets, VPN, SSH, and temporary files |
| `modules/users/` | User and Home Manager configuration |

## Dendritic modules

This repository follows the dendritic pattern: each `.nix` file under `modules/` or `hosts/` is a Flake-parts module. The `import-tree` lib file discovers and imports those files, so adding a module does not require maintaining a central import list.

Modules commonly define features under `flake.modules.nixos.*` or `flake.modules.homeManager.*`. Host definitions compose those modules into `flake.nixosConfigurations.*`.

The root **`flake.nix`** is intentionally small:

```nix
{
  description = "1Hung1's nixos config";

  outputs =
    args@{ self, ... }:
    let
      inputs = (import ./.tack) { overrides = args.tackOverrides or { }; };
      import-tree = (import ./lib/import-tree.nix) { lib = inputs.nixpkgs.lib; };
    in
    inputs.flake-parts.lib.mkFlake { inputs = args // inputs; } {
      imports = [
        inputs.flake-parts.flakeModules.modules
        (import-tree [
          ./modules
          ./hosts
        ])
      ];
    };
}
```

## Flake inputs with Tack

Tack manages the flake inputs instead of the usual root-level `flake.lock`.

- Edit **`.tack/pins.toml`** to add or configure inputs, URLs, follows, and global follow policy.
- Run **`tack update`** to resolve and update the pins.
- Run **`tack tree`** to inspect the resolved input graph and follows.
- Run **`tack dedup`** to check for duplicate inputs and possible follow relationships.
- Commit the updated `.tack/pins.toml`, `.tack/pins.lock.json`, and any other intentional changes together.

Do not edit `.tack/pins.lock.json` or the generated `.tack/default.nix` manually. The latter is the resolver imported by `flake.nix`.

## Usage

Clone the repository:

```sh
git clone https://github.com/1Hung1/nixos.git ~/nixos
cd ~/nixos
```

The configurations in this repository are specific to my machines. The commands below build **my** hosts; they are not intended as a drop-in installation command for another machine:

```sh
sudo nixos-rebuild switch --flake .#solstice
```

I normally use `nh os switch` from the repository.

## Using this configuration for your own host

There is deliberately **no generic `normal` host or ready-made host template** in this repository. You are expected to create your own host configuration and select the modules that make sense for your hardware and setup. The existing `solstice` configuration are reference implementations, not templates to copy wholesale.

Before creating or building your host, edit **[`modules/meta.nix`](modules/meta.nix)** to replace my personal metadata with your own:

| Option | What to change it to |
|---|---|
| `flake.meta.owner.name` | Your real name; used for Git identity |
| `flake.meta.owner.email` | Your Git commit email address |
| `flake.meta.owner.git-name` | Your GitHub username; used by the GitHub credential helper |
| `flake.meta.owner.system-name` | Your Linux username; used for user ownership, Nix trusted-user configuration, and the home-directory-based flake path |
| `flake.meta.stateVersion` | The NixOS state version appropriate for your installation; do not blindly set this to the latest release |

These values are centralized in `modules/meta.nix` so you don't have to hunt through the configuration for every occurrence of your username or Git identity. Search the rest of the repository for any remaining machine-specific values before using it.

1. Create a directory under `hosts/<hostname>/`.
2. Add a host Flake-parts module that defines `flake.nixosConfigurations.<hostname>`, composing `hosts/common.nix` with the modules you want. Use `hosts/solstice/host.nix` to understand the composition pattern, then adapt it rather than copying machine-specific settings blindly.
3. Generate the machine's hardware configuration on the target NixOS installation and place it under the host directory (for example, `hosts/<hostname>/hardware/hardware-configuration.nix`). Review it carefully.
4. Add new files to Git so the flake can see them:

   ```sh
   git add -N hosts/<hostname>
   ```

5. Review host-specific filesystems, bootloader, encryption, networking, hardware, and user settings before building.
6. Build your host with:

   ```sh
   sudo nixos-rebuild switch --flake .#<hostname>
   ```

**Important:** hardware configuration and boot settings are machine-specific. Do not copy another host's disk identifiers, filesystem layout, Secure Boot setup, secrets, VPN settings, or kernel assumptions without checking that they match your machine. Make sure you understand and replace any user-specific values before activating the configuration.
