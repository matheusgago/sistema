-- --------------------------------------------------------
-- Servidor:                     127.0.0.1
-- Versão do servidor:           10.4.32-MariaDB - mariadb.org binary distribution
-- OS do Servidor:               Win64
-- HeidiSQL Versão:              12.21.0.7344
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Copiando estrutura do banco de dados para oficina_db
CREATE DATABASE IF NOT EXISTS `oficina_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `oficina_db`;

-- Copiando estrutura para tabela oficina_db.agendamentos
CREATE TABLE IF NOT EXISTS `agendamentos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `veiculo_id` int(11) NOT NULL,
  `data_agendamento` datetime NOT NULL,
  `descricao_servico` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `veiculo_id` (`veiculo_id`),
  CONSTRAINT `agendamentos_ibfk_1` FOREIGN KEY (`veiculo_id`) REFERENCES `veiculos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Copiando dados para a tabela oficina_db.agendamentos: ~3 rows (aproximadamente)
INSERT INTO `agendamentos` (`id`, `veiculo_id`, `data_agendamento`, `descricao_servico`) VALUES
	(1, 1, '2026-04-10 09:00:00', 'Troca de óleo e revisão preventiva'),
	(2, 2, '2026-05-12 14:00:00', 'Alinhamento e balanceamento'),
	(3, 3, '2026-06-15 10:30:00', 'Troca de pastilhas de travão');

-- Copiando estrutura para tabela oficina_db.clientes
CREATE TABLE IF NOT EXISTS `clientes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `cpf_criptografado` varchar(255) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Copiando dados para a tabela oficina_db.clientes: ~3 rows (aproximadamente)
INSERT INTO `clientes` (`id`, `nome`, `cpf_criptografado`, `telefone`) VALUES
	(1, 'João da Silva', 'enc_123.456.789-00', '(11) 98888-1111'),
	(2, 'Maria Oliveira', 'enc_234.567.890-11', '(11) 98888-2222'),
	(3, 'Carlos Souza', 'enc_345.678.901-22', '(11) 98888-3333');

-- Copiando estrutura para tabela oficina_db.usuarios
CREATE TABLE IF NOT EXISTS `usuarios` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha_hash` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Copiando dados para a tabela oficina_db.usuarios: ~3 rows (aproximadamente)
INSERT INTO `usuarios` (`id`, `nome`, `email`, `senha_hash`) VALUES
	(1, 'Administrador', 'admin@oficina.com', '$2b$12$hashExemploSenhaAdmin1'),
	(2, 'Mecânico Chefe', 'mecanico@oficina.com', '$2b$12$hashExemploSenhaMecanico2'),
	(3, 'Atendente', 'atendente@oficina.com', '$2b$12$hashExemploSenhaAtendente3');

-- Copiando estrutura para tabela oficina_db.veiculos
CREATE TABLE IF NOT EXISTS `veiculos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cliente_id` int(11) NOT NULL,
  `modelo` varchar(50) NOT NULL,
  `placa` varchar(10) NOT NULL,
  `ano` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `placa` (`placa`),
  KEY `cliente_id` (`cliente_id`),
  CONSTRAINT `veiculos_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Copiando dados para a tabela oficina_db.veiculos: ~3 rows (aproximadamente)
INSERT INTO `veiculos` (`id`, `cliente_id`, `modelo`, `placa`, `ano`) VALUES
	(1, 1, 'Fiat Uno', 'ABC-1234', 2015),
	(2, 2, 'Volkswagen Gol', 'XYZ-5678', 2018),
	(3, 3, 'Chevrolet Onix', 'DEF-9012', 2020);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
