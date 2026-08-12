# language: pt

Funcionalidade: Cadastro de Paciente
  Como um usuário do sistema
  Eu quero cadastrar um paciente
  Para registrar suas informações e permitir seu atendimento

  # ===========================================================================
  # 1. TESTES FUNCIONAIS (O que o sistema faz: Cadastro e Validação)
  # ===========================================================================

  # ---------------------------------------------------------------------------
  # CT-01: Cadastro de Paciente
  # ---------------------------------------------------------------------------

  Cenário: CT-01.1 - Cadastro de paciente com dados válidos
    Dado que o usuário está autenticado no sistema
    E está localizado na tela "Cadastrar Paciente"
    Quando o usuário informa um nome válido
    E informa um CPF válido
    E informa a data de nascimento no formato "AAAA-MM-DD"
    E informa os sintomas do paciente
    E clica no botão "Salvar"
    Então o sistema deve cadastrar o paciente com sucesso
    E deve exibir uma mensagem de confirmação

  Cenário: CT-01.2 - Validação do campo Nome obrigatório
    Dado que o usuário está na tela "Cadastrar Paciente"
    Quando o usuário deixa o campo "Nome" vazio
    E preenche os demais campos corretamente
    E clica no botão "Salvar"
    Então o sistema deve impedir o cadastro
    E deve informar que o campo Nome é obrigatório

  Cenário: CT-01.3 - Validação do campo CPF obrigatório
    Dado que o usuário está na tela "Cadastrar Paciente"
    Quando o usuário deixa o campo "CPF" vazio
    E preenche os demais campos corretamente
    E clica no botão "Salvar"
    Então o sistema deve impedir o cadastro
    E deve informar que o campo CPF é obrigatório

  Cenário: CT-01.4 - Validação de CPF inválido
    Dado que o usuário está na tela "Cadastrar Paciente"
    Quando o usuário informa um CPF inválido
    E preenche os demais campos corretamente
    E clica no botão "Salvar"
    Então o sistema deve rejeitar o CPF informado
    E deve apresentar uma mensagem de erro

  Cenário: CT-01.5 - Validação da data de nascimento
    Dado que o usuário está na tela "Cadastrar Paciente"
    Quando o usuário informa uma data inválida ou em formato diferente de "AAAA-MM-DD"
    E clica no botão "Salvar"
    Então o sistema deve impedir o cadastro
    E deve informar que a data é inválida

  Cenário: CT-01.6 - Validação do campo Sintomas obrigatório
    Dado que o usuário está na tela "Cadastrar Paciente"
    Quando o usuário deixa o campo "Sintomas" vazio
    E preenche os demais campos corretamente
    E clica no botão "Salvar"
    Então o sistema deve impedir o cadastro
    E deve informar que o campo Sintomas é obrigatório

  Cenário: CT-01.7 - Funcionamento do botão Salvar
    Dado que o usuário preenche todos os campos corretamente
    Quando o usuário clica no botão "Salvar"
    Então o sistema deve gravar os dados do paciente
    E deve concluir o cadastro com sucesso

  # ===========================================================================
  # 2. TESTES NÃO FUNCIONAIS (Como o sistema responde: Acessibilidade e Usabilidade)
  # ===========================================================================

  # ---------------------------------------------------------------------------
  # CT-02: Acessibilidade e Usabilidade
  # ---------------------------------------------------------------------------

  Cenário: CT-02.1 - Sequência lógica de foco utilizando a tecla Tab
    Dado que o usuário está na tela "Cadastrar Paciente"
    Quando o usuário pressiona a tecla "Tab" repetidamente
    Então o foco visual deve alternar sequencialmente na seguinte ordem:
      | 1 | Nome                 |
      | 2 | CPF                  |
      | 3 | Data de Nascimento   |
      | 4 | Sintomas             |
      | 5 | Botão Salvar         |

  Cenário: CT-02.2 - Acionamento do botão Salvar via tecla Enter
    Dado que o usuário está na tela "Cadastrar Paciente"
    E posicionou o foco do teclado no botão "Salvar"
    Quando o usuário pressiona a tecla "Enter"
    Então o sistema deve executar o cadastro
    E não deve exigir o uso do mouse

  Cenário: CT-02.3 - Tempo de resposta do cadastro
    Dado que o usuário preenche todos os campos corretamente
    Quando o usuário clica no botão "Salvar"
    Então o sistema deve concluir o cadastro em tempo aceitável
    E não deve apresentar lentidão ou travamentos

  Cenário: CT-02.4 - Usabilidade dos campos do formulário
    Dado que o usuário está na tela "Cadastrar Paciente"
    Quando o usuário preenche e edita os campos do formulário
    Então os campos devem permitir edição normalmente
    E devem apresentar boa legibilidade
    E devem facilitar o preenchimento das informações