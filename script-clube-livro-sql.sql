-- Cria o schema

CREATE SCHEMA CLUBE_DO_LIVRO;

-- Cria as tabelas

CREATE TABLE LIVROS(
ID_LIVRO INT NOT NULL,
NOME_LIVRO VARCHAR(100) NOT NULL,
AUTORIA VARCHAR(100) NOT NULL,
EDITORA VARCHAR(100) NOT NULL,
CATEGORIA VARCHAR(100) NOT NULL,
PREÇO DECIMAL(5,2) NOT NULL,

PRIMARY KEY (ID_LIVRO)
);

CREATE TABLE ESTOQUE(
ID_LIVRO INT NOT NULL,
QTD_ESTOQUE INT NOT NULL,

PRIMARY KEY (ID_LIVRO)
)

CREATE TABLE VENDAS(
ID_PEDIDO INT NOT NULL,
ID_VENDEDOR INT NOT NULL,
ID_LIVRO INT NOT NULL,
QTD_VENDIDA INT NOT NULL,
DATA_VENDA DATE NOT NULL,

PRIMARY KEY (ID_VENDEDOR, ID_PEDIDO)
)

CREATE TABLE VENDEDORES(
ID_VENDEDOR INT NOT NULL,
NOME_VENDEDOR VARCHAR(255) NOT NULL,

PRIMARY KEY (ID_VENDEDOR)
)

-- Especifica a chave estrangeira 

-- Relação estoque x livros
ALTER TABLE ESTOQUE ADD CONSTRAINT CE_ESTOQUE_LIVROS
FOREIGN KEY (ID_LIVRO)
REFERENCES LIVROS (ID_LIVRO)
ON DELETE NO ACTION 
ON UPDATE NO ACTION

-- Relação vendas x livros
ALTER TABLE VENDAS ADD CONSTRAINT CE_VENDAS_LIVROS
FOREIGN KEY (ID_LIVRO)
REFERENCES LIVROS (ID_LIVRO)
ON DELETE NO ACTION
ON UPDATE NO ACTION;

-- Relação vendedores x vendas
ALTER TABLE VENDAS ADD CONSTRAINT CE_VENDAS_VENDEDORES
FOREIGN KEY (ID_VENDEDOR)
REFERENCES VENDEDORES (ID_VENDEDOR)
ON DELETE NO ACTION
ON UPDATE NO ACTION;

-- Insere os dados

SET FOREIGN_KEY_CHECKS = 0;

INSERT INTO LIVROS VALUES (
1,
"Percy Jackson e o Ladrão de Raios",
"Rick Riordan",
"Intrínseca",
"Aventura",
34.65);

INSERT INTO LIVROS VALUES
(2,    'A Volta ao Mundo em 80 Dias',    'Júlio Verne',         'Principis',     'Aventura',    21.99),
(3,    'O Cortiço',                     'Aluísio de Azevedo',  'Panda Books',   'Romance',    47.8),
(4,    'Dom Casmurro',                     'Machado de Assis',    'Via Leitura',   'Romance',    19.90),
(5,    'Memórias Póstumas de Brás Cubas',    'Machado de Assis',    'Antofágica',    'Romance',    45),
(6,    'Quincas Borba',                 'Machado de Assis',    'L&PM Editores', 'Romance',    48.5),
(7,    'Ícaro',                             'Gabriel Pedrosa',     'Ateliê',          'Poesia',    36),
(8,    'Os Lusíadas',                     'Luís Vaz de Camões',  'Montecristo',   'Poesia',    18.79),
(9,    'Outros Jeitos de Usar a Boca',    'Rupi Kaur',          'Planeta',          'Poesia',    34.8);

INSERT INTO VENDEDORES 
VALUES
(1,'Paula Rabelo'),
(2,'Juliana Macedo'),
(3,'Roberto Barros'),
(4,'Barbara Jales');

INSERT INTO VENDAS 
VALUES 
(1, 3, 7, 1, '2020-11-02'),
(2, 4, 8, 2, '2020-11-02'),
(3, 4, 4, 3, '2020-11-02'),
(4, 1, 7, 1, '2020-11-03'),
(5, 1, 6, 3, '2020-11-03'),
(6, 1, 9, 2, '2020-11-04'),
(7, 4, 1, 3, '2020-11-04'),
(8, 1, 5, 2, '2020-11-05'),
(9, 1, 2, 1, '2020-11-05'),
(10, 3, 8, 2, '2020-11-11'),
(11, 1, 1, 4, '2020-11-11'),
(12, 2, 10, 10, '2020-11-11'),
(13, 1, 12, 5, '2020-11-18'),
(14, 2, 4, 1, '2020-11-25'),
(15, 3, 13, 2,'2021-01-05'),
(16, 4, 13, 1, '2021-01-05'),
(17, 4, 4, 3, '2021-01-06'),
(18, 2, 12, 2, '2021-01-06');

