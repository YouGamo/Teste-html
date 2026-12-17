-- Base de dados académica: Gestão de Alunos
-- Compatível com MySQL 8.0.16 ou superior
CREATE DATABASE IF NOT EXISTS gestao_alunos
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE gestao_alunos;

DROP TABLE IF EXISTS alunos;

CREATE TABLE alunos (
    id_aluno INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    idade TINYINT UNSIGNED NOT NULL,
    sexo ENUM('M','F') NOT NULL,
    curso VARCHAR(100) NOT NULL,
    altura DECIMAL(3,2) NOT NULL,
    peso DECIMAL(5,2) NOT NULL,
    CONSTRAINT uq_alunos_nome UNIQUE (nome),
    CONSTRAINT chk_idade CHECK (idade BETWEEN 16 AND 100),
    CONSTRAINT chk_altura CHECK (altura BETWEEN 1.00 AND 2.50),
    CONSTRAINT chk_peso CHECK (peso BETWEEN 25.00 AND 300.00),
    CONSTRAINT chk_nome CHECK (CHAR_LENGTH(TRIM(nome)) >= 3),
    CONSTRAINT chk_curso CHECK (CHAR_LENGTH(TRIM(curso)) >= 3)
);

INSERT INTO alunos (nome, idade, sexo, curso, altura, peso) VALUES
('Ana Zunguze', 25, 'F', 'Engenharia Informática', 1.53, 59.50),
('Carlos Zunguze', 19, 'M', 'Engenharia Civil', 1.56, 71.00),
('Marta Zunguze', 26, 'F', 'Contabilidade', 1.59, 81.00),
('João Mucavele', 20, 'M', 'Gestão', 1.62, 49.50),
('Beatriz Nhantumbo', 27, 'F', 'Direito', 1.65, 61.00),
('Paulo Mondlane', 21, 'M', 'Arquitectura', 1.68, 71.00),
('Sofia Macuacua', 28, 'F', 'Engenharia Ambiental', 1.71, 82.50),
('David Cossa', 22, 'M', 'Engenharia Informática', 1.74, 51.00),
('Inês Mabunda', 29, 'F', 'Engenharia Civil', 1.77, 61.00),
('Mateus Chissano', 23, 'M', 'Contabilidade', 1.80, 72.50),
('Helena Matsinhe', 30, 'F', 'Gestão', 1.52, 84.00),
('Rui Tembe', 24, 'M', 'Direito', 1.55, 51.00),
('Lúcia Bila', 18, 'F', 'Arquitectura', 1.58, 62.50),
('António Magaia', 25, 'M', 'Engenharia Ambiental', 1.61, 74.00),
('Sara Jamisse', 19, 'F', 'Engenharia Informática', 1.64, 84.00),
('Miguel Muianga', 26, 'M', 'Engenharia Civil', 1.67, 52.50),
('Célia Sitoe', 20, 'F', 'Contabilidade', 1.70, 64.00),
('André Machel', 27, 'M', 'Gestão', 1.73, 74.00),
('Carolina Mucavele', 21, 'F', 'Direito', 1.76, 85.50),
('Tomás Nhantumbo', 28, 'M', 'Arquitectura', 1.79, 54.00),
('Daniela Macuacua', 22, 'F', 'Engenharia Ambiental', 1.51, 64.00),
('Fábio Cossa', 29, 'M', 'Engenharia Informática', 1.54, 75.50),
('Mónica Mabunda', 23, 'F', 'Engenharia Civil', 1.57, 87.00),
('Nelson Chissano', 30, 'M', 'Contabilidade', 1.60, 54.00),
('Patrícia Matsinhe', 24, 'F', 'Gestão', 1.63, 65.50),
('Edson Tembe', 18, 'M', 'Direito', 1.66, 77.00),
('Rosa Bila', 25, 'F', 'Arquitectura', 1.69, 87.00),
('Armando Magaia', 19, 'M', 'Engenharia Ambiental', 1.72, 55.50),
('Júlia Jamisse', 26, 'F', 'Engenharia Informática', 1.75, 67.00),
('Ricardo Muianga', 20, 'M', 'Engenharia Civil', 1.78, 77.00),
('Madalena Sitoe', 27, 'F', 'Contabilidade', 1.50, 88.50),
('Bruno Machel', 21, 'M', 'Gestão', 1.53, 57.00),
('Teresa Baloi', 28, 'F', 'Direito', 1.56, 67.00),
('Hélder Macaringue', 22, 'M', 'Arquitectura', 1.59, 78.50),
('Alice Massingue', 29, 'F', 'Engenharia Ambiental', 1.62, 90.00),
('Samuel Mucambe', 23, 'M', 'Engenharia Informática', 1.65, 57.00),
('Eva Nhampossa', 30, 'F', 'Engenharia Civil', 1.68, 68.50),
('Guilherme Cuamba', 24, 'M', 'Contabilidade', 1.71, 80.00),
('Natália Mucache', 18, 'F', 'Gestão', 1.74, 90.00),
('Leandro Sambo', 25, 'M', 'Direito', 1.77, 58.50),
('Catarina Langa', 19, 'F', 'Arquitectura', 1.80, 70.00),
('Jorge Mucavel', 26, 'M', 'Engenharia Ambiental', 1.52, 80.00),
('Filipa Matusse', 20, 'F', 'Engenharia Informática', 1.55, 48.50),
('Dário Chauque', 27, 'M', 'Engenharia Civil', 1.58, 60.00),
('Noémia Banze', 21, 'F', 'Contabilidade', 1.61, 70.00),
('Alexandre Mavume', 28, 'M', 'Gestão', 1.64, 81.50),
('Raquel Marrengula', 22, 'F', 'Direito', 1.67, 50.00),
('Emanuel Macuácua', 29, 'M', 'Arquitectura', 1.70, 60.00),
('Sílvia Cumbane', 23, 'F', 'Engenharia Ambiental', 1.73, 71.50),
('Óscar Nhabinde', 30, 'M', 'Engenharia Informática', 1.76, 83.00);

