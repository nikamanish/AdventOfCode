# frozen_string_literal: true

connection_lines = File.read('input.txt').split("\n")
raw_connections = connection_lines.map { |conn| conn.split('-').map.with_index { |item, index| index == 1 ? item.split(',').map(&:to_i) : item.to_i } }

connections = {}
raw_connections.each do |conn|
  from = conn[0]
  to = conn[1]

  connections[from] ||= []
  connections[from] = [*connections[from], *to].sort

  to.each do |conn_to|
    connections[conn_to] ||= []
    connections[conn_to] = [*connections[conn_to], from].sort
  end
end

pp connections

def get_applicable_slots(grid, i, j)
  size = grid.length
  [
    [i + 1, j],
    [i, j + 1],
    [i - 1, j],
    [i, j - 1]
  ].reject { |slot| slot[0] >= size || slot[1] >= size || slot[0] < 0 || slot[1] < 0 }
end

def get_ortho_elements(grid, i, j)
  applicable_slots = get_applicable_slots(grid, i, j)

  applicable_slots.map { |slot| grid[slot[0]][slot[1]] }.sort
end

def find_slot(grid)
  grid.each_with_index do |row, index_i|
    row.each_with_index do |ele, index_j|
      return { i: index_i, j: index_j } if ele == 0
    end
  end
end

def valid_move?(grid, connections, i, j, num)
  applicable_slots = get_applicable_slots(grid, i, j)

  return false if connections[num].length != applicable_slots.length

  applicable_slots.all? do |row, col|
    neighbor = grid[row][col]
    neighbor == 0 || connections[num].include?(neighbor)
  end
end

def solve(grid, connections, remaining)
  return true if remaining.length == 0
  slot = find_slot(grid)

  remaining.each do |remaining_num|
    next unless valid_move?(grid, connections, slot[:i], slot[:j], remaining_num)

    grid[slot[:i]][slot[:j]] = remaining_num
    # puts '-------------------'
    # pp slot
    # print_grid grid
    # pp remaining
    # puts '-------------------'

    return true if solve(grid, connections, remaining.reject { |n| n == remaining_num })

    grid[slot[:i]][slot[:j]] = 0
  end

  false
end

def print_grid(grid)
  grid.each do |row|
    puts row.join(' ')
  end
end

def get_grid_center(grid)
  center = (grid.length / 2).ceil
  grid[center][center]
end

nums = connections.keys
grid_size = Math.sqrt(nums.count).to_i
puts grid_size

grid = Array.new(grid_size) { Array.new(grid_size, 0) }
# print_grid grid

if solve(grid, connections, connections.keys)
  print_grid grid
  puts get_grid_center(grid)
else
  puts "GGWP"
end

grid.each_with_index do |row, i|
  row.each_with_index do |ele, j|
    if [1,2,3,2026].include?(ele)
      pp [ele, 66 - i, 60 -j]
    end
  end
end