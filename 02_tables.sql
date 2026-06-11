-- Active: 1781127282082@@127.0.0.1@3307@techfactory_db
USE techfactory_db;

CREATE TABLE Departamentos(
    idDepartamento INT AUTO_INCREMENT,
    nomeDepartamento VARCHAR (100) NOT NULL,
    localizacaoDepartamento VARCHAR(100) NOT NULL,
    PRIMARY KEY (idDepartamento)
);

CREATE TABLE Categorias(
    idCategoria INT AUTO_INCREMENT,
    nomeCategoria VARCHAR(100) NOT NULL,
    PRIMARY KEY (idCategoria)
);

CREATE TABLE Fornecedores (
    idFornecedor INT AUTO_INCREMENT,
    razaoSocial VARCHAR(150) NOT NULL,
    cnpjFornecedor VARCHAR(18) NOT NULL UNIQUE,
    telefoneFornecedor VARCHAR (20),
    cidadeFornecedor VARCHAR(100) NOT NULL,
    PRIMARY KEY (idFornecedor)
);

CREATE TABLE Colaboradores(
    idColaborador INT AUTO_INCREMENT,
    nomeColaborador VARCHAR(100) NOT NULL,
    cpfColaborador VARCHAR(14)NOT NULL UNIQUE,
    emailColaborador VARCHAR (100) NOT NULL UNIQUE,
    cargoColaborador VARCHAR (100) NOT NULL,
    dataAdimissao DATE NOT NULL,
    idDepartamento INT NOT NULL,
    PRIMARY KEY (idColaborador),
    FOREIGN KEY (idDepartamento) REFERENCES Departamentos(idDepartamento)
);

CREATE TABLE Equipamentos(
    idEquipamento INT AUTO_INCREMENT,
    patrimonioEquipamento VARCHAR(50) NOT NULL UNIQUE,
    descricaoEquipamento TEXT NOT NULL,
    fabricanteEquipamento VARCHAR(100) NOT NULL,
    modeloEquipamento VARCHAR(100) NOT NULL,
    dataAquisicao DATE NOT NULL,
    statusEquipamento VARCHAR(50) NOT NULL,
    idCategoria INT NOT NULL,
    idFornecedor INT NOT NULL,
    idColaborador INT NOT NULL,
    PRIMARY KEY (idEquipamento),
    FOREIGN KEY (idCategoria) REFERENCES Categorias(idCategoria),
    FOREIGN KEY (idFornecedor) REFERENCES Fornecedores(idFornecedor),
    FOREIGN KEY (idColaborador) REFERENCES Colaboradores(idColaborador)
);

CREATE TABLE Chamados(
    idChamado INT AUTO_INCREMENT,
    numeroChamado VARCHAR(50) NOT NULL UNIQUE,
    dataAbertura DATE NOT NULL,
    descricaoProblema TEXT NOT NULL,
    prioridadeChamado VARCHAR(20) NOT NULL,
    statusChamado VARCHAR(50) NOT NULL,
    dataEncerramento DATE,
    idColaborador INT NOT NULL,
    idEquipamento INT NOT NULL,
    PRIMARY KEY (idChamado),
    FOREIGN KEY (idColaborador) REFERENCES Colaboradores(idColaborador),
    FOREIGN KEY (idEquipamento) REFERENCES Equipamentos(idEquipamento)
);

CREATE TABLE Manutencoes(
    idManutencao INT AUTO_INCREMENT,
    dataManutencao DATE NOT NULL,
    descricaoServico TEXT NOT NULL,
    tempoGasto TIME NOT NULL,
    custoManutencao DECIMAL(10,2) NOT NULL,
    idChamado INT NOT NULL,
    PRIMARY KEY (idManutencao),
    FOREIGN KEY (idChamado) REFERENCES Chamados(idChamado)
);