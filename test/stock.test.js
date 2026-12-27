const test = require('node:test');
const assert = require('node:assert/strict');
const { calculateRemainingStock } = require('../src/stock');

// [VALID CASE]
test('valid: returns quantity minus sold', () => {
  assert.equal(calculateRemainingStock(10, 4), 7);
});

// [INVALID CASE]
test('invalid: throws when sold exceeds quantity', () => {
  assert.throws(() => calculateRemainingStock(5, 8), /sold cannot exceed quantity/);
});
