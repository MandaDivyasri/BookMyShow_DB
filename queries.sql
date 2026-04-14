SELECT 
    t.name AS theatre_name,
    m.title AS movie_name,
    m.language,
    s.show_date,
    st.start_time,
    st.end_time
FROM Show s
JOIN Movie m ON s.movie_id = m.movie_id
JOIN Screen sc ON s.screen_id = sc.screen_id
JOIN Theatre t ON sc.theatre_id = t.theatre_id
JOIN Show_Timing st ON s.show_id = st.show_id
WHERE t.theatre_id = 1
AND s.show_date = '2026-04-15';