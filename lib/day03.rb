class Day03
  def self.part1(input)
    grid = parse_input(input)
    limit = input.split("\n").count
    square_count = 0

    grid.each do |point|
      col, row = point
      offset = 1

      while offset <= limit do
        if grid.include?([col + offset, row]) && grid.include?([col, row + offset]) && grid.include?([col + offset, row + offset])
          square_count += 1
        end
        offset += 1
      end
    end

    square_count
  end

  def self.part2(input)
    grid = parse_input(input)
    limit = input.split("\n").count
    square_count = 0

    grid.each do |point|
      col, row = point
      offset = 1

      while offset <= limit do
        if grid.include?([col + offset, row]) && grid.include?([col, row + offset]) && grid.include?([col + offset, row + offset])
          square_count += 1
        end
        offset += 1
      end

      row_offset = 1
      while row_offset <= limit - row do
        col_offset = 1
        while col_offset <= limit - col do
          if grid.include?([col + col_offset, row + row_offset]) &&
            grid.include?([col + col_offset - row_offset, row + col_offset + row_offset]) &&
            grid.include?([col - row_offset, row + col_offset])
            square_count += 1
          end
          col_offset += 1
        end
        row_offset += 1
      end
    end

    square_count
  end

  def self.parse_input(input)
    grid = Set.new
    input.split("\n").each_with_index do |line, row|
      line.chars.each_with_index do |char, col|
        if char == "#"
          grid.add([col, row])
        end
      end
    end
    grid.freeze
  end
end
