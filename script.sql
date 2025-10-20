-- Este script cria um banco de dados simples para uma livraria,
-- contendo tabelas para produtos e pedidos.

-- Tabela: Produtos
-- Armazena informações sobre os livros disponíveis na loja.
CREATE TABLE Produtos (
    id_produto INT PRIMARY KEY AUTO_INCREMENT,  -- Identificador único para cada produto
    titulo VARCHAR(255) NOT NULL,              -- Título do livro
    autor VARCHAR(255) NOT NULL,               -- Autor do livro
    preco DECIMAL(10, 2) NOT NULL,             -- Preço do livro
    estoque INT NOT NULL                       -- Quantidade em estoque
);

-- Tabela: Pedidos
-- Armazena informações sobre os pedidos feitos pelos clientes.
-- Relaciona-se com a tabela Produtos através da chave estrangeira id_produto.
CREATE TABLE Pedidos (
    id_pedido INT PRIMARY KEY AUTO_INCREMENT, -- Identificador único para cada pedido
    id_produto INT,                           -- Chave estrangeira que referencia o produto
    quantidade INT NOT NULL,                  -- Quantidade de livros no pedido
    data_pedido DATE NOT NULL,                -- Data em que o pedido foi feito
    FOREIGN KEY (id_produto) REFERENCES Produtos(id_produto) -- Define o relacionamento
);

-- Inserindo 3 registros na tabela Produtos
INSERT INTO Produtos (titulo, autor, preco, estoque) VALUES
('O Senhor dos Anéis: A Sociedade do Anel', 'J.R.R. Tolkien', 59.90, 50),
('Dom Casmurro', 'Machado de Assis', 29.90, 100),
('1984', 'George Orwell', 45.50, 75);

-- Inserindo 3 registros na tabela Pedidos
INSERT INTO Pedidos (id_produto, quantidade, data_pedido) VALUES
(1, 2, '2025-10-20'), -- Pedido de 2 unidades de "O Senhor dos Anéis"
(3, 1, '2025-10-19'), -- Pedido de 1 unidade de "1984"
(2, 5, '2025-10-21'); -- Pedido de 5 unidades de "Dom Casmurro"
