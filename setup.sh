#!/usr/bin/env sh
# Creates a virtual environment in .venv and installs the dependencies.
set -e
cd "$(dirname "$0")"

python3 -m venv .venv
.venv/bin/python -m pip install --upgrade pip
.venv/bin/python -m pip install -r requirements.txt

echo
echo "Done. Run the game with:"
echo "    .venv/bin/python version3.py"
