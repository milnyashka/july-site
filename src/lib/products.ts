import { getPriceRange } from './plans';
import type { Product } from './types';

const bypassPrices = getPriceRange('ru');

export const products: Product[] = [
  {
    id: 'july-bypass',
    name: 'July Bypass',
    description: 'Private bypass with instant delivery, stable performance, and active detection monitoring.',
    priceMin: bypassPrices.min,
    priceMax: bypassPrices.max,
    image: 'julyBypassProduct',
    rating: 4.9,
    reviewsCount: 42,
    tags: ['MOST POPULAR'],
    gameId: 'pubg-mobile',
    categoryId: 'bypass-hax',
  },
];