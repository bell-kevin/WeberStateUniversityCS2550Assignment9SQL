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
SELECT DISTINCT
    p.firstname AS proffirst,
    p.lastname  AS proflast,
    s.firstname AS studentfirst,
    s.lastname  AS studentlast
FROM
         professor p
    INNER JOIN sections     sec ON p.professorid = sec.professorid
    INNER JOIN courses      c ON sec.courseid = c.courseid
    INNER JOIN registration r ON sec.sectionid = r.sectionid
    INNER JOIN students     s ON r.studentid = s.studentid
WHERE
    c.subjectcode = 'SPAN'
ORDER BY
    s.lastname,
    s.firstname,
    p.lastname,
    p.firstname;

--3
SELECT
    firstname,
    lastname,
    city,
    state as st,
    zip,
    'Student' AS role
FROM
    students
WHERE
    lastname LIKE 'W%n'
UNION ALL
SELECT
    firstname,
    lastname,
    city,
    state,
    zip,
    'Professor' AS role
FROM
    professor
WHERE
    lastname LIKE 'W%n'
ORDER BY
    lastname,
    firstname;

--4
SELECT
    l.locationid,
    l.building                    AS build,
    l.room                        AS room,
    COUNT(DISTINCT sec.sectionid) AS numsections,
    COUNT(r.studentid)            AS numstudents
FROM
         location l
    INNER JOIN sections     sec ON l.locationid = sec.locationid
    INNER JOIN courses      c ON sec.courseid = c.courseid
    INNER JOIN registration r ON sec.sectionid = r.sectionid
WHERE
        c.subjectcode = 'CS'
    AND l.building != 'OL'
GROUP BY
    l.locationid,
    l.building,
    l.room
ORDER BY
    l.locationid;

--5
SELECT
    building,
    round(avgbuildingcapacity, 2) AS avgbuildingcapacity
FROM
    (
        SELECT
            l.building,
            AVG(sec.capacity) AS avgbuildingcapacity
        FROM
                 location l
            JOIN sections sec ON l.locationid = sec.locationid
        GROUP BY
            l.building
    )
UNION ALL
SELECT
    'Average Section Capacity is:',
    round(AVG(avgbuildingcapacity),
          2)
FROM
    (
        SELECT
            AVG(sec.capacity) AS avgbuildingcapacity
        FROM
                 location l
            JOIN sections sec ON l.locationid = sec.locationid
        GROUP BY
            l.building
    )
ORDER BY
    building DESC;

--6 close but not quite right
SELECT
    p.professorid,
    p.firstname,
    p.lastname,
    p.city,
    p.state              AS st,
    COUNT(sec.sectionid) AS numsections
FROM
    professor p
    LEFT JOIN sections  sec ON p.professorid = sec.professorid
    LEFT JOIN courses   c ON sec.courseid = c.courseid
                           AND ( c.subjectcode = 'CS'
                                 OR c.subjectcode = 'WEB'
                                 OR c.subjectcode = 'NET' )
WHERE
    p.state = 'MT'
GROUP BY
    p.professorid,
    p.firstname,
    p.lastname,
    p.city,
    p.state
ORDER BY
    p.lastname,
    p.firstname;

--7 close but not quite right
SELECT
    l.building           AS build,
    COUNT(sec.sectionid) AS numberofsections
FROM
    location l
    LEFT JOIN sections sec ON l.locationid = sec.locationid
    LEFT JOIN courses  c ON sec.courseid = c.courseid
                           AND c.subjectcode IN ( 'CS', 'NET', 'WEB', 'MATH', 'ENGL',
                                                  'HIST', 'ZOOL', 'ART', 'COMM', 'HIST',
                                                  'BSAD' )
GROUP BY
    l.building
ORDER BY
    l.building;

--8
