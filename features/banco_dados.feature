# language: pt

Funcionalidade: Banco de Dados
  Como administrador do sistema
  Eu quero garantir a integridade dos dados armazenados
  Para que os cadastros, triagens, atendimentos e relatórios utilizem informações consistentes

  # ===========================================================================
  # 1. TESTES FUNCIONAIS (Inserção, Consulta e Integridade)
  # ===========================================================================

  # ---------------------------------------------------------------------------
  # CT-09: Inserção de Dados
  # ---------------------------------------------------------------------------

  Cenário: CT-09.1 - Inserir paciente no banco de dados
    Dado que o banco de dados está disponível
    Quando um paciente é cadastrado com dados válidos
    Então o sistema deve gravar o registro na tabela de pacientes
    E o registro deve receber um ID único

  Cenário: CT-09.2 - Inserir triagem no banco de dados
    Dado que existe um paciente cadastrado
    Quando uma triagem é registrada
    Então o sistema deve gravar os dados na tabela de triagens
    E a triagem deve estar vinculada ao paciente

  Cenário: CT-09.3 - Inserir atendimento no banco de dados
    Dado que existe um paciente cadastrado
    Quando um atendimento é registrado
    Então o sistema deve gravar os dados na tabela de atendimentos
    E o atendimento deve estar vinculado ao paciente

  # ---------------------------------------------------------------------------
  # CT-10: Consultas ao Banco
  # ---------------------------------------------------------------------------

  Cenário: CT-10.1 - Consultar paciente pelo ID
    Dado que existe um paciente cadastrado
    Quando o sistema consultar o paciente pelo ID
    Então deve retornar apenas o registro correspondente

  Cenário: CT-10.2 - Consultar dados para geração do relatório
    Dado que existem pacientes cadastrados
    Quando o sistema gerar o relatório
    Então as informações exibidas devem corresponder aos dados armazenados no banco

  # ---------------------------------------------------------------------------
  # CT-11: Integridade dos Dados
  # ---------------------------------------------------------------------------

  Cenário: CT-11.1 - Registrar atendimento para paciente inexistente
    Dado que o paciente informado não existe
    Quando o usuário tentar registrar um atendimento
    Então o sistema deve impedir a gravação
    E deve informar que o paciente não foi encontrado

  Cenário: CT-11.2 - Registrar triagem para paciente inexistente
    Dado que o paciente informado não existe
    Quando o usuário tentar registrar uma triagem
    Então o sistema deve impedir a gravação
    E deve informar que o paciente não foi encontrado

  Cenário: CT-11.3 - Impedir cadastro de CPF duplicado
    Dado que existe um paciente cadastrado com determinado CPF
    Quando outro paciente for cadastrado utilizando o mesmo CPF
    Então o sistema deve impedir o cadastro
    E deve informar que o CPF já está cadastrado

  Cenário: CT-11.4 - Persistência dos dados
    Dado que existem registros gravados no banco
    Quando o sistema for encerrado e iniciado novamente
    Então todos os registros devem permanecer armazenados

  # ===========================================================================
  # 2. TESTES NÃO FUNCIONAIS (Desempenho, Confiabilidade e Disponibilidade)
  # ===========================================================================

  # ---------------------------------------------------------------------------
  # CT-12: Desempenho e Confiabilidade
  # ---------------------------------------------------------------------------

  Cenário: CT-12.1 - Tempo de inserção de registros
    Dado que o banco de dados está disponível
    Quando um novo paciente for cadastrado
    Então o registro deve ser gravado em tempo aceitável
    E o sistema não deve apresentar lentidão

  Cenário: CT-12.2 - Tempo de consulta ao banco
    Dado que existem diversos registros cadastrados
    Quando o usuário gerar o relatório
    Então a consulta deve retornar rapidamente
    E o sistema não deve travar

  Cenário: CT-12.3 - Recuperação após reinicialização do banco
    Dado que existem registros gravados
    Quando o banco de dados for reiniciado
    Então todos os registros devem permanecer íntegros

  Cenário: CT-12.4 - Tratamento de falha na conexão com o banco
    Dado que o banco de dados está indisponível
    Quando o usuário tentar cadastrar um paciente
    Então o sistema deve exibir uma mensagem de erro
    E não deve encerrar inesperadamente

  Cenário: CT-12.5 - Consistência entre tabelas
    Dado que existem pacientes, triagens e atendimentos cadastrados
    Quando o sistema consultar essas informações
    Então os relacionamentos entre as tabelas devem permanecer consistentes

  Cenário: CT-12.6 - Disponibilidade do banco durante operações consecutivas
    Dado que o sistema está em funcionamento
    Quando vários cadastros, triagens e atendimentos forem realizados consecutivamente
    Então o banco de dados deve permanecer disponível
    E todas as operações devem ser concluídas com sucesso