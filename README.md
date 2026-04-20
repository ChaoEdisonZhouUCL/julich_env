# julich py310_env

Virtual environment setup for Juwels HPC using **uv** (Python 3.11, env name `py310_env`).

## Files

| File | Purpose |
|------|---------|
| `config.sh` | Sets `ENV_NAME` and `ENV_DIR` (venv location) |
| `modules.sh` | Loads required Juwels modules |
| `install_virtualenv.sh` | Creates the venv via `uv venv --python 3.11` |
| `install_packages.sh` | Installs all Python packages via `uv pip install` |
| `julich_at_start.sh` | Sets `PYTHONPATH` and `LD_LIBRARY_PATH` for CUDA libs |
| `activate.sh` | Sources everything and activates the venv |
| `setup.sh` | Full first-time setup (runs all steps in order) |

## First-time setup

```bash
source setup.sh
```

This runs: `config.sh` → `modules.sh` → `install_virtualenv.sh` → `install_packages.sh`.

## Subsequent logins

```bash
source activate.sh
```

## Requirements

- `uv` must be available in `$PATH`. Install with:
  ```bash
  curl -LsSf https://astral.sh/uv/install.sh | sh
  ```
- The venv is created at the path defined by `ENV_DIR` in `config.sh`
  (default: `/p/project1/spare-ml/zhou17/venvs/py310_env`).
