# Vehicle Rental Management System (DBMS Project)

A relational database management system designed and implemented for our **Database Management Systems (DBMS)** university course at **International Islamic University, Islamabad (IIUI)**. 

This project digitizes and streamlines daily rent-a-car operations—replacing manual registers with a structured, normalized database across two implementation phases: **MS Access** (Phase 1) and **MySQL** (Phase 2).

---

## Project Overview

In a traditional manual rent-a-car setup, tracking vehicle availability, customer records, driver assignments, and repair logs across paper registers often leads to scheduling conflicts, data duplication, and calculation errors. This system solves those issues using **five interlinked tables**:

1. **`Customers`**: Stores customer identification, driving license numbers, contact details, and addresses.
2. **`Vehicles`**: Tracks fleet inventory, brand/model, license plate numbers, daily rental rates, and current availability status (`Available` / `Rented`).
3. **`Drivers`**: Maintains driver profiles, commercial license numbers, phone numbers, and daily wage rates.
4. **`Rentals`**: Central transaction table linking customers, vehicles, and drivers for each booking along with start/end dates and total cost.
5. **`Maintenance`**: Logs vehicle servicing and repair history, including service dates, issue descriptions, and maintenance costs.

---

## Database Normalization (UNF to 3NF)

To eliminate data redundancy and maintain data integrity, the schema was normalized up to the **Third Normal Form (3NF)**:

* **Unnormalized Form (UNF):** Initially, storing all booking, customer, vehicle, driver, and maintenance data in a single flat table caused heavy data repetition on every booking.
* **First Normal Form (1NF):** Ensured every column holds atomic (single) values and assigned a unique **Primary Key** to each record.
* **Second Normal Form (2NF):** Removed partial dependencies by separating independent entities into their own tables (`Customers`, `Vehicles`, and `Drivers`), linking them via Foreign Keys.
* **Third Normal Form (3NF):** Eliminated transitive dependencies by isolating vehicle repair logs into the `Maintenance` table (linked via `Vehicle_ID`) and keeping only booking-specific attributes inside the `Rentals` table.

---

## Entity-Relationship Diagram (ERD) & Relationships

All relationships enforce **Referential Integrity** with **One-to-Many (`1 : ∞`)** cardinality:

* **`Customers` $\rightarrow$ `Rentals` (`1 : ∞`):** One customer can make multiple bookings over time, while each booking belongs to one customer.
* **`Vehicles` $\rightarrow$ `Rentals` (`1 : ∞`):** One vehicle can be rented out across multiple bookings, while each rental involves one specific vehicle.
* **`Drivers` $\rightarrow$ `Rentals` (`1 : ∞`):** One driver can be assigned to multiple trips, while each booking has one assigned driver.
* **`Vehicles` $\rightarrow$ `Maintenance` (`1 : ∞`):** One vehicle can have multiple maintenance records, while each service record belongs to one vehicle.

---

## Repository Structure

```text
vehicle-rental-management-system/
├── Vehicle_Rental_System.accdb   # Phase 1: Complete MS Access database with tables & relationships
├── Project_Report.pdf            # Phase 1: Formatted project report with ERD
├── vehicle_rental.sql            # Phase 2: MySQL DDL script (tables, data types & constraints)
├── Insert_data.sql               # Phase 2: Sample records for all 5 tables
└── README.md                     # Project documentation
```

---

## How to Run the Project

### Phase 1: Microsoft Access
1. Download `Vehicle_Rental_System.accdb`.
2. Open it in **Microsoft Access** and click **Enable Content** if prompted.
3. Navigate to **Database Tools > Relationships** to inspect the ERD and referential integrity rules, or open any table to view sample records.

### Phase 2: MySQL Workbench
1. Open **MySQL Workbench** and connect to your local MySQL server.
2. Open and execute **`vehicle_rental.sql`** to create the `vehicle_rental` database along with all tables, primary/foreign keys, `UNIQUE`, `CHECK`, and `DEFAULT` constraints.
3. Open and execute **`Insert_data.sql`** to populate all five tables with sample records.


---

## 📊 Repository Stats

[![Stars](https://img.shields.io/github/stars/hamzads077-ds/vehicle-rental-management-system?style=for-the-badge&logo=github&color=yellow)](https://github.com/hamzads077-ds/vehicle-rental-management-system/stargazers)
[![Forks](https://img.shields.io/github/forks/hamzads077-ds/vehicle-rental-management-system?style=for-the-badge&logo=github&color=blue)](https://github.com/hamzads077-ds/vehicle-rental-management-system/network/members)
[![Views](https://komarev.com/ghpvc/?username=hamzads077-vrms&style=for-the-badge&color=brightgreen&label=VIEWS)](https://github.com/hamzads077-ds/vehicle-rental-management-system)

