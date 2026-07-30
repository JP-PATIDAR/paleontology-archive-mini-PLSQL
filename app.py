from flask import Flask, render_template, request, redirect
from dbconnection import ConnectDB

app = Flask(__name__)

# Initialize database connection. 
db_connection = ConnectDB(password='Gcoea@2025')

@app.route('/')
def index():
    """Render the main form and display all existing records."""
    # Fetch data from all three tables
    records = db_connection.execute_read_query("SELECT * FROM dinosaurs ORDER BY dino_id DESC")
    sites = db_connection.execute_read_query("SELECT * FROM fossil_sites")
    excavations = db_connection.execute_read_query("SELECT * FROM excavations ORDER BY find_id DESC")
    
    # Pass all three tables to the HTML
    return render_template('index.html', dinosaurs=records, sites=sites, excavations=excavations)

@app.route('/submit', methods=['POST'])
def submit():
    """Process the discovery form and insert the new species into MySQL."""
    species = request.form.get('species_name')
    diet = request.form.get('diet')
    weight = request.form.get('weight')
    
    insert_query = """
        INSERT INTO dinosaurs (species_name, diet, estimated_weight_tons) 
        VALUES (%s, %s, %s)
    """
    db_connection.execute_write_query(insert_query, (species, diet, weight))
    
    return redirect('/')

@app.route('/delete/<int:dino_id>', methods=['POST'])
def delete(dino_id):
    """Delete a species and its associated excavation logs."""
    
    # Use the Stored Procedure instead of a direct DELETE
    query = "CALL SafeDeleteDinosaur(%s)"
    db_connection.execute_write_query(query, (dino_id,))
    
    return redirect('/')

@app.route('/log_excavation', methods=['POST'])
def log_excavation():
    """Trigger the MySQL Stored Procedure to log a new fossil find."""
    dino_id = request.form.get('dino_id')
    site_id = request.form.get('site_id')
    bone = request.form.get('bone_type')
    
    query = "CALL LogExcavation(%s, %s, %s)"
    db_connection.execute_write_query(query, (dino_id, site_id, bone))
    
    return redirect('/')

@app.route('/update_condition', methods=['POST'])
def update_condition():
    """Trigger the MySQL procedure to update a fossil's condition rating."""
    # 1. Grab the inputs the user typed into the webpage form
    find_id = request.form.get('find_id')
    new_rating = request.form.get('rating')
    
    # 2. Call the Stored Procedure and pass in the two variables
    query = "CALL UpdateConditionRating(%s, %s)"
    db_connection.execute_write_query(query, (find_id, new_rating))
    
    # 3. Refresh the page so the user sees the updated rating in the table
    return redirect('/')

@app.route('/show_site_summary', methods=['POST'])
def show_site_summary():
    """Trigger the MySQL Stored Procedure to get site summary."""
    site_id = request.form.get('site_id')
    
    query = "CALL GetSiteSummary(%s)"
    report_data = db_connection.execute_read_query(query, (site_id,))

    # Fetch all data again so the page doesn't break when refreshing
    records = db_connection.execute_read_query("SELECT * FROM dinosaurs ORDER BY dino_id DESC")
    sites = db_connection.execute_read_query("SELECT * FROM fossil_sites")
    excavations = db_connection.execute_read_query("SELECT * FROM excavations ORDER BY find_id DESC")
    
    # Render the page, including the summary variable and all three tables
    return render_template('index.html', dinosaurs=records, sites=sites, excavations=excavations, summary=report_data)

@app.route('/view_joined')
def view_joined():
    """Fetch joined data from all tables and render in a new page."""
    join_query = """
        SELECT e.find_id, d.species_name, f.location_name, e.bone_type, e.condition_rating
        FROM excavations e
        JOIN dinosaurs d ON e.dino_id = d.dino_id
        JOIN fossil_sites f ON e.site_id = f.site_id
    """
    joined_data = db_connection.execute_read_query(join_query)
    
    # Render a brand new HTML template for the new tab
    return render_template('joined_view.html', records=joined_data)    

if __name__ == '__main__':
    app.run(debug=True)
