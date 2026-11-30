# Applied macro, assignment 1

This folder holds the submission for the Applied Macroeconomics assignment 1.

The assignment can be implemented in R in the same way. I am more familiar with Python, so I used Python. The models, the forecast design, and the calculations do not depend on the language.

## Contents

- `assignment1.ipynb`: the six questions, the calculations, and the answers.
- `data/assignment1.csv`: yearly data for Lithuania, 1998 to 2021.
- `results/forecast_errors.csv`: the saved forecast errors from the last run.

The Moodle course page is kept locally and is not part of this public repository.

## Run

1. Install the packages: `uv sync`
2. Start Jupyter: `uv run jupyter lab`

On NixOS, the scientific packages need the C++ runtime library. The helper script finds it and sets it:

    ./run.sh jupyter lab

To re-run the notebook and save the outputs:

    ./run.sh jupyter nbconvert --to notebook --execute --inplace assignment1.ipynb

The notebook uses the `python3` kernel from `.venv`.
