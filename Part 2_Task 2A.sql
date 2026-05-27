-- DigiHealth OLAP Star Schema (PostgreSQL)
-- Author: Coursera Learner (EN)

-- Drop tables if they exist to ensure clean state
DROP TABLE IF EXISTS FactBilling;
DROP TABLE IF EXISTS DimDate;
DROP TABLE IF EXISTS DimDoctor;
DROP TABLE IF EXISTS DimPatient;

-- Create Dimension Tables
CREATE TABLE DimPatient (
    PatientKey SERIAL PRIMARY KEY,
    PatientID INT,
    Name VARCHAR(100),
    DOB DATE,
    Gender VARCHAR(10),
    Address VARCHAR(255)
);

CREATE TABLE DimDoctor (
    DoctorKey SERIAL PRIMARY KEY,
    DoctorID INT,
    Name VARCHAR(100),
    Specialization VARCHAR(100)
);

CREATE TABLE DimDate (
    DateKey INT PRIMARY KEY,
    FullDate DATE,
    Day INT,
    Month INT,
    Year INT,
    Quarter INT
);

-- Create Fact Table
CREATE TABLE FactBilling (
    BillingKey SERIAL PRIMARY KEY,
    PatientKey INT REFERENCES DimPatient(PatientKey),
    DoctorKey INT REFERENCES DimDoctor(DoctorKey),
    DateKey INT REFERENCES DimDate(DateKey),
    Amount DECIMAL(10, 2),
    PaymentStatus VARCHAR(20)
);

-- Insert Dimension Data
INSERT INTO DimPatient (PatientID, Name, DOB, Gender, Address) VALUES
(1, 'John Doe', '1985-04-12', 'Male', '123 Elm St'),
(2, 'Jane Doe', '1990-08-22', 'Female', '456 Oak St'),
(3, 'Jim Brown', '1975-11-05', 'Male', '789 Pine St');

INSERT INTO DimDoctor (DoctorID, Name, Specialization) VALUES
(1, 'Dr. Alice Smith', 'Cardiology'),
(2, 'Dr. Bob Jones', 'Pediatrics'),
(3, 'Dr. Carol White', 'Neurology');

INSERT INTO DimDate (DateKey, FullDate, Day, Month, Year, Quarter) VALUES
(20260520, '2026-05-20', 20, 5, 2026, 2),
(20260522, '2026-05-22', 22, 5, 2026, 2),
(20260525, '2026-05-25', 25, 5, 2026, 2);

-- Insert Fact Data
INSERT INTO FactBilling (PatientKey, DoctorKey, DateKey, Amount, PaymentStatus) VALUES
(1, 1, 20260520, 150.00, 'Paid'),
(2, 2, 20260522, 50.00, 'Paid'),
(3, 3, 20260525, 200.00, 'Pending');
