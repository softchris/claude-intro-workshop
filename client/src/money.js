// Prices arrive from the API as integer pence. Format them only for display.
const formatter = new Intl.NumberFormat('en-GB', { style: 'currency', currency: 'GBP' });

export function formatPrice(pence) {
  return formatter.format(pence / 100);
}
