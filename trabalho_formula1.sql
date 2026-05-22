-- criação e uso do database
CREATE DATABASE db_formula1;
USE db_formula1;
-- criação das tabelas
CREATE TABLE paises (
	codigo VARCHAR(3) NOT NULL PRIMARY KEY,
    nome VARCHAR(50) NOT NULL
);

CREATE TABLE equipes (
	sigla VARCHAR(4) NOT NULL PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    cod_pais VARCHAR(3) NOT NULL,
    FOREIGN KEY (cod_pais) REFERENCES paises(codigo)
);

CREATE TABLE corridas (
	sigla_gp VARCHAR(3) NOT NULL PRIMARY KEY, 
    nome_gp VARCHAR(60) NOT NULL,
    qtd_voltas INT NOT NULL,
	cod_pais VARCHAR(3) NOT NULL,
    FOREIGN KEY (cod_pais) REFERENCES paises(codigo)
);

CREATE TABLE pilotos(
	numero INT NOT NULL PRIMARY KEY,
    nome VARCHAR(200) NOT NULL,
	cod_pais VARCHAR(3) NOT NULL,
    sigla_equipe VARCHAR(4) NOT NULL,
    FOREIGN KEY (cod_pais) REFERENCES paises(codigo),
    FOREIGN KEY (sigla_equipe) REFERENCES equipes(sigla)
);

CREATE TABLE participantes(
	sigla_gp VARCHAR(3) NOT NULL,
    num_piloto INT NOT NULL,
    posicao_largada INT NOT NULL,
    PRIMARY KEY (sigla_gp, num_piloto),
    FOREIGN KEY (sigla_gp) REFERENCES corridas(sigla_gp),
    FOREIGN KEY (num_piloto) REFERENCES pilotos(numero)
);

-- inserção de dados nas tabelas:
-- Populando a tabela paises:
INSERT INTO paises (codigo,nome) 
VALUES 
('UK', 'Reino Unido'),
('ITA', 'Itália'),
('GER', 'Alemanha'),
('USA', 'Estados Unidos'),
('FRA', 'França'),
('AUT', 'Áustria'),
('SUI', 'Suíça'),
('NED', 'Países Baixos'),
('MON', 'Mônaco'),
('ESP', 'Espanha'),
('AUS', 'Austrália'),
('JPN', 'Japão'),
('CAN', 'Canadá'),
('THA', 'Tailândia'),
('DEN', 'Dinamarca');

INSERT INTO paises (codigo, nome) VALUES ('BR', 'Brasil');
INSERT INTO paises (codigo, nome) VALUES ('MEX', 'México');
INSERT INTO paises (codigo,nome) VALUES 
('FIN','Finlândia'), 
('ARG','Argentina'),
('NZL','Nova Zelândia');

-- populando a tabela equipes:
INSERT INTO equipes (sigla, nome, cod_pais) 
VALUES
('FER','Ferrari','ITA'),
('MER','Mercedes','UK'),
('RBR','Red Bull Racing','UK'),
('MCL','McLaren','UK'),
('AMR','Aston Martin','UK'),
('ALP','Alpine','FRA'),
('AUDI','Audi F1 Team','GER'),
('HAAS','Haas F1 Team','USA'),
('RBUB','RB F1 Team','ITA'),
('WIL','Williams','UK');

