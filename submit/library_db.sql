-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema library_db
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema library_db
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `library_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `library_db` ;

-- -----------------------------------------------------
-- Table `library_db`.`books`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `library_db`.`books` (
  `book_id` INT NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(200) NOT NULL,
  `author` VARCHAR(100) NOT NULL,
  `isbn` VARCHAR(45) NULL DEFAULT NULL,
  `total_copies` VARCHAR(45) NOT NULL,
  `available_copies` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`book_id`),
  UNIQUE INDEX `isbn_UNIQUE` (`isbn` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `library_db`.`patrons`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `library_db`.`patrons` (
  `patron_id` INT NOT NULL AUTO_INCREMENT,
  `first_name` VARCHAR(45) NOT NULL,
  `last_name` VARCHAR(45) NOT NULL,
  `email` VARCHAR(150) NOT NULL,
  `phone` VARCHAR(45) NULL DEFAULT NULL,
  `membership_date` DATETIME NOT NULL,
  PRIMARY KEY (`patron_id`),
  UNIQUE INDEX `email_UNIQUE` (`email` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `library_db`.`loans`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `library_db`.`loans` (
  `loan_id` INT NOT NULL AUTO_INCREMENT,
  `patron_id` INT NOT NULL,
  `book_id` INT NOT NULL,
  `loan_date` DATETIME NOT NULL,
  `due_date` DATETIME NOT NULL,
  `return_date` DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (`loan_id`),
  INDEX `fk_loans_patron_idx` (`patron_id` ASC) VISIBLE,
  INDEX `fk_loans_book_idx` (`book_id` ASC) VISIBLE,
  CONSTRAINT `fk_loans_book`
    FOREIGN KEY (`book_id`)
    REFERENCES `library_db`.`books` (`book_id`),
  CONSTRAINT `fk_loans_patron`
    FOREIGN KEY (`patron_id`)
    REFERENCES `library_db`.`patrons` (`patron_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
