-- OdontoManager - massa de dados FICTICIA para validacao tecnica
-- Nao integra a entrega formal solicitada; usar apenas nos testes locais.
-- Pressupoe banco recem-criado pelos scripts 01 a 04.
USE odontomanager;

-- 1) Cadastros basicos
INSERT INTO paciente (nome_completo, cpf, data_nascimento, telefone, cidade_residencial, uf_residencial)
VALUES ('Paciente Exemplo A', '000.000.001-00', '1990-05-10', '(00) 90000-0001', 'Piracicaba', 'SP'),
       ('Paciente Exemplo B', '000.000.002-00', '1985-08-21', '(00) 90000-0002', 'Piracicaba', 'SP');

INSERT INTO responsavel (nome_completo, cpf, telefone)
VALUES ('Responsavel Exemplo', '000.000.003-00', '(00) 90000-0003');

INSERT INTO responsabilidade_paciente (id_paciente, id_responsavel, tipo_responsabilidade, observacao)
VALUES (2, 1, 'AMBAS', 'Vinculo ficticio para validacao tecnica.');

INSERT INTO profissional (nome_completo, cro, especialidade, contato)
VALUES ('Profissional Exemplo', 'CRO-SP 00000', 'Clinica Geral', '(00) 90000-0100');

INSERT INTO procedimento (nome, descricao)
VALUES ('Avaliacao', 'Avaliacao clinica odontologica'),
       ('Restauracao', 'Restauracao dentaria de exemplo');

INSERT INTO dente (numero_dente) VALUES
(11),(12),(13),(14),(15),(16),(17),(18),
(21),(22),(23),(24),(25),(26),(27),(28),
(31),(32),(33),(34),(35),(36),(37),(38),
(41),(42),(43),(44),(45),(46),(47),(48);

INSERT INTO parceiro_externo (tipo_parceiro, nome, contato)
VALUES ('FORNECEDOR', 'Fornecedor Ficticio', '(00) 90000-0200'),
       ('LABORATORIO', 'Laboratorio Ficticio', '(00) 90000-0300');

INSERT INTO modelo_texto_clinico (titulo, categoria, texto_base, ativo)
VALUES ('Modelo de restauracao', 'RESTAURACAO',
        'Modelo ficticio: procedimento realizado em [DENTE], material [MATERIAL], observacoes [OBS].', TRUE);

INSERT INTO modelo_prescricao (titulo, categoria, orientacoes_base, ativo)
VALUES ('Modelo pos-procedimento ficticio', 'POS_PROCEDIMENTO',
        'Modelo academico para validacao. Revisar todos os campos antes da emissao.', TRUE);

INSERT INTO item_modelo_prescricao
(id_modelo_prescricao, medicamento, concentracao_apresentacao, quantidade, via_administracao, dose, frequencia, duracao, instrucoes)
VALUES
(1, 'Medicamento Ficticio A', '500 mg', '6 unidades', 'ORAL', '1 unidade', 'A cada 8 horas', '2 dias', 'Exemplo sem validade clinica.');

-- 2) Tratamento, planejamento e atendimento
INSERT INTO tratamento (id_paciente, descricao, data_inicio, situacao)
VALUES (1, 'Tratamento restaurador de exemplo', CURRENT_DATE, 'EM_ANDAMENTO');

INSERT INTO anamnese (id_paciente, id_tratamento, data_registro, informacoes_saude, observacoes)
VALUES (1, 1, CURRENT_TIMESTAMP,
        'Informacoes de saude totalmente ficticias para teste do prototipo.',
        'Registro sem qualquer dado real de paciente.');

INSERT INTO plano_tratamento
(id_paciente, id_tratamento, data_elaboracao, situacao, alternativa_escolhida, tempo_estimado, valor_previsto, condicoes_pagamento, data_autorizacao, meio_autorizacao)
VALUES
(1, 1, CURRENT_DATE, 'AUTORIZADO', 'Restauracao de exemplo', '1 atendimento', 250.00,
 'Pagamento parcial permitido para teste.', CURRENT_TIMESTAMP, 'REGISTRO_FICTICIO');

