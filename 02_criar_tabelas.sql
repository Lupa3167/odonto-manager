-- OdontoManager - Projeto Fisico
-- Script 02: criacao das tabelas, chaves e restricoes
USE odontomanager;

CREATE TABLE paciente (
  id_paciente INT UNSIGNED AUTO_INCREMENT NOT NULL,
  nome_completo VARCHAR(150) NOT NULL,
  cpf VARCHAR(14) NULL,
  rg VARCHAR(20) NULL,
  data_nascimento DATE NULL,
  nacionalidade VARCHAR(80) NULL,
  estado_civil VARCHAR(30) NULL,
  profissao VARCHAR(100) NULL,
  telefone VARCHAR(30) NULL,
  logradouro_residencial VARCHAR(150) NULL,
  numero_residencial VARCHAR(20) NULL,
  complemento_residencial VARCHAR(80) NULL,
  bairro_residencial VARCHAR(80) NULL,
  cidade_residencial VARCHAR(80) NULL,
  uf_residencial CHAR(2) NULL,
  cep_residencial VARCHAR(9) NULL,
  logradouro_comercial VARCHAR(150) NULL,
  numero_comercial VARCHAR(20) NULL,
  complemento_comercial VARCHAR(80) NULL,
  bairro_comercial VARCHAR(80) NULL,
  cidade_comercial VARCHAR(80) NULL,
  uf_comercial CHAR(2) NULL,
  cep_comercial VARCHAR(9) NULL,
  origem_indicacao VARCHAR(150) NULL,
  PRIMARY KEY (id_paciente),
  CONSTRAINT uq_paciente_cpf UNIQUE (cpf)
) ENGINE=InnoDB;

CREATE TABLE responsavel (
  id_responsavel INT UNSIGNED AUTO_INCREMENT NOT NULL,
  nome_completo VARCHAR(150) NOT NULL,
  cpf VARCHAR(14) NULL,
  telefone VARCHAR(30) NULL,
  PRIMARY KEY (id_responsavel),
  CONSTRAINT uq_responsavel_cpf UNIQUE (cpf)
) ENGINE=InnoDB;

CREATE TABLE profissional (
  id_profissional INT UNSIGNED AUTO_INCREMENT NOT NULL,
  nome_completo VARCHAR(150) NOT NULL,
  cro VARCHAR(30) NULL,
  especialidade VARCHAR(100) NULL,
  contato VARCHAR(100) NULL,
  PRIMARY KEY (id_profissional),
  CONSTRAINT uq_profissional_cro UNIQUE (cro)
) ENGINE=InnoDB;

CREATE TABLE procedimento (
  id_procedimento INT UNSIGNED AUTO_INCREMENT NOT NULL,
  nome VARCHAR(120) NOT NULL,
  descricao TEXT NULL,
  PRIMARY KEY (id_procedimento),
  CONSTRAINT uq_procedimento_nome UNIQUE (nome)
) ENGINE=InnoDB;

CREATE TABLE dente (
  numero_dente TINYINT UNSIGNED NOT NULL,
  PRIMARY KEY (numero_dente)
) ENGINE=InnoDB;

CREATE TABLE parceiro_externo (
  id_parceiro INT UNSIGNED AUTO_INCREMENT NOT NULL,
  tipo_parceiro VARCHAR(30) NOT NULL,
  nome VARCHAR(150) NOT NULL,
  contato VARCHAR(120) NULL,
  observacao TEXT NULL,
  PRIMARY KEY (id_parceiro)
) ENGINE=InnoDB;

CREATE TABLE modelo_texto_clinico (
  id_modelo_texto INT UNSIGNED AUTO_INCREMENT NOT NULL,
  titulo VARCHAR(150) NOT NULL,
  categoria VARCHAR(80) NULL,
  texto_base TEXT NOT NULL,
  ativo BOOLEAN NOT NULL DEFAULT TRUE,
  PRIMARY KEY (id_modelo_texto)
) ENGINE=InnoDB;

