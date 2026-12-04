require_relative '../lib/day03'

describe Day03 do
  input_1 = <<~INPUT
    #.###
    .##.#
    ##.##
    .#.#.
    .##.#
  INPUT

  input_2 = <<~INPUT
    #.#.#
    .....
    #.#.#
    .....
    #.#.#
  INPUT

  input_3 = <<~INPUT
    .##..
    .##.#
    .....
    #.##.
    ..##.
  INPUT

  input_4 = <<~INPUT
    #####
    #####
    #####
    #####
    #####
  INPUT

  input_5 = <<~INPUT
    #..#..#
    .......
    .......
    #..#..#
    .......
    .......
    #..#..#
  INPUT

  input_6 = <<~INPUT
    #######
    #######
    #######
    #######
    #######
    #######
    #######
  INPUT

  describe ".part1" do
    it "returns the solution to part 1" do
      expect(Day03.part1(input_1)).to eq(1)
      expect(Day03.part1(input_2)).to eq(5)
      expect(Day03.part1(input_3)).to eq(2)
      expect(Day03.part1(input_4)).to eq(30)
    end
  end

  describe ".part2" do
    it "returns the solution to part 2" do
      expect(Day03.part2(input_5)).to eq(6)
      expect(Day03.part2(input_6)).to eq(196)
    end
  end
end