INSERT INTO item_plano_tratamento
(id_plano, id_procedimento, sequencia, descricao_prevista, regiao_prevista, tecnica_prevista, material_previsto, valor_previsto_item)
VALUES
(1, 2, 1, 'Restauracao planejada ficticia', 'Dente 16', 'Tecnica ficticia', 'Material restaurador ficticio', 250.00);

INSERT INTO item_plano_tratamento_dente (id_item_plano, numero_dente)
VALUES (1, 16);

INSERT INTO agendamento (id_paciente, data_hora, duracao_prevista_minutos, situacao, observacao)
VALUES (1, CURRENT_TIMESTAMP, 60, 'CONFIRMADO', 'Agendamento ficticio para teste.');

INSERT INTO atendimento (id_paciente, id_agendamento, id_tratamento, data_hora, observacoes_clinicas, valor_atendimento, data_prevista_pagamento)
VALUES (1, 1, 1, CURRENT_TIMESTAMP, 'Atendimento ficticio para validacao tecnica.', 250.00, CURRENT_DATE + INTERVAL 15 DAY);

INSERT INTO participacao_profissional (id_atendimento, id_profissional, percentual_repasse, situacao_repasse)
VALUES (1, 1, 100.00, 'PENDENTE');

INSERT INTO procedimento_realizado
(id_atendimento, id_procedimento, descricao_realizada, regiao_clinica, anestesia, presenca_carie, valor_individual, observacoes_tecnicas)
VALUES
(1, 2, 'Restauracao ficticia executada para teste.', 'Dente 16', 'Anestesia ficticia', TRUE, 250.00, 'Sem valor clinico real.');

INSERT INTO procedimento_realizado_dente (id_procedimento_realizado, numero_dente)
VALUES (1, 16);

INSERT INTO registro_odontograma
(id_paciente, numero_dente, id_atendimento, data_hora_registro, condicao_clinica, observacao)
VALUES
(1, 16, 1, CURRENT_TIMESTAMP, 'Condicao ficticia para teste de historico.', 'Sem dado clinico real.');

INSERT INTO registro_clinico
(id_atendimento, id_profissional, id_modelo_texto, data_hora, origem_texto, texto_final, observacoes)
VALUES
(1, 1, 1, CURRENT_TIMESTAMP, 'MODELO',
 'Registro clinico ficticio gerado a partir de modelo e editado para teste do prototipo.',
 'Somente validacao academica.');

-- 3) Prescricoes ficticias e historico de substituicao
INSERT INTO prescricao
(id_paciente, id_profissional, id_atendimento, id_modelo_prescricao, data_emissao, motivo_indicacao, tipo_receita, situacao, orientacoes_gerais, data_alteracao_situacao, motivo_alteracao)
VALUES
(1, 1, 1, 1, CURRENT_TIMESTAMP - INTERVAL 1 HOUR,
 'Indicacao totalmente ficticia para testar o historico.', 'BRANCA_2_VIAS', 'SUBSTITUIDA',
 'Nao utilizar clinicamente.', CURRENT_TIMESTAMP, 'Substituida apenas para teste do prototipo.');

INSERT INTO item_prescricao
(id_prescricao, medicamento, concentracao_apresentacao, quantidade, via_administracao, dose, frequencia, duracao, instrucoes)
VALUES
(1, 'Medicamento Ficticio A', '500 mg', '6 unidades', 'ORAL', '1 unidade', 'A cada 8 horas', '2 dias', 'Exemplo sem validade clinica.');

INSERT INTO prescricao
(id_paciente, id_profissional, id_atendimento, id_modelo_prescricao, id_prescricao_substituida, data_emissao, motivo_indicacao, tipo_receita, situacao, orientacoes_gerais)
VALUES
(1, 1, 1, 1, 1, CURRENT_TIMESTAMP,
 'Nova versao ficticia para testar substituicao e rastreabilidade.', 'BRANCA_2_VIAS', 'EMITIDA',
 'Nao utilizar clinicamente.');

