SELECT 
    s.student_id,
    s.last_name,
    s.first_name,
    s.group_number AS broken_group
FROM groups g
RIGHT JOIN students s ON g.group_number = s.group_number
WHERE g.group_number IS NULL;