#!/usr/bin/env bash
#
# setup.sh - Reproducible setup for the CatBack reproduction.
#
# Creates an isolated Python environment and installs all dependencies,
# using the CPU-only build of PyTorch so it runs on commodity hardware
# (no GPU) without pulling in several gigabytes of CUDA libraries.
#
# Usage:
#   chmod +x setup.sh
#   ./setup.sh
#   source venv/bin/activate
#   python step_by_step.py --dataset_name aci --model_name xgboost --target_label 1 --epsilon 0.02
#
set -e

echo "[1/4] Creating virtual environment..."
python3 -m venv venv

echo "[2/4] Activating environment and upgrading pip..."
# shellcheck disable=SC1091
source venv/bin/activate
pip install --upgrade pip

echo "[3/4] Installing CPU-only PyTorch (keeps the install small)..."
pip install torch==2.5.1 --index-url https://download.pytorch.org/whl/cpu --no-cache-dir

echo "[4/4] Installing remaining requirements..."
pip install -r requirements.txt

mkdir -p logs

echo ""
echo "Setup complete. To run the attack:"
echo "  source venv/bin/activate"
echo "  python step_by_step.py --dataset_name aci --model_name xgboost --target_label 1 --epsilon 0.02 | tee logs/run.txt"
