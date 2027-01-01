# Bonfire.Articles

An extension for [Bonfire](https://bonfire.cafe/) for writing and reading long-form articles.

## What it adds

- An article type in the composer, with a title and an optional summary
- Articles shown with their cover image and author
- A "Recent articles" widget for the dashboard
- Federation using the ActivityPub `Article` type, with a preview for apps like Mastodon

Articles are a type of their own, so feeds and search can tell them apart from posts. Everything else (publishing, reading, boundaries, replies) works as it does for posts, and comes from [bonfire_posts](https://github.com/bonfire-networks/bonfire_posts).

## Upgrading

When you first add this extension, a migration turns existing long posts into articles. It takes posts that have a title and more than 888 characters, and aren't replies.

## Copyright and License

Copyright (c) 2026 Bonfire Contributors

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU Affero General Public License as
published by the Free Software Foundation, either version 3 of the
License, or (at your option) any later version.

This program is distributed in the hope that it will be useful, but
WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
Affero General Public License for more details.

You should have received a copy of the GNU Affero General Public
License along with this program.  If not, see <https://www.gnu.org/licenses/>.
