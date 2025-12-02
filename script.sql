/*
  PROJETO: Sistema de Biblioteca LibriTech
  ATIVIDADE: Experiência Prática 4 - Implementação SQL
*/

-- 1. CRIAÇÃO DAS TABELAS (DDL)
CREATE TABLE AUTOR (
    ID_Autor INT PRIMARY KEY,
    Nome_Autor VARCHAR(100),
    Nacionalidade VARCHAR(50)
);

CREATE TABLE ALUNO (
    ID_Aluno INT PRIMARY KEY,
    Nome VARCHAR(100),
    Matricula VARCHAR(20),
    Email VARCHAR(100)
);

CREATE TABLE LIVRO (
    ID_Livro INT PRIMARY KEY,
    Titulo VARCHAR(150),
    ISBN VARCHAR(20),
    ID_Autor INT,
    FOREIGN KEY (ID_Autor) REFERENCES AUTOR(ID_Autor)
);

CREATE TABLE EMPRESTIMO (
    ID_Emprestimo INT PRIMARY KEY,
    Data_Retirada DATE,
    Data_Previsao DATE,
    ID_Aluno INT,
    ID_Livro INT,
    FOREIGN KEY (ID_Aluno) REFERENCES ALUNO(ID_Aluno),
    FOREIGN KEY (ID_Livro) REFERENCES LIVRO(ID_Livro)
);

-- 2. INSERÇÃO DE DADOS (INSERT)
INSERT INTO AUTOR (ID_Autor, Nome_Autor, Nacionalidade) VALUES
(1, 'J.K. Rowling', 'Britânica'),
(2, 'George R.R. Martin', 'Americano'),
(3, 'Machado de Assis', 'Brasileiro');

INSERT INTO ALUNO (ID_Aluno, Nome, Matricula, Email) VALUES
(1, 'João Silva', '2025001', 'joao@email.com'),
(2, 'Maria Oliveira', '2025002', 'maria@email.com'),
(3, 'Carlos Souza', '2025003', 'carlos@email.com');

INSERT INTO LIVRO (ID_Livro, Titulo, ISBN, ID_Autor) VALUES
(101, 'Harry Potter e a Pedra Filosofal', '978-01', 1),
(102, 'Game of Thrones', '978-02', 2),
(103, 'Dom Casmurro', '978-03', 3);

INSERT INTO EMPRESTIMO (ID_Emprestimo, Data_Retirada, Data_Previsao, ID_Aluno, ID_Livro) VALUES
(1001, '2025-11-01', '2025-11-15', 1, 101),
(1002, '2025-11-05', '2025-11-20', 2, 103),
(1003, '2025-11-10', '2025-11-25', 1, 102);

-- 3. CONSULTAS (SELECT)
-- Listar livros e seus autores
SELECT LIVRO.Titulo, AUTOR.Nome_Autor 
FROM LIVRO JOIN AUTOR ON LIVRO.ID_Autor = AUTOR.ID_Autor;

-- Ver empréstimos de um aluno específico
SELECT * FROM EMPRESTIMO WHERE ID_Aluno = 1;

-- 4. ATUALIZAÇÃO (UPDATE)
UPDATE ALUNO SET Email = 'novo.email@teste.com' WHERE ID_Aluno = 1;
UPDATE EMPRESTIMO SET Data_Previsao = '2025-12-01' WHERE ID_Emprestimo = 1001;
UPDATE LIVRO SET Titulo = 'Dom Casmurro - Edição Especial' WHERE ID_Livro = 103;

-- 5. DELEÇÃO (DELETE)
DELETE FROM EMPRESTIMO WHERE ID_Emprestimo = 1003;
DELETE FROM LIVRO WHERE ID_Livro = 102; -- Só apaga se não tiver empréstimo ativo
DELETE FROM AUTOR WHERE ID_Autor = 2;   -- Só apaga se não tiver livros dele