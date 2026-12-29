
import sqlite3
from datetime import date

# DATABASE CONNECTION
conn = sqlite3.connect("students.db")
conn.execute("PRAGMA foreign_keys = ON")
cursor = conn.cursor()


# CREATE TABLES
cursor.execute("""
CREATE TABLE IF NOT EXISTS Students (
    student_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    age INTEGER NOT NULL,
    gender TEXT,
    email TEXT UNIQUE,
    department TEXT,
    admission_date TEXT
)
""")

cursor.execute("""
CREATE TABLE IF NOT EXISTS Marks (
    mark_id INTEGER PRIMARY KEY AUTOINCREMENT,
    student_id INTEGER,
    subject TEXT,
    marks REAL CHECK(marks >= 0 AND marks <= 100),
    FOREIGN KEY(student_id) REFERENCES Students(student_id)
    ON DELETE CASCADE
)
""")

cursor.execute("""
CREATE TABLE IF NOT EXISTS Attendance (
    attendance_id INTEGER PRIMARY KEY AUTOINCREMENT,
    student_id INTEGER,
    attendance_date TEXT,
    status TEXT CHECK(status IN ('Present','Absent')),
    FOREIGN KEY(student_id) REFERENCES Students(student_id)
    ON DELETE CASCADE
)
""")

conn.commit()


# ADD STUDENT
def add_student():
    print("\n--- ADD STUDENT ---")

    try:
        name = input("Enter Name: ").strip()
        age = int(input("Enter Age: "))

        if not name or age < 16:
            print("Invalid name or age!")
            return

        gender = input("Enter Gender: ")
        email = input("Enter Email: ").strip()
        department = input("Enter Department: ")

        cursor.execute("""
        INSERT INTO Students
        (name, age, gender, email, department, admission_date)
        VALUES (?, ?, ?, ?, ?, ?)
        """, (name, age, gender, email, department, str(date.today())))

        conn.commit()
        print("Student added successfully!")

    except ValueError:
        print("Age must be a number!")

    except sqlite3.IntegrityError:
        print("Email already exists or invalid data!")


# VIEW STUDENTS
def view_students():
    print("\n--- ALL STUDENTS ---")

    cursor.execute("SELECT * FROM Students")
    records = cursor.fetchall()

    if not records:
        print("No student records found.")
        return

    for row in records:
        print(row)


# SEARCH STUDENT
def search_student():
    print("\n--- SEARCH STUDENT ---")

    keyword = input("Enter Student ID or Name: ").strip()

    if not keyword:
        print("Please enter a search value.")
        return

    cursor.execute("""
    SELECT * FROM Students
    WHERE CAST(student_id AS TEXT) = ? OR name LIKE ?
    """, (keyword, f"%{keyword}%"))

    records = cursor.fetchall()

    for row in records:
        print(row)

    if not records:
        print("Student not found!")


# UPDATE STUDENT
def update_student():
    print("\n--- UPDATE STUDENT ---")

    try:
        student_id = int(input("Enter Student ID: "))

        cursor.execute("""
        SELECT * FROM Students WHERE student_id = ?
        """, (student_id,))

        if not cursor.fetchone():
            print("Student not found!")
            return

        name = input("Enter New Name: ").strip()
        age = int(input("Enter New Age: "))
        department = input("Enter New Department: ")

        if not name or age < 16:
            print("Invalid name or age!")
            return

        cursor.execute("""
        UPDATE Students
        SET name = ?, age = ?, department = ?
        WHERE student_id = ?
        """, (name, age, department, student_id))

        conn.commit()
        print("Student updated successfully!")

    except ValueError:
        print("Please enter a valid number!")


# DELETE STUDENT
def delete_student():
    print("\n--- DELETE STUDENT ---")

    try:
        student_id = int(input("Enter Student ID: "))

        cursor.execute("""
        DELETE FROM Students WHERE student_id = ?
        """, (student_id,))

        conn.commit()

        if cursor.rowcount > 0:
            print("Student deleted successfully!")
        else:
            print("Student not found!")

    except ValueError:
        print("Invalid Student ID!")


