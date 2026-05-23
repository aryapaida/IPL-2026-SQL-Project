INSERT INTO Teams VALUES
(1, 'RCB', 'Rajat Patidar', 'Andy Flower', 'Chinnaswamy'),
(2, 'CSK', 'Ruturaj Gaikwad', 'Stephen Fleming', 'Chepauk'),
(3, 'MI', 'Hardik Pandya', 'Mahela Jayawardene', 'Wankhede');

INSERT INTO Players VALUES
(101, 'Virat Kohli', 37, 'Batter', 'India', 1),
(102, 'Rohit Sharma', 38, 'Batter', 'India', 3),
(103, 'MS Dhoni', 44, 'WK-Batter', 'India', 2),
(104, 'Jasprit Bumrah', 32, 'Bowler', 'India', 3),
(105, 'Ravindra Jadeja', 36, 'All-Rounder', 'India', 2);

INSERT INTO Matches VALUES
(1001, 1, 2, '2026-03-25', 'Chepauk', 2),
(1002, 1, 3, '2026-03-28', 'Wankhede', 3),
(1003, 2, 3, '2026-04-01', 'Chinnaswamy', 2);

INSERT INTO Scores VALUES
(1, 1001, 101, 82, 0),
(2, 1001, 103, 45, 0),
(3, 1002, 102, 76, 0),
(4, 1002, 104, 12, 3),
(5, 1003, 105, 60, 2);

INSERT INTO Points_Table VALUES
(1, 2, 0, 2, 0, -1.25),
(2, 2, 2, 0, 4, 1.80),
(3, 2, 1, 1, 2, 0.45);