CREATE TABLE modelo_prescricao (
  id_modelo_prescricao INT UNSIGNED AUTO_INCREMENT NOT NULL,
  titulo VARCHAR(150) NOT NULL,
  categoria VARCHAR(80) NULL,
  orientacoes_base TEXT NULL,
  ativo BOOLEAN NOT NULL DEFAULT TRUE,
  PRIMARY KEY (id_modelo_prescricao)
) ENGINE=InnoDB;

CREATE TABLE usuario (
  id_usuario INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_profissional INT UNSIGNED NULL,
  login VARCHAR(80) NOT NULL,
  senha_hash VARCHAR(255) NOT NULL,
  perfil VARCHAR(50) NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'ATIVO',
  data_criacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  data_desativacao DATETIME NULL,
  PRIMARY KEY (id_usuario),
  CONSTRAINT uq_usuario_id_profissional UNIQUE (id_profissional),
  CONSTRAINT uq_usuario_login UNIQUE (login),
  CONSTRAINT fk_usuario_id_profissional FOREIGN KEY (id_profissional) REFERENCES profissional (id_profissional),
  CONSTRAINT ck_usuario_1 CHECK (status IN ('ATIVO','INATIVO'))
) ENGINE=InnoDB;

CREATE TABLE responsabilidade_paciente (
  id_responsabilidade INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_paciente INT UNSIGNED NOT NULL,
  id_responsavel INT UNSIGNED NOT NULL,
  tipo_responsabilidade VARCHAR(20) NOT NULL,
  observacao TEXT NULL,
  PRIMARY KEY (id_responsabilidade),
  CONSTRAINT uq_responsabilidade_pacient_1 UNIQUE (id_paciente, id_responsavel, tipo_responsabilidade),
  CONSTRAINT fk_responsabilidade_paciente_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
  CONSTRAINT fk_responsabilidade_paciente_id_responsavel FOREIGN KEY (id_responsavel) REFERENCES responsavel (id_responsavel),
  CONSTRAINT ck_responsabilidade_paciente_1 CHECK (tipo_responsabilidade IN ('LEGAL','FINANCEIRA','AMBAS'))
) ENGINE=InnoDB;

CREATE TABLE tratamento (
  id_tratamento INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_paciente INT UNSIGNED NOT NULL,
  descricao VARCHAR(255) NOT NULL,
  data_inicio DATE NULL,
  data_termino DATE NULL,
  data_interrupcao DATE NULL,
  situacao VARCHAR(40) NOT NULL,
  observacoes TEXT NULL,
  PRIMARY KEY (id_tratamento),
  CONSTRAINT fk_tratamento_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
  CONSTRAINT ck_tratamento_1 CHECK (data_termino IS NULL OR data_inicio IS NULL OR data_termino >= data_inicio),
  CONSTRAINT ck_tratamento_2 CHECK (data_interrupcao IS NULL OR data_inicio IS NULL OR data_interrupcao >= data_inicio)
) ENGINE=InnoDB;

CREATE TABLE anamnese (
  id_anamnese INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_paciente INT UNSIGNED NOT NULL,
  id_tratamento INT UNSIGNED NULL,
  data_registro DATETIME NOT NULL,
  informacoes_saude TEXT NOT NULL,
  observacoes TEXT NULL,
  PRIMARY KEY (id_anamnese),
  CONSTRAINT fk_anamnese_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
  CONSTRAINT fk_anamnese_id_tratamento FOREIGN KEY (id_tratamento) REFERENCES tratamento (id_tratamento)
) ENGINE=InnoDB;

