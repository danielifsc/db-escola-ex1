CREATE TABLE tbAlunos(
id INT AUTO_INCREMENT,
nome VARCHAR(45),
email VARCHAR(45),
data_nascimento DATE,

PRIMARY KEY(id)
);

INSERT into tbAlunos(nome, email, data_nascimento) VALUES
( 'Roberto Silveira Costa', 'robcosta2000@outlook.com', '2002-09-23'),
( 'Leandro Karservisc', 'karsevisc@gmail.com', '1988-07-21'),
( 'Toushiro Kawazaki', 'toushiroooo0@gmail.com', '2001-02-28'),
( 'Carlos Vieira Santiago Bragança de Melo', 'senhorBraganca.oficial@gmail.com', '2004-10-12'),
( 'Enzo lewandowvisky', 'levawndowsky.09@hotmail.com', '1997-02-15'),
( 'Waldisney Pinheiro dos Santos', 'waldisneySantos@gmail.com', '1999-07-01')
;



CREATE TABLE tbCursos(
id INT AUTO_INCREMENT,
nome_curso VARCHAR(45), 
carga_horaria INT,

PRIMARY KEY(id)
);

INSERT into tbCursos( nome_curso, carga_horaria) VALUES
('Análise e desenvolvimento de sistemas', 80),
('Oratória', 22),
('Especialização em Redes Neurais', 220)
;



CREATE TABLE tbMatriculas(
id INT AUTO_INCREMENT,
id_aluno INT,
id_curso INT,
data_matricula DATE,

PRIMARY KEY(id),
FOREIGN KEY(id_aluno) REFERENCES tbAlunos(id),
FOREIGN KEY(id_curso) REFERENCES tbCursos(id)

);

INSERT into tbMatriculas(id_aluno, id_curso, data_matricula) VALUES
(1, 1,'2025-09-23'),
(2, 2,'2025-08-23'),
(3, 3,'2025-08-22')
/*(2, 1,'2025-07-23'),
(3, 2,'2025-08-23'),
(3, 3,'2025-09-23'),
(4, 1,'2025-09-23'),
(4, 3,'2025-07-23'),
(5, 3,'2025-08-23'),
(6, 1,'2025-08-23')*/

;

/*3 cursos e 10 matriculas, 6 alunos