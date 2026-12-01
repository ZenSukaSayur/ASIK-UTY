import type { Config } from 'tailwindcss';

export default {
  content: ['./src/**/*.{js,ts,jsx,tsx,mdx}'],
  theme: {
    extend: {
      colors: {
        // Brand
        ink: '#0F172A',
        paper: '#F8FAFC',
        campus: '#1E3A8A',
        brand: '#1D4ED8',
        // Accent
        accent: '#DC2626',
        gold: '#D97706',
        warning: '#D97706',
        // Status semantic
        forest: '#059669',
        rust: '#DC2626',
        // Neutral
        line: '#E2E8F0',
      },
      fontFamily: {
        sans: ['Inter', 'system-ui', 'Arial', 'sans-serif'],
      },
      boxShadow: {
        card: '0 1px 3px 0 rgb(0 0 0 / 0.08), 0 1px 2px -1px rgb(0 0 0 / 0.06)',
        drawer: '0 20px 60px -15px rgb(0 0 0 / 0.25)',
      },
      borderRadius: {
        DEFAULT: '8px',
      },
      maxWidth: {
        content: '1200px',
      },
      screens: {
        xs: '390px',
      },
    },
  },
  plugins: [],
} satisfies Config;
