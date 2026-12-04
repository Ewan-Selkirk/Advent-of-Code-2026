require "../file.rb"

def part_1(input)
	counter = 0
	grid = []

	input.each do |line|
		grid.push(line)
	end

	(0...grid.size - 1).each { |y|
		(0...grid[y].size - 1).each { |x|
			(1...grid[0].size).reverse_each do |i|
				inner_grid = []
				if y + i < grid.size and x + i < grid.size
					inner_grid.push(grid[y][x], grid[y][x + i], grid[y + i][x], grid[y + i][x + i])

					if inner_grid.all? { |e| e == '#' }
						counter = counter + 1
					end
				end
			end
		}
	}

	counter
end

def part_2(input)
	counter = part_1(input)
	grid = []

	input.each do |line|
		grid.push(line)
	end

	# (0...grid.size - 1).each { |y|
	# 	(1...grid[y].size - 1).each { |x|
	# 		(2...grid[0].size).reverse_each do |i|
	# 			inner_grid = []
	# 			if y + i < grid.size and x + i < grid.size
	# 				# inner_grid.push(grid[y][x], grid[y][x + i], grid[y + i][x], grid[y + i][x + i])
	# 				inner_grid.push(grid[y][x],)
	#
	# 				# puts inner_grid.join(", ")
	# 				if inner_grid.all? { |e| e == '#' }
	# 					counter = counter + 1
	# 				end
	# 			end
	# 		end
	# 	}
	# }

	counter
end

# example = [
# 	"#.#.#",
# 	".....",
# 	"#.#.#",
# 	".....",
# 	"#.#.#"
# ]

example = [
	"#####",
	"#####",
	"#####",
	"#####",
	"#####"
]

example_2 = [
	"#######",
	"#######",
	"#######",
	"#######",
	"#######",
	"#######",
	"#######"
]

puts "Part 1 (Example): #{part_1(example)}"
puts "Part 2 (Example): #{part_2(example_2)}"

file = InputFile.new
puts "Part 1: #{part_1(file.get_file)}"
puts "Part 2: #{part_2(file.get_file)}"