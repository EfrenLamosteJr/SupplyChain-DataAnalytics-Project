# Supply Chain & Retail Operations Analytics (Excel • MySQL • Power BI)

This is my end to end data analytics study project where I practiced taking a raw, messy supply chain dataset (180,000+ line items across 65,749 orders and 20,649 customers from 2015 to 2018) and turning it into a clean MySQL relational database and three interactive Power BI dashboards. My main goal was to understand the full workflow of a data analyst, from inspecting raw spreadsheets to modeling relationships and answering real business questions with charts.

---

## 📊 Dashboard Preview & Business Questions

Before jumping into charts, I paused to study the data so I could figure out what questions a manager or stakeholder would actually ask. That led me to plan three focused dashboards:

### Demographic & Geographic Performance Dashboard (Completed)
![Demographic & Geographic Performance Dashboard](Image/Demographic_Dashboard.png)

**Visuals & Business Questions Answered:**
* **Executive KPI Cards:** How is the business performing overall across total customers (`20,649`), total orders (`65,749`), total discount (`$3.73M`), net sales (`$33.1M`), net profit (`$3.97M`), and profit margin (`12.00%`)?
* **Sales & Order Value Trend:** How do monthly sales and order values evolve over time?
* **Top Countries by Profit & Orders:** Which countries generate the highest profit and order volume?
* **Regional Product & Category Performance:** Which regions, categories, and products drive the most profit?
* **Profit Share by Department:** Which departments contribute the largest share of total profit?
* **Customer Segment Mix by Market:** How do customer segments split across global regions?

---

### Department & Product Portfolio Dashboard *(In Progress)*
**Planned KPI Cards:** Active Departments, Total Units Sold, Average Discount Rate, and Profit per Order.

**Planned Business Questions to Answer:**
* **Department Orders & Profit:** Which department drives the most orders versus the highest net profit?
* **Department Geographic Concentration:** Where are each department's orders concentrated globally?
* **Top Performing Categories & Products:** What are the top 5 categories and top 10 individual products within each department?
* **Discount Impact on Profitability:** Which categories have high sales volume but low or negative profit due to heavy discounting?

---

### Shipping & Late Delivery Root Cause Analysis Dashboard *(In Progress)*
**Planned KPI Cards:** Overall Late Delivery Rate, Average Actual Shipping Days, Average Scheduled Shipping Days, and Total At Risk Revenue.

**Planned Business Questions to Answer:**
* **Delivery Status by Shipping Mode:** Which shipping methods (`First Class`, `Second Class`, `Standard Class`, `Same Day`) suffer the highest share of late deliveries?
* **Actual Transit Time vs. Scheduled SLA:** Why do expedited shipping tiers miss deadlines compared to promised transit days?
* **Regional Delay Risk:** Which global regions experience worse late delivery rates across each shipping tier?
* **Order Cancellation & Fraud Impact:** Do late deliveries correlate with `CANCELED` or `SUSPECTED_FRAUD` order statuses?

---

## 🛠️ My Step by Step Process & What I Learned

### Step 1: Inspecting & Cleaning the Raw File in Excel
When I first got `DataCoSupplyChainDataset - RAW.csv`, I opened it in Excel to explore what was inside before touching SQL:
* **Checking Data Quality:** I checked for duplicate rows and filtered every column to catch unusual or wrong values, such as text appearing inside columns that should only hold numbers.
* **Removing Useless Columns:** I deleted `Customer Email` and `Customer Password` because they only contained masked `xxxxx` values, along with `Product Image` since it had no value for data analysis.
* **Planning the Table Structure:** I noticed that every single column was packed into one giant flat table. Trying to filter and analyze everything in one table was slow and confusing, so I planned how to split it into seven separate tables connected by Primary Keys and Foreign Keys.

> **What I Learned:** Studying the raw data first makes everything later much easier. Knowing what to keep, what to drop, and how columns belong together before writing SQL saves a lot of rework.

---

### Step 2: Building & Normalizing the Database in MySQL
![SQL Cleaning and Table Creation](Image/Sql_TableCreation.png)

