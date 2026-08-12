# language: pt

Funcionalidade: Triagem de Paciente
  Como um profissional de saúde
  Eu quero registrar a triagem de um paciente
  Para definir seu nível de risco e encaminhá-lo ao setor adequado

  # ===========================================================================
  # 1. TESTES FUNCIONAIS (O que o sistema faz: Cadastro e Validação)
  # ===========================================================================

  # ---------------------------------------------------------------------------
  # CT-03: Registro de Triagem
  # ---------------------------------------------------------------------------

  Cenário: CT-03.1 - Registrar triagem com dados válidos
    Dado que o usuário está autenticado no sistema
    E está localizado na tela "Triagem"
    Quando o usuário informa um ID de paciente válido
    E seleciona um nível de risco válido
    E informa o setor de atendimento
    E clica no botão "Salvar"
    Então o sistema deve registrar a triagem com sucesso
    E deve exibir uma mensagem de confirmação

  Cenário: CT-03.2 - Campo ID do paciente obrigatório
    Dado que o usuário está na tela "Triagem"
    Quando o usuário deixa o campo "ID do Paciente" vazio
    E preenche os demais campos corretamente
    E clica no botão "Salvar"
    Então o sistema deve impedir o registro da triagem
    E deve informar que o campo ID é obrigatório

  Cenário: CT-03.3 - Paciente inexistente
    Dado que o usuário está na tela "Triagem"
    Quando o usuário informa um ID de paciente inexistente
    E preenche os demais campos corretamente
    E clica no botão "Salvar"
    Então o sistema deve impedir o registro
    E deve informar que o paciente não foi encontrado

  Cenário: CT-03.4 - Nível de risco obrigatório
    Dado que o usuário está na tela "Triagem"
    Quando o usuário não seleciona um nível de risco
    E preenche os demais campos corretamente
    E clica no botão "Salvar"
    Então o sistema deve impedir o registro
    E deve informar que o nível de risco é obrigatório

  Cenário: CT-03.5 - Setor obrigatório
    Dado que o usuário está na tela "Triagem"
    Quando o usuário deixa o campo "Setor" vazio
    E preenche os demais campos corretamente
    E clica no botão "Salvar"
    Então o sistema deve impedir o registro
    E deve informar que o setor é obrigatório

  Cenário: CT-03.6 - Funcionamento do botão Salvar
    Dado que o usuário preenche todos os campos corretamente
    Quando o usuário clica no botão "Salvar"
    Então o sistema deve gravar os dados da triagem
    E deve concluir o registro com sucesso

  # ===========================================================================
  # 2. TESTES NÃO FUNCIONAIS (Como o sistema responde: Acessibilidade e Usabilidade)
  # ===========================================================================

  # ---------------------------------------------------------------------------
  # CT-04: Acessibilidade e Usabilidade
  # ---------------------------------------------------------------------------

  Cenário: CT-04.1 - Sequência lógica de foco utilizando a tecla Tab
    Dado que o usuário está na tela "Triagem"
    Quando o usuário pressiona a tecla "Tab" repetidamente
    Então o foco visual deve alternar sequencialmente na seguinte ordem:
      | 1 | ID do Paciente |
      | 2 | Nível de Risco |
      | 3 | Setor          |
      | 4 | Botão Salvar   |

  Cenário: CT-04.2 - Acionamento do botão Salvar via tecla Enter
    Dado que o usuário está na tela "Triagem"
    E posicionou o foco do teclado no botão "Salvar"
    Quando o usuário pressiona a tecla "Enter"
    Então o sistema deve registrar a triagem
    E não deve exigir o uso do mouse

  Cenário: CT-04.3 - Tempo de resposta da gravação da triagem
    Dado que o usuário preenche todos os campos corretamente
    Quando o usuário clica no botão "Salvar"
    Então o sistema deve concluir o registro em tempo aceitável
    E não deve apresentar lentidão ou travamentos

  Cenário: CT-04.4 - Usabilidade dos campos da triagem
    Dado que o usuário está na tela "Triagem"
    Quando o usuário navega e preenche os campos do formulário
    Então todos os campos devem permitir edição normalmente
    E devem apresentar boa legibilidade
    E devem facilitar o preenchimento das informações

  Cenário: CT-04.5 - Mensagem de sucesso após registro
    Dado que o usuário realizou uma triagem com sucesso
    Quando o sistema concluir a gravação
    Então deve ser exibida uma mensagem informando que a triagem foi registrada com sucesso

  Cenário: CT-04.6 - Tratamento de falha na conexão com o banco de dados
    Dado que o banco de dados está indisponível
    Quando o usuário tentar registrar uma triagem
    Então o sistema deve exibir uma mensagem de erro
    E não deve encerrar inesperadamente a aplicação