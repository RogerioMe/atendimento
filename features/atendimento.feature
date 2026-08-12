# language: pt

Funcionalidade: Atendimento de Paciente
  Como um profissional de saúde
  Eu quero registrar o atendimento de um paciente
  Para armazenar o diagnóstico, a prescrição e o status do atendimento

  # ===========================================================================
  # 1. TESTES FUNCIONAIS (O que o sistema faz: Registro e Validação)
  # ===========================================================================

  # ---------------------------------------------------------------------------
  # CT-05: Registro de Atendimento
  # ---------------------------------------------------------------------------

  Cenário: CT-05.1 - Registrar atendimento com dados válidos
    Dado que o usuário está autenticado no sistema
    E está localizado na tela "Atendimento"
    Quando o usuário informa um ID de paciente válido
    E informa o nome do médico
    E informa o diagnóstico
    E informa a prescrição
    E seleciona um status
    E clica no botão "Registrar Atendimento"
    Então o sistema deve registrar o atendimento com sucesso
    E deve exibir uma mensagem de confirmação

  Cenário: CT-05.2 - Campo ID do Paciente obrigatório
    Dado que o usuário está na tela "Atendimento"
    Quando o usuário deixa o campo "ID do Paciente" vazio
    E preenche os demais campos corretamente
    E clica no botão "Registrar Atendimento"
    Então o sistema deve impedir o registro
    E deve informar que o campo ID do Paciente é obrigatório

  Cenário: CT-05.3 - Paciente inexistente
    Dado que o usuário está na tela "Atendimento"
    Quando o usuário informa um ID de paciente inexistente
    E preenche os demais campos corretamente
    E clica no botão "Registrar Atendimento"
    Então o sistema deve impedir o registro
    E deve informar que o paciente não foi encontrado

  Cenário: CT-05.4 - Campo Nome do Médico obrigatório
    Dado que o usuário está na tela "Atendimento"
    Quando o usuário deixa o campo "Nome do Médico" vazio
    E preenche os demais campos corretamente
    E clica no botão "Registrar Atendimento"
    Então o sistema deve impedir o registro
    E deve informar que o campo Nome do Médico é obrigatório

  Cenário: CT-05.5 - Campo Diagnóstico obrigatório
    Dado que o usuário está na tela "Atendimento"
    Quando o usuário deixa o campo "Diagnóstico" vazio
    E preenche os demais campos corretamente
    E clica no botão "Registrar Atendimento"
    Então o sistema deve impedir o registro
    E deve informar que o campo Diagnóstico é obrigatório

  Cenário: CT-05.6 - Campo Prescrição obrigatório
    Dado que o usuário está na tela "Atendimento"
    Quando o usuário deixa o campo "Prescrição" vazio
    E preenche os demais campos corretamente
    E clica no botão "Registrar Atendimento"
    Então o sistema deve impedir o registro
    E deve informar que o campo Prescrição é obrigatório

  Cenário: CT-05.7 - Campo Status obrigatório
    Dado que o usuário está na tela "Atendimento"
    Quando o usuário não seleciona um status
    E preenche os demais campos corretamente
    E clica no botão "Registrar Atendimento"
    Então o sistema deve impedir o registro
    E deve informar que o campo Status é obrigatório

  Cenário: CT-05.8 - Funcionamento do botão Registrar Atendimento
    Dado que o usuário preenche todos os campos corretamente
    Quando o usuário clica no botão "Registrar Atendimento"
    Então o sistema deve gravar os dados do atendimento
    E deve concluir o registro com sucesso

  # ===========================================================================
  # 2. TESTES NÃO FUNCIONAIS (Como o sistema responde: Acessibilidade e Usabilidade)
  # ===========================================================================

  # ---------------------------------------------------------------------------
  # CT-06: Acessibilidade, Usabilidade e Desempenho
  # ---------------------------------------------------------------------------

  Cenário: CT-06.1 - Sequência lógica de foco utilizando a tecla Tab
    Dado que o usuário está na tela "Atendimento"
    Quando o usuário pressiona a tecla "Tab" repetidamente
    Então o foco visual deve alternar sequencialmente na seguinte ordem:
      | 1 | ID do Paciente          |
      | 2 | Nome do Médico          |
      | 3 | Diagnóstico             |
      | 4 | Prescrição              |
      | 5 | Status                  |
      | 6 | Registrar Atendimento   |

  Cenário: CT-06.2 - Acionamento do botão Registrar Atendimento via tecla Enter
    Dado que o usuário está na tela "Atendimento"
    E posicionou o foco do teclado no botão "Registrar Atendimento"
    Quando o usuário pressiona a tecla "Enter"
    Então o sistema deve registrar o atendimento
    E não deve exigir o uso do mouse

  Cenário: CT-06.3 - Tempo de resposta do registro
    Dado que o usuário preenche todos os campos corretamente
    Quando o usuário clica no botão "Registrar Atendimento"
    Então o sistema deve concluir o registro em tempo aceitável
    E não deve apresentar lentidão ou travamentos

  Cenário: CT-06.4 - Usabilidade da tela de Atendimento
    Dado que o usuário está na tela "Atendimento"
    Quando o usuário navega e preenche os campos do formulário
    Então todos os campos devem permitir edição normalmente
    E devem apresentar boa legibilidade
    E devem facilitar o preenchimento das informações

  Cenário: CT-06.5 - Mensagem de sucesso após registro
    Dado que o usuário registrou um atendimento com sucesso
    Quando o sistema concluir a gravação
    Então deve ser exibida uma mensagem informando que o atendimento foi registrado com sucesso

  Cenário: CT-06.6 - Tratamento de falha na conexão com o banco de dados
    Dado que o banco de dados está indisponível
    Quando o usuário tentar registrar um atendimento
    Então o sistema deve exibir uma mensagem de erro
    E não deve encerrar inesperadamente a aplicação