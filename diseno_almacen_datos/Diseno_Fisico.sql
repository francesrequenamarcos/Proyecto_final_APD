-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
DROP SCHEMA IF EXISTS `mydb` ;

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `mydb` DEFAULT CHARACTER SET utf8 ;
USE `mydb` ;


-- -----------------------------------------------------
-- Table `mydb`.`uso_d`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`uso_d` (
  `idUso` INT NOT NULL,
  `tipo` VARCHAR(45) NULL,
  PRIMARY KEY (`idUso`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`region_d`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`region_d` (
  `idRegion` INT NOT NULL,
  `comunidad_autonoma` VARCHAR(45) NULL,
  `provincia` VARCHAR(45) NULL,
  `municipio` VARCHAR(45) NULL,
  PRIMARY KEY (`idRegion`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`intervalo_temporal_d`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`intervalo_temporal_d` (
  `idFecha` INT NOT NULL,
  `fecha_inicio` VARCHAR(45) NULL,
  `fecha_final` VARCHAR(45) NULL,
  PRIMARY KEY (`idFecha`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`consumo_energia_residencial_h`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`consumo_energia_residencial_h` (
  `cantidad_gas` FLOAT NULL,
  `cantidad_calor_derivado` FLOAT NULL,
  `Uso (D)_idUso` INT NOT NULL,
  `Región (D)_idRegion` INT NOT NULL,
  `Intervalo Temporal (D)_idFecha` INT NOT NULL,
  PRIMARY KEY (`Uso (D)_idUso`, `Región (D)_idRegion`, `Intervalo Temporal (D)_idFecha`),
  INDEX `fk_Consumo Energía Residencial (H)_Región (D)1_idx` (`Región (D)_idRegion` ASC) VISIBLE,
  INDEX `fk_Consumo Energía Residencial (H)_Intervalo Temporal (D)1_idx` (`Intervalo Temporal (D)_idFecha` ASC) VISIBLE,
  CONSTRAINT `fk_Consumo Energía Residencial (H)_Uso (D)1`
    FOREIGN KEY (`Uso (D)_idUso`)
    REFERENCES `mydb`.`uso_d` (`idUso`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Consumo Energía Residencial (H)_Región (D)1`
    FOREIGN KEY (`Región (D)_idRegion`)
    REFERENCES `mydb`.`region_d` (`idRegion`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Consumo Energía Residencial (H)_Intervalo Temporal (D)1`
    FOREIGN KEY (`Intervalo Temporal (D)_idFecha`)
    REFERENCES `mydb`.`intervalo_temporal_d` (`idFecha`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`actividad_d`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`actividad_d` (
  `idActividad` INT NOT NULL,
  `tipo` VARCHAR(45) NULL,
  PRIMARY KEY (`idActividad`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`energia_region_h`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`energia_region_h` (
  `energia_generada` FLOAT NULL,
  `energia_consumida` FLOAT NULL,
  `cantidad_renovable` FLOAT NULL,
  `cantidad_no_renovable` FLOAT NULL,
  `nivel_actividad` FLOAT NULL,
  `total_poblacion` INT NULL,
  `Región (D)_idRegion` INT NOT NULL,
  `Actividad (D)_idActividad` INT NOT NULL,
  `Intervalo Temporal (D)_idFecha` INT NOT NULL,
  PRIMARY KEY (`Región (D)_idRegion`, `Actividad (D)_idActividad`, `Intervalo Temporal (D)_idFecha`),
  INDEX `fk_Energía/ Región (H)_Región (D)_idx` (`Región (D)_idRegion` ASC) VISIBLE,
  INDEX `fk_Energía/ Región (H)_Actividad (D)1_idx` (`Actividad (D)_idActividad` ASC) VISIBLE,
  INDEX `fk_Energía/ Región (H)_Intervalo Temporal (D)1_idx` (`Intervalo Temporal (D)_idFecha` ASC) VISIBLE,
  CONSTRAINT `fk_Energía/ Región (H)_Región (D)`
    FOREIGN KEY (`Región (D)_idRegion`)
    REFERENCES `mydb`.`region_d` (`idRegion`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Energía/ Región (H)_Actividad (D)1`
    FOREIGN KEY (`Actividad (D)_idActividad`)
    REFERENCES `mydb`.`actividad_d` (`idActividad`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Energía/ Región (H)_Intervalo Temporal (D)1`
    FOREIGN KEY (`Intervalo Temporal (D)_idFecha`)
    REFERENCES `mydb`.`intervalo_temporal_d` (`idFecha`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
