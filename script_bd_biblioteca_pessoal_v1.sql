-- =========================
-- Criação do banco de dados
-- =========================
CREATE DATABASE biblioteca_pessoal;
USE biblioteca_pessoal;

-- =========================
-- Tabela: Usuario
-- =========================
CREATE TABLE usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- =========================
-- Tabela: Autor
-- =========================
CREATE TABLE autor (
    id_autor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) UNIQUE NOT NULL,
    ano_nascimento YEAR,
    ano_morte YEAR,
    apresentacao TEXT,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- =========================
-- Tabela: Categoria
-- =========================
CREATE TABLE categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) UNIQUE NOT NULL,
    descricao TEXT,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- =========================
-- Tabela: Editora
-- =========================
CREATE TABLE editora (
    id_editora INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) UNIQUE NOT NULL,
    cidade VARCHAR(255),
    estado VARCHAR(255),
    pais VARCHAR(255),
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- =========================
-- Tabela: Livro
-- =========================
CREATE TABLE livro (
    id_livro INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(255) NOT NULL,
    ano_publicacao INT NOT NULL,
    id_autor INT NOT NULL,
    id_categoria INT NOT NULL,
    id_editora INT NOT NULL,
    id_usuario INT NOT NULL,

    -- =========================
    -- Relacionamentos
    -- =========================

    -- NÃO pode deletar autor se estiver em livro!
    CONSTRAINT fk_livro_autor
        FOREIGN KEY (id_autor)
        REFERENCES autor(id_autor)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    -- NÃO pode deletar categoria se estiver em livro!
    CONSTRAINT fk_livro_categoria
        FOREIGN KEY (id_categoria)
        REFERENCES categoria(id_categoria)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    -- NÃO pode deletar editora se estiver em livro!
    CONSTRAINT fk_livro_editora
        FOREIGN KEY (id_editora)
        REFERENCES editora(id_editora)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    -- AO deletar usuário → deleta livros juntos!
    CONSTRAINT fk_livro_usuario
        FOREIGN KEY (id_usuario)
        REFERENCES usuario(id_usuario)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
