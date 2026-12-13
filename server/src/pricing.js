// All money in this project is stored as integer pence (GBP).
// £12.50 is 1250. Never use floats for money.

export const FREE_SHIPPING_THRESHOLD = 5000; // £50.00
export const SHIPPING_FEE = 495; // £4.95

// Percentage off, keyed by code.
export const DISCOUNT_CODES = {
  WELCOME10: 10,
  BREW20: 20,
};

/**
 * Shipping is free on orders of £50 or more (product subtotal, before discounts).
 * Empty carts don't pay shipping.
 */
export function calculateShipping(subtotal) {
  if (subtotal === 0) return 0;
  return subtotal > FREE_SHIPPING_THRESHOLD ? 0 : SHIPPING_FEE;
}

export function normaliseCode(code) {
  return typeof code === 'string' ? code.trim().toUpperCase() : '';
}

export function isValidDiscountCode(code) {
  return Object.hasOwn(DISCOUNT_CODES, normaliseCode(code));
}

/**
 * Builds a price quote for a cart.
 * @param {{productId: string, quantity: number}[]} items
 * @param {{id: string, price: number}[]} products
 * @param {string} [discountCode]
 */
export function quote(items, products, discountCode) {
  const lines = items.map(({ productId, quantity }) => {
    const product = products.find((p) => p.id === productId);
    if (!product) {
      const err = new Error(`Unknown product: ${productId}`);
      err.status = 400;
      throw err;
    }
    if (!Number.isInteger(quantity) || quantity < 1) {
      const err = new Error(`Invalid quantity for ${productId}`);
      err.status = 400;
      throw err;
    }
    return {
      productId,
      name: product.name,
      unitPrice: product.price,
      quantity,
      lineTotal: product.price * quantity,
    };
  });

  const subtotal = lines.reduce((sum, line) => sum + line.lineTotal, 0);
  const shipping = calculateShipping(subtotal);

  const code = normaliseCode(discountCode);
  const percent = DISCOUNT_CODES[code] ?? 0;
  const discount = Math.round(((subtotal + shipping) * percent) / 100);

  return {
    lines,
    subtotal,
    shipping,
    discountCode: percent ? code : null,
    discount,
    total: subtotal + shipping - discount,
  };
}
