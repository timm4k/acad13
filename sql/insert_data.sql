USE AcadBleach;
GO

INSERT INTO Faculties (Name, Financing) VALUES ('Soul Society', 1000000);
INSERT INTO Departments (Name, Financing, FacultyId) VALUES ('Gotei 13', 500000, 1);
INSERT INTO Groups (Name, Year, DepartmentId) VALUES ('Squad1', 1, 1), ('Squad2', 2, 1);
INSERT INTO Curators (Name, Surname) VALUES ('Yoruichi', 'Shihōin');

INSERT INTO Teachers (Name, Surname, Salary) VALUES 
('Ulquiorra', 'Cifer', 7000),
('Kisuke', 'Urahara', 8000),
('Nelliel', 'Tu Odelschwanck', 7500),
('Tōshirō', 'Hitsugaya', 7200),
('Gin', 'Ichimaru', 7100),
('Giselle', 'Gewelle', 6900);

INSERT INTO Subjects (Name) VALUES ('Kidō'), ('Zanjutsu'), ('Hakuda');
INSERT INTO Lectures (LectureRoom, SubjectId, TeacherId) VALUES ('B101', 1, 1), ('B102', 2, 2), ('B103', 3, 3);
INSERT INTO GroupsLectures (GroupId, LectureId) VALUES (1, 1), (2, 2);
INSERT INTO GroupsCurators (CuratorId, GroupId) VALUES (1, 1);
GO
