# Computational research template

A small workspace for turning a scientific question into evidence you and a collaborator can inspect. Start with a phenomenon, a conjecture, a proposed experiment or a system you want to understand.

## Start locally

With uv and Python 3.12 available, run these commands from the clone.

```sh
./install.sh
uv run --locked python
```

The installer creates `.venv/`, synchronises it to `uv.lock`, checks an array calculation and renders a figure in memory. It uses an existing Python interpreter. If 3.12 is missing, install it explicitly (for example, `uv python install 3.12`). NumPy provides numerical arrays. Matplotlib provides interactive and headless figures. [Installing uv](https://docs.astral.sh/uv/getting-started/installation/)

1. Put the question and the next uncertainty worth resolving in [the agenda](research/agenda.md).
2. Put a reusable calculation or experiment in `experiments/` and run it with `uv run --locked python experiments/<your_script>.py`. Use `notebooks/` for interactive work. To start a local marimo notebook, run `uv add --dev marimo` followed by `uv run marimo edit notebooks/explore.py`. For an existing Jupyter frontend, add `ipykernel` with `uv add --dev ipykernel` and select the project's `.venv` interpreter.
3. Inspect actual examples, a plot, or an intermediate calculation. Save small evidence in `results/`. If the work changes your understanding or direction, add a short [log entry](research/log.md). Link a result worth revisiting from [highlights](research/highlights.md).

Choose tools when the question calls for them. For example, `uv add plotly` adds interactive plotting, and `uv add --dev pytest` adds a test runner. Add specialised dependencies on a machine suited to the work. Keep the project manifest and updated lock together. Neel Plotly is an optional reference for PyTorch-based interpretability projects. [Neel Plotly](https://github.com/neelnanda-io/neel-plotly)

## Run away from the laptop

Each hosted notebook has its own Python environment. Run this check in the active kernel before interpreting a consequential result.

```python
import sys
from importlib.metadata import version

print(sys.executable, sys.version)
print({name: version(name) for name in ("numpy", "matplotlib")})
```

- **Google Colab.** Open or upload an `.ipynb`. For quick exploration, check the preinstalled packages and add missing ones with `%pip` in the active kernel. To request the project's locked packages, run `uv export --locked --no-dev --no-emit-project -o /tmp/research-requirements.txt` in the clone, upload that file to the runtime and run `%pip install -r /content/research-requirements.txt`. Use a compatible Python version. Restart the kernel if imported packages changed, then check the actual versions. The hosted image supplies additional libraries and system dependencies. [Colab runtime guidance](https://research.google.com/colaboratory/faq.html?hl=en)
- **marimo MoLab.** Open a marimo `.py` notebook in MoLab. Declare its dependencies with the notebook's package manager or inline script metadata. For a local round trip, open the downloaded file with `uvx marimo edit --sandbox notebooks/<your_notebook>.py`. This uses the notebook's declared environment. Pin the versions that matter and inspect what the hosted kernel loaded. [marimo notebook environments](https://molab.marimo.io/for-educators)
- **Remote shell.** Check out the relevant code revision, provide uv and Python 3.12, then run `./install.sh` and the same project command as locally. In any ephemeral runtime, copy raw outputs, figures and the run record to durable storage before the session ends. Keep their location and input revisions with the result.

## Keep the evidence usable

Track small figures, result tables and reproducibility notes together in `results/`. Use ignored locations such as `data/`, `models/`, `checkpoints/`, `activation_cache/` and `results/raw/` for bulky artifacts. These rules use paths and selected file types. Check the size and contents of new files, including embedded notebook outputs, before adding them. Keep large datasets, model weights and training runs on suitable remote storage and compute.

Keep credentials in the runtime's secret store or a local ignored `.env`. The base setup needs no credentials. See the [context guide](context/README.md) for shared references, the [research methodology](research/methodology.md) for scientific guidance and [AGENTS.md](AGENTS.md) for everyday collaboration.
