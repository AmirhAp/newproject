# newproject

`newproject` is a small Bash CLI for bootstrapping project folders quickly.

It can create a backend structure, frontend structure, documentation files, Git setup, Cursor configuration, environment files, and a project tree summary.

## Why this exists

When starting new projects, I often repeat the same setup steps:

- create folders
- create backend/frontend structure
- add docs
- initialize Git
- add Cursor configuration
- add `.env`, `.env.example`, and `README.md`
- print the final project structure

`newproject` automates that setup so I can start building faster while keeping my projects consistent.

## Features

- Create full-stack project skeletons
- Create backend-only projects
- Create frontend-only projects
- Add documentation structure
- Initialize Git setup
- Add Cursor setup
- Ensure base project files exist
- Print project tree output
- Installable as a global terminal command

## Project structure

```text
newproject/
├── bin/
│   └── newproject
├── scripts/
│   ├── backend.sh
│   ├── cursor.sh
│   ├── dependencies.sh
│   ├── docs.sh
│   ├── frontend.sh
│   ├── git.sh
│   └── utils.sh
├── install.sh
├── uninstall.sh
├── LICENSE
└── README.md
```

## Installation

Clone the repo:

```bash
git clone https://github.com/YOUR_USERNAME/newproject.git
cd newproject
```

Run the installer:

```bash
./install.sh
```

This creates a symlink:

```text
~/.local/bin/newproject -> path/to/this/repo/bin/newproject
```

Make sure `~/.local/bin` is in your `PATH`.

For zsh:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

Verify installation:

```bash
newproject --version
```

## Usage

Create a full project:

```bash
newproject my-app
```

Same as:

```bash
newproject my-app full
```

Create backend only:

```bash
newproject my-api backend
```

Create frontend only:

```bash
newproject my-web frontend
```

Show help:

```bash
newproject --help
```

Show version:

```bash
newproject --version
```

## Modes

| Mode | Description |
|---|---|
| `full` | Creates backend, frontend, docs, Git setup, and Cursor setup |
| `backend` | Creates backend, docs, Git setup, and Cursor setup |
| `frontend` | Creates frontend, docs, Git setup, and Cursor setup |

## Configuration

By default, projects are created inside:

```text
~/Desktop/Projects
```

You can override this with:

```bash
export NEWPROJECT_BASE_DIR="$HOME/Code"
```

Then:

```bash
newproject my-app
```

will create:

```text
~/Code/my-app
```

You can also set this permanently in your shell config:

```bash
echo 'export NEWPROJECT_BASE_DIR="$HOME/Code"' >> ~/.zshrc
source ~/.zshrc
```

## Dependencies

`newproject` uses the `tree` command to print the final project structure.

If `tree` is missing, the tool will try to install it using a supported package manager such as Homebrew.

If installation fails, the project will still be created, but the tree output will be skipped.

## Uninstall

```bash
./uninstall.sh
```

This removes the symlink from:

```text
~/.local/bin/newproject
```

It does not delete the cloned repo.

## Versioning

This project uses semantic versioning:

```text
MAJOR.MINOR.PATCH
```

Current version:

```text
0.1.0
```

## Roadmap

Possible future features:

- `--no-git`
- `--no-cursor`
- custom templates
- config file support
- interactive mode
- Homebrew installation
- zsh autocomplete

## License

MIT License.