INSERT INTO ESTOQUE 
VALUES
(1,  7),
(2,  10),
(3,  2),
(8,  4),
(10, 5),
(11, 3),
(12, 3);

INSERT INTO LIVROS VALUES (
12,
"Diário de Anne Frank",
"Anne Frank",
"Pé da Letra",
"Biografia",
34.90);

-- Inserindo valores fora de ordem
INSERT INTO LIVROS 
(CATEGORIA, AUTORIA, NOME_LIVRO, EDITORA, ID_LIVRO, PREÇO)
VALUES
('Biografia' ,	'Malala Yousafzai', 'Eu sou Malala'       , 'Companhia das Letras', 11, 22.32),
('Biografia' ,	'Michelle Obama'  , 'Minha história'      , 'Objetiva'            ,	13,	57.90);

-- Consultando dados

-- Retorna todos os dados da tabela livros
SELECT * FROM livros;

-- Retorna dados da coluna id_livro da tabela livros com o nome "Código do livro"
SELECT ID_LIVRO AS "Código do livro" FROM LIVROS;

-- Retorna dados especificos com a categoria "BIOGRAFIA"
SELECT * FROM LIVROS
WHERE CATEGORIA = "BIOGRAFIA";


-- EXERCICIO 
-- 1. Uma tabela com os romances que custam menos de 48 reais.
SELECT * FROM LIVROS
WHERE CATEGORIA = "ROMANCE" AND PREÇO < 48;

-- 2. Poesias que não são nem de Luís Vaz de Camões nem de Gabriel Pedrosa.
SELECT * FROM LIVROS
WHERE CATEGORIA = "POESIA" AND NOT (AUTORIA = "Gabriel Pedrosa" OR AUTORIA = "Luís Vaz de Camões");

-- 3. Adicione 10% de desconto em todos os livros
SET SQL_SAFE_UPDATES = 0;

UPDATE LIVROS SET PREÇO = 0.9*PREÇO;

SET SQL_SAFE_UPDATES = 1;

-- 4. Delete o livro "Os Lusíadas" de código número 8

DELETE FROM LIVROS
WHERE ID_LIVRO = 8;

-- 5. Crie uma tabela mostrando quanto cada vendedor vendeu

SELECT VENDAS.ID_VENDEDOR, VENDEDORES.NOME_VENDEDOR, SUM(VENDAS.QTD_VENDIDA) AS "VENDAS POR VENDEDOR"
FROM VENDAS, VENDEDORES 
WHERE VENDAS.ID_VENDEDOR = VENDEDORES.ID_VENDEDOR
GROUP BY VENDAS.ID_VENDEDOR;

-- OU

SELECT VENDAS.ID_VENDEDOR, VENDEDORES.NOME_VENDEDOR, SUM(VENDAS.QTD_VENDIDA) AS "VENDAS POR VENDEDOR"
FROM VENDAS INNER JOIN VENDEDORES 
ON VENDAS.ID_VENDEDOR = VENDEDORES.ID_VENDEDOR
GROUP BY VENDAS.ID_VENDEDOR;


-- 6. Crie uma tabela mostrando a quantidade vendida de cada livro

SELECT LIVROS.NOME_LIVRO, SUM(VENDAS.QTD_VENDIDA) AS TOTAL_VENDIDA
FROM LIVROS, VENDAS
WHERE VENDAS.ID_LIVRO = LIVROS.ID_LIVRO
GROUP BY LIVROS.NOME_LIVRO;

-- OU

SELECT LIVROS.NOME_LIVRO, SUM(VENDAS.QTD_VENDIDA) AS TOTAL_VENDIDA
FROM LIVROS INNER JOIN VENDAS
ON VENDAS.ID_LIVRO = LIVROS.ID_LIVRO
GROUP BY LIVROS.NOME_LIVRO;

-- 7. Descobrir se todos os livros foram vendidos

SELECT LIVROS.NOME_LIVRO, VENDAS.QTD_VENDIDA
FROM LIVROS LEFT JOIN VENDAS
ON LIVROS.ID_LIVRO = VENDAS.ID_LIVRO
WHERE VENDAS.QTD_VENDIDA IS NULL;

