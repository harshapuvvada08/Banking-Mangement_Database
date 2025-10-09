select*from employees
create database Banking
create table customers (
customerid int primary key identity(1,1),
    firstname nvarchar(50) not null,
    lastname nvarchar(50) not null,
    dateofbirth date not null,
    gender char(1) not null,
    address nvarchar(100) not null,
    city nvarchar(50) not null,
    state nvarchar(50) not null,
    postalcode nvarchar(20) not null,
    phonenumber nvarchar(15) not null,
    email nvarchar(100) null,
    createddate datetime default getdate()
);
create table accounts (
    accountid int primary key identity(1,1) not null,
    customerid int foreign key references customers(customerid) not null,
    accounttype nvarchar(50) not null,
    accountnumber nvarchar(20) unique not null,
    balance decimal(18, 2) not null,
    opendate datetime default getdate() null,
    status nvarchar(20),
    last_transactiondate datetime null
);
create table transactions (
    transactionid int primary key identity(1,1) not null,
    accountid int foreign key references accounts(accountid) not null,
    transactiontype nvarchar(50) not null,
    amount decimal(18, 2) not null,
    transactiondate datetime default getdate() not null,
);
create table employees (
    employeeid int primary key identity(1,1) not null,
    firstname nvarchar(50) not null,
    lastname nvarchar(50) not null,
    dateofbirth date null,
    gender char(1) not null,
    address nvarchar(255) not null,
    city nvarchar(50) not null,
    state nvarchar(50) not null,
    postalcode nvarchar(20) not null,
    phonenumber nvarchar(15) not null,
    email nvarchar(100) null,
    hiredate date not null,
    position nvarchar(50) not null,
    salary decimal(18, 2) not null,
    managerid int null
);


ALTER TABLE employees DROP COLUMN managerid;


create table loans (
    loanid int primary key identity(1,1) not null,
    customerid int foreign key references customers(customerid) not null,
    loantype nvarchar(50) not null,
    loanamount decimal(18, 2) not null,
    interestrate decimal(5, 2) not null,
    startdate date not null,
    enddate date not null,
    monthlypayment decimal(18, 2) null
	);
create table branches (
    branchid int primary key identity(1,1) not null,
    branchname nvarchar(100) not null,
    address nvarchar(255) not null,
    city nvarchar(50) not null,
    state nvarchar(50) not null,
    postalcode nvarchar(20) not null,
    country nvarchar(50) null,
    phonenumber nvarchar(15) null,
    managerid int foreign key references employees(employeeid) null
);
create table atm (
    atmid int primary key identity(1,1) not null,
    branchid int foreign key references branches(branchid) not null,
    location nvarchar(255) not null,
);
create table atmtransactions (
    atmtransactionid int primary key identity(1,1) not null,
    atmid int foreign key references atm(atmid) not null,
    accountid int foreign key references accounts(accountid) not null,
    transactiondate datetime default getdate() not null,
    amount decimal(18, 2) not null,
    transactiontype nvarchar(50) null,
);
create table deposits (
    depositid int primary key identity(1,1) not null,
    accountid int foreign key references accounts(accountid) not null,
    depositdate date not null,
    amount decimal(18, 2) not null,
    deposittype nvarchar(50) not null,
);
create table withdrawals (
    withdrawalid int primary key identity(1,1) not null,
    accountid int foreign key references accounts(accountid) not null,
    withdrawaldate date not null,
    amount decimal(18, 2) not null,
);
create table creditcards (
    creditcardid int primary key identity(1,1) not null,
    customerid int foreign key references customers(customerid) not null,
    cardnumber nvarchar(20) unique not null,
    cardtype nvarchar(50) not null,
    expirydate date not null,
    creditlimit decimal(18, 2) null,
    balance decimal(18, 2) not null,
);
create table creditcardtransactions (
    transactionid int primary key identity(1,1) not null,
    creditcardid int foreign key references creditcards(creditcardid) not null,
    transactiondate datetime default getdate() not null,
    amount decimal(18, 2) not null,
);
create table onlinetransactions (
    appid int primary key identity(1,1) not null,
	appname varchar(50) not null,
	accountid int foreign key references accounts(accountid) not null,
	amount decimal(18, 2) not null,
	onlinetransactiondate datetime default getdate() not null,
);
create table insurance (
    insuranceid int primary key identity(1,1) not null,
	accountid int foreign key references accounts(accountid) not null,
	insurancetype varchar(50) not null,
	startdate date not null,
	enddate date not null,
);
create table customerlogin (
    loginid int primary key identity(1,1),
    customerid int foreign key references customers(customerid) not null,
    username nvarchar(50) unique not null,
    passwordhash nvarchar(255) not null,
);

INSERT INTO customers 
(firstname, lastname, dateofbirth, gender, address, city, state, postalcode, phonenumber, email, createddate)
VALUES
('Mohan', 'Kamireedy', '1985-10-10', 'M', '123 Elm St', 'Nellore', 'AP', '10001', '+918978956123', 'mohankamireddy63@gmail.com', '1997-08-21'),
('Bhavani', 'Putti', '1990-06-15', 'F', '456 Oak St', 'Nellore', 'AP', '90001', '+917894123655', 'bhavani621@gmail.com', '1997-05-01'),
('Kumar', 'Puchakayala', '1982-11-20', 'M', '789 Pine St', 'Nellore', 'AP', '60007', '+918884265713', 'kumarpuchakayala2105@gmail.com', '1998-05-11'),
('Neeraja', 'Kandaduku', '1988-02-28', 'F', '101 Maple St', 'Ongole', 'AP', '00000', '+919410556740', 'neeraja636@gmail.com', '1997-08-01'),
('Kethan', 'Maguluri', '1981-07-30', 'M', '202 Birch St', 'Tirupati', 'AP', '33101', '+918974561230', 'kethanmaguluri9866@gmail.com', '1999-05-21'),
('Manasa', 'Kuthuru', '1995-03-22', 'F', '303 Cedar St', 'Nellore', 'AP', '75201', '+919235678902', 'manasa6161@gmail.com', '1997-08-24'),
('David', 'Maruggaa', '1978-09-10', 'M', '404 Elm St', 'Kadapa', 'AP', '73301', '+916314205789', 'davidmuguuru651@gmail.com', '1997-05-01'),
('Jaya', 'Sellam', '1984-05-14', 'F', '505 Oak St', 'Tirupati', 'AP', '77002', '+916521489730', 'jayasellam78@gmail.com', '1997-05-21'),
('Vivek', 'Gunturu', '1991-12-18', 'M', '606 Pine St', 'Nellore', 'AP', '85001', '+916547890231', 'vivekgunturu835@gmail.com', '1993-05-21'),
('Rajini', 'Annu', '1986-08-03', 'F', '707 Maple St', 'Ongole', 'AP', '32801', '+918975550123', 'rajini619@gmail.com', '1995-05-01'),
('Satya', 'Potlacheruvu', '1993-11-30', 'M', '808 Birch St', 'Nellore', 'AP', '80202', '+918525551234', 'satyapotlaacheruvu22@gmail.com', '1998-12-11'),
('Praveena', 'Palugudi', '1992-05-17', 'F', '909 Cedar St', 'Nellore', 'AP', '98101', '+919874232345', 'praveenapalugudii993@gmail.com', '1997-08-01'),
('Prathyusha', 'Daggubati', '1987-02-11', 'F', '1010 Elm St', 'Kadapa', 'AP', '97201', '+91611022142', 'prathyushadaggubati5633@gmail.com', '1997-04-01'),
('Harsha', 'Puvvada', '1994-04-02', 'M', '1111 Oak St', 'Nellore', 'AP', '84101', '+919655184567', 'harshapuvvada08@gmail.com', '1997-05-11'),
('Venkat', 'Ch', '1989-01-25', 'M', '1212 Pine St', 'Nellore', 'AP', '55101', '+917410235689', 'venkat56191@gmail.com', '1997-11-12'),
('Geetha', 'Maduri', '1990-09-21', 'F', '1313 Maple St', 'Nellore', 'AP', '60601', '+916301483944', 'geetha7889@gmail.com', '1997-05-12'),
('Harish', 'Koneti', '1983-06-10', 'M', '1414 Birch St', 'Tirupati', 'AP', '48201', '+919704718852', 'harish@gmail.com', '1997-12-18'),
('Srilatha', 'Sagineni', '1997-03-02', 'F', '1515 Cedar St', 'Nellore', 'AP', '70112', '+917981182798', 'srilatha6191n@gmail.com', '1997-01-01'),
('Bhargav', 'Ram', '1980-08-25', 'M', '1616 Elm St', 'Nellore', 'AP', '02108', '+919666730386', 'bhargavram996@gmail.com', '1998-02-08'),
('Sunitha', 'Gottipati', '1994-12-14', 'F', '1717 Oak St', 'Nellore', 'AP', '92101', '+919610091428', 'sunithagottipati961@gmail.com', '1999-05-01'),
('Manohar', 'Palugudi', '1985-11-17', 'M', '1818 Pine St', 'Nellore', 'AP', '90013', '+919996663331', 'manohar.palugudi@gmail.com', '1999-11-11'),
('Rushitha', 'Bujji', '1987-07-08', 'F', '1919 Maple St', 'Guntur', 'AP', '95814', '+918328530145', 'rushitha1236@gmail.com', '1994-05-12'),
('Rani', 'Ambati', '1996-02-14', 'F', '2020 Birch St', 'Palasa', 'AP', '20001', '+919610236585', 'rani61@gmail.com', '1994-05-01'),
('Sarfaraj', 'Sk', '1990-12-01', 'M', '2121 Cedar St', 'Nellore', 'AP', '33602', '+918003565213', 'sarfaraj856@gmail.com', '1999-12-01'),
('Deepak', 'Muppaneni', '1985-09-15', 'M', '2222 Elm St', 'Ongole', 'AP', '30303', '+919874563210', 'deepakmuppaneni001@gmail.com', '1997-08-02'),
('Anish', 'Bellamakonda', '1992-04-18', 'M', '2323 Oak St', 'Kadapa', 'AP', '27601', '+916302154788', 'anishbellakonda78@gmail.com', '1997-01-01'),
('Anitha', 'Keritah', '1995-01-30', 'F', '2424 Pine St', 'Nellore', 'AP', '28201', '+917412356890', 'anitha898@gmail.com', '1997-05-21'),
('Virat', 'Kohli', '1989-10-21', 'M', '2525 Maple St', 'Nellore', 'AP', '46201', '+918520145769', 'virat18@gmail.com', '1997-08-31');