-- populando a tabela pilotos: 
INSERT INTO pilotos (numero, nome, cod_pais, sigla_equipe) 
VALUES 
(1, 'Max Verstappen', 'NED', 'MCL'),
(4, 'Lando Norris','UK','MCL'),
(44,'Lewis Hamilton','UK','FER'),
(16, 'Charles Leclerc', 'MON','FER'),
(63,'George Russel','UK','MER'),
(12, 'Kimi Antonelli','ITA','MER'),
(81,'Oscar Piastri','AUS','RBR'),
(30,'Liam Lawson','NZL','RBR'),
(14,'Fernando Alonso','ESP','AMR'),
(18,'Lance Stroll', 'CAN','AMR'),
(10,'Pierre Gasly','FRA','ALP'),
(61,'Jack Doohan','AUS','ALP'),
(31,'Esteban Ocon','FRA','HAAS'),
(87,'Oliver Bearman','UK','HAAS'),
(22,'Yuki Tsunoda','JPN','RBUB'),
(6,'Isack Hadjar','FRA','RBUB'),
(55,'Carlos Sainz','ESP','WIL'),
(43,'Franco Colapinto','ARG','WIL'),
(27,'Nico Hülkenberg','GER','AUDI'),
(5,'Gabriel Bortoleto','BR','AUDI');

-- populando a tabela de corridas:
INSERT INTO corridas (sigla_gp,nome_gp, qtd_voltas,cod_pais) 
VALUES 
('AUS', 'Grande Prêmio da Austrália', 58, 'AUS'),
('MON', 'Grande Prêmio de Mônaco', 78, 'MON'),
('SIL', 'Grande Prêmio da Grã-Bretanha', 52, 'UK'),
('INT', 'Grande Prêmio de São Paulo', 71, 'BR'),
('MNZ', 'Grande Prêmio da Itália', 53, 'ITA'),
('USA', 'Grande Prêmio dos Estados Unidos', 56, 'USA'),
('JPN', 'Grande Prêmio do Japão', 53, 'JPN'),
('ESP', 'Grande Prêmio da Espanha', 66, 'ESP'),
('CAN', 'Grande Prêmio do Canadá', 70, 'CAN'),
('NED', 'Grande Prêmio dos Países Baixos', 72, 'NED');

-- POPULANDO A TABELA DE PARTICIPANTES (APENAS UMA CORRIDA): 
INSERT INTO participantes (sigla_gp,num_piloto,posicao_largada) 
VALUES
('INT', 5, 1),
('INT', 1, 2),   
('INT', 44, 3), 
('INT', 16, 4),
('INT', 4, 5),
('INT', 63, 6), 
('INT', 81, 7),  
('INT', 55, 8),  
('INT', 14, 9),
('INT', 12, 10), 
('INT', 10, 11),
('INT', 30, 12),
('INT', 22, 13),
('INT', 27, 14), 
('INT', 43, 15), 
('INT', 31, 16), 
('INT', 18, 17), 
('INT', 61, 18), 
('INT', 87, 19), 
('INT', 6, 20);  

/*
resolvendo a query1: 
min: 5 pilotos BR, 3 italianos e 2 franceses

Olhando a tabela populada, temos apenas 1 piloto ita, 1 BR e 3 fra. Basta adicionar outros 4 br e 2 ita.
*/

-- inserindo pilotos BRs:
INSERT INTO pilotos (numero, nome, cod_pais, sigla_equipe)
VALUES
(28, 'Felipe Drugovich', 'BR', 'AMR'),
(51, 'Pietro Fittipaldi', 'BR', 'HAAS'),
(74, 'Enzo Fittipaldi', 'BR', 'MCL'),
(88, 'Caio Collet', 'BR', 'ALP');

-- INSERINDO PILOTOS ITA:
INSERT INTO pilotos (numero, nome, cod_pais, sigla_equipe)
VALUES
(99, 'Antonio Giovinazzi', 'ITA', 'FER'),
(50, 'Antonio Fuoco', 'ITA', 'FER'),
(71, 'Davide Rigon', 'ITA', 'FER');

/*
resolvendo a query 3:
Liste o nome dos países que começam com a letra B e terminam com a letra L.
*/

SELECT nome FROM paises WHERE nome LIKE 'B%L';

/*
resolvendo a query 4:
Liste o nome dos pilotos que são dos países BRASIL, ITÁLIA e FRANÇA
*/

SELECT nome,cod_pais FROM pilotos WHERE cod_pais IN ('BR','ITA','FRA');

/*
resolvendo a query 5:
Liste o nome dos pilotos.
*/

