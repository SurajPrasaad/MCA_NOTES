-- ============================================================================
-- MTCA23104: RDBMS Practical - Set 6 (HOSPITAL Database)
-- Oracle SQL & PL/SQL Solutions
-- ============================================================================

CREATE TABLE DOCTOR (
    DNO            NUMBER(4) CONSTRAINT pk_doctor PRIMARY KEY,
    DNAME          VARCHAR2(50) NOT NULL,
    SPECIALIZATION VARCHAR2(40) NOT NULL,
    CLINIC_ADDR    VARCHAR2(100) NOT NULL
);

CREATE TABLE MEDICINE (
    MNO          NUMBER(4) CONSTRAINT pk_medicine PRIMARY KEY,
    MNAME        VARCHAR2(50) CONSTRAINT uq_mname UNIQUE NOT NULL,
    TYPE         VARCHAR2(30),
    CONTENT      VARCHAR2(60),
    MANUFACTURER VARCHAR2(50)
);

CREATE TABLE DISEASE (
    DISEASE_NAME VARCHAR2(50) CONSTRAINT pk_disease PRIMARY KEY,
    SYMPTOM1     VARCHAR2(40) NOT NULL,
    SYMPTOM2     VARCHAR2(40),
    SYMPTOM3     VARCHAR2(40)
);

CREATE TABLE TREATMENT (
    TNO           NUMBER(5) CONSTRAINT pk_treatment PRIMARY KEY,
    DNO           NUMBER(4) CONSTRAINT fk_tr_doc REFERENCES DOCTOR (DNO),
    DISEASE_NAME  VARCHAR2(50) CONSTRAINT fk_tr_dis REFERENCES DISEASE (DISEASE_NAME),
    MNO           NUMBER(4) CONSTRAINT fk_tr_med REFERENCES MEDICINE (MNO),
    DOSAGE        NUMBER(5, 2) CHECK (DOSAGE > 0),
    AVG_CURE_TIME NUMBER(4) CHECK (AVG_CURE_TIME >= 1)
);

-- Insert sample records
INSERT INTO DOCTOR VALUES (1, 'Dr.Shah', 'Hepatologist', 'Mumbai');
INSERT INTO DOCTOR VALUES (2, 'Dr.Kumar', 'Oncologist', 'Chennai');
INSERT INTO DOCTOR VALUES (3, 'Dr.Mehta', 'Neurologist', 'Surat');
INSERT INTO DOCTOR VALUES (4, 'Dr.Rao', 'Psychiatrist', 'Chennai');
INSERT INTO DOCTOR VALUES (5, 'Dr.Verma', 'General', 'Delhi');

INSERT INTO MEDICINE VALUES (101, 'penicillin', 'Antibiotic', 'Penicillin G', 'Cipla');
INSERT INTO MEDICINE VALUES (102, 'paracetamol', 'Tablet', 'Acetaminophen', 'GSK');
INSERT INTO MEDICINE VALUES (103, 'sumatriptan', 'Tablet', 'Triptan', 'Sun Pharma');
INSERT INTO MEDICINE VALUES (104, 'fluoxetine', 'Capsule', 'SSRI', 'Lupin');
INSERT INTO MEDICINE VALUES (105, 'silymarin', 'Syrup', 'Milk Thistle', 'Dr Reddy');

INSERT INTO DISEASE VALUES ('cancer', 'Weight Loss', 'Fatigue', 'Pain');
INSERT INTO DISEASE VALUES ('migraine', 'Headache', 'Nausea', 'Sensitivity');
INSERT INTO DISEASE VALUES ('polio', 'Fever', 'Paralysis', 'Weakness');
INSERT INTO DISEASE VALUES ('liver', 'Jaundice', 'Swelling', 'Fatigue');
INSERT INTO DISEASE VALUES ('depression', 'Sadness', 'Insomnia', 'Fatigue');

INSERT INTO TREATMENT VALUES (1, 1, 'liver', 105, 500, 30);
INSERT INTO TREATMENT VALUES (2, 2, 'cancer', 101, 1000, 90);
INSERT INTO TREATMENT VALUES (3, 3, 'migraine', 103, 100, 7);
INSERT INTO TREATMENT VALUES (4, 4, 'depression', 104, 20, 45);
INSERT INTO TREATMENT VALUES (5, 2, 'polio', 102, 250, 14);
COMMIT;

-- 1. Display records of each table in ascending order.
SELECT * FROM DOCTOR ORDER BY DNO ASC;
SELECT * FROM MEDICINE ORDER BY MNO ASC;
SELECT * FROM DISEASE ORDER BY DISEASE_NAME ASC;
SELECT * FROM TREATMENT ORDER BY TNO ASC;

