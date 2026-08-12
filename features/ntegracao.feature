# language: pt

Funcionalidade: Integração entre os Módulos do Sistema
  Como um usuário do sistema
  Eu quero que os módulos compartilhem informações corretamente
  Para garantir um fluxo completo desde o cadastro até o relatório

  # ===========================================================================
  # 1. TESTES FUNCIONAIS (Fluxo Completo do Sistema)
  # ===========================================================================

  # ---------------------------------------------------------------------------
  # CT-13: Fluxo de Integração entre Módulos
  # ---------------------------------------------------------------------------

  Cenário: CT-13.1 - Fluxo Cadastro para Triagem
    Dado que o usuário está autenticado no sistema
    E cadastrou um paciente com sucesso
    Quando o usuário acessar a tela de Triagem
    E informar o ID do paciente cadastrado
    Então o sistema deve localizar o paciente
    E permitir o registro da triagem

  Cenário: CT-13.2 - Fluxo Triagem para Atendimento
    Dado que existe um paciente com triagem registrada
    Quando o usuário acessar a tela de Atendimento
    E informar o ID do paciente
    Então o sistema deve permitir registrar o atendimento
    E associar o atendimento ao paciente correto

  Cenário: CT-13.3 - Fluxo Completo Cadastro → Triagem → Atendimento → Relatório
    Dado que um paciente possui cadastro realizado
    E possui triagem registrada
    E possui atendimento registrado
    Quando o usuário gerar o relatório
    Então o sistema deve apresentar todas as informações do paciente
    E os dados devem estar consistentes

  Cenário: CT-13.4 - Atualização automática do relatório
    Dado que existe um relatório gerado
    Quando um novo atendimento for registrado
    E o relatório for gerado novamente
    Então as novas informações devem aparecer automaticamente

  Cenário: CT-13.5 - Fluxo com múltiplos pacientes
    Dado que existem diversos pacientes cadastrados
    Quando forem registradas triagens e atendimentos para cada paciente
    E o relatório for gerado
    Então cada paciente deve apresentar apenas seus próprios dados

  Cenário: CT-13.6 - Persistência dos dados entre módulos
    Dado que o fluxo completo foi executado
    Quando o sistema for encerrado e iniciado novamente
    Então todas as informações devem permanecer disponíveis
    E os módulos devem continuar integrados

  # ===========================================================================
  # 2. TESTES NÃO FUNCIONAIS (Desempenho, Confiabilidade e Estabilidade)
  # ===========================================================================

  # ---------------------------------------------------------------------------
  # CT-14: Desempenho e Confiabilidade
  # ---------------------------------------------------------------------------

  Cenário: CT-14.1 - Tempo de resposta do fluxo completo
    Dado que o sistema está em funcionamento
    Quando o usuário realizar cadastro, triagem, atendimento e relatório
    Então todas as operações devem ser executadas em tempo aceitável
    E o sistema não deve apresentar lentidão

  Cenário: CT-14.2 - Consistência das informações
    Dado que existem registros armazenados
    Quando o usuário consultar o relatório
    Então as informações exibidas devem corresponder aos dados armazenados no banco de dados

  Cenário: CT-14.3 - Falha durante a integração
    Dado que ocorrer uma falha durante o registro de triagem ou atendimento
    Quando o sistema processar a operação
    Então deve exibir uma mensagem de erro
    E não deve comprometer os demais registros

  Cenário: CT-14.4 - Execução contínua do fluxo
    Dado que diversos usuários executam operações consecutivas
    Quando forem realizados vários cadastros, triagens, atendimentos e relatórios
    Então o sistema deve permanecer estável
    E não deve apresentar travamentos

  Cenário: CT-14.5 - Integridade das informações após reinicialização
    Dado que existem registros completos no sistema
    Quando o banco de dados e a aplicação forem reiniciados
    Então todas as informações devem permanecer íntegras
    E o fluxo entre os módulos deve continuar funcionando corretamente