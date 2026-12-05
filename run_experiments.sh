#!/usr/bin/env bash
# Runs my CatBack reproduction: ACI dataset, XGBoost victim, four poisoning rates.
# Uses step_by_step.py from the authors' repository
#   https://github.com/catback-tabular/catback  (MIT License)
# Each run takes about 20-25 minutes on CPU.
set -e

ROOT="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$ROOT/logs" "$ROOT/results"
source "$ROOT/venv/bin/activate"
cd "$ROOT/catback"

for EPS in 0.01 0.02 0.05 0.10; do
  echo "=== ACI / XGBoost / epsilon=$EPS ==="
  python step_by_step.py \
    --dataset_name aci \
    --model_name xgboost \
    --target_label 1 \
    --epsilon "$EPS" \
    2>&1 | tee "$ROOT/logs/aci_xgboost_eps${EPS}.log"
done

# Copy the raw results file into this repository
cp results/aci.csv "$ROOT/results/aci.csv"
echo "Done. Results: results/aci.csv   Logs: logs/"
