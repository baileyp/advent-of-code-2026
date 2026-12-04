# Day 03

[Puzzle ↗️](https://adventofcode.com/2026/day/3) |
[Solution](../lib/day03.rb) |
[Spec](../spec/day03_spec.rb) |
[Input](../input/day03.txt)

## Part 1

Using a Set to store the points made the most sense for this problem because we can check if a point is in the Set in
constant time. Then it was just a matter of walking through the grid and checking for squares by walking out from the
top-left corner of the square down and to the right, counting the number of squares we can make as we go.

## Part 2

Okay, this one was a bit more challenging. Took me a while to figure out what "rotation algorithm" I wanted and
ultimately decided to basically use the same techcnique as part 1 but instead of walking out by the opposite corner, I
I walked out by the adjacent corner. Then it was just math to check if the grid includes all the points.
