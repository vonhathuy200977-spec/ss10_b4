CREATE DATABASE ss10_bt4;
USE ss10_bt4;

CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);

INSERT INTO Pharmacy_Inventory
(Drug_Name, Batch_Number, Expiry_Date, Quantity)
VALUES
('Paracetamol', 'B001', '2026-05-10', 100),
('Paracetamol Extra', 'B002', '2025-11-20', 50),
('Amoxicillin', 'B003', '2025-08-15', 70),
('Vitamin C', 'B004', '2027-01-01', 200),
('Panadol', 'B005', '2025-06-30', 90),
('Paracetamol 500mg', 'B006', '2025-09-01', 120);

CREATE INDEX idx_drug_expiry
ON Pharmacy_Inventory (Drug_Name, Expiry_Date);

EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE 'Para%'
AND Expiry_Date < '2026-01-01';