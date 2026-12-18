SELECT 
    g.group_number,
    g.group_name,
    s.student_id,
    s.last_name,
    s.first_name,
    s.group_number AS student_group
FROM groups g
RIGHT JOIN students s ON g.group_number = s.group_number
ORDER BY s.student_id;