-- Active: 1794917424551@@localhost@3308@manutencao_industrial
CREATE DATABASE manutencao_industrial;
drop DATABASE manutencao_industrial;

USE manutencao_industrial;


-- 1. ORDEM
CREATE TABLE ordem (
    id_ordem INT AUTO_INCREMENT,
    data_abertura DATE NOT NULL,
    prioridade VARCHAR(30) NOT NULL,
    data_fechamento DATE,
    descricao_problema TEXT NOT NULL,
    status_ordem VARCHAR(30) NOT NULL,

    CONSTRAINT pk_ordem PRIMARY KEY (id_ordem),

    CONSTRAINT chk_data_ordem CHECK (data_fechamento IS NULL OR data_fechamento >= data_abertura)
);

-- 2. MAQUINA
CREATE TABLE maquina (
    id_maquina INT AUTO_INCREMENT,
    setor VARCHAR(100) NOT NULL,
    nome VARCHAR(100) NOT NULL,
    fabricante VARCHAR(100) NOT NULL,
    modelo VARCHAR(100) NOT NULL,
    data_aquisicao DATE NOT NULL,
    status_maquina VARCHAR(30) NOT NULL,

    CONSTRAINT pk_maquina PRIMARY KEY (id_maquina)
);

-- 3. SERVICO
CREATE TABLE servico (
    id_servico INT AUTO_INCREMENT,
    id_maquina INT NOT NULL,
    tempo_estimado INT NOT NULL,
    garantia_dias INT NOT NULL,
    valor_servico DECIMAL(10,2) NOT NULL,
    nome_servico VARCHAR(100) NOT NULL,
    categoria VARCHAR(100) NOT NULL,
    descricao varchar(30),

    CONSTRAINT pk_servico PRIMARY KEY (id_servico),

    CONSTRAINT fk_servico_maquina FOREIGN KEY (id_maquina) REFERENCES maquina(id_maquina),

    CONSTRAINT chk_tempo CHECK (tempo_estimado >= 0),

    CONSTRAINT chk_garantia CHECK (garantia_dias >= 0),

    CONSTRAINT chk_valor CHECK (valor_servico >= 0)
);

-- 4. TECNICO
CREATE TABLE tecnico (
    id_tecnico INT AUTO_INCREMENT,
    salario DECIMAL(10,2) NOT NULL,
    especialidade VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    data_contratacao DATE NOT NULL,
    nome VARCHAR(100) NOT NULL,

    CONSTRAINT pk_tecnico PRIMARY KEY (id_tecnico),

    CONSTRAINT uq_tecnico_email UNIQUE (email),

    CONSTRAINT chk_salario CHECK (salario >= 0)
);

-- 5. MANUTENCAO
CREATE TABLE manutencao (
    id_manutencao INT AUTO_INCREMENT,
    id_ordem INT NOT NULL,
    id_tecnico INT NOT NULL,
    descricao TEXT NOT NULL,
    tipo_manutencao VARCHAR(100) NOT NULL,
    data_manutencao DATE NOT NULL,
    custo DECIMAL(10,2) NOT NULL,

    CONSTRAINT pk_manutencao PRIMARY KEY (id_manutencao),

    CONSTRAINT fk_manutencao_ordem FOREIGN KEY (id_ordem) REFERENCES ordem(id_ordem),

    CONSTRAINT fk_manutencao_tecnico FOREIGN KEY (id_tecnico) REFERENCES tecnico(id_tecnico),

    CONSTRAINT chk_custoCHECK (custo >= 0)
);

-- 6. MANUTENCAO_SERVICO
CREATE TABLE manutencao_servico (
    id_manutencao INT NOT NULL,
    id_servico INT NOT NULL,
    quantidade INT NOT NULL,
    observacao TEXT,
    valor_unitario DECIMAL(10,2) NOT NULL,

    CONSTRAINT pk_manutencao_servico PRIMARY KEY (id_manutencao, id_servico),

    CONSTRAINT fk_ms_manutencao FOREIGN KEY (id_manutencao) REFERENCES manutencao(id_manutencao),

    CONSTRAINT fk_ms_servico FOREIGN KEY (id_servico) REFERENCES servico(id_servico),

    CONSTRAINT chk_quantidade CHECK (quantidade > 0),

    CONSTRAINT chk_valor_unitario CHECK (valor_unitario >= 0)
);
