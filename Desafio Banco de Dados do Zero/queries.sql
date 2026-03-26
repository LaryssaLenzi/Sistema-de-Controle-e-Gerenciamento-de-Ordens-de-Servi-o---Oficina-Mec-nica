USE oficina;

-- Recuperação simples de mecânicos [cite: 9]
SELECT * FROM mecanicos;

-- Filtro: Ordens de serviço com valor acima de 400 reais [cite: 9]
SELECT * FROM ordem_servico WHERE valor_total > 400;

-- Atributo derivado: Valor com taxa de urgência (10%) 
SELECT idOS, valor_total, (valor_total * 1.1) AS valor_urgencia FROM ordem_servico;

-- Junção: Listar cliente, placa do veículo e status da OS [cite: 9]
SELECT c.nome, v.placa, os.status 
FROM clientes c
INNER JOIN veiculos v ON c.idCliente = v.idCliente
INNER JOIN ordem_servico os ON v.idVeiculo = os.idVeiculo;

-- Agrupamento e HAVING: Média de valor por status (apenas onde a média > 100) [cite: 9]
SELECT status, AVG(valor_total) AS media_valor
FROM ordem_servico
GROUP BY status
HAVING media_valor > 100;