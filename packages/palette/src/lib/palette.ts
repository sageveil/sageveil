import { ansi } from './ansi.js';

const { base, bright } = ansi;

export const sageveil = {
  ansi: {
    base,
    bright,
  },

  extras: {
    surface: '#181D1A',
    overlay: '#1D231F',
    highlight: '#262E27',

    border: '#4E504C',

    muted: '#8A928B',
    dim: bright.black,

    cursor: base.white,
    cursor_text: base.black,
  },
} as const;
export type Sageveil = typeof sageveil;
