# frozen_string_literal: true

trace_grid = File.read('input.txt').split("\n").map { |ele| ele.split("") }

# pp trace_grid
# pp trace_grid.length, trace_grid[0].length

POS_MAP = {
  [1,3] => "|",
  [2,4] => "-",
  [1,2] => "L",
  [2,3] => "F",
  [3,4] => "7",
  [1,4] => "J"
}

CONNECTION_MAP = {
  "F" => [2, 3],
  "L" => [1, 2],
  "7" => [3, 4],
  "J" => [1, 4],
  "-" => [2, 4],
  "|" => [1, 3]
}

COUNTER_POS_MAP = {
  1 => 3,
  2 => 4,
  3 => 1,
  4 => 2
}

def get_neighbours(grid, i, j)
  grid_size = grid.length
  positions = [[i - 1, j, 1], [i, j+1, 2], [i+1, j, 3], [i, j-1, 4]]

  final = []
  positions.each do |pos|
    pos_i, pos_j, direction = pos
    next if pos_i >= grid_size || pos_j >= grid_size || pos_i < 0 || pos_j < 0

    # pp [direction, grid[pos_i][pos_j]]
    final << [direction, grid[pos_i][pos_j]]
  end

  final
end

def is_valid_direction(trace, direction)
  return false if trace == "." || trace == "#"

  opposite_direction = COUNTER_POS_MAP[direction]
  CONNECTION_MAP[trace].include?(opposite_direction)
end

def get_possible_candidate(neighbours)
  should_connect = []
  possible_directions = []

  neighbours.each do |direction, trace|
    next if trace == "#"

    if trace == "."
      possible_directions << direction
    elsif is_valid_direction(trace, direction)
      should_connect << direction
      possible_directions << direction
    end
    # pp [should_connect, possible_directions]
  end

  if should_connect.length == 2
    return POS_MAP[should_connect.sort]
  end

  if possible_directions.length == 2
    return POS_MAP[possible_directions.sort]
  end

  nil
end

itr = 0
while true
  changed = false
  itr += 1
  puts itr

  trace_grid.each_with_index do |row, i|
    row.each_with_index do |trace, j|
      next if trace != "."

      neighbours = get_neighbours(trace_grid, i, j)
      candidate = get_possible_candidate(neighbours)
      # pp [neighbours, candidate]

      if candidate
        trace_grid[i][j] = candidate
        changed = true
      end
    end
  end
  # pp trace_grid

  break unless changed
end

pp trace_grid

def find_slot(grid)
  grid.each_with_index do |row, i|
    row.each_with_index do |trace, j|
      return [i, j] if trace == "."
    end
  end

  nil
end

VALID_NEIGHBOUR_MAP = {
  [1, "F"] => ["J", "L", "-", "#", "."],
  [2, "F"] => ["-", "7", "J", "."],
  [3, "F"] => ["J", "L", "|", "."],
  [4, "F"] => ["|", "7", "J", "#", "."],
  [1, "L"] => ["|", "7", "F", "."],
  [2, "L"] => ["-", "7", "J", "."],
  [3, "L"] => ["F", "-", "7", "#", "."],
  [4, "L"] => ["|", "7", "J", "#", "."],
  [1, "J"] => ["|", "7", "F", "."],
  [2, "J"] => ["F", "|", "L", "#", "."],
  [3, "J"] => ["F", "-", "7", "#", "."],
  [4, "J"] => ["L", "-", "F", "."],
  [1, "7"] => ["L", "-", "J", "#", "."],
  [2, "7"] => ["F", "|", "L", "#", "."],
  [3, "7"] => ["|", "L", "J", "."],
  [4, "7"] => ["L", "-", "F", "."],
  [1, "-"] => ["L", "-", "J", "#", "."],
  [2, "-"] => ["J", "-", "7", "."],
  [3, "-"] => ["-", "7", "F", "#", "."],
  [4, "-"] => ["L", "-", "F", "."],
  [1, "|"] => ["7", "F", "|", "."],
  [2, "|"] => ["|", "F", "L", "#", "."],
  [3, "|"] => ["|", "J", "L", "."],
  [4, "|"] => ["J", "|", "7", "#", "."],
}

DIR_MAP = {
  1 => [-1, 0],
  2 => [0, 1],
  3 => [1, 0],
  4 => [0, -1]
}

def is_valid_fit(grid, i, j, trace)
  raw_neighbours = get_neighbours(grid, i, j)
  neighbours = raw_neighbours.to_h

  [1,2,3,4].each do |direction|
    neighbour_trace = neighbours[direction] || "#"
    return false unless VALID_NEIGHBOUR_MAP[[direction, trace]].include?(neighbour_trace)
  end

  true
end

def not_in_loop(grid, start_i, start_j)
  total_valid_steps = grid.flatten.select { |e| e != "#" }.count
  # pp total_valid_steps
  visited = {}

  i = start_i
  j = start_j
  dir = CONNECTION_MAP[grid[i][j]].first

  while true
    visited[[i, j]] = true
    dir_map = DIR_MAP[dir]
    # pp ["before", i, j]

    i += dir_map[0]
    j += dir_map[1]

    return true if grid[i][j] == "."
    if visited[[i, j]]
      return visited.size === total_valid_steps
    end
    # pp [i, j, visited]

    came_here_from_dir = COUNTER_POS_MAP[dir]
    new_trace_dir = CONNECTION_MAP[grid[i][j]]
    dir = new_trace_dir.find { |d| d != came_here_from_dir }
  end
end

def fill_remaining(grid)
  slot = find_slot(grid)
  # pp slot

  return true unless slot

  ["F", "J", "L", "7", "-", "|"].each do |possible_trace|
    i, j = slot
    next unless is_valid_fit(grid, i, j, possible_trace)

    grid[i][j] = possible_trace

    if not_in_loop(grid, i, j)
      return true if fill_remaining(grid)
    end

    # pp "grid_inside", grid
    grid[i][j] = "."
  end

  false
end

fill_remaining(trace_grid)
pp trace_grid

TIME_MAP = {
  "|" => 2,
  "-" => 3,
  "F" => 5,
  "7" => 7,
  "L" => 11,
  "J" => 13
}

def get_trace_time(trace, i, j)
  time = 1

  time += i * 1
  time += j * 1000

  time * TIME_MAP[trace]
end

def calculate_time(grid)
  total_time = 0
  grid.each_with_index do |row, i|
    row.each_with_index do |trace, j|
      next unless TIME_MAP[trace]

      total_time += get_trace_time(trace, i, j)
    end
  end

  total_time
end

time = calculate_time(trace_grid)
pp time
