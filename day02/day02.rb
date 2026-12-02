require "../file.rb"

$sequence = ["r", "o", "y", "g", "b", "v"]

def get_distance(pos, dest)
	counter = 0

	while pos != dest
		counter = counter + 1
		next_pos = $sequence[($sequence.find_index(pos) + counter) % $sequence.size]

		if next_pos == dest then pos = next_pos end
	end

	if counter == 0 then counter = $sequence.size end

	return counter, pos
end

def part_1(input)
	if input.is_a?(Array) then 
		if input.size <= 2 then
			input = input[0].split("")
		end
	else
		input = input.split("")
	end

	current_pos = "r"
	distance = 0

	input.each do |waypoint|
		counter, current_pos = get_distance(current_pos, waypoint)
		distance = distance + counter
	end
		
	return distance
end

def part_2(input)
	if input.is_a?(Array) then 
		input = input[0].split("")
	else
		input = input.split("")
	end

	distances = {"r" => 1, "o" => 2, "y" => 3, "g" => 4, "b" => 5, "v" => 6}
	current_pos = "r"
	distance = 0

	input.sort! do |a, b| 
		get_distance(current_pos, b) <=> get_distance(current_pos, a)
	end

	return part_1(input)
end

example = "obbvb"
# example = "roygbv"
# example = "vbgyor"
# example = "vvvvvv"
# example = "rybryb"

puts "Part 1 (Example): #{part_1(example)}"
puts "Part 2 (Example): #{part_2(example)}"

file = InputFile.new
puts "Part 1: #{part_1(file.get_file)}"
puts "Part 2: #{part_2(file.get_file)}"