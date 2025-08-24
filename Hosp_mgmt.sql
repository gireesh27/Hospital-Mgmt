CREATE DATABASE Hospital;
USE Hospital;

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    address VARCHAR(200),
    phone_number VARCHAR(15),
    insurance_id INT, 
    admission_date DATE,
    discharge_date DATE,
    doctor_id INT,
    room_id INT, -- New column
    pat_condition VARCHAR(200),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id),
    FOREIGN KEY (insurance_id) REFERENCES Insurance(insurance_id)
);

CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    name VARCHAR(100),
    specialization VARCHAR(100),
    years_of_experience INT,
    department_id INT,  -- New column
    phone_number VARCHAR(15)
);

CREATE TABLE Treatments (
    treatment_id INT PRIMARY KEY,
    patient_id INT,
    treatment VARCHAR(200),
    cost DECIMAL(10, 2),
    treatment_date DATE,
    doctor_id INT,
    outcome VARCHAR(100),
    room_id INT,  -- New column for treatment room
    procedure_id INT, -- Reference to Medical Procedures
    medication_id INT, -- Reference to Medications
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id),
    FOREIGN KEY (procedure_id) REFERENCES MedicalProcedures(procedure_id),
    FOREIGN KEY (medication_id) REFERENCES Medications(medication_id)
);

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_type VARCHAR(50),
    floor INT,
    occupancy_status VARCHAR(20),
    nurse_id INT, -- Nurse in charge of the room
    FOREIGN KEY (nurse_id) REFERENCES Nurses(nurse_id)
);

CREATE TABLE Medications (
    medication_id INT PRIMARY KEY,
    name VARCHAR(100),
    dosage VARCHAR(50),
    cost DECIMAL(8, 2),
    side_effects VARCHAR(255)
);

