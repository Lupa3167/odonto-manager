-- OdontoManager - Projeto Fisico
-- Script 03: indices adicionais para consultas frequentes
USE odontomanager;

CREATE INDEX idx_paciente_nome ON paciente (nome_completo);
CREATE INDEX idx_tratamento_paciente_situacao ON tratamento (id_paciente, situacao);
CREATE INDEX idx_anamnese_paciente_data ON anamnese (id_paciente, data_registro);
CREATE INDEX idx_agendamento_data_situacao ON agendamento (data_hora, situacao);
CREATE INDEX idx_atendimento_paciente_data ON atendimento (id_paciente, data_hora);
CREATE INDEX idx_participacao_profissional_situacao ON participacao_profissional (id_profissional, situacao_repasse);
CREATE INDEX idx_proc_realizado_atendimento ON procedimento_realizado (id_atendimento);
CREATE INDEX idx_odontograma_paciente_dente_data ON registro_odontograma (id_paciente, numero_dente, data_hora_registro);
CREATE INDEX idx_registro_clinico_atendimento_data ON registro_clinico (id_atendimento, data_hora);
CREATE INDEX idx_anexo_paciente_data ON anexo_clinico (id_paciente, data_documento);
CREATE INDEX idx_prescricao_paciente_data ON prescricao (id_paciente, data_emissao);
CREATE INDEX idx_pagamento_data ON pagamento (data_pagamento);
CREATE INDEX idx_pagamento_atendimento_atendimento ON pagamento_atendimento (id_atendimento);
CREATE INDEX idx_movimentacao_data_tipo_categoria ON movimentacao_financeira (data_movimentacao, tipo, categoria);
CREATE INDEX idx_material_validade ON material (data_validade);
CREATE INDEX idx_utilizacao_material_material ON utilizacao_material (id_material);
CREATE INDEX idx_trabalho_paciente_situacao ON trabalho_laboratorial (id_paciente, situacao);
CREATE INDEX idx_carga_data ON carga_esterilizacao (data_hora);
CREATE INDEX idx_pacote_atendimento ON pacote_esterilizado (id_atendimento);
