SELECT 
    g.group_number,
    g.group_name,
    s.student_id,
    s.last_name,
    s.first_name
FROM groups g
LEFT JOIN students s ON g.group_number = s.group_number
ORDER BY g.group_number;