CREATE TABLE plano_tratamento (
  id_plano INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_paciente INT UNSIGNED NOT NULL,
  id_tratamento INT UNSIGNED NULL,
  data_elaboracao DATE NOT NULL,
  situacao VARCHAR(40) NOT NULL,
  alternativa_escolhida VARCHAR(150) NULL,
  tempo_estimado VARCHAR(100) NULL,
  valor_previsto DECIMAL(10,2) NULL,
  condicoes_pagamento TEXT NULL,
  data_autorizacao DATETIME NULL,
  meio_autorizacao VARCHAR(80) NULL,
  PRIMARY KEY (id_plano),
  CONSTRAINT uq_plano_tratamento_id_tratamento UNIQUE (id_tratamento),
  CONSTRAINT fk_plano_tratamento_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
  CONSTRAINT fk_plano_tratamento_id_tratamento FOREIGN KEY (id_tratamento) REFERENCES tratamento (id_tratamento),
  CONSTRAINT ck_plano_tratamento_1 CHECK (valor_previsto IS NULL OR valor_previsto >= 0)
) ENGINE=InnoDB;

CREATE TABLE item_plano_tratamento (
  id_item_plano INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_plano INT UNSIGNED NOT NULL,
  id_procedimento INT UNSIGNED NOT NULL,
  sequencia SMALLINT UNSIGNED NULL,
  alternativa VARCHAR(150) NULL,
  descricao_prevista TEXT NULL,
  regiao_prevista VARCHAR(150) NULL,
  tecnica_prevista VARCHAR(255) NULL,
  material_previsto VARCHAR(255) NULL,
  valor_previsto_item DECIMAL(10,2) NULL,
  PRIMARY KEY (id_item_plano),
  CONSTRAINT fk_item_plano_tratamento_id_plano FOREIGN KEY (id_plano) REFERENCES plano_tratamento (id_plano),
  CONSTRAINT fk_item_plano_tratamento_id_procedimento FOREIGN KEY (id_procedimento) REFERENCES procedimento (id_procedimento),
  CONSTRAINT ck_item_plano_tratamento_1 CHECK (valor_previsto_item IS NULL OR valor_previsto_item >= 0)
) ENGINE=InnoDB;

CREATE TABLE item_plano_tratamento_dente (
  id_item_plano INT UNSIGNED NOT NULL,
  numero_dente TINYINT UNSIGNED NOT NULL,
  PRIMARY KEY (id_item_plano, numero_dente),
  CONSTRAINT fk_item_plano_tratamento_dente_id_item_plano FOREIGN KEY (id_item_plano) REFERENCES item_plano_tratamento (id_item_plano),
  CONSTRAINT fk_item_plano_tratamento_dente_numero_dente FOREIGN KEY (numero_dente) REFERENCES dente (numero_dente)
) ENGINE=InnoDB;

CREATE TABLE agendamento (
  id_agendamento INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_paciente INT UNSIGNED NOT NULL,
  data_hora DATETIME NOT NULL,
  duracao_prevista_minutos SMALLINT UNSIGNED NOT NULL,
  situacao VARCHAR(30) NOT NULL,
  data_hora_anterior DATETIME NULL,
  observacao TEXT NULL,
  PRIMARY KEY (id_agendamento),
  CONSTRAINT fk_agendamento_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
  CONSTRAINT ck_agendamento_1 CHECK (duracao_prevista_minutos > 0)
) ENGINE=InnoDB;

CREATE TABLE atendimento (
  id_atendimento INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_paciente INT UNSIGNED NOT NULL,
  id_agendamento INT UNSIGNED NULL,
  id_tratamento INT UNSIGNED NULL,
  data_hora DATETIME NOT NULL,
  observacoes_clinicas TEXT NULL,
  valor_atendimento DECIMAL(10,2) NULL,
  data_prevista_pagamento DATE NULL,
  PRIMARY KEY (id_atendimento),
  CONSTRAINT uq_atendimento_id_agendamento UNIQUE (id_agendamento),
  CONSTRAINT fk_atendimento_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
  CONSTRAINT fk_atendimento_id_agendamento FOREIGN KEY (id_agendamento) REFERENCES agendamento (id_agendamento),
  CONSTRAINT fk_atendimento_id_tratamento FOREIGN KEY (id_tratamento) REFERENCES tratamento (id_tratamento),
  CONSTRAINT ck_atendimento_1 CHECK (valor_atendimento IS NULL OR valor_atendimento >= 0)
) ENGINE=InnoDB;

