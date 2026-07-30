# Paleontology Excavation Archive 🦖

A full-stack web application designed to track and manage dinosaur species, active dig sites, and fossil excavation logs. 

This project serves as a comprehensive data entry portal and master database for paleontology teams to record their findings in the field.

## Screenshots

**Main Dashboard & Data Entry Form:**
![Main Dashboard](dashboard.png)
![Main Dashboard](dashboard2.png)


**Master Excavation Log:**
![Joined Database View](master_log.png)

## Features
* **Species Registry:** Register new dinosaur species with their diet and estimated weight.
* **Dig Site Directory:** Manage geological locations and active excavation zones.
* **Fossil Logging:** Record individual bone discoveries and rate their preservation condition.
* **Automated Reporting:** Generate site summaries calculating total fossils recovered per geological formation.
* **Master Excavation Log:** View a comprehensive, dynamically joined database of all finds mapped to their respective species and sites.

## Tech Stack
* **Backend:** Python, Flask
* **Database:** MySQL (Structured with relational tables and Stored Procedures)
* **Frontend:** HTML5, CSS3, Jinja2 Templating

## Repository Structure
* `app.py`: The main Flask application handling routing and backend logic.
* `dbconnection.py`: Secure MySQL database connector.
* `01_table_schema.sql` / `02_Data_insertion.sql` / `03_stored_procedure.sql`: Database blueprints and sample data.
* `templates/`: Contains the frontend HTML interfaces.

## How to Run Locally
1. Clone this repository.
2. Run the provided `.sql` scripts in your MySQL environment to build the database.
3. Update the database credentials in `dbconnection.py`.
4. Install the required Python libraries: `pip install -r requirements.txt`
5. Run the server: `python app.py`
