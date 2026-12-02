require "../file.rb"

def part_1(input)
	input.map! { |e| e.to_i }

	ids = {}

	input.each { |id| 
		if ids[id] == nil then
			ids[id] = 1
		else
			ids[id] = ids[id] + 1
		end
	}

	value = 1
	ids.sort_by{|k,v| v}[-3, 3].each { |k, _| value = value * k}
	return value
end

def part_2(input)
	input.map! { |e| e.to_i }

	ids = {}

	input.each { |id| 
		if ids[id] == nil then
			ids[id] = 1
		else
			ids[id] = ids[id] + 1
		end
	}

	value = 1
	ids.sort_by{|k,v| v}[0, 3].each { |k, _| value = value * k}
	return value
end

example = [
	57,
	57,
	55,
	57,
	76,
	78,
	57,
	45,
	43,
	78,
	43,
	76,
	43,
	78,
	57,
	45,
	57,
	76,
	43,
	43,
	76
]

puts "Part 1 (Example): #{part_1(example)}"
puts "Part 2 (Example): #{part_2(example)}"

file = InputFile.new
puts "Part 1: #{part_1(file.get_file)}"
puts "Part 2: #{part_2(file.get_file)}"