SELECT nome FROM pilotos;

/*
resolvendo a query 6:
Liste o nome dos gp e a quantidade de voltas (use ALIAS)
*/
SELECT nome_gp AS 'Grande Prêmio', qtd_voltas AS 'Total de Voltas'
FROM corridas;

/*
resolvendo a query 7:
Liste o nome dos pilotos e seus países.
*/

SELECT nome, cod_pais FROM pilotos;

-- a forma anterior mostra apenas o código do país
SELECT p.nome AS 'Piloto', c.nome AS 'País'
FROM pilotos p
INNER JOIN paises c ON p.cod_pais = c.codigo;

/*
resolvendo a query 8 e 9:
inserir o atributo salário na tabela piloto e popule o atributo salário:
*/

ALTER TABLE pilotos
ADD salario DECIMAL(10,2);

UPDATE pilotos SET salario = 2500000.00 WHERE numero = 1;
UPDATE pilotos SET salario = 2300000.00  WHERE numero = 44;
UPDATE pilotos SET salario = 500000.00  WHERE numero = 5;
UPDATE pilotos SET salario = 300000.00 WHERE numero = 16;
UPDATE pilotos SET salario = 300000.00 WHERE numero = 4; 
UPDATE pilotos SET salario = 1500000.00 WHERE numero = 63;
UPDATE pilotos SET salario = 600000.00 WHERE numero = 12;
UPDATE pilotos SET salario = 1200000.00 WHERE numero = 81;
UPDATE pilotos SET salario = 500000.00 WHERE numero = 30;
UPDATE pilotos SET salario = 2000000.00 WHERE numero = 14;
UPDATE pilotos SET salario = 900000.00 WHERE numero = 18;
UPDATE pilotos SET salario = 850000.00 WHERE numero = 10;
UPDATE pilotos SET salario = 400000.00 WHERE numero = 61;
UPDATE pilotos SET salario = 800000.00 WHERE numero = 31;
UPDATE pilotos SET salario = 450000.00 WHERE numero = 87;
UPDATE pilotos SET salario = 700000.00 WHERE numero = 22;
UPDATE pilotos SET salario = 350000.00 WHERE numero = 6;
UPDATE pilotos SET salario = 1100000.00 WHERE numero = 55;
UPDATE pilotos SET salario = 400000.00 WHERE numero = 43;
UPDATE pilotos SET salario = 950000.00 WHERE numero = 27;
UPDATE pilotos SET salario = 300000.00 WHERE numero = 28;
UPDATE pilotos SET salario = 250000.00 WHERE numero = 51;
UPDATE pilotos SET salario = 200000.00 WHERE numero = 74;
UPDATE pilotos SET salario = 180000.00 WHERE numero = 88;
UPDATE pilotos SET salario = 280000.00 WHERE numero = 99;
UPDATE pilotos SET salario = 220000.00 WHERE numero = 50;
UPDATE pilotos SET salario = 190000.00 WHERE numero = 71;
select * from pilotos;

/*
resolvendo a query 10:
Liste o nome dos pilotos cujos salários sejam entre 70 e 100 mil.
*/

SELECT nome, salario 
FROM pilotos
WHERE salario BETWEEN 70000.00 AND 100000.00;

-- não há nenhum salário nessa faixa, vou apenas mostrar com outra faixa salarial

SELECT nome,salario 
FROM pilotos
WHERE salario BETWEEN 200000.00 AND 500000.00;

/*
resolvendo a query 11:
Retorne para cada cod_pais, a média salarial dos empregados
*/

SELECT cod_pais, 
ROUND(AVG(salario),2) AS 'Média Salarial' 
FROM pilotos
GROUP BY cod_pais;

/*
resolvendo a query 12
Exibir todos os diferentes valores dos salários contidos na tabela pilotos ordenados em ordem
crescente de valor.
*/

SELECT DISTINCT salario
FROM pilotos 
ORDER BY salario ASC;