CREATE TABLE MedicalProcedures (
    procedure_id INT PRIMARY KEY,
    name VARCHAR(100),
    description VARCHAR(500),
    cost DECIMAL(10, 2),
    doctor_id INT, -- Doctor who performs the procedure
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

CREATE TABLE Billing (
    billing_id INT PRIMARY KEY,
    patient_id INT,
    total_cost DECIMAL(10, 2),
    insurance_coverage DECIMAL(10, 2),
    patient_payment DECIMAL(10, 2),
    payment_status VARCHAR(50), -- e.g., Paid, Pending
    billing_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    name VARCHAR(100),
    head_of_department INT, -- Doctor responsible for the department
    FOREIGN KEY (head_of_department) REFERENCES Doctors(doctor_id)
);

CREATE TABLE Nurses (
    nurse_id INT PRIMARY KEY,
    name VARCHAR(100),
    shift_id INT,  -- Reference to Shifts
    phone_number VARCHAR(15),
    FOREIGN KEY (shift_id) REFERENCES shifts(shift_id)
);
select * from nurses;

CREATE TABLE LabTests (
    test_id INT PRIMARY KEY,
    patient_id INT,
    test_type VARCHAR(100),
    test_date DATE,
    result VARCHAR(500),
    doctor_id INT, -- Doctor who ordered the test
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    purpose VARCHAR(200),
    pat_status VARCHAR(50), -- e.g., Completed, Canceled, Pending
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

CREATE TABLE Insurance (
    insurance_id INT PRIMARY KEY,
    provider_name VARCHAR(100),
    plan_type VARCHAR(50),
    coverage_percent DECIMAL(5, 2)
);

CREATE TABLE Shifts (
    shift_id INT PRIMARY KEY,
    shift_name VARCHAR(100), -- e.g., Morning, Evening, Night
    start_time TIME,
    end_time TIME
);

-- Insert into Patients
INSERT INTO Patients VALUES (1, 'John Doe', 45, 'Male', '123 Elm St', '555-1234', 1, '2024-10-01', '2024-10-10', 101, 1, 'Recovering from pneumonia');
INSERT INTO Patients VALUES (2, 'Jane Smith', 36, 'Female', '456 Oak St', '555-5678', 2, '2024-09-28', '2024-10-07', 102, 2, 'Post-operative recovery');
INSERT INTO Patients VALUES (3, 'Michael Brown', 60, 'Male', '789 Pine St', '555-9101', 3, '2024-09-25', '2024-10-05', 103, 3, 'Kidney failure treatment');
INSERT INTO Patients VALUES (4, 'Emily Davis', 50, 'Female', '321 Birch St', '555-1212', 4, '2024-10-02', '2024-10-12', 104, 4, 'Chemotherapy for cancer');
INSERT INTO Patients VALUES (5, 'David Wilson', 29, 'Male', '654 Cedar St', '555-1313', 5, '2024-09-30', '2024-10-09', 105, 5, 'Fractured leg');
INSERT INTO Patients VALUES (6, 'Laura Garcia', 40, 'Female', '987 Maple St', '555-1414', 6, '2024-10-03', '2024-10-11', 106, 6, 'Diabetes management');
INSERT INTO Patients VALUES (7, 'Robert Martinez', 55, 'Male', '258 Spruce St', '555-1515', 7, '2024-09-27', '2024-10-06', 107, 7, 'Heart bypass surgery recovery');
INSERT INTO Patients VALUES (8, 'Sophia Lee', 33, 'Female', '147 Walnut St', '555-1616', 8, '2024-10-05', '2024-10-13', 108, 8, 'Postpartum care');
INSERT INTO Patients VALUES (9, 'Daniel White', 48, 'Male', '369 Chestnut St', '555-1717', 9, '2024-09-29', '2024-10-08', 109, 9, 'Liver cirrhosis treatment');
INSERT INTO Patients VALUES (10, 'Olivia Harris', 42, 'Female', '741 Redwood St', '555-1818', 10, '2024-10-01', '2024-10-10', 110, 10, 'Asthma exacerbation');
INSERT INTO Patients VALUES (11, 'Liam Thompson', 62, 'Male', '963 Magnolia St', '555-1919', 11, '2024-09-26', '2024-10-07', 111, 11, 'Stroke recovery');
INSERT INTO Patients VALUES (12, 'Ava Rodriguez', 27, 'Female', '852 Palm St', '555-2020', 12, '2024-10-04', '2024-10-13', 112, 12, 'Appendectomy recovery');
INSERT INTO Patients VALUES (13, 'Ethan Clark', 38, 'Male', '963 Willow St', '555-2121', 13, '2024-09-28', '2024-10-08', 113, 13, 'Severe allergic reaction');
INSERT INTO Patients VALUES (14, 'Isabella Lewis', 34, 'Female', '753 Hickory St', '555-2222', 14, '2024-09-30', '2024-10-09', 114, 14, 'Migraine management');
INSERT INTO Patients VALUES (15, 'James Walker', 59, 'Male', '159 Poplar St', '555-2323', 15, '2024-10-02', '2024-10-12', 115, 15, 'Chronic obstructive pulmonary disease (COPD)');
INSERT INTO Patients VALUES (16, 'Mia Young', 44, 'Female', '951 Sycamore St', '555-2424', 16, '2024-09-25', '2024-10-06', 116, 16, 'Hypertension management');
INSERT INTO Patients VALUES (17, 'Noah King', 52, 'Male', '951 Laurel St', '555-2525', 17, '2024-09-27', '2024-10-08', 117, 17, 'Gallbladder removal');
INSERT INTO Patients VALUES (18, 'Emma Scott', 39, 'Female', '159 Olive St', '555-2626', 18, '2024-10-03', '2024-10-11', 118, 18, 'Hip replacement surgery recovery');
INSERT INTO Patients VALUES (19, 'Alexander Perez', 61, 'Male', '456 Elmwood St', '555-2727', 19, '2024-10-06', '2024-10-15', 119, 19, 'Chronic kidney disease');
INSERT INTO Patients VALUES (20, 'Amelia Baker', 30, 'Female', '123 Maplewood St', '555-2828', 20, '2024-09-26', '2024-10-05', 120, 20, 'Anemia treatment');

-- Sample Doctors
-- Insert into Doctors
INSERT INTO Doctors VALUES (101, 'Dr. John Carter', 'Cardiology', 25, 1, '555-0123');
INSERT INTO Doctors VALUES (102, 'Dr. Emma Roberts', 'Pulmonology', 18, 2, '555-3456');
INSERT INTO Doctors VALUES (103, 'Dr. Laura Carter', 'Neurology', 20, 3, '555-2345');
INSERT INTO Doctors VALUES (104, 'Dr. Mark Taylor', 'Gastroenterology', 12, 4, '555-5678');
INSERT INTO Doctors VALUES (105, 'Dr. Nancy Lee', 'Orthopedics', 22, 5, '555-6789');
INSERT INTO Doctors VALUES (106, 'Dr. Daniel Adams', 'General Surgery', 18, 6, '555-7890');
INSERT INTO Doctors VALUES (107, 'Dr. Carol Foster', 'Emergency Medicine', 25, 7, '555-8901');
INSERT INTO Doctors VALUES (108, 'Dr. Paul Thomas', 'Gastroenterology', 12, 8, '555-9012');
INSERT INTO Doctors VALUES (109, 'Dr. Emily Green', 'Pulmonology', 15, 9, '555-0123');
INSERT INTO Doctors VALUES (110, 'Dr. Michael Hill', 'Pulmonology', 18, 10, '555-3214');
INSERT INTO Doctors VALUES (111, 'Dr. Lisa Parker', 'Gastroenterology', 16, 11, '555-4321');
INSERT INTO Doctors VALUES (112, 'Dr. Patricia Hall', 'Oncology', 14, 12, '555-5678');
INSERT INTO Doctors VALUES (113, 'Dr. Richard Scott', 'Endocrinology', 20, 13, '555-6789');
INSERT INTO Doctors VALUES (114, 'Dr. Susan Evans', 'Orthopedics', 22, 14, '555-7890');
INSERT INTO Doctors VALUES (115, 'Dr. Jason Walker', 'Cardiology', 25, 15, '555-8901');
INSERT INTO Doctors VALUES (116, 'Dr. Henry White', 'Pediatrics', 18, 16, '555-9012');
INSERT INTO Doctors VALUES (117, 'Dr. Olivia Clark', 'Neurology', 20, 17, '555-0123');
INSERT INTO Doctors VALUES (118, 'Dr. David Lewis', 'Dermatology', 12, 18, '555-2345');
INSERT INTO Doctors VALUES (119, 'Dr. Barbara Moore', 'ENT', 10, 19, '555-3456');
INSERT INTO Doctors VALUES (120, 'Dr. Steve Garcia', 'Pediatrics', 20, 20, '555-6789');


-- Sample Treatments
-- Insert into Treatments
INSERT INTO Treatments VALUES (1, 1, 'Heart Surgery', 30000, '2023-01-11', 101, 'Successful', 201, 1, 1);
INSERT INTO Treatments VALUES (2, 2, 'Asthma Inhaler Therapy', 1000, '2023-02-16', 102, 'Improved', 202, NULL, 2);
INSERT INTO Treatments VALUES (3, 3, 'Stroke Rehabilitation', 25000, '2023-03-02', 103, 'Ongoing', 203, NULL, NULL);
INSERT INTO Treatments VALUES (4, 4, 'Pneumonia Treatment', 8000, '2023-04-06', 104, 'Successful', 204, NULL, 2);
INSERT INTO Treatments VALUES (5, 5, 'Fracture Surgery', 15000, '2023-05-03', 105, 'Improved', 205, NULL, 3);
INSERT INTO Treatments VALUES (6, 6, 'Appendectomy', 20000, '2023-06-16', 106, 'Successful', 206, NULL, 4);
INSERT INTO Treatments VALUES (7, 7, 'Heart Surgery', 40000, '2023-07-02', 107, 'Successful', 207, 1, 5);
INSERT INTO Treatments VALUES (8, 8, 'Gallbladder Surgery', 12000, '2023-07-21', 108, 'Successful', 208, 1, 2);
INSERT INTO Treatments VALUES (9, 9, 'Asthma Inhaler Therapy', 1000, '2023-08-02', 109, 'Ongoing', 209, NULL, 3);
INSERT INTO Treatments VALUES (10, 10, 'COPD Management', 15000, '2023-09-06', 110, 'Improved', 210, NULL, 6);
INSERT INTO Treatments VALUES (11, 11, 'Gallstone Removal', 14000, '2023-09-26', 111, 'Successful', 211, 1, 3);
INSERT INTO Treatments VALUES (12, 12, 'Pneumonia Treatment', 9000, '2023-10-02', 112, 'Successful', 212, NULL, 2);
INSERT INTO Treatments VALUES (13, 13, 'Diabetes Management', 6000, '2023-09-03', 113, 'Ongoing', 213, NULL, 3);
INSERT INTO Treatments VALUES (14, 14, 'Arthritis Medication', 5000, '2023-08-02', 114, 'Improved', 214, NULL, 2);
INSERT INTO Treatments VALUES (15, 15, 'Back Pain Therapy', 7000, '2023-08-15', 115, 'Ongoing', 215, NULL, NULL);
INSERT INTO Treatments VALUES (16, 16, 'Hypertension Management', 8000, '2023-07-10', 116, 'Improved', 216, NULL, 1);
INSERT INTO Treatments VALUES (17, 17, 'Kidney Stone Removal', 18000, '2023-06-07', 117, 'Successful', 217, 2, 4);
INSERT INTO Treatments VALUES (18, 18, 'Migraine Therapy', 4000, '2023-05-11', 118, 'Ongoing', 218, NULL, 2);
INSERT INTO Treatments VALUES (19, 19, 'Hernia Surgery', 25000, '2023-04-09', 119, 'Successful', 219, 2, 5);
INSERT INTO Treatments VALUES (20, 20, 'Asthma Inhaler Therapy', 1000, '2023-03-02', 120, 'Improved', 220, NULL, 2);


-- Sample Medications
-- Insert into Medications
INSERT INTO Medications VALUES (1, 'Antibiotics', '500mg', 200, 'Nausea, Dizziness');
INSERT INTO Medications VALUES (2, 'Painkillers', '50mg', 100, 'Drowsiness');
INSERT INTO Medications VALUES (3, 'Blood Thinners', '100mg', 150, 'Increased bleeding risk');
INSERT INTO Medications VALUES (4, 'Inhalers', '200mg', 50, 'Mild cough');
INSERT INTO Medications VALUES (5, 'Diabetes Medication', '250mg', 300, 'Weight gain');
INSERT INTO Medications VALUES (6, 'Antidepressants', '100mg', 500, 'Mood swings');
INSERT INTO Medications VALUES (7, 'Insulin', '10 units', 400, 'Low blood sugar');
INSERT INTO Medications VALUES (8, 'Migraine Medication', '150mg', 350, 'Dizziness');
INSERT INTO Medications VALUES (9, 'Statins', '20mg', 250, 'Muscle pain');
INSERT INTO Medications VALUES (10, 'Antacids', '75mg', 30, 'Bloating');
INSERT INTO Medications VALUES (11, 'Antihypertensives', '300mg', 250, 'Fatigue');
INSERT INTO Medications VALUES (12, 'Anti-inflammatory', '100mg', 100, 'Stomach pain');
INSERT INTO Medications VALUES (13, 'Allergy Medication', '10mg', 20, 'Dry mouth');
INSERT INTO Medications VALUES (14, 'Antibiotics', '250mg', 150, 'Rash');
INSERT INTO Medications VALUES (15, 'Cough Suppressant', '100mg', 75, 'Drowsiness');
INSERT INTO Medications VALUES (16, 'Pain Relief Cream', '50g', 25, 'Skin irritation');
INSERT INTO Medications VALUES (17, 'Sleeping Pills', '10mg', 300, 'Drowsiness');
INSERT INTO Medications VALUES (18, 'Antiseptic Cream', '30g', 50, 'Mild burn');
INSERT INTO Medications VALUES (19, 'Laxatives', '5mg', 10, 'Cramps');
INSERT INTO Medications VALUES (20, 'Antipsychotics', '500mg', 600, 'Mood swings');

-- Insert into Billing
-- Insert into Billing
INSERT INTO Billing VALUES (1, 1, 1500.00, 1200.00, 300.00, 'Paid', '2024-10-12');
INSERT INTO Billing VALUES (2, 2, 2500.00, 2000.00, 500.00, 'Pending', '2024-10-13');
INSERT INTO Billing VALUES (3, 3, 1800.00, 1400.00, 400.00, 'Paid', '2024-10-14');
INSERT INTO Billing VALUES (4, 4, 3200.00, 2500.00, 700.00, 'Paid', '2024-10-15');
INSERT INTO Billing VALUES (5, 5, 2200.00, 1800.00, 400.00, 'Pending', '2024-10-16');
INSERT INTO Billing VALUES (6, 6, 1700.00, 1500.00, 200.00, 'Paid', '2024-10-17');
INSERT INTO Billing VALUES (7, 7, 4500.00, 4000.00, 500.00, 'Pending', '2024-10-18');
INSERT INTO Billing VALUES (8, 8, 3000.00, 2500.00, 500.00, 'Paid', '2024-10-19');
INSERT INTO Billing VALUES (9, 9, 2400.00, 1900.00, 500.00, 'Pending', '2024-10-20');
INSERT INTO Billing VALUES (10, 10, 1600.00, 1300.00, 300.00, 'Paid', '2024-10-21');
INSERT INTO Billing VALUES (11, 11, 3700.00, 3200.00, 500.00, 'Paid', '2024-10-22');
INSERT INTO Billing VALUES (12, 12, 2800.00, 2300.00, 500.00, 'Pending', '2024-10-23');
INSERT INTO Billing VALUES (13, 13, 2100.00, 1800.00, 300.00, 'Paid', '2024-10-24');
INSERT INTO Billing VALUES (14, 14, 1900.00, 1600.00, 300.00, 'Paid', '2024-10-25');
INSERT INTO Billing VALUES (15, 15, 4000.00, 3500.00, 500.00, 'Pending', '2024-10-26');
INSERT INTO Billing VALUES (16, 16, 2600.00, 2200.00, 400.00, 'Paid', '2024-10-27');
INSERT INTO Billing VALUES (17, 17, 3100.00, 2600.00, 500.00, 'Pending', '2024-10-28');
INSERT INTO Billing VALUES (18, 18, 2900.00, 2400.00, 500.00, 'Paid', '2024-10-29');
INSERT INTO Billing VALUES (19, 19, 2300.00, 1900.00, 400.00, 'Pending', '2024-10-30');
INSERT INTO Billing VALUES (20, 20, 3400.00, 2900.00, 500.00, 'Paid', '2024-10-31');

select * from nurses;
-- Insert into Nurses
Insert INTO Nurses VALUES (1, 'Nurse Amy Brown', 1, '555-1111');
INSERT INTO Nurses VALUES (2, 'Nurse Brian Green', 2, '555-2222');
INSERT INTO Nurses VALUES (3, 'Nurse Clara Johnson', 1, '555-3333');
INSERT INTO Nurses VALUES (4, 'Nurse David Lee', 2,'555-4444');
INSERT INTO Nurses VALUES (5, 'Nurse Emma Davis', 1, '555-5555');
INSERT INTO Nurses VALUES (6, 'Nurse Fiona White', 2,'555-6666');
INSERT INTO Nurses VALUES (7, 'Nurse George Martin', 1,  '555-7777');
INSERT INTO Nurses VALUES (8, 'Nurse Hannah Clark', 2,  '555-8888');
INSERT INTO Nurses VALUES (9, 'Nurse Ian Lewis', 1,  '555-9999');
INSERT INTO Nurses VALUES (10, 'Nurse Julia Walker',2,  '555-0000');
INSERT INTO Nurses VALUES (11, 'Nurse Karen Hall', 1,  '555-1212');
INSERT INTO Nurses VALUES (12, 'Nurse Liam Scott', 2,  '555-1313');
INSERT INTO Nurses VALUES (13, 'Nurse Megan Harris', 1, '555-1414');
INSERT INTO Nurses VALUES (14, 'Nurse Nick Adams', 2,  '555-1515');
INSERT INTO Nurses VALUES (15, 'Nurse Olivia Taylor', 1, '555-1616');
INSERT INTO Nurses VALUES (16, 'Nurse Peter Evans', 2, '555-1717');
INSERT INTO Nurses VALUES (17, 'Nurse Quinn Foster', 1, '555-1818');
INSERT INTO Nurses VALUES (18, 'Nurse Rachel King', 2, '555-1919');
INSERT INTO Nurses VALUES (19, 'Nurse Samuel Cooper', 1, '555-2020');
INSERT INTO Nurses VALUES (20, 'Nurse Tracy Morgan', 2, '555-2121');


-- Insert into Appointments
INSERT INTO Appointments VALUES (1, 11, 108, '2023-09-25', 'Gallbladder Consultation', 'Completed');
INSERT INTO Appointments VALUES (2, 12, 109, '2023-10-01', 'Pneumonia Checkup', 'Completed');
INSERT INTO Appointments VALUES (3, 13, 101, '2023-09-02', 'Heart Checkup', 'Completed');
INSERT INTO Appointments VALUES (4, 14, 102, '2023-08-15', 'Asthma Follow-up', 'Missed');
INSERT INTO Appointments VALUES (5, 15, 103, '2023-07-01', 'Stroke Consultation', 'Completed');
INSERT INTO Appointments VALUES (6, 16, 104, '2023-06-20', 'Pneumonia Follow-up', 'Missed');
INSERT INTO Appointments VALUES (7, 17, 105, '2023-05-11', 'Fracture Checkup', 'Completed');
INSERT INTO Appointments VALUES (8, 18, 106, '2023-04-08', 'Appendicitis Surgery Consultation', 'Completed');
INSERT INTO Appointments VALUES (9, 19, 107, '2023-03-25', 'Heart Follow-up', 'Completed');
INSERT INTO Appointments VALUES (10, 20, 108, '2023-02-15', 'Gallbladder Checkup', 'Completed');
INSERT INTO Appointments VALUES (11, 21, 109, '2023-01-11', 'Asthma Management', 'Completed');
INSERT INTO Appointments VALUES (12, 22, 110, '2023-03-22', 'COPD Management', 'Missed');
INSERT INTO Appointments VALUES (13, 23, 111, '2023-04-15', 'Gallstone Consultation', 'Completed');
INSERT INTO Appointments VALUES (14, 24, 112, '2023-05-05', 'Pneumonia Checkup', 'Completed');
INSERT INTO Appointments VALUES (15, 25, 113, '2023-06-12', 'Diabetes Consultation', 'Completed');
INSERT INTO Appointments VALUES (16, 26, 114, '2023-07-18', 'Arthritis Checkup', 'Completed');
INSERT INTO Appointments VALUES (17, 27, 115, '2023-08-23', 'Back Pain Consultation', 'Missed');
INSERT INTO Appointments VALUES (18, 28, 116, '2023-09-06', 'Hypertension Consultation', 'Completed');
INSERT INTO Appointments VALUES (19, 29, 117, '2023-10-10', 'Kidney Stones Follow-up', 'Completed');
INSERT INTO Appointments VALUES (20, 30, 118, '2023-11-02', 'Migraine Checkup', 'Missed');
INSERT INTO Appointments VALUES (21, 11, 101, '2023-09-25', 'Heart Consultation', 'Completed');
INSERT INTO Appointments VALUES (22, 12, 102, '2023-10-01', 'Asthma Checkup', 'Completed');
INSERT INTO Appointments VALUES (23, 13, 103, '2023-09-02', 'Stroke Management', 'Completed');
INSERT INTO Appointments VALUES (24, 14, 104, '2023-08-15', 'Pneumonia Follow-up', 'Completed');
INSERT INTO Appointments VALUES (25, 15, 105, '2023-07-01', 'Fracture Consultation', 'Missed');
INSERT INTO Appointments VALUES (26, 16, 106, '2023-06-20', 'Appendicitis Management', 'Completed');
INSERT INTO Appointments VALUES (27, 17, 107, '2023-05-11', 'Heart Management', 'Completed');
INSERT INTO Appointments VALUES (28, 18, 108, '2023-04-08', 'Gallbladder Surgery Consultation', 'Missed');
INSERT INTO Appointments VALUES (29, 19, 109, '2023-03-25', 'Asthma Consultation', 'Completed');
INSERT INTO Appointments VALUES (30, 20, 110, '2023-02-15', 'COPD Management', 'Completed');


-- Insert into Departments
INSERT INTO Departments VALUES (1, 'Cardiology', 'Heart and Blood Vessel Care');
INSERT INTO Departments VALUES (2, 'Pulmonology', 'Lung and Respiratory Care');
INSERT INTO Departments VALUES (3, 'Gastroenterology', 'Digestive System Care');
INSERT INTO Departments VALUES (4, 'Oncology', 'Cancer Treatment and Care');
INSERT INTO Departments VALUES (5, 'Orthopedics', 'Bone and Joint Care');
INSERT INTO Departments VALUES (6, 'Neurology', 'Nervous System Care');
INSERT INTO Departments VALUES (7, 'Pediatrics', 'Childrens', 'Health Care');
INSERT INTO Departments VALUES (8, 'Dermatology', 'Skin Care');
INSERT INTO Departments VALUES (9, 'Endocrinology', 'Hormonal Disorders');
INSERT INTO Departments VALUES (10, 'ENT', 'Ear, Nose, and Throat Care');
INSERT INTO Departments VALUES (11, 'Urology', 'Urinary System and Male Reproductive Health');
INSERT INTO Departments VALUES (12, 'Psychiatry', 'Mental Health Services');
INSERT INTO Departments VALUES (13, 'Emergency Medicine', 'Immediate Care for Acute Conditions');
INSERT INTO Departments VALUES (14, 'Family Medicine', 'Comprehensive Health Care for All Ages');
INSERT INTO Departments VALUES (15, 'Rheumatology', 'Joint and Autoimmune Disorders');
INSERT INTO Departments VALUES (16, 'Infectious Diseases', 'Treatment of Infectious Diseases');
INSERT INTO Departments VALUES (17, 'Obstetrics and Gynecology', 'Women\', 'Health Care');
INSERT INTO Departments VALUES (18, 'Physical Medicine and Rehabilitation', 'Restorative Care for Injuries');
INSERT INTO Departments VALUES (19, 'Anesthesiology', 'Pain Management and Anesthesia');
INSERT INTO Departments VALUES (20, 'Radiology', 'Medical Imaging and Diagnostics');


-- Insert into Insurance
INSERT INTO Insurance VALUES (1, 'HealthCare Plus', 'Gold', 80.00);
INSERT INTO Insurance VALUES (2, 'MediSecure', 'Silver', 70.00);
INSERT INTO Insurance VALUES (3, 'Wellness Shield', 'Platinum', 90.00);
INSERT INTO Insurance VALUES (4, 'CareMax', 'Gold', 85.00);
INSERT INTO Insurance VALUES (5, 'Family First', 'Bronze', 60.00);
INSERT INTO Insurance VALUES (6, 'Total Health', 'Silver', 75.00);
INSERT INTO Insurance VALUES (7, 'SafeGuard', 'Gold', 82.00);
INSERT INTO Insurance VALUES (8, 'MediChoice', 'Platinum', 95.00);
INSERT INTO Insurance VALUES (9, 'Healthy Life', 'Gold', 80.00);
INSERT INTO Insurance VALUES (10, 'WellBeing Insurance', 'Silver', 72.00);
INSERT INTO Insurance VALUES (11, 'Prime Health', 'Gold', 88.00);
INSERT INTO Insurance VALUES (12, 'Secure Health', 'Silver', 68.00);
INSERT INTO Insurance VALUES (13, 'Care First', 'Platinum', 92.00);
INSERT INTO Insurance VALUES (14, 'FamilyCare', 'Gold', 84.00);
INSERT INTO Insurance VALUES (15, 'HealthWise', 'Bronze', 65.00);
INSERT INTO Insurance VALUES (16, 'Dynamic Health', 'Silver', 78.00);
INSERT INTO Insurance VALUES (17, 'Universal Health', 'Gold', 89.00);
INSERT INTO Insurance VALUES (18, 'Total Wellness', 'Platinum', 96.00);
INSERT INTO Insurance VALUES (19, 'QuickCare', 'Silver', 73.00);
INSERT INTO Insurance VALUES (20, 'ProtectPlus', 'Gold', 81.00);


  Delete from shifts where shift_id between 1 and 20;
-- Insert into Shifts
INSERT INTO Shifts VALUES (1, 'Morning', '08:00:00', '16:00:00');
INSERT INTO Shifts VALUES (2, 'Night', '16:00:00', '00:00:00');
select * from shifts;

-- Insert into Rooms
select * from rooms;

select * from rooms;
update rooms set room_type='single'  where room_id=1; update rooms set floor=1  where room_id=1;
update rooms set room_type='single'  where room_id=2; update rooms set floor=1  where room_id=2;
update rooms set room_type='single'  where room_id=3; update rooms set floor=1  where room_id=3;
update rooms set room_type='single'  where room_id=4; update rooms set floor=1  where room_id=4;
update rooms set room_type='single'  where room_id=5; update rooms set floor=2  where room_id=5;
update rooms set room_type='double'  where room_id=6; update rooms set floor=2  where room_id=6;
update rooms set room_type='double'  where room_id=7; update rooms set floor=2  where room_id=7;
update rooms set room_type='double'  where room_id=8; update rooms set floor=2  where room_id=8;
update rooms set room_type='double'  where room_id=9; update rooms set floor=3  where room_id=9;
update rooms set room_type='double'  where room_id=10; update rooms set floor=3  where room_id=10;
update rooms set room_type='ICU'  where room_id=11; update rooms set floor=3  where room_id=11;
update rooms set room_type='ICU'  where room_id=12; update rooms set floor=3  where room_id=12;
update rooms set room_type='ICU'  where room_id=13; update rooms set floor=4  where room_id=13;
update rooms set room_type='ICU'  where room_id=14; update rooms set floor=4  where room_id=14;
update rooms set room_type='ICU'  where room_id=15; update rooms set floor=4  where room_id=15;
update rooms set room_type='single'  where room_id=16; update rooms set floor=4  where room_id=16;
update rooms set room_type='double'  where room_id=17; update rooms set floor=5  where room_id=17;
update rooms set room_type='single'  where room_id=18; update rooms set floor=5  where room_id=18;
update rooms set room_type='double'  where room_id=19; update rooms set floor=5  where room_id=19;
update rooms set room_type='single'  where room_id=20; update rooms set floor=5  where room_id=20;

-- Insert into Departments
INSERT INTO Departments VALUES (1, 'Cardiology', 101);
INSERT INTO Departments VALUES (2, 'Pulmonology', 102);
INSERT INTO Departments VALUES (3, 'Gastroenterology', 103);
INSERT INTO Departments VALUES (4, 'Oncology', 104);
INSERT INTO Departments VALUES (5, 'Orthopedics', 105);
INSERT INTO Departments VALUES (6, 'Neurology', 106);
INSERT INTO Departments VALUES (7, 'Pediatrics', 107);
INSERT INTO Departments VALUES (8, 'Dermatology', 108);
INSERT INTO Departments VALUES (9, 'Endocrinology', 109);
INSERT INTO Departments VALUES (10, 'ENT', 110);
INSERT INTO Departments VALUES (11, 'Urology', 111);
INSERT INTO Departments VALUES (12, 'Psychiatry', 112);
INSERT INTO Departments VALUES (13, 'Emergency Medicine', 113);
INSERT INTO Departments VALUES (14, 'Family Medicine', 114);
INSERT INTO Departments VALUES (15, 'Rheumatology', 115);
INSERT INTO Departments VALUES (16, 'Infectious Diseases', 116);
INSERT INTO Departments VALUES (17, 'Obstetrics and Gynecology', 117);
INSERT INTO Departments VALUES (18, 'Physical Medicine and Rehabilitation', 118);
INSERT INTO Departments VALUES (19, 'Anesthesiology', 119);
INSERT INTO Departments VALUES (20, 'Radiology', 120);

-- Insert into LabTests
INSERT INTO LabTests VALUES (21, 1, 'Complete Blood Count (CBC)', '2024-10-01', 'Normal', 101);
INSERT INTO LabTests VALUES (22, 2, 'Liver Function Test', '2024-09-28', 'Elevated ALT levels', 102);
INSERT INTO LabTests VALUES (23, 3, 'Kidney Function Test', '2024-10-05', 'Normal', 103);
INSERT INTO LabTests VALUES (24, 4, 'Thyroid Panel', '2024-09-25', 'Hypothyroidism', 104);
INSERT INTO LabTests VALUES (25, 5, 'Lipid Profile', '2024-10-03', 'High LDL levels', 105);
INSERT INTO LabTests VALUES (26, 6, 'Blood Glucose Test', '2024-09-30', 'Normal', 106);
INSERT INTO LabTests VALUES (27, 7, 'Urinalysis', '2024-10-02', 'Normal', 107);
INSERT INTO LabTests VALUES (28, 8, 'COVID-19 PCR Test', '2024-09-26', 'Negative', 108);
INSERT INTO LabTests VALUES (29, 9, 'MRI Brain Scan', '2024-10-06', 'No abnormalities', 109);
INSERT INTO LabTests VALUES (30, 10, 'Chest X-ray', '2024-09-27', 'Signs of mild pneumonia', 110);
INSERT INTO LabTests VALUES (11, 11, 'Electrocardiogram (ECG)', '2024-10-04', 'Normal', 111);
INSERT INTO LabTests VALUES (12, 12, 'Stool Test', '2024-09-29', 'Positive for infection', 112);
INSERT INTO LabTests VALUES (13, 13, 'Allergy Test', '2024-10-01', 'Allergic to pollen', 113);
INSERT INTO LabTests VALUES (14, 14, 'Hemoglobin A1c Test', '2024-09-25', 'Pre-diabetic', 114);
INSERT INTO LabTests VALUES (15, 15, 'CT Scan Abdomen', '2024-10-05', 'No abnormalities', 115);
INSERT INTO LabTests VALUES (16, 16, 'Bone Density Test', '2024-09-30', 'Low bone density', 116);
INSERT INTO LabTests VALUES (17, 17, 'Blood Type Test', '2024-10-02', 'O Positive', 117);
INSERT INTO LabTests VALUES (18, 18, 'Prostate-Specific Antigen (PSA)', '2024-10-06', 'Elevated levels', 118);
INSERT INTO LabTests VALUES (19, 19, 'HIV Test', '2024-09-28', 'Negative', 119);
INSERT INTO LabTests VALUES (20, 20, 'Genetic Testing', '2024-09-26', 'No genetic disorders detected', 120);


-- Insert into Appointments
INSERT INTO Appointments VALUES (1, 1, 101, '2024-10-12', 'Routine check-up', 'Completed');
INSERT INTO Appointments VALUES (2, 2, 102, '2024-10-13', 'Post-surgery follow-up', 'Pending');
INSERT INTO Appointments VALUES (3, 3, 103, '2024-10-14', 'Blood pressure monitoring', 'Completed');
INSERT INTO Appointments VALUES (4, 4, 104, '2024-10-15', 'Chemotherapy session', 'Completed');
INSERT INTO Appointments VALUES (5, 5, 105, '2024-10-16', 'Fracture assessment', 'Canceled');
INSERT INTO Appointments VALUES (6, 6, 106, '2024-10-17', 'Diabetes check-up', 'Pending');
INSERT INTO Appointments VALUES (7, 7, 107, '2024-10-18', 'Heart surgery consultation', 'Completed');
INSERT INTO Appointments VALUES (8, 8, 108, '2024-10-19', 'Prenatal check-up', 'Completed');
INSERT INTO Appointments VALUES (9, 9, 109, '2024-10-20', 'Liver disease follow-up', 'Pending');
INSERT INTO Appointments VALUES (10, 10, 110, '2024-10-21', 'Asthma management', 'Completed');
INSERT INTO Appointments VALUES (11, 11, 111, '2024-10-22', 'Stroke rehabilitation', 'Canceled');
INSERT INTO Appointments VALUES (12, 12, 112, '2024-10-23', 'Post-surgery wound check', 'Pending');
INSERT INTO Appointments VALUES (13, 13, 113, '2024-10-24', 'Allergy treatment consultation', 'Completed');
INSERT INTO Appointments VALUES (14, 14, 114, '2024-10-25', 'Migraine management', 'Completed');
INSERT INTO Appointments VALUES (15, 15, 115, '2024-10-26', 'COPD check-up', 'Pending');
INSERT INTO Appointments VALUES (16, 16, 116, '2024-10-27', 'Hypertension check-up', 'Completed');
INSERT INTO Appointments VALUES (17, 17, 117, '2024-10-28', 'Gallbladder surgery follow-up', 'Canceled');
INSERT INTO Appointments VALUES (18, 18, 118, '2024-10-29', 'Hip replacement check-up', 'Pending');
INSERT INTO Appointments VALUES (19, 19, 119, '2024-10-30', 'Chronic kidney disease consultation', 'Completed');
INSERT INTO Appointments VALUES (20, 20, 120, '2024-10-31', 'Anemia follow-up', 'Pending');


-- Insert into MedicalProcedures
INSERT INTO MedicalProcedures VALUES (201, 'Appendectomy', 'Surgical removal of the appendix.', 3500.00, 101);
INSERT INTO MedicalProcedures VALUES (202, 'Hip Replacement', 'Surgical replacement of the hip joint.', 12000.00, 102);
INSERT INTO MedicalProcedures VALUES (203, 'Cataract Surgery', 'Removal of the eye lens affected by cataract.', 5000.00, 103);
INSERT INTO MedicalProcedures VALUES (204, 'Coronary Artery Bypass', 'Surgical procedure to improve blood flow to the heart.', 15000.00, 104);
INSERT INTO MedicalProcedures VALUES (205, 'Gallbladder Removal', 'Surgical removal of the gallbladder.', 4000.00, 105);
INSERT INTO MedicalProcedures VALUES (206, 'Knee Replacement', 'Surgical replacement of the knee joint.', 11000.00, 106);
INSERT INTO MedicalProcedures VALUES (207, 'Tonsillectomy', 'Surgical removal of the tonsils.', 3000.00, 107);
INSERT INTO MedicalProcedures VALUES (208, 'Hysterectomy', 'Surgical removal of the uterus.', 8000.00, 108);
INSERT INTO MedicalProcedures VALUES (209, 'Angioplasty', 'Procedure to restore blood flow through the artery.', 10000.00, 109);
INSERT INTO MedicalProcedures VALUES (210, 'Spinal Fusion', 'Surgical procedure to join two or more vertebrae in the spine.', 18000.00, 110);
INSERT INTO MedicalProcedures VALUES (211, 'Laparoscopy', 'Minimally invasive surgery for diagnosis or treatment.', 6000.00, 111);
INSERT INTO MedicalProcedures VALUES (212, 'Colonoscopy', 'Examination of the colon using a scope.', 2500.00, 112);
INSERT INTO MedicalProcedures VALUES (213, 'C-Section', 'Surgical delivery of a baby through the mother’s abdomen.', 10000.00, 113);
INSERT INTO MedicalProcedures VALUES (214, 'Pacemaker Implant', 'Surgical implantation of a pacemaker.', 9000.00, 114);
INSERT INTO MedicalProcedures VALUES (215, 'Thyroidectomy', 'Surgical removal of the thyroid gland.', 7500.00, 115);
INSERT INTO MedicalProcedures VALUES (216, 'Arthroscopy', 'Minimally invasive joint surgery.', 8500.00, 116);
INSERT INTO MedicalProcedures VALUES (217, 'Lumpectomy', 'Surgical removal of a lump from the breast.', 7000.00, 117);
INSERT INTO MedicalProcedures VALUES (218, 'Hernia Repair', 'Surgical correction of a hernia.', 5500.00, 118);
INSERT INTO MedicalProcedures VALUES (219, 'Kidney Transplant', 'Surgical procedure to transplant a kidney.', 25000.00, 119);
INSERT INTO MedicalProcedures VALUES (220, 'Prostatectomy', 'Surgical removal of the prostate gland.', 10000.00, 120);

-- Insert into Treatments //changed
INSERT INTO Treatments VALUES (401, 1, 'Appendectomy', 3500.00, '2024-10-12', 101, 'Successful', 1, 201, 1);
INSERT INTO Treatments VALUES (402, 2, 'Hip Replacement', 12000.00, '2024-10-13', 102, 'Successful', 2, 202, 2);
INSERT INTO Treatments VALUES (403, 3, 'Cataract Surgery', 5000.00, '2024-10-14', 103, 'Improved Vision', 3, 203, 3);
INSERT INTO Treatments VALUES (404, 4, 'Coronary Artery Bypass', 15000.00, '2024-10-15', 104, 'Stable Recovery', 4, 204, 4);
INSERT INTO Treatments VALUES (405, 5, 'Gallbladder Removal', 4000.00, '2024-10-16', 105, 'Fully Recovered', 5, 205, 5);
INSERT INTO Treatments VALUES (406, 6, 'Knee Replacement', 11000.00, '2024-10-17', 106, 'Improved Mobility', 6, 206, 6);
INSERT INTO Treatments VALUES (407, 7, 'Tonsillectomy', 3000.00, '2024-10-18', 107, 'Recovered', 7, 207, 7);
INSERT INTO Treatments VALUES (408, 8, 'Hysterectomy', 8000.00, '2024-10-19', 108, 'Successful', 8, 208, 8);
INSERT INTO Treatments VALUES (409, 9, 'Angioplasty', 10000.00, '2024-10-20', 109, 'Improved Heart Function', 9, 209, 9);
INSERT INTO Treatments VALUES (410, 10, 'Spinal Fusion', 18000.00, '2024-10-21', 110, 'Stable', 10, 210, 10);
INSERT INTO Treatments VALUES (411, 11, 'Laparoscopy', 6000.00, '2024-10-22', 111, 'Successful Diagnosis', 11, 211, 11);
INSERT INTO Treatments VALUES (412, 12, 'Colonoscopy', 2500.00, '2024-10-23', 112, 'Polyp Removed', 12, 212, 12);
INSERT INTO Treatments VALUES (413, 13, 'C-Section', 10000.00, '2024-10-24', 113, 'Baby Delivered Safely', 13, 213, 13);
INSERT INTO Treatments VALUES (414, 14, 'Pacemaker Implant', 9000.00, '2024-10-25', 114, 'Heart Stabilized', 14, 214, 14);
INSERT INTO Treatments VALUES (415, 15, 'Thyroidectomy', 7500.00, '2024-10-26', 115, 'Thyroid Removed', 15, 215, 15);
INSERT INTO Treatments VALUES (416, 16, 'Arthroscopy', 8500.00, '2024-10-27', 116, 'Improved Joint Mobility', 16, 216, 16);
INSERT INTO Treatments VALUES (417, 17, 'Lumpectomy', 7000.00, '2024-10-28', 117, 'Tumor Removed', 17, 217, 17);
INSERT INTO Treatments VALUES (418, 18, 'Hernia Repair', 5500.00, '2024-10-29', 118, 'Recovered', 18, 218, 18);
INSERT INTO Treatments VALUES (419, 19, 'Kidney Transplant', 25000.00, '2024-10-30', 119, 'Kidney Function Restored', 19, 219, 19);
INSERT INTO Treatments VALUES (420, 20, 'Prostatectomy', 10000.00, '2024-10-31', 120, 'Prostate Removed', 20, 220, 20);

-- Insert into LabTests //changed 
INSERT INTO LabTests VALUES (501, 1, 'Complete Blood Count (CBC)', '2024-10-12', 'Normal', 101);
INSERT INTO LabTests VALUES (502, 2, 'Lipid Profile', '2024-10-13', 'High cholesterol', 102);
INSERT INTO LabTests VALUES (503, 3, 'Thyroid Function Test', '2024-10-14', 'Hypothyroidism detected', 103);
INSERT INTO LabTests VALUES (504, 4, 'Liver Function Test', '2024-10-15', 'Elevated liver enzymes', 104);
INSERT INTO LabTests VALUES (505, 5, 'Kidney Function Test', '2024-10-16', 'Normal', 105);
INSERT INTO LabTests VALUES (506, 6, 'Electrolyte Panel', '2024-10-17', 'Low potassium', 106);
INSERT INTO LabTests VALUES (507, 7, 'Urinalysis', '2024-10-18', 'Infection detected', 107);
INSERT INTO LabTests VALUES (508, 8, 'Hematocrit', '2024-10-19', 'Low hematocrit levels', 108);
INSERT INTO LabTests VALUES (509, 9, 'Blood Glucose Test', '2024-10-20', 'High glucose levels', 109);
INSERT INTO LabTests VALUES (510, 10, 'Vitamin D Test', '2024-10-21', 'Deficiency detected', 110);
INSERT INTO LabTests VALUES (511, 11, 'Calcium Test', '2024-10-22', 'Normal calcium levels', 111);
INSERT INTO LabTests VALUES (512, 12, 'Prothrombin Time (PT)', '2024-10-23', 'Normal clotting', 112);
INSERT INTO LabTests VALUES (513, 13, 'HIV Test', '2024-10-24', 'Negative', 113);
INSERT INTO LabTests VALUES (514, 14, 'Hepatitis B Test', '2024-10-25', 'Negative', 114);
INSERT INTO LabTests VALUES (515, 15, 'Chest X-ray', '2024-10-26', 'Normal', 115);
INSERT INTO LabTests VALUES (516, 16, 'ECG', '2024-10-27', 'Abnormal rhythm', 116);
INSERT INTO LabTests VALUES (517, 17, 'CT Scan', '2024-10-28', 'Lung mass detected', 117);
INSERT INTO LabTests VALUES (518, 18, 'MRI Scan', '2024-10-29', 'Normal', 118);
INSERT INTO LabTests VALUES (519, 19, 'Allergy Test', '2024-10-30', 'Pollen allergy detected', 119);
INSERT INTO LabTests VALUES (520, 20, 'COVID-19 Test', '2024-10-31', 'Negative', 120);

--  1.Insert New Patient
INSERT INTO Patients (patient_id, name, age, gender, address, phone_number, insurance_id, admission_date, discharge_date, doctor_id, room_id, pat_condition) 
VALUES (22, 'Jane Doe', 28, 'Female', '456 Elm St', '555-6789', 1, '2024-01-02', '2024-01-10', 102, 2, 'Recovering');

-- 2. Retrieve All Patients
select * from patients;

-- 3.update patient condition.
UPDATE Patients 
SET pat_condition = 'Stable' 
WHERE patient_id = 1;

select * from patients where patient_id=1;


-- 4.total billing for each patient
SELECT P.name, B.total_cost 
FROM Patients P
JOIN Billing B ON P.patient_id = B.patient_id;

SELECT * FROM LabTests WHERE patient_id = 1;

-- 5. Retrieve All Medical Procedures and Their Costs
SELECT name, cost 
FROM MedicalProcedures;

-- 6. Get the Number of Patients by Gender
SELECT gender, COUNT(*) AS patient_count 
FROM Patients 
GROUP BY gender;

-- 7. Find the Total Billing Amount for Each Insurance Plan
SELECT I.provider_name, SUM(B.total_cost) AS total_billed 
FROM Insurance I
JOIN Billing B ON I.insurance_id = B.patient_id 
GROUP BY I.provider_name;

-- 8. No.of Patients admitted in each room type 
SELECT R.room_type, COUNT(P.patient_id) AS patient_count
FROM Patients P
JOIN Rooms R ON P.room_id = R.room_id
GROUP BY R.room_type
ORDER BY patient_count DESC;


-- 9.Calculate the Average Cost of Medical Procedures
SELECT AVG(cost) AS average_cost 
FROM MedicalProcedures;

-- 10. List All Patients Admitted in a certain period of time.
SELECT name, admission_date 
FROM Patients 
WHERE MONTH(admission_date) between 9 and 10;

-- 11.List of all Doctors having more than 15 years of expierence.
SELECT name, years_of_experience 
FROM Doctors 
WHERE years_of_experience > 15;

-- 12.Get the Details of Patients with Insurance Coverage Above a Certain Percentage
SELECT P.name, I.provider_name, I.coverage_percent 
FROM Patients P 
JOIN Insurance I ON P.insurance_id = I.insurance_id 
WHERE I.coverage_percent > 75.00;

-- 13.Count the Number of Lab Tests Ordered by Each Doctor
select * from  labtests;
SELECT D.name AS doctor_name, COUNT(L.test_id) AS lab_test_count 
FROM LabTests L 
JOIN Doctors D ON L.doctor_id = D.doctor_id 
GROUP BY D.name;

-- 14.Find All Treatments Administered in a Specific Room
SELECT T.treatment_id, T.treatment, T.treatment_date 
FROM Treatments T 
WHERE T.room_id = 3;

-- 15. List of Total Appointments of Doctors.
SELECT D.name AS doctor_name, COUNT(A.appointment_id) AS total_appointments
FROM Doctors D
JOIN Appointments A ON D.doctor_id = A.doctor_id
GROUP BY D.name;

 -- 16.Find the Total Revenue Generated by Each Doctor
SELECT D.name AS doctor_name, SUM(T.cost) AS total_revenue
FROM Doctors D
JOIN Treatments T ON D.doctor_id = T.doctor_id
GROUP BY D.name
ORDER BY total_revenue DESC;

-- 17. Count the  Medical Procedures of each Doctor.
SELECT D.name AS doctor_name, COUNT(MP.procedure_id) AS procedure_count
FROM Doctors D
JOIN MedicalProcedures MP ON D.doctor_id = MP.doctor_id
GROUP BY D.name
ORDER BY procedure_count DESC;


update medicalprocedures set doctor_id=101 where procedure_id=201;
update medicalprocedures set doctor_id=101 where procedure_id=202;
update medicalprocedures set doctor_id=102 where procedure_id=203;
update medicalprocedures set doctor_id=102 where procedure_id=204;
update medicalprocedures set doctor_id=102 where procedure_id=205;
update medicalprocedures set doctor_id=102 where procedure_id=206;
update medicalprocedures set doctor_id=104 where procedure_id=207;
update medicalprocedures set doctor_id=105 where procedure_id=208;
update medicalprocedures set doctor_id=105 where procedure_id=209;
update medicalprocedures set doctor_id=107 where procedure_id=210;
update medicalprocedures set doctor_id=106 where procedure_id=211;
update medicalprocedures set doctor_id=109 where procedure_id=212;
update medicalprocedures set doctor_id=120 where procedure_id=213;
update medicalprocedures set doctor_id=110 where procedure_id=214;
update medicalprocedures set doctor_id=109 where procedure_id=215;
update medicalprocedures set doctor_id=108 where procedure_id=216;
update medicalprocedures set doctor_id=113 where procedure_id=217;
update medicalprocedures set doctor_id=116 where procedure_id=218;
update medicalprocedures set doctor_id=116 where procedure_id=219;
update medicalprocedures set doctor_id=118 where procedure_id=220;


update labtests set patient_id=2 where test_id=501; update labtests set doctor_id=102 where test_id=501;
update labtests set patient_id=2 where test_id=502; update labtests set doctor_id=102 where test_id=502;
update labtests set patient_id=2 where test_id=503; update labtests set doctor_id=103 where test_id=503;
update labtests set patient_id=3 where test_id=504; update labtests set doctor_id=104 where test_id=504;
update labtests set patient_id=2 where test_id=505; update labtests set doctor_id=105 where test_id=505;
update labtests set patient_id=4 where test_id=506; update labtests set doctor_id=105 where test_id=506;
update labtests set patient_id=5 where test_id=507; update labtests set doctor_id=105 where test_id=507;
update labtests set patient_id=6 where test_id=508; update labtests set doctor_id=106 where test_id=508;
update labtests set patient_id=7 where test_id=509; update labtests set doctor_id=106 where test_id=509;
update labtests set patient_id=8 where test_id=510; update labtests set doctor_id=107 where test_id=510;
update labtests set patient_id=8 where test_id=511; update labtests set doctor_id=107 where test_id=511;
update labtests set patient_id=9 where test_id=512; update labtests set doctor_id=106 where test_id=512;
update labtests set patient_id=10 where test_id=513; update labtests set doctor_id=105 where test_id=513;
update labtests set patient_id=11 where test_id=514; update labtests set doctor_id=105 where test_id=514;
update labtests set patient_id=12 where test_id=515; update labtests set doctor_id=104 where test_id=515;
update labtests set patient_id=13 where test_id=516; update labtests set doctor_id=111 where test_id=516;
update labtests set patient_id=13 where test_id=517; update labtests set doctor_id=115 where test_id=517;
update labtests set patient_id=14 where test_id=518; update labtests set doctor_id=106 where test_id=518;
update labtests set patient_id=5 where test_id=519; update labtests set doctor_id=106 where test_id=519;
update labtests set patient_id=12 where test_id=520; update labtests set doctor_id=105 where test_id=520;

select * from treatments;
select * from rooms;

update treatments set room_id=1 where treatment_id=401; update treatments set doctor_id=101 where treatment_id=401; update treatments set patient_id=1 where treatment_id=401;
update treatments set room_id=1 where treatment_id=402; update treatments set doctor_id=101 where treatment_id=402; update treatments set patient_id=2 where treatment_id=402;
update treatments set room_id=2 where treatment_id=403; update treatments set doctor_id=102 where treatment_id=403; update treatments set patient_id=3 where treatment_id=403;
update treatments set room_id=2 where treatment_id=404; update treatments set doctor_id=103 where treatment_id=404; update treatments set patient_id=4 where treatment_id=404;
update treatments set room_id=3 where treatment_id=405; update treatments set doctor_id=104 where treatment_id=405; update treatments set patient_id=5 where treatment_id=405;
update treatments set room_id=3 where treatment_id=406; update treatments set doctor_id=105 where treatment_id=406; update treatments set patient_id=5 where treatment_id=406;
update treatments set room_id=3 where treatment_id=407; update treatments set doctor_id=105 where treatment_id=407; update treatments set patient_id=3 where treatment_id=407;
update treatments set room_id=4 where treatment_id=408; update treatments set doctor_id=105 where treatment_id=408; update treatments set patient_id=1 where treatment_id=408;
update treatments set room_id=5 where treatment_id=409; update treatments set doctor_id=106 where treatment_id=409; update treatments set patient_id=3 where treatment_id=409;
update treatments set room_id=6 where treatment_id=410; update treatments set doctor_id=107 where treatment_id=410; update treatments set patient_id=4 where treatment_id=410;
update treatments set room_id=7 where treatment_id=411; update treatments set doctor_id=108 where treatment_id=411; update treatments set patient_id=5 where treatment_id=411;
update treatments set room_id=7 where treatment_id=412; update treatments set doctor_id=109 where treatment_id=412; update treatments set patient_id=6 where treatment_id=412;
update treatments set room_id=8 where treatment_id=413; update treatments set doctor_id=111 where treatment_id=413; update treatments set patient_id=7 where treatment_id=413;
update treatments set room_id=10 where treatment_id=414; update treatments set doctor_id=112 where treatment_id=414; update treatments set patient_id=7 where treatment_id=414;
update treatments set room_id=11 where treatment_id=415; update treatments set doctor_id=113 where treatment_id=415; update treatments set patient_id=5 where treatment_id=415;
update treatments set room_id=13 where treatment_id=416; update treatments set doctor_id=114 where treatment_id=416; update treatments set patient_id=10 where treatment_id=416;
update treatments set room_id=13 where treatment_id=417; update treatments set doctor_id=115 where treatment_id=417; update treatments set patient_id=12 where treatment_id=417;
update treatments set room_id=15 where treatment_id=418; update treatments set doctor_id=115 where treatment_id=418; update treatments set patient_id=19 where treatment_id=418;
update treatments set room_id=16 where treatment_id=419; update treatments set doctor_id=117 where treatment_id=419; update treatments set patient_id=16 where treatment_id=419;
update treatments set room_id=19 where treatment_id=420; update treatments set doctor_id=118 where treatment_id=420; update treatments set patient_id=17 where treatment_id=420;

select * from treatments;

select * from appointments;
update appointments set patient_id=1 where appointment_id=1; update appointments set doctor_id=101 where appointment_id=1;
update appointments set patient_id=2 where appointment_id=2; update appointments set doctor_id=102 where appointment_id=2;
update appointments set patient_id=2 where appointment_id=3; update appointments set doctor_id=103 where appointment_id=3;
update appointments set patient_id=2 where appointment_id=4; update appointments set doctor_id=104 where appointment_id=4;
update appointments set patient_id=3 where appointment_id=5; update appointments set doctor_id=105 where appointment_id=5;
update appointments set patient_id=4 where appointment_id=6; update appointments set doctor_id=106 where appointment_id=6;
update appointments set patient_id=5 where appointment_id=7; update appointments set doctor_id=106 where appointment_id=7;
update appointments set patient_id=6 where appointment_id=8; update appointments set doctor_id=105 where appointment_id=8;
update appointments set patient_id=6 where appointment_id=9; update appointments set doctor_id=106 where appointment_id=9;
update appointments set patient_id=7 where appointment_id=10; update appointments set doctor_id=103 where appointment_id=10;
update appointments set patient_id=8 where appointment_id=11; update appointments set doctor_id=108 where appointment_id=11;
update appointments set patient_id=9 where appointment_id=12; update appointments set doctor_id=109 where appointment_id=12;
update appointments set patient_id=9 where appointment_id=13; update appointments set doctor_id=110 where appointment_id=13;
update appointments set patient_id=10 where appointment_id=14; update appointments set doctor_id=111 where appointment_id=14;
update appointments set patient_id=10 where appointment_id=15; update appointments set doctor_id=111 where appointment_id=15;
update appointments set patient_id=11 where appointment_id=16; update appointments set doctor_id=111 where appointment_id=16;
update appointments set patient_id=12 where appointment_id=17; update appointments set doctor_id=112 where appointment_id=17;
update appointments set patient_id=13 where appointment_id=18; update appointments set doctor_id=112 where appointment_id=18;
update appointments set patient_id=14 where appointment_id=19; update appointments set doctor_id=108 where appointment_id=19;
update appointments set patient_id=14 where appointment_id=20; update appointments set doctor_id=109 where appointment_id=20;