CREATE TABLE participacao_profissional (
  id_participacao INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_atendimento INT UNSIGNED NOT NULL,
  id_profissional INT UNSIGNED NOT NULL,
  percentual_repasse DECIMAL(5,2) NULL,
  valor_repasse DECIMAL(10,2) NULL,
  situacao_repasse VARCHAR(30) NULL,
  data_repasse DATE NULL,
  observacao TEXT NULL,
  PRIMARY KEY (id_participacao),
  CONSTRAINT uq_participacao_profissional_id_atendimento_id_profissional UNIQUE (id_atendimento, id_profissional),
  CONSTRAINT fk_participacao_profissional_id_atendimento FOREIGN KEY (id_atendimento) REFERENCES atendimento (id_atendimento),
  CONSTRAINT fk_participacao_profissional_id_profissional FOREIGN KEY (id_profissional) REFERENCES profissional (id_profissional),
  CONSTRAINT ck_participacao_profissional_1 CHECK (percentual_repasse IS NULL OR (percentual_repasse >= 0 AND percentual_repasse <= 100)),
  CONSTRAINT ck_participacao_profissional_2 CHECK (valor_repasse IS NULL OR valor_repasse >= 0)
) ENGINE=InnoDB;

CREATE TABLE procedimento_realizado (
  id_procedimento_realizado INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_atendimento INT UNSIGNED NOT NULL,
  id_procedimento INT UNSIGNED NOT NULL,
  descricao_realizada TEXT NULL,
  regiao_clinica VARCHAR(150) NULL,
  anestesia VARCHAR(150) NULL,
  tipo_cavidade VARCHAR(100) NULL,
  profundidade_extensao VARCHAR(150) NULL,
  sensibilidade VARCHAR(150) NULL,
  presenca_carie BOOLEAN NULL,
  info_mordida TEXT NULL,
  valor_individual DECIMAL(10,2) NULL,
  observacoes_tecnicas TEXT NULL,
  PRIMARY KEY (id_procedimento_realizado),
  CONSTRAINT fk_procedimento_realizado_id_atendimento FOREIGN KEY (id_atendimento) REFERENCES atendimento (id_atendimento),
  CONSTRAINT fk_procedimento_realizado_id_procedimento FOREIGN KEY (id_procedimento) REFERENCES procedimento (id_procedimento),
  CONSTRAINT ck_procedimento_realizado_1 CHECK (valor_individual IS NULL OR valor_individual >= 0)
) ENGINE=InnoDB;

CREATE TABLE procedimento_realizado_dente (
  id_procedimento_realizado INT UNSIGNED NOT NULL,
  numero_dente TINYINT UNSIGNED NOT NULL,
  PRIMARY KEY (id_procedimento_realizado, numero_dente),
  CONSTRAINT fk_procedimento_realizado_dente_id_procedimento_realizado FOREIGN KEY (id_procedimento_realizado) REFERENCES procedimento_realizado (id_procedimento_realizado),
  CONSTRAINT fk_procedimento_realizado_dente_numero_dente FOREIGN KEY (numero_dente) REFERENCES dente (numero_dente)
) ENGINE=InnoDB;

CREATE TABLE registro_odontograma (
  id_registro_odontograma INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_paciente INT UNSIGNED NOT NULL,
  numero_dente TINYINT UNSIGNED NOT NULL,
  id_atendimento INT UNSIGNED NULL,
  data_hora_registro DATETIME NOT NULL,
  condicao_clinica TEXT NOT NULL,
  observacao TEXT NULL,
  PRIMARY KEY (id_registro_odontograma),
  CONSTRAINT fk_registro_odontograma_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
  CONSTRAINT fk_registro_odontograma_numero_dente FOREIGN KEY (numero_dente) REFERENCES dente (numero_dente),
  CONSTRAINT fk_registro_odontograma_id_atendimento FOREIGN KEY (id_atendimento) REFERENCES atendimento (id_atendimento)
) ENGINE=InnoDB;

