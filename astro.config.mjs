// @ts-check
import { defineConfig } from 'astro/config';
import mdx from '@astrojs/mdx';

// https://astro.build/config
export default defineConfig({
  site: 'https://jailtoncarlos.github.io',
  base: '/sus-atlas',
  integrations: [mdx()],
  build: {
    assets: 'assets',
  },
});
