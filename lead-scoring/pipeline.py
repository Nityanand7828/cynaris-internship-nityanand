"""Lead scoring pipeline: load, validate, split, baseline metrics.
Usage: python pipeline.py <data_folder>   (data is kept outside Git)
"""
import sys
from pathlib import Path

import pandas as pd
from sklearn.dummy import DummyClassifier
from sklearn.metrics import roc_auc_score
from sklearn.model_selection import train_test_split

FEATURES = ["industry", "company_size", "enquiry_type",
            "response_time_hours", "rfq_count", "website_visits"]
TARGET = "converted"
SEED = 42


def validate(df, columns, name):
    missing = set(columns) - set(df.columns)
    if missing:
        raise ValueError(f"{name}: missing columns {missing}")
    if df[columns].isnull().any().any():
        raise ValueError(f"{name}: empty values found")
    if df["lead_id"].duplicated().any():
        raise ValueError(f"{name}: duplicate lead_id found")


def main(data_dir):
    data_dir = Path(data_dir)
    leads = pd.read_csv(data_dir / "p207_leads.csv")
    new_leads = pd.read_csv(data_dir / "p207_new_leads_to_score.csv")

    validate(leads, ["lead_id", TARGET] + FEATURES, "leads")
    validate(new_leads, ["lead_id"] + FEATURES, "new_leads")
    if not leads[TARGET].isin([0, 1]).all():
        raise ValueError("converted must be 0 or 1")

    train, test = train_test_split(
        leads, test_size=0.2, random_state=SEED, stratify=leads[TARGET])
    if set(train["lead_id"]) & set(test["lead_id"]):
        raise ValueError("train and test share leads")

    out = data_dir / "pipeline_output"
    out.mkdir(exist_ok=True)
    train.to_csv(out / "train.csv", index=False)
    test.to_csv(out / "test.csv", index=False)

    dummy = DummyClassifier(strategy="prior").fit(train[FEATURES], train[TARGET])
    auc = roc_auc_score(test[TARGET], dummy.predict_proba(test[FEATURES])[:, 1])

    print("Train rows:", len(train), "| Test rows:", len(test))
    print("New leads:", len(new_leads))
    print("Baseline conversion rate:", f"{leads[TARGET].mean():.1%}")
    print("Baseline AUC (no model):", round(auc, 3))


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else ".")
