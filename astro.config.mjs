import { defineConfig } from 'astro/config';

import tailwind from '@astrojs/tailwind';
import sitemap from '@astrojs/sitemap';

export default defineConfig({
  site: 'https://beatrixcdn.vercel.app',
  output: 'static',
  integrations: [
    tailwind(),
    // Placeholder blog pages are noindex, so keep them out of the sitemap too.
    sitemap({ filter: (page) => !page.includes('/blog/') && !page.includes('/posts/') && !page.endsWith('/work/') }),
  ],
});