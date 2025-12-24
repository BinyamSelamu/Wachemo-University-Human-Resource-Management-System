/* =========================================
   Attendance & Leave Management System
   ========================================= */

/* ---------- Drop tables if they exist (optional) ---------- */
DROP TABLE IF EXISTS LeaveApproval;
DROP TABLE IF EXISTS LeaveRequest;
DROP TABLE IF EXISTS Attendance;
DROP TABLE IF EXISTS DepartmentHead;
DROP TABLE IF EXISTS Employee;

/* ---------- Employee Table ---------- */
CREATE TABLE Employee (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department VARCHAR(50) NOT NULL,
    leave_balance INT DEFAULT 30
);

/* ---------- Department Head Table ---------- */
CREATE TABLE DepartmentHead (
    dept_head_id INT PRIMARY KEY,
    employee_id INT UNIQUE,
    department VARCHAR(50) NOT NULL,
    FOREIGN KEY (employee_id) REFERENCES Employee(employee_id)
);

/* ---------- Attendance Table ---------- */
CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY,
    employee_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    check_in_time TIME,
    check_out_time TIME,
    status VARCHAR(20),
    FOREIGN KEY (employee_id) REFERENCES Employee(employee_id)
);

/* ---------- Leave Request Table ---------- */
CREATE TABLE LeaveRequest (
    leave_id INT PRIMARY KEY,
    employee_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    leave_type VARCHAR(30),
    status VARCHAR(20),
    FOREIGN KEY (employee_id) REFERENCES Employee(employee_id)
);

/* ---------- Leave Approval Table ---------- */
CREATE TABLE LeaveApproval (
    approval_id INT PRIMARY KEY,
    leave_id INT NOT NULL,
    dept_head_id INT NOT NULL,
    decision VARCHAR(20),
    decision_date DATE,
    FOREIGN KEY (leave_id) REFERENCES LeaveRequest(leave_id),
    FOREIGN KEY (dept_head_id) REFERENCES DepartmentHead(dept_head_id)
);
select * from Employee
select * from DepartmentHead
select * from Attendance
select * from LeaveRequest
select * from LeaveApproval
/* =========================================
   End of Database Script
   ========================================= */
INSERT INTO Employee (employee_id, full_name, email, department, leave_balance) VALUES
(1, 'Binyam Selamu', 'binyam@gmail.com', 'IT', 25),
(2, 'Yeyes Tsegaye', 'yeyes@gmail.com', 'HR', 30),
(3, 'Bethelem Kebede', 'bethelem@gmail.com', 'Finance', 28),
(4, 'Ashenafi Abesha', 'ashenafi@gmail.com', 'IT', 26),
(5, 'Tinsae Feleke', 'tinsae@gmail.com', 'HR', 29),
(6, 'Abel Tesfaye', 'abel@gmail.com', 'Registrar', 27),
(7, 'Hanna Alemu', 'hanna@gmail.com', 'Finance', 25),
(8, 'Samuel Bekele', 'samuel@gmail.com', 'IT', 24),
(9, 'Mulugeta Desta', 'mulu@gmail.com', 'HR', 30),
(10, 'Rahel Kebede', 'rahel@gmail.com', 'Library', 26),

(11, 'Daniel Abate', 'daniel@gmail.com', 'IT', 28),
(12, 'Sara Getachew', 'sara@gmail.com', 'Finance', 27),
(13, 'Yonatan Tesfaye', 'yonatan@gmail.com', 'Registrar', 25),
(14, 'Lily Mekonnen', 'lily@gmail.com', 'HR', 30),
(15, 'Kebede Worku', 'kebede@gmail.com', 'IT', 26),
(16, 'Selamawit Assefa', 'selam@gmail.com', 'Library', 29),
(17, 'Amanuel Girma', 'amanuel@gmail.com', 'Finance', 28),
(18, 'Meron Tadesse', 'meron@gmail.com', 'HR', 27),
(19, 'Fitsum Haile', 'fitsum@gmail.com', 'IT', 25),
(20, 'Eden Solomon', 'eden@gmail.com', 'Registrar', 30),

