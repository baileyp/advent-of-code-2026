# Day 02

[Puzzle ↗️](https://adventofcode.com/2026/day/2) |
[Solution](../lib/day02.rb) |
[Spec](../spec/day02_spec.rb) |
[Input](../input/day02.txt)

## Part 1

As a long veteran of Advent of Code, I'm no stranger to "queue rotation" puzzles so this first part was a breeze.

## Part 2

I'm honestly not sure of the _best_ approach here but it seemed trivial to keep a hash of the available program steps
and just decrement as they get chosen. Rotating the queue in the opposite direction was a tidy way of finding the
"farthest" step to choose next.