CREATE TABLE registro_clinico (
  id_registro_clinico INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_atendimento INT UNSIGNED NOT NULL,
  id_profissional INT UNSIGNED NOT NULL,
  id_modelo_texto INT UNSIGNED NULL,
  data_hora DATETIME NOT NULL,
  origem_texto VARCHAR(20) NOT NULL,
  texto_final MEDIUMTEXT NOT NULL,
  observacoes TEXT NULL,
  PRIMARY KEY (id_registro_clinico),
  CONSTRAINT fk_registro_clinico_id_atendimento FOREIGN KEY (id_atendimento) REFERENCES atendimento (id_atendimento),
  CONSTRAINT fk_registro_clinico_id_profissional FOREIGN KEY (id_profissional) REFERENCES profissional (id_profissional),
  CONSTRAINT fk_registro_clinico_id_modelo_texto FOREIGN KEY (id_modelo_texto) REFERENCES modelo_texto_clinico (id_modelo_texto),
  CONSTRAINT ck_registro_clinico_1 CHECK (origem_texto IN ('LIVRE','MODELO')),
  CONSTRAINT ck_registro_clinico_2 CHECK (origem_texto = 'LIVRE' OR id_modelo_texto IS NOT NULL)
) ENGINE=InnoDB;

CREATE TABLE item_modelo_prescricao (
  id_item_modelo INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_modelo_prescricao INT UNSIGNED NOT NULL,
  medicamento VARCHAR(180) NOT NULL,
  concentracao_apresentacao VARCHAR(150) NULL,
  quantidade VARCHAR(100) NULL,
  via_administracao VARCHAR(80) NULL,
  dose VARCHAR(100) NULL,
  frequencia VARCHAR(100) NULL,
  duracao VARCHAR(100) NULL,
  instrucoes TEXT NULL,
  PRIMARY KEY (id_item_modelo),
  CONSTRAINT fk_item_modelo_prescricao_id_modelo_prescricao FOREIGN KEY (id_modelo_prescricao) REFERENCES modelo_prescricao (id_modelo_prescricao)
) ENGINE=InnoDB;

CREATE TABLE prescricao (
  id_prescricao INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_paciente INT UNSIGNED NOT NULL,
  id_profissional INT UNSIGNED NOT NULL,
  id_atendimento INT UNSIGNED NULL,
  id_modelo_prescricao INT UNSIGNED NULL,
  id_prescricao_substituida INT UNSIGNED NULL,
  data_emissao DATETIME NOT NULL,
  motivo_indicacao TEXT NOT NULL,
  tipo_receita VARCHAR(80) NOT NULL,
  situacao VARCHAR(30) NOT NULL DEFAULT 'EMITIDA',
  orientacoes_gerais TEXT NULL,
  data_alteracao_situacao DATETIME NULL,
  motivo_alteracao TEXT NULL,
  PRIMARY KEY (id_prescricao),
  CONSTRAINT uq_prescricao_id_prescricao_substituida UNIQUE (id_prescricao_substituida),
  CONSTRAINT fk_prescricao_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
  CONSTRAINT fk_prescricao_id_profissional FOREIGN KEY (id_profissional) REFERENCES profissional (id_profissional),
  CONSTRAINT fk_prescricao_id_atendimento FOREIGN KEY (id_atendimento) REFERENCES atendimento (id_atendimento),
  CONSTRAINT fk_prescricao_id_modelo_prescricao FOREIGN KEY (id_modelo_prescricao) REFERENCES modelo_prescricao (id_modelo_prescricao),
  CONSTRAINT fk_prescricao_id_prescricao_substituida FOREIGN KEY (id_prescricao_substituida) REFERENCES prescricao (id_prescricao),
  CONSTRAINT ck_prescricao_1 CHECK (situacao IN ('EMITIDA','SUBSTITUIDA','CANCELADA'))
) ENGINE=InnoDB;

