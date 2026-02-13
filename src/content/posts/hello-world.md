---
title: "Hello World"
description: "First entry in the Deck of Dwarf devlog. Why this game exists and what to expect here."
pubDate: 2026-02-13
tags: ["meta"]
---

This is the first entry in the **Deck of Dwarf** development log.

## What is Deck of Dwarf?

A game about dwarves and cards. More details coming soon.

## What to expect here

This devlog will cover:

- Design decisions and trade-offs
- Technical deep-dives
- Art and audio progress
- Playtesting notes

Posts will be infrequent but substantive. Subscribe via [RSS](/rss.xml) if that's your thing.

## Tech stack (this site)

Built with [Astro](https://astro.build). Static, fast, no JavaScript shipped to the client unless explicitly needed. Markdown content, dark theme, RSS feed.

```typescript
// the kind of thing you'll see here
const posts = await getCollection("posts");
```

That's it for now. Back to work.
