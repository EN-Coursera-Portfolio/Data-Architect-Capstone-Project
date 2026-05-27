-- DigiHealth OLTP Schema (MySQL)
-- Author: Coursera Learner (EN)

CREATE DATABASE IF NOT EXISTS DigiHealth_OLTP;
USE DigiHealth_OLTP;

-- Drop tables if they exist to ensure clean state
DROP TABLE IF EXISTS Billing;
DROP TABLE IF EXISTS MedicalRecords;
DROP TABLE IF EXISTS Appointments;
DROP TABLE IF EXISTS Patients;
DROP TABLE IF EXISTS Doctors;

-- Create Doctors Table
CREATE TABLE Doctors (
    DoctorID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Specialization VARCHAR(100) NOT NULL,
    Phone VARCHAR(20),
    Email VARCHAR(100)
);

-- Create Patients Table
CREATE TABLE Patients (
    PatientID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    DOB DATE NOT NULL,
    Gender VARCHAR(10) CHECK (Gender IN ('Male', 'Female', 'Other')),
    Phone VARCHAR(20),
    Email VARCHAR(100),
    Address VARCHAR(255)
);

-- Create Appointments Table
CREATE TABLE Appointments (
    AppointmentID INT AUTO_INCREMENT PRIMARY KEY,
    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    AppointmentDate DATETIME NOT NULL,
    Status VARCHAR(20) DEFAULT 'Scheduled' CHECK (Status IN ('Scheduled', 'Completed', 'Cancelled')),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID) ON DELETE CASCADE,
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID) ON DELETE CASCADE
);

-- Create Medical Records Table
CREATE TABLE MedicalRecords (
    RecordID INT AUTO_INCREMENT PRIMARY KEY,
    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    Diagnosis VARCHAR(255) NOT NULL,
    Treatment TEXT,
    TreatmentCost DECIMAL(10, 2) NOT NULL CHECK (TreatmentCost >= 0),
    RecordDate DATE NOT NULL,
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID) ON DELETE CASCADE,
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID) ON DELETE CASCADE
);

-- Create Billing Table
CREATE TABLE Billing (
    BillingID INT AUTO_INCREMENT PRIMARY KEY,
    PatientID INT NOT NULL,
    Amount DECIMAL(10, 2) NOT NULL CHECK (Amount >= 0),
    BillingDate DATE NOT NULL,
    PaymentStatus VARCHAR(20) DEFAULT 'Pending' CHECK (PaymentStatus IN ('Paid', 'Pending', 'Refunded')),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID) ON DELETE CASCADE
);

-- Seed Data
INSERT INTO Doctors (Name, Specialization, Phone, Email) VALUES
('Dr. Alice Smith', 'Cardiology', '555-0101', 'alice.smith@hospital.com'),
('Dr. Bob Jones', 'Pediatrics', '555-0102', 'bob.jones@hospital.com'),
('Dr. Carol White', 'Neurology', '555-0103', 'carol.white@hospital.com');

INSERT INTO Patients (Name, DOB, Gender, Phone, Email, Address) VALUES
('John Doe', '1985-04-12', 'Male', '555-1234', 'john.doe@email.com', '123 Elm St'),
('Jane Doe', '1990-08-22', 'Female', '555-5678', 'jane.doe@email.com', '456 Oak St'),
('Jim Brown', '1975-11-05', 'Male', '555-8765', 'jim.brown@email.com', '789 Pine St');

INSERT INTO Appointments (PatientID, DoctorID, AppointmentDate, Status) VALUES
(1, 1, '2026-05-28 10:00:00', 'Scheduled'),
(2, 2, '2026-05-28 11:30:00', 'Scheduled'),
(3, 3, '2026-05-29 09:00:00', 'Scheduled');

INSERT INTO MedicalRecords (PatientID, DoctorID, Diagnosis, Treatment, TreatmentCost, RecordDate) VALUES
(1, 1, 'Hypertension', 'Lisinopril 10mg daily', 150.00, '2026-05-20'),
(2, 2, 'Common Cold', 'Rest and fluids', 50.00, '2026-05-22'),
(3, 3, 'Migraine', 'Sumatriptan 50mg as needed', 200.00, '2026-05-25');

INSERT INTO Billing (PatientID, Amount, BillingDate, PaymentStatus) VALUES
(1, 150.00, '2026-05-20', 'Paid'),
(2, 50.00, '2026-05-22', 'Paid'),
(3, 200.00, '2026-05-25', 'Pending');
