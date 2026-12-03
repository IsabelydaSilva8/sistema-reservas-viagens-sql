

CREATE TABLE usuarios (
    id INT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    data_nascimento DATE NOT NULL,
    pais VARCHAR(255) NOT NULL,
    estado VARCHAR(255) NOT NULL,
    cidade VARCHAR(255) NOT NULL,
    bairro VARCHAR(255) NOT NULL,
    rua VARCHAR(255) NOT NULL,
    numero VARCHAR(255) NOT NULL
);

CREATE TABLE destino (
    id INT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL UNIQUE,
    descricao VARCHAR(255) NOT NULL 
);

CREATE TABLE reservas (
    id INT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_destino INT NOT NULL,
    data DATE,
    status VARCHAR(255) DEFAULT 'pendente',
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id),
    FOREIGN KEY (id_destino) REFERENCES destino(id)
);


INSERT INTO usuarios (id, nome, email, data_nascimento, pais, estado, cidade, bairro, rua, numero) VALUES
(1, 'Ana Silva', 'ana.silva@email.com', '1992-05-14', 'Brasil', 'MG', 'Varginha', 'Centro', 'Rua Presidente Antônio Carlos', '120'),
(2, 'Carlos Oliveira', 'carlos.oli@email.com', '1988-11-23', 'Brasil', 'SP', 'São Paulo', 'Pinheiros', 'Rua dos Pinheiros', '450'),
(3, 'Mariana Costa', 'mariana.costa@email.com', '1995-02-10', 'Brasil', 'RJ', 'Rio de Janeiro', 'Copacabana', 'Avenida Atlântica', '1500'),
(4, 'Lucas Pereira', 'lucas.p@email.com', '2000-08-30', 'Brasil', 'MG', 'Belo Horizonte', 'Savassi', 'Rua Pernambuco', '890'),
(5, 'Fernanda Lima', 'fernanda.lima@email.com', '1990-01-19', 'Brasil', 'PR', 'Curitiba', 'Batel', 'Avenida do Batel', '310'),
(6, 'Rafael Souza', 'rafael.souza@email.com', '1985-07-04', 'Brasil', 'BA', 'Salvador', 'Barra', 'Avenida Oceânica', '77'),
(7, 'Juliana Santos', 'juliana.s@email.com', '1998-12-12', 'Brasil', 'SC', 'Florianópolis', 'Centro', 'Rua Felipe Schmidt', '512');

INSERT INTO destino (id, nome, descricao) VALUES
(1, 'Praia do Rosa', 'Praias paradisíacas e trilhas em Santa Catarina'),
(2, 'Ouro Preto', 'Cidade histórica com arquitetura colonial em Minas Gerais'),
(3, 'Fernando de Noronha', 'Arquipélago com águas cristalinas e mergulho'),
(4, 'Gramado', 'Clima europeu, gastronomia e parques na Serra Gaúcha'),
(5, 'Bonito', 'Ecoturismo, flutuação em rios transparentes e grutas'),
(6, 'Chapada Diamantina', 'Cachoeiras, cânions e trilhas na Bahia');

INSERT INTO reservas (id, id_usuario, id_destino, data, status) VALUES
(1, 1, 2, '2026-07-15', 'confirmada'),
(2, 2, 3, '2026-08-20', 'pendente'),
(3, 3, 1, '2026-12-10', 'confirmada'),
(4, 1, 4, '2026-11-05', 'cancelada'),
(5, 4, 5, '2026-09-12', 'confirmada'),
(6, 5, 6, '2026-10-01', 'pendente'),
(7, 2, 1, '2026-12-28', 'confirmada');


SELECT * FROM usuarios;

SELECT * 
FROM reservas 
INNER JOIN usuarios ON reservas.id_usuario = usuarios.id;

SELECT * 
FROM reservas 
INNER JOIN usuarios ON reservas.id_usuario = usuarios.id
WHERE id_usuario = 4;

SELECT * 
FROM reservas 
INNER JOIN usuarios ON reservas.id_usuario = usuarios.id
WHERE reservas.status = 'confirmada';



