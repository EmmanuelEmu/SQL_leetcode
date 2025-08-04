use leetcode;
Create table If Not Exists Seat (id int, student varchar(255));
Truncate table Seat;
insert into Seat (id, student) values ('1', 'Abbot');
insert into Seat (id, student) values ('2', 'Doris');
insert into Seat (id, student) values ('3', 'Emerson');
insert into Seat (id, student) values ('4', 'Green');
insert into Seat (id, student) values ('5', 'Jeames');

-- Start procedural block
DELIMITER //

CREATE PROCEDURE AdjustAndLoop()
BEGIN
    DECLARE Counter INT DEFAULT 1;
    DECLARE lim INT;
    DECLARE student1 VARCHAR(255);
    DECLARE student2 VARCHAR(255);  

    -- Get the maximum ID
    SET lim = (SELECT MAX(id) FROM Seat);

    -- Check if lim is even or odd
    IF lim % 2 = 0 THEN
        SET lim = lim;
    ELSE
        SET lim = lim - 1;
    END IF;
    WHILE Counter <= lim DO
        -- Fetch student names for the current pair
        SET student1 = (SELECT student FROM Seat WHERE id = Counter);
        SET student2 = (SELECT student FROM Seat WHERE id = Counter + 1);

        -- Swap student1 and student2
        UPDATE Seat
        SET student = CASE
                        WHEN id = Counter THEN student2
                        WHEN id = Counter + 1 THEN student1
                      END
        WHERE id IN (Counter, Counter + 1);
        SET Counter = Counter + 2;
    END WHILE;
END //

DELIMITER ;

SELECT * FROM Seats;


	