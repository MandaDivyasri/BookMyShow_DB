# 🎬 BookMyShow Database Design

## 📖 Description

This project models a movie ticket booking system similar to BookMyShow.
It allows users to view movies, theatres, and show timings for a given date.

---

## 🧱 Entities & Tables

* **Theatre** → Stores theatre details
* **Screen** → Screens inside a theatre
* **Movie** → Movie details
* **Shows** → Movie scheduled on a specific date *(renamed from `Show` to avoid SQL keyword conflict)*
* **Show_Timing** → Timings for each show

---

## 🔄 Normalization

* **1NF** → Removed repeating groups (multiple timings separated)
* **2NF** → Removed partial dependency (movie, theatre separated)
* **3NF** → Removed transitive dependency (movie details not stored in show table)
* **BCNF** → All determinants are candidate keys

---

## 🧪 Sample Data

Sample data is provided in `sample_data.sql`.

---

## 🔍 Query (P2)

Fetch all shows for a given theatre and date:

```sql
SELECT 
    t.name AS theatre_name,
    m.title AS movie_name,
    m.language,
    s.show_date,
    st.start_time,
    st.end_time
FROM Shows s
JOIN Movie m ON s.movie_id = m.movie_id
JOIN Screen sc ON s.screen_id = sc.screen_id
JOIN Theatre t ON sc.theatre_id = t.theatre_id
JOIN Show_Timing st ON s.show_id = st.show_id
WHERE t.theatre_id = 1
AND s.show_date = '2026-04-15'
ORDER BY m.title, st.start_time;
```

---

## 🚀 How to Run

1. Run `schema.sql`
2. Run `sample_data.sql`
3. Run queries from `queries.sql`

---

## 📸 Output Screenshot

![Output](image.png)

---

## 💻 Execution Note

The SQL queries were tested using an online SQL editor (DB Fiddle) and are compatible with MySQL 8.

I have test this using BD Fiddle. 



