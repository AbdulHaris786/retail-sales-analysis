import csv
import streamlit as st

st.set_page_config(page_title="Retail Sales Analysis", layout="wide")
st.title("Retail Sales & Store Performance Dashboard")
st.write("Interactive Data Analytics project built with **Excel, Core Python, and MySQL**.")

records = []
with open("data/cleaned_sales_data.csv", mode="r", encoding="utf-8") as file:
    reader = csv.DictReader(file)
    for row in reader:
        row["quantity"] = int(row["quantity"])
        row["unit_price"] = float(row["unit_price"])
        row["discount_pct"] = float(row["discount_pct"])
        row["total_sales"] = float(row["total_sales"])
        records.append(row)

cities = ["All"] + sorted(list({r["city"] for r in records}))
selected_city = st.sidebar.selectbox("Filter by City", cities)

filtered = records if selected_city == "All" else [r for r in records if r["city"] == selected_city]

total_rev = sum(r["total_sales"] for r in filtered)
avg_order = total_rev / len(filtered) if filtered else 0
high_val = sum(1 for r in filtered if r["order_type"] == "High Value")

col1, col2, col3, col4 = st.columns(4)
col1.metric("Total Orders", len(filtered))
col2.metric("Total Revenue", f"Rs. {total_rev:,.2f}")
col3.metric("Avg Order Value", f"Rs. {avg_order:,.2f}")
col4.metric("High-Value Orders", high_val)

st.divider()

cat_sales = {}
for r in filtered:
    cat = r["category"]
    cat_sales[cat] = cat_sales.get(cat, 0) + r["total_sales"]

st.subheader("Revenue by Product Category (Rs.)")
st.bar_chart(cat_sales)

st.subheader("Order Records")
st.dataframe(filtered, use_container_width=True)
