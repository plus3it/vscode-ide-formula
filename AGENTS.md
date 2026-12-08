# Agent Instructions

Before starting any task in this repository:

1. Run `make agents/sync`. It writes the shared Plus3 IT instructions for this repository's tardigrade-ci version to `.agents/plus3it/AGENTS.md`.
2. Read `.agents/plus3it/AGENTS.md` and follow it together with this file. If the sync fails, tell the user, and don't guess the conventions.

These rules always apply, even without the shared instructions:

- Don't push, open pull requests, publish releases, or apply infrastructure changes unless the user asks. List those steps for a person in your final report.
- Don't edit files under `.agents/plus3it/`; they are generated and overwritten by the sync.

@.agents/plus3it/AGENTS.md



## Repository-specific

### Purpose

This formula installs Visual Studio Code and writes system-wide JSON settings files. On RedHat-family Linux, it manages a yum repository and installs the `code` package. On Windows, it writes a winrepo definition file and installs the `vscode` package from it. The `vscode-ide` state includes `vscode-ide.package` and `vscode-ide.config`. `vscode-ide.clean`, `vscode-ide.package.clean`, and `vscode-ide.config.clean` undo them. Each state picks the Linux or Windows implementation (`lin_*.sls`, `win_*.sls`, or `winrepo.sls`) from `grains.kernel`. Notable `lookup` keys are `pkg:name`, `pkg:repo` (Linux), `pkg:download_uri`, `pkg:version`, and `pkg:full_name` (Windows), `rootgroup`, and `config`. Each `config` key that is a file path maps to the settings that the state serializes to that file as JSON. `config:desktop_shortcut` creates a public desktop shortcut on Windows. When `pkg:version` or `pkg:download_uri` is empty on Windows, `package/winrepo.sls` queries the VS Code update API. CI tests Linux on AlmaLinux 8 and 9, and Windows on `windows-2022` and `windows-2025`.

### Formula-specific files

- `vscode-ide/package/winrepo.sls`: writes the winrepo definition file (under `winrepo_dir`, default `C:/Watchmaker/Salt/srv/winrepo/winrepo`), runs `winrepo.genrepo`, and refreshes the package database. `package/win_install.sls` requires it.
- `vscode-ide/parameters/`: only `defaults.yaml`, `os_family/RedHat.yaml`, and `os_family/Windows.yaml` exist.
- `vscode-ide/_mapdata/`: the `vscode-ide._mapdata` state dumps `mapdata` to `salt_mapdata_dump.yaml`. `vscode-ide/init.sls` does not include it. `kitchen.yml` runs it before `vscode-ide`.
- `test/`: the Kitchen and InSpec tests. `test/salt/pillar/` is the Kitchen pillar, and `test/integration/default/controls/` holds the InSpec controls. This differs from `tests/`, which holds the CI test pillar and requirements files.
- `tests/pillar/vscode-ide/main.sls`: a Jinja file that sets `lookup` keys only on RedHat-family minions. On Windows it renders no pillar data. Both CI jobs use this directory.
