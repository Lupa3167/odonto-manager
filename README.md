# OdontoManager

Banco de dados relacional para gerenciamento de um consultório odontológico, desenvolvido como projeto acadêmico da disciplina de Projeto Interdisciplinar de Computação I (PIC II), no curso de Engenharia de Computação.

O projeto concentra-se na modelagem e implementação física do banco de dados, com foco em integridade referencial, consistência dos dados e suporte aos processos clínicos, administrativos e financeiros de um consultório.

> **Escopo acadêmico:** este repositório contém os scripts SQL e a documentação da modelagem do banco de dados. O OdontoManager é um protótipo acadêmico, não um sistema clínico pronto para uso em produção. Não utilize dados reais de pacientes.

## Tecnologias

- **SGBD:** MySQL Server 8.4 (validado em 8.4.11).
- **Mecanismo de armazenamento:** InnoDB.
- **Codificação:** `utf8mb4`.
- **Collation:** `utf8mb4_0900_ai_ci`.

## Funcionalidades contempladas na modelagem

O esquema foi organizado para representar diferentes áreas da rotina de um consultório odontológico:

- **Cadastros e acesso:** pacientes, responsáveis, profissionais e usuários.
- **Gestão clínica:** tratamentos, anamneses, planos de tratamento, procedimentos e odontograma.
- **Atendimentos:** agendamentos, atendimentos, participação de profissionais e registros clínicos.
- **Prescrições e documentos:** modelos de prescrição, prescrições, itens, anexos e histórico de substituição.
- **Financeiro:** pagamentos, alocação de pagamentos por atendimento, repasses e movimentações financeiras.
- **Materiais e operações:** estoque, utilização de materiais, parceiros externos, trabalhos laboratoriais e rastreabilidade de esterilização.

## Estrutura do banco

A implementação física reúne:

| Elemento | Quantidade |
|---|---:|
| Tabelas | 34 |
| Chaves estrangeiras (FOREIGN KEY) | 52 |
| Restrições UNIQUE | 18 |
| Restrições CHECK | 34 |
| Índices adicionais | 19 |
| Views | 5 |

As restrições e os relacionamentos ajudam a proteger a consistência dos dados. Os índices adicionais foram definidos para apoiar consultas frequentes, e as views oferecem visões consolidadas de informações clínicas, financeiras e operacionais.

### Views disponíveis

- `vw_situacao_financeira_atendimento`: valores de atendimento, total pago, saldo pendente e situação financeira.
- `vw_historico_clinico_paciente`: registros clínicos associados aos atendimentos e profissionais.
- `vw_resumo_financeiro_mensal`: entradas, saídas e saldo por mês.
- `vw_historico_prescricoes`: histórico de prescrições, situação e quantidade de itens.
- `vw_estoque_materiais`: quantidade disponível e situação de validade dos materiais.

## Diagramas

Os diagramas da modelagem estão reunidos na pasta [`Diagramas/`](./Diagramas/).

### Diagramas principais

**Diagrama Entidade-Relacionamento (DER)**

![Diagrama Entidade-Relacionamento](./Diagramas/OdontoManager_DER_Final.png)

**Diagrama Relacional (DRel)**

![Diagrama Relacional](./Diagramas/OdontoManager_DRel_Final.png)

### Diagramas relacionais por módulo

Os diagramas abaixo detalham partes específicas do modelo relacional:

- [Apoio](./Diagramas/DRel_apoio.png)
- [Cadastro](./Diagramas/DRel_cadastro.png)
- [Clínico](./Diagramas/DRel_clinico.png)
- [Financeiro](./Diagramas/DRel_financeiro.png)
- [Prescrição](./Diagramas/DRel_prescricao.png)

## Organização do repositório

```text
odonto-manager/
├── Diagramas/
│   ├── OdontoManager_DER_Final.png
│   ├── OdontoManager_DRel_Final.png
│   ├── DRel_apoio.png
│   ├── DRel_cadastro.png
│   ├── DRel_clinico.png
│   ├── DRel_financeiro.png
│   └── DRel_prescricao.png
├── SQL/
│   ├── 01_criar_banco.sql
│   ├── 02_criar_tabelas.sql
│   ├── 03_criar_indices.sql
│   ├── 04_criar_views.sql
│   └── 05_dados_teste_ficticios.sql
└── README.md
```

