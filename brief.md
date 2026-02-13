Astro is a solid choice. Keep the stack tight. Here are the **no-brainers** for your use case (static, markdown, spartan devlog).

---

# Core (Strong Yes)

### 1. `@astrojs/mdx` (even if mostly Markdown)

Gives you:

* Markdown + optional JSX components
* Custom components inside posts (callouts, diagrams, embeds)

You may not need MDX now — you probably will later.

---

### 2. `@astrojs/sitemap`

* Auto-generates sitemap.xml
* Zero maintenance
* Helps indexing

Cheap win.

---

### 3. RSS (Astro’s built-in RSS support)

Astro supports RSS via `@astrojs/rss`.

Use it.
Takes minutes.
Future-proofs distribution.

---

### 4. Image optimization (`astro:assets`)

Use Astro’s built-in image handling.

* Optimized sizes
* Lazy loading
* Format switching (webp/avif)
* Avoid layout shift

This matters more than it seems for polish.

---

# High-Value Additions

### 5. Shiki (syntax highlighting)

Astro uses Shiki by default via Markdown config.

If you're writing technical posts:

* Make code blocks readable
* Avoid client-side highlighters

Server-side highlighting = clean + fast.

---

### 6. Canonical + Open Graph meta

Either:

* write a small layout component yourself
  or
* use a lightweight SEO helper

You want:

* og:title
* og:description
* og:image
* twitter card tags
* canonical URL

This is essential for link previews.

---

### 7. Draft support via content collections

Use Astro Content Collections.

Define:

```ts
type: "devlog" | "design" | "architecture"
draft: boolean
date: Date
```

This:

* prevents accidental publishing
* gives structure
* scales cleanly

---

# Optional but Sensible

### 8. Plausible (script include)

No heavy plugin needed.
Just embed script in layout.

Do not overthink analytics.

---

### 9. RSS-to-email automation (external)

If using Buttondown:

* auto-import RSS feed
* no manual newsletter work

Keep email dumb and automated.

---

# What You Do NOT Need

* Tailwind plugin (unless you want it)
* Comment systems
* CMS
* Headless backend
* Auth
* Search (early on)

This is not a content farm.

---

# Structural Advice (More Important Than Plugins)

Design your content structure intentionally:

```
/posts/
/design/
/architecture/
/combat/
/networking/
```

Or use tags and a single `/posts/`.

Consistency matters more than taxonomy purity.

---

# One Smart Future-Proofing Move

Create a reusable `PostLayout` component that handles:

* Title
* Date
* Tags
* Hero image (optional)
* Reading time (optional)
* Share preview metadata

Centralize it now. You will refactor less later.

---

# Minimal Viable Feature Checklist

Before launch:

* [ ] RSS feed works
* [ ] Sitemap works
* [ ] OG preview renders correctly on Discord/Twitter
* [ ] Mobile layout clean
* [ ] Images optimized
* [ ] About page exists
* [ ] One real post published

That’s it.

---

If you want, next we can:

* outline your file structure
* draft your `content.config.ts`
* or write your About page positioning in one tight paragraph

