-- OdontoManager - Projeto Fisico
-- Script 04: visoes de consulta
USE odontomanager;

CREATE OR REPLACE VIEW vw_situacao_financeira_atendimento AS
SELECT
    a.id_atendimento,
    a.id_paciente,
    p.nome_completo AS paciente,
    a.data_hora,
    a.valor_atendimento,
    COALESCE(SUM(pa.valor_aplicado), 0.00) AS total_pago,
    CASE
        WHEN a.valor_atendimento IS NULL THEN NULL
        ELSE GREATEST(a.valor_atendimento - COALESCE(SUM(pa.valor_aplicado), 0.00), 0.00)
    END AS saldo_pendente,
    CASE
        WHEN a.valor_atendimento IS NULL THEN NULL
        WHEN COALESCE(SUM(pa.valor_aplicado), 0.00) <= 0 THEN 'PENDENTE'
        WHEN COALESCE(SUM(pa.valor_aplicado), 0.00) < a.valor_atendimento THEN 'PARCIAL'
        ELSE 'PAGO'
    END AS situacao_financeira,
    a.data_prevista_pagamento
FROM atendimento a
JOIN paciente p ON p.id_paciente = a.id_paciente
LEFT JOIN pagamento_atendimento pa ON pa.id_atendimento = a.id_atendimento
GROUP BY a.id_atendimento, a.id_paciente, p.nome_completo, a.data_hora,
         a.valor_atendimento, a.data_prevista_pagamento;

CREATE OR REPLACE VIEW vw_historico_clinico_paciente AS
SELECT
    p.id_paciente,
    p.nome_completo AS paciente,
    a.id_atendimento,
    a.data_hora AS data_atendimento,
    rc.id_registro_clinico,
    rc.data_hora AS data_registro,
    pr.id_profissional,
    pr.nome_completo AS profissional,
    rc.origem_texto,
    rc.texto_final,
    rc.observacoes
FROM registro_clinico rc
JOIN atendimento a ON a.id_atendimento = rc.id_atendimento
JOIN paciente p ON p.id_paciente = a.id_paciente
JOIN profissional pr ON pr.id_profissional = rc.id_profissional;

CREATE OR REPLACE VIEW vw_resumo_financeiro_mensal AS
SELECT
    YEAR(data_movimentacao) AS ano,
    MONTH(data_movimentacao) AS mes,
    SUM(CASE WHEN tipo = 'ENTRADA' THEN valor ELSE 0 END) AS total_entradas,
    SUM(CASE WHEN tipo = 'SAIDA' THEN valor ELSE 0 END) AS total_saidas,
    SUM(CASE WHEN tipo = 'ENTRADA' THEN valor ELSE -valor END) AS saldo_periodo
FROM movimentacao_financeira
GROUP BY YEAR(data_movimentacao), MONTH(data_movimentacao);

CREATE OR REPLACE VIEW vw_historico_prescricoes AS
SELECT
    ps.id_prescricao,
    ps.id_paciente,
    p.nome_completo AS paciente,
    ps.data_emissao,
    ps.tipo_receita,
    ps.situacao,
    ps.motivo_indicacao,
    ps.id_prescricao_substituida,
    pr.nome_completo AS profissional_emissor,
    COUNT(ip.id_item_prescricao) AS quantidade_itens
FROM prescricao ps
JOIN paciente p ON p.id_paciente = ps.id_paciente
JOIN profissional pr ON pr.id_profissional = ps.id_profissional
LEFT JOIN item_prescricao ip ON ip.id_prescricao = ps.id_prescricao
GROUP BY ps.id_prescricao, ps.id_paciente, p.nome_completo, ps.data_emissao,
         ps.tipo_receita, ps.situacao, ps.motivo_indicacao,
         ps.id_prescricao_substituida, pr.nome_completo;

CREATE OR REPLACE VIEW vw_estoque_materiais AS
SELECT
    m.id_material,
    m.nome,
    m.categoria,
    m.quantidade_disponivel,
    m.data_validade,
    pe.nome AS fornecedor,
    CASE
        WHEN m.data_validade IS NULL THEN 'SEM_VALIDADE_INFORMADA'
        WHEN m.data_validade < CURRENT_DATE THEN 'VENCIDO'
        WHEN m.data_validade <= CURRENT_DATE + INTERVAL 30 DAY THEN 'PROXIMO_VENCIMENTO'
        ELSE 'REGULAR'
    END AS situacao_validade
FROM material m
LEFT JOIN parceiro_externo pe ON pe.id_parceiro = m.id_parceiro;
