-- Use the provided database
USE salesdb;

------------------------------------------------------------
-- Clinic Management System Database
------------------------------------------------------------

-- Patients Table
CREATE TABLE Patients (
    PatientID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    DOB DATE NOT NULL,
    Gender ENUM('Male','Female','Other') NOT NULL,
    Phone VARCHAR(15),
    Email VARCHAR(100) UNIQUE
);

-- Sample Data for Patients
INSERT INTO Patients (FirstName, LastName, DOB, Gender, Phone, Email) VALUES
('John', 'Doe', '1985-04-12', 'Male', '0712345678', 'johndoe@example.com'),
('Jane', 'Smith', '1990-09-23', 'Female', '0723456789', 'janesmith@example.com'),
('Emily', 'Clark', '2000-01-15', 'Female', '0734567890', 'emilyclark@example.com');

------------------------------------------------------------
-- Doctors Table
CREATE TABLE Doctors (
    DoctorID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Specialization VARCHAR(100) NOT NULL,
    Phone VARCHAR(15),
    Email VARCHAR(100) UNIQUE
);

-- Sample Data for Doctors
INSERT INTO Doctors (FirstName, LastName, Specialization, Phone, Email) VALUES
('Alice', 'Brown', 'Cardiologist', '0741234567', 'alicebrown@example.com'),
('Bob', 'Green', 'Dermatologist', '0752345678', 'bobgreen@example.com');

------------------------------------------------------------
-- Appointments Table
CREATE TABLE Appointments (
    AppointmentID INT AUTO_INCREMENT PRIMARY KEY,
    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    AppointmentDate DATE NOT NULL,
    AppointmentTime TIME NOT NULL,
    Status ENUM('Scheduled','Completed','Cancelled') DEFAULT 'Scheduled',
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
);

-- Sample Data for Appointments
INSERT INTO Appointments (PatientID, DoctorID, AppointmentDate, AppointmentTime, Status) VALUES
(1, 1, '2025-09-20', '09:00:00', 'Scheduled'),
(2, 2, '2025-09-21', '10:30:00', 'Scheduled'),
(3, 1, '2025-09-22', '14:00:00', 'Scheduled');

------------------------------------------------------------
-- Medications Table
CREATE TABLE Medications (
    MedicationID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Description TEXT,
    Price DECIMAL(10,2)
);

-- Sample Data for Medications
INSERT INTO Medications (Name, Description, Price) VALUES
('Paracetamol', 'Pain reliever and fever reducer', 5.50),
('Amoxicillin', 'Antibiotic for bacterial infections', 12.00),
('Ibuprofen', 'Anti-inflammatory painkiller', 7.75);

------------------------------------------------------------
-- Prescriptions Table (Many-to-Many)
CREATE TABLE Prescriptions (
    PrescriptionID INT AUTO_INCREMENT PRIMARY KEY,
    AppointmentID INT NOT NULL,
    MedicationID INT NOT NULL,
    Dosage VARCHAR(50),
    Instructions TEXT,
    FOREIGN KEY (AppointmentID) REFERENCES Appointments(AppointmentID),
    FOREIGN KEY (MedicationID) REFERENCES Medications(MedicationID)
);

-- Sample Data for Prescriptions
INSERT INTO Prescriptions (AppointmentID, MedicationID, Dosage, Instructions) VALUES
(1, 1, '500mg', 'Take one tablet every 6 hours for 3 days'),
(1, 3, '200mg', 'Take one tablet after meals twice a day'),
(2, 2, '250mg', 'Take one capsule every 8 hours for 7 days'),
(3, 1, '500mg', 'Take one tablet every 6 hours for 5 days');
