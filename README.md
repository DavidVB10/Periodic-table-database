# Periodic Table Database

A Bash + PostgreSQL project built for the **freeCodeCamp Relational Database certification**. `element.sh` takes an element's atomic number, symbol or name and prints its type, atomic mass, melting point and boiling point from a PostgreSQL database.

## Usage

```bash
./element.sh 1
./element.sh H
./element.sh Hydrogen
```

The database can be rebuilt from the included dump:

```bash
psql -U postgres < periodic_table.sql
```

## What I practiced

- **Fixing and restructuring a relational database:** renamed columns, added `NOT NULL` and `UNIQUE` constraints, created a `types` table linked to `properties` through foreign keys, and cleaned up rows (inserting missing elements and deleting a non-existent one).
- **SQL:** `ALTER TABLE`, `UPDATE`, `INSERT`, `DELETE`, and `FULL JOIN ... USING` across three tables (`elements`, `properties`, `types`) to build each answer from a single query.
- **Bash scripting:** a reusable `PSQL` variable with flags for clean, script-friendly output; telling atomic numbers, symbols and names apart with regular expressions; validating input and checking that the element exists before querying; and parsing `psql` output with `while IFS="|" read`.
- **Backup and restore:** exporting the database with `pg_dump` so it can be rebuilt anywhere.
- **Git:** a `main` branch with small commits using `feat:` and `fix:` prefixes, and an executable script (`chmod +x`).

---

Built as part of the freeCodeCamp Relational Database certification.

