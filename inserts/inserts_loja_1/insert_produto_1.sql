USE eccomerce;
SELECT * FROM produto;
SELECT * FROM loja;

/*CADASTRO DE PRODUTO DA LOJA 'MODA VIVA'*/

/*INSERCAO DOS DADOS INICIAS*/
INSERT INTO produto (nome,descricao,valor,id_loja,marca)
VALUES ( 'Calça Masculina Casual','Calça masculina casual com caimento moderno, confeccionada em tecido de alta qualidade. Ideal para uso diário, combina conforto e estilo com praticidade. Possui bolsos laterais e cós com passantes para cinto.',
  129.90, 1, 'UrbanWear');
  
SELECT * FROM produto_categoria;

/*ADICIONANDO O PRODUTO NAS CATEGORIAS DE CALCA, CALCA JENAS*/
INSERT INTO produto_categoria (id_produto,id_categoria) VALUES (1,2);
INSERT INTO produto_categoria (id_produto,id_categoria) VALUES (1,24);


/*ADICIONANDO TAGS 'casual,moderna,despojada' AO PRODUTO*/
SELECT * FROM produto_tag;
INSERT INTO produto_tag ( id_produto,id_tag) VALUES (1,9);
INSERT INTO produto_tag ( id_produto,id_tag) VALUES (1,1);
INSERT INTO produto_tag ( id_produto,id_tag) VALUES (1,2);

/*ADICIONANDO MATERIAIS DO PRODUTO*/
SELECT * FROM material;
SELECT * FROM produto_material;
INSERT INTO produto_material (id_produto,id_material) VALUES (1,1);

/*ADICIONANDO GENERO NO PRODUTO*/
SELECT * FROM genero;
UPDATE produto SET genero = 1 WHERE id_produto = 1;

/*ADICIONANDO AS VARIACOES DO PRODUTO*/
SELECT * FROM produto_variacao; 

/*sku é cojunto de categoria,cor,tam,id_produto e nesse caso 'cal-pret-38-1'*/
INSERT INTO produto_variacao (sku,id_produto,id_cor,id_tamanho,quantidade,imagem)
VALUES('cal-pret-38-1',1,1,7,10,'/imagens/produtos/1/calca/calca-preta-38-1.jpg');

SELECT * FROM tamanho;

-- Cor: Preto (id_cor = 1)
INSERT INTO produto_variacao (sku, id_produto, id_cor, id_tamanho, quantidade, imagem) VALUES
('cal-pret-39-1', 1, 1, 16, 16,  '/imagens/produtos/1/calca/calca-preta-39-1.jpg'), /* variação do produto 1, cor preto, tamanho 39 */
('cal-pret-40-1', 1, 1, 8, 8,  '/imagens/produtos/1/calca/calca-preta-40-1.jpg'), /* variação do produto 1, cor preto, tamanho 40 */
('cal-pret-41-1', 1, 1, 17, 17, '/imagens/produtos/1/calca/calca-preta-41-1.jpg'), /* variação do produto 1, cor preto, tamanho 41 */
('cal-pret-42-1', 1, 1, 9, 9, '/imagens/produtos/1/calca/calca-preta-42-1.jpg'); /* variação do produto 1, cor preto, tamanho 42 */

SELECT * FROM cor;

-- Cor: Azul (id_cor = 5)
INSERT INTO produto_variacao (sku, id_produto, id_cor, id_tamanho, quantidade, imagem) VALUES
('cal-azul-38-1', 1, 5, 7, 7, '/imagens/produtos/1/calca/calca-azul-38-1.jpg'), /* variação do produto 1, cor azul, tamanho 38 */
('cal-azul-39-1', 1, 5, 16, 16,  '/imagens/produtos/1/calca/calca-azul-39-1.jpg'), /* variação do produto 1, cor azul, tamanho 39 */
('cal-azul-40-1', 1, 5, 8, 8,  '/imagens/produtos/1/calca/calca-azul-40-1.jpg'), /* variação do produto 1, cor azul, tamanho 40 */
('cal-azul-41-1', 1, 5, 17, 17, '/imagens/produtos/1/calca/calca-azul-41-1.jpg'), /* variação do produto 1, cor azul, tamanho 41 */
('cal-azul-42-1', 1, 5, 9, 9, '/imagens/produtos/1/calca/calca-azul-42-1.jpg'); /* variação do produto 1, cor azul, tamanho 42 */

-- Cor: Cinza (id_cor = 3)
INSERT INTO produto_variacao (sku, id_produto, id_cor, id_tamanho, quantidade, imagem) VALUES
('cal-cinz-38-1', 1, 3, 7, 7, '/imagens/produtos/1/calca/calca-cinza-38-1.jpg'), /* variação do produto 1, cor cinza, tamanho 38 */
('cal-cinz-39-1', 1, 3, 16, 16,  '/imagens/produtos/1/calca/calca-cinza-39-1.jpg'), /* variação do produto 1, cor cinza, tamanho 39 */
('cal-cinz-40-1', 1, 3, 8, 8,  '/imagens/produtos/1/calca/calca-cinza-40-1.jpg'), /* variação do produto 1, cor cinza, tamanho 40 */
('cal-cinz-41-1', 1, 3, 17, 17, '/imagens/produtos/1/calca/calca-cinza-41-1.jpg'), /* variação do produto 1, cor cinza, tamanho 41 */
('cal-cinz-42-1', 1, 3, 9, 7, '/imagens/produtos/1/calca/calca-cinza-42-1.jpg'); /* variação do produto 1, cor cinza, tamanho 42 */

-- Cor: Bege (id_cor = 10)
INSERT INTO produto_variacao (sku, id_produto, id_cor, id_tamanho, quantidade, imagem) VALUES
('cal-bege-38-1', 1, 10, 7, 10, '/imagens/produtos/1/calca/calca-bege-38-1.jpg'), /* variação do produto 1, cor bege, tamanho 38 */
('cal-bege-39-1', 1, 10, 16, 9,  '/imagens/produtos/1/calca/calca-bege-39-1.jpg'), /* variação do produto 1, cor bege, tamanho 39 */
('cal-bege-40-1', 1, 10, 8, 6,  '/imagens/produtos/1/calca/calca-bege-40-1.jpg'), /* variação do produto 1, cor bege, tamanho 40 */
('cal-bege-41-1', 1, 10, 17, 8, '/imagens/produtos/1/calca/calca-bege-41-1.jpg'), /* variação do produto 1, cor bege, tamanho 41 */
('cal-bege-42-1', 1, 10, 9, 5, '/imagens/produtos/1/calca/calca-bege-42-1.jpg'); /* variação do produto 1, cor bege, tamanho 42 */




  