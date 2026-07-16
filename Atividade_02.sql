-- CREATE DATABASE db_empresa
 -- USE db_empresa

-- deixer o create database e USE faz dar erro, entao ocultei.

CREATE TABLE tb_departamento (
    id_departamento BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL
    );

INSERT INTO tb_departamento (id_departamento, nome)
VALUES (1, "Recursos Humanos");

INSERT INTO tb_departamento (id_departamento, nome)
VALUES (2, "Financeiro");

INSERT INTO tb_departamento (id_departamento, nome)
VALUES (3, "Operacional");

INSERT INTO tb_departamento (id_departamento, nome)
VALUES (4, "Auxiliar Administrativo");

INSERT INTO tb_departamento (id_departamento, nome)
VALUES (5, "Telemarketing");

INSERT INTO tb_departamento (id_departamento, nome)
VALUES (6, "Recrutamento e Selecao");

INSERT INTO tb_departamento (id_departamento, nome)
VALUES (7, "Diretoria");

INSERT INTO tb_departamento (id_departamento, nome)
VALUES (8, "CEO");

INSERT INTO tb_departamento (id_departamento, nome)
VALUES (9, "Limpeza");

INSERT INTO tb_departamento (id_departamento, nome)
VALUES (10, "Jardineiro(a)");

INSERT INTO tb_departamento (id_departamento, nome)
VALUES (11, "Função Fantasma");

INSERT INTO tb_departamento (id_departamento, nome)
VALUES (12, "Porteiro");

INSERT INTO tb_departamento (id_departamento, nome)
VALUES (13, "Seguranca");



CREATE TABLE tb_funcionario (
    id_funcionario BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    salario DECIMAL not null,
    id_departamento BIGINT
);

ALTER TABLE tb_funcionario
MODIFY salario DECIMAL(10,2) NOT NULL;

-- Esqueci que dava para limpar o codigo desta forma
INSERT INTO tb_funcionario (id_funcionario, nome, salario, id_departamento)
VALUES
(NULL, 'Leticia Souza', 3000.00, 1),
(NULL, 'Ana Beatriz', 4500.00, 2),
(NULL, 'Marcos Vinicius', 7200.00, 3),
(NULL, 'Juliana Martins', 2000.00, 4),
(NULL, 'Pedro Henrique', 1500.00, 5),
(NULL, 'Camila Souza', 3500.00, 6),
(NULL, 'Rafael Oliveira', 15000.00, 7),
(NULL, 'Fernanda Lima', 25000.00, 8),
(NULL, 'Lucas Ferreira', 6700.00, 9),
(NULL, 'Beatriz Almeida', 2200.00, 10),
(NULL, 'Gabriel Santos', 2000.00, 11),
(NULL, 'Larissa Costa', 4100.00, 12);



-- reiniciar ID que comecou incorreto
-- TRUNCATE TABLE tb_funcionario


-- ****************************
-- Nao achei no cookbook o filtro da salario com a DATA de nascimento, entao usei IA para ajudar.
-- SELECT * FROM tb_funcionario WHERE TIMESTAMPDIFF(YEAR, salario, CURDATE()) >= 18;
 
-- ****************************

-- Atualizando um registro de funcionario
-- efetivando o gabriel fantasma para seguranca
 UPDATE tb_funcionario SET id_departamento = 13 WHERE id_funcionario = 11;


-- *******************************
-- Excluindo um registro da tabela cargo fantasma
 DELETE FROM tb_departamento WHERE id_departamento = 11;
-- como promovi o  gabriel e nao ha ninguem com id_departamento 11 , é seguro excluir

-- **************************************
-- relacionando as duas tabelas
SELECT * FROM tb_funcionario
INNER JOIN tb_departamento ON tb_funcionario.id_departamento = tb_departamento.id_departamento;

-- realizando pesquisa com salarios 
SELECT * FROM tb_funcionario WHERE salario > 4500;

  -- select * from tb_departamento
 -- select * from tb_funcionario