DELIMITER $$

CREATE FUNCTION calcular_imc(p_peso DECIMAL(5,2), p_altura DECIMAL(3,2))
RETURNS DECIMAL(5,2)
DETERMINISTIC
NO SQL
BEGIN
    IF p_peso <= 0 OR p_altura <= 0 THEN
        RETURN NULL;
    END IF;
    RETURN ROUND(p_peso / (p_altura * p_altura), 2);
END$$

CREATE PROCEDURE listar_alunos_por_curso(IN p_curso VARCHAR(100))
BEGIN
    SELECT id_aluno, nome, idade, sexo, curso, altura, peso,
           calcular_imc(peso, altura) AS imc
    FROM alunos
    WHERE curso = p_curso
    ORDER BY nome;
END$$

-- MySQL não implementa CREATE ASSERTION; este procedimento valida as regras globais.
CREATE PROCEDURE validar_regras_globais()
BEGIN
    IF (SELECT COUNT(*) FROM alunos) <> 50 THEN
        SIGNAL SQLSTATE '45000'
          SET MESSAGE_TEXT = 'A base de dados deve conter exactamente 50 alunos.';
    END IF;
    IF (SELECT COUNT(*) FROM alunos WHERE nome LIKE '%Zunguze%') < 3 THEN
        SIGNAL SQLSTATE '45000'
          SET MESSAGE_TEXT = 'A base de dados deve conter pelo menos 3 alunos com apelido Zunguze.';
    END IF;
END$$

DELIMITER ;

CALL validar_regras_globais();

-- Exemplos:
-- SELECT * FROM alunos;
-- SELECT nome, calcular_imc(peso, altura) AS imc FROM alunos;
-- CALL listar_alunos_por_curso('Engenharia Informática');
-- CALL validar_regras_globais();
