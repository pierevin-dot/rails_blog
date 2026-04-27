# Rails Blog App

A simple blog application built with Ruby on Rails. Users can create, read, update, and delete blog posts.

---

## Requirements

Make sure you have the following installed before running the project:

- [Ruby](https://rubyinstaller.org/downloads/) (version 4.0 or higher)
- [Rails](https://rubyonrails.org/) (version 8.1 or higher)
- [Bundler](https://bundler.io/)
- [Git](https://git-scm.com/)
- [SQLite3](https://www.sqlite.org/) (included with Rails by default)

---

## Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/pierevin-dot/rails_blog.git
cd rails_blog
```

### 2. Install dependencies

```bash
bundle install
```

### 3. Set up the database

```bash
rails db:migrate
```

### 4. Start the server

```bash
rails server
```

### 5. Open in your browser

Visit **http://localhost:3000** to view the app.

---

## Features

- Home page with a welcome message and link to all posts
- Create, edit, and delete blog posts
- Clean green-themed styling

## Project Structure

| Folder | Description |
|---|---|
| `app/models` | Data logic (Post model) |
| `app/views` | HTML pages (ERB templates) |
| `app/controllers` | App logic connecting data to pages |
| `config/routes.rb` | URL routing |
| `db/` | Database files and migrations |

---

## Built With

- [Ruby on Rails](https://rubyonrails.org/)
- SQLite3 (database)
- HTML/CSS (styling)

---

## Author

**pierevin-dot** — [github.com/pierevin-dot](https://github.com/pierevin-dot)
