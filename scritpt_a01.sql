-- Criação das tabelas
CREATE TABLE categorias (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(50) NOT NULL
);

CREATE TABLE produtos (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2),
    categoria_id INTEGER REFERENCES categorias(id)
);

-- Inserção de dados
INSERT INTO categorias (nome) VALUES 
('Eletrônicos'), ('Livros'), ('Casa'), ('Esportes'), ('Roupas');

INSERT INTO produtos (nome, preco, categoria_id) VALUES
('Notebook', 2500.00, 1),
('SQL Guide', 99.90, 2),
('Cafeteira', 199.90, 3),
('Bola de Futebol', 89.90, 4),
('Camiseta', 49.90, 5);

-- Consultas
SELECT * FROM produtos WHERE preco > 100;
SELECT * FROM produtos WHERE nome LIKE '%SQL%';
SELECT * FROM produtos WHERE categoria_id = 1;
SELECT * FROM produtos ORDER BY preco DESC;
SELECT p.nome, p.preco, c.nome as categoria 
    FROM produtos p JOIN categorias c ON p.categoria_id = c.id;