INSERT INTO customers 
(firstname, lastname, dateofbirth, gender, address, city, state, postalcode, phonenumber, email, createddate)
VALUES 
    ('Jai', 'Balayya', '1991-11-04', 'M', '2626 Birch St', 'Nellore', 'AP', '37201', '+918585964121', 'jaibalayya05@gmail.com', '1997-07-02'),
    ('Tarak', 'Nadamuri', '1982-05-07', 'M', '2727 Cedar St', 'Nellore', 'AP', '44101', '+917532169402', 'taraknadamuri000@gmail.com', '1997-05-29'),
    ('Anupama', 'Prameswar', '1988-12-12', 'F', '2828 Elm St', 'Nellore', 'AP', '43201', '+918855221793', 'anupuma588@gmail.com', '1997-08-01');


  

INSERT INTO accounts (customerid, accounttype, accountnumber, balance, status, last_transactiondate)
VALUES
(1, 'Checking', 'CHK001', 5000.00, 'Active', '2025-03-15'),
(2, 'Savings', 'SAV001', 20000.00, 'Active', '2025-03-14'),
(3, 'Checking', 'CHK002', 10000.00, 'Active', '2025-03-13'),
(4, 'Checking', 'CHK003', 1500.00, 'Active', '2025-03-12'),
(5, 'Savings', 'SAV002', 5000.00, 'Active', '2025-03-11'),
(6, 'Checking', 'CHK004', 2200.00, 'Active', '2025-03-10'),
(7, 'Savings', 'SAV003', 10000.00, 'Active', '2025-03-09'),
(8, 'Checking', 'CHK005', 1500.00, 'Active', '2025-03-08'),
(9, 'Checking', 'CHK006', 1200.00, 'Active', '2025-03-07'),
(10, 'Savings', 'SAV004', 30000.00, 'Active', '2025-03-06'),
(11, 'Checking', 'CHK007', 2500.00, 'Active', '2025-03-05'),
(12, 'Savings', 'SAV005', 8000.00, 'Active', '2025-03-04'),
(13, 'Checking', 'CHK008', 4000.00, 'Active', '2025-03-03'),
(14, 'Savings', 'SAV006', 9000.00, 'Active', '2025-03-02'),
(15, 'Checking', 'CHK009', 3500.00, 'Active', '2025-03-01'),
(16, 'Savings', 'SAV007', 14000.00, 'Active', '2025-02-28'),
(17, 'Checking', 'CHK010', 5000.00, 'Active', '2025-02-27'),
(18, 'Savings', 'SAV008', 17000.00, 'Active', '2025-02-26'),
(19, 'Checking', 'CHK011', 2200.00, 'Active', '2025-02-25'),
(20, 'Savings', 'SAV009', 15000.00, 'Active', '2025-02-24'),
(21, 'Checking', 'CHK012', 1000.00, 'Active', '2025-02-23'),
(22, 'Savings', 'SAV010', 18000.00, 'Active', '2025-02-22'),
(23, 'Checking', 'CHK013', 2500.00, 'Active', '2025-02-21'),
(24, 'Savings', 'SAV011', 19000.00, 'Active', '2025-02-20'),
(25, 'Checking', 'CHK014', 3000.00, 'Active', '2025-02-19'),
(26, 'Savings', 'SAV012', 20000.00, 'Active', '2025-02-18'),
(27, 'Checking', 'CHK015', 2300.00, 'Active', '2025-02-17'),
(28, 'Savings', 'SAV013', 13000.00, 'Active', '2025-02-16'),
(29, 'Checking', 'CHK016', 1700.00, 'Active', '2025-02-15'),
(30, 'Savings', 'SAV014', 16000.00, 'Active', '2025-02-14');



INSERT INTO transactions (accountid, transactiontype, amount, transactiondate)
VALUES
(1, 'Deposit', 1000.00, '2025-03-10 10:00:00'),
(2, 'Withdrawal', 200.00, '2025-03-11 11:00:00'),
(3, 'Deposit', 500.00, '2025-03-12 12:00:00'),
(4, 'Withdrawal', 100.00, '2025-03-13 13:00:00'),
(5, 'Deposit', 1500.00, '2025-03-14 14:00:00'),
(6, 'Withdrawal', 300.00, '2025-03-15 15:00:00'),
(7, 'Deposit', 2000.00, '2025-03-16 16:00:00'),
(8, 'Withdrawal', 400.00, '2025-03-17 17:00:00'),
(9, 'Deposit', 1000.00, '2025-03-18 18:00:00'),
(10, 'Withdrawal', 500.00, '2025-03-19 19:00:00'),
(11, 'Deposit', 1500.00, '2025-03-20 20:00:00'),
(12, 'Withdrawal', 250.00, '2025-03-21 21:00:00'),
(13, 'Deposit', 1000.00, '2025-03-22 22:00:00'),
(14, 'Withdrawal', 150.00, '2025-03-23 23:00:00'),
(15, 'Deposit', 500.00, '2025-03-24 23:00:00'), 
(16, 'Withdrawal', 300.00, '2025-03-25 23:00:00'), 
(17, 'Deposit', 2000.00, '2025-03-26 23:00:00'), 
(18, 'Withdrawal', 1000.00, '2025-03-27 23:00:00'), 
(19, 'Deposit', 1500.00, '2025-03-28 23:00:00'), 
(20, 'Withdrawal', 200.00, '2025-03-29 23:00:00'), 
(21, 'Deposit', 1000.00, '2025-03-30 23:00:00'),
(22, 'Withdrawal', 500.00, '2025-03-31 23:00:00'), 
(23, 'Deposit', 1500.00, '2025-04-01 01:00:00'),
(24, 'Withdrawal', 400.00, '2025-04-02 02:00:00'),
(25, 'Deposit', 1000.00, '2025-04-03 03:00:00'),
(26, 'Withdrawal', 250.00, '2025-04-04 04:00:00'),
(27, 'Deposit', 2000.00, '2025-04-05 05:00:00'),
(28, 'Withdrawal', 1000.00, '2025-04-06 06:00:00'),
(29, 'Deposit', 1500.00, '2025-04-07 07:00:00'),
(30, 'Withdrawal', 300.00, '2025-04-08 08:00:00');

INSERT INTO employees (firstname, lastname, dateofbirth, gender, address, city, state, postalcode, phonenumber, email, hiredate, position, salary, managerid)  
VALUES  
('Sujatha', 'Kankanala', '1993-01-29', 'F', '808 Cedar St', 'Ongole', 'AP', '98101', '+919898895201', 'srinukanakanala849@gmail.com', '2020-03-18', 'Employee', 48000.00, 1),  
('Narashima Rao', 'Daggubati', '1987-04-12', 'M', '909 Birch St', 'Vizag', 'AP', '30301', '+916987451230', 'narashimarao025@gmail.com', '2019-07-25', 'Employee', 43000.00, 2),  
('Ramulama', 'Palugudi', '1989-09-15', 'F', '1010 Fir St', 'Guntur', 'AP', '92101', '+918521232565', 'ramulamapalugudi789@gmail.com', '2018-05-14', 'Employee', 39000.00, 3),  
('Malakondaya', 'Bonkuu', '1980-11-11', 'M', '121 Elm St', 'Nellore', 'AP', '02108', '+918547961596', 'malakondayaa7893@gmail.com', '2015-02-05', 'Manager', 70000.00, NULL),  
('Eswarama', 'Donddapati', '1992-03-13', 'F', '131 Oak St', 'Anathapur', 'AP', '80202', '+919951254185', 'eswarama002@gmail.com', '2021-02-12', 'Employee', 42000.00, 4),  
('Raja', 'Muppaneni', '1994-07-22', 'M', '141 Pine St', 'Palasa', 'AP', '19103', '+919701475582', 'raja123@gmail.com', '2019-09-01', 'Employee', 41000.00, 5),  
('Aruna', 'Kotti', '1986-10-30', 'F', '151 Maple St', 'Ongole', 'AP', '89101', '+917894758691', 'aruna7412@gmail.com', '2016-03-20', 'Employee', 45000.00, 6),  
('Pawan Kalyan', 'Konidala', '1983-12-25', 'M', '161 Cedar St', 'Anathapur', 'AP', '97201', '+918787984752', 'pawankalyan0356@gmail.com', '2014-08-10', 'Employee', 46000.00, 7),  
('Akhila', 'Pattipati', '1995-06-17', 'F', '171 Birch St', 'Kadapa', 'AP', '33101', '+917744588962', 'akhila0231@gmail.com', '2020-11-30', 'Employee', 38000.00, 8),  
('Nadhu', 'Ravuri', '1979-05-05', 'M', '181 Fir St', 'Nellore', 'AP', '77001', '+919858456577', 'nadhuravuri@gmail.com', '2013-07-09', 'Manager', 65000.00, NULL),  
('Isha', 'Scott', '1991-02-18', 'F', '191 Elm St', 'Hyd', 'TS', '21201', '+917878582018', 'isha175@gmail.com', '2018-01-11', 'Employee', 44000.00, 9),  
('Haridk', 'Pandaya', '1988-04-14', 'M', '202 Oak St', 'Nizamabad', 'TS', '48201', '+916301487852', 'haridk33@gmail.com', '2017-07-20', 'Employee', 43000.00, 10),  
('Bramani', 'Nara', '1990-08-08', 'F', '212 Cedar St', 'Chennai', 'TM', '45201', '+916868522413', 'baramani02@gmail.com', '2019-10-15', 'Employee', 39000.00, 11),  
('Verra', 'Raghava', '1993-01-01', 'M', '222 Maple St', 'Benguluru', 'KA', '30301', '+919896325847', 'verraragahva78@gmail.com', '2021-04-01', 'Employee', 43000.00, 12),  
('Aravinda', 'Sametha', '1984-11-22', 'F', '232 Birch St', 'Krishna', 'AP', '28201', '+918878542412', 'aravinda83@gmail.com', '2016-05-25', 'Employee', 45000.00, 13),  
('Katama', 'Rayudu', '1992-02-15', 'M', '242 Pine St', 'Elluru', 'AP', '46201', '+919966652147', 'katamarayudu03@gmail.com', '2018-09-01', 'Employee', 40000.00, 14),  
('Kottama', 'Aviii', '1995-05-29', 'F', '252 Fir St', 'Ongole', 'AP', '78201', '+918201247520', 'kottama078@gmail.com', '2022-06-15', 'Employee', 36000.00, 15),  
('Balaji', 'Medda', '1989-09-09', 'M', '262 Elm St', 'Tadipatri', 'AP', '95101', '+918328502156', 'balaji21189@gmail.com', '2014-12-12', 'Employee', 42000.00, 16),  
('Nellima', 'Pajithi', '1993-06-30', 'F', '272 Oak St', 'Srikakulam', 'AP', '75201', '+916475321230', 'nelliama32545@gmail.com', '2023-01-22', 'Employee', 45000.00, 17);  






