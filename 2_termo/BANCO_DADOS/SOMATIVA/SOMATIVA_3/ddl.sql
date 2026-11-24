-- Active: 1794917424551@@localhost@3308@sistema_manutencao
CREATE DATABASE sistema_manutencao;
USE sistema_manutencao;

-- =====================================
-- 1. TABELA ORDEM
-- =====================================

CREATE TABLE ordem (
    id_ordem INT AUTO_INCREMENT,
    descricao_problema VARCHAR(500) NOT NULL,
    status_ordem VARCHAR(30) NOT NULL,
    data_abertura DATE NOT NULL,
    data_fechamento DATE,
    prioridade VARCHAR(20) NOT NULL,

    CONSTRAINT pk_ordem PRIMARY KEY (id_ordem),

    CONSTRAINT chk_status_ordem CHECK (status_ordem IN ('ABERTA', 'EM ANDAMENTO', 'CONCLUIDA', 'CANCELADA' )),

    CONSTRAINT chk_prioridade CHECK (prioridade IN ('BAIXA', 'MEDIA', 'ALTA', 'URGENTE' ))
);

-- =====================================
-- 2. TABELA TECNICO
-- =====================================

CREATE TABLE tecnico (
    id_tecnico INT AUTO_INCREMENT,
    nome VARCHAR(120) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    data_contratacao DATE NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    especialidade VARCHAR(50) NOT NULL,
    email VARCHAR(120) NOT NULL,

    CONSTRAINT pk_tecnico PRIMARY KEY (id_tecnico),

    CONSTRAINT uq_tecnico_email UNIQUE (email)
);

-- =====================================
-- 3. TABELA MAQUINA
-- =====================================

CREATE TABLE maquina (
    id_maquina INT AUTO_INCREMENT,
    nome VARCHAR(120) NOT NULL,
    fabricante VARCHAR(100) NOT NULL,
    setor VARCHAR(80) NOT NULL,
    modelo VARCHAR(80) NOT NULL,
    data_aquisicao DATE NOT NULL,
    status_maquina ENUM( 'ATIVA', 'EM MANUTENCAO', 'INATIVA') NOT NULL,

    CONSTRAINT pk_maquina PRIMARY KEY (id_maquina)
);

-- =====================================
-- 4. TABELA MANUTENCAO
-- =====================================

CREATE TABLE manutencao (
    id_manutencao INT AUTO_INCREMENT,
    id_ordem INT NOT NULL,
    id_tecnico INT NOT NULL,
    tipo_manutencao VARCHAR(50) NOT NULL,
    descricao VARCHAR(500) NOT NULL,
    data_manutencao DATE NOT NULL,
    custo DECIMAL(10,2) NOT NULL,
    id_maquina INT NOT NULL,

    CONSTRAINT pk_manutencao PRIMARY KEY (id_manutencao),

    CONSTRAINT fk_manutencao_ordem FOREIGN KEY (id_ordem) REFERENCES ordem(id_ordem),

    CONSTRAINT fk_manutencao_tecnico FOREIGN KEY (id_tecnico) REFERENCES tecnico(id_tecnico),

    CONSTRAINT fk_manutencao_maquina FOREIGN KEY (id_maquina) REFERENCES maquina(id_maquina)
);

-- =====================================
-- 5. TABELA SERVICO
-- =====================================

CREATE TABLE servico (
    id_servico INT AUTO_INCREMENT,
    garantia_dias INT NOT NULL,
    nome_servico VARCHAR(120) NOT NULL,
    valor_servico DECIMAL(10,2) NOT NULL,
    categoria VARCHAR(60) NOT NULL,
    tempo_estimado INT NOT NULL,
    descricao VARCHAR(500) NOT NULL,

    CONSTRAINT pk_servico PRIMARY KEY (id_servico)
);

-- =====================================
-- 6. TABELA MANUTENCAO_SERVICO
-- =====================================

CREATE TABLE manutencao_servico (
    id_servico INT NOT NULL,
    id_manutencao INT NOT NULL,
    quantidade INT NOT NULL,
    valor_unitario DECIMAL(10,2) NOT NULL,

    CONSTRAINT pk_manutencao_servico PRIMARY KEY (id_servico, id_manutencao),

    CONSTRAINT fk_ms_servico FOREIGN KEY (id_servico) REFERENCES servico(id_servico),

    CONSTRAINT fk_ms_manutencao FOREIGN KEY (id_manutencao) REFERENCES manutencao(id_manutencao)
);
