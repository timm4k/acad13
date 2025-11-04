USE AcadBleach;
GO

SELECT t.Name AS TeacherName, g.Name AS GroupName FROM Teachers t CROSS JOIN Groups g;
SELECT f.Name FROM Faculties f JOIN Departments d ON d.FacultyId = f.Id GROUP BY f.Id, f.Name, f.Financing HAVING SUM(d.Financing) > f.Financing;
SELECT c.Surname, g.Name AS GroupName FROM Curators c JOIN GroupsCurators gc ON gc.CuratorId = c.Id JOIN Groups g ON g.Id = gc.GroupId;
SELECT DISTINCT t.Surname FROM Teachers t JOIN Lectures l ON l.TeacherId = t.Id JOIN GroupsLectures gl ON gl.LectureId = l.Id JOIN Groups g ON g.Id = gl.GroupId WHERE g.Name = 'Squad2';
SELECT DISTINCT t.Surname, f.Name AS FacultyName FROM Teachers t JOIN Lectures l ON l.TeacherId = t.Id JOIN GroupsLectures gl ON gl.LectureId = l.Id JOIN Groups g ON g.Id = gl.GroupId JOIN Departments d ON d.Id = g.DepartmentId JOIN Faculties f ON f.Id = d.FacultyId;
SELECT d.Name AS DepartmentName, g.Name AS GroupName FROM Departments d JOIN Groups g ON g.DepartmentId = d.Id;
SELECT s.Name AS SubjectName FROM Subjects s JOIN Lectures l ON l.SubjectId = s.Id JOIN Teachers t ON t.Id = l.TeacherId WHERE t.Name = 'Kisuke' AND t.Surname = 'Urahara';
SELECT DISTINCT d.Name AS DepartmentName FROM Departments d JOIN Groups g ON g.DepartmentId = d.Id JOIN GroupsLectures gl ON gl.GroupId = g.Id JOIN Lectures l ON l.Id = gl.LectureId JOIN Subjects s ON s.Id = l.SubjectId WHERE s.Name = 'Kidō';
SELECT g.Name FROM Groups g JOIN Departments d ON d.Id = g.DepartmentId JOIN Faculties f ON f.Id = d.FacultyId WHERE f.Name = 'Soul Society';
SELECT g.Name AS GroupName, f.Name AS FacultyName FROM Groups g JOIN Departments d ON d.Id = g.DepartmentId JOIN Faculties f ON f.Id = d.FacultyId WHERE g.Year = 5;
SELECT t.Surname, s.Name AS SubjectName, g.Name AS GroupName FROM Teachers t JOIN Lectures l ON l.TeacherId = t.Id JOIN Subjects s ON s.Id = l.SubjectId JOIN GroupsLectures gl ON gl.LectureId = l.Id JOIN Groups g ON g.Id = gl.GroupId WHERE l.LectureRoom = 'B103';
GO