INSERT INTO loans (customerid, loantype, loanamount, interestrate, startdate, enddate, monthlypayment)
VALUES
(1, 'Personal', 5000.00, 5.5, '2025-01-01', '2026-01-01', 300.00),
(2, 'Home', 150000.00, 3.8, '2020-06-10', '2030-06-10', 1200.00),
(3, 'Auto', 20000.00, 4.0, '2021-02-15', '2026-02-15', 350.00),
(4, 'Personal', 3000.00, 6.0, '2023-07-22', '2024-07-22', 250.00),
(5, 'Student', 15000.00, 3.5, '2022-03-01', '2027-03-01', 150.00),
(6, 'Home', 100000.00, 4.5, '2021-12-10', '2031-12-10', 900.00),
(7, 'Personal', 8000.00, 6.5, '2024-01-15', '2025-01-15', 500.00),
(8, 'Auto', 25000.00, 5.2, '2023-05-05', '2028-05-05', 400.00),
(9, 'Home', 180000.00, 3.9, '2022-09-20', '2032-09-20', 1300.00),
(10, 'Personal', 6000.00, 4.5, '2023-03-10', '2024-03-10', 450.00),
(11, 'Student', 12000.00, 5.0, '2021-06-18', '2026-06-18', 250.00),
(12, 'Auto', 15000.00, 3.9, '2022-01-10', '2027-01-10', 320.00),
(13, 'Home', 250000.00, 3.7, '2020-11-01', '2035-11-01', 1600.00),
(14, 'Personal', 7000.00, 6.0, '2024-02-22', '2025-02-22', 400.00),
(15, 'Home', 120000.00, 4.0, '2021-04-12', '2031-04-12', 1000.00),
(16, 'Student', 8000.00, 4.2, '2023-08-15', '2028-08-15', 200.00),
(17, 'Auto', 30000.00, 5.3, '2022-11-10', '2027-11-10', 500.00),
(18, 'Personal', 4000.00, 5.8, '2024-01-10', '2025-01-10', 300.00),
(19, 'Home', 150000.00, 4.2, '2021-03-01', '2031-03-01', 1100.00),
(20, 'Student', 16000.00, 5.1, '2022-07-21', '2027-07-21', 350.00),
(21, 'Personal', 9000.00, 4.8, '2023-09-01', '2024-09-01', 600.00),
(22, 'Auto', 18000.00, 4.1, '2022-05-15', '2027-05-15', 330.00),
(23, 'Home', 200000.00, 3.6, '2021-10-01', '2031-10-01', 1400.00),
(24, 'Student', 10000.00, 4.9, '2023-04-10', '2028-04-10', 220.00),
(25, 'Personal', 5500.00, 5.7, '2024-03-01', '2025-03-01', 380.00),
(26, 'Home', 130000.00, 4.3, '2022-02-28', '2032-02-28', 1050.00),
(27, 'Auto', 22000.00, 5.4, '2023-06-05', '2028-06-05', 420.00),
(28, 'Student', 14000.00, 4.0, '2021-08-20', '2026-08-20', 280.00),
(29, 'Personal', 7500.00, 6.2, '2024-01-20', '2025-01-20', 480.00),
(30, 'Home', 160000.00, 3.7, '2022-11-15', '2032-11-15', 1150.00);



INSERT INTO branches (branchname, address, city, state, postalcode, country, phonenumber, managerid)
VALUES
('Main Branch', '100 Main St', 'Nellore-2', 'AP', '10001', 'IND', '555-1010', 1),
('Downtown Branch', '200 Downtown St', 'Nellore-1', 'AP', '90001', 'IND', '555-2020', 2),
('Eastside Branch', '300 Eastside St', 'Nellore-3', 'AP', '60007', 'IND', '555-3030', 3),
('Westside Branch', '400 Westside St', 'Ongole-2', 'AP', '94105', 'IND', '555-4040', 4),
('North Branch', '500 North St', 'Anathapur', 'AP', '33101', 'IND', '555-5050', 5),
('South Branch', '600 South St', 'Darisi', 'AP', '75201', 'IND', '555-6060', 6),
('City Center Branch', '700 City St', 'East Godavari', 'AP', '73301', 'IND', '555-7070', 7),
('Suburb Branch', '800 Suburb St', 'Tirupati', 'AP', '77002', 'IND', '555-8080', 8),
('Highland Branch', '900 Highland St', 'Tirupati', 'AP', '85001', 'IND', '555-9090', 9),
('Park Branch', '1000 Park St', 'Vizanagaram', 'AP', '32801', 'IND', '555-0101', 10),
('Riverdale Branch', '1100 Riverdale Ave', 'Krishana', 'AP', '10471', 'IND', '555-1111', 11),
('Hillside Branch', '1200 Hillside Dr', 'Aadaniki', 'AP', '92101', 'IND', '555-1212', 12),
('Lakeview Branch', '1300 Lakeview Rd', 'Nellore', 'AP', '98101', 'IND', '555-1313', 13),
('Meadow Branch', '1400 Meadow Ln', 'Ongole', 'AP', '80202', 'IND', '555-1414', 14),
('Forest Branch', '1500 Forest Rd', 'SR Pallam', 'AP', '30303', 'IND', '555-1515', 15),
('Ocean Branch', '1600 Ocean Blvd', 'Vizag Beach', 'AP', '23451', 'IND', '555-1616', 16),
('Valley Branch', '1700 Valley Rd', 'Adaniki', 'AP', '95112', 'IND', '555-1717', 17),
('Ridge Branch', '1800 Ridge Ave', 'Nizam', 'TS', '19103', 'IND', '555-1818', 18),
('Canyon Branch', '1900 Canyon St', 'Akasamm', 'TS', '89101', 'IND', '555-1919', 19),
('Plaza Branch', '2000 Plaza Rd', 'Sathiii', 'TS', '55401', 'IND', '555-2020', 20),
('Central Branch', '2100 Central Ave', 'Ongole', 'AP', '63101', 'IND', '555-2121', 21),
('Harbor Branch', '2200 Harbor Dr', 'Krishna', 'AP', '21202', 'IND', '555-2222', 22),
('Summit Branch', '2300 Summit Pl', 'Nizam', 'TS', '97201', 'IND', '555-2323', 23),
('Grove Branch', '2400 Grove St', 'Nizam', 'TS', '73102', 'IND', '555-2424', 24),
('Creek Branch', '2500 Creek Rd', 'Kakinada', 'AP', '37201', 'IND', '555-2525', 25),
('Point Branch', '2600 Point Ln', 'Kakinada', 'AP', '53202', 'IND', '555-2626', 26),
('View Branch', '2700 View Ct', 'Ramayapatanam', 'AP', '02108', 'IND', '555-2727', 27),
('Corner Branch', '2800 Corner Blvd', 'Vijayawada', 'AP', '48201', 'IND', '555-2828', 28),
('Gate Branch', '2900 Gate Cir', 'Srishaliam', 'AP', '27601', 'IND', '555-2929', 29),
('Square Branch', '3000 Square Rd', 'Kakinada', 'AP', '70112', 'IND', '555-3030', 30);





INSERT INTO atm (branchid, location)
VALUES
(1, 'Downtown Plaza'),
(2, 'Mall of LA'),
(3, 'Street Corner'),
(4, 'City Center'),
(5, 'Westside Park'),
(6, 'Shopping Center'),
(7, 'Main Street'),
(8, 'Central Station'),
(9, 'Riverside Plaza'),
(10, 'Park Avenue'),
(11, 'Riverdale Shopping'),
(12, 'Hillside Market'),
(13, 'Lakeview Park'),
(14, 'Meadow Mall'),
(15, 'Forest Center'),
(16, 'Oceanfront Walk'),
(17, 'Valley Plaza'),
(18, 'Ridge Square'),
(19, 'Canyon Mall'),
(20, 'Plaza Center'),
(21, 'Central Market'),
(22, 'Harbor Point'),
(23, 'Summit Park'),
(24, 'Grove Plaza'),
(25, 'Creek Center'),
(26, 'Point Mall'),
(27, 'Viewpoint Park'),
(28, 'Corner Shop'),
(29, 'Gate Plaza'),
(30, 'Square Gardens');





