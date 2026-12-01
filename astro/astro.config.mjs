import mdx from '@astrojs/mdx';
import { defineConfig } from 'astro/config';

const pagesBase = (process.env.PAGES_BASE || '').replace(/\/+$/, '');

export default defineConfig({
  site: process.env.PAGES_SITE || undefined,
  base: `${pagesBase}/labs`,
  outDir: '../labs',
  output: 'static',
  trailingSlash: 'always',
  build: { assets: 'assets', inlineStylesheets: 'never' },
  integrations: [mdx()],
  devToolbar: { enabled: false },
});
