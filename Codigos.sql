CREATE DATABASE SistemaEscolar;

CREATE TABLE Aluno (
    idAluno INT PRIMARY KEY,
    nome VARCHAR(45),
    matricula VARCHAR(45),
    dataNascimento DATE
);

CREATE TABLE Professor (
    idProfessor INT PRIMARY KEY,
    nome VARCHAR(45),
    especialidade VARCHAR(45),
    email VARCHAR(45)
);

CREATE TABLE Turma (
    idTurma INT PRIMARY KEY,
    codigoTurma VARCHAR(45),
    periodoLetivo INT,
    sala INT
);

CREATE TABLE Disciplina (
    idDisciplina INT PRIMARY KEY,
    nome VARCHAR(45),
    cargaHoraria INT,
    idProfessor INT,
    idTurma INT,
    
    FOREIGN KEY (idProfessor) REFERENCES Professor(idProfessor),
    FOREIGN KEY (idTurma) REFERENCES Turma(idTurma)
);

CREATE TABLE Matricula (
    idAluno INT,
    idDisciplina INT,
    nota FLOAT,
    frequencia INT,
    
    PRIMARY KEY (idAluno, idDisciplina),
    
    FOREIGN KEY (idAluno) REFERENCES Aluno(idAluno),
    FOREIGN KEY (idDisciplina) REFERENCES Disciplina(idDisciplina)
);

-- Consultas SQL

SELECT 
    D.nome AS nome_disciplina, 
    P.nome AS nome_professor, 
    A.nome AS nome_aluno
FROM 
    Matricula M
JOIN 
    Aluno A ON M.idAluno = A.idAluno
JOIN 
    Disciplina D ON M.idDisciplina = D.idDisciplina
JOIN 
    Professor P ON D.idProfessor = P.idProfessor
ORDER BY 
    D.nome, A.nome;

SELECT 
    D.nome AS nome_disciplina, 
    AVG(M.nota) AS media_notas, 
    COUNT(M.idAluno) AS total_alunos
FROM 
    Matricula M
JOIN 
    Disciplina D ON M.idDisciplina = D.idDisciplina
GROUP BY 
    D.nome;

SELECT 
    A.nome, 
    D.nome AS nome_disciplina, 
    M.nota
FROM 
    Matricula M
JOIN 
    Aluno A ON M.idAluno = A.idAluno
JOIN 
    Disciplina D ON M.idDisciplina = D.idDisciplina
WHERE 
    M.nota < 7.0;