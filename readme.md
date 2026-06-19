\# Enterprise Incremental ETL Pipeline



\## Project Overview



This project demonstrates an enterprise-grade ETL pipeline that loads a single denormalized CSV source into multiple normalized parent-child PostgreSQL tables.



The pipeline performs:



\- Data Extraction from CSV

\- Data Transformation and Normalization

\- Incremental Loading

\- Duplicate Prevention

\- Metadata Tracking

\- Logging and Validation

\- Parent-Child Relational Loading



\---



\## Architecture



Raw CSV Source

&#x20;       |

&#x20;       v

Python ETL Pipeline

&#x20;       |

&#x20;       v

PostgreSQL Database

&#x20;       |

&#x20;       +---- Customers

&#x20;       |

&#x20;       +---- Orders

&#x20;       |

&#x20;       +---- Order Items

&#x20;       |

&#x20;       +---- Payments

&#x20;       |

&#x20;       +---- ETL Metadata



\---



\## Tech Stack



\- Python

\- Pandas

\- PostgreSQL

\- SQLAlchemy

\- Docker

\- Psycopg2



\---



\## Project Structure



enterprise-incremental-etl-pipeline/



├── data/

│   └── raw\_orders.csv

│

├── scripts/

│   └── etl\_pipeline.py

│

├── sql/

│   ├── create\_tables.sql

│   ├── create\_metadata\_table.sql

│   └── validation\_queries.sql

│

├── logs/

│   └── etl.log

│

├── screenshots/

│   ├── customers\_table.png

│   ├── orders\_table.png

│   ├── order\_items\_table.png

│   ├── payments\_table.png

│   ├── metadata\_table.png

│   ├── join\_query\_output.png

│   ├── incremental\_etl\_success.png

│   └── docker\_container.png

│

├── docker-compose.yml

├── requirements.txt

├── README.md

└── .gitignore



\---



\## Database Schema



\### Customers



| Column | Type |

|----------|----------|

| customer\_id | INT |

| customer\_name | VARCHAR |

| customer\_email | VARCHAR |



\### Orders



| Column | Type |

|----------|----------|

| order\_id | INT |

| order\_date | DATE |

| customer\_id | INT |



\### Order Items



| Column | Type |

|----------|----------|

| item\_id | SERIAL |

| order\_id | INT |

| product\_id | INT |

| product\_name | VARCHAR |

| quantity | INT |

| price | DECIMAL |



\### Payments



| Column | Type |

|----------|----------|

| payment\_id | INT |

| order\_id | INT |

| payment\_method | VARCHAR |

| payment\_amount | DECIMAL |



\### ETL Metadata



| Column | Type |

|----------|----------|

| id | SERIAL |

| last\_loaded\_date | DATE |



\---



\## Features



\### ETL Processing



\- CSV Extraction

\- Data Transformation

\- Parent Child Loading



\### Enterprise Features



\- Incremental ETL

\- Metadata Driven Loads

\- Duplicate Prevention

\- Validation Checks

\- Logging

\- Dockerized PostgreSQL



\### Data Modeling



\- Parent-Child Relationships

\- Foreign Keys

\- Referential Integrity



\---



\## Validation Queries



\### Customers



```sql

SELECT \* FROM customers;

```



\### Orders



```sql

SELECT \* FROM orders;

```



\### Order Items



```sql

SELECT \* FROM order\_items;

```



\### Payments



```sql

SELECT \* FROM payments;

```



\### Metadata



```sql

SELECT \* FROM etl\_metadata;

```



\### Parent Child Join



```sql

SELECT

&#x20;   c.customer\_name,

&#x20;   o.order\_id,

&#x20;   oi.product\_name,

&#x20;   p.payment\_method

FROM customers c

JOIN orders o

ON c.customer\_id = o.customer\_id

JOIN order\_items oi

ON o.order\_id = oi.order\_id

JOIN payments p

ON o.order\_id = p.order\_id;

```



\---



\## How To Run



\### Start PostgreSQL



```bash

docker compose up -d

```



\### Create Virtual Environment



```bash

python -m venv venv

```



\### Activate Environment



```bash

venv\\Scripts\\activate

```



\### Install Dependencies



```bash

pip install -r requirements.txt

```



\### Run ETL



```bash

python scripts\\etl\_pipeline.py

```



\---



\## Sample Output



```text

Metadata Updated

ENTERPRISE INCREMENTAL ETL COMPLETED

```



\---



\## Resume Highlights



\- Built an enterprise ETL pipeline using Python and PostgreSQL.

\- Implemented incremental data loading using metadata tracking.

\- Designed normalized parent-child relational data models.

\- Applied duplicate prevention and validation logic.

\- Containerized PostgreSQL using Docker.

\- Developed production-style ETL workflows using SQLAlchemy.



\---



\## Author



Sushanth Reddy

