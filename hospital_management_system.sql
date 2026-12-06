CREATE DATABASE Hospital_Management;
USE Hospital_Management;

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    name VARCHAR(100),
    dob DATE,
    gender VARCHAR(10),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    address VARCHAR(200),
    registration_date DATE,
    admission_date DATE,
    discharge_date DATE
);

CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    name VARCHAR(100),
    specialization VARCHAR(100),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    available_days VARCHAR(100),
    consultation_fee DECIMAL(10,2),
    experience_years INT
);

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

CREATE TABLE Medical_Records (
    record_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    diagnosis VARCHAR(200),
    prescription VARCHAR(200),
    treatment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

CREATE TABLE Billing (
    invoice_id INT PRIMARY KEY,
    patient_id INT,
    appointment_id INT,
    amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    payment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE Doctor_Department (
    doctor_id INT,
    department_id INT,
    PRIMARY KEY (doctor_id, department_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

INSERT INTO Patients VALUES
(1, 'Raj Patel', '1995-05-12', 'Male', '9876543210', 'raj@gmail.com', 'Ahmedabad', '2026-01-10', '2026-01-12', '2026-01-15'),
(2, 'Amit Shah', '1990-08-20', 'Male', '9876543211', 'amit@gmail.com', 'Surat', '2026-02-15', '2026-02-16', '2026-02-20'),
(3, 'Priya Sharma', '2000-03-15', 'Female', '9876543212', 'priya@gmail.com', 'Mumbai', '2026-03-10', '2026-03-12', '2026-03-14'),
(4, 'Neha Patel', '1998-11-25', 'Female', NULL, 'neha@gmail.com', 'Vadodara', '2026-04-05', '2026-04-06', '2026-04-10'),
(5, 'Karan Mehta', '1985-07-18', 'Male', '9876543214', 'karan@gmail.com', 'Rajkot', '2026-05-20', NULL, NULL);

INSERT INTO Doctors VALUES
(1, 'Dr. Rahul Mehta', 'Cardiology', '9876500001', 'rahul@gmail.com', 'Monday-Friday', 1500, 20),
(2, 'Dr. Priya Shah', 'Neurology', '9876500002', 'priya.doc@gmail.com', 'Monday-Saturday', 1200, 10),
(3, 'Dr. Amit Patel', 'Dermatology', '9876500003', 'amit.doc@gmail.com', 'Tuesday-Saturday', 1800, 5),
(4, 'Dr. Neha Sharma', 'Orthopedics', '9876500004', 'neha.doc@gmail.com', 'Monday-Friday', 1000, 15),
(5, 'Dr. Karan Joshi', 'General Medicine', '9876500005', 'karan.doc@gmail.com', 'Monday-Saturday', 800, 3);

INSERT INTO Appointments VALUES
(101, 1, 1, '2026-01-12', 'Completed'),
(102, 2, 2, '2026-02-16', 'Completed'),
(103, 3, 3, '2026-03-12', 'Scheduled'),
(104, 4, 4, '2026-04-06', 'Cancelled'),
(105, 1, 2, '2026-05-10', 'Completed'),
(106, 2, 1, '2026-05-15', 'Scheduled');

INSERT INTO Medical_Records VALUES
(201, 1, 1, 'Heart Checkup', 'Medicine A', '2026-01-12'),
(202, 1, 2, 'Headache', 'Medicine B', '2026-01-15'),
(203, 2, 2, 'Migraine', 'Medicine C', '2026-02-16'),
(204, 3, 3, 'Skin Allergy', 'Medicine D', '2026-03-12'),
(205, 4, 4, 'Joint Pain', 'Medicine E', '2026-04-06'),
(206, 1, 1, 'Blood Pressure', 'Medicine F', '2026-05-10');

INSERT INTO Billing VALUES
(301, 1, 101, 5000, 'Paid', '2026-01-12'),
(302, 2, 102, 3000, 'Paid', '2026-02-16'),
(303, 3, 103, 2500, 'Pending', NULL),
(304, 4, 104, 1500, 'Cancelled', NULL),
(305, 1, 105, 4000, 'Paid', '2026-05-10');

INSERT INTO Departments VALUES
(1, 'Cardiology'),
(2, 'Neurology'),
(3, 'Dermatology'),
(4, 'Orthopedics'),
(5, 'General Medicine');

INSERT INTO Doctor_Department VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);

INSERT INTO Patients
(patient_id, name, dob, gender, phone_number, email, address, registration_date, admission_date, discharge_date)
VALUES
(6, 'Vijay Patel', '1997-06-10', 'Male', '9876543216', 'vijay@gmail.com', 'Ahmedabad', '2026-06-01', NULL, NULL);

INSERT INTO Doctors
(doctor_id, name, specialization, phone_number, email, available_days, consultation_fee, experience_years)
VALUES
(6, 'Dr. Vijay Shah', 'Cardiology', '9876500006', 'vijay.doc@gmail.com', 'Monday-Friday', 1300, 8);

INSERT INTO Appointments VALUES
(107, 6, 6, '2026-06-05', 'Scheduled');

UPDATE Patients
SET address = 'Surat'
WHERE patient_id = 1;

DELETE FROM Appointments
WHERE status = 'Cancelled'
AND appointment_date < DATE_SUB(CURDATE(), INTERVAL 6 MONTH);

SELECT *
FROM Patients
WHERE registration_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR);

SELECT patient_id, SUM(amount) AS total_amount
FROM Billing
GROUP BY patient_id
ORDER BY total_amount DESC
LIMIT 5;

SELECT *
FROM Doctors
WHERE consultation_fee > 1000;

SELECT *
FROM Appointments
WHERE status = 'Scheduled'
AND doctor_id = 3;

SELECT *
FROM Doctors
WHERE specialization = 'Cardiology'
OR specialization = 'Neurology';

SELECT *
FROM Patients
WHERE patient_id NOT IN (
    SELECT patient_id
    FROM Appointments
    WHERE appointment_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
);

SELECT *
FROM Doctors
ORDER BY specialization;

SELECT doctor_id, COUNT(DISTINCT patient_id) AS total_patients
FROM Appointments
GROUP BY doctor_id;

SELECT d.department_name, SUM(b.amount) AS total_revenue
FROM Departments d
JOIN Doctor_Department dd ON d.department_id = dd.department_id
JOIN Doctors doc ON dd.doctor_id = doc.doctor_id
JOIN Appointments a ON doc.doctor_id = a.doctor_id
JOIN Billing b ON a.appointment_id = b.appointment_id
GROUP BY d.department_id, d.department_name;

SELECT SUM(amount) AS total_revenue
FROM Billing
WHERE payment_status = 'Paid';

SELECT doctor_id, COUNT(*) AS total_visits
FROM Appointments
GROUP BY doctor_id
ORDER BY total_visits DESC
LIMIT 1;

SELECT AVG(consultation_fee) AS average_consultation_fee
FROM Doctors;

SELECT *
FROM Medical_Records;

SELECT *
FROM Billing;

SELECT doc.name, d.department_name
FROM Doctors doc
INNER JOIN Doctor_Department dd ON doc.doctor_id = dd.doctor_id
INNER JOIN Departments d ON dd.department_id = d.department_id;

SELECT p.name, a.appointment_id, a.status
FROM Patients p
LEFT JOIN Appointments a ON p.patient_id = a.patient_id
WHERE a.status = 'Completed';

SELECT a.appointment_id, b.invoice_id, b.payment_status
FROM Billing b
RIGHT JOIN Appointments a ON b.appointment_id = a.appointment_id
WHERE b.invoice_id IS NULL;

SELECT p.patient_id, p.name, a.appointment_id
FROM Patients p
LEFT JOIN Appointments a ON p.patient_id = a.patient_id
WHERE a.appointment_id IS NULL

UNION

SELECT p.patient_id, p.name, a.appointment_id
FROM Patients p
RIGHT JOIN Appointments a ON p.patient_id = a.patient_id;

SELECT *
FROM Doctors
WHERE doctor_id IN (
    SELECT doctor_id
    FROM Appointments
    GROUP BY doctor_id
    HAVING COUNT(DISTINCT patient_id) > 50
);

SELECT *
FROM Patients
WHERE patient_id = (
    SELECT patient_id
    FROM Billing
    GROUP BY patient_id
    ORDER BY SUM(amount) DESC
    LIMIT 1
);

SELECT *
FROM Appointments
WHERE doctor_id IN (
    SELECT doctor_id
    FROM Doctors
    WHERE specialization = 'Dermatology'
);

SELECT MONTH(appointment_date) AS month_number,
       COUNT(*) AS total_visits
FROM Appointments
GROUP BY MONTH(appointment_date);

SELECT patient_id, name,
       DATEDIFF(discharge_date, admission_date) AS stay_duration
FROM Patients
WHERE admission_date IS NOT NULL
AND discharge_date IS NOT NULL;

SELECT record_id,
       DATE_FORMAT(treatment_date, '%d-%m-%Y') AS treatment_date
FROM Medical_Records;

SELECT UPPER(name) AS patient_name
FROM Patients;

SELECT TRIM(name) AS doctor_name
FROM Doctors;

SELECT patient_id, name,
       COALESCE(phone_number, 'Not Available') AS phone_number
FROM Patients;

SELECT doctor_id,
       COUNT(DISTINCT patient_id) AS total_patients,
       RANK() OVER (ORDER BY COUNT(DISTINCT patient_id) DESC) AS doctor_rank
FROM Appointments
GROUP BY doctor_id;

SELECT payment_month,
       monthly_revenue,
       SUM(monthly_revenue) OVER (ORDER BY payment_month) AS cumulative_revenue
FROM (
    SELECT DATE_FORMAT(payment_date, '%Y-%m') AS payment_month,
           SUM(amount) AS monthly_revenue
    FROM Billing
    WHERE payment_status = 'Paid'
    GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
) AS monthly_data;

SELECT appointment_id,
       appointment_date,
       COUNT(*) OVER (
           ORDER BY appointment_date, appointment_id
       ) AS running_total
FROM Appointments;

SELECT p.patient_id,
       p.name,
       COUNT(m.record_id) AS total_records,
       CASE
           WHEN COUNT(m.record_id) > 5 THEN 'High'
           WHEN COUNT(m.record_id) BETWEEN 3 AND 5 THEN 'Medium'
           ELSE 'Low'
       END AS Patient_Risk_Level
FROM Patients p
LEFT JOIN Medical_Records m ON p.patient_id = m.patient_id
GROUP BY p.patient_id, p.name;

SELECT doctor_id,
       name,
       experience_years,
       CASE
           WHEN experience_years > 15 THEN 'Senior'
           WHEN experience_years BETWEEN 5 AND 15 THEN 'Mid-Level'
           ELSE 'Junior'
       END AS doctor_category
FROM Doctors;