(21, 'Henok Abebe', 'henok@gmail.com', 'IT', 26),
(22, 'Saba Yohannes', 'saba@gmail.com', 'Finance', 29),
(23, 'Bereket Alem', 'bereket@gmail.com', 'HR', 28),
(24, 'Kalkidan Fikir', 'kalkidan@gmail.com', 'Library', 27),
(25, 'Nati Abebe', 'nati@gmail.com', 'IT', 25),
(26, 'Hirut Ayele', 'hirut@gmail.com', 'HR', 30),
(27, 'Dawit Moges', 'dawit@gmail.com', 'Finance', 28),
(28, 'Ruth Tesema', 'ruth@gmail.com', 'Registrar', 26),
(29, 'Solomon Kassa', 'solomon@gmail.com', 'IT', 27),
(30, 'Almaz Bekele', 'almaz@gmail.com', 'Library', 29);

INSERT INTO Attendance (attendance_id, employee_id, attendance_date, check_in_time, check_out_time, status) VALUES
(1, 1, '2025-01-10', '08:30', '17:00', 'Present'),
(2, 2, '2025-01-10', '08:45', '17:10', 'Present'),
(3, 3, '2025-01-10', '09:00', '17:00', 'Late'),
(4, 4, '2025-01-10', '08:25', '17:05', 'Present'),
(5, 5, '2025-01-10', NULL, NULL, 'Absent'),

(6, 6, '2025-01-10', '08:40', '17:00', 'Present'),
(7, 7, '2025-01-10', '09:05', '17:00', 'Late'),
(8, 8, '2025-01-10', '08:30', '17:15', 'Present'),
(9, 9, '2025-01-10', '08:50', '17:10', 'Present'),
(10, 10, '2025-01-10', NULL, NULL, 'Absent'),

(11, 11, '2025-01-10', '08:35', '17:00', 'Present'),
(12, 12, '2025-01-10', '08:55', '17:05', 'Present'),
(13, 13, '2025-01-10', '09:10', '17:00', 'Late'),
(14, 14, '2025-01-10', '08:45', '17:00', 'Present'),
(15, 15, '2025-01-10', NULL, NULL, 'Absent'),

(16, 16, '2025-01-10', '08:30', '17:00', 'Present'),
(17, 17, '2025-01-10', '08:50', '17:10', 'Present'),
(18, 18, '2025-01-10', '09:00', '17:00', 'Late'),
(19, 19, '2025-01-10', '08:40', '17:05', 'Present'),
(20, 20, '2025-01-10', NULL, NULL, 'Absent'),

(21, 21, '2025-01-10', '08:35', '17:00', 'Present'),
(22, 22, '2025-01-10', '08:50', '17:00', 'Present'),
(23, 23, '2025-01-10', '09:05', '17:00', 'Late'),
(24, 24, '2025-01-10', '08:45', '17:10', 'Present'),
(25, 25, '2025-01-10', NULL, NULL, 'Absent'),

(26, 26, '2025-01-10', '08:30', '17:00', 'Present'),
(27, 27, '2025-01-10', '08:55', '17:05', 'Present'),
(28, 28, '2025-01-10', '09:00', '17:00', 'Late'),
(29, 29, '2025-01-10', '08:40', '17:00', 'Present'),
(30, 30, '2025-01-10', NULL, NULL, 'Absent');

INSERT INTO LeaveRequest (leave_id, employee_id, start_date, end_date, leave_type, status) VALUES
(1, 1, '2025-02-01', '2025-02-05', 'Annual', 'Pending'),
(2, 3, '2025-02-10', '2025-02-12', 'Sick', 'Approved'),
(3, 5, '2025-03-01', '2025-03-03', 'Personal', 'Rejected'),
(4, 8, '2025-02-15', '2025-02-18', 'Annual', 'Pending'),
(5, 12, '2025-03-05', '2025-03-06', 'Sick', 'Approved'),
(6, 18, '2025-03-10', '2025-03-12', 'Annual', 'Pending');