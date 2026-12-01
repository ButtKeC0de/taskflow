-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 01/12/2026 às 19:55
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
-- Banco de dados: `taskflow`
--

--
-- Despejando dados para a tabela `chamados`
--

INSERT INTO `chamados` (`id`, `codigo`, `titulo`, `modulo`, `resumo`, `descricao`, `esperado`, `obtido`, `severidade`, `prioridade`, `status`, `causa`, `correcao`, `arquivo`, `resultado`, `testes`, `criado_em`, `fechado_em`) VALUES
(1, 'TF-001', 'Erro ao cadastrar tarefa', 'Cadastro', 'O formulário retorna erro ao gravar.', 'Preencha os campos obrigatórios de uma nova tarefa e clique em Gravar.', 'A tarefa deve ser salva e aparecer na listagem.', 'O sistema retorna ao formulário sem cadastrar.', 'Alta', 'Alta', 'Aberto', NULL, NULL, NULL, NULL, NULL, '2026-12-01 17:41:08', NULL),
(2, 'TF-002', 'Filtro apresenta resultado incorreto', 'Listagem', 'O filtro não respeita o status selecionado.', 'Selecione Em andamento e clique em Filtrar. Compare os status exibidos.', 'Somente tarefas do status escolhido.', 'A listagem apresenta tarefas pendentes mesmo selecionando outro status.', 'Média', 'Média', 'Resolvido', 'variável só estava recebendo status pendente', 'filtrar o status selecionado pelo usuário retirando o padrão imposto de receber na filtragem somente o valor pendentes', 'tarefa/index.php', 'Correção validada', 'filtragem de tarefas finalizadas  e em andamento  e pode se observar que o filtro retornou a funcionar', '2026-12-01 17:41:08', '2026-12-01 15:27:06'),
(3, 'TF-003', 'Indicador de prioridade incorreto', 'Dashboard', 'A quantidade de tarefas prioritárias não corresponde aos registros.', 'Compare tarefas de prioridade Alta na listagem com o indicador do Dashboard.', 'Contar somente tarefas Alta.', 'O indicador inclui também tarefas Média.', 'Média', 'Média', 'Resolvido', 'a variavel $prioritarias estava recebendo tanto o numero de tarefas com a prioridade alta quanto de prioridade media consequentemente resultando na soma das duas', 'retirada da prioridade media do recebimento da variavel $prioritarias', 'index.php', 'Correção validada', 'troca de prioridades', '2026-12-01 17:41:08', '2026-12-01 15:19:41'),
(4, 'TF-004', 'Edição não atualiza o status', 'Edição', 'Após editar, o status permanece com valor anterior.', 'Edite uma tarefa, altere o status e grave. Reabra a tarefa.', 'Todos os campos alterados devem ser persistidos.', 'O status não é atualizado.', 'Alta', 'Alta', 'Aberto', NULL, NULL, NULL, NULL, NULL, '2026-12-01 17:41:08', NULL),
(5, 'TF-005', 'Contagem de concluídas incorreta', 'Dashboard', 'O Dashboard não contabiliza corretamente tarefas concluídas.', 'Altere uma tarefa para Concluída e confira o indicador.', 'A quantidade deve refletir a alteração.', 'A contagem permanece incorreta.', 'Alta', 'Alta', 'Resolvido', 'falta de padronização da variável responsável por guardar os valores de tarefas concluidas', 'troca do nome da  variável', 'tarefas/index.php e  taskflow.sql', 'Correção validada', 'criação de tarefas concluidas que nao alteravam o numero mostrado no dashboard', '2026-12-01 17:41:08', '2026-12-01 15:05:53'),
(6, 'TF-006', 'Exclusão sem confirmação', 'Exclusão', 'A tarefa é removida imediatamente ao clicar em Excluir.', 'Na listagem, clique em Excluir e observe se há confirmação.', 'Solicitar confirmação antes de excluir.', 'A tarefa é excluída diretamente.', 'Baixa', 'Baixa', 'Resolvido', 'falta de implementação da função que confirma a exclusao', 'inserção da função adequando ao codigo', 'tarefas.php', 'Correção validada', 'realizar a exclusão de uma das tarefas', '2026-12-01 17:41:08', '2026-12-01 15:44:44');

--
-- Despejando dados para a tabela `tarefas`
--

INSERT INTO `tarefas` (`id`, `titulo`, `descricao`, `responsavel`, `categoria`, `prazo`, `prioridade`, `status`, `criado_em`) VALUES
(2, 'Atualizar documentação', 'Revisar guia.', 'Rafael', 'Documentação', '2026-12-05', 'Baixa', 'Pendente', '2026-12-01 17:41:08'),
(4, 'Organizar categorias', 'Padronizar categorias.', 'Lucas', 'Organização', '2026-12-06', 'Baixa', 'Concluída', '2026-12-01 17:41:08'),
(5, 'Preparar relatório', 'Consolidar atividades.', 'Ana', 'Documentação', '2026-12-04', 'Alta', 'Pendente', '2026-12-01 17:41:08');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