-- 2. Count total number of doctors which has not given any treatment.
SELECT COUNT(*) AS idle_doctors
FROM DOCTOR
WHERE DNO NOT IN (SELECT DISTINCT DNO FROM TREATMENT);

-- 3. Display all Chennai doctors who treat cancer.
SELECT DISTINCT d.*
FROM DOCTOR d
JOIN TREATMENT t ON d.DNO = t.DNO
WHERE LOWER(d.CLINIC_ADDR) LIKE '%chennai%'
  AND LOWER(t.DISEASE_NAME) = 'cancer';

-- 4. Remove disease "polio" from disease table as well as treatment table.
DELETE FROM TREATMENT WHERE LOWER(DISEASE_NAME) = 'polio';
DELETE FROM DISEASE WHERE LOWER(DISEASE_NAME) = 'polio';

-- 5. Delete all those treatment related to liver of Dr.Shah.
DELETE FROM TREATMENT
WHERE LOWER(DISEASE_NAME) = 'liver'
  AND DNO IN (SELECT DNO FROM DOCTOR WHERE DNAME = 'Dr.Shah');

-- 6. Create index on dno, Disease name in the treatment table.
CREATE INDEX idx_tr_dno_disease ON TREATMENT (DNO, DISEASE_NAME);

-- 7. Display details of doctors who treat migraines.
SELECT DISTINCT d.*
FROM DOCTOR d
JOIN TREATMENT t ON d.DNO = t.DNO
WHERE LOWER(t.DISEASE_NAME) LIKE 'migraine%';

-- 8. Maximum dosage of "penicillin" prescribed by the doctor for any disease.
SELECT MAX(t.DOSAGE) AS max_penicillin_dosage
FROM TREATMENT t
JOIN MEDICINE m ON t.MNO = m.MNO
WHERE LOWER(m.MNAME) = 'penicillin';

-- 9. Display total number of disease treated by every doctor.
SELECT d.DNO, d.DNAME, COUNT(DISTINCT t.DISEASE_NAME) AS total_diseases
FROM DOCTOR d
LEFT JOIN TREATMENT t ON d.DNO = t.DNO
GROUP BY d.DNO, d.DNAME;

-- 10. Which doctor have no treatment for "depression"?
SELECT *
FROM DOCTOR
WHERE DNO NOT IN (
    SELECT DNO FROM TREATMENT WHERE LOWER(DISEASE_NAME) = 'depression'
);

-- 11. Create a read-only view containing treatment and doctors details.
CREATE OR REPLACE VIEW vw_doctor_treatment AS
SELECT d.DNO, d.DNAME, d.SPECIALIZATION, d.CLINIC_ADDR,
       t.TNO, t.DISEASE_NAME, t.MNO, t.DOSAGE, t.AVG_CURE_TIME
FROM DOCTOR d
JOIN TREATMENT t ON d.DNO = t.DNO
WITH READ ONLY;

-- 12. PL/SQL block: Symptoms wise print total number of medicine given.
SET SERVEROUTPUT ON;
DECLARE
    v_s1    NUMBER;
    v_s2    NUMBER;
    v_s3    NUMBER;
    v_total NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE(RPAD('Medicine', 15) || RPAD('Symptom1', 12) || RPAD('Symptom2', 12) || RPAD('Symptom3', 12) || 'Total');
    FOR med IN (SELECT MNO, MNAME FROM MEDICINE ORDER BY MNO) LOOP
        SELECT COUNT(DISTINCT d.SYMPTOM1),
               COUNT(DISTINCT d.SYMPTOM2),
               COUNT(DISTINCT d.SYMPTOM3)
        INTO v_s1, v_s2, v_s3
        FROM TREATMENT t
        JOIN DISEASE d ON t.DISEASE_NAME = d.DISEASE_NAME
        WHERE t.MNO = med.MNO;

        v_total := v_s1 + v_s2 + v_s3;
        DBMS_OUTPUT.PUT_LINE(
            RPAD(med.MNAME, 15) || RPAD(v_s1, 12) || RPAD(v_s2, 12) || RPAD(v_s3, 12) || v_total
        );
    END LOOP;
END;
/

-- 13. Trigger: do not allow insert or update treatment table if AVG_CURE_TIME < 1.
CREATE OR REPLACE TRIGGER trg_check_cure_time
BEFORE INSERT OR UPDATE ON TREATMENT
FOR EACH ROW
BEGIN
    IF :NEW.AVG_CURE_TIME < 1 THEN
        RAISE_APPLICATION_ERROR(-20005, 'AVG_CURE_TIME cannot be less than 1.');
    END IF;
END;
/
