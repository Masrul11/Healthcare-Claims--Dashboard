"""
generate_data.py
Generates a synthetic healthcare claims dataset for analysis/dashboard practice.
No real patient or provider data is used - all values are randomly generated.
"""

import csv
import random
from datetime import datetime, timedelta

random.seed(42)

SERVICE_TYPES = [
    "Office Visit", "Lab Test", "Imaging (X-Ray/MRI)", "Physical Therapy",
    "Home Health Visit", "Emergency Visit", "Specialist Consult", "Durable Medical Equipment"
]

DENIAL_REASONS = [
    "Missing Prior Authorization", "Incorrect Procedure Code", "Duplicate Claim",
    "Service Not Covered", "Eligibility Issue", "Missing Documentation"
]

DEPARTMENTS = ["Billing", "Home Health", "Outpatient", "Diagnostics", "Therapy Services"]

PROVIDERS = [f"PRV-{1000+i}" for i in range(40)]

def random_date(start, end):
    delta = end - start
    return start + timedelta(days=random.randint(0, delta.days))

def generate_rows(n=2500):
    rows = []
    start_date = datetime(2025, 1, 1)
    end_date = datetime(2026, 6, 1)

    for i in range(1, n + 1):
        claim_id = f"CLM-{100000 + i}"
        patient_id = f"PAT-{random.randint(1, 600):04d}"
        provider_id = random.choice(PROVIDERS)
        service_type = random.choice(SERVICE_TYPES)
        department = random.choice(DEPARTMENTS)
        claim_date = random_date(start_date, end_date)

        billed_amount = round(random.uniform(60, 3200), 2)

        # ~13% denial rate, weighted slightly by service type complexity
        is_denied = random.random() < 0.13
        if is_denied:
            status = "Denied"
            paid_amount = 0.0
            denial_reason = random.choice(DENIAL_REASONS)
        else:
            status = "Paid" if random.random() < 0.92 else "Pending"
            paid_amount = round(billed_amount * random.uniform(0.55, 0.95), 2) if status == "Paid" else 0.0
            denial_reason = ""

        # turnaround time: paid/denied claims have a close date, pending claims don't yet
        days_to_process = random.randint(1, 35) if status != "Pending" else ""

        rows.append({
            "claim_id": claim_id,
            "patient_id": patient_id,
            "provider_id": provider_id,
            "department": department,
            "service_type": service_type,
            "claim_date": claim_date.strftime("%Y-%m-%d"),
            "billed_amount": billed_amount,
            "paid_amount": paid_amount,
            "claim_status": status,
            "denial_reason": denial_reason,
            "days_to_process": days_to_process,
        })

    return rows

def write_csv(rows, path):
    fieldnames = list(rows[0].keys())
    with open(path, "w", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)

if __name__ == "__main__":
    rows = generate_rows(2500)
    write_csv(rows, "../data/synthetic_claims.csv")
    print(f"Generated {len(rows)} rows -> data/synthetic_claims.csv")
