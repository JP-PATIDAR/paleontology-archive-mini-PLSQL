import mysql.connector
from mysql.connector import Error

class ConnectDB:
    def __init__(self, host='localhost', database='paleontology_archive', user='root', password='Gcoea@2025'):
        self.host = host
        self.database = database
        self.user = user
        self.password = password
        self.connection = None

    def connect(self):
        try:
            self.connection = mysql.connector.connect(
                host=self.host,
                database=self.database,
                user=self.user,
                password=self.password
            )
            if self.connection.is_connected():
                return True
        except Error as e:
            print(f"Error while connecting to MySQL: {e}")
            return False

    def execute_read_query(self, query, params=None):
        """Execute a SELECT query or a CALL procedure and return results."""
        if not self.connection or not self.connection.is_connected():
            self.connect()
            
        cursor = self.connection.cursor(dictionary=True)
        try:
            cursor.execute(query, params)
            
            # --- THIS IS THE CRITICAL FIX FOR STORED PROCEDURES ---
            if query.strip().upper().startswith("CALL"):
                for result in cursor.stored_results():
                    return result.fetchall()
            # ------------------------------------------------------
                    
            result = cursor.fetchall()
            return result
        except Error as e:
            print(f"Error executing read query: {e}")
            return None
        finally:
            cursor.close()

    def execute_write_query(self, query, params=None):
        if not self.connection or not self.connection.is_connected():
            self.connect()
            
        cursor = self.connection.cursor()
        try:
            cursor.execute(query, params)
            self.connection.commit()
            return cursor.lastrowid
        except Error as e:
            print(f"Error executing write query: {e}")
            self.connection.rollback()
            return None
        finally:
            cursor.close()