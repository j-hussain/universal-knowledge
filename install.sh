#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"
if ! command -v uv >/dev/null; then
    echo "Install uv first (https://docs.astral.sh/uv/) and rerun ./install.sh." >&2
    exit 1
fi

# Use the project's environment even when launched from another active project.
export UV_PROJECT_ENVIRONMENT="$PWD/.venv"
uv sync --locked --no-python-downloads

.venv/bin/python - <<'PY'
import numpy as np
from matplotlib.backends.backend_agg import FigureCanvasAgg
from matplotlib.figure import Figure

values = np.arange(4)
assert values.sum() == 6
figure = Figure(figsize=(2, 1))
figure.subplots().plot(values)
FigureCanvasAgg(figure).draw()
print("Setup verified: NumPy calculation and headless Matplotlib render passed.")
PY
