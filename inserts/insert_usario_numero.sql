USE eccomerce;

SELECT * FROM usuario;

SELECT * FROM usuario_numero;


INSERT INTO usuario_numero (ddd, numero, id_usuario) VALUES ('11', '987654321', 1); 
INSERT INTO usuario_numero (ddd, numero, id_usuario) VALUES ('11', '912345678', 2);
INSERT INTO usuario_numero (ddd, numero, id_usuario) VALUES ('11', '998877665', 3);
INSERT INTO usuario_numero (ddd, numero, id_usuario) VALUES ('11', '934567890', 4);
INSERT INTO usuario_numero (ddd, numero, id_usuario) VALUES ('11', '956789012', 5);
INSERT INTO usuario_numero (ddd, numero, id_usuario) VALUES ('11', '912345679', 1); /*repetido*/
INSERT INTO usuario_numero (ddd, numero, id_usuario) VALUES ('11', '987654322', 6);
INSERT INTO usuario_numero (ddd, numero, id_usuario) VALUES ('11', '945612378', 7);
INSERT INTO usuario_numero (ddd, numero, id_usuario) VALUES ('11', '934561279', 8);
INSERT INTO usuario_numero (ddd, numero, id_usuario) VALUES ('11', '998877664', 3);/*repetido*/