CREATE TABLE item_prescricao (
  id_item_prescricao INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_prescricao INT UNSIGNED NOT NULL,
  medicamento VARCHAR(180) NOT NULL,
  concentracao_apresentacao VARCHAR(150) NULL,
  quantidade VARCHAR(100) NULL,
  via_administracao VARCHAR(80) NULL,
  dose VARCHAR(100) NULL,
  frequencia VARCHAR(100) NULL,
  duracao VARCHAR(100) NULL,
  instrucoes TEXT NULL,
  PRIMARY KEY (id_item_prescricao),
  CONSTRAINT fk_item_prescricao_id_prescricao FOREIGN KEY (id_prescricao) REFERENCES prescricao (id_prescricao)
) ENGINE=InnoDB;

CREATE TABLE anexo_clinico (
  id_anexo INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_paciente INT UNSIGNED NOT NULL,
  id_atendimento INT UNSIGNED NULL,
  id_prescricao INT UNSIGNED NULL,
  tipo VARCHAR(80) NOT NULL,
  categoria VARCHAR(100) NULL,
  descricao TEXT NULL,
  data_documento DATE NULL,
  local_arquivo VARCHAR(500) NULL,
  original_fisico BOOLEAN NOT NULL DEFAULT FALSE,
  PRIMARY KEY (id_anexo),
  CONSTRAINT uq_anexo_clinico_id_prescricao UNIQUE (id_prescricao),
  CONSTRAINT fk_anexo_clinico_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
  CONSTRAINT fk_anexo_clinico_id_atendimento FOREIGN KEY (id_atendimento) REFERENCES atendimento (id_atendimento),
  CONSTRAINT fk_anexo_clinico_id_prescricao FOREIGN KEY (id_prescricao) REFERENCES prescricao (id_prescricao)
) ENGINE=InnoDB;

CREATE TABLE pagamento (
  id_pagamento INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_paciente_pagador INT UNSIGNED NULL,
  id_responsavel_pagador INT UNSIGNED NULL,
  data_pagamento DATETIME NOT NULL,
  valor_recebido DECIMAL(10,2) NOT NULL,
  forma_pagamento VARCHAR(40) NOT NULL,
  numero_parcelas SMALLINT UNSIGNED NULL,
  desconto DECIMAL(10,2) NULL,
  tipo_desconto VARCHAR(12) NULL,
  acrescimo DECIMAL(10,2) NULL,
  tipo_acrescimo VARCHAR(12) NULL,
  PRIMARY KEY (id_pagamento),
  CONSTRAINT fk_pagamento_id_paciente_pagador FOREIGN KEY (id_paciente_pagador) REFERENCES paciente (id_paciente),
  CONSTRAINT fk_pagamento_id_responsavel_pagador FOREIGN KEY (id_responsavel_pagador) REFERENCES responsavel (id_responsavel),
  CONSTRAINT ck_pagamento_1 CHECK ((id_paciente_pagador IS NOT NULL AND id_responsavel_pagador IS NULL) OR (id_paciente_pagador IS NULL AND id_responsavel_pagador IS NOT NULL)),
  CONSTRAINT ck_pagamento_2 CHECK (valor_recebido > 0),
  CONSTRAINT ck_pagamento_3 CHECK (numero_parcelas IS NULL OR numero_parcelas > 0),
  CONSTRAINT ck_pagamento_4 CHECK ((desconto IS NULL AND tipo_desconto IS NULL) OR (desconto >= 0 AND tipo_desconto IN ('VALOR','PERCENTUAL') AND (tipo_desconto <> 'PERCENTUAL' OR desconto <= 100))),
  CONSTRAINT ck_pagamento_5 CHECK ((acrescimo IS NULL AND tipo_acrescimo IS NULL) OR (acrescimo >= 0 AND tipo_acrescimo IN ('VALOR','PERCENTUAL') AND (tipo_acrescimo <> 'PERCENTUAL' OR acrescimo <= 100)))
) ENGINE=InnoDB;

