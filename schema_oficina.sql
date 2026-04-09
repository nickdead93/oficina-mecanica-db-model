-- Criação do Banco de Dados para Oficina Mecânica
CREATE TABLE Cliente (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cpf_cnpj VARCHAR(20) UNIQUE NOT NULL,
    telefone VARCHAR(15)
);

CREATE TABLE Veiculo (
    id_veiculo INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT,
    placa VARCHAR(10) UNIQUE NOT NULL,
    marca_modelo VARCHAR(50),
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
);

CREATE TABLE Equipe (
    id_equipe INT PRIMARY KEY AUTO_INCREMENT,
    nome_equipe VARCHAR(50)
);

CREATE TABLE Mecanico (
    id_mecanico INT PRIMARY KEY AUTO_INCREMENT,
    id_equipe INT,
    nome VARCHAR(100),
    especialidade VARCHAR(50),
    FOREIGN KEY (id_equipe) REFERENCES Equipe(id_equipe)
);

CREATE TABLE Tabela_Mao_Obra (
    id_servico INT PRIMARY KEY AUTO_INCREMENT,
    descricao VARCHAR(100),
    valor_referencia DECIMAL(10, 2)
);

CREATE TABLE Peca (
    id_peca INT PRIMARY KEY AUTO_INCREMENT,
    descricao VARCHAR(100),
    valor_unitario DECIMAL(10, 2)
);

CREATE TABLE Ordem_Servico (
    id_os INT PRIMARY KEY AUTO_INCREMENT,
    id_veiculo INT,
    id_equipe INT,
    data_emissao DATE,
    data_conclusao DATE,
    status_os VARCHAR(30) DEFAULT 'Em Orçamento',
    FOREIGN KEY (id_veiculo) REFERENCES Veiculo(id_veiculo),
    FOREIGN KEY (id_equipe) REFERENCES Equipe(id_equipe)
);

CREATE TABLE OS_Servico (
    id_os INT,
    id_servico INT,
    quantidade INT DEFAULT 1,
    valor_cobrado DECIMAL(10, 2),
    PRIMARY KEY (id_os, id_servico),
    FOREIGN KEY (id_os) REFERENCES Ordem_Servico(id_os),
    FOREIGN KEY (id_servico) REFERENCES Tabela_Mao_Obra(id_servico)
);

CREATE TABLE OS_Peca (
    id_os INT,
    id_peca INT,
    quantidade INT,
    valor_cobrado DECIMAL(10, 2),
    PRIMARY KEY (id_os, id_peca),
    FOREIGN KEY (id_os) REFERENCES Ordem_Servico(id_os),
    FOREIGN KEY (id_peca) REFERENCES Peca(id_peca)
);
