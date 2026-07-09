CREATE DATABASE Clinic;
USE  Clinic;

CREATE TABLE Doctor(
doctor_id INT PRIMARY KEY,
doctor_name VARCHAR(50) NOT NULL,
specialization VARCHAR(50));


CREATE TABLE Doctor_Phones(
doctor_id INT,
Phone VARCHAR(20),
PRIMARY KEY (doctor_id,Phone),
FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id)
);

CREATE TABLE Patient(
patient_id INT PRIMARY KEY,
patient_name VARCHAR(50) ,
Phone VARCHAR(20),
Gender VARCHAR(50),
Age INT);

CREATE TABLE Appointment(
appointment_id INT PRIMARY KEY,
appointment_date DATE,
status VARCHAR(100),
fees FLOAT,
doctor_id INT,
patient_id INT,
FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id),
FOREIGN KEY (patient_id) REFERENCES Patient(patient_id));


CREATE TABLE Prescription(
prescription_id INT PRIMARY KEY,
Notes VARCHAR(200),
appointment_id INT,
FOREIGN KEY(appointment_id) REFERENCES Appointment(appointment_id));

CREATE TABLE Medicine(
medicine_id INT PRIMARY KEY,
medicine_name VARCHAR(100));

CREATE TABLE contain(
dosage VARCHAR(100),
prescription_id INT,
medicine_id INT,
FOREIGN KEY (prescription_id) REFERENCES Prescription(prescription_id),
FOREIGN KEY (medicine_id)REFERENCES Medicine(medicine_id)
);


INSERT INTO Doctor (doctor_id, doctor_name, specialization)
VALUES (1, 'Mostafa Medhat', 'Internal Medicine'),
       (2, 'Samar Mohamed', 'Pediatrics'),
       (3, 'Mohamed Khaled', 'Cardiology'),
       (4, 'Mona Youssef', 'Dermatology');


INSERT INTO Doctor_Phones (doctor_id, Phone)
VALUES (1, '01012345678'),
       (2, '01198765432'),
       (3, '01222223333'),
       (4, '01555556666');


INSERT INTO Patient (patient_id, patient_name, Phone, Gender, Age) 
VALUES (101, 'Mohamed Mahmoud', '01511112222', 'Male', 30),
       (102, 'Noha Karim', '01033334444', 'Female', 25),
       (103, 'Ali Hassan', '01277778888', 'Male', 42),
       (104, 'Yasmine Amged', '01144445555', 'Female', 19);


INSERT INTO Appointment (appointment_id, appointment_date, status, fees, doctor_id, patient_id)
VALUES (501, '2026-07-10', 'Completed', 200.0, 1, 101),
       (502, '2026-07-11', 'Pending', 150.0, 2, 102),
       (503, '2026-07-12', 'Completed', 300.0, 3, 103),
       (504, '2026-07-13', 'Cancelled', 180.0, 4, 104);


INSERT INTO Prescription (prescription_id, Notes, appointment_id)
VALUES (901, 'Take medications regularly after meals', 501),
       (902, 'Rest for 3 days and drink plenty of fluids', 502),
       (903, 'Avoid salty food and take pills daily', 503),
       (904, 'Apply cream twice a day', 504);


INSERT INTO Medicine (medicine_id, medicine_name)
VALUES (10, 'Panadol 500mg'),
       (20, 'Catafast 50mg'),
       (30, 'Aspirin 100mg'),
       (40, 'Betadine Ointment');


INSERT INTO contain (prescription_id, medicine_id, dosage)
VALUES (901, 10, '1 tablet every 8 hours'),
       (902, 20, '1 sachet as needed'),
       (903, 30, '1 tablet after breakfast'),
       (904, 40, 'Apply smoothly at night');

--هعرض الروشته1

SELECT 

 P.patient_name AS [Patient Name],
 D.doctor_name AS [Doctor Name],
 D.specialization AS[Specialization],
 M.medicine_name AS [Medicine Name],
 c.dosage AS [Dosage]

 FROM contain c
 JOIN Prescription pr ON c.prescription_id=pr.prescription_id
 JOIN Appointment A ON pr.appointment_id =A.appointment_id
 JOIN Patient P ON A.patient_id=P.patient_id
 JOIN Doctor D ON A.doctor_id=D.doctor_id
 JOIN Medicine m ON c.medicine_id=M.medicine_id;
  

--2(Patient Billing Report)
SELECT P.patient_name AS [Patient Name],
A.appointment_date AS [Appointment Date],
A.fees AS [Fees]

FROM Appointment A
JOIN Patient P ON A.patient_id=P.patient_id

--3(Appointments Status Report)
SELECT D.doctor_name AS [Doctor Name],
 D.specialization AS[Specialization],
 A.appointment_date AS [Appointment Date],
 A.status AS [Patient Status]

 FROM Doctor D 
 JOIN Appointment A ON A.doctor_id=D.doctor_id

