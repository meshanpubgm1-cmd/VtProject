# VtProject Module

KernelSU / Magisk / APatch module that integrates with `/data/local/tmp` and supports automatic GitHub updates.

## Features
- **Auto-Update**: KernelSU checks `update.json` on GitHub. When a new version is pushed, an **Upgrade** button appears in KernelSU to reflash the module automatically.
- **`/data/local/tmp` Deployment**: Automatically extracts and updates all scripts into `/data/local/tmp` on installation and boot.
- **Interactive Terminal Compatible**: Designed to work with MT Manager and QuickNotes interactive terminals.

## How to Release an Update
1. Update your scripts in `scripts/` or folders.
2. Bump `versionCode` and `version` in:
   - `module.prop`
   - `update.json`
3. Push to `main` and create a release tag (e.g. `v1.0.1`).
4. GitHub Actions will automatically compile `VtProject.zip` and publish it.
5. Users will see the **Upgrade** button in KernelSU!
