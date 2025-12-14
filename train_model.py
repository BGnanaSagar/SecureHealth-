"""Utilities to train and persist the diabetes risk model."""
from __future__ import annotations

from pathlib import Path
from typing import List

import joblib
import pandas as pd
from sklearn.linear_model import LogisticRegression
from sklearn.model_selection import train_test_split

BASE_DIR = Path(__file__).resolve().parent
DATA_PATH = BASE_DIR / "synthetic_diabetes_dataset.csv"
MODEL_PATH = BASE_DIR / "ml_model.pkl"
FEATURE_COLUMNS: List[str] = [
    "Pregnancies",
    "Glucose",
    "BloodPressure",
    "SkinThickness",
    "Insulin",
    "BMI",
    "DiabetesPedigreeFunction",
    "Age",
]
TARGET_COLUMN = "Outcome"


def load_dataset(path: Path = DATA_PATH) -> pd.DataFrame:
    """Return the dataset, raising a helpful error when missing."""
    if not path.exists():
        raise FileNotFoundError(
            f"Expected dataset at {path}. Ensure the synthetic CSV is available."
        )
    return pd.read_csv(path)


def train_model(df: pd.DataFrame) -> LogisticRegression:
    """Train LogisticRegression on the provided dataframe."""
    if TARGET_COLUMN not in df.columns:
        raise ValueError(f"Dataset must include '{TARGET_COLUMN}' column")

    X = df[FEATURE_COLUMNS]
    y = df[TARGET_COLUMN]

    X_train, X_test, y_train, y_test = train_test_split(
        X, y, test_size=0.2, random_state=42, stratify=y
    )

    model = LogisticRegression(max_iter=2000)
    model.fit(X_train, y_train)

    return model


def main() -> None:
    df = load_dataset()
    model = train_model(df)
    MODEL_PATH.parent.mkdir(parents=True, exist_ok=True)
    joblib.dump(model, MODEL_PATH)
    print(f"Model trained and saved to {MODEL_PATH}")


if __name__ == "__main__":
    main()