## Organização dos scripts SQL

Os arquivos SQL estão na pasta [`SQL/`](./SQL/) e devem ser executados na ordem indicada:

| Arquivo | Descrição |
|---|---|
| [01_criar_banco.sql](./SQL/01_criar_banco.sql) | Cria o banco de dados `odontomanager` e seleciona o schema. |
| [02_criar_tabelas.sql](./SQL/02_criar_tabelas.sql) | Cria as 34 tabelas, chaves primárias, relacionamentos e restrições. |
| [03_criar_indices.sql](./SQL/03_criar_indices.sql) | Cria 19 índices adicionais para consultas frequentes. |
| [04_criar_views.sql](./SQL/04_criar_views.sql) | Cria as 5 views de consulta. |
| [05_dados_teste_ficticios.sql](./SQL/05_dados_teste_ficticios.sql) | Insere dados fictícios para validação técnica (opcional). |

## Como executar

### Requisitos

- MySQL Server 8.4 instalado e em execução.
- Um cliente SQL, como MySQL Workbench, ou acesso ao terminal MySQL.

### Execução pelo terminal

Na pasta raiz do repositório clonado, execute:

```bash
mysql -u root -p < SQL/01_criar_banco.sql
mysql -u root -p < SQL/02_criar_tabelas.sql
mysql -u root -p < SQL/03_criar_indices.sql
mysql -u root -p < SQL/04_criar_views.sql
```

Para carregar a massa de dados de teste, execute também:

```bash
mysql -u root -p < SQL/05_dados_teste_ficticios.sql
```

Informe a senha do usuário MySQL quando solicitada. Em instalações com outro usuário, substitua `root` pelo usuário correspondente.

### Execução pelo MySQL Workbench

1. Abra uma conexão com o MySQL Server 8.4.
2. Abra os arquivos da pasta `SQL/` no Workbench.
3. Execute os scripts de `01` a `04`, respeitando a ordem.
4. Execute o script `05` somente se desejar carregar os dados fictícios de teste.

### Atenção ao reexecutar

O script `02_criar_tabelas.sql` cria as tabelas sem recriá-las automaticamente. Portanto, não o execute sobre um schema que já contenha as tabelas do projeto.

Para repetir a validação desde o início, utilize um schema de testes limpo. A remoção de um schema existente apaga seus dados; confirme o ambiente e faça backup antes de qualquer operação destrutiva.

## Validação técnica

O pacote final foi validado em **MySQL Server 8.4.11, em 19/10/2026**. A validação registrou:

- criação das 34 tabelas e dos relacionamentos;
- criação dos índices adicionais e das cinco views;
- execução da massa de dados fictícios;
- rejeição de CPF duplicado pela restrição UNIQUE;
- rejeição de pagamento sem pagador e de pagamento com paciente e responsável simultaneamente, pelas restrições CHECK;
- rejeição de atendimento associado a paciente inexistente, pela chave estrangeira;
- possibilidade de alocar pagamentos de diferentes pagadores para quitar um mesmo atendimento.

### Observação sobre a regra de substituição de prescrições

Durante a validação, um CHECK que comparava a coluna AUTO_INCREMENT `id_prescricao` com `id_prescricao_substituida` foi rejeitado pelo MySQL 8.4 e removido da implementação final. A regra para impedir que uma prescrição substitua a si própria permanece documentada como uma restrição semântica, a ser garantida pela lógica da aplicação ou da transação.

## Dados de teste e privacidade

O arquivo `05_dados_teste_ficticios.sql` é opcional e foi preparado exclusivamente para validação técnica. Os registros e valores nele contidos são fictícios e não possuem validade clínica.

Não inclua fichas, documentos, informações pessoais ou registros reais de pacientes neste repositório público.

## Contexto acadêmico

Projeto desenvolvido no âmbito do **Projeto Interdisciplinar de Computação I (PIC II)**, como parte do curso de **Engenharia de Computação**.

O objetivo da entrega é demonstrar a modelagem e a implementação de um banco de dados relacional, incluindo relacionamentos, restrições de integridade, índices, views e cenários de validação.
