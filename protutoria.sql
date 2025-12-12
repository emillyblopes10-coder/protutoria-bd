
CREATE DATABASE IF NOT EXISTS protutoria;
USE protutoria;

CREATE TABLE IF NOT EXISTS professores (
  id INT NOT NULL,
  matricula VARCHAR(20) NOT NULL,
  nome VARCHAR(100) NOT NULL,
  disciplina VARCHAR(50) NOT NULL,
  PRIMARY KEY (id)
);

-- Inserindo no mínimo 5 valores 
INSERT INTO professores (id, matricula, nome, disciplina)
VALUES 
    (1, 'MAT-001', 'Roberto Soares', 'Matemática'),
    (2, 'POR-002', 'João Silva', 'Língua Portuguesa'),
    (3, 'FIS-003', 'Marcos Andrade', 'Física'),
    (4, 'QUI-004', 'Antonio Lopes', 'Química'),
    (5, 'BIO-005', 'Fernanda Torres', 'Biologia')
ON DUPLICATE KEY UPDATE
  matricula = VALUES(matricula),
  nome = VALUES(nome),
  disciplina = VALUES(disciplina);

-- Listar os registros
SELECT * FROM professores;


