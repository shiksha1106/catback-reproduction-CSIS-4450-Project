# Dockerfile - reproducible environment for the CatBack reproduction.
#
# Build:
#   docker build -t catback-repro .
#
# Run a reproduction (results print to the console and save under /app/results):
#   docker run --rm catback-repro \
#     python step_by_step.py --dataset_name aci --model_name xgboost --target_label 1 --epsilon 0.02
#
# The CPU-only PyTorch build is installed so the image needs no GPU.

FROM python:3.12-slim

WORKDIR /app

# System build tools some wheels need
RUN apt-get update && apt-get install -y --no-install-recommends \
        build-essential \
    && rm -rf /var/lib/apt/lists/*

# Install CPU-only PyTorch first (keeps the image small), then the rest
COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir torch==2.5.1 --index-url https://download.pytorch.org/whl/cpu \
    && pip install --no-cache-dir -r requirements.txt

# Copy the project code
COPY . .

RUN mkdir -p logs results

# Default command shows the available options; override it to run a specific experiment
CMD ["python", "step_by_step.py", "--help"]
