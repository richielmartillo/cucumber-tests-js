const { Given, When, Then } = require("@cucumber/cucumber");
const assert = require("assert");

// 1) Contexto (Background / Dado)
Given("que eu acesse a Calculadora", function () {
  // Aqui não faz nada de verdade, só marca o contexto
  return true;
});

// 2) Quando - tabela "somar os seguintes números"
When("eu somar os seguintes números:", function (dataTable) {
  const rows = dataTable.raw(); // [["numero"],["1"],["2"],...]
  const numbers = rows.slice(1).map(r => Number(r[0]));
  this.result = numbers.reduce((total, n) => total + n, 0);
});

// 3) Quando - tabela "informar a lista de números para soma"
When("eu informar a lista de números para soma:", function (dataTable) {
  const rows = dataTable.raw();
  const numbers = rows.slice(1).map(r => Number(r[0]));
  this.result = numbers.reduce((total, n) => total + n, 0);
});

// 4) Então - resultado padrão
Then("o resultado deve ser {int}", function (expected) {
  assert.strictEqual(this.result, expected);
});

// 5) Então - frase alternativa do seu feature
Then("o sistema deve exibir o resultado {int}", function (expected) {
  assert.strictEqual(this.result, expected);
});

When("eu somar {int} + {int}", function (a, b) {
  this.result = a + b;
});
