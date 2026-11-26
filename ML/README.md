# ML — Python Setup

## 1. Install UV (once per PC)

Run in PowerShell, then close and reopen the terminal:

```powershell
powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
```

## 2. Set up the existing project

Change the path if needed:

```powershell
cd E:\Partical\ML
uv sync --locked
```

Keep `pyproject.toml` and `uv.lock` when moving to another PC. UV recreates `.venv`; no need to copy it or run `uv init` again.

## 3. Run any program

```powershell
uv run python 1_covariance_correlation.py
uv run python 2_decision_tree_id3.py
uv run python 3_knn_classification.py
uv run python 4_pca_feature_reduction.py
uv run python 5_naive_bayes.py
uv run python 6_svm.py
uv run python 7_ann_backpropagation.py
uv run python 8_kmeans_clustering.py
```

Run commands individually. Close program 2's plot window to finish. Program 5 creates or overwrites `data.csv` in the current folder.
