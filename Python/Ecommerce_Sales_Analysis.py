import pandas as pd
df=pd.read_csv(r"C:\Users\Khushi\Desktop\Ecommerce_Sales_Project\dataset\Superstore_Cleaned_v2.csv")
print(df.head())
df["Order Date"]=pd.to_datetime(df["Order Date"],format="%d-%m-%Y")
df["Ship Date"]=pd.to_datetime(df["Ship Date"],format="%d-%m-%Y")

df["Shipping Days"] = (df["Ship Date"] - df["Order Date"]).dt.days

print(df[["Order Date", "Ship Date", "Shipping Days"]].head(10))

average_shipping_days=df["Shipping Days"].mean()
print(average_shipping_days)

max_shipping_days=df["Shipping Days"].max()
print(max_shipping_days)

min_shipping_days=df["Shipping Days"].min()
print(min_shipping_days)

zero_shipping_days=(df["Shipping Days"]==0).sum()
print(zero_shipping_days)

three_or_less=(df["Shipping Days"]<=3).sum()
print(three_or_less)

more_than_5days=(df["Shipping Days"]>5).sum()
print(more_than_5days)

shipping_in_7days=(df["Shipping Days"]==7).sum()
print(shipping_in_7days)

between_3and5_days=((df["Shipping Days"]>=3)&(df["Shipping Days"]<=5)).sum()
print(between_3and5_days)

total_orders=len(df)

percenage=(three_or_less/total_orders)*100
print("percentage of order shipp in 3 days:",round(percenage,2),"%")

total_unique_orders=df["Order ID"].nunique()
print(total_unique_orders)

total_unique_customer=df["Customer ID"].nunique()
print(total_unique_customer)

sales_by_segment=df.groupby("Segment")["Sales"].sum()
print(sales_by_segment)

profit_by_segment=df.groupby("Segment")["Profit"].sum()
print("profit by segment:",)
print(round(profit_by_segment,2))

sales_profit_by_region=df.groupby("Region")[["Sales","Profit"]].sum()
print(sales_profit_by_region)

sales_by_category=df.groupby("Category")["Sales"].sum()
print(sales_by_category)

sales_by_profit=df.groupby("Category")["Profit"].sum()
print(sales_by_profit)

sales_profit_by_subcategory=df.groupby("Sub-Category")[["Sales","Profit"]].sum()
print(sales_profit_by_subcategory)

top5_sub_category=df.groupby("Sub-Category")["Sales"].sum().sort_values(ascending=False).head(5)
print(top5_sub_category)

lowest5_sub_category=df.groupby("Sub-Category")["Sales"].sum().sort_values(ascending=True).head(5)
print(lowest5_sub_category)

top5_customer=df.groupby("Customer Name")["Sales"].sum().sort_values(ascending=False).head(5)
print(top5_customer)

bottom_5_customer=df.groupby("Customer Name")["Sales"].sum().sort_values(ascending=True).head(5)
print(bottom_5_customer)

top_10_product=df.groupby("Product Name")["Sales"].sum().sort_values(ascending=False).head(10)
print("top 5 product:",top_10_product)

bottom_10_product=df.groupby("Product Name")["Sales"].sum().sort_values(ascending=True).head(10)
print("bottom 10 product:",bottom_10_product)

df["year"]=df["Order Date"].dt.year
sales_by_year=df.groupby("year")["Sales"].sum()
print("total sale of each year:",sales_by_year)

df["year"]=df["Order Date"].dt.year
profit_by_year=df.groupby("year")["Profit"].sum()
print("profit by year:",profit_by_year)

df["year"]=df["Order Date"].dt.year
order_per_year=df.groupby("year")["Order ID"].nunique()
print("total number of order placed by per year:",order_per_year)

df["year"]=df["Order Date"].dt.year
total_sales=df.groupby("year")["Sales"].sum()
total_order=df.groupby("year")["Sales"].nunique()
average_sales_per_order=total_sales/total_orders
print(average_sales_per_order.round(2))

df["year"]=df["Order Date"].dt.year
df["month"]=df["Order Date"].dt.month
monthly_sales=df.groupby(["year","month"])["Sales"].sum()
print(monthly_sales)

df["year"]=df["Order Date"].dt.year
df["month"]=df["Order Date"].dt.month
monthly_sales=df.groupby(["year","month"])["Sales"].sum()
highest_monthly_sales=monthly_sales.groupby(level=0).idxmax()
print(highest_monthly_sales)

df["year"]=df["Order Date"].dt.year
df["month"]=df["Order Date"].dt.month
monthly_sales=df.groupby(["year","month"])["Sales"].sum()
lowest_monthly_sales=monthly_sales.groupby(level=0).idxmin()
print(lowest_monthly_sales)

sold_quantity_by_category=df.groupby("Category")["Quantity"].sum()
print(sold_quantity_by_category)

top_5_state=df.groupby("State")["Sales"].sum().sort_values(ascending=False).head(5)
print(top_5_state)

bottom_5_state=df.groupby("State")["Sales"].sum().sort_values(ascending=True).head(5)
print(bottom_5_state)

top_5_state_byprofit=df.groupby("State")["Profit"].sum().sort_values(ascending=False).head(5)
print(top_5_state_byprofit)