INSERT INTO item_prescricao
(id_prescricao, medicamento, concentracao_apresentacao, quantidade, via_administracao, dose, frequencia, duracao, instrucoes)
VALUES
(2, 'Medicamento Ficticio B', '250 mg', '4 unidades', 'ORAL', '1 unidade', 'A cada 12 horas', '2 dias', 'Exemplo sem validade clinica.'),
(2, 'Medicamento Ficticio C', '100 mg', '2 unidades', 'ORAL', '1 unidade', 'Uma vez ao dia', '2 dias', 'Segundo item ficticio.');

INSERT INTO anexo_clinico
(id_paciente, id_atendimento, id_prescricao, tipo, categoria, descricao, data_documento, local_arquivo, original_fisico)
VALUES
(1, 1, 2, 'RECEITA', 'PRESCRICAO', 'Documento ficticio associado a prescricao substituta.', CURRENT_DATE, 'teste/receita_ficticia.pdf', FALSE);

-- 4) Financeiro: pagamento parcial + movimento de entrada e despesa
INSERT INTO pagamento (id_paciente_pagador, data_pagamento, valor_recebido, forma_pagamento)
VALUES (1, CURRENT_TIMESTAMP, 100.00, 'PIX');

INSERT INTO pagamento_atendimento (id_pagamento, id_atendimento, valor_aplicado)
VALUES (1, 1, 100.00);

INSERT INTO movimentacao_financeira
(id_pagamento, data_movimentacao, tipo, categoria, descricao, valor, observacao)
VALUES
(1, CURRENT_TIMESTAMP, 'ENTRADA', 'ATENDIMENTO', 'Entrada ficticia vinculada ao pagamento parcial.', 100.00, 'Teste da view financeira.');

INSERT INTO movimentacao_financeira
(data_movimentacao, tipo, categoria, descricao, valor, arquivo_comprovante, observacao)
VALUES
(CURRENT_TIMESTAMP, 'SAIDA', 'MATERIAL', 'Despesa ficticia para teste.', 40.00, 'teste/comprovante_ficticio.pdf', 'Sem comprovante real.');

-- 5) Material, laboratorio e esterilizacao
INSERT INTO material
(id_parceiro, nome, categoria, quantidade_disponivel, data_validade, observacao)
VALUES
(1, 'Material Restaurador Ficticio', 'RESTAURADOR', 10.000, CURRENT_DATE + INTERVAL 60 DAY, 'Material de teste.');

INSERT INTO utilizacao_material
(id_procedimento_realizado, id_material, quantidade_utilizada, observacao)
VALUES
(1, 1, 1.000, 'Uso ficticio vinculado ao procedimento realizado.');

INSERT INTO trabalho_laboratorial
(id_paciente, id_parceiro, id_atendimento, descricao, situacao, data_solicitacao, data_envio, observacao)
VALUES
(1, 2, 1, 'Trabalho laboratorial ficticio', 'ENVIADO', CURRENT_DATE, CURRENT_DATE, 'Validacao de relacionamento com laboratorio.');

INSERT INTO carga_esterilizacao
(numero_lote, data_hora, equipamento, operador, resultado_monitoramento, tempo_minutos, temperatura_c, pressao)
VALUES
('LOTE-TESTE-001', CURRENT_TIMESTAMP, 'Autoclave Ficticia', 'Operador Exemplo', 'Resultado ficticio adequado para teste.', 30, 121.00, 1.100);

INSERT INTO pacote_esterilizado
(id_carga, id_atendimento, identificacao, data_esterilizacao, validade_esterilidade, responsavel_preparo, conteudo)
VALUES
(1, 1, 'PACOTE-TESTE-001', CURRENT_DATE, CURRENT_DATE + INTERVAL 7 DAY, 'Operador Exemplo', 'Conteudo ficticio para rastreabilidade academica.');
