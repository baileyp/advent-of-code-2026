class Day01
  def self.part1(input)
    counts = input.split("\n").map(&:to_i).tally

    counts.sort_by { |_key, value| value }.to_h.keys.last(3).reduce(:*)
  end

  def self.part2(input)
    counts = input.split("\n").map(&:to_i).tally

    counts.sort_by { |_key, value| value }.to_h.keys.first(3).reduce(:*)
  end
end