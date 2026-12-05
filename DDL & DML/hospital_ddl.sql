CREATE DATABASE hospital_management_system;
USE hospital_management_system;

CREATE TABLE Department (
    dept_ID           INT          NOT NULL AUTO_INCREMENT,
    dept_name         VARCHAR(100) NOT NULL,
    dept_location     VARCHAR(100),
    dept_phoneNumber  VARCHAR(20),
    CONSTRAINT pk_department       PRIMARY KEY (dept_ID),
    CONSTRAINT uq_department_name  UNIQUE (dept_name),
    CONSTRAINT uq_department_phone UNIQUE (dept_phoneNumber)
);

CREATE TABLE Doctor (
    doctor_ID       INT          NOT NULL AUTO_INCREMENT,
    doctor_name     VARCHAR(100) NOT NULL,
    specialization  VARCHAR(100),
    phone_number    VARCHAR(20),
    email           VARCHAR(100),
    dept_ID         INT          NOT NULL,
    CONSTRAINT pk_doctor       PRIMARY KEY (doctor_ID),
    CONSTRAINT uq_doctor_email UNIQUE (email),
    CONSTRAINT uq_doctor_phone UNIQUE (phone_number),
    CONSTRAINT ck_doctor_email CHECK (email IS NULL OR email LIKE '%_@_%._%'),
    CONSTRAINT fk_doctor_dept  FOREIGN KEY (dept_ID) REFERENCES Department(dept_ID)
        ON DELETE RESTRICT
);

CREATE TABLE Patient (
    patient_ID     INT          NOT NULL AUTO_INCREMENT,
    patient_name   VARCHAR(100) NOT NULL,
    gender         VARCHAR(10),
    date_of_birth  DATE,
    phone_number   VARCHAR(20)  NOT NULL,
    address        VARCHAR(255),
    blood_type     VARCHAR(3),
    CONSTRAINT pk_patient        PRIMARY KEY (patient_ID),
    CONSTRAINT uq_patient_phone  UNIQUE (phone_number),
    CONSTRAINT ck_patient_gender CHECK (gender IN ('Male','Female','Other')),
    CONSTRAINT ck_patient_blood  CHECK (blood_type IN ('A+','A-','B+','B-','AB+','AB-','O+','O-'))
);

CREATE TABLE Appointment (
    appointment_ID  INT         NOT NULL AUTO_INCREMENT,
    appoint_time    TIME        NOT NULL,
    appoint_date    DATE        NOT NULL,
    doctor_ID       INT         NOT NULL,
    patient_ID      INT         NOT NULL,
    status          VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
    CONSTRAINT pk_appointment         PRIMARY KEY (appointment_ID),
    CONSTRAINT uq_appointment_slot    UNIQUE (doctor_ID, appoint_date, appoint_time),
    CONSTRAINT ck_appointment_status  CHECK (status IN ('Scheduled','Completed','Cancelled','No-Show')),
    CONSTRAINT fk_appointment_doctor  FOREIGN KEY (doctor_ID)  REFERENCES Doctor(doctor_ID)   ON DELETE RESTRICT,
    CONSTRAINT fk_appointment_patient FOREIGN KEY (patient_ID) REFERENCES Patient(patient_ID) ON DELETE RESTRICT
);

CREATE TABLE Diagnosis (
    diagnosis_ID    INT          NOT NULL AUTO_INCREMENT,
    diagnosis       VARCHAR(255) NOT NULL,
    notes           TEXT,
    diagnosis_date  DATE         NOT NULL,
    appointment_ID  INT          NOT NULL,
    doctor_ID       INT          NOT NULL,
    CONSTRAINT pk_diagnosis             PRIMARY KEY (diagnosis_ID),
    CONSTRAINT uq_diagnosis_appointment UNIQUE (appointment_ID),
    CONSTRAINT fk_diagnosis_appointment FOREIGN KEY (appointment_ID) REFERENCES Appointment(appointment_ID) ON DELETE RESTRICT,
    CONSTRAINT fk_diagnosis_doctor      FOREIGN KEY (doctor_ID)      REFERENCES Doctor(doctor_ID)           ON DELETE RESTRICT
);

CREATE TABLE Medicine (
    medicine_ID  INT           NOT NULL AUTO_INCREMENT,
    name         VARCHAR(100)  NOT NULL,
    unit_price   DECIMAL(10,2) NOT NULL,
    stock_qty    INT           NOT NULL DEFAULT 0,
    CONSTRAINT pk_medicine       PRIMARY KEY (medicine_ID),
    CONSTRAINT uq_medicine_name  UNIQUE (name),
    CONSTRAINT ck_medicine_price CHECK (unit_price >= 0),
    CONSTRAINT ck_medicine_stock CHECK (stock_qty >= 0)
);

