# Real Estate dbt

**dbt transformation layer for [real-estate-pipeline](https://github.com/jjaguinaga/real-estate-pipeline)**

This project takes four csv files from a real estate agency, loads them into PostgreSQL and loads it into analytics ready views using dbt. Instead of writing `CREATE TABLE` and `INSERT INTO` manually, dbt lets you write simple SELECT queries and handles building the database objects automatically making it easy to iterate, test, and maintain transformations quickly. 

---

## How it Connects 

This projects sits on top of `real-estate-pipeline`. Run the ETL pipeline first to load data into PostgreSQL, then run this dbt project to build the analytics layer on top of it.

```
real-estate-pipeline (Extract → Transform → Load)
   ↓
real_estate_dbt (dbt models → analytics ready views)
```

---

## Models 

### Staging
| Models | Description |
|---|---|
| `stg_agents` | Cleans and standardizes the  `agents` table |
| `stg_clients` | Cleans and standardizes the  `clients` table |
| `stg_properties` | Cleans and standardizes the  `properties` table |
| `stg_transactions` | Cleans and standardizes the  `transactions` table |


## Marts 
| Model | Description |
|---|---|
| `average_sale_price` | Average price by property type |
| `city_listing_rank` | Total listings by city |
| `count_by_type` | Number of properties for sale and rent |
| `days_on_market` | Average days on market city |
| `returning_clients` | Clients who made more than 1 transaction |
| `status_percents` | Percentages of closed, cancelled and pending |
| `top_agents` | Top Agents and their commission and specialty | 
| `top_closing_agents` | Agents with most closings | 
| `total_commission` | Total commission earned |

---

## Data Tests
This project enforces data quality with the following tests:

| Model | Columns Tested | Tests Applied|
| :--- | :--- | :--- | 
| `stg_agents` | `agent_id` | `unique`, `not_null` |
| | `first_name`, `last_name`, `specialization`, `city` | `not_null`|
| `stg_clients` | `client_id` | `unique`, `not_null` |
| | `first_name`, `last_name`, `client_type`, `preferred_city` | `not_null` | 
| `stg_properties` | `property_id` | `unique`, `not_null` |
| | `city`, `property_type`, `listing_type`, `price`, `agent_id`, `listed_date` | `not_null` |
| `stg_transactions` | `transaction_id` | `unique`, `not_null` |
| | `property_id`, `agent_id`, `client_id`, `transaction_type`, `status`, `list_price`, `sale_price`, `commission_earned`, `close_date` | `not_null` | 

---

## Tech Stack 

| Tool | Purpose |
|---|---|
| dbt (dbt-postgres) | Transformation and testing | 
| PostgreSQL | Target database |
| SQL | Model logic |

---

## How to Run

1. First run the ETL pipeline: [real-estate-pipeline](https://github.com/jjaguinaga/real-estate-pipeline)

2. Install dbt:
```bash
pip install dbt-postgres
```

3. Configure your profile in `~/.dbt/profiles.yml` pointing to your local PostgreSQL `real_estate` database 

4. Run all models:
```bash
dbt run
```

5. Run data quality tests:
```bash
dbt test
```