CREATE TABLE pagamento_atendimento (
  id_alocacao INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_pagamento INT UNSIGNED NOT NULL,
  id_atendimento INT UNSIGNED NOT NULL,
  valor_aplicado DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (id_alocacao),
  CONSTRAINT uq_pagamento_atendimento_id_pagamento_id_atendimento UNIQUE (id_pagamento, id_atendimento),
  CONSTRAINT fk_pagamento_atendimento_id_pagamento FOREIGN KEY (id_pagamento) REFERENCES pagamento (id_pagamento),
  CONSTRAINT fk_pagamento_atendimento_id_atendimento FOREIGN KEY (id_atendimento) REFERENCES atendimento (id_atendimento),
  CONSTRAINT ck_pagamento_atendimento_1 CHECK (valor_aplicado > 0)
) ENGINE=InnoDB;

CREATE TABLE movimentacao_financeira (
  id_movimentacao INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_pagamento INT UNSIGNED NULL,
  id_participacao INT UNSIGNED NULL,
  data_movimentacao DATETIME NOT NULL,
  tipo VARCHAR(10) NOT NULL,
  categoria VARCHAR(80) NOT NULL,
  descricao VARCHAR(255) NOT NULL,
  valor DECIMAL(10,2) NOT NULL,
  arquivo_comprovante VARCHAR(500) NULL,
  observacao TEXT NULL,
  PRIMARY KEY (id_movimentacao),
  CONSTRAINT uq_movimentacao_financeira_id_pagamento UNIQUE (id_pagamento),
  CONSTRAINT uq_movimentacao_financeira_id_participacao UNIQUE (id_participacao),
  CONSTRAINT fk_movimentacao_financeira_id_pagamento FOREIGN KEY (id_pagamento) REFERENCES pagamento (id_pagamento),
  CONSTRAINT fk_movimentacao_financeira_id_participacao FOREIGN KEY (id_participacao) REFERENCES participacao_profissional (id_participacao),
  CONSTRAINT ck_movimentacao_financeira_1 CHECK (tipo IN ('ENTRADA','SAIDA')),
  CONSTRAINT ck_movimentacao_financeira_2 CHECK (valor > 0),
  CONSTRAINT ck_movimentacao_financeira_3 CHECK (id_pagamento IS NULL OR id_participacao IS NULL),
  CONSTRAINT ck_movimentacao_financeira_4 CHECK (id_pagamento IS NULL OR tipo = 'ENTRADA'),
  CONSTRAINT ck_movimentacao_financeira_5 CHECK (id_participacao IS NULL OR tipo = 'SAIDA')
) ENGINE=InnoDB;

CREATE TABLE material (
  id_material INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_parceiro INT UNSIGNED NULL,
  nome VARCHAR(150) NOT NULL,
  categoria VARCHAR(80) NULL,
  quantidade_disponivel DECIMAL(10,3) NOT NULL DEFAULT 0,
  data_validade DATE NULL,
  observacao TEXT NULL,
  PRIMARY KEY (id_material),
  CONSTRAINT fk_material_id_parceiro FOREIGN KEY (id_parceiro) REFERENCES parceiro_externo (id_parceiro),
  CONSTRAINT ck_material_1 CHECK (quantidade_disponivel >= 0)
) ENGINE=InnoDB;

CREATE TABLE utilizacao_material (
  id_utilizacao INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_procedimento_realizado INT UNSIGNED NOT NULL,
  id_material INT UNSIGNED NOT NULL,
  quantidade_utilizada DECIMAL(10,3) NOT NULL,
  observacao TEXT NULL,
  PRIMARY KEY (id_utilizacao),
  CONSTRAINT uq_utilizacao_material_id_procedimento_realizado_id_material UNIQUE (id_procedimento_realizado, id_material),
  CONSTRAINT fk_utilizacao_material_id_procedimento_realizado FOREIGN KEY (id_procedimento_realizado) REFERENCES procedimento_realizado (id_procedimento_realizado),
  CONSTRAINT fk_utilizacao_material_id_material FOREIGN KEY (id_material) REFERENCES material (id_material),
  CONSTRAINT ck_utilizacao_material_1 CHECK (quantidade_utilizada > 0)
) ENGINE=InnoDB;

