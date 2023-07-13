--Kevin Bell
--Dr. Robert Ball
--Weber State University
--Computer Science 2550
--SQL
--Summer 2023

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

--6
SELECT
    p.professorid,
    p.firstname,
    p.lastname,
    p.city,
    p.state as st,
    (
        SELECT
            COUNT(*)
        FROM
                 sections s
            JOIN courses c ON s.courseid = c.courseid
        WHERE
            c.subjectcode IN ( 'CS', 'WEB', 'NET' )
            AND s.professorid = p.professorid
    ) AS numsections
FROM
    professor p
WHERE
    p.state = 'MT'
ORDER BY
    p.lastname,
    p.firstname;

--7 close but not quite right
--SELECT
--    l.building           AS build,
--    COUNT(sec.sectionid) AS numberofsections
--FROM
--         location l
--    INNER JOIN sections sec ON l.locationid = sec.locationid
--    INNER JOIN courses  c ON sec.courseid = c.courseid
--                            AND c.subjectcode IN ( 'CS', 'NET', 'WEB', 'MATH', 'ENGL',
--                                                   'HIST', 'ZOOL', 'ART', 'COMM', 'HIST',
--                                                   'BSAD' )
--GROUP BY
--    l.building
--ORDER BY
--    l.building;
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

--8 close but not quite right
SELECT
    students.zip,
    students.city,
    COUNT(sections.sectionid) AS numsections
FROM
    students
    LEFT JOIN registration ON students.studentid = registration.studentid
    LEFT JOIN sections ON registration.sectionid = sections.sectionid
WHERE
        students.city = 'Salt Lake City'
    AND students.state = 'UT'
GROUP BY
    students.zip,
    students.city
ORDER BY
    students.zip;

--9
SELECT
    courses.subjectcode  AS subj,
    courses.coursenumber AS cours,
    COUNT(
        CASE
            WHEN location.building = 'OL' THEN
                1
        END
    )                    AS onlinesections,
    COUNT(
        CASE
            WHEN location.building != 'OL' THEN
                1
        END
    )                    AS f2fsections
FROM
         courses
    JOIN sections ON courses.courseid = sections.courseid
    JOIN location ON sections.locationid = location.locationid
WHERE
    courses.subjectcode IN ( 'CS', 'NET', 'WEB' )
GROUP BY
    courses.subjectcode,
    courses.coursenumber
HAVING COUNT(
        CASE
            WHEN location.building = 'OL' THEN
                1
        END
    ) >= 1
       AND COUNT(
    CASE
        WHEN location.building != 'OL' THEN
            1
    END
) >= 1
ORDER BY
    courses.subjectcode,
    courses.coursenumber;

--10
SELECT
    students.studentid            AS studentid,
    students.firstname            AS firstname,
    students.lastname             AS lastname,
    COUNT(registration.sectionid) AS numsections
FROM
    students
    LEFT JOIN registration ON students.studentid = registration.studentid
WHERE
        students.city = 'Nampa'
    AND students.state = 'ID'
GROUP BY
    students.studentid,
    students.firstname,
    students.lastname
ORDER BY
    students.lastname,
    students.firstname;
