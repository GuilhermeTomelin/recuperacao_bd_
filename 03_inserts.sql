-- Active: 1781127282082@@127.0.0.1@3307@techfactory_db
USE techfactory_db;

INSERT INTO Departamentos(nomeDepartamento, localizacaoDepartamento) VALUES
('Produção', 'Bloco A'),
('Engenharia', 'Bloco B'),
('Qualidade', 'Bloco C'),
('Logística', 'Bloco D'),
('Tecnologia da Informção', 'Bloco E - Data Center');

INSERT INTO Categorias (nomeCategoria) VALUES
('Computação'),
('Rede'),
('Impressão'),
('Mobilidade'),
('Servidores');

INSERT INTO Fornecedores(razaoSocial, cnpjFornecedor, telefoneFornecedor, cidadeFornecedor) VALUES
('DELL computadores de RR', '12.111.121/0012-55', '(51)3622-1600', 'Santa Tereza'),
('DELL computadores de PB', '99.999.999/0009-55', '(51)6222-1900', 'Santa Lucia'),
('DELL computadores de FC', '88.888.888/0008-55', '(51)3272-1000', 'Santa Laura'),
('DELL computadores do PR', '77.777.777/0007-55', '(51)3222-1200', 'Santa Bianca'),
('DELL computadores do MT', '66.666.666/0006-55', '(51)3222-1200', 'Santa Bruna'),
('DELL computadores de SC', '55.555.555/0005-55', '(51)3222-1200', 'Santa Luzia'),
('DELL computadores de RJ', '44.444.444/0004-55', '(51)1222-1200', 'Santa Marcia'),
('DELL computadores do SP', '33.333.333/0003-55', '(51)3222-1400', 'Santa Tauani'),
('DELL computadores do PR', '22.222.222/0002-55', '(51)1222-1200', 'Santa Lurdez'),
('DELL computadores do RS', '11.111.111/0001-55', '(51)3222-1400', 'Santa Luana');

INSERT INTO Colaboradores (nomeColaborador, cpfColaborador, emailColaborador, cargoColaborador, dataAdimissao, idDepartamento) VALUES
('Fabio Souza', '911.811.211-11', 'fabio@techfactory.com', 'Analista de Infraestrutura', '2026-5-7', 1),
('Arthur Silva Santos', '222.315.111-22', 'arthur@techfactory.com', 'Programador Senior', '2026-4-10', 1),
('Neymar Santos', '333.141.111-33', 'neymar@techfactory.com', 'Programador Master', '2026-6-12', 2),
('Cassilas Real Madrid', '444.117.111-44', 'cassilas@techfactory.com', 'Mecanico Hardware', '2026-3-19', 2),
('Ronaldo Fenomeno', '555.711.111-55', 'ronaldo@techfactory.com', 'Mecanico Software', '2026-2-14', 3),
('Cafu Cabelo', '666.121.111-66', 'cafu@techfactory.com', 'lateral Esquerdo', '2026-7-17', 3),
('Bebeto Esquerda', '777.111.111-77', 'bebeto@techfactory.com', 'programador master', '2026-8-17', 4),
('Ramario Gaspardo', '888.411.111-88', 'romario@techfactory.com', 'Analista de Software', '2026-7-8', 4),
('Rayam Souza', '999.161.111-99', 'rayam@techfactory.com', 'Desenvolvedor', '2026-10-4', 5),
('Dougleti Chicleti', '100.111.111-10', 'douglas@techfactory.com', 'Analista de Desenvolvimento', '2026-12-1', 5);

INSERT INTO Equipamentos(patrimonioEquipamento, descricaoEquipamento, fabricanteEquipamento, modeloEquipamento,
dataAquisicao, statusEquipamento, idCategoria, idFornecedor, idColaborador) VALUES
('PAT-001', 'Notebook', 'Dell', 'Zero Bala', '2025-2-10', 'Ativo', 1, 1, 1),
('PAT-002', 'Descktop', 'Dell', 'Novo', '2025-7-2', 'Ativo', 1, 2, 2),
('PAT-003', 'Notebook', 'Dell', 'Zero Bala', '2025-11-13', 'Desativado', 2, 3, 3),
('PAT-004', 'Descktop', 'Dell', 'Zero', '2025-8-6', 'Ativo', 2, 4, 4),
('PAT-005', 'Tablet', 'Dell', 'Zero Bala', '2025-7-8', 'Ativo', 3, 5, 5),
('PAT-006', 'Notebook', 'Dell', 'Zero Bala', '2025-4-1', 'Desativado', 3, 6, 6),
('PAT-007', 'Descktop', 'Dell', 'Zero Bala', '2025-10-9', 'Ativo', 4, 7, 7),
('PAT-008', 'Tablet', 'Dell', 'Zero', '2025-9-12', 'Desativado', 4, 8, 8),
('PAT-009', 'Descktop', 'Dell', 'Zero Bala', '2025-11-11', 'Desativado', 5, 9, 9),
('PAT-010', 'Notebook', 'Dell', 'Zero', '2025-12-4', 'Ativo', 5, 10, 10);

INSERT INTO Chamados(numeroChamado, dataAbertura, descricaoProblema, prioridadeChamado, statusChamado, dataEncerramento, idColaborador, idEquipamento)VALUES
('010', '2026-4-12', 'Notebook falha', 'Alta', 'Fechado', '2026-12-10', 1, 10),
('008', '2026-1-16', 'Notebook não liga', 'Baixa', 'Aberto', '2026-11-12', 2, 9),
('002', '2026-3-17', 'Notebook não liga', 'Alta', 'Aberto', '2026-3-23', 3, 8),
('003', '2026-3-18', 'Notebook não liga', 'Alta', 'Fechado', '2026-5-25', 4, 7),
('004', '2026-2-14', 'Notebook falha', 'Alta', 'Aberto', '2026-7-18', 5, 6),
('005', '2026-2-25', 'Notebook não liga', 'Alta', 'Fechado', '2026-2-4', 6, 5),
('006', '2026-5-27', 'Notebook falha', 'Baixa', 'Fechado', '2026-7-1', 7, 4),
('007', '2026-5-12', 'Notebook não liga', 'Baixa', 'Aberto', '2026-4-17', 8, 3),
('009', '2026-12-3', 'Notebook falha', 'Alta', 'Fechado', '2026-5-15', 9, 2),
('001', '2026-11-2', 'Notebook falha', 'Baixa', 'Aberto', '2026-5-12', 10, 1);

INSERT INTO Manutencoes(dataManutencao, descricaoServico, tempoGasto, custoManutencao, idChamado) VALUES
('2026-11-2', 'Substituição da fonte interna', '01:30:00', 350.00, 1),
('2026-2-4', 'Troca de tela', '01:30:00', 650.00, 2),
('2026-7-8', 'Substituição da fonte interna', '00:30:00', 950.00, 3),
('2026-8-12', 'Substituição da fonte interna', '01:30:00', 150.00, 4),
('2026-11-16', 'Troca de tela', '00:40:00', 450.00, 5),
('2026-4-18', 'Troca da placa mãe', '00:30:00', 550.00, 6),
('2026-7-30', 'Troca da placa mãe', '01:30:00', 350.00, 7),
('2026-3-29', 'Substituição da fonte interna', '00:40:00', 150.00, 8),
('2026-4-26', 'Troca de tela', '00:30:00', 250.00, 9),
('2026-9-10', 'Troca da placa mãe', '00:40:00', 250.00, 10);