CREATE TABLE trabalho_laboratorial (
  id_trabalho INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_paciente INT UNSIGNED NOT NULL,
  id_parceiro INT UNSIGNED NOT NULL,
  id_atendimento INT UNSIGNED NULL,
  descricao VARCHAR(255) NOT NULL,
  situacao VARCHAR(40) NOT NULL,
  data_solicitacao DATE NOT NULL,
  data_envio DATE NULL,
  data_recebimento DATE NULL,
  data_entrega DATE NULL,
  observacao TEXT NULL,
  PRIMARY KEY (id_trabalho),
  CONSTRAINT fk_trabalho_laboratorial_id_paciente FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente),
  CONSTRAINT fk_trabalho_laboratorial_id_parceiro FOREIGN KEY (id_parceiro) REFERENCES parceiro_externo (id_parceiro),
  CONSTRAINT fk_trabalho_laboratorial_id_atendimento FOREIGN KEY (id_atendimento) REFERENCES atendimento (id_atendimento),
  CONSTRAINT ck_trabalho_laboratorial_1 CHECK (data_envio IS NULL OR data_envio >= data_solicitacao),
  CONSTRAINT ck_trabalho_laboratorial_2 CHECK (data_recebimento IS NULL OR data_envio IS NULL OR data_recebimento >= data_envio),
  CONSTRAINT ck_trabalho_laboratorial_3 CHECK (data_entrega IS NULL OR data_recebimento IS NULL OR data_entrega >= data_recebimento)
) ENGINE=InnoDB;

CREATE TABLE carga_esterilizacao (
  id_carga INT UNSIGNED AUTO_INCREMENT NOT NULL,
  numero_lote VARCHAR(80) NOT NULL,
  data_hora DATETIME NOT NULL,
  equipamento VARCHAR(120) NULL,
  operador VARCHAR(150) NOT NULL,
  resultado_monitoramento TEXT NULL,
  tempo_minutos SMALLINT UNSIGNED NULL,
  temperatura_c DECIMAL(5,2) NULL,
  pressao DECIMAL(8,3) NULL,
  PRIMARY KEY (id_carga),
  CONSTRAINT uq_carga_esterilizacao_numero_lote UNIQUE (numero_lote),
  CONSTRAINT ck_carga_esterilizacao_1 CHECK (tempo_minutos IS NULL OR tempo_minutos > 0),
  CONSTRAINT ck_carga_esterilizacao_2 CHECK (temperatura_c IS NULL OR temperatura_c > 0),
  CONSTRAINT ck_carga_esterilizacao_3 CHECK (pressao IS NULL OR pressao >= 0)
) ENGINE=InnoDB;

CREATE TABLE pacote_esterilizado (
  id_pacote INT UNSIGNED AUTO_INCREMENT NOT NULL,
  id_carga INT UNSIGNED NOT NULL,
  id_atendimento INT UNSIGNED NULL,
  identificacao VARCHAR(100) NOT NULL,
  data_esterilizacao DATE NOT NULL,
  validade_esterilidade DATE NULL,
  responsavel_preparo VARCHAR(150) NOT NULL,
  conteudo TEXT NULL,
  PRIMARY KEY (id_pacote),
  CONSTRAINT uq_pacote_esterilizado_identificacao UNIQUE (identificacao),
  CONSTRAINT fk_pacote_esterilizado_id_carga FOREIGN KEY (id_carga) REFERENCES carga_esterilizacao (id_carga),
  CONSTRAINT fk_pacote_esterilizado_id_atendimento FOREIGN KEY (id_atendimento) REFERENCES atendimento (id_atendimento),
  CONSTRAINT ck_pacote_esterilizado_1 CHECK (validade_esterilidade IS NULL OR validade_esterilidade >= data_esterilizacao)
) ENGINE=InnoDB;