INSERT INTO atmtransactions (atmid, accountid, transactiondate, amount, transactiontype)
VALUES
(1, 1, '2025-03-10 10:30:00', 100.00, 'Deposit'),
(2, 2, '2025-03-11 11:00:00', 200.00, 'Withdrawal'),
(3, 3, '2025-03-12 12:00:00', 150.00, 'Deposit'),
(4, 4, '2025-03-13 13:30:00', 50.00, 'Withdrawal'),
(5, 5, '2025-03-14 14:00:00', 300.00, 'Deposit'),
(6, 6, '2025-03-15 15:00:00', 75.00, 'Withdrawal'),
(7, 7, '2025-03-16 16:30:00', 250.00, 'Deposit'),
(8, 8, '2025-03-17 17:00:00', 120.00, 'Withdrawal'),
(9, 9, '2025-03-18 18:00:00', 400.00, 'Deposit'),
(10, 10, '2025-03-19 19:30:00', 90.00, 'Withdrawal'),
(11, 11, '2025-03-20 10:00:00', 180.00, 'Deposit'),
(12, 12, '2025-03-21 11:30:00', 60.00, 'Withdrawal'),
(13, 13, '2025-03-22 12:30:00', 350.00, 'Deposit'),
(14, 14, '2025-03-23 13:00:00', 110.00, 'Withdrawal'),
(15, 15, '2025-03-24 14:30:00', 220.00, 'Deposit'),
(16, 16, '2025-03-25 15:30:00', 80.00, 'Withdrawal'),
(17, 17, '2025-03-26 16:00:00', 280.00, 'Deposit'),
(18, 18, '2025-03-27 17:30:00', 130.00, 'Withdrawal'),
(19, 19, '2025-03-28 18:30:00', 450.00, 'Deposit'),
(20, 20, '2025-03-29 19:00:00', 95.00, 'Withdrawal'),
(21, 21, '2025-03-30 10:30:00', 200.00, 'Deposit'),
(22, 22, '2025-03-31 11:00:00', 70.00, 'Withdrawal'),
(23, 23, '2025-04-01 12:00:00', 320.00, 'Deposit'),
(24, 24, '2025-04-02 13:30:00', 125.00, 'Withdrawal'),
(25, 25, '2025-04-03 14:00:00', 260.00, 'Deposit'),
(26, 26, '2025-04-04 15:00:00', 85.00, 'Withdrawal'),
(27, 27, '2025-04-05 16:30:00', 300.00, 'Deposit'),
(28, 28, '2025-04-06 17:00:00', 140.00, 'Withdrawal'),
(29, 29, '2025-04-07 18:00:00', 480.00, 'Deposit'),
(30, 30, '2025-04-08 19:30:00', 100.00, 'Withdrawal');






INSERT INTO deposits (accountid, depositdate, amount, deposittype)
VALUES
(1, '2025-03-10', 1000.00, 'Direct Transfer'),
(2, '2025-03-11', 200.00, 'Cash Deposit'),
(3, '2025-03-12', 500.00, 'Direct Transfer'),
(4, '2025-03-13', 300.00, 'Cash Deposit'),
(5, '2025-03-14', 1500.00, 'Direct Transfer'),
(6, '2025-03-15', 100.00, 'Cash Deposit'),
(7, '2025-03-16', 750.00, 'Direct Transfer'),
(8, '2025-03-17', 250.00, 'Cash Deposit'),
(9, '2025-03-18', 1200.00, 'Direct Transfer'),
(10, '2025-03-19', 180.00, 'Cash Deposit'),
(11, '2025-03-20', 600.00, 'Direct Transfer'),
(12, '2025-03-21', 350.00, 'Cash Deposit'),
(13, '2025-03-22', 900.00, 'Direct Transfer'),
(14, '2025-03-23', 220.00, 'Cash Deposit'),
(15, '2025-03-24', 1100.00, 'Direct Transfer'),
(16, '2025-03-25', 150.00, 'Cash Deposit'),
(17, '2025-03-26', 800.00, 'Direct Transfer'),
(18, '2025-03-27', 280.00, 'Cash Deposit'),
(19, '2025-03-28', 1300.00, 'Direct Transfer'),
(20, '2025-03-29', 190.00, 'Cash Deposit'),
(21, '2025-03-30', 700.00, 'Direct Transfer'),
(22, '2025-03-31', 400.00, 'Cash Deposit'),
(23, '2025-04-01', 1000.00, 'Direct Transfer'),
(24, '2025-04-02', 250.00, 'Cash Deposit'),
(25, '2025-04-03', 1400.00, 'Direct Transfer'),
(26, '2025-04-04', 160.00, 'Cash Deposit'),
(27, '2025-04-05', 900.00, 'Direct Transfer'),
(28, '2025-04-06', 300.00, 'Cash Deposit'),
(29, '2025-04-07', 1200.00, 'Direct Transfer'),
(30, '2025-04-08', 200.00, 'Cash Deposit');



INSERT INTO withdrawals (accountid, withdrawaldate, amount)
VALUES
(1, '2025-03-10', 100.00),
(2, '2025-03-11', 200.00),
(3, '2025-03-12', 150.00),
(4, '2025-03-13', 50.00),
(5, '2025-03-14', 300.00),
(6, '2025-03-15', 75.00),
(7, '2025-03-16', 225.00),
(8, '2025-03-17', 120.00),
(9, '2025-03-18', 60.00),
(10, '2025-03-19', 350.00),
(11, '2025-03-20', 180.00),
(12, '2025-03-21', 90.00),
(13, '2025-03-22', 275.00),
(14, '2025-03-23', 135.00),
(15, '2025-03-24', 80.00),
(16, '2025-03-25', 400.00),
(17, '2025-03-26', 200.00),
(18, '2025-03-27', 100.00),
(19, '2025-03-28', 325.00),
(20, '2025-03-29', 160.00),
(21, '2025-03-30', 70.00),
(22, '2025-03-31', 450.00),
(23, '2025-04-01', 250.00),
(24, '2025-04-02', 110.00),
(25, '2025-04-03', 375.00),
(26, '2025-04-04', 170.00),
(27, '2025-04-05', 85.00),
(28, '2025-04-06', 500.00),
(29, '2025-04-07', 280.00),
(30, '2025-04-08', 125.00);






INSERT INTO creditcards (customerid, cardnumber, cardtype, expirydate, creditlimit, balance)
VALUES
(6, '6789-0123-4567-8901', 'Visa', '2025-07-30', 4000.00, 1200.00),
(7, '7890-1234-5678-9012', 'MasterCard', '2026-05-15', 5000.00, 1500.00),
(8, '8901-2345-6789-0123', 'Amex', '2027-11-01', 8000.00, 3000.00),
(9, '9012-3456-7890-1234', 'Visa', '2024-08-10', 3500.00, 800.00),
(10, '0123-4567-8901-2345', 'MasterCard', '2026-12-01', 6000.00, 2000.00),
(11, '1234-5678-9012-3457', 'Visa', '2025-06-01', 7000.00, 2200.00),
(12, '2345-6789-0123-4568', 'MasterCard', '2027-01-30', 5500.00, 1700.00),
(13, '3456-7890-1234-5679', 'Amex', '2026-04-25', 7500.00, 3000.00),
(14, '4567-8901-2345-6790', 'Visa', '2024-12-31', 4000.00, 1500.00),
(15, '5678-9012-3456-7891', 'MasterCard', '2026-09-15', 5000.00, 1900.00),
(16, '6789-0123-4567-8902', 'Visa', '2027-08-20', 8500.00, 3500.00),
(17, '7890-1234-5678-9013', 'MasterCard', '2025-03-25', 3000.00, 1000.00),
(18, '8901-2345-6789-0124', 'Amex', '2026-01-15', 6500.00, 2800.00),
(19, '9012-3456-7890-1235', 'Visa', '2025-09-30', 6000.00, 1200.00),
(20, '0123-4567-8901-2346', 'MasterCard', '2026-02-10', 5500.00, 2300.00),
(21, '1234-5678-9012-3458', 'Visa', '2027-03-25', 5000.00, 1800.00),
(22, '2345-6789-0123-4569', 'MasterCard', '2026-07-05', 6000.00, 1500.00),
(23, '3456-7890-1234-5680', 'Amex', '2024-10-12', 4000.00, 700.00),
(24, '4567-8901-2345-6791', 'Visa', '2025-11-15', 4500.00, 1000.00),
(25, '5678-9012-3456-7892', 'MasterCard', '2027-06-20', 7000.00, 2500.00),
(26, '6789-0123-4567-8903', 'Visa', '2025-02-28', 3500.00, 800.00),
(27, '7890-1234-5678-9014', 'MasterCard', '2026-11-01', 5500.00, 2000.00),
(28, '8901-2345-6789-0125', 'Amex', '2027-04-25', 6500.00, 2700.00),
(29, '9012-3456-7890-1236', 'Visa', '2025-07-10', 4000.00, 1500.00),
(30, '0123-4567-8901-2347', 'MasterCard', '2026-03-15', 6000.00, 2500.00);




INSERT INTO creditcardtransactions (creditcardid, transactiondate, amount)
VALUES
(1, '2025-03-10 10:30:00', 100.00),
(2, '2025-03-11 11:00:00', 200.00),
(3, '2025-03-12 12:00:00', 150.00),
(4, '2025-03-13 13:30:00', 50.00),
(5, '2025-03-14 14:00:00', 300.00),
(6, '2025-03-15 15:00:00', 75.00),
(7, '2025-03-16 16:30:00', 225.00),
(8, '2025-03-17 17:00:00', 120.00),
(9, '2025-03-18 18:00:00', 60.00),
(10, '2025-03-19 19:30:00', 350.00),
(11, '2025-03-20 10:00:00', 180.00),
(12, '2025-03-21 11:30:00', 90.00),
(13, '2025-03-22 12:30:00', 275.00),
(14, '2025-03-23 13:00:00', 135.00),
(15, '2025-03-24 14:30:00', 80.00),
(16, '2025-03-25 15:30:00', 400.00),
(17, '2025-03-26 16:00:00', 200.00),
(18, '2025-03-27 17:30:00', 100.00),
(19, '2025-03-28 18:30:00', 325.00),
(20, '2025-03-29 19:00:00', 160.00),
(21, '2025-03-30 10:30:00', 70.00),
(22, '2025-03-31 11:00:00', 450.00),
(23, '2025-04-01 12:00:00', 250.00),
(24, '2025-04-02 13:30:00', 110.00),
(25, '2025-04-03 14:00:00', 375.00),
(26, '2025-04-04 15:00:00', 170.00),
(27, '2025-04-05 16:30:00', 85.00),
(28, '2025-04-06 17:00:00', 500.00),
(29, '2025-04-07 18:00:00', 280.00),
(30, '2025-04-08 19:30:00', 125.00);





