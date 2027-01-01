import csv

def load_sales_data(filepath):
    sales_records = []
    try:
        with open(filepath, mode="r", encoding="utf-8") as file:
            reader = csv.DictReader(file)
            for row in reader:
                row["quantity"] = int(row["quantity"])
                row["unit_price"] = float(row["unit_price"])
                row["discount_pct"] = float(row["discount_pct"])
                row["total_sales"] = float(row["total_sales"])
                sales_records.append(row)
    except FileNotFoundError:
        print(f"Error: Could not find file at {filepath}")
    return sales_records

def analyze_sales(records):
    total_revenue = 0.0
    category_sales = {}
    city_sales = {}
    high_value_orders = 0

    for order in records:
        amount = order["total_sales"]
        category = order["category"]
        city = order["city"]

        total_revenue += amount

        # Group revenue by Category
        if category in category_sales:
            category_sales[category] += amount
        else:
            category_sales[category] = amount

        # Group revenue by City
        if city in city_sales:
            city_sales[city] += amount
        else:
            city_sales[city] = amount

        if order["order_type"] == "High Value":
            high_value_orders += 1

    print("=" * 40)
    print("RETAIL SALES PERFORMANCE SUMMARY")
    print("=" * 40)
    print(f"Total Unique Orders : {len(records)}")
    print(f"Total Revenue       : Rs. {total_revenue:,.2f}")
    print(f"Average Order Value : Rs. {total_revenue / len(records):,.2f}")
    print(f"High-Value Orders   : {high_value_orders}")

    print("\n--- Revenue by Category ---")
    for cat, rev in sorted(category_sales.items(), key=lambda x: x[1], reverse=True):
        print(f"{cat:<15}: Rs. {rev:,.2f}")

    print("\n--- Revenue by City ---")
    for city, rev in sorted(city_sales.items(), key=lambda x: x[1], reverse=True):
        print(f"{city:<15}: Rs. {rev:,.2f}")

if __name__ == "__main__":
    data_path = "../data/cleaned_sales_data.csv"
    data = load_sales_data(data_path)
    if data:
        analyze_sales(data)
