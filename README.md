# Nix Python DevShell (Flake Template)

This repository is a reusable [Nix flake](https://nixos.wiki/wiki/Flakes) that provides a minimal Python dev environment with:

- Python 3.11 (with `pip`, `setuptools`, `wheel`)
- Git, curl
- Optional .NET 9 SDK

## 🔧 Usage

In your own project, use this as a flake input:

```nix
{
  inputs.base-devshell.url = "github:<your-username>/nix-python-devshell";
  outputs = { self, base-devshell, ... }: base-devshell.outputs;
}
