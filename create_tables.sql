CREATE TABLE Departments(
    DeptID INT PRIMARY KEY,
    DepartmentName VARCHAR(50)
);

CREATE TABLE Students(
    RollNo INT PRIMARY KEY,
    StudentName VARCHAR(50),
    Gender VARCHAR(10),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

CREATE TABLE Subjects(
    SubjectID INT PRIMARY KEY,
    SubjectName VARCHAR(50)
);

CREATE TABLE StudentMarks(
    MarkID INT IDENTITY(1,1) PRIMARY KEY,
    RollNo INT,
    SubjectID INT,
    Semester INT,
    Marks INT,
    FOREIGN KEY (RollNo) REFERENCES Students(RollNo),
    FOREIGN KEY (SubjectID) REFERENCES Subjects(SubjectID)
);