# ADD MARKS
def add_marks():
    print("\n--- ADD MARKS ---")

    try:
        student_id = int(input("Enter Student ID: "))

        cursor.execute(
            "SELECT student_id FROM Students WHERE student_id = ?",
            (student_id,)
        )

        if not cursor.fetchone():
            print("Student not found!")
            return

        subject = input("Enter Subject: ").strip()
        marks = float(input("Enter Marks (0-100): "))

        if not subject or not 0 <= marks <= 100:
            print("Invalid subject or marks!")
            return

        cursor.execute("""
        INSERT INTO Marks (student_id, subject, marks)
        VALUES (?, ?, ?)
        """, (student_id, subject, marks))

        conn.commit()
        print("Marks added successfully!")

    except ValueError:
        print("Invalid input!")


# CALCULATE GRADE
def calculate_grade(percentage):
    if percentage >= 90:
        return "A+"
    elif percentage >= 80:
        return "A"
    elif percentage >= 70:
        return "B"
    elif percentage >= 60:
        return "C"
    elif percentage >= 40:
        return "D"
    return "Fail"


# STUDENT RESULT
def student_result():
    print("\n--- STUDENT RESULT ---")

    try:
        student_id = int(input("Enter Student ID: "))

        cursor.execute("""
        SELECT name FROM Students WHERE student_id = ?
        """, (student_id,))

        student = cursor.fetchone()

        if not student:
            print("Student not found!")
            return

        cursor.execute("""
        SELECT subject, marks FROM Marks
        WHERE student_id = ?
        """, (student_id,))

        records = cursor.fetchall()

        if not records:
            print("No marks available!")
            return

        print("\nStudent:", student[0])

        for subject, marks in records:
            print(subject, ":", marks)

        total = sum(row[1] for row in records)
        percentage = total / len(records)
        grade = calculate_grade(percentage)

        print("Total Marks:", total)
        print("Percentage:", round(percentage, 2), "%")
        print("Grade:", grade)

    except ValueError:
        print("Invalid Student ID!")


# ATTENDANCE
def mark_attendance():
    print("\n--- MARK ATTENDANCE ---")

    try:
        student_id = int(input("Enter Student ID: "))

        cursor.execute(
            "SELECT student_id FROM Students WHERE student_id = ?",
            (student_id,)
        )

        if not cursor.fetchone():
            print("Student not found!")
            return

        status = input("Enter Present or Absent: ").strip().title()

        if status not in ("Present", "Absent"):
            print("Invalid attendance status!")
            return

        cursor.execute("""
        INSERT INTO Attendance
        (student_id, attendance_date, status)
        VALUES (?, ?, ?)
        """, (student_id, str(date.today()), status))

        conn.commit()
        print("Attendance marked successfully!")

    except ValueError:
        print("Invalid Student ID!")


# TOPPER REPORT
def topper_report():
    print("\n--- TOPPER REPORT ---")

    cursor.execute("""
    SELECT s.name, AVG(m.marks) AS percentage
    FROM Students s
    JOIN Marks m ON s.student_id = m.student_id
    GROUP BY s.student_id, s.name
    ORDER BY percentage DESC
    """)

    records = cursor.fetchall()

    if not records:
        print("No marks available!")
        return

    for rank, (name, percentage) in enumerate(records, start=1):
        print(rank, name, round(percentage, 2), "%")


# MAIN MENU
def main_menu():

    while True:

        print("\n================================")
        print("   STUDENT MANAGEMENT SYSTEM")
        print("================================")

        print("1. Add Student")
        print("2. View Students")
        print("3. Search Student")
        print("4. Update Student")
        print("5. Delete Student")
        print("6. Add Marks")
        print("7. Student Result")
        print("8. Mark Attendance")
        print("9. Topper Report")
        print("10. Exit")

        choice = input("\nEnter Your Choice: ")

        if choice == "1":
            add_student()

        elif choice == "2":
            view_students()

        elif choice == "3":
            search_student()

        elif choice == "4":
            update_student()

        elif choice == "5":
            delete_student()

        elif choice == "6":
            add_marks()

        elif choice == "7":
            student_result()

        elif choice == "8":
            mark_attendance()

        elif choice == "9":
            topper_report()

        elif choice == "10":
            print("Thank you for using Student Management System!")
            break

        else:
            print("Invalid Choice! Try Again.")


main_menu()
conn.close()
