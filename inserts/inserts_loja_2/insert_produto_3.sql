USE eccomerce;
SELECT * FROM produto;
SELECT * FROM loja;

INSERT INTO produto (nome, descricao, valor, id_loja, marca)
VALUES (
  'Tênis Masculino Esportivo',
  'Tênis leve, com solado emborrachado e cabedal respirável. Ideal para corridas, academia ou uso diário. Design moderno e confortável, com ótimo amortecimento.',
  219.90,
  7,
  'FlexRun'
);

/*ADICIONANDO GENERO NO PRODUTO*/
SELECT * FROM genero;
UPDATE produto SET genero = 1 WHERE id_produto = 3;

/*ADICIONANDO CATEGORIAS DO PRDUTO*/
SELECT * FROM categoria;
INSERT INTO produto_categoria (id_produto,id_categoria) VALUES (3,44);
SELECT * FROM produto_categoria;

/*ADICIONANDO TAGS AO PRODUTO*/
SELECT * FROM tag;

SELECT * FROM produto_tag;
INSERT INTO produto_tag ( id_produto,id_tag) VALUES (3,3);

/*ADICIONANDO MATERIAIS DO PRODUTO*/
SELECT * FROM material;
SELECT * FROM produto_material;
INSERT INTO produto_material (id_produto,id_material) VALUES (3,4);


/*ADICIONANDO AS VARIACOES*/
SELECT * FROM cor;
SELECT * FROM tamanho;
SELECT * FROM produto_variacao;

-- Tênis Preto (id_cor = 1)
INSERT INTO produto_variacao (sku, id_produto, id_cor, id_tamanho, quantidade, imagem) VALUES
('ten-pret-39-3', 3, 1, 16, 10, '/imagens/produtos/2/tenis/tenis-preto-39-3.jpg'), /* variação do produto 3, cor preta, tamanho 39 */
('ten-pret-40-3', 3, 1, 8, 8,  '/imagens/produtos/2/tenis/tenis-preto-40-3.jpg'), /* variação do produto 3, cor preta, tamanho 40 */
('ten-pret-41-3', 3, 1, 17, 7,  '/imagens/produtos/2/tenis/tenis-preto-41-3.jpg'), /* variação do produto 3, cor preta, tamanho 41 */
('ten-pret-42-3', 3, 1, 9, 6,  '/imagens/produtos/2/tenis/tenis-preto-42-3.jpg'), /* variação do produto 3, cor preta, tamanho 42 */
('ten-pret-43-3', 3, 1,18 , 5,  '/imagens/produtos/2/tenis/tenis-preto-43-3.jpg'); /* variação do produto 3, cor preta, tamanho 43 */

-- Tênis Azul (id_cor = 5)
INSERT INTO produto_variacao (sku, id_produto, id_cor, id_tamanho, quantidade, imagem) VALUES
('ten-azul-39-3', 3, 5, 16, 9,  '/imagens/produtos/2/tenis/tenis-azul-39-3.jpg'), /* variação do produto 3, cor azul, tamanho 39 */
('ten-azul-40-3', 3, 5, 8, 8,  '/imagens/produtos/2/tenis/tenis-azul-40-3.jpg'), /* variação do produto 3, cor azul, tamanho 40 */
('ten-azul-41-3', 3, 5, 17, 7,  '/imagens/produtos/2/tenis/tenis-azul-41-3.jpg'), /* variação do produto 3, cor azul, tamanho 41 */
('ten-azul-42-3', 3, 5, 9, 5,  '/imagens/produtos/2/tenis/tenis-azul-42-3.jpg'), /* variação do produto 3, cor azul, tamanho 42 */
('ten-azul-43-3', 3, 5, 18, 4,  '/imagens/produtos/2/tenis/tenis-azul-43-3.jpg'); /* variação do produto 3, cor azul, tamanho 43 */

-- Tênis Cinza (id_cor = 3)
INSERT INTO produto_variacao (sku, id_produto, id_cor, id_tamanho, quantidade, imagem) VALUES
('ten-cinz-39-3', 3, 3, 16, 10, '/imagens/produtos/2/tenis/tenis-cinza-39-3.jpg'), /* variação do produto 3, cor cinza, tamanho 39 */
('ten-cinz-40-3', 3, 3, 8, 9,  '/imagens/produtos/2/tenis/tenis-cinza-40-3.jpg'), /* variação do produto 3, cor cinza, tamanho 40 */
('ten-cinz-41-3', 3, 3, 17, 8,  '/imagens/produtos/2/tenis/tenis-cinza-41-3.jpg'), /* variação do produto 3, cor cinza, tamanho 41 */
('ten-cinz-42-3', 3, 3, 9, 7,  '/imagens/produtos/2/tenis/tenis-cinza-42-3.jpg'), /* variação do produto 3, cor cinza, tamanho 42 */
('ten-cinz-43-3', 3, 3, 18, 6,  '/imagens/produtos/2/tenis/tenis-cinza-43-3.jpg'); /* variação do produto 3, cor cinza, tamanho 43 */

-- Tênis Branco (id_cor = 2)
INSERT INTO produto_variacao (sku, id_produto, id_cor, id_tamanho, quantidade, imagem) VALUES
('ten-bran-39-3', 3, 2, 16, 8,  '/imagens/produtos/2/tenis/tenis-branco-39-3.jpg'), /* variação do produto 3, cor branca, tamanho 39 */
('ten-bran-40-3', 3, 2, 8, 7,  '/imagens/produtos/2/tenis/tenis-branco-40-3.jpg'), /* variação do produto 3, cor branca, tamanho 40 */
('ten-bran-41-3', 3, 2, 17, 6,  '/imagens/produtos/2/tenis/tenis-branco-41-3.jpg'), /* variação do produto 3, cor branca, tamanho 41 */
('ten-bran-42-3', 3, 2, 9, 5,  '/imagens/produtos/2/tenis/tenis-branco-42-3.jpg'), /* variação do produto 3, cor branca, tamanho 42 */
('ten-bran-43-3', 3, 2, 18, 4,  '/imagens/produtos/2/tenis/tenis-branco-43-3.jpg'); /* variação do produto 3, cor branca, tamanho 43 */