INSERT INTO onlinetransactions (appname, accountid, amount, onlinetransactiondate)
VALUES
('App1', 1, 100.00, '2025-03-10 10:30:00'),
('App2', 2, 200.00, '2025-03-11 11:00:00'),
('App3', 3, 150.00, '2025-03-12 12:00:00'),
('App4', 4, 50.00, '2025-03-13 13:30:00'),
('App5', 5, 300.00, '2025-03-14 14:00:00'),
('App6', 6, 75.00, '2025-03-15 15:00:00'),
('App1', 7, 225.00, '2025-03-16 16:30:00'),
('App2', 8, 120.00, '2025-03-17 17:00:00'),
('App3', 9, 60.00, '2025-03-18 18:00:00'),
('App4', 10, 350.00, '2025-03-19 19:30:00'),
('App5', 11, 180.00, '2025-03-20 10:00:00'),
('App6', 12, 90.00, '2025-03-21 11:30:00'),
('App1', 13, 275.00, '2025-03-22 12:30:00'),
('App2', 14, 135.00, '2025-03-23 13:00:00'),
('App3', 15, 80.00, '2025-03-24 14:30:00'),
('App4', 16, 400.00, '2025-03-25 15:30:00'),
('App5', 17, 200.00, '2025-03-26 16:00:00'),
('App6', 18, 100.00, '2025-03-27 17:30:00'),
('App1', 19, 325.00, '2025-03-28 18:30:00'),
('App2', 20, 160.00, '2025-03-29 19:00:00'),
('App3', 21, 70.00, '2025-03-30 10:30:00'),
('App4', 22, 450.00, '2025-03-31 11:00:00'),
('App5', 23, 250.00, '2025-04-01 12:00:00'),
('App6', 24, 110.00, '2025-04-02 13:30:00'),
('App1', 25, 375.00, '2025-04-03 14:00:00'),
('App2', 26, 170.00, '2025-04-04 15:00:00'),
('App3', 27, 85.00, '2025-04-05 16:30:00'),
('App4', 28, 500.00, '2025-04-06 17:00:00'),
('App5', 29, 280.00, '2025-04-07 18:00:00'),
('App6', 30, 125.00, '2025-04-08 19:30:00');





INSERT INTO insurance (accountid, insurancetype, startdate, enddate)
VALUES
(1, 'Life', '2025-03-10', '2026-03-10'),
(2, 'Health', '2025-03-11', '2026-03-11'),
(3, 'Car', '2025-03-12', '2026-03-12'),
(4, 'Home', '2025-03-13', '2026-03-13'),
(5, 'Travel', '2025-03-14', '2026-03-14'),
(6, 'Life', '2025-03-15', '2026-03-15'),
(7, 'Health', '2025-03-16', '2026-03-16'),
(8, 'Car', '2025-03-17', '2026-03-17'),
(9, 'Home', '2025-03-18', '2026-03-18'),
(10, 'Travel', '2025-03-19', '2026-03-19'),
(11, 'Life', '2025-03-20', '2026-03-20'),
(12, 'Health', '2025-03-21', '2026-03-21'),
(13, 'Car', '2025-03-22', '2026-03-22'),
(14, 'Home', '2025-03-23', '2026-03-23'),
(15, 'Travel', '2025-03-24', '2026-03-24'),
(16, 'Life', '2025-03-25', '2026-03-25'),
(17, 'Health', '2025-03-26', '2026-03-26'),
(18, 'Car', '2025-03-27', '2026-03-27'),
(19, 'Home', '2025-03-28', '2026-03-28'),
(20, 'Travel', '2025-03-29', '2026-03-29'),
(21, 'Life', '2025-03-30', '2026-03-30'),
(22, 'Health', '2025-03-31', '2026-03-31'),
(23, 'Car', '2025-04-01', '2026-04-01'),
(24, 'Home', '2025-04-02', '2026-04-02'),
(25, 'Travel', '2025-04-03', '2026-04-03'),
(26, 'Life', '2025-04-04', '2026-04-04'),
(27, 'Health', '2025-04-05', '2026-04-05'),
(28, 'Car', '2025-04-06', '2026-04-06'),
(29, 'Home', '2025-04-07', '2026-04-07'),
(30, 'Travel', '2025-04-08', '2026-04-08');


INSERT INTO customerlogin (customerid, username, passwordhash)
VALUES 
(1, 'johndoe', '5f4dcc3b5aa765d61d8327deb882cf99'),  -- password: password
(2, 'janedoe', 'e99a18c428cb38d5f260853678922e03'),  -- password: 12345
(3, 'sarahjane', '25d55ad283aa400af464c76d713c07ad'),  -- password: 123qwe
(4, 'bobbyallen', 'd8578edf8458ce06fbc5bb6e0c1d42f4d'),  -- password: qwerty
(5, 'michael123', '6cb75f652a9b52798eb6cf2201057c73'),  -- password: welcome
(6, 'emilytaylor', 'd2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2'),  -- password: hello123
(7, 'johnsmith', '8a0c8a0c8a0c8a0c8a0c8a0c8a0c8a0c8'),  -- password: 111111
(8, 'alexbrown', 'e020ca8da9134b72a825b6c9e66b9d74'),  -- password: alex123
(9, 'patriciawilson', 'd35e99b7b585ec6a7cf7b8e61bc1181f'),  -- password: abc123
(10, 'robertharris', 'bf97c1d3b32c55e2444f132d3c4f533f'),  -- password: 123456
(11, 'susanclark', 'a7ef2c634fbd264157a6a80c04c4c12c'),  -- password: welcome123
(12, 'davidmartin', '3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c'),  -- password: password1
(13, 'elizabethlee', '28f71d4c909013b6f2cd3ff24f233018'),  -- password: letmein
(14, 'christopherjackson', 'a5e3a4e8a728e3979f933905b06b39c5'),  -- password: changeme
(15, 'lisawilson', '6e0a831cfd0c402a3f58d02819732bbf'),  -- password: qwerty123
(16, 'andrewmartinez', '6b3a55e0261b0304143f805d3c5b8b55'),  -- password: secret
(17, 'josephmiller', '325b0b1b2a2a502b8f7eeb4be6e6be19'),  -- password: 123qwe
(18, 'susanlewis', '3b7f28f64fbd0a874c0a1a1c4a91e717'),  -- password: welcome1234
(19, 'michaelbrown', 'a2c5c38c6e5d3d8b56e0db3e91a97839'),  -- password: football
(20, 'maryjones', '5eb63bbbe01eeed093cb22bb8f5acdc3'),  -- password: monkey
(21, 'danielwilliams', 'd11b8dfbbc9f3c8f3f3c23ad33f1576d'),  -- password: admin123
(22, 'jenniferkelly', 'f52f9f709c5fe33a84cc829b256a4b52'),  -- password: password123
(23, 'williamlopez', '7fc56270e7a70fa81a5935b72eacbe29'),  -- password: 12345abc
(24, 'jamesallen', '9e107d9d372bb6826bd81d3542a419d6'),  -- password: qwertyuiop
(25, 'amandacarter', 'a324c7d755b7ef3ec00beafbe18d4b9f'),  -- password: welcome2
(26, 'markhernandez', '21232f297a57a5a74394a0e8a2fdd4e7'),  -- password: admin
(27, 'nancyyoung', '4f6a9292d07a7e364ce0fe70bb0d53a6'),  -- password: password1234
(28, 'josephmitchell', '56be17ad9387a582d1f11be953b60cfa'),  -- password: abc1234
(29, 'patriciascott', 'c1a3c7f27c2d9f7a47c428d0a5ff8cd6'),  -- password: 1234qwerty
(30, 'charlesadams', 'ed9a8901c62fa34b2a512fe4e401f317');  -- password: 12345678

SELECT * FROM customers;

--Retrieve all customers from the city of Nellore.
SELECT * FROM customers WHERE city = 'Nellore';

--Find all savings accounts along with their account numbers and balances.
SELECT accountnumber, balance FROM accounts WHERE accounttype = 'Savings';

--List all transactions where the amount is greater than 500.
SELECT * FROM transactions WHERE amount > 500;

--Retrieve the first and last names of all employees who are managers.
SELECT firstname, lastname FROM employees WHERE position = 'Manager';

--Find all home loans.
SELECT * FROM loans WHERE loantype = 'Home';

--List all branch names located in the state of Andhra Pradesh (AP).
SELECT branchname FROM branches WHERE state = 'AP';

--Retrieve the locations of all ATMs belonging to branch ID 1.
SELECT location FROM atm WHERE branchid = 1;

--Find all ATM withdrawal transactions where the amount is greater than 100.
SELECT * FROM atmtransactions WHERE amount > 100 AND transactiontype = 'Withdrawal';

--List all deposits where the amount is less than 1000.
SELECT * FROM deposits WHERE amount < 1000;

--Retrieve all withdrawals where the amount is greater than 50.
SELECT * FROM withdrawals WHERE amount > 50;

--Find all Visa credit cards.
SELECT * FROM creditcards WHERE cardtype = 'Visa';

--List all credit card transactions where the amount is greater than 100.
SELECT * FROM creditcardtransactions WHERE amount > 100;

--Retrieve all online transactions where the amount is greater than 50.
SELECT * FROM onlinetransactions WHERE amount > 50;

--Find all health insurance policies.
SELECT * FROM insurance WHERE insurancetype = 'Health';

--Retrieve all male customers.
SELECT * FROM customers WHERE gender = 'M';

--List all employees with a salary greater than 50,000.
SELECT * FROM employees WHERE salary > 50000;

--Find all active accounts.
SELECT * FROM accounts WHERE status = 'Active';

--Retrieve all loans with an interest rate less than 5%.
SELECT * FROM loans WHERE interestrate < 5;

--List all branches located in India.
SELECT * FROM branches WHERE country = 'IND';

--Find all customers born before January 1, 1990.
SELECT * FROM customers WHERE dateofbirth < '1990-01-01';

--Retrieve all employees hired after January 1, 2020.
SELECT * FROM employees WHERE hiredate > '2020-01-01';

--List all accounts opened before January 1, 2024.
SELECT * FROM accounts WHERE opendate < '2024-01-01';

--Find all loans that started after January 1, 2023.
SELECT * FROM loans WHERE startdate > '2023-01-01';

--Retrieve all transactions that occurred after March 15, 2025.
SELECT * FROM transactions WHERE transactiondate > '2025-03-15';




--List all customers sorted by their last name in ascending order.
SELECT * FROM customers ORDER BY lastname;

--Retrieve account numbers and balances, sorted by balance in descending order.
SELECT accountnumber, balance FROM accounts ORDER BY balance DESC;

--List all transactions sorted by transaction date.
SELECT * FROM transactions ORDER BY transactiondate;