CREATE TABLE Prescription (
    prescription_ID  INT         NOT NULL AUTO_INCREMENT,
    diagnosis_ID     INT         NOT NULL,
    medicine_ID      INT         NOT NULL,
    doctor_ID        INT         NOT NULL,
    duration         INT,                       
    dose             VARCHAR(50),
    CONSTRAINT pk_prescription           PRIMARY KEY (prescription_ID),
    CONSTRAINT uq_prescription_diag_med  UNIQUE (diagnosis_ID, medicine_ID),
    CONSTRAINT ck_prescription_duration  CHECK (duration IS NULL OR duration > 0),
    CONSTRAINT fk_prescription_diagnosis FOREIGN KEY (diagnosis_ID) REFERENCES Diagnosis(diagnosis_ID) ON DELETE RESTRICT,
    CONSTRAINT fk_prescription_medicine  FOREIGN KEY (medicine_ID)  REFERENCES Medicine(medicine_ID)   ON DELETE RESTRICT,
    CONSTRAINT fk_prescription_doctor    FOREIGN KEY (doctor_ID)    REFERENCES Doctor(doctor_ID)       ON DELETE RESTRICT
);

CREATE TABLE Room (
    room_ID      INT         NOT NULL AUTO_INCREMENT,
    room_number  VARCHAR(10) NOT NULL,
    room_type    VARCHAR(50),
    bed_count    INT         NOT NULL,
    CONSTRAINT pk_room        PRIMARY KEY (room_ID),
    CONSTRAINT uq_room_number UNIQUE (room_number),
    CONSTRAINT ck_room_beds   CHECK (bed_count > 0)
);

CREATE TABLE Admission (
    admission_ID    INT           NOT NULL AUTO_INCREMENT,
    patient_ID      INT           NOT NULL,
    room_ID         INT           NOT NULL,
    doctor_ID       INT           NOT NULL,
    admit_date      DATE          NOT NULL,
    discharge_date  DATE,
    daily_rate      DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_admission         PRIMARY KEY (admission_ID),
    CONSTRAINT ck_admission_dates   CHECK (discharge_date IS NULL OR discharge_date >= admit_date),
    CONSTRAINT ck_admission_rate    CHECK (daily_rate >= 0),
    CONSTRAINT fk_admission_patient FOREIGN KEY (patient_ID) REFERENCES Patient(patient_ID) ON DELETE RESTRICT,
    CONSTRAINT fk_admission_room    FOREIGN KEY (room_ID)    REFERENCES Room(room_ID)       ON DELETE RESTRICT,
    CONSTRAINT fk_admission_doctor  FOREIGN KEY (doctor_ID)  REFERENCES Doctor(doctor_ID)   ON DELETE RESTRICT
);

CREATE TABLE Billing (
    bill_ID         INT         NOT NULL AUTO_INCREMENT,
    patient_ID      INT         NOT NULL,
    bill_date       DATE        NOT NULL,
    payment_status  VARCHAR(20) NOT NULL DEFAULT 'Unpaid',
    CONSTRAINT pk_billing         PRIMARY KEY (bill_ID),
    CONSTRAINT ck_billing_status  CHECK (payment_status IN ('Unpaid','Paid','Partial')),
    CONSTRAINT fk_billing_patient FOREIGN KEY (patient_ID) REFERENCES Patient(patient_ID) ON DELETE RESTRICT
);

CREATE TABLE Bill_item (
    bill_item_ID     INT           NOT NULL AUTO_INCREMENT,
    bill_ID          INT           NOT NULL,
    appointment_ID   INT           NULL,
    admission_ID     INT           NULL,
    prescription_ID  INT           NULL,
    unit_price       DECIMAL(10,2) NOT NULL,
    quantity         INT           NOT NULL DEFAULT 1,
    CONSTRAINT pk_bill_item              PRIMARY KEY (bill_item_ID),
    CONSTRAINT ck_bill_item_price        CHECK (unit_price >= 0),
    CONSTRAINT ck_bill_item_qty          CHECK (quantity > 0),
    CONSTRAINT fk_bill_item_bill         FOREIGN KEY (bill_ID)         REFERENCES Billing(bill_ID)               ON DELETE RESTRICT,
    CONSTRAINT fk_bill_item_appointment  FOREIGN KEY (appointment_ID)  REFERENCES Appointment(appointment_ID)   ON DELETE RESTRICT,
    CONSTRAINT fk_bill_item_admission    FOREIGN KEY (admission_ID)    REFERENCES Admission(admission_ID)       ON DELETE RESTRICT,
    CONSTRAINT fk_bill_item_prescription FOREIGN KEY (prescription_ID) REFERENCES Prescription(prescription_ID) ON DELETE RESTRICT
);
