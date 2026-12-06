
# Beatrix Intan Cendana

![Astro Logo](https://astro.build/assets/press/astro-icon-dark.png)

**Astro** | ⚡️ _Build fast, content-focused websites with ease!_

## Table of Contents

1. [Overview](#overview)
2. [Features](#features)
3. [Getting Started](#getting-started)
4. [Prerequisites](#prerequisites)
5. [Installation](#installation)
6. [Usage](#usage)
7. [Configuration](#configuration)
8. [Deployment](#deployment)
9. [Contributing](#contributing)
10. [License](#license)

---

## Overview

This project is built using **Astro**, a modern framework that enables fast static site generation. Astro combines the best of React, Vue, Svelte, and other frameworks to create performant websites with minimal JavaScript.

### Purpose

Provide a brief description of what your project does and its purpose.

Example:  
"_This project is a personal portfolio site designed to showcase my portfolio._"

---

## Features

- **Blazing fast** static site generation
- **Zero JavaScript by default** - ships minimal JS for great performance
- **SSR (Server-Side Rendering)** capabilities
- **MDX Support** - Write Markdown with JSX components
- **Built-in support for React, Vue, Svelte, and more**
- **Tailwind CSS** integration for utility-first styling (if applicable)
- **SEO Optimized** with best practices

---

## Getting Started

**Baru pertama kali? Baca [Panduan menjalankan di komputer](RUN-LOCAL.md).** Isinya langkah dari nol, termasuk skrip sekali klik untuk Windows, macOS, dan Linux.

### Prerequisites

- [Node.js](https://nodejs.org/) LTS, versi **18 atau lebih baru**
- npm (ikut terpasang bersama Node.js)
- Git (opsional, untuk clone dan update)

### One-click scripts

| Sistem | Jalankan |
|---|---|
| Windows | klik dua kali `start-local.bat` |
| macOS | klik dua kali `start-local.command` |
| Linux | `./start-local.sh` |

Skrip otomatis mengecek Node.js, memasang dependency saat pertama kali, menyalakan server, dan membuka `http://localhost:4321`.

### Manual

```bash
git clone https://github.com/rianAnugrah/beatrix-personal-site.git
cd beatrix-personal-site
npm install
npm run dev
```

Situs berjalan di `http://localhost:4321`.

---

## Build

```bash
npm run build    # hasil siap online ada di dist/
npm run preview  # mengecek hasil build seperti versi online
```

---

## Configuration

Astro uses a configuration file (`astro.config.mjs`). Here are a few key settings you might want to customize:

- **`buildOptions`**: Configure where Astro outputs the build.
- **`site`**: Set your site's URL (used for SEO and RSS generation).
- **`integrations`**: Add Astro integrations like Tailwind, Svelte, etc.

Check out the [Astro Documentation](https://docs.astro.build) for more detailed configuration options.

---

## Deployment

Situs ini terhubung ke Vercel: setiap push ke branch `main` otomatis dideploy ke https://beatrixcdn.vercel.app. Untuk deploy manual:

1. Build dulu:
   ```bash
   npm run build
   ```

2. Unggah folder `dist/` ke hosting pilihan (Vercel, Netlify, dan lainnya).

Panduan lengkap: [Astro deployment guide](https://docs.astro.build/en/guides/deploy/).

---

## Contributing

Contributions are what make the open-source community an amazing place to learn, inspire, and create. Any contributions you make are **greatly appreciated**.

1. Fork the Project.
2. Create your Feature Branch: (`git checkout -b feature/YourFeature`).
3. Commit your Changes: (`git commit -m 'Add some YourFeature'`).
4. Push to the Branch: (`git push origin feature/YourFeature`).
5. Open a Pull Request.

---

## License

Distributed under the MIT License. See `LICENSE` for more information.

---

## Acknowledgements

- [Astro Docs](https://docs.astro.build)
- [Tailwind CSS](https://tailwindcss.com/) (if used)
- [React](https://reactjs.org/) (if used)
- [FontAwesome](https://fontawesome.com/) (if used)

---

## Important Notes

- [Breakpoint] 

|mobile|tablet  portrait|tablet landscape|desktop|
|------|----------------|----------------|-------|
|default                |        lg      |  xl   |