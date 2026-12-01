require_relative '../lib/day01'

describe Day01 do
  input = <<~INPUT
    57
    57
    55
    57
    76
    78
    57
    45
    43
    78
    43
    76
    43
    78
    57
    45
    57
    76
    43
    43
76
  INPUT

  describe ".part1" do
    it "returns the solution to part 1" do
      expect(Day01.part1(input)).to eq(186276)
    end
  end

  describe ".part2" do
    it "returns the solution to part 2" do
      expect(Day01.part2(input)).to eq(193050)
    end
  end
end
