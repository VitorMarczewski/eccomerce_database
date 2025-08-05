CREATE DATABASE eccomerce;
USE eccomerce;
CREATE TABLE usuario(
	id_usuario INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    sobrenome VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    senha VARCHAR(100) NOT NULL
);
SELECT * FROM usuario;


CREATE TABLE usuario_endereco (
	id_endereco INT AUTO_INCREMENT PRIMARY KEY,
    cep VARCHAR(8) NOT NULL,
    cidade VARCHAR(30) NOT NULL,
    bairro VARCHAR(40) NOT NULL,
    rua VARCHAR(50) NOT NULL,
    numero VARCHAR(10),
    complemento VARCHAR(100),
    id_usuario INT NOT NULL,
    CONSTRAINT fk_usuario_endereco FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
);

SELECT * FROM usuario_endereco;

CREATE TABLE usuario_numero (
	id_telefone INT PRIMARY KEY AUTO_INCREMENT,
    ddd VARCHAR(3) NOT NULL,
    numero VARCHAR(9) UNIQUE NOT NULL,
    id_usuario INT NOT NULL,
    CONSTRAINT fk_usuario_numero FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
);

SELECT * FROM usuario_numero;

CREATE TABLE loja(
	id_loja INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    cnpj  VARCHAR(14) UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    senha VARCHAR(100) NOT NULL,
    descricao VARCHAR(100),
    logo VARCHAR(255) NOT NULL UNIQUE
);

SELECT * FROM loja;

CREATE TABLE loja_endereco (
	id_endereco INT AUTO_INCREMENT PRIMARY KEY,
    cep VARCHAR(8) NOT NULL,
    cidade VARCHAR(30) NOT NULL,
    bairro VARCHAR(40) NOT NULL,
    rua VARCHAR(50) NOT NULL,
    numero VARCHAR(10),
    complemento VARCHAR(100),
    id_loja INT NOT NULL,
    CONSTRAINT fk_loja_endereco FOREIGN KEY (id_loja) REFERENCES loja(id_loja)
);

SELECT * FROM loja_endereco;

CREATE TABLE loja_numero (
	id_telefone INT PRIMARY KEY AUTO_INCREMENT,
    ddd VARCHAR(3) NOT NULL,
    numero VARCHAR(9) UNIQUE NOT NULL,
    id_loja INT NOT NULL,
    CONSTRAINT fk_loja_numero FOREIGN KEY (id_loja) REFERENCES loja(id_loja)
);

SELECT * FROM loja_numero;

CREATE TABLE dia_semana (
	id_dia INT PRIMARY KEY AUTO_INCREMENT,
    dia VARCHAR(20) UNIQUE NOT NULL
);

SELECT * FROM dia_semana;

CREATE TABLE loja_horario (
	id_horario INT PRIMARY KEY AUTO_INCREMENT,
    id_dia INT NOT NULL,
    abertura TIME NOT NULL,
    fechamento TIME NOT NULL,
    id_loja INT NOT NULL,
    CONSTRAINT fk_dia FOREIGN KEY (id_dia) REFERENCES dia_semana(id_dia),
    CONSTRAINT fk_loja_horario FOREIGN KEY(id_loja) REFERENCES loja(id_loja),
    CONSTRAINT uk_loja_dia UNIQUE(id_dia,id_loja)
);

SELECT * FROM loja_horario;

CREATE TABLE produto (
	id_produto INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(500) NOT NULL,
    valor FLOAT NOT NULL,
    id_loja INT NOT NULL,
    CONSTRAINT fk_produto_loja FOREIGN KEY (id_loja) REFERENCES loja(id_loja)
);

SELECT * FROM produto;

CREATE TABLE produto_imagem (
	id_imagem INT AUTO_INCREMENT PRIMARY KEY,
    imagem VARCHAR(250) NOT NULL UNIQUE,
    id_produto INT NOT NULL,
    CONSTRAINT fk_produto_imagem FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
);
SELECT * FROM produto_imagem;

CREATE TABLE tamanho (
	id_tamanho INT AUTO_INCREMENT PRIMARY KEY,
    tamanho VARCHAR(5) UNIQUE NOT NULL
);

CREATE TABLE cor (
	id_cor INT AUTO_INCREMENT PRIMARY KEY,
	cor VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE produto_variacao (
	sku VARCHAR(50) UNIQUE NOT NULL,
    id_produto INT NOT NULL,
    id_cor INT NOT NULL,
    id_tamanho INT NOT NULL,
    quantidade INT NOT NULL,
    CONSTRAINT fk_produto_variacao FOREIGN KEY (id_produto) REFERENCES produto(id_produto),
    CONSTRAINT fk_varicao_tamanho FOREIGN KEY (id_tamanho) REFERENCES tamanho(id_tamanho),
    CONSTRAINT fk_variacao_cor FOREIGN KEY (id_cor) REFERENCES cor(id_cor),
    CONSTRAINT uk_cor_tam_produto UNIQUE (id_cor,id_tamanho,id_produto)
    );
    
    SELECT * FROM produto_variacao;
    