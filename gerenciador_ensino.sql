-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 29/09/2025 às 07:38
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `gerenciador_ensino`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `cursos`
--

CREATE TABLE `cursos` (
  `id` int(11) NOT NULL,
  `codigo` varchar(30) NOT NULL,
  `nome` varchar(180) NOT NULL,
  `carga_horaria` int(11) NOT NULL,
  `descricao` text DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `cursos`
--

INSERT INTO `cursos` (`id`, `codigo`, `nome`, `carga_horaria`, `descricao`, `criado_em`) VALUES
(1, 'PY101', 'Python Basico', 40, 'Introducao ao Python', '2025-09-28 23:14:51'),
(10, 'BD201', 'Banco de dados', 30, 'Modelagem e SQL', '2025-09-28 23:25:01'),
(11, 'RD208', 'Redes de Computadores', 45, 'Protocolos e Conexao', '2025-09-28 23:27:07'),
(12, 'LDP401', 'Logica de Programacao', 20, 'Algoritmos e Raciocinio', '2025-09-28 23:27:36'),
(13, 'INPY99', 'Introducao ao Python', 30, 'Sintaxe e Inicio', '2025-09-28 23:29:00'),
(14, 'SC908', 'Gerenciamento de Projetos (Scrum)', 15, 'Metodologia Agil Eficaz', '2025-09-28 23:29:26');

-- --------------------------------------------------------

--
-- Estrutura para tabela `curso_professor`
--

CREATE TABLE `curso_professor` (
  `id` int(11) NOT NULL,
  `curso_id` int(11) NOT NULL,
  `professor_id` int(11) NOT NULL,
  `papel` varchar(80) DEFAULT 'instrutor',
  `atribuido_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `curso_professor`
--

INSERT INTO `curso_professor` (`id`, `curso_id`, `professor_id`, `papel`, `atribuido_em`) VALUES
(31, 1, 1, 'instrutor', '2025-09-29 01:21:03'),
(32, 10, 2, 'instrutor', '2025-09-29 01:21:03'),
(33, 11, 3, 'instrutor', '2025-09-29 01:21:03'),
(34, 12, 4, 'instrutor', '2025-09-29 01:21:03'),
(35, 13, 5, 'instrutor', '2025-09-29 01:21:03'),
(36, 14, 6, 'instrutor', '2025-09-29 01:21:03');

-- --------------------------------------------------------

--
-- Estrutura para tabela `matriculas`
--

CREATE TABLE `matriculas` (
  `id` int(11) NOT NULL,
  `aluno_id` int(11) NOT NULL,
  `curso_id` int(11) NOT NULL,
  `data_matricula` date NOT NULL,
  `status` enum('ativa','concluida','cancelada') NOT NULL DEFAULT 'ativa'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `matriculas`
--

INSERT INTO `matriculas` (`id`, `aluno_id`, `curso_id`, `data_matricula`, `status`) VALUES
(49, 73, 1, '2025-09-28', 'ativa'),
(50, 76, 11, '2025-09-28', 'ativa'),
(51, 74, 10, '2025-09-28', 'ativa'),
(52, 78, 12, '2025-09-28', 'ativa'),
(53, 77, 13, '2025-09-28', 'ativa'),
(54, 75, 14, '2025-09-28', 'ativa');

-- --------------------------------------------------------

--
-- Estrutura para tabela `notas`
--

CREATE TABLE `notas` (
  `id` int(11) NOT NULL,
  `aluno_id` int(11) NOT NULL,
  `curso_id` int(11) NOT NULL,
  `avaliacao` varchar(100) DEFAULT 'nota_final',
  `nota` decimal(5,2) DEFAULT NULL,
  `registrado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `notas`
--

INSERT INTO `notas` (`id`, `aluno_id`, `curso_id`, `avaliacao`, `nota`, `registrado_em`) VALUES
(7, 73, 1, 'nota_final', 8.50, '2025-09-29 01:21:03'),
(8, 76, 11, 'nota_final', 7.30, '2025-09-29 01:21:03'),
(9, 74, 10, 'nota_final', 9.00, '2025-09-29 01:21:03'),
(10, 78, 12, 'nota_final', 6.80, '2025-09-29 01:21:03'),
(11, 77, 13, 'nota_final', 6.80, '2025-09-29 01:21:03'),
(12, 75, 14, 'nota_final', 10.00, '2025-09-29 01:21:03');

-- --------------------------------------------------------

--
-- Estrutura para tabela `professores`
--

CREATE TABLE `professores` (
  `id` int(11) NOT NULL,
  `nome` varchar(120) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `especialidade` varchar(120) DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `professores`
--

INSERT INTO `professores` (`id`, `nome`, `email`, `especialidade`, `criado_em`) VALUES
(1, 'Fernando', 'fernando@teste.com', 'Introducao ao Python', '2025-09-28 23:08:45'),
(2, 'kaio', 'kaio@teste.com', 'Banco de Dados', '2025-09-28 23:09:11'),
(3, 'kaique', 'kaique@teste.com', 'Protocolos e Conexao', '2025-09-28 23:09:31'),
(4, 'jorge', 'jorge@teste.com', 'Algoritmos e Raciocinio', '2025-09-28 23:09:49'),
(5, 'thiago', 'thiago@teste.com', 'Sintaxe e Inicio', '2025-09-28 23:10:12'),
(6, 'pedro', 'pedro@teste.com', 'Metodologia Agil Eficaz', '2025-09-28 23:10:43');

-- --------------------------------------------------------

--
-- Estrutura para tabela `sistema_log`
--

CREATE TABLE `sistema_log` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `acao` varchar(200) DEFAULT NULL,
  `detalhe` text DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(120) NOT NULL,
  `email` varchar(150) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `tipo` enum('admin','aluno') NOT NULL DEFAULT 'aluno',
  `telefone` varchar(30) DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `nome`, `email`, `senha`, `tipo`, `telefone`, `criado_em`) VALUES
(72, 'Admin', 'administrador99@teste.com', 'scrypt:32768:8:1$pUSjXCAKy9WAsGAI$30f198a321e4725812859f8e1c35f8e66566f5df820c8358619f0d51a838f0080fe71a27ecf288e4de94190b0f807bb99eaf30db77886c9857f2faadcace9651', 'admin', NULL, '2025-09-29 01:21:02'),
(73, 'Vinicius', 'viniciusbaeta@teste.com', 'scrypt:32768:8:1$txV2v5BPEiRnHPiG$fb7aa6318def84ea29212f6c4d649e5808800e6402e75d307fb5982a6fcf920947a914d28195714e1c85f2b010eb6a68c63d388e240a65286ceed7f8e2dbfe4e', 'aluno', NULL, '2025-09-29 01:21:02'),
(74, 'Rafael', 'rafaelferraz@teste.com', 'scrypt:32768:8:1$zUft67DI1ipFOQdm$0b6edf8301505c60097752ae6cd3b3b719622e408fcb7b129ea1d67d4032fb8938f397ceb5342e1011f4d8cdb48e1baf1e1e999ded76e7da7ac2816f38203146', 'aluno', NULL, '2025-09-29 01:21:02'),
(75, 'Alexandre', 'pereira@teste.com', 'scrypt:32768:8:1$v00LvSQ7ePNt024z$40f3fdf02b832bdd8dd6d7494f2d069456bcf816945e9e81d2ba4d22b84c513563581ecf67f8f9dfa387408c203689100645ac3459c1d2864aa6f801d0ca0d86', 'aluno', NULL, '2025-09-29 01:21:03'),
(76, 'Felipe', 'fragoso@teste.com', 'scrypt:32768:8:1$b2milmcc4t9oMeGP$5a910e9e4679512cc1e05841a383eb0a7c56aee8c6df50aa18074b58f9fc763d4acd77ab966c4ccdb16f5818666d18e442703a0373fd510f2d2810e29cd3a14f', 'aluno', NULL, '2025-09-29 01:21:03'),
(77, 'Matheus', 'mthqds@teste.com', 'scrypt:32768:8:1$rcXmdhuUNS2FkNUb$82a4d261d2f53fb39c260462d374e6c1644d2a2c2c0fe7d1d354f2f023bac8911107b2b556f5fb262af2713f701d7f680a74deef55a74106c9b3205cbb95df95', 'aluno', NULL, '2025-09-29 01:21:03'),
(78, 'Gabriel', 'rogerio@teste.com', 'scrypt:32768:8:1$siBPPQoDRhRJT0r7$40d83518979c2061a48408f529623a6b04023a7a57f544a216e0843b7ccfbeff57a61caf3d093c608a5f6d4db0b415a19d175163495427eee04907c504769cd1', 'aluno', NULL, '2025-09-29 01:21:03'),
(95, 'JULIA ALBERTO', 'julia@teste.com', 'scrypt:32768:8:1$0ECP2wliJE7Mw9hF$424050b73e29adf5cd1110920a21bf6bc1463d51dd0b8a2e57b657b16a2ed1284b9c889aedbb98f0ff4b1f44d3d524fa848683b7a998e59b5100d8764b7269fe', 'aluno', NULL, '2025-09-29 05:04:29');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `cursos`
--
ALTER TABLE `cursos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Índices de tabela `curso_professor`
--
ALTER TABLE `curso_professor`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_curso_prof` (`curso_id`,`professor_id`),
  ADD KEY `fk_cp_prof` (`professor_id`);

--
-- Índices de tabela `matriculas`
--
ALTER TABLE `matriculas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_aluno_curso` (`aluno_id`,`curso_id`),
  ADD KEY `fk_mat_curso` (`curso_id`);

--
-- Índices de tabela `notas`
--
ALTER TABLE `notas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_avaliacao_por_aluno_curso` (`aluno_id`,`curso_id`,`avaliacao`),
  ADD KEY `fk_nota_curso` (`curso_id`);

--
-- Índices de tabela `professores`
--
ALTER TABLE `professores`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `sistema_log`
--
ALTER TABLE `sistema_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_log_user` (`usuario_id`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `cursos`
--
ALTER TABLE `cursos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=87;

--
-- AUTO_INCREMENT de tabela `curso_professor`
--
ALTER TABLE `curso_professor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT de tabela `matriculas`
--
ALTER TABLE `matriculas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT de tabela `notas`
--
ALTER TABLE `notas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de tabela `professores`
--
ALTER TABLE `professores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=80;

--
-- AUTO_INCREMENT de tabela `sistema_log`
--
ALTER TABLE `sistema_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=96;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `curso_professor`
--
ALTER TABLE `curso_professor`
  ADD CONSTRAINT `fk_cp_curso` FOREIGN KEY (`curso_id`) REFERENCES `cursos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_cp_prof` FOREIGN KEY (`professor_id`) REFERENCES `professores` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `matriculas`
--
ALTER TABLE `matriculas`
  ADD CONSTRAINT `fk_mat_aluno` FOREIGN KEY (`aluno_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_mat_curso` FOREIGN KEY (`curso_id`) REFERENCES `cursos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `notas`
--
ALTER TABLE `notas`
  ADD CONSTRAINT `fk_nota_aluno` FOREIGN KEY (`aluno_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_nota_curso` FOREIGN KEY (`curso_id`) REFERENCES `cursos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Restrições para tabelas `sistema_log`
--
ALTER TABLE `sistema_log`
  ADD CONSTRAINT `fk_log_user` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
