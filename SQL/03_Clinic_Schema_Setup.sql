USE platinum_assignment;
 --CLINICS: clinic information
CREATE TABLE IF NOT EXISTS clinics (
  cid INT AUTO_INCREMENT PRIMARY KEY,
  clinic_name VARCHAR(100) NOT NULL,
  city VARCHAR(50),
  state VARCHAR(50)
);
--customer table
CREATE TABLE IF NOT EXISTS customer (
  uid INT AUTO_INCREMENT PRIMARY KEY,
  customer_name VARCHAR(100),
  phone VARCHAR(20)
);
--clinic_sales table
CREATE TABLE IF NOT EXISTS clinic_sales (
  sale_id INT AUTO_INCREMENT PRIMARY KEY,
  cid INT NOT NULL,
  uid INT NOT NULL,
  sales_channel VARCHAR(50),
  amount DECIMAL(10,2),
  datetime DATE,
  FOREIGN KEY (cid) REFERENCES clinics(cid),
  FOREIGN KEY (uid) REFERENCES customer(uid)
);

--expenses table
CREATE TABLE IF NOT EXISTS expenses (
  expense_id INT AUTO_INCREMENT PRIMARY KEY,
  cid INT NOT NULL,
  expense_type VARCHAR(100),
  amount DECIMAL(10,2),
  datetime DATE,
  FOREIGN KEY (cid) REFERENCES clinics(cid)
);
--Clinics insertions
INSERT INTO clinics (clinic_name, city, state) VALUES
('SmileCare', 'Mumbai', 'Maharashtra'),
('HealthPlus', 'Pune', 'Maharashtra'),
('CityClinic', 'Bangalore', 'Karnataka'),
('FamilyDental', 'Chennai', 'Tamil Nadu');
--Customer insertions
INSERT INTO customer (customer_name, phone) VALUES
('Ravi Kumar', '9876543210'),
('Sneha Rao', '9123456789'),
('Amit Sharma', '9988776655'),
('Priya Singh', '9090909090');
--Clinic sales insertions
INSERT INTO clinic_sales (cid, uid, sales_channel, amount, datetime) VALUES
(1, 1, 'Online', 1500, '2021-01-05'),
(1, 2, 'Walk-in', 2200, '2021-01-10'),
(2, 3, 'Online', 1800, '2021-02-11'),
(3, 4, 'Walk-in', 2500, '2021-02-14'),
(1, 1, 'Online', 1700, '2021-03-20'),
(2, 2, 'Walk-in', 2000, '2021-03-22'),
(3, 3, 'Online', 1600, '2021-03-25');
--Expenses insertions
INSERT INTO expenses (cid, expense_type, amount, datetime) VALUES
(1, 'Rent', 50000, '2021-01-01'),
(1, 'Staff', 25000, '2021-01-01'),
(2, 'Rent', 45000, '2021-02-01'),
(3, 'Staff', 30000, '2021-02-01'),
(1, 'Rent', 50000, '2021-03-01'),
(2, 'Staff', 20000, '2021-03-01'),
(3, 'Rent', 55000, '2021-03-01');