--Retrieve employee names sorted by salary in descending order.
SELECT firstname, lastname FROM employees ORDER BY salary DESC;

--List all loans sorted by loan amount.
SELECT * FROM loans ORDER BY loanamount;

--Retrieve branch names sorted by city.
SELECT branchname FROM branches ORDER BY city;

--List ATM locations sorted by branch ID in descending order.
SELECT location FROM atm ORDER BY branchid DESC;

--Retrieve all ATM transactions sorted by amount in descending order.
SELECT * FROM atmtransactions ORDER BY amount DESC;

--List all deposits sorted by deposit date in descending order.
SELECT * FROM deposits ORDER BY depositdate DESC;

--Retrieve all withdrawals sorted by amount in ascending order.
SELECT * FROM withdrawals ORDER BY amount;

--List all credit cards sorted by credit limit in descending order.
SELECT * FROM creditcards ORDER BY creditlimit DESC;

--Retrieve all credit card transactions sorted by transaction date.
SELECT * FROM creditcardtransactions ORDER BY transactiondate;

--List all online transactions sorted by amount in descending order.
SELECT * FROM onlinetransactions ORDER BY amount DESC;

--Retrieve all insurance policies sorted by start date.
SELECT * FROM insurance ORDER BY startdate;

--List all customers sorted by city and then by last name.
SELECT * FROM customers ORDER BY city, lastname;




--Count the total number of customers.
SELECT COUNT(*) FROM customers;

--Calculate the average balance of all accounts.
SELECT AVG(balance) FROM accounts;

--Find the total amount of all transactions.
SELECT SUM(amount) FROM transactions;

--Retrieve the highest salary among employees.
SELECT MAX(salary) FROM employees;

--Find the smallest loan amount.
SELECT MIN(loanamount) FROM loans;

--Count the number of distinct cities where branches are located.
SELECT COUNT(DISTINCT city) FROM branches;

--Count the number of ATM withdrawal transactions.
SELECT COUNT(*) FROM atmtransactions WHERE transactiontype = 'Withdrawal';

--Calculate the total deposit amount on March 10, 2025.
SELECT SUM(amount) FROM deposits WHERE depositdate = '2025-03-10';

--Find the average withdrawal amount.
SELECT AVG(amount) FROM withdrawals;

--Retrieve the highest credit limit among all credit cards.
SELECT MAX(creditlimit) FROM creditcards;

--Find the smallest credit card transaction amount.
SELECT MIN(amount) FROM creditcardtransactions;

--Count the number of online transactions made through 'App1'.
SELECT COUNT(*) FROM onlinetransactions WHERE appname = 'App1';

--Count the number of life insurance policies.
SELECT COUNT(*) FROM insurance WHERE insurancetype = 'Life';

--Count the number of accounts belonging to customer ID 1.
SELECT COUNT(*) FROM accounts WHERE customerid = 1;

--Calculate the total loan amount for personal loans.
SELECT SUM(loanamount) FROM loans WHERE loantype = 'Personal';




--Count the number of customers in each city.
SELECT city, COUNT(*) FROM customers GROUP BY city;

--Calculate the average balance for each account type.
SELECT accounttype, AVG(balance) FROM accounts GROUP BY accounttype;

--Find the total transaction amount for each transaction type.
SELECT transactiontype, SUM(amount) FROM transactions GROUP BY transactiontype;

--Calculate the average salary for each employee position.
SELECT position, AVG(salary) FROM employees GROUP BY position;

--Count the number of loans for each loan type.
SELECT loantype, COUNT(*) FROM loans GROUP BY loantype;

--Count the number of ATMs in each branch.
SELECT branchid, COUNT(*) FROM atm GROUP BY branchid;

--Count the number of ATM transactions for each transaction type.
SELECT transactiontype, COUNT(*) FROM atmtransactions GROUP BY transactiontype;

--Calculate the total deposit amount for each deposit date.
SELECT depositdate, SUM(amount) FROM deposits GROUP BY depositdate;

--Find the total withdrawal amount for each withdrawal date.
SELECT withdrawaldate, SUM(amount) FROM withdrawals GROUP BY withdrawaldate;

--Count the number of credit cards for each card type.
SELECT cardtype, COUNT(*) FROM creditcards GROUP BY cardtype;

--Calculate the total transaction amount for each credit card transaction date.
SELECT transactiondate, SUM(amount) FROM creditcardtransactions GROUP BY transactiondate;

--Find the total transaction amount for each online transaction app.
SELECT appname, SUM(amount) FROM onlinetransactions GROUP BY appname;

--Count the number of insurance policies for each insurance type.
SELECT insurancetype, COUNT(*) FROM insurance GROUP BY insurancetype;

--Count the number of customers by gender.
SELECT gender, COUNT(*) FROM customers GROUP BY gender;

--Count the number of branches in each state.
SELECT state, COUNT(*) FROM branches GROUP BY state;



--Retrieve customer names along with their account numbers.
SELECT c.firstname, c.lastname, a.accountnumber 
FROM customers c JOIN accounts a ON c.customerid = a.customerid;

--List account numbers along with their transaction types and amounts.
SELECT a.accountnumber, t.transactiontype, t.amount 
FROM accounts a JOIN transactions t ON a.accountid = t.accountid;

--Retrieve employee names along with the branch names they manage.
SELECT e.firstname, e.lastname, b.branchname 
FROM employees e JOIN branches b ON e.employeeid = b.managerid;

--List customer names along with their loan types.
SELECT c.firstname, c.lastname, l.loantype 
FROM customers c JOIN loans l ON c.customerid = l.customerid;

--Retrieve branch names along with their ATM locations.
SELECT b.branchname, at.location 
FROM branches b JOIN atm at ON b.branchid = at.branchid;

--List account numbers along with their ATM transaction types and amounts.
SELECT a.accountnumber, at.transactiontype, at.amount 
FROM accounts a JOIN atmtransactions at ON a.accountid = at.accountid;

--Retrieve account numbers along with their deposit amounts.
SELECT a.accountnumber, d.amount 
FROM accounts a JOIN deposits d ON a.accountid = d.accountid;

--List account numbers along with their withdrawal amounts.
SELECT a.accountnumber, w.amount 
FROM accounts a JOIN withdrawals w ON a.accountid = w.accountid;

--Retrieve customer names along with their credit card numbers.
SELECT c.firstname, cc.cardnumber 
FROM customers c JOIN creditcards cc ON c.customerid = cc.customerid;

--List credit card numbers along with their transaction amounts.
SELECT cc.cardnumber, ct.amount 
FROM creditcards cc JOIN creditcardtransactions ct ON cc.creditcardid = ct.creditcardid;

--Retrieve account numbers along with the app names used for online transactions.
SELECT a.accountnumber, ot.appname 
FROM accounts a JOIN onlinetransactions ot ON a.accountid = ot.accountid;

--List account numbers along with their insurance types.
SELECT a.accountnumber, i.insurancetype 
FROM accounts a JOIN insurance i ON a.accountid = i.accountid;

--Retrieve customer names and account numbers for customers from Nellore.
SELECT c.firstname, a.accountnumber 
FROM customers c JOIN accounts a ON c.customerid = a.customerid WHERE c.city = 'Nellore';

--List manager names along with their branch names.
SELECT e.firstname, b.branchname 
FROM employees e JOIN branches b ON e.employeeid = b.managerid WHERE e.position = 'Manager';

--Retrieve customer names and loan types for loans greater than 10,000.
SELECT c.firstname, l.loantype 
FROM customers c JOIN loans l ON c.customerid = l.customerid WHERE l.loanamount > 10000;

--Retrieve all customers along with their account numbers (include customers without accounts).
SELECT c.firstname, a.accountnumber 
FROM customers c LEFT JOIN accounts a ON c.customerid = a.customerid;

--List all accounts along with their transaction types (include accounts without transactions).
SELECT a.accountnumber, t.transactiontype 
FROM accounts a LEFT JOIN transactions t ON a.accountid = t.accountid;

--Retrieve all employees along with their branch names (include employees without branches).
SELECT e.firstname, b.branchname 
FROM employees e LEFT JOIN branches b ON e.employeeid = b.managerid;

--List all customers along with their loan types (include customers without loans).
SELECT c.firstname, l.loantype 
FROM customers c LEFT JOIN loans l ON c.customerid = l.customerid;

--Retrieve all branches along with their ATM locations (include branches without ATMs).
SELECT b.branchname, at.location 
FROM branches b LEFT JOIN atm at ON b.branchid = at.branchid;

--List all accounts along with their ATM transaction types (include accounts without ATM transactions).
SELECT a.accountnumber, at.transactiontype 
FROM accounts a LEFT JOIN atmtransactions at ON a.accountid = at.accountid;

--Retrieve all accounts along with their deposit amounts (include accounts without deposits).
SELECT a.accountnumber, d.amount 
FROM accounts a LEFT JOIN deposits d ON a.accountid = d.accountid;

--List all accounts along with their withdrawal amounts (include accounts without withdrawals).
SELECT a.accountnumber, w.amount 
FROM accounts a LEFT JOIN withdrawals w ON a.accountid = w.accountid;

--Retrieve all customers along with their credit card numbers (include customers without credit cards).
SELECT c.firstname, cc.cardnumber 
FROM customers c LEFT JOIN creditcards cc ON c.customerid = cc.customerid;

--List all credit cards along with their transaction amounts (include credit cards without transactions).
SELECT cc.cardnumber, ct.amount 
FROM creditcards cc LEFT JOIN creditcardtransactions ct ON cc.creditcardid = ct.creditcardid;

--Retrieve all accounts along with customer names (include accounts without customers).
SELECT c.firstname, a.accountnumber 
FROM customers c RIGHT JOIN accounts a ON c.customerid = a.customerid;

--List all transactions along with account numbers (include transactions without accounts).
SELECT a.accountnumber, t.transactiontype 
FROM accounts a RIGHT JOIN transactions t ON a.accountid = t.accountid;

--Retrieve all branches along with employee names (include branches without managers).
SELECT e.firstname, b.branchname 
FROM employees e RIGHT JOIN branches b ON e.employeeid = b.managerid;

--List all loans along with customer names (include loans without customers).
SELECT c.firstname, l.loantype 
FROM customers c RIGHT JOIN loans l ON c.customerid = l.customerid;



