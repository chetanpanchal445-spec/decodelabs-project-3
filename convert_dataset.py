import pandas as pd

# Load the original Excel dataset
df = pd.read_excel("Dataset for Data Analytics.xlsx")

# Convert Excel data into CSV format
df.to_csv(
    "ecommerce_orders.csv",
    index=False,
    encoding="utf-8",
    sep=",",
    na_rep=""
)

# Display dataset information
print("Dataset conversion completed!")

print("Total Rows:", df.shape[0])
print("Total Columns:", df.shape[1])

print("\nDataset Preview:")
print(df.head())

print("\nMissing Values:")
print(df.isnull().sum())
