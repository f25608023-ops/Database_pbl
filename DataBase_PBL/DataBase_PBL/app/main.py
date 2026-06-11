"""
Library Management System - Tkinter Desktop Application
CRUD: Books, Members, Loans
"""
import tkinter as tk
from tkinter import ttk, messagebox
from datetime import date, timedelta

from db import get_connection, run_query
from mysql.connector import Error


class CrudTab:
    """Reusable tab: table + form + CRUD buttons."""

    def __init__(self, parent, title, columns, load_fn, insert_fn, update_fn, delete_fn, field_defs):
        self.frame = ttk.Frame(parent, padding=8)
        self.columns = columns
        self.load_fn = load_fn
        self.insert_fn = insert_fn
        self.update_fn = update_fn
        self.delete_fn = delete_fn
        self.field_defs = field_defs  # list of (label, key, widget_type)
        self.entries = {}
        self.selected_id = None

        ttk.Label(self.frame, text=title, font=("Segoe UI", 12, "bold")).pack(anchor="w")

        # Table
        table_frame = ttk.Frame(self.frame)
        table_frame.pack(fill="both", expand=True, pady=6)
        self.tree = ttk.Treeview(table_frame, columns=columns, show="headings", height=10)
        for col in columns:
            self.tree.heading(col, text=col.replace("_", " ").title())
            self.tree.column(col, width=100, anchor="center")
        scroll = ttk.Scrollbar(table_frame, orient="vertical", command=self.tree.yview)
        self.tree.configure(yscrollcommand=scroll.set)
        self.tree.pack(side="left", fill="both", expand=True)
        scroll.pack(side="right", fill="y")
        self.tree.bind("<<TreeviewSelect>>", self.on_select)

        # Form
        form = ttk.LabelFrame(self.frame, text="Form", padding=8)
        form.pack(fill="x", pady=4)
        row = 0
        for label, key, wtype in field_defs:
            ttk.Label(form, text=label + ":").grid(row=row, column=0, sticky="e", padx=4, pady=3)
            if wtype == "combo":
                var = tk.StringVar()
                ent = ttk.Combobox(form, textvariable=var, width=28, state="readonly")
            else:
                ent = ttk.Entry(form, width=30)
                var = None
            ent.grid(row=row, column=1, sticky="w", pady=3)
            self.entries[key] = (ent, var, wtype)
            row += 1

        # Buttons
        btn_frame = ttk.Frame(self.frame)
        btn_frame.pack(fill="x", pady=6)
        ttk.Button(btn_frame, text="Refresh", command=self.refresh).pack(side="left", padx=4)
        ttk.Button(btn_frame, text="Add", command=self.add).pack(side="left", padx=4)
        ttk.Button(btn_frame, text="Update", command=self.update).pack(side="left", padx=4)
        ttk.Button(btn_frame, text="Delete", command=self.delete).pack(side="left", padx=4)
        ttk.Button(btn_frame, text="Clear", command=self.clear_form).pack(side="left", padx=4)

    def get_values(self):
        data = {}
        for key, (ent, var, wtype) in self.entries.items():
            if wtype == "combo":
                data[key] = var.get().strip()
            else:
                data[key] = ent.get().strip()
        return data

    def set_values(self, data):
        for key, (ent, var, wtype) in self.entries.items():
            val = data.get(key, "")
            if wtype == "combo":
                var.set(str(val) if val is not None else "")
            else:
                ent.delete(0, tk.END)
                ent.insert(0, str(val) if val is not None else "")

    def clear_form(self):
        self.selected_id = None
        self.set_values({})

    def on_select(self, _event=None):
        sel = self.tree.selection()
        if not sel:
            return
        self.selected_id = self.tree.item(sel[0])["values"][0]
        self.load_row(self.selected_id)

    def refresh(self):
        self.tree.delete(*self.tree.get_children())
        for row in self.load_fn():
            self.tree.insert("", "end", values=row)

    def load_row(self, row_id):
        pass  # overridden in subclasses if needed

    def add(self):
        try:
            self.insert_fn(self.get_values())
            messagebox.showinfo("Success", "Record added.")
            self.refresh()
            self.clear_form()
        except Error as e:
            messagebox.showerror("Database Error", str(e))
        except Exception as e:
            messagebox.showerror("Error", str(e))

    def update(self):
        if self.selected_id is None:
            messagebox.showwarning("Select Row", "Click a row in the table first.")
            return
        try:
            self.update_fn(self.selected_id, self.get_values())
            messagebox.showinfo("Success", "Record updated.")
            self.refresh()
        except Error as e:
            messagebox.showerror("Database Error", str(e))
        except Exception as e:
            messagebox.showerror("Error", str(e))

    def delete(self):
        if self.selected_id is None:
            messagebox.showwarning("Select Row", "Click a row in the table first.")
            return
        if not messagebox.askyesno("Confirm", "Delete this record?"):
            return
        try:
            self.delete_fn(self.selected_id)
            messagebox.showinfo("Success", "Record deleted.")
            self.refresh()
            self.clear_form()
        except Error as e:
            messagebox.showerror("Database Error", str(e))
        except Exception as e:
            messagebox.showerror("Error", str(e))


