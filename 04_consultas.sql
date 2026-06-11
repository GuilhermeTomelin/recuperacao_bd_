-- Active: 1781127282082@@127.0.0.1@3307@techfactory_db
USE techfactory_db;

-- 1: Liste todos os departamentos cadastrados na empresa.
SELECT idDepartamento,
    nomeDepartamento,
    localizacaoDepartamento
 FROM Departamentos;

-- 2:Liste o nome, cargo e e-mail corporativo de todos os colaboradores.
SELECT nomeColaborador
    cargoColaborador,
    emailColaborador
FROM Colaboradores;

-- 3:Exiba o patrimônio, descrição e fabricante de todos os equipamentos cadastrados.
SELECT patrimonioEquipamento,
    descricaoEquipamento,
    fabricanteEquipamento
FROM Equipamentos; 

-- 4: Exiba apenas a descrição e o status dos equipamentos.
SELECT descricaoEquipamento,
    statusEquipamento
FROM Equipamentos;

-- 5: Liste os colaboradores admitidos após uma determinada data informada pelo professor.
SELECT nomeColaborador,
    cargoColaborador,
    dataAdimissao
FROM Colaboradores
WHERE dataAdimissao > '2026-01-01';

-- 6:Exiba todos os equipamentos cuja data de aquisição seja posterior a uma data informada pelo professor.
SELECT patrimonioEquipamento,
    descricaoEquipamento,
    dataAquisicao
FROM Equipamentos
WHERE dataAquisicao > '2020-01-01';

-- 7:Liste todos os fornecedores localizados em uma cidade específica.
SELECT razaoSocial,
    cnpjFornecedor,
    cidadeFornecedor
FROM Fornecedores
WHERE cidadeFornecedor = 'Santa Luzia';

-- 8: Exiba os equipamentos pertencentes a uma categoria informada pelo professor.
SELECT E.patrimonioEquipamento,
    E.descricaoEquipamento,
    C.nomeCategoria
FROM Equipamentos E
JOIN Categorias C ON E.idCategoria = C.idCategoria
WHERE C.idCategoria = 1;

-- 9: Liste os colaboradores que ocupam um cargo informado pelo professor.
SELECT nomeColaborador,
    cargoColaborador,
    emailColaborador
FROM Colaboradores
WHERE cargoColaborador = 'Programador Master'

-- 10: Exiba os fornecedores que possuem telefone cadastrado.
SELECT razaoSocial,
    telefoneFornecedor
FROM Fornecedores
WHERE telefoneFornecedor IS NOT NULL;

--11 :Liste os equipamentos cuja descrição contenha uma palavra ou trecho informado pelo professor.
SELECT patrimonioEquipamento,
    descricaoEquipamento
FROM Equipamentos
WHERE descricaoEquipamento LIKE '%Notebook%';

-- 12: Exiba os chamados com status "Fechado".
SELECT numeroChamado,
    descricaoProblema,
    statusChamado
FROM Chamados
WHERE statusChamado = 'Fechado'

-- 13: Liste os chamados com prioridade "Alta".
SELECT numeroChamado,
    descricaoProblema,
    prioridadeChamado
FROM Chamados
WHERE prioridadeChamado = 'Alta';

-- 14: Exiba todos os equipamentos ordenados pela descrição em ordem alfabética.
SELECT patrimonioEquipamento,
    descricaoEquipamento
FROM Equipamentos
ORDER BY descricaoEquipamento ASC;

-- 15: Liste os equipamentos ordenados pela data de aquisição da mais recente para a mais antiga.
SELECT patrimonioEquipamento,
    descricaoEquipamento,
    dataAquisicao
FROM Equipamentos
ORDER BY dataAquisicao DESC;

-- 16: Exiba a quantidade total de colaboradores cadastrados na empresa.
SELECT COUNT (idColaborador) AS totalColaboradores
FROM Colaboradores;

-- 17: Apresente a quantidade total de equipamentos cadastrados.
SELECT COUNT(idEquipamento) AS totalEquipamentos
FROM Equipamentos;

-- 18: Exiba a data mais antiga de admissão entre todos os colaboradores.
SELECT MIN(dataAdimissao) AS dataAdmissaoMaisAntiga
FROM Colaboradores;

-- 19: Apresente a quantidade de equipamentos cadastrados em cada categoria.
SELECT c.nomeCategoria,
    COUNT(e.idEquipamento) AS total
FROM Categorias c
JOIN Equipamentos e ON c.idCategoria = e.idCategoria
GROUP BY c.nomeCategoria;

-- 20: Exiba a quantidade de equipamentos cadastrados por fornecedor.
SELECT f.razaoSocial,
    COUNT(e.idEquipamento) AS total
FROM Fornecedores f
JOIN Equipamentos e ON f.idFornecedor = e.idFornecedor
GROUP BY f.razaoSocial;

--21: Liste o nome dos colaboradores e o nome dos departamentos aos quais pertencem.
SELECT c.nomeColaborador,
    d.nomeDepartamento
FROM Colaboradores c
JOIN Departamentos d ON c.idDepartamento = d.idDepartamento;

-- 22: Exiba a descrição dos equipamentos juntamente com o nome de suas respectivas categorias.
SELECT e.descricaoEquipamento,
    c.nomeCategoria
FROM Equipamentos e
JOIN Categorias c ON e.idCategoria = c.idCategoria;

-- 23: Liste a descrição do equipamento, a razão social do fornecedor e o status do equipamento.
SELECT e.descricaoEquipamento,
    f.razaoSocial,
    e.statusEquipamento
FROM Equipamentos e
JOIN Fornecedores f ON  e.idFornecedor = f.idFornecedor;

-- 24: Exiba o(s) equipamento(s) com a data de aquisição mais recente cadastrada no sistema.
SELECT patrimonioEquipamento,
    descricaoEquipamento,
    dataAquisicao
FROM Equipamentos
WHERE dataAquisicao = (SELECT MAX(dataAquisicao)FROM Equipamentos);

-- 25: Liste os colaboradores cuja data de admissão seja superior à data média de admissão dos colaboradores cadastrados.
SELECT nomeColaborador,
    dataAdimissao
FROM Colaboradores
WHERE dataAdimissao > (SELECT
FROM_UNIXTIME(AVG(UNIX_TIMESTAMP(dataAdimissao)))FROM Colaboradores);