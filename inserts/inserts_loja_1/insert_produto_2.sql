USE eccomerce;
SELECT * FROM produto;
SELECT * FROM loja;

INSERT INTO produto (nome, descricao, valor, id_loja, marca)
VALUES (
  'Camisa Masculina Social',
  'Camisa social de algodão premium com modelagem slim fit. Ideal para ambientes de trabalho ou ocasiões formais. Confortável, elegante e com ótimo acabamento.',
  129.90,
  1,
  'FormalWear'
);

/*ADICIONANDO CATEGORIAS DO PRDUTO*/
SELECT * FROM categoria;

INSERT INTO produto_categoria (id_produto,id_categoria) VALUES (2,3);
INSERT INTO produto_categoria (id_produto,id_categoria) VALUES (2,28);

SELECT * FROM produto_categoria;

/*ADICIONANDO GENERO NO PRODUTO*/
SELECT * FROM genero;
UPDATE produto SET genero = 1 WHERE id_produto = 2;

/*ADICIONANDO TAGS AO PRODUTO*/
SELECT * FROM tag;

SELECT * FROM produto_tag;
INSERT INTO produto_tag ( id_produto,id_tag) VALUES (2,5);
INSERT INTO produto_tag ( id_produto,id_tag) VALUES (2,7);
INSERT INTO produto_tag ( id_produto,id_tag) VALUES (2,4);

/*ADICIONANDO MATERIAIS DO PRODUTO*/
SELECT * FROM material;
SELECT * FROM produto_material;
INSERT INTO produto_material (id_produto,id_material) VALUES (2,1);

/*ADICIONANDO AS VARIACOES*/
SELECT * FROM cor;
SELECT * FROM tamanho;
SELECT * FROM produto_variacao;

-- Camisa Branca (id_cor = 2)
INSERT INTO produto_variacao (sku, id_produto, id_cor, id_tamanho, quantidade, imagem) VALUES
('cam-bran-p-2', 2, 2, 2, 9, '/imagens/produtos/1/camisa/camisa-branca-p-2.jpg'), /* variação do produto 2, cor branca, tamanho P */
('cam-bran-m-2', 2, 2, 3, 8, '/imagens/produtos/1/camisa/camisa-branca-m-2.jpg'), /* variação do produto 2, cor branca, tamanho M */
('cam-bran-g-2', 2, 2, 4, 7, '/imagens/produtos/1/camisa/camisa-branca-g-2.jpg'), /* variação do produto 2, cor branca, tamanho G */
('cam-bran-gg-2', 2, 2, 5, 6, '/imagens/produtos/1/camisa/camisa-branca-gg-2.jpg'); /* variação do produto 2, cor branca, tamanho GG */

-- Camisa Azul (id_cor = 5)
INSERT INTO produto_variacao (sku, id_produto, id_cor, id_tamanho, quantidade, imagem) VALUES
('cam-azul-p-2', 2, 5, 2, 8, '/imagens/produtos/1/camisa/camisa-azul-p-2.jpg'), /* variação do produto 2, cor azul, tamanho P */
('cam-azul-m-2', 2, 5, 3, 7, '/imagens/produtos/1/camisa/camisa-azul-m-2.jpg'), /* variação do produto 2, cor azul, tamanho M */
('cam-azul-g-2', 2, 5, 4, 6, '/imagens/produtos/1/camisa/camisa-azul-g-2.jpg'), /* variação do produto 2, cor azul, tamanho G */
('cam-azul-gg-2', 2, 5, 5, 5, '/imagens/produtos/1/camisa/camisa-azul-gg-2.jpg'); /* variação do produto 2, cor azul, tamanho GG */

-- Camisa Preta (id_cor = 1)
INSERT INTO produto_variacao (sku, id_produto, id_cor, id_tamanho, quantidade, imagem) VALUES
('cam-pret-p-2', 2, 1, 2, 9, '/imagens/produtos/1/camisa/camisa-preta-p-2.jpg'), /* variação do produto 2, cor preta, tamanho P */
('cam-pret-m-2', 2, 1, 3, 8, '/imagens/produtos/1/camisa/camisa-preta-m-2.jpg'), /* variação do produto 2, cor preta, tamanho M */
('cam-pret-g-2', 2, 1, 4, 7, '/imagens/produtos/1/camisa/camisa-preta-g-2.jpg'), /* variação do produto 2, cor preta, tamanho G */
('cam-pret-gg-2', 2, 1, 5, 6, '/imagens/produtos/1/camisa/camisa-preta-gg-2.jpg'); /* variação do produto 2, cor preta, tamanho GG */

-- Camisa Cinza (id_cor = 3)
INSERT INTO produto_variacao (sku, id_produto, id_cor, id_tamanho, quantidade, imagem) VALUES
('cam-cinz-p-2', 2, 3, 2, 7, '/imagens/produtos/1/camisa/camisa-cinza-p-2.jpg'), /* variação do produto 2, cor cinza, tamanho P */
('cam-cinz-m-2', 2, 3, 3, 6, '/imagens/produtos/1/camisa/camisa-cinza-m-2.jpg'), /* variação do produto 2, cor cinza, tamanho M */
('cam-cinz-g-2', 2, 3, 4, 5, '/imagens/produtos/1/camisa/camisa-cinza-g-2.jpg'), /* variação do produto 2, cor cinza, tamanho G */
('cam-cinz-gg-2', 2, 3, 5, 4, '/imagens/produtos/1/camisa/camisa-cinza-gg-2.jpg'); /* variação do produto 2, cor cinza, tamanho GG */

