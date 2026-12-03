class Day02
  def self.part1(input)
    waypoints = 'roygbv'.chars.to_a.map(&:to_s)

    distance = 0
    input.strip.chars.map(&:to_s).each do |char|
      if waypoints[0] == char
        waypoints.rotate!(1)
        distance += 1
      end

      while waypoints[0] != char
        waypoints.rotate!(1)
        distance += 1
      end
    end
    distance
  end

  def self.part2(input)
    waypoints = 'roygbv'.chars.to_a
    program = {'r' => 0, 'o' => 0, 'y' => 0, 'g' => 0, 'b' => 0, 'v' => 0}.merge(input.strip.chars.tally)
    new_program = []

    at = waypoints[0]

    while program.values.sum > 0
      6.times do |i|
        if program[at] > 0
          program[at] -= 1
          new_program << at
          break
        end
        waypoints.rotate!(-1)
        at = waypoints[0]
      end
    end

    part1(new_program.join)
  end
end
