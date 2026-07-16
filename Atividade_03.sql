

CREATE TABLE tb_categoria (
    id_categoria BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL
    
);

INSERT INTO tb_categoria (id_categoria, nome)
VALUES
( "OCULOS"),
( "COLIRIO"),
( "LENTE"),
( "PANO"),
( "ESTOJO");



CREATE TABLE tb_produto (
    id_produto BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    preco DECIMAL  not null,
    id_categoria BIGINT
);

ALTER TABLE tb_produto
MODIFY preco DECIMAL(10,2) NOT NULL;

INSERT INTO tb_produto (id_produto, nome, preco, id_categoria)
VALUES
(NULL, 'Rayban', 3000.00, 1),
(NULL, 'Oakley', 4500.00, 1),
(NULL, 'Anna Hickerman', 3500.00, 1),

(NULL, 'Trisorb', 30.00, 2),
(NULL, 'Claril', 45.00, 2),
(NULL, 'Ster', 20.00, 2),

(NULL, 'Gelatinosa', 4500.00, 3),
(NULL, 'Escleral', 8000.00, 3),
(NULL, 'Rigida Corneana', 4500.00, 3),

(NULL, 'Microfibra', 4500.00, 4),

(NULL, 'Vermelho', 70.00, 5),
(NULL, 'Preto', 70.00, 5),
(NULL, 'Azul', 70.00, 5),
(NULL, 'Rosa', 70.00, 5),
(NULL, 'Folhado Ouro', 150.00, 5);


ALTER TABLE tb_produto
ADD CONSTRAINT fk_categoria_produto
FOREIGN KEY (id_categoria)
REFERENCES tb_categoria(id_categoria);



-- reiniciar ID que comecou incorreto
 -- TRUNCATE TABLE tb_produto



-- Atualizando um registro de preco de 1 produto
UPDATE tb_produto SET preco = 89.90 WHERE id_produto = 6;



-- *******************************
-- Excluindo um registro da tabela curso
 DELETE FROM tb_produto WHERE id_produto = 14;


-- **************************************
-- relacionando as duas tabelas
SELECT * FROM tb_produto
INNER JOIN tb_categoria ON tb_produto.id_categoria = tb_categoria.id_categoria;

-- realizando pesquisa com
SELECT * FROM tb_produto WHERE nome LIKE "%l%";

  -- select * from tb_categoria
  -- select * from tb_produto
