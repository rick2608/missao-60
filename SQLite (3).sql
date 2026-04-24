  CREATE table produto (
  codigo varchar (6) PRIMARY key,
  nome_produto varchar (60) NOT NULL,
  descricao varchar (200) not null,
  quantidade int,
  preco_unitario float (4,2)
  );
  
   CREATE table endereco (
    cep char (8) primary key,
    rua varchar (50) not null,
    numero varchar (5) not null,
    cidade varchar (30) not null,
    bairro varchar (50) NOT NULL,
    codigo_endereco varchar (6) not null,
    estado varchar (50) not null
      
   );
  
   CREATE table cliente(
    cpf char (11),
    nome varchar (100) not null,
    rg char (8) ,
    fk_codigo_endereco varchar (6) not NULL,
    data_nascimento date,
      
    PRIMARY key (cpf)

   );
  
  CREATE TABLE compra (
    fk_cpf_cliente char (11) PRIMARY KEY,
    fk_codigo_produto varchar (6) primary key,
    data_hora_compra datetime,
    valor_total_compra float (4,2),
    
    FOREIGN key (fk_cpf_cliente) REFERENCES cliente (cpf),
    FOREIGN key (fk_codigo_disciplina) REFERENCES produto (codigo)
    );
    
    
    insert into produto (codigo, nome_produto, descricao, quantidade, preco_unitario)
    values ('235345' , 'macarrão' , 'macarrão água e oleo' , 7 , 5.39),
    ('235346', 'arroz', 'arroz branco tipo 1', 20, 6.50),
	('235347', 'feijão', 'feijão carioca', 15, 7.20),
	('235348', 'açúcar', 'açúcar refinado', 10, 4.30),
	('235349', 'sal', 'sal refinado', 25, 2.10),
	('235350', 'óleo', 'óleo de soja 900ml', 18, 8.90),
	('235351', 'café', 'café moído 500g', 12, 14.50),
	('235352', 'leite', 'leite integral 1L', 30, 5.80),
	('235353', 'manteiga', 'manteiga 200g', 9, 9.70),
	('235354', 'margarina', 'margarina 500g', 14, 6.20),
	('235355', 'pão', 'pão francês unidade', 50, 0.80),
	('235356', 'biscoito', 'biscoito recheado chocolate', 22, 3.50),
	('235357', 'refrigerante', 'refrigerante cola 2L', 16, 9.00),
	('235358', 'água', 'água mineral 1.5L', 40, 2.50),
	('235359', 'suco', 'suco de laranja 1L', 13, 7.80),
	('235360', 'detergente', 'detergente líquido 500ml', 28, 2.70),
	('235361', 'sabão', 'sabão em pó 1kg', 11, 12.40),
	('235362', 'shampoo', 'shampoo 350ml', 17, 13.90),
	('235363', 'condicionador', 'condicionador 350ml', 17, 13.90),
	('235364', 'papel higiênico', 'pacote com 4 rolos', 19, 6.80),
	('235365', 'esponja', 'esponja de limpeza', 35, 1.90);
    
    insert into endereco (cep, rua, numero, cidade, bairro, codigo_endereco, estado)
    values ('29106400' , 'tralalero tralala' , '470' ,'vila velha' , 'itaparica' , '323021' , 'espirito santo'),
    ('29106401', 'Rua das Flores', '101', 'Vila Velha', 'Itaparica', '323022', 'Espírito Santo'),
	('29106402', 'Avenida Brasil', '202', 'Vila Velha', 'Centro', '323023', 'Espírito Santo'),
	('29106403', 'Rua do Sol', '303', 'Vitória', 'Jardim da Penha', '323024', 'Espírito Santo'),
	('29106404', 'Rua das Palmeiras', '404', 'Serra', 'Laranjeiras', '323025', 'Espírito Santo'),
	('29106405', 'Avenida Central', '505', 'Cariacica', 'Campo Grande', '323026', 'Espírito Santo'),
	('29106406', 'Rua Bela Vista', '606', 'Viana', 'Centro', '323027', 'Espírito Santo'),
	('29106407', 'Rua do Comércio', '707', 'Serra', 'Jacaraípe', '323028', 'Espírito Santo'),
	('29106408', 'Rua Primavera', '808', 'Vitória', 'Praia do Canto', '323029', 'Espírito Santo'),
	('29106409', 'Rua das Acácias', '909', 'Vila Velha', 'Glória', '323030', 'Espírito Santo'),
	('29106410', 'Avenida Vitória', '110', 'Vitória', 'Centro', '323031', 'Espírito Santo'),
	('29106411', 'Rua Esperança', '120', 'Serra', 'Feu Rosa', '323032', 'Espírito Santo'),
	('29106412', 'Rua União', '130', 'Cariacica', 'Porto de Santana', '323033', 'Espírito Santo'),
	('29106413', 'Rua da Paz', '140', 'Viana', 'Marcílio de Noronha', '323034', 'Espírito Santo'),
	('29106414', 'Rua São João', '150', 'Serra', 'Novo Horizonte', '323035', 'Espírito Santo'),
	('29106415', 'Rua São Pedro', '160', 'Vitória', 'Maruípe', '323036', 'Espírito Santo'),
	('29106416', 'Rua São Paulo', '170', 'Vila Velha', 'Coqueiral de Itaparica', '323037', 'Espírito Santo'),
	('29106417', 'Rua Amazonas', '180', 'Cariacica', 'Itacibá', '323038', 'Espírito Santo'),
	('29106418', 'Rua Bahia', '190', 'Serra', 'Manguinhos', '323039', 'Espírito Santo'),
	('29106419', 'Rua Rio de Janeiro', '200', 'Vitória', 'Bento Ferreira', '323040', 'Espírito Santo'),
	('29106420', 'Rua Minas Gerais', '210', 'Vila Velha', 'Santa Mônica', '323041', 'Espírito Santo');
    
    insert into cliente (cpf, nome, rg, fk_codigo_endereco, data_nascimento)
    values ('12565756234', 'tung tung sahur' , '53463725' , '323021' , '1927-05-21'),
	('12565756235', 'Carlos Silva', '53463726', '323022', '1990-05-21'),
	('12565756236', 'Mariana Souza', '53463727', '323023', '1988-03-15'),
	('12565756237', 'João Pereira', '53463728', '323024', '1995-07-10'),
	('12565756238', 'Ana Oliveira', '53463729', '323025', '2000-01-25'),
	('12565756239', 'Lucas Santos', '53463730', '323026', '1992-09-18'),
	('12565756240', 'Fernanda Lima', '53463731', '323027', '1998-12-05'),
	('12565756241', 'Bruno Costa', '53463732', '323028', '1985-06-30'),
	('12565756242', 'Juliana Alves', '53463733', '323029', '1993-11-11'),
	('12565756243', 'Rafael Rocha', '53463734', '323030', '1997-04-02'),
	('12565756244', 'Patrícia Gomes', '53463735', '323031', '1989-08-14'),
	('12565756245', 'Eduardo Martins', '53463736', '323032', '1991-02-20'),
	('12565756246', 'Camila Ribeiro', '53463737', '323033', '1996-10-09'),
	('12565756247', 'Diego Fernandes', '53463738', '323034', '1987-07-27'),
	('12565756248', 'Aline Barbosa', '53463739', '323035', '1994-01-17'),
	('12565756249', 'Gustavo Carvalho', '53463740', '323036', '1999-03-22'),
	('12565756250', 'Larissa Mendes', '53463741', '323037', '2001-06-13'),
	('12565756251', 'Felipe Araújo', '53463742', '323038', '1990-09-09'),
	('12565756252', 'Bianca Teixeira', '53463743', '323039', '1998-12-30'),
	('12565756253', 'Rodrigo Lopes', '53463744', '323040', '1986-05-05'),
	('12565756254', 'Natália Castro', '53463745', '323041', '1993-08-28');
    
    insert into compra (fk_cpf_cliente, fk_codigo_produto, data_hora_compra, valor_total_compra)
    values ('12565756234' , '235346' , '1950-02-26 9:00:56', 6.50),
	('12565756235', '235347', '2024-03-01 10:15:30', 7.20),
	('12565756236', '235348', '2024-03-02 14:20:10', 4.30),
	('12565756237', '235349', '2024-03-03 16:45:00', 2.10),
	('12565756238', '235350', '2024-03-04 11:30:25', 8.90),
	('12565756239', '235351', '2024-03-05 09:10:05', 14.50),
	('12565756240', '235352', '2024-03-06 13:55:40', 5.80),
	('12565756241', '235353', '2024-03-07 18:25:15', 9.70),
	('12565756242', '235354', '2024-03-08 20:40:50', 6.20),
	('12565756243', '235355', '2024-03-09 08:05:35', 0.80),
	('12565756244', '235356', '2024-03-10 12:15:45', 3.50),
	('12565756245', '235357', '2024-03-11 17:35:20', 9.00),
	('12565756246', '235358', '2024-03-12 19:50:55', 2.50),
	('12565756247', '235359', '2024-03-13 21:10:10', 7.80),
	('12565756248', '235360', '2024-03-14 07:45:00', 2.70),
	('12565756249', '235361', '2024-03-15 10:20:30', 12.40),
	('12565756250', '235362', '2024-03-16 15:55:05', 13.90),
	('12565756251', '235363', '2024-03-17 18:00:00', 13.90),
	('12565756252', '235364', '2024-03-18 11:11:11', 6.80),
	('12565756253', '235365', '2024-03-19 22:22:22', 1.90);