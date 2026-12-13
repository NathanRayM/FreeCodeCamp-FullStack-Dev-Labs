# Build A World Cup Database ⚽

A PostgreSQL database built for freeCodeCamp’s Build a World Cup Database certification project. This project combines relational database design, Bash scripting, and SQL queries to import and explore match results from the 2014 and 2018 World Cups.

## Database Structure

| Table   | Description                               | Rows |
| ------- | ----------------------------------------- | ---: |
| `teams` | Unique teams appearing in the dataset     |   24 |
| `games` | Match results linked to both participants |   32 |

The tables connect through two foreign keys:

- `games.winner_id` → `teams.team_id`
- `games.opponent_id` → `teams.team_id`

Both tables use automatically generated primary keys. Team names must be unique, and all columns require non-null values.

## Project Files

| File                  | Description                                           |
| --------------------- | ----------------------------------------------------- |
| `worldcup.sql`        | Database structure and data exported with `pg_dump`   |
| `insert_data.sh`      | Reads `games.csv` and inserts teams and match results |
| `queries.sh`          | Runs SQL queries and prints the required results      |
| `games.csv`           | Source match data provided by freeCodeCamp            |
| `expected_output.txt` | Expected results used to verify query output          |

The import script clears existing data before loading the CSV. It looks up team IDs instead of hard-coding them and inserts each unique team only once.

## Skills Practiced

- Creating tables with `SERIAL`, `INT`, and `VARCHAR` columns
- Defining primary keys, foreign keys, and constraints
- Reading CSV data with Bash loops and `IFS`
- Using variables, conditionals, and command substitution
- Running PostgreSQL queries from Bash
- Querying related records with `JOIN`, `DISTINCT`, and `ORDER BY`
- Calculating results with `SUM`, `AVG`, `ROUND`, `MAX`, and `COUNT`
- Filtering records with `WHERE` and `LIKE`
- Comparing script output with `diff`
- Exporting a database with `pg_dump`

## Restore the Database

```bash
psql -U postgres < worldcup.sql
```

This command follows the freeCodeCamp project environment’s setup. The dump references the `freecodecamp` role, which must exist when restoring elsewhere.

**The dump includes commands to drop and recreate `worldcup`. Back up any existing database with that name before restoring.**

## Run the Scripts

From the project directory, with `games.csv` present and the database structure already created:

```bash
chmod +x insert_data.sh queries.sh
./insert_data.sh
./queries.sh
```

**Running `insert_data.sh` clears the existing rows in `games` and `teams` before reloading the data.**

To compare query results with the expected output:

```bash
./queries.sh > actual_output.txt
diff -u expected_output.txt actual_output.txt
```

No output from `diff` means the files match exactly.

## Data Notes

The dataset contains 32 matches from the 2014 and 2018 World Cups, covering the round of 16 through the final, including third-place matches. It does not include group-stage matches or every team that participated in those tournaments.
