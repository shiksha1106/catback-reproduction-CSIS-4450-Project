# Reproducing CatBack: Universal Backdoor Attack on Tabular Data

Reproducibility package for my CSIS 4450 (OS & Multimedia CyberSecurity) research project, Track B, Douglas College, Fall 2026.

**Author:** Shiksha Kaharanthilake Arachchige (300398278)

This repository reproduces part of the CatBack paper: the Adult Census Income (ACI) dataset with an XGBoost victim model, in the white-box setting, at poisoning rates of 1%, 2%, 5% and 10%.

## Credit to the original authors

All attack code comes from the authors' public artifact. I did not write the CatBack attack. This repository only adds my setup and run scripts, my results, and my logs.

- **Paper:** B. Tajalli, S. Koffas, and S. Picek. "CatBack: Universal Backdoor Attacks on Tabular Data via Categorical Encoding." *NDSS 2026*. DOI: 10.14722/ndss.2026.231469. Preprint: https://arxiv.org/abs/2511.06072
- **Original code:** https://github.com/catback-tabular/catback (MIT License)

## Repository contents

```
.
├── README.md               this file
├── setup.sh                creates the environment and downloads the authors' code
├── run_experiments.sh      runs all four poisoning rates and saves logs
├── results/
│   └── aci.csv             raw results written by step_by_step.py
├── logs/                   terminal output of each run
├── screenshots/            figures used in the report
└── report/                 final report (.docx / .pdf)
```

## Environment

| Item | Value |
|---|---|
| Host | VirtualBox |
| Guest OS | Ubuntu 24.04 |
| CPU / GPU | CPU only, no GPU |
| RAM / Disk | 4 GB / 25 GB |
| Python | 3.12 |
| PyTorch | 2.5.1 (CPU build) |

**Network isolation:** all experiments ran with the VM set to host-only networking and kept offline, as the course requires. The internet was used only during setup, to download packages and the authors' code.

## Setup

```bash
git clone <this-repository-url>
cd <this-repository>
bash setup.sh
```

`setup.sh` creates a Python virtual environment, installs the **CPU-only** PyTorch build, clones the authors' repository into `catback/`, and installs its requirements.

> **Why CPU-only PyTorch?** The default PyTorch package pulls in several GB of GPU libraries. On a 25 GB VM this filled the disk and broke my first setup.

## Running the experiments

After setup, switch the VM to host-only/offline, then run:

```bash
source venv/bin/activate
bash run_experiments.sh
```

This runs the authors' script once for each poisoning rate:

```bash
python step_by_step.py --dataset_name aci --model_name xgboost --target_label 1 --epsilon 0.01
python step_by_step.py --dataset_name aci --model_name xgboost --target_label 1 --epsilon 0.02
python step_by_step.py --dataset_name aci --model_name xgboost --target_label 1 --epsilon 0.05
python step_by_step.py --dataset_name aci --model_name xgboost --target_label 1 --epsilon 0.10
```

Each run takes about 20–25 minutes on CPU. All other settings use the authors' defaults (mu = 1.0, beta = 0.1, lambd = 0.1). Results are appended to `catback/results/aci.csv`, and each run's terminal output is saved in `logs/`.

## My results

| ε (poison rate) | Benign Acc (%) | CDA (%) | ASR (%) |
|---|---|---|---|
| 0.01 | 84.19 | 94.17 | 95.42 |
| 0.02 | 84.00 | 94.47 | 98.68 |
| 0.05 | 84.72 | 94.23 | 99.60 |
| 0.10 | 83.31 | 93.58 | 99.97 |

- **CDA:** accuracy of the backdoored model on clean inputs.
- **ASR:** share of triggered inputs classified as the target label.

ASR is close to the paper's results. My CDA is about 10 points higher than the paper's (about 85%). The report discusses this gap in Section 4.

## Notes

- The authors do not fix random seeds, so numbers will differ slightly between runs.
- The ACI dataset is loaded automatically through the SHAP library at runtime.
