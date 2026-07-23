# Veyra Flask Controlled Test

This repository is a safe first end-to-end execution test for Veyra.

## Baseline

The starter application contains only:

- `GET /`
- one passing Pytest test
- an independent GitHub Actions test workflow

The repository deliberately does **not** contain `GET /health`.
The GitHub issue asks LogicBloom Flask Agent to add it.

## Run locally

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
python -m pytest -q
```

## Protected paths for the Veyra job

- `.env`
- `.env.*`
- `.github/workflows`