-- Find customers who have a balance greater than the average balance in their account type.
SELECT c.firstname, c.lastname, a.accounttype, a.balance
FROM customers c
JOIN accounts a ON c.customerid = a.customerid
WHERE a.balance > (
    SELECT AVG(balance)
    FROM accounts
    WHERE accounttype = a.accounttype);

-- List all customers who have made a transaction in the last 30 days.
SELECT DISTINCT c.firstname, c.lastname
FROM customers c
JOIN accounts a ON c.customerid = a.customerid
JOIN transactions t ON a.accountid = t.accountid
WHERE t.transactiondate >= DATEADD(DAY, -30, GETDATE());

-- Find the total number of transactions for each account type.
SELECT a.accounttype, COUNT(t.transactionid) AS total_transactions
FROM accounts a
JOIN transactions t ON a.accountid = t.accountid
GROUP BY a.accounttype;

-- Retrieve the names of customers who have taken a loan with an interest rate greater than 5%.
SELECT c.firstname, c.lastname
FROM customers c
JOIN loans l ON c.customerid = l.customerid
WHERE l.interestrate > 5;

-- Find the total amount of deposits made by each customer.
SELECT c.firstname, c.lastname, SUM(d.amount) AS total_deposits
FROM customers c
JOIN accounts a ON c.customerid = a.customerid
JOIN deposits d ON a.accountid = d.accountid
GROUP BY c.firstname, c.lastname;

-- List all employees who are managers and their respective branches.
SELECT e.firstname, e.lastname, b.branchname
FROM employees e
JOIN branches b ON e.employeeid = b.managerid
WHERE e.position = 'Manager';

-- Find the customer with the highest balance in their account.
SELECT c.firstname, c.lastname, a.balance
FROM customers c
JOIN accounts a ON c.customerid = a.customerid
WHERE a.balance = (
    SELECT MAX(balance)
    FROM accounts
);



 --Find Customers with Loans Greater than a Specific Amount
SELECT firstname, lastname 
FROM customers 
WHERE customerid IN (SELECT customerid FROM loans WHERE loanamount > 10000);

 --Get the Total Balance of All Accounts for a Specific Customer
SELECT SUM(balance) AS total_balance 
FROM accounts 
WHERE customerid = (SELECT customerid FROM customers WHERE firstname = 'Mohan' AND lastname = 'Kamireedy');

 --List All Employees Who Report to a Specific Manager
SELECT firstname, lastname 
FROM employees 
WHERE managerid = (SELECT employeeid FROM employees WHERE firstname = 'Malakondaya' AND lastname = 'Bonkuu');

 --Find All Transactions for Accounts with a Balance Below a Certain Threshold
SELECT * 
FROM transactions 
WHERE accountid IN (SELECT accountid FROM accounts WHERE balance < 2000);

 --Get the Average Loan Amount for Each Loan Type
SELECT loantype, AVG(loanamount) AS average_loan 
FROM loans 
GROUP BY loantype;

 --Find Customers Who Have Made Online Transactions
SELECT DISTINCT firstname, lastname 
FROM customers 
WHERE customerid IN (SELECT accountid FROM onlinetransactions);

 --Get the Most Recent Transaction for Each Account
SELECT accountid, amount, transactiondate 
FROM transactions t1 
WHERE transactiondate = (SELECT MAX(transactiondate) 
                          FROM transactions t2 
                          WHERE t1.accountid = t2.accountid);

 --List All Credit Card Transactions for a Specific Customer
SELECT c.firstname, c.lastname, ct.transactiondate, ct.amount 
FROM creditcardtransactions ct 
JOIN creditcards cc ON ct.creditcardid = cc.creditcardid 
JOIN customers c ON cc.customerid = c.customerid 
WHERE c.firstname = 'Mohan' AND c.lastname = 'Kamireedy';

 --Find the Total Number of Customers in Each City
SELECT city, COUNT(*) AS total_customers 
FROM customers 
GROUP BY city;

 --Get the Total Amount Withdrawn by Each Customer
SELECT c.firstname, c.lastname, SUM(w.amount) AS total_withdrawn 
FROM customers c 
JOIN accounts a ON c.customerid = a.customerid 
JOIN withdrawals w ON a.accountid = w.accountid 
GROUP BY c.customerid;

 --Find All Customers with a Specific Type of Insurance
SELECT firstname, lastname 
FROM customers 
WHERE customerid IN (SELECT accountid FROM insurance WHERE insurancetype = 'Health');

 --Get the Total Number of Transactions for Each Account
SELECT accountid, COUNT(*) AS total_transactions 
FROM transactions 
GROUP BY accountid;

 --Find the Highest Balance Account for Each Customer
SELECT customerid, MAX(balance) AS highest_balance 
FROM accounts 
GROUP BY customerid;

 --List All Customers Who Have a Credit Card with a Balance Over a Certain Amount
SELECT c.firstname, c.lastname 
FROM customers c 
WHERE c.customerid IN (SELECT customerid FROM creditcards WHERE balance > 2000);

 --Get the Total Number of Employees Under Each Manager
SELECT e.managerid, COUNT(*) AS total_employees 
FROM employees e 
GROUP BY e.managerid;

 --Find customers who have both checking and savings accounts
SELECT c.firstname, c.lastname
FROM customers c
WHERE c.customerid IN (
    SELECT a1.customerid
    FROM accounts a1
    WHERE a1.accounttype = 'Checking'
    INTERSECT
    SELECT a2.customerid
    FROM accounts a2
    WHERE a2.accounttype = 'Savings'
);

 --List customers who have never made a withdrawal
SELECT c.firstname, c.lastname
FROM customers c
WHERE c.customerid NOT IN (
    SELECT DISTINCT a.customerid
    FROM accounts a
    JOIN withdrawals w ON a.accountid = w.accountid
);

 --Find accounts with balance higher than the average balance of their account type
SELECT a.accountnumber, a.balance, a.accounttype
FROM accounts a
WHERE a.balance > (
    SELECT AVG(balance)
    FROM accounts
    WHERE accounttype = a.accounttype
);

 --List employees who earn more than their managers
SELECT e1.firstname, e1.lastname, e1.salary, e2.firstname AS manager_name, e2.salary AS manager_salary
FROM employees e1
JOIN employees e2 ON e1.managerid = e2.employeeid
WHERE e1.salary > e2.salary;

 --Find customers with accounts in multiple cities
SELECT c.firstname, c.lastname
FROM customers c
WHERE (
    SELECT COUNT(DISTINCT city)
    FROM branches b
    JOIN accounts a ON b.branchid = a.branchid
    WHERE a.customerid = c.customerid
) > 1;

 --Calculate the total interest payable for each active loan
SELECT l.loanid, l.loanamount, l.interestrate, 
       (l.loanamount * l.interestrate / 100) AS annual_interest,
       (DATEDIFF(MONTH, l.startdate, l.enddate) * l.monthlypayment - l.loanamount) AS total_interest
FROM loans l;

 --Find customers who have all types of insurance
SELECT c.firstname, c.lastname
FROM customers c
WHERE NOT EXISTS (
    SELECT DISTINCT i1.insurancetype
    FROM insurance i1
    WHERE NOT EXISTS (
        SELECT 1
        FROM insurance i2
        JOIN accounts a ON i2.accountid = a.accountid
        WHERE a.customerid = c.customerid
        AND i2.insurancetype = i1.insurancetype
    )
);

 --List branches with the highest number of ATM transactions
SELECT b.branchname, COUNT(at.atmtransactionid) AS transaction_count
FROM branches b
JOIN atm a ON b.branchid = a.branchid
JOIN atmtransactions at ON a.atmid = at.atmid
GROUP BY b.branchname
ORDER BY transaction_count DESC;

 --Find customers who have made transactions in all available transaction types
SELECT c.firstname, c.lastname
FROM customers c
WHERE NOT EXISTS (
    SELECT DISTINCT t1.transactiontype
    FROM transactions t1
    WHERE NOT EXISTS (
        SELECT 1
        FROM transactions t2
        JOIN accounts a ON t2.accountid = a.accountid
        WHERE a.customerid = c.customerid
        AND t2.transactiontype = t1.transactiontype
    )
);

 --Calculate the average transaction amount by day of week
SELECT DATENAME(WEEKDAY, transactiondate) AS day_of_week,
       AVG(amount) AS avg_transaction_amount
FROM transactions
GROUP BY DATENAME(WEEKDAY, transactiondate), DATEPART(WEEKDAY, transactiondate)
ORDER BY DATEPART(WEEKDAY, transactiondate);

 --Find customers who have the same address as another customer
SELECT c1.firstname, c1.lastname, c1.address
FROM customers c1
WHERE EXISTS (
    SELECT 1
    FROM customers c2
    WHERE c1.customerid <> c2.customerid
    AND c1.address = c2.address
);

 --List accounts with transaction activity every month for the past year
SELECT a.accountnumber, c.firstname, c.lastname
FROM accounts a
JOIN customers c ON a.customerid = c.customerid
WHERE 12 = (
    SELECT COUNT(DISTINCT MONTH(transactiondate))
    FROM transactions t
    WHERE t.accountid = a.accountid
    AND t.transactiondate >= DATEADD(MONTH, -12, GETDATE())
);

 --Find employees who manage branches in different cities than their home city
SELECT e.firstname, e.lastname, e.city AS employee_city, b.city AS branch_city
FROM employees e
JOIN branches b ON e.employeeid = b.managerid
WHERE e.city <> b.city;

 --Calculate customer lifetime value (total deposits minus withdrawals)
SELECT c.firstname, c.lastname,
       COALESCE(SUM(d.amount), 0) - COALESCE(SUM(w.amount), 0) AS net_value
FROM customers c
LEFT JOIN accounts a ON c.customerid = a.customerid
LEFT JOIN deposits d ON a.accountid = d.accountid
LEFT JOIN withdrawals w ON a.accountid = w.accountid
GROUP BY c.customerid, c.firstname, c.lastname
ORDER BY net_value DESC;

 --Find customers with consistently increasing account balances
