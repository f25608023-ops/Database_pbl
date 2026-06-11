"""Simple MySQL helper for the Library Management System GUI."""
import mysql.connector
from mysql.connector import Error
from config import DB_CONFIG


def get_connection():
    """Connect to MySQL. Raises Error if server is down."""
    return mysql.connector.connect(**DB_CONFIG)


def run_query(sql, params=None, fetch=False):
    """Run INSERT/UPDATE/DELETE or SELECT."""
    conn = get_connection()
    cursor = conn.cursor()
    try:
        cursor.execute(sql, params or ())
        if fetch:
            rows = cursor.fetchall()
            cols = [d[0] for d in cursor.description]
            return cols, rows
        conn.commit()
        return cursor.lastrowid
    finally:
        cursor.close()
        conn.close()
