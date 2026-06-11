# Library Management System

Python **Tkinter** desktop app with **MySQL** backend. Manage books, members, and loans with full CRUD.

## Project structure

```
Library Management System/
├── app/                      # Tkinter GUI (bonus)
│   ├── main.py
│   ├── db.py
│   └── config.py
├── database/
│   ├── schema.sql            # Tables (FIRST TIME ONLY)
│   ├── sample_data.sql       # 15-20 rows per table
│   ├── queries.sql           # Joins, aggregation, subqueries (safe)
│   └── views_triggers.sql    # 4 views + 3 triggers (safe)
├── VERIFICATION_REPORT.md    # DBMS requirements checklist
├── setup_database.bat
├── start_mysql.bat
├── run_app.bat
└── requirements.txt
```

**Protect your data:** Do not re-run `schema.sql` after data is loaded. Use `queries.sql` and `views_triggers.sql` anytime.

## Requirements

- Python 3.10+ ([python.org](https://www.python.org/downloads/) — enable **Add to PATH**)
- MySQL 8.4 at `C:\Program Files\MySQL\MySQL Server 8.4\`

## Quick start

1. **First time only:** double-click `setup_database.bat`
2. **Every time:** double-click `run_app.bat`

## VS Code

```powershell
.\setup_database.bat    # first time only
.\run_app.bat
```

Or press **F5** (runs `app/main.py`).

## Database settings

Edit `app/config.py` if your MySQL password is not empty:

```python
"user": "root",
"password": "",
"database": "library_db",
```

## App features

| Tab | Operations |
|-----|------------|
| Books | Add, view, update, delete books |
| Members | Add, view, update, delete members |
| Loans | Add, view, update, delete loans |

Select a table row → form fills → use **Add / Update / Delete / Refresh**.