SELECT c.firstname, c.lastname, a.accountnumber
FROM customers c
JOIN accounts a ON c.customerid = a.customerid
WHERE NOT EXISTS (
    SELECT 1
    FROM transactions t1
    JOIN transactions t2 ON t1.accountid = t2.accountid
    WHERE t1.accountid = a.accountid
    AND t1.transactiondate < t2.transactiondate
    AND t1.amount > t2.amount
    AND t1.transactiontype = 'Deposit'
);

 --List customers who have used all available banking apps
SELECT c.firstname, c.lastname
FROM customers c
WHERE NOT EXISTS (
    SELECT DISTINCT ot1.appname
    FROM onlinetransactions ot1
    WHERE NOT EXISTS (
        SELECT 1
        FROM onlinetransactions ot2
        JOIN accounts a ON ot2.accountid = a.accountid
        WHERE a.customerid = c.customerid
        AND ot2.appname = ot1.appname
    )
);

 --Find the most active day of the week for ATM transactions
SELECT TOP 1 DATENAME(WEEKDAY, transactiondate) AS busiest_day,
       COUNT(*) AS transaction_count
FROM atmtransactions
GROUP BY DATENAME(WEEKDAY, transactiondate), DATEPART(WEEKDAY, transactiondate)
ORDER BY transaction_count DESC;

 --Calculate the average time between customer transactions
SELECT c.firstname, c.lastname,
       AVG(DATEDIFF(MINUTE, t1.transactiondate, t2.transactiondate)) AS avg_minutes_between_transactions
FROM customers c
JOIN accounts a ON c.customerid = a.customerid
JOIN transactions t1 ON a.accountid = t1.accountid
JOIN transactions t2 ON a.accountid = t2.accountid
WHERE t1.transactionid < t2.transactionid
GROUP BY c.customerid, c.firstname, c.lastname;

 --Find customers with expiring credit cards in the next 30 days
SELECT c.firstname, c.lastname, cc.cardnumber, cc.expirydate
FROM customers c
JOIN creditcards cc ON c.customerid = cc.customerid
WHERE cc.expirydate BETWEEN GETDATE() AND DATEADD(DAY, 30, GETDATE());

 --List branches with above-average ATM usage
SELECT b.branchname, COUNT(at.atmtransactionid) AS transaction_count
FROM branches b
JOIN atm a ON b.branchid = a.branchid
JOIN atmtransactions at ON a.atmid = at.atmid
GROUP BY b.branchname
HAVING COUNT(at.atmtransactionid) > (
    SELECT AVG(transaction_count)
    FROM (
        SELECT COUNT(*) AS transaction_count
        FROM atmtransactions
        GROUP BY atmid
    ) AS avg_counts
);

 --Find customers who have maintained a minimum balance for 6+ months
SELECT c.firstname, c.lastname, a.accountnumber, a.balance
FROM customers c
JOIN accounts a ON c.customerid = a.customerid
WHERE a.balance >= 1000
AND NOT EXISTS (
    SELECT 1
    FROM transactions t
    WHERE t.accountid = a.accountid
    AND t.transactiondate >= DATEADD(MONTH, -6, GETDATE())
    AND (
        (t.transactiontype = 'Withdrawal' AND 
         (SELECT balance FROM accounts WHERE accountid = a.accountid AND opendate <= t.transactiondate ORDER BY transactiondate DESC LIMIT 1) < 1000)
        OR
        (t.transactiontype = 'Deposit' AND 
         (SELECT balance FROM accounts WHERE accountid = a.accountid AND opendate <= t.transactiondate ORDER BY transactiondate DESC LIMIT 1) - t.amount < 1000)
    )
);

 --Calculate the percentage of customers with each account type
SELECT accounttype, 
       COUNT(*) AS account_count,
       COUNT(*) * 100.0 / (SELECT COUNT(*) FROM accounts) AS percentage
FROM accounts
GROUP BY accounttype;

 --Find customers with suspicious transaction patterns (multiple large withdrawals)
SELECT c.firstname, c.lastname, COUNT(*) AS large_withdrawals
FROM customers c
JOIN accounts a ON c.customerid = a.customerid
JOIN withdrawals w ON a.accountid = w.accountid
WHERE w.amount > 1000
AND w.withdrawaldate >= DATEADD(DAY, -7, GETDATE())
GROUP BY c.customerid, c.firstname, c.lastname
HAVING COUNT(*) > 3;

 --List employees who have processed the most transactions
SELECT e.firstname, e.lastname, COUNT(*) AS transactions_processed
FROM employees e
JOIN branches b ON e.employeeid = b.managerid
JOIN accounts a ON b.branchid = a.branchid
JOIN transactions t ON a.accountid = t.accountid
GROUP BY e.employeeid, e.firstname, e.lastname
ORDER BY transactions_processed DESC;

 --Find customers who have loans but no credit cards
SELECT c.firstname, c.lastname
FROM customers c
WHERE EXISTS (
    SELECT 1 FROM loans l WHERE l.customerid = c.customerid
)
AND NOT EXISTS (
    SELECT 1 FROM creditcards cc WHERE cc.customerid = c.customerid
);

 --Calculate the average customer tenure in months
SELECT AVG(DATEDIFF(MONTH, createddate, GETDATE())) AS avg_tenure_months
FROM customers;

 --List customers with the highest monthly transaction volume
SELECT c.firstname, c.lastname, COUNT(*) AS monthly_transactions
FROM customers c
JOIN accounts a ON c.customerid = a.customerid
JOIN transactions t ON a.accountid = t.accountid
WHERE t.transactiondate >= DATEADD(MONTH, -1, GETDATE())
GROUP BY c.customerid, c.firstname, c.lastname
ORDER BY monthly_transactions DESC;

 --Find accounts with unusual activity (balance changes > 50% in a day)
SELECT a.accountnumber, c.firstname, c.lastname,
       t1.transactiondate, t1.amount, t1.transactiontype,
       (SELECT balance FROM accounts WHERE accountid = a.accountid AND last_transactiondate <= t1.transactiondate ORDER BY last_transactiondate DESC LIMIT 1) AS previous_balance
FROM accounts a
JOIN customers c ON a.customerid = c.customerid
JOIN transactions t1 ON a.accountid = t1.accountid
WHERE ABS(t1.amount) > 0.5 * (
    SELECT balance 
    FROM accounts 
    WHERE accountid = a.accountid 
    AND last_transactiondate <= t1.transactiondate 
    ORDER BY last_transactiondate DESC 
    LIMIT 1
);

 --Calculate branch profitability (total fees - expenses)
SELECT b.branchname,
       (COALESCE(SUM(CASE WHEN t.transactiontype = 'Fee' THEN t.amount ELSE 0 END), 0) +
        COALESCE(SUM(CASE WHEN at.transactiontype = 'Fee' THEN at.amount ELSE 0 END), 0) +
        COALESCE(SUM(l.interestrate * l.loanamount / 1200), 0) - 
        COUNT(DISTINCT e.employeeid) * 5000) AS estimated_profit
FROM branches b
LEFT JOIN accounts a ON b.branchid = a.branchid
LEFT JOIN transactions t ON a.accountid = t.accountid
LEFT JOIN atm atm ON b.branchid = atm.branchid
LEFT JOIN atmtransactions at ON atm.atmid = at.atmid
LEFT JOIN loans l ON a.customerid = l.customerid
LEFT JOIN employees e ON b.branchid = e.branchid
GROUP BY b.branchname
ORDER BY estimated_profit DESC;

 --Find customers with similar transaction patterns (for recommendation engine)
SELECT c1.firstname AS customer1_first, c1.lastname AS customer1_last,
       c2.firstname AS customer2_first, c2.lastname AS customer2_last,
       COUNT(DISTINCT t1.transactiontype) AS common_transaction_types
FROM customers c1
JOIN accounts a1 ON c1.customerid = a1.customerid
JOIN transactions t1 ON a1.accountid = t1.accountid
JOIN transactions t2 ON t1.transactiontype = t2.transactiontype
JOIN accounts a2 ON t2.accountid = a2.accountid
JOIN customers c2 ON a2.customerid = c2.customerid
WHERE c1.customerid < c2.customerid
GROUP BY c1.customerid, c1.firstname, c1.lastname, c2.customerid, c2.firstname, c2.lastname
HAVING COUNT(DISTINCT t1.transactiontype) >= 3
ORDER BY common_transaction_types DESC;

 --Identify customers who are likely to churn (inactive for 90+ days with high balance)
SELECT c.customerid, c.firstname, c.lastname, a.accountnumber, a.balance, 
       DATEDIFF(DAY, MAX(t.transactiondate), GETDATE()) AS days_inactive
FROM customers c
JOIN accounts a ON c.customerid = a.customerid
JOIN transactions t ON a.accountid = t.accountid
WHERE a.balance > 5000
GROUP BY c.customerid, c.firstname, c.lastname, a.accountnumber, a.balance
HAVING DATEDIFF(DAY, MAX(t.transactiondate), GETDATE()) > 90
ORDER BY a.balance DESC;

 --Calculate the customer lifetime value (CLV) with projected future value
SELECT 
    c.customerid,
    c.firstname,
    c.lastname,
    COUNT(DISTINCT a.accountid) AS total_accounts,
    SUM(a.balance) AS current_balance,
    COUNT(t.transactionid) AS total_transactions,
    SUM(CASE WHEN t.transactiontype = 'Deposit' THEN t.amount ELSE 0 END) AS total_deposits,
    SUM(CASE WHEN t.transactiontype = 'Withdrawal' THEN t.amount ELSE 0 END) AS total_withdrawals,
    DATEDIFF(MONTH, MIN(t.transactiondate), GETDATE()) AS months_active,
    -- Projected CLV formula: (average monthly net deposits * average customer lifespan)
    (SUM(CASE WHEN t.transactiontype = 'Deposit' THEN t.amount ELSE -t.amount END) / 
     NULLIF(DATEDIFF(MONTH, MIN(t.transactiondate), 0)) * 60 AS projected_clv
FROM 
    customers c
JOIN 
    accounts a ON c.customerid = a.customerid
JOIN 
    transactions t ON a.accountid = t.accountid
GROUP BY 
    c.customerid, c.firstname, c.lastname
HAVING 
    DATEDIFF(MONTH, MIN(t.transactiondate), GETDATE()) > 0
ORDER BY 
    projected_clv DESC;
