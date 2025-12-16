"""
Generate realistic customer churn dataset for telecom/SaaS-style analysis.
"""

import os
import numpy as np
import pandas as pd
from datetime import datetime, timedelta

base_dir = r"C:\Users\Archana\Desktop\data analysis\Customer-Churn-Retention-Analytics"
raw_dir = os.path.join(base_dir, "data", "raw")
os.makedirs(raw_dir, exist_ok=True)

np.random.seed(42)

# Parameters
n_customers = 7000

# Customer attributes
genders = ["Male", "Female"]
contract_types = ["Month-to-month", "One year", "Two year"]
payment_methods = ["Electronic check", "Mailed check", "Bank transfer (automatic)", "Credit card (automatic)"]
internet_services = ["DSL", "Fiber optic", "No"]

# Generate realistic churn dataset
customers = []

for i in range(1, n_customers + 1):
    gender = np.random.choice(genders)
    contract = np.random.choice(contract_types, p=[0.55, 0.30, 0.15])  # Month-to-month more common
    
    # Tenure: longer for longer contracts, but some churn early
    if contract == "Month-to-month":
        tenure = np.random.randint(1, 73)  # 1-72 months
    elif contract == "One year":
        tenure = np.random.randint(1, 25)  # 1-24 months
    else:
        tenure = np.random.randint(1, 37)  # 1-36 months
    
    # Monthly charges: higher for fiber, varies by contract
    internet = np.random.choice(internet_services, p=[0.35, 0.40, 0.25])
    if internet == "Fiber optic":
        base_charge = np.random.uniform(50, 100)
    elif internet == "DSL":
        base_charge = np.random.uniform(30, 60)
    else:
        base_charge = np.random.uniform(20, 50)
    
    # Contract type affects pricing
    if contract == "Two year":
        monthly_charges = base_charge * 0.85  # Discount
    elif contract == "One year":
        monthly_charges = base_charge * 0.90
    else:
        monthly_charges = base_charge
    
    monthly_charges = np.round(monthly_charges, 2)
    total_charges = np.round(monthly_charges * tenure, 2)
    
    payment_method = np.random.choice(payment_methods, p=[0.34, 0.19, 0.22, 0.25])
    
    # Churn logic: higher risk for month-to-month, low tenure, high charges, electronic check
    churn_prob = 0.15  # Base churn rate
    
    if contract == "Month-to-month":
        churn_prob += 0.20
    elif contract == "One year":
        churn_prob += 0.05
    
    if tenure < 12:
        churn_prob += 0.15
    elif tenure < 24:
        churn_prob += 0.05
    
    if monthly_charges > 80:
        churn_prob += 0.10
    
    if payment_method == "Electronic check":
        churn_prob += 0.08
    
    if internet == "Fiber optic":
        churn_prob += 0.05  # Higher churn for fiber (price sensitivity)
    
    churn_prob = min(churn_prob, 0.85)  # Cap at 85%
    churned = "Yes" if np.random.rand() < churn_prob else "No"
    
    customers.append({
        "customer_id": f"CUST{i:05d}",
        "gender": gender,
        "tenure": tenure,
        "contract_type": contract,
        "monthly_charges": monthly_charges,
        "total_charges": total_charges,
        "payment_method": payment_method,
        "internet_service": internet,
        "churn": churned
    })

df = pd.DataFrame(customers)

# Add some missing values for realism (total_charges for very new customers)
missing_mask = (df["tenure"] <= 1) & (np.random.rand(len(df)) < 0.1)
df.loc[missing_mask, "total_charges"] = np.nan

# Save to CSV
output_path = os.path.join(raw_dir, "customer_churn.csv")
df.to_csv(output_path, index=False)

print(f"Generated churn dataset with {len(df)} customers")
print(f"Churn rate: {df['churn'].value_counts(normalize=True)['Yes']:.2%}")
print(f"Saved to: {output_path}")

