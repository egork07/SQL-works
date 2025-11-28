drop table if exists payment;
drop table if exists RentalContract;
drop table if exists Employee;
drop table if exists Car;
drop table if exists Branch;
drop table if exists CarCategory;
drop table if exists Customer;

CREATE TABLE if not exists Customer(
	customer_id INT PRIMARY KEY,
	full_name VARCHAR(100),
	phone_num VARCHAR(20),
	driving_license_num VARCHAR(50) UNIQUE
);

CREATE TABLE if not exists CarCategory(
	category_id INT PRIMARY KEY,
	category_name VARCHAR(100),
	rate_in_day DECIMAL(10,2)
);

CREATE TABLE if not exists Branch(
	branch_id INT PRIMARY KEY,
	branch_name VARCHAR(100),
	branch_location VARCHAR(100)
);

CREATE TABLE if not exists Car(
	car_id INT PRIMARY KEY,
	reg_number VARCHAR(20) UNIQUE,
	model VARCHAR(100),
	status VARCHAR(100),
	category_id INT REFERENCES CarCategory(category_id),
	branch_id INT REFERENCES Branch(branch_id)
);

CREATE TABLE if not exists Employee(
	employee_id INT PRIMARY KEY,
	full_name VARCHAR(100),
	emp_position VARCHAR(100),
	branch_id INT REFERENCES Branch(branch_id),
	director_id INT REFERENCES Employee(employee_id),
	manager_id INT REFERENCES Employee(employee_id)
);

create TABLE if not exists RentalContract(
	contract_id INT PRIMARY KEY,
	start_date DATE,
	return_date DATE,
	total_cost DECIMAL(10, 2),
	employee_id INT REFERENCES Employee(employee_id),
	car_id INT REFERENCES Car(car_id),
	customer_id INT REFERENCES Customer(customer_id)
);


CREATE TABLE if not exists Payment(
	payment_id INT PRIMARY KEY,
	payment_date DATE,
	amount DECIMAL(10,2),
	payment_method VARCHAR(20),
	contract_id INT REFERENCES RentalContract(contract_id),
	customer_id INT REFERENCES Customer(customer_id)
);