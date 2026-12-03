require_relative '../lib/day02'

describe Day02 do
  describe ".part1" do
    it "returns the solution to part 1" do
      expect(Day02.part1("obbvb")).to eq(16)
      expect(Day02.part1("roygbv")).to eq(11)
      expect(Day02.part1("vbgyor")).to eq(30)
      expect(Day02.part1("vvvvvv")).to eq(35)
    end
  end

  describe ".part2" do
    it "returns the solution to part 2" do
      expect(Day02.part2("rybryb")).to eq(32)
      expect(Day02.part2("vrvbvg")).to eq(33)
      expect(Day02.part2("groovyyoyo")).to eq(55)
      expect(Day02.part2("roygbvroygbvroygbv")).to eq(103)
    end
  end
end
