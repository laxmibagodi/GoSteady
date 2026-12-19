# GoSteady ML training

## Folder layout

Put the eight generated CSV files in a folder named `data/`:

- users.csv
- rides.csv
- route_matching.csv
- punctuality_prediction.csv
- reliability_prediction.csv
- no_show_prediction.csv
- delay_prediction.csv
- recovery_analytics.csv

## Install

```bash
python -m venv .venv
# Windows PowerShell:
.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

## Train

```bash
python train_models.py --data-dir data --output-dir trained_models
```

The pipeline trains six models and writes `.joblib` pipelines, per-model
metadata, and `model_registry.json` into `trained_models/`.

`users.csv` and `rides.csv` are reference/history datasets used to support
feature construction and referential integrity; they do not have a direct
supervised target in the requested schema.

## Important

The datasets are synthetic and relatively small. Metrics are only a pipeline
smoke test, not evidence of real-world performance. Validate on time-separated,
real operational data before using predictions for live matching or safety-
critical recovery decisions. Rebuild historical features using only information
available at prediction time to avoid leakage.
