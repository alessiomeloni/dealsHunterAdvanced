# dealsHunterAdvanced

> The moment when I discovered foreign keys.

My deals bot worked for one channel, so of course I designed a database for the whole world: many users, many channels, five shops, Telegram, Twitter and Instagram.

The empire stopped at the schema. But it is a good schema.

## Try it

```sh
mysql your_database < SQL/dealsHunter.sql
```

You get six tables: users, channels, settings, keywords, shops and deals. It works on MariaDB LTS.

The bot that inspired it is [offersHound](https://github.com/alessiomeloni/offersHound).

## What changed since then

- Nothing.

The first commit is the code as I wrote it, without keys and personal data. The second commit is the small push that it needed to start again.

## Vintage code, handle with care

I wrote this in 2020, when I was a kid with a lot of enthusiasm and very little experience.
No AI, no autocomplete that thinks for you: only me, a search engine and too many `print()`.

It is not perfect. There are strange names, brave decisions and comments that I would not write today.
But every line was typed by hand, and today almost nobody does that anymore.
So I keep it like an old vinyl record: it crackles a bit, and that is why it is beautiful.
