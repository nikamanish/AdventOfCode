# frozen_string_literal: true

instruction_lines = File.read('input.txt').split("\n")

instructions = {}
instruction_lines.each do |instruction|
  type = ""
  if instruction.include?("is at")
    type = "hardcoded"
  elsif instruction.include?("is between")
    type = "between"
  elsif instruction.include?("from")
    type = "from"
  end

  elements = instruction.split(" ")
  key = elements[0]

  instructions[key] = {
    key: key,
    type: type,
  }
  case type
  when "hardcoded"
    instructions[key][:coords] = elements[3].split(',').map(&:to_i)
  when "between"
    instructions[key][:between] = [elements[3], elements[5]]
  when "from"
    instructions[key][:from] = elements[4]
    instructions[key][:distance] = elements[2].split(',').map(&:to_i)
  end
end

# pp instructions

def find_coord(instructions, item)
  return item[:coords] if item[:coords]

  if item[:type] == "between"
    between_1 = item[:between][0]
    between_2 = item[:between][1]

    between_1_coords = find_coord(instructions, instructions[between_1])
    between_2_coords = find_coord(instructions, instructions[between_2])

    item_coords = [(between_1_coords[0] + between_2_coords[0]) / 2, (between_1_coords[1] + between_2_coords[1]) / 2]
    # pp [item[:key], item[:between], between_1_coords, between_2_coords, item_coords]
    instructions[item[:key]][:coords] = item_coords

    return item_coords
  end

  if item[:type] === "from"
    from = item[:from]

    from_coords = find_coord(instructions, instructions[from])
    item_coords = [from_coords[0] + item[:distance][0], from_coords[1] + item[:distance][1]]
    # pp [item[:key], item[:from], from_coords, item[:distance], item_coords]
    instructions[item[:key]][:coords] = item_coords

    return item_coords
  end
end


initial = instructions["SHOVEL"]
pp initial

pp find_coord(instructions, initial)
# pp instructions