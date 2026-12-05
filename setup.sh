#!/usr/bin/env bash
# Setup script for my CatBack reproduction (CSIS 4450, Douglas College).
# The attack code is NOT mine: it is cloned from the authors' repository
#   https://github.com/catback-tabular/catback  (MIT License)
# Paper: Tajalli, Koffas, Picek, "CatBack: Universal Backdoor Attacks on
#   Tabular Data via Categorical Encoding", NDSS 2026.
# Run this while the VM still has internet access, then switch it to host-only/offline.
set -e

# 1. Python virtual environment
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip

# 2. CPU-only PyTorch (the default build downloads several GB of GPU libraries)
pip install torch==2.5.1 --index-url https://download.pytorch.org/whl/cpu

# 3. Authors' code and requirements
if [ ! -d catback ]; then
  git clone https://github.com/catback-tabular/catback.git
fi
pip install -r catback/requirements.txt

# 4. Quick check
python -c "import torch; print('torch', torch.__version__, '| CUDA available:', torch.cuda.is_available())"
df -h /
echo "Setup complete. Switch the VM to host-only/offline before running experiments."
