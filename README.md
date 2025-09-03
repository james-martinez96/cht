# Universal `cht.sh` Wrapper

A **robust Bash wrapper for [cht.sh](https://cht.sh/)** with interactive topic selection, automatic query formatting, and fallback support. Perfect for quickly accessing cheat sheets from the terminal.

---

## Features

- Fetch full cheat sheets by topic.
- Query specific questions with multiple words.
- Interactive topic selection using **fzf**.
- Supports subtopics like `awk/:learn`.
- Automatic fallback for queries with spaces or special characters.
- Works even if no query is provided (fetches full cheat sheet).

---

## Installation

1. **Clone the repository** (or copy the script):

```bash
git clone https://github.com/james-martinez96/cht.git
cd cht

    Make the script executable:

chmod +x cht.sh

    (Optional) Add to PATH:

sudo mv cht.sh /usr/local/bin/cht

Now you can run cht from anywhere.
Usage

cht [topic] [query...]

Examples

# Full cheat sheet
cht python

# Specific query
cht python append file

# Node.js async/await
cht nodejs async await

# AWK subtopic
cht awk :learn

# Interactive topic selection
# does not work yet...
cht --fzf

Requirements

    Bash 4+

    curl

    fzf (for interactive selection)

---
