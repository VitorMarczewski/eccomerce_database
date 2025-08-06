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
ALTER TABLE produto ADD COLUMN marca VARCHAR(20) NOT NULL;

ALTER TABLE produto MODIFY COLUMN descricao TEXT NOT NULL;

ALTER TABLE produto ADD COLUMN genero INT NOT NULL;
CREATE TABLE materiais (
	id_material INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(20) UNIQUE NOT NULL

);

ALTER TABLE materiais RENAME material;

CREATE TABLE produto_material (
	id_produto_material INT AUTO_INCREMENT PRIMARY KEY,
    id_produto INT NOT NULL,
    id_material INT NOT NULL,
    CONSTRAINT fk_produto_material FOREIGN KEY (id_produto) REFERENCES produto(id_produto),
    CONSTRAINT fk_material_produto FOREIGN KEY (id_material) REFERENCES material(id_material),
    CONSTRAINT uk_produto_material UNIQUE (id_produto,id_material)
);

SELECT * FROM material;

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
   
   ALTER TABLE produto_variacao ADD COLUMN imagem VARCHAR(255) NOT NULL UNIQUE;
    
    SELECT * FROM produto_variacao;
    
	CREATE TABLE carrinho (
		id_carrinho INT PRIMARY KEY AUTO_INCREMENT,
        id_usuario INT NOT NULL UNIQUE,
        CONSTRAINT fk_usuario_carrinho FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
	);
    
    SELECT * FROM carrinho;
    
    CREATE TABLE carrinho_item (
		id_carrinho_item INT AUTO_INCREMENT PRIMARY KEY,
		sku VARCHAR(50) NOT NULL,
        id_carrinho INT NOT NULL,
        quantidade INT NOT NULL DEFAULT 1,
        CONSTRAINT fk_carrinho_item_carrinho FOREIGN KEY (id_carrinho) REFERENCES carrinho(id_carrinho),
        CONSTRAINT fk_carrinho_item_sku FOREIGN KEY (sku) REFERENCES produto_variacao(sku)
	);
    
    SELECT * FROM carrinho_item;
    
    
    CREATE TABLE forma_pagamento (
		id_forma_pagamento INT AUTO_INCREMENT PRIMARY KEY,
        tipo VARCHAR(15) UNIQUE NOT NULL
	);
    
    CREATE TABLE pedido_status (
		id_status INT AUTO_INCREMENT PRIMARY KEY,
        tipo VARCHAR(50) UNIQUE NOT NULL
	);
    
    CREATE TABLE pedido (
		id_pedido INT AUTO_INCREMENT PRIMARY KEY,
        id_usuario INT NOT NULL,
        id_loja INT NOT NULL,
        valor_total DECIMAL(10,2) NOT NULL,
        forma_pagamento INT NOT NULL,
        pedido_status INT NOT NULL,
        data_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
        CONSTRAINT fk_pedido_usuario FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario),
        CONSTRAINT fk_pedido_loja FOREIGN KEY (id_loja) REFERENCES loja(id_loja),
        CONSTRAINT fk_pedido_pagamento FOREIGN KEY (forma_pagamento) REFERENCES forma_pagamento(id_forma_pagamento),
        CONSTRAINT fk_pedido_status FOREIGN KEY (pedido_status) REFERENCES pedido_status(id_status)
	);
    
    SELECT * FROM pedido;
    
    CREATE TABLE pedido_item (
        sku VARCHAR(50) NOT NULL,
        quantidade INT NOT NULL DEFAULT 1,
        valor DECIMAL(10,2) NOT NULL,
        id_pedido INT NOT NULL,
        CONSTRAINT fk_pedido_item_sku FOREIGN KEY (sku) REFERENCES produto_variacao(sku),
        CONSTRAINT fk_pedido_item_pedido FOREIGN KEY (id_pedido) REFERENCES pedido(id_pedido)
	);
    
    ALTER TABLE pedido_item ADD PRIMARY KEY (id_pedido,sku);
    
    CREATE TABLE avaliacao (
		id_avaliacao INT AUTO_INCREMENT PRIMARY KEY,
        id_usuario INT NOT NULL,
        id_produto INT NOT NULL,
        nota INT NOT NULL,
        CONSTRAINT fk_avaliacao_usuario FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario),
        CONSTRAINT fk_avaliacao_produto FOREIGN KEY (id_produto) REFERENCES produto(id_produto),
        CONSTRAINT uk_usuario_produto UNIQUE (id_usuario,id_produto)
	);
    
    CREATE TABLE comentario (
		id_comentario INT AUTO_INCREMENT PRIMARY KEY,
        id_usuario INT NOT NULL,
        id_produto INT NOT NULL,
        comentario TEXT NOT NULL,
        data_hora DATETIME DEFAULT CURRENT_TIMESTAMP,
        CONSTRAINT fk_comentario_usuario FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario),
        CONSTRAINT fk_comentario_produto FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
	);
    
    CREATE TABLE comentario_imagem (
		id_comentario_foto INT AUTO_INCREMENT PRIMARY KEY,
        id_comentario INT NOT NULL,
        imagem VARCHAR(255) UNIQUE NOT NULL,
        CONSTRAINT fk_comentario FOREIGN KEY (id_comentario) REFERENCES comentario(id_comentario)
	);
    
    CREATE TABLE resposta_loja(
		id_resposta INT AUTO_INCREMENT PRIMARY KEY,
        id_loja INT NOT NULL,
        id_comentario INT NOT NULL UNIQUE,
        resposta TEXT NOT NULL,
        CONSTRAINT fk_resposta_loja FOREIGN KEY (id_loja) REFERENCES loja(id_loja),
        CONSTRAINT fk_resposta_comentario FOREIGN KEY (id_comentario) REFERENCES comentario(id_comentario)
	);
    
    CREATE TABLE categoria (
		id_categoria INT AUTO_INCREMENT PRIMARY KEY,
        nome VARCHAR(20) UNIQUE NOT NULL
	);
    
    CREATE TABLE loja_categoria (
        id_loja_categoria INT AUTO_INCREMENT PRIMARY KEY,
		id_loja INT NOT NULL,
        id_categoria INT NOT NULL,
        CONSTRAINT fk_loja_categoria FOREIGN KEY (id_loja) REFERENCES loja(id_loja),
        CONSTRAINT fk_categoria_loja FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria),
        CONSTRAINT uk_loja_categoria UNIQUE (id_loja,id_categoria)
	);
    
      CREATE TABLE produto_categoria (
        id_produto_categoria INT AUTO_INCREMENT PRIMARY KEY,
		id_produto INT NOT NULL,
        id_categoria INT NOT NULL,
        CONSTRAINT fk_produto_categoria FOREIGN KEY (id_produto) REFERENCES produto(id_produto),
        CONSTRAINT fk_categoria_produto FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria),
        CONSTRAINT uk_produto_categoria UNIQUE (id_produto,id_categoria)
	);
    
	CREATE TABLE tag (
		id_tag INT AUTO_INCREMENT PRIMARY KEY,
		nome VARCHAR(30) NOT NULL UNIQUE
	);
	
	CREATE TABLE produto_tag(
		id_produto_tag INT AUTO_INCREMENT PRIMARY KEY,
		id_produto INT NOT NULL,
		id_tag INT NOT NULL,
		CONSTRAINT fk_produto_tag FOREIGN KEY (id_produto) REFERENCES produto(id_produto),
		CONSTRAINT fk_tag_produto FOREIGN KEY (id_tag) REFERENCES tag(id_tag),
		CONSTRAINT uk_produto_tag UNIQUE (id_produto,id_tag)
	);
    
    CREATE TABLE genero (
		id_genero INT AUTO_INCREMENT PRIMARY KEY,
        genero VARCHAR(10) NOT NULL UNIQUE
	);
    
        
    
        