Once my Excel file (`DataCoSupplyChainDataset_WorkingFile.csv`) was clean and my table plan was ready, I moved into MySQL (`SQL_Files/SQL_WORKPLACE.sql` and `supply_chain_databaseVf.zip`) to clean further and split the single table into relational tables:
* **Original Staging Table (`datacosupplychaindataset`):** I imported my cleaned Excel file into a single untouched table inside `supply_chain_database` so I always had an original backup copy.
* **Working Table (`datacosupplychaindataset_wt`) & Table Normalization:** Inside the same database, I duplicated the original table into a working table (`datacosupplychaindataset_wt`) where I fixed remaining data issues safely. From there, I created and tested my seven normalized tables connected with Primary Keys and Foreign Keys until everything was accurate:
  * **`customers_info`:** `customer_id` (PK), `customer_fname`, `customer_lname`, `customer_segment`, `customer_street`, `customer_city`, `customer_state`, `customer_country`, `customer_zipcode`, `latitude`, `longitude`
  * **`orders_info`:** `order_id` (PK), `order_customer_id` (FK), `order_shipping_id` (FK), `order_date`, `order_status`, `type`, `market`, `order_region`, `order_country`, `order_state`, `order_city`
  * **`order_item_info`:** `order_item_id` (PK), `order_id` (FK), `product_card_id` (FK), `order_item_quatity`, `order_item_product_price`, `sales`, `order_item_discount`, `order_item_discount_rate`, `order_item_total`, `order_item_profit_ratio`, `benifit_per_order`
  * **`products_info`:** `product_card_id` (PK), `product_category_id` (FK), `product_department_id` (FK), `product_name`, `product_price`
  * **`products_category`:** `category_id` (PK), `category_name`
  * **`departments_info`:** `department_id` (PK), `department_name`
  * **`shipping_info`:** `shipping_id` (PK), `shipping_date`, `shipping_mode`, `delivery_status`, `days_shipping_real`, `days_shipment_scheduled`, `late_delivery_risk`
* **Final Production Database (`supply_chain_databaseVf`):** Once all seven tables were finalized and verified inside my working space, I saved the clean, formatted tables into a separate final database (`supply_chain_databaseVf`) dedicated strictly to Power BI visualization.

> **What I Learned:** Separating my SQL work into an untouched backup, a working sandbox, and a final production database gave me the freedom to experiment, make mistakes, and fix them without fear of breaking the source data.

---

### Step 3: Modeling & Visualizing in Power BI
![Relational Data Model](Image/Relationship_Tables.png)

With my SQL tables cleaned and formatted, I connected Power BI (`PowerBI_Files/Supply_Chain_Project.pbix`) to my final MySQL database using **ODBC**:
* **Cleaning Up Imported Queries:** Right after importing, I noticed Power BI automatically generated extra relationship shortcut tables that I did not need for visuals. I opened Power Query Editor, deleted those unused tables, and saved the clean model.
* **Building Relationships Manually:** Instead of trusting Power BI's auto detected links, I removed its default relationships and wired all seven tables together myself so I could be certain the cardinality and filter directions matched my SQL design.
* **Pausing to Study Before Designing:** Before dragging any charts onto the canvas, I reviewed what I discovered while cleaning the tables in SQL and wrote down the exact questions I wanted to answer, leading to the three dashboards above.

> **What I Learned:** Good dashboards do not start with picking fancy visuals. Taking time to verify relationships manually and defining clear questions first makes choosing the right charts and DAX measures much more straightforward.

---

## 📂 Repository Structure

```text
SupplyChain-DataAnalytics-Project/
├── Image/
│   ├── Demographic_Dashboard.png            # Demographic & Geographic Performance dashboard preview
│   ├── Relationship_Tables.png              # Power BI relational schema and cardinality diagram
│   └── Sql_TableCreation.png                # MySQL Workbench data cleaning and table creation script
├── PowerBI_Files/
│   └── Supply_Chain_Project.pbix            # Power BI report, data model, and DAX measures
├── SQL_Files/
│   ├── SQL_WORKPLACE.sql                    # SQL scripts for cleaning, normalization, and table creation
│   └── supply_chain_databaseVf.zip          # Finalized MySQL production database export
├── DataCoSupplyChainDataset - RAW.csv       # Original raw dataset
├── DataCoSupplyChainDataset_WorkingFile.csv # Excel cleaned working dataset
└── README.md