class LibraryApp:
    def __init__(self, root):
        self.root = root
        self.root.title("Library Management System")
        self.root.geometry("1050x620")
        self.root.minsize(900, 500)

        # Test connection on start
        try:
            get_connection().close()
        except Error:
            messagebox.showerror(
                "Cannot Connect to MySQL",
                "Start MySQL first:\n\n1. Double-click start_mysql.bat\n"
                "2. Double-click RUN_PROJECT.bat\n3. Run this app again.",
            )
            root.destroy()
            return

        header = ttk.Label(
            root,
            text="Library Management System",
            font=("Segoe UI", 13, "bold"),
        )
        header.pack(pady=8)

        notebook = ttk.Notebook(root)
        notebook.pack(fill="both", expand=True, padx=10, pady=5)

        self.setup_books_tab(notebook)
        self.setup_members_tab(notebook)
        self.setup_loans_tab(notebook)

        status = ttk.Label(root, text="Connected to library_db on localhost", foreground="green")
        status.pack(pady=4)

    # ---------- BOOKS CRUD ----------
    def setup_books_tab(self, notebook):
        self.categories = self._load_categories()
        self.publishers = self._load_publishers()

        def load_books():
            cols, rows = run_query(
                """
                SELECT b.book_id, b.isbn, b.title, c.name, b.total_copies,
                       b.available_copies, b.shelf_location
                FROM Book b
                JOIN Category c ON b.category_id = c.category_id
                ORDER BY b.book_id
                """,
                fetch=True,
            )
            return rows

        def insert_book(data):
            cat_id = self.categories.get(data["category"])
            pub_name = data.get("publisher", "")
            pub_id = self.publishers.get(pub_name) if pub_name else None
            run_query(
                """
                INSERT INTO Book (isbn, title, category_id, publisher_id, publish_year,
                    edition, language, total_copies, available_copies, shelf_location)
                VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s,%s)
                """,
                (
                    data["isbn"],
                    data["title"],
                    cat_id,
                    pub_id,
                    data["publish_year"] or None,
                    data["edition"] or None,
                    data["language"] or "English",
                    int(data["total_copies"] or 1),
                    int(data["available_copies"] or 1),
                    data["shelf_location"] or None,
                ),
            )

        def update_book(book_id, data):
            cat_id = self.categories.get(data["category"])
            pub_name = data.get("publisher", "")
            pub_id = self.publishers.get(pub_name) if pub_name else None
            run_query(
                """
                UPDATE Book SET isbn=%s, title=%s, category_id=%s, publisher_id=%s,
                    publish_year=%s, edition=%s, language=%s, total_copies=%s,
                    available_copies=%s, shelf_location=%s
                WHERE book_id=%s
                """,
                (
                    data["isbn"],
                    data["title"],
                    cat_id,
                    pub_id,
                    data["publish_year"] or None,
                    data["edition"] or None,
                    data["language"] or "English",
                    int(data["total_copies"] or 1),
                    int(data["available_copies"] or 1),
                    data["shelf_location"] or None,
                    book_id,
                ),
            )

        def delete_book(book_id):
            run_query("DELETE FROM Book WHERE book_id=%s", (book_id,))

        fields = [
            ("ISBN", "isbn", "entry"),
            ("Title", "title", "entry"),
            ("Category", "category", "combo"),
            ("Publisher", "publisher", "combo"),
            ("Publish Year", "publish_year", "entry"),
            ("Edition", "edition", "entry"),
            ("Language", "language", "entry"),
            ("Total Copies", "total_copies", "entry"),
            ("Available Copies", "available_copies", "entry"),
            ("Shelf Location", "shelf_location", "entry"),
        ]

        tab = CrudTab(
            notebook,
            "Books - Create | Read | Update | Delete",
            ("book_id", "isbn", "title", "category", "total_copies", "available_copies", "shelf"),
            load_books,
            insert_book,
            update_book,
            delete_book,
            fields,
        )
        tab.entries["category"][0]["values"] = list(self.categories.keys())
        tab.entries["publisher"][0]["values"] = [""] + list(self.publishers.keys())

        def load_row(book_id):
            _, rows = run_query(
                """
                SELECT b.isbn, b.title, c.name, p.name, b.publish_year, b.edition,
                       b.language, b.total_copies, b.available_copies, b.shelf_location
                FROM Book b
                JOIN Category c ON b.category_id = c.category_id
                LEFT JOIN Publisher p ON b.publisher_id = p.publisher_id
                WHERE b.book_id=%s
                """,
                (book_id,),
                fetch=True,
            )
            if rows:
                r = rows[0]
                tab.set_values(
                    {
                        "isbn": r[0],
                        "title": r[1],
                        "category": r[2],
                        "publisher": r[3] or "",
                        "publish_year": r[4],
                        "edition": r[5],
                        "language": r[6],
                        "total_copies": r[7],
                        "available_copies": r[8],
                        "shelf_location": r[9],
                    }
                )

        tab.load_row = load_row
        notebook.add(tab.frame, text="Books")
        tab.refresh()

    # ---------- MEMBERS CRUD ----------
    def setup_members_tab(self, notebook):
        def load_members():
            _, rows = run_query(
                """
                SELECT m.member_id, p.full_name, p.email, p.phone,
                       m.membership_type, m.status, m.fine_balance
                FROM Member m
                JOIN Person p ON m.person_id = p.person_id
                ORDER BY m.member_id
                """,
                fetch=True,
            )
            return rows

        def insert_member(data):
            person_id = run_query(
                """
                INSERT INTO Person (full_name, email, phone, address, gender)
                VALUES (%s,%s,%s,%s,%s)
                """,
                (
                    data["full_name"],
                    data["email"],
                    data["phone"] or None,
                    data["address"] or None,
                    data["gender"] or "M",
                ),
            )
            run_query(
                """
                INSERT INTO Member (person_id, membership_type, membership_start,
                    membership_end, status, fine_balance)
                VALUES (%s,%s,%s,%s,%s,%s)
                """,
                (
                    person_id,
                    data["membership_type"],
                    data["membership_start"],
                    data["membership_end"],
                    data["status"],
                    float(data["fine_balance"] or 0),
                ),
            )

        def update_member(member_id, data):
            _, rows = run_query(
                "SELECT person_id FROM Member WHERE member_id=%s",
                (member_id,),
                fetch=True,
            )
            person_id = rows[0][0]
            run_query(
                """
                UPDATE Person SET full_name=%s, email=%s, phone=%s, address=%s, gender=%s
                WHERE person_id=%s
                """,
                (
                    data["full_name"],
                    data["email"],
                    data["phone"] or None,
                    data["address"] or None,
                    data["gender"] or "M",
                    person_id,
                ),
            )
            run_query(
                """
                UPDATE Member SET membership_type=%s, membership_start=%s,
                    membership_end=%s, status=%s, fine_balance=%s
                WHERE member_id=%s
                """,
                (
                    data["membership_type"],
                    data["membership_start"],
                    data["membership_end"],
                    data["status"],
                    float(data["fine_balance"] or 0),
                    member_id,
                ),
            )

        def delete_member(member_id):
            _, rows = run_query(
                "SELECT person_id FROM Member WHERE member_id=%s",
                (member_id,),
                fetch=True,
            )
            run_query("DELETE FROM Person WHERE person_id=%s", (rows[0][0],))

        fields = [
            ("Full Name", "full_name", "entry"),
            ("Email", "email", "entry"),
            ("Phone", "phone", "entry"),
            ("Address", "address", "entry"),
            ("Gender (M/F/O)", "gender", "entry"),
            ("Membership Type", "membership_type", "combo"),
            ("Start Date (YYYY-MM-DD)", "membership_start", "entry"),
            ("End Date (YYYY-MM-DD)", "membership_end", "entry"),
            ("Status", "status", "combo"),
            ("Fine Balance", "fine_balance", "entry"),
        ]

        tab = CrudTab(
            notebook,
            "Members - Create | Read | Update | Delete",
            ("member_id", "full_name", "email", "phone", "membership_type", "status", "fine_balance"),
            load_members,
            insert_member,
            update_member,
            delete_member,
            fields,
        )
        tab.entries["membership_type"][0]["values"] = ("Standard", "Premium", "Student")
        tab.entries["status"][0]["values"] = ("Active", "Expired", "Suspended")

        def load_row(member_id):
            _, rows = run_query(
                """
                SELECT p.full_name, p.email, p.phone, p.address, p.gender,
                       m.membership_type, m.membership_start, m.membership_end,
                       m.status, m.fine_balance
                FROM Member m
                JOIN Person p ON m.person_id = p.person_id
                WHERE m.member_id=%s
                """,
                (member_id,),
                fetch=True,
            )
            if rows:
                r = rows[0]
                tab.set_values(
                    {
                        "full_name": r[0],
                        "email": r[1],
                        "phone": r[2],
                        "address": r[3],
                        "gender": r[4],
                        "membership_type": r[5],
                        "membership_start": r[6],
                        "membership_end": r[7],
                        "status": r[8],
                        "fine_balance": r[9],
                    }
                )

        tab.load_row = load_row
        notebook.add(tab.frame, text="Members")
        tab.refresh()

    # ---------- LOANS CRUD ----------
    def setup_loans_tab(self, notebook):
        def load_loans():
            _, rows = run_query(
                """
                SELECT l.loan_id, p.full_name, b.title, l.issue_date, l.due_date,
                       l.status, l.fine_amount
                FROM Loan l
                JOIN Member m ON l.member_id = m.member_id
                JOIN Person p ON m.person_id = p.person_id
                JOIN Book b ON l.book_id = b.book_id
                ORDER BY l.loan_id DESC
                """,
                fetch=True,
            )
            return rows

        def insert_loan(data):
            run_query(
                """
                INSERT INTO Loan (member_id, book_id, staff_id, issue_date, due_date, status, fine_amount)
                VALUES (%s,%s,%s,%s,%s,%s,%s)
                """,
                (
                    int(data["member_id"]),
                    int(data["book_id"]),
                    int(data["staff_id"]),
                    data["issue_date"],
                    data["due_date"],
                    data["status"],
                    float(data["fine_amount"] or 0),
                ),
            )

        def update_loan(loan_id, data):
            ret = data.get("return_date", "")
            run_query(
                """
                UPDATE Loan SET member_id=%s, book_id=%s, staff_id=%s, issue_date=%s,
                    due_date=%s, return_date=%s, status=%s, fine_amount=%s
                WHERE loan_id=%s
                """,
                (
                    int(data["member_id"]),
                    int(data["book_id"]),
                    int(data["staff_id"]),
                    data["issue_date"],
                    data["due_date"],
                    ret if ret else None,
                    data["status"],
                    float(data["fine_amount"] or 0),
                    loan_id,
                ),
            )

        def delete_loan(loan_id):
            run_query("DELETE FROM Loan WHERE loan_id=%s", (loan_id,))

        today = date.today().isoformat()
        due = (date.today() + timedelta(days=14)).isoformat()

        fields = [
            ("Member ID", "member_id", "entry"),
            ("Book ID", "book_id", "entry"),
            ("Staff ID", "staff_id", "entry"),
            ("Issue Date", "issue_date", "entry"),
            ("Due Date", "due_date", "entry"),
            ("Return Date", "return_date", "entry"),
            ("Status", "status", "combo"),
            ("Fine Amount", "fine_amount", "entry"),
        ]

        tab = CrudTab(
            notebook,
            "Loans - Create | Read | Update | Delete",
            ("loan_id", "member_name", "book_title", "issue_date", "due_date", "status", "fine_amount"),
            load_loans,
            insert_loan,
            update_loan,
            delete_loan,
            fields,
        )
        tab.entries["status"][0]["values"] = ("Active", "Returned", "Overdue", "Lost")
        tab.set_values(
            {"issue_date": today, "due_date": due, "status": "Active", "staff_id": "1", "fine_amount": "0"}
        )

        def load_row(loan_id):
            _, rows = run_query(
                """
                SELECT member_id, book_id, staff_id, issue_date, due_date,
                       return_date, status, fine_amount
                FROM Loan WHERE loan_id=%s
                """,
                (loan_id,),
                fetch=True,
            )
            if rows:
                r = rows[0]
                tab.set_values(
                    {
                        "member_id": r[0],
                        "book_id": r[1],
                        "staff_id": r[2],
                        "issue_date": r[3],
                        "due_date": r[4],
                        "return_date": r[5] or "",
                        "status": r[6],
                        "fine_amount": r[7],
                    }
                )

        tab.load_row = load_row
        notebook.add(tab.frame, text="Loans")
        tab.refresh()

    def _load_categories(self):
        _, rows = run_query("SELECT category_id, name FROM Category", fetch=True)
        return {name: cid for cid, name in rows}

    def _load_publishers(self):
        _, rows = run_query("SELECT publisher_id, name FROM Publisher", fetch=True)
        return {name: pid for pid, name in rows}


def main():
    root = tk.Tk()
    LibraryApp(root)
    root.mainloop()


if __name__ == "__main__":
    main()

