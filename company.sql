-- Laboratory 3: company

CREATE DATABASE IF NOT EXISTS `company` CHARACTER SET utf8mb4;

USE `company`;

CREATE TABLE `department` (
  `department_id` INT NOT NULL,
  `department_name` VARCHAR(30) NOT NULL,
  `city` VARCHAR(30) NOT NULL DEFAULT 'Lviv',
  `street` VARCHAR(40) NOT NULL,
  `building_no` INT NULL,
  PRIMARY KEY (`department_id`)
) ENGINE=InnoDB;

CREATE TABLE `employee` (
  `employee_id` INT NOT NULL,
  `user_name` VARCHAR(30) NOT NULL,
  `first_name` VARCHAR(30) NOT NULL,
  `last_name` VARCHAR(30) NOT NULL,
  `position` VARCHAR(15) NOT NULL,
  `employment_date` DATE NOT NULL,
  `department_id` INT NULL,
  `manager_id` INT NULL,
  `rate` FLOAT NOT NULL,
  `bonus` FLOAT NULL,
  PRIMARY KEY (`employee_id`),
  FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`),
  FOREIGN KEY (`manager_id`) REFERENCES `employee` (`employee_id`)
) ENGINE=InnoDB;

CREATE TABLE `customer` (
  `customer_id` INT NOT NULL AUTO_INCREMENT,
  `first_name` VARCHAR(30) NOT NULL,
  `last_name` VARCHAR(30) NOT NULL,
  `genger` VARCHAR(1) NOT NULL,
  `birth_date` DATE NOT NULL,
  `phone_number` BIGINT NOT NULL,
  `email` VARCHAR(50) NOT NULL,
  `discount` INT NULL,
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB;

CREATE TABLE `product` (
  `product_id` INT NOT NULL,
  `product_name` VARCHAR(40) NOT NULL,
  `product_description` VARCHAR(150) NOT NULL,
  `category` VARCHAR(15) NOT NULL,
  `manufacture` VARCHAR(30) NOT NULL,
  `product_type` VARCHAR(15) NOT NULL,
  `amount` INT NOT NULL,
  `price` FLOAT NOT NULL,
  PRIMARY KEY (`product_id`)
) ENGINE=InnoDB;

CREATE TABLE `orders` (
  `orders_id` INT NOT NULL AUTO_INCREMENT,
  `employee_id` INT NOT NULL,
  `product_id` INT NOT NULL,
  `customer_id` INT NOT NULL,
  `transaction_type` INT NOT NULL,
  `transaction_moment` DATETIME NOT NULL,
  `amount` INT NOT NULL,
  PRIMARY KEY (`orders_id`),
  FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`),
  FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`),
  FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`)
) ENGINE=InnoDB;
