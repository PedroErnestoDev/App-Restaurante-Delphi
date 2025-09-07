-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 09-Maio-2025 às 00:29
-- Versão do servidor: 10.4.20-MariaDB
-- versão do PHP: 8.0.8

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `restaurante`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `categoria`
--

CREATE TABLE `categoria` (
  `ID_Categoria` int(11) NOT NULL,
  `Nome` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Extraindo dados da tabela `categoria`
--

INSERT INTO `categoria` (`ID_Categoria`, `Nome`) VALUES
(1, 'Doce'),
(2, 'Salgado'),
(3, 'Bebida'),
(4, 'Entrada'),
(5, 'Principal'),
(6, 'Salgadinho');

-- --------------------------------------------------------

--
-- Estrutura da tabela `itens_venda`
--

CREATE TABLE `itens_venda` (
  `id_itens_venda` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `valor` float NOT NULL,
  `ID_Produto` int(11) NOT NULL,
  `ID_venda` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Estrutura da tabela `pedido`
--

CREATE TABLE `pedido` (
  `ID_PEDIDO` int(11) NOT NULL,
  `NOME` varchar(30) DEFAULT NULL,
  `MESA` varchar(10) DEFAULT NULL,
  `DATA` datetime DEFAULT NULL,
  `ENTREGUE` varchar(1) DEFAULT NULL,
  `FORMA_PAGAMENTO` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Extraindo dados da tabela `pedido`
--

INSERT INTO `pedido` (`ID_PEDIDO`, `NOME`, `MESA`, `DATA`, `ENTREGUE`, `FORMA_PAGAMENTO`) VALUES
(1, 'Pedro', '12', '2025-04-29 20:44:17', 'N', 'Dinheiro'),
(2, 'ppp', '4', '2025-04-29 20:45:59', 'N', 'Pix');

-- --------------------------------------------------------

--
-- Estrutura da tabela `pedido_itens`
--

CREATE TABLE `pedido_itens` (
  `ID_PEDIDO_ITENS` int(11) NOT NULL,
  `ID_PEDIDO` int(11) NOT NULL,
  `ID_PRODUTO` int(11) NOT NULL,
  `QUANTIDADE` float DEFAULT NULL,
  `VL_UNITARIO` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Estrutura da tabela `produto`
--

CREATE TABLE `produto` (
  `ID_Produto` int(11) NOT NULL,
  `Nome` varchar(60) NOT NULL,
  `Valor` float NOT NULL,
  `Descricao` varchar(255) DEFAULT NULL,
  `ID_Categoria` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Extraindo dados da tabela `produto`
--

INSERT INTO `produto` (`ID_Produto`, `Nome`, `Valor`, `Descricao`, `ID_Categoria`) VALUES
(1, 'Coxinha', 5, '...', 6),
(2, 'cheetos', 10, '...', 6),
(3, 'Brigadeiro', 3.5, 'Chocolate', 1),
(4, 'Coca-Cola Lata 350ml', 2, 'Refrigerante Coca-Cola gelado, lata de 350ml.', 3),
(5, 'Guaraná Antártica 350ml', 2, 'Refrigerante Guaraná Antártica gelado, 350ml.', 3),
(6, 'Água Mineral 500ml', 1.5, 'Garrafa de água mineral sem gás.', 3),
(7, 'Suco de Laranja Natural', 3.5, 'Suco fresco de laranja, sem conservantes.', 3),
(8, 'Pastel de Carne', 4, 'Pastel frito recheado com carne moída temperada.', 2),
(9, 'Pastel de Queijo', 4, 'Pastel recheado com queijo mussarela derretido.', 2),
(10, 'Coxinha de Frango', 3.5, 'Salgado com frango desfiado e massa crocante.', 6),
(11, 'Empada de Frango', 3, 'Empada assada com recheio de frango cremoso.', 2),
(12, 'Sanduíche Natural', 5, 'Sanduíche frio com frango desfiado e vegetais.', 5),
(13, 'Bolo de Chocolate', 3, 'Fatia de bolo de chocolate com cobertura de brigadeiro.', 1),
(14, 'Torta de Limão', 3.5, 'Torta com recheio de limão e cobertura de merengue.', 1),
(15, 'Pudim de Leite', 3, 'Fatia de pudim de leite condensado com calda de caramelo.', 1),
(16, 'Bolo de Cenoura', 3.5, 'Fatia de bolo de cenoura com cobertura de chocolate.', 1),
(17, 'Brownie', 4, 'Brownie de chocolate meio amargo com pedaços de nozes.', 1),
(18, 'Mousse de Maracujá', 3.5, 'Sobremesa cremosa de maracujá com leite condensado.', 1),
(19, 'Romeu e Julieta', 3, 'Goiabada com queijo minas em porção individual.', 1),
(20, 'Torta de Morango', 4, 'Torta doce com creme e morangos frescos.', 1),
(21, 'Beijinho', 1, 'Docinho de coco coberto com açúcar cristal.', 1),
(22, 'Quindim', 2.5, 'Doce de gema e coco tradicional brasileiro.', 1),
(23, 'Canjica', 3.5, 'Doce de milho branco com leite condensado e canela.', 1),
(24, 'Esfiha de Carne', 4, 'Esfiha aberta recheada com carne moída e temperos.', 2),
(25, 'Risole de Presunto e Queijo', 3.5, 'Salgado empanado recheado.', 2),
(26, 'Kibe', 3, 'Kibe frito com recheio de carne e hortelã.', 2),
(27, 'Enroladinho de Salsicha', 4, 'Salsicha enrolada em massa crocante.', 2),
(28, 'Pastel de Frango com Catupiry', 4.5, 'Pastel recheado com frango desfiado e catupiry.', 2),
(29, 'Torta Salgada', 5, 'Torta recheada com legumes e frango.', 2),
(30, 'Mini Pizza', 3, 'Mini pizza de mussarela com orégano.', 2),
(31, 'Bolinha de Queijo', 2.5, 'Salgado frito com recheio de queijo cremoso.', 2),
(32, 'Refrigerante Pepsi 350ml', 2, 'Lata de refrigerante Pepsi tradicional.', 3),
(33, 'Fanta Laranja 350ml', 2, 'Lata de refrigerante sabor laranja.', 3),
(34, 'Água com Gás 500ml', 1.8, 'Garrafa de água gaseificada.', 3),
(35, 'Suco de Uva Integral', 4, 'Suco 100% uva, sem açúcar.', 3),
(36, 'Chá Mate Gelado', 3, 'Chá mate com limão gelado.', 3),
(37, 'Energético Red Bull 250ml', 6, 'Bebida energética tradicional.', 3),
(38, 'Leite com Chocolate', 3, 'Bebida láctea sabor chocolate.', 3),
(39, 'Smoothie de Frutas Vermelhas', 5, 'Batida cremosa de morango, amora e framboesa.', 3),
(40, 'Salada Verde', 4, 'Alface, rúcula, tomate e cenoura.', 4),
(41, 'Caldinho de Feijão', 3, 'Porção quente de caldo de feijão com bacon.', 4),
(42, 'Bruschetta', 3.5, 'Pão italiano com tomate, azeite e manjericão.', 4),
(43, 'Torradinhas com Patê', 4, 'Porção de torradas com patê caseiro.', 4),
(44, 'Mini Quiche de Alho Poró', 4, 'Torta salgada individual com alho poró.', 4),
(45, 'Strogonoff de Frango', 10, 'Strogonoff com arroz branco e batata palha.', 5),
(46, 'Lasanha à Bolonhesa', 12, 'Lasanha de carne moída com queijo.', 5),
(47, 'Feijoada Completa', 14, 'Feijão preto, carnes, arroz, farofa e couve.', 5),
(48, 'Escondidinho de Carne', 10, 'Purê de batata com recheio de carne seca.', 5),
(49, 'Yakissoba', 11, 'Macarrão oriental com legumes e carne.', 5),
(50, 'Frango Grelhado com Arroz e Salada', 9, 'Opção saudável e balanceada.', 5),
(51, 'Ruffles 55g', 4.5, 'Batata chips sabor original.', 6),
(52, 'Doritos 55g', 4.5, 'Nachos crocantes sabor queijo.', 6),
(53, 'Pipoca Doce', 3, 'Pipoca caramelizada embalada.', 6),
(54, 'Amendoim Salgado', 2.5, 'Salgadinho de amendoim torrado.', 6),
(55, 'Baconzitos', 2.5, 'Salgadinho sabor bacon.', 6),
(56, 'Cheetos Requeijão', 2.5, 'Salgadinho crocante com sabor de requeijão.', 6),
(57, 'Mini Torradas', 2, 'Torradas temperadas crocantes.', 6),
(58, 'Polvilho Assado', 1.5, 'Salgadinho leve feito de polvilho.', 6),
(59, 'Pavê de Chocolate', 4.5, 'Sobremesa em camadas com biscoito e creme de chocolate.', 1),
(60, 'Manjar de Coco', 4, 'Doce branco de coco com calda de ameixa.', 1),
(61, 'Brigadeiro Gourmet', 1.5, 'Brigadeiro feito com chocolate belga.', 1),
(62, 'Trufa de Morango', 2, 'Trufa recheada com creme de morango.', 1),
(63, 'Torta Alemã', 4.5, 'Torta com creme branco e cobertura de chocolate.', 1),
(64, 'Banoffee', 5, 'Torta de banana, doce de leite e chantilly.', 1),
(65, 'Cookie de Chocolate', 2.5, 'Biscoito grande com gotas de chocolate.', 1),
(66, 'Churros Recheado', 3, 'Churros com recheio de doce de leite.', 1),
(67, 'Rocambole de Goiabada', 3.5, 'Rocambole com recheio de goiabada e queijo.', 1),
(68, 'Gelatina Colorida', 2.5, 'Cubinhos de gelatina mista com creme de leite.', 1),
(69, 'Mini Hambúrguer', 5, 'Pão, carne, queijo e alface em tamanho reduzido.', 2),
(70, 'Croquete de Carne', 3, 'Salgado frito com carne moída temperada.', 2),
(71, 'Mini Kibe Recheado', 3.5, 'Kibe com recheio de catupiry.', 2),
(72, 'Tapioca com Queijo', 4, 'Tapioca recheada com queijo coalho.', 2),
(73, 'Panqueca de Frango', 5.5, 'Panqueca recheada com frango ao molho.', 2),
(74, 'Wrap de Atum', 6, 'Tortilha recheada com atum e salada.', 2),
(75, 'Salgadinho Integral', 3, 'Versão assada com farinha integral.', 2),
(76, 'Croissant de Presunto e Queijo', 5, 'Croissant recheado, assado.', 2),
(77, 'Pão de Queijo Recheado', 2.5, 'Mini pão de queijo com catupiry.', 2),
(78, 'Café Expresso', 2.5, 'Dose única de café encorpado.', 3),
(79, 'Cappuccino', 3.5, 'Café com leite vaporizado e espuma.', 3),
(80, 'Chocolate Quente', 4, 'Bebida quente feita com leite e chocolate.', 3),
(81, 'Smoothie de Manga', 4.5, 'Bebida batida com manga e iogurte.', 3),
(82, 'Água de Coco Natural', 3.5, 'Servida gelada direto no coco.', 3),
(83, 'Milkshake de Chocolate', 5.5, 'Sorvete batido com leite e cobertura.', 3),
(84, 'Suco Detox Verde', 4.5, 'Suco com couve, limão, maçã e gengibre.', 3),
(85, 'Refrigerante 600ml', 4, 'Pet de 600ml à escolha.', 3),
(86, 'Mate Leão 1L', 5, 'Chá gelado natural.', 3),
(87, 'Guacamole com Nachos', 6, 'Pasta de abacate com tortilhas de milho.', 4),
(88, 'Palitos de Mussarela', 6.5, 'Mussarela empanada e frita.', 4),
(89, 'Bolinho de Arroz', 3, 'Bolinho frito com arroz temperado.', 4),
(90, 'Vinagrete com Torradas', 3.5, 'Tomate, cebola, pimentão e azeite.', 4),
(91, 'Caldo Verde', 4, 'Sopa de batata com couve e linguiça.', 4),
(92, 'Anéis de Cebola', 4.5, 'Cebolas empanadas e fritas.', 4),
(93, 'Mix de Nuts', 5, 'Castanhas, amendoim, amêndoas torradas.', 4),
(94, 'Bife Acebolado com Arroz e Feijão', 12, 'Prato tradicional brasileiro.', 5),
(95, 'Moqueca de Peixe', 15, 'Peixe cozido com leite de coco e dendê.', 5),
(96, 'Panqueca de Carne com Salada', 11, 'Panqueca ao molho com folhas verdes.', 5),
(97, 'Tainha Assada com Farofa', 16, 'Peixe inteiro assado com guarnições.', 5),
(98, 'Omelete com Queijo e Tomate', 9, 'Omelete leve e nutritivo.', 5),
(99, 'Macarrão ao Alho e Óleo', 8, 'Espaguete com alho dourado.', 5),
(100, 'Escondidinho de Frango', 10, 'Purê de mandioca com recheio de frango.', 5),
(101, 'Estrogonofe de Carne', 12, 'Com arroz e batata palha.', 5),
(102, 'Torcida Sabor Calabresa', 2.5, 'Salgadinho crocante com sabor intenso.', 6),
(103, 'Pipoca Manteiga', 2, 'Pipoca salgada sabor manteiga.', 6),
(104, 'Ovinhos de Amendoim', 2.5, 'Amendoim com casquinha crocante.', 6),
(105, 'Mini Doritos Sabor Pimenta', 2.5, 'Versão picante do famoso salgadinho.', 6),
(106, 'Salgadinho Natural de Grão-de-Bico', 3, 'Assado, sem glúten.', 6),
(107, 'Biscoito de Polvilho Apimentado', 2, 'Versão apimentada crocante.', 6),
(108, 'Mini Salgadinho de Milho', 1.5, 'Sabor queijo e ervas.', 6);

-- --------------------------------------------------------

--
-- Estrutura da tabela `venda`
--

CREATE TABLE `venda` (
  `ID_venda` int(11) NOT NULL,
  `data` datetime NOT NULL,
  `numero_mesa` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Índices para tabelas despejadas
--

--
-- Índices para tabela `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`ID_Categoria`);

--
-- Índices para tabela `itens_venda`
--
ALTER TABLE `itens_venda`
  ADD PRIMARY KEY (`id_itens_venda`),
  ADD KEY `ID_Produto` (`ID_Produto`),
  ADD KEY `ID_venda` (`ID_venda`);

--
-- Índices para tabela `pedido`
--
ALTER TABLE `pedido`
  ADD PRIMARY KEY (`ID_PEDIDO`);

--
-- Índices para tabela `pedido_itens`
--
ALTER TABLE `pedido_itens`
  ADD PRIMARY KEY (`ID_PEDIDO_ITENS`),
  ADD KEY `ID_PEDIDO` (`ID_PEDIDO`),
  ADD KEY `ID_PRODUTO` (`ID_PRODUTO`);

--
-- Índices para tabela `produto`
--
ALTER TABLE `produto`
  ADD PRIMARY KEY (`ID_Produto`),
  ADD KEY `ID_Categoria` (`ID_Categoria`);

--
-- Índices para tabela `venda`
--
ALTER TABLE `venda`
  ADD PRIMARY KEY (`ID_venda`);

--
-- AUTO_INCREMENT de tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `categoria`
--
ALTER TABLE `categoria`
  MODIFY `ID_Categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `itens_venda`
--
ALTER TABLE `itens_venda`
  MODIFY `id_itens_venda` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `pedido`
--
ALTER TABLE `pedido`
  MODIFY `ID_PEDIDO` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `pedido_itens`
--
ALTER TABLE `pedido_itens`
  MODIFY `ID_PEDIDO_ITENS` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `produto`
--
ALTER TABLE `produto`
  MODIFY `ID_Produto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=109;

--
-- AUTO_INCREMENT de tabela `venda`
--
ALTER TABLE `venda`
  MODIFY `ID_venda` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restrições para despejos de tabelas
--

--
-- Limitadores para a tabela `itens_venda`
--
ALTER TABLE `itens_venda`
  ADD CONSTRAINT `itens_venda_ibfk_1` FOREIGN KEY (`ID_Produto`) REFERENCES `produto` (`ID_Produto`),
  ADD CONSTRAINT `itens_venda_ibfk_2` FOREIGN KEY (`ID_venda`) REFERENCES `venda` (`ID_venda`);

--
-- Limitadores para a tabela `pedido_itens`
--
ALTER TABLE `pedido_itens`
  ADD CONSTRAINT `pedido_itens_ibfk_1` FOREIGN KEY (`ID_PEDIDO`) REFERENCES `pedido` (`ID_PEDIDO`) ON DELETE CASCADE,
  ADD CONSTRAINT `pedido_itens_ibfk_2` FOREIGN KEY (`ID_PRODUTO`) REFERENCES `produto` (`ID_Produto`);

--
-- Limitadores para a tabela `produto`
--
ALTER TABLE `produto`
  ADD CONSTRAINT `produto_ibfk_1` FOREIGN KEY (`ID_Categoria`) REFERENCES `categoria` (`ID_Categoria`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
