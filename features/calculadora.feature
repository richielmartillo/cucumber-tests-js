      #language: pt

      Funcionalidade: Calculadora
      Como não sei fazer conta de cabeça
      Quero usar a Calculadora do sistema
      Para somar dois números


      Contexto:
      Dado que eu acesse a Calculadora

      Cenário: Soma de 20 números
      Quando eu somar os seguintes números:
      | numero |
      | 1      |
      | 2      |
      | 3      |
      | 4      |
      | 5      |
      | 6      |
      | 7      |
      | 8      |
      | 9      |
      | 10     |
      | 11     |
      | 12     |
      | 13     |
      | 14     |
      | 15     |
      | 16     |
      | 17     |
      | 18     |
      | 19     |
      | 20     |
      Então o resultado deve ser 210


      Cenário: Soma com números negativos

      Quando eu somar os seguintes números:
      | numero |
      | 10     |
      | -5     |
      | -3     |
      Então o resultado deve ser 2




      Cenário: Soma incluindo zero
      Quando eu somar os seguintes números:
      | numero |
      | 0      |
      | 5      |
      | 10     |
      Então o resultado deve ser 15





      Esquema do Cenário: Soma de dois números
      Quando eu somar <numero1> + <numero2>
      Então o resultado deve ser <resultado>

      Exemplos:
      | numero1 | numero2 | resultado |
      | 2       | 2       | 4         |
      | 5       | 3       | 8         |
      | 10      | 15      | 25        |


      Cenário: Soma de vários valores informados pelo usuário
      Quando eu informar a lista de números para soma:
      | numero |
      | 4      |
      | 6      |
      | 10     |
Então o sistema deve exibir o resultado 20

