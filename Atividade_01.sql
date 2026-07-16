-- deixer o create database e USE faz dar erro, entao ocultei.

CREATE TABLE tb_curso (
    id_curso BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    carga_horaria INT NOT NULL
);

INSERT INTO tb_curso (id_curso, nome, carga_horaria)
VALUES (1, "Ensino Medio", 3000);

INSERT INTO tb_curso (id_curso, nome, carga_horaria)
VALUES (2, "Espadachim ", 2400);

INSERT INTO tb_curso (id_curso, nome, carga_horaria)
VALUES (3, "Pedagogia ", 3200);

INSERT INTO tb_curso (id_curso, nome, carga_horaria)
VALUES (4, "Comercio ", 7200);

INSERT INTO tb_curso (id_curso, nome, carga_horaria)
VALUES (5, "Cientista ", 9000);

INSERT INTO tb_curso (id_curso, nome, carga_horaria)
VALUES (6, "Medicina ", 7200);

INSERT INTO tb_curso (id_curso, nome, carga_horaria)
VALUES (7, "Arquitetura ", 7200);

INSERT INTO tb_curso (id_curso, nome, carga_horaria)
VALUES (8, "Engenharia ", 7200);

INSERT INTO tb_curso (id_curso, nome, carga_horaria)
VALUES (9, "Enfermagem ", 7200);

INSERT INTO tb_curso (id_curso, nome, carga_horaria)
VALUES (10, "Shinigami Substituto ", 7200);

CREATE TABLE tb_aluno (
    id_aluno BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    idade DATE not null,
    id_curso BIGINT
);

INSERT INTO tb_aluno (id_aluno, nome, idade, id_curso)
VALUES (NULL, 'Ichigo Kurosaki', '2009-07-15', 1);

INSERT INTO tb_aluno (id_aluno, nome, idade, id_curso)
VALUES (NULL, 'Orihime Inoue', '2009-09-03', 1);

INSERT INTO tb_aluno (id_aluno, nome, idade, id_curso)
VALUES (NULL, 'Yasutora Sado', '2009-04-07', 1);

INSERT INTO tb_aluno (id_aluno, nome, idade, id_curso)
VALUES (NULL, 'Rukia Kuchiki', '2007-01-14', 2);

INSERT INTO tb_aluno (id_aluno, nome, idade, id_curso)
VALUES (NULL, 'Renji Abarai', '2003-08-31', 2);

INSERT INTO tb_aluno (id_aluno, nome, idade, id_curso)
VALUES (NULL, 'Byakuya Kuchiki', '1988-01-31', 3);

INSERT INTO tb_aluno (id_aluno, nome, idade, id_curso)
VALUES (NULL, 'Toshiro Hitsugaya', '2014-12-20', 1);

INSERT INTO tb_aluno (id_aluno, nome, idade, id_curso)
VALUES (NULL, 'Shunsui Kyoraku', '1978-07-11', 3);

INSERT INTO tb_aluno (id_aluno, nome, idade, id_curso)
VALUES (NULL, 'Kisuke Urahara', '1986-12-31', 4);

INSERT INTO tb_aluno (id_aluno, nome, idade, id_curso)
VALUES (NULL, 'Sosuke Aizen', '1981-05-29', 3);




ALTER TABLE tb_aluno
ADD CONSTRAINT fk_aluno_curso
FOREIGN KEY (id_curso)
REFERENCES tb_curso(id_curso);



-- reiniciar ID que comecou incorreto
-- TRUNCATE TABLE tb_aluno


-- ****************************
-- Nao achei no cookbook o filtro da Idade com a DATA de nascimento, entao usei IA para ajudar.
 -- SELECT * FROM tb_aluno WHERE TIMESTAMPDIFF(YEAR, idade, CURDATE()) >= 18;
 
-- ****************************

-- Atualizando um registro de curso de 1 aluno
-- UPDATE tb_aluno SET id_curso = 10 WHERE id_aluno = 1;

-- Aqui pegou o aluno de id 1 e trocou para o id 10 do curso

-- *******************************
-- Excluindo um registro da tabela curso
-- DELETE FROM tb_curso WHERE id_curso = 8;
-- como nao ha ninguem com id_curso 8 , é seguro excluir

-- **************************************
-- relacionando as duas tabelas
SELECT * FROM tb_aluno
INNER JOIN tb_curso ON tb_aluno.id_curso = tb_curso.id_curso;

-- realizando pesquisa com
SELECT * FROM tb_aluno WHERE nome LIKE "%Ku%";

  -- select * from tb_curso
 -- select * from tb_aluno
