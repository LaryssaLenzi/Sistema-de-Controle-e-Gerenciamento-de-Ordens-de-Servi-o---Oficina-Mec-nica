USE oficina;

INSERT INTO clientes (nome, cpf, contato) VALUES ('Joao Silva', '12345678901', '11999999999');
INSERT INTO veiculos (idCliente, placa, modelo) VALUES (1, 'ABC1234', 'Fiat Uno');
INSERT INTO mecanicos (nome, especialidade) VALUES ('Carlos Mecha', 'Motor');
INSERT INTO ordem_servico (idVeiculo, data_emissao, valor_total, status) VALUES (1, '2024-03-26', 500.00, 'Em conserto');