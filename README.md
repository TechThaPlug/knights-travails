# Knights Travails

A Ruby implementation of a chess knight's shortest path across a standard 8x8 chessboard using Breadth-First Search (BFS).

## Features

- Validates chessboard coordinates.
- Generates all legal knight moves.
- Finds the shortest path between two positions using BFS.
- Prevents revisiting previously explored positions.
- Displays the complete path and number of moves.

## Requirements

- Ruby
- Bundler

## Installation

```bash
git clone https://github.com/TechThaPlug/knights-travails.git
cd knights-travails
bundle install
```

## Run the program

```bash
ruby main.rb
```

## Run tests

```bash
bundle exec rspec
```

## Run RuboCop

```bash
bundle exec rubocop
```

## Project structure

```text
knights-travails/
├── lib/
│   └── knight.rb
├── spec/
│   └── knight_spec.rb
├── main.rb
├── Gemfile
├── Gemfile.lock
├── .rubocop.yml
└── README.md
```

## Algorithm

The project uses Breadth-First Search (BFS) to explore possible knight moves. BFS guarantees that the first path reaching the destination uses the minimum number of moves.

## Author

TechThaPlug
