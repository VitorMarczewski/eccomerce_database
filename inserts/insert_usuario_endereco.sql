USE eccomerce;

SELECT * FROM usuario;

SELECT * FROM usuario_endereco;

INSERT INTO usuario_endereco (cep, bairro, cidade, rua, numero, complemento, id_usuario)
VALUES ('12345678', 'Jardim das Flores', 'São Paulo', 'Rua das Acácias', '123', 'Apto 45', 1);

INSERT INTO usuario_endereco (cep, bairro, cidade, rua, numero, complemento, id_usuario) 
VALUES ('01001000', 'Sé', 'São Paulo', 'Praça da Sé', '100', 'Bloco A', 1);

INSERT INTO usuario_endereco (cep, bairro, cidade, rua, numero, complemento, id_usuario) 
VALUES ('01310930', 'Jardim Paulista', 'São Paulo', 'Avenida Paulista', '1500', 'Andar 10', 3);

INSERT INTO usuario_endereco (cep, bairro, cidade, rua, numero, complemento, id_usuario) 
VALUES ('05429000', 'Pinheiros', 'São Paulo', 'Rua dos Pinheiros', '850', 'Apartamento 12', 4);

INSERT INTO usuario_endereco (cep, bairro, cidade, rua, numero, complemento, id_usuario) 
VALUES ('04705000', 'Campo Belo', 'São Paulo', 'Rua Doutor Jesuíno Maciel', '200', '', 5);

INSERT INTO usuario_endereco (cep, bairro, cidade, rua, numero, complemento, id_usuario) 
VALUES ('08011200', 'Itaquera', 'São Paulo', 'Avenida Itaquera', '4000', 'Loja 3', 6);

INSERT INTO usuario_endereco (cep, bairro, cidade, rua, numero, complemento, id_usuario) 
VALUES ('02332100', 'Casa Verde', 'São Paulo', 'Rua Turiassu', '950', 'Casa', 6);

INSERT INTO usuario_endereco (cep, bairro, cidade, rua, numero, complemento, id_usuario) 
VALUES ('05542000', 'Morumbi', 'São Paulo', 'Avenida Morumbi', '1200', 'Cobertura', 6);

INSERT INTO usuario_endereco (cep, bairro, cidade, rua, numero, complemento, id_usuario) 
VALUES ('04023000', 'Moema', 'São Paulo', 'Avenida Ibirapuera', '300', '', 9);

INSERT INTO usuario_endereco (cep, bairro, cidade, rua, numero, complemento, id_usuario) 
VALUES ('03115000', 'Brás', 'São Paulo', 'Rua do Gasômetro', '75', 'Sala 5', 10);

INSERT INTO usuario_endereco (cep, bairro, cidade, rua, numero, complemento, id_usuario) 
VALUES ('06028100', 'Osasco', 'São Paulo', 'Avenida dos Autonomistas', '2100', '', 10);