// [STOCK CALCULATION] Pure function, so it can be tested without starting the server.
function isNonNegativeInteger(value) {
  return Number.isSafeInteger(value) && value >= 0;
}

function calculateRemainingStock(quantity, sold) {
  if (!isNonNegativeInteger(quantity) || !isNonNegativeInteger(sold)) {
    throw new RangeError('quantity and sold must be non-negative integers');
  }
  if (sold > quantity) {
    throw new RangeError('sold cannot exceed quantity');
  }
  return quantity - sold;
}

module.exports = { calculateRemainingStock };
