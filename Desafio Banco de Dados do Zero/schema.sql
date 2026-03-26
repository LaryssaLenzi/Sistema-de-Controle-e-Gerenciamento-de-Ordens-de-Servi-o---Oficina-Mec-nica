-- Apaga a Database
DROP DATABASE IF EXISTS oficina;

CREATE DATABASE oficina;
USE oficina;

-- Tabela de Clientes
CREATE TABLE clientes (
    idCliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(45) NOT NULL,
    cpf CHAR(11) UNIQUE,
    contato VARCHAR(45)
);

-- Tabela de Veículos
CREATE TABLE veiculos (
    idVeiculo INT AUTO_INCREMENT PRIMARY KEY,
    idCliente INT,
    placa CHAR(7) UNIQUE NOT NULL,
    modelo VARCHAR(45),
    CONSTRAINT fk_veiculo_cliente FOREIGN KEY (idCliente) REFERENCES clientes(idCliente)
);

-- Tabela de Mecânicos
CREATE TABLE mecanicos (
    idMecanico INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(45) NOT NULL,
    endereco VARCHAR(255),
    especialidade VARCHAR(45)
);

-- Tabela de Ordem de Serviço (OS)
CREATE TABLE ordem_servico (
    idOS INT AUTO_INCREMENT PRIMARY KEY,
    idVeiculo INT,
    data_emissao DATE,
    valor_total FLOAT,
    status ENUM('Aguardando', 'Em conserto', 'Finalizado') DEFAULT 'Aguardando',
    data_conclusao DATE,
    CONSTRAINT fk_os_veiculo FOREIGN KEY (idVeiculo) REFERENCES veiculos(idVeiculo)
);