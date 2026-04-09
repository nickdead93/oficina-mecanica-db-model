-- Inserindo Clientes e Veículos
INSERT INTO Cliente (nome, cpf_cnpj, telefone) VALUES 
('Carlos Silva', '111.222.333-44', '11999998888'),
('Empresa Logística S.A.', '12.345.678/0001-99', '1133334444');

INSERT INTO Veiculo (id_cliente, placa, marca_modelo) VALUES 
(1, 'ABC-1234', 'Honda Civic'),
(2, 'XYZ-9876', 'Fiat Ducato');

-- Inserindo Equipes e Mecânicos
INSERT INTO Equipe (nome_equipe) VALUES ('Motor e Câmbio'), ('Suspensão e Freios');

INSERT INTO Mecanico (id_equipe, nome, especialidade) VALUES 
(1, 'Beto', 'Motorista'),
(2, 'João', 'Alinhamento');

-- Inserindo Tabela de Preços (Peças e Serviços)
INSERT INTO Tabela_Mao_Obra (descricao, valor_referencia) VALUES 
('Troca de Óleo', 150.00), ('Retífica de Motor', 2500.00), ('Troca de Pastilhas', 200.00);

INSERT INTO Peca (descricao, valor_unitario) VALUES 
('Óleo Sintético 5W40', 45.00), ('Pastilha de Freio Bosch', 120.00), ('Filtro de Óleo', 35.00);

-- Criando as Ordens de Serviço
INSERT INTO Ordem_Servico (id_veiculo, id_equipe, data_emissao, status_os) VALUES 
(1, 1, '2023-10-01', 'Concluída'), -- OS do Civic
(2, 2, '2023-10-05', 'Em Execução'); -- OS da Ducato

-- Adicionando Serviços e Peças nas OS
-- OS 1 (Civic): Troca de Óleo + 4L de Óleo + 1 Filtro
INSERT INTO OS_Servico (id_os, id_servico, quantidade, valor_cobrado) VALUES (1, 1, 1, 150.00);
INSERT INTO OS_Peca (id_os, id_peca, quantidade, valor_cobrado) VALUES (1, 1, 4, 45.00), (1, 3, 1, 35.00);

-- OS 2 (Ducato): Troca de Pastilhas + 2 Kits de Pastilha
INSERT INTO OS_Servico (id_os, id_servico, quantidade, valor_cobrado) VALUES (2, 3, 1, 200.00);
INSERT INTO OS_Peca (id_os, id_peca, quantidade, valor_cobrado) VALUES (2, 2, 2, 120.00);
