--1
SELECT
    l.building,
    l.room,
    COUNT(*) AS numsections
FROM
         sections s
    JOIN location l ON s.locationid = l.locationid
    JOIN courses  c ON s.courseid = c.courseid
WHERE
        c.subjectcode = 'WEB'
    AND l.building != 'OL'
GROUP BY
    l.building,
    l.room
HAVING
    COUNT(*) = (
        SELECT
            MAX(numsections)
        FROM
            (
                SELECT
                    COUNT(*) AS numsections
                FROM
                         sections s
                    JOIN location l ON s.locationid = l.locationid
                    JOIN courses  c ON s.courseid = c.courseid
                WHERE
                        c.subjectcode = 'WEB'
                    AND l.building != 'OL'
                GROUP BY
                    l.building,
                    l.room
            )
    )
ORDER BY
    l.building,
    l.room;

--2
