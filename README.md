# Hospital Management System 🏥

This repository contains a comprehensive Hospital Management System database project. It includes the database schema, sample data, and a variety of SQL queries to demonstrate its functionality. This project is designed to manage various aspects of a hospital's operations, including patient information, doctor schedules, appointments, billing, and more.

-----

## 📋 Table of Contents

  * [Project Overview](https://www.google.com/search?q=%23project-overview)
  * [Database Schema](https://www.google.com/search?q=%23database-schema)
  * [SQL Queries](https://www.google.com/search?q=%23sql-queries)
  * [Technologies Used](https://www.google.com/search?q=%23technologies-used)
  * [How to Use](https://www.google.com/search?q=%23how-to-use)
  * [Author](https://www.google.com/search?q=%23author)

-----

## 📝 Project Overview

The Hospital Management System is a relational database designed to streamline hospital operations. The system is built around a MySQL database and includes tables for managing patients, doctors, treatments, appointments, and more. This repository provides the complete SQL script to create and populate the database, along with a series of queries to extract meaningful information from it.

### Key Features:

  * **Patient Management:** Tracks patient information, including personal details, admission and discharge dates, and medical conditions.
  * **Doctor and Staff Management:** Manages information about doctors, nurses, and other staff members, including their specializations and schedules.
  * **Appointment Scheduling:** Facilitates the scheduling and management of patient appointments with doctors.
  * **Treatment and Billing:** Records patient treatments, medical procedures, and generates billing information.
  * **Insurance Management:** Keeps track of patient insurance information and coverage details.

-----


    
## 📊 Database Schema

The database schema is designed to be robust and scalable, with a total of 14 tables. The entity-relationship (ER) diagram below provides a visual representation of the database structure.

### Tables:

The database consists of the following tables:

  * `Patients`
  * `Doctors`
  * `Treatments`
  * `Rooms`
  * `Medications`
  * `MedicalProcedures`
  * `Billing`
  * `Departments`
  * `Nurses`
  * `LabTests`
  * `Appointments`
  * `Insurance`
  * `Shifts`

For a detailed view of the schema, please refer to the `Hosp_mgmt.sql` file.

-----
-----
ER DIAGRAM:
![ER_Hosp_page-0001](https://github.com/user-attachments/assets/28c3c446-7ade-4c18-879a-016c993f7a87)

-----
## 💻 SQL Queries

This project includes a SQL file (`Hosp_mgmt.sql`) with a variety of queries that demonstrate how to interact with the database. The queries cover a range of operations, from simple data retrieval to more complex joins and aggregations.

### Example Queries:

  * **Retrieve all patients**
  * **Update a patient's condition**
  * **Calculate the total billing for each patient**
  * **Count the number of patients by gender**
  * **List doctors with more than 15 years of experience**
  * **Get the total number of appointments for each doctor**

The results of these queries are available in the `.csv` and `.json` files in this repository.

-----

## 🛠️ Technologies Used

  * **Database:** MySQL
  * **Data Formats:** SQL, CSV, JSON

-----

## 🚀 How to Use

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/gireesh27/hospital-mgmt.git
    ```
2.  **Set up the database:**
      * Make sure you have a MySQL server installed and running.
      * Create a new database.
      * Import the `Hosp_mgmt.sql` file to create the tables and insert the sample data.
3.  **Run the queries:**
      * You can run the queries in the `Hosp_mgmt.sql` file using a MySQL client or any database tool that supports MySQL.

-----

## 👨‍💻 Author

  * **Gireesh** - [gireesh27](https://www.google.com/search?q=https://github.com/gireesh27)
