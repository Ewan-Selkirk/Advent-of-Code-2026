require "../file.rb"

def find_known_pattern(line)
  sequence = String.new

  line.split("").each do |char|
    sequence = sequence + char

    if (sequence * (line.length / sequence.length + 1))[0, line.length].eql?(line)
      return sequence.length
    end
  end
end

def find_unknown_pattern(line)
  length = 2
  while true do
    chunks = Array.new
    line.chars.each_slice(length).each { |e| chunks.push(e) }

    blown_chunks = Array.new(length) { Array.new }
    chunks.each { |chunk|
      chunk.each_with_index { |char, index|
        blown_chunks[index].push(char)
      }
    }

    if blown_chunks.all? { |e| e.compact.uniq.size == 1 or (e.compact.uniq.size == 2 and e.compact.uniq.include?('?')) }
      return length
    end

    length = length + 1
  end
end

def part_1(input)
  cost = 0

  input.each do |line|
    split = line.split("")
    if split.all? { |e| e == '?' } or split.clone.delete_if { |e| e == '?' }.uniq.size == 1 then
      cost = cost + 1
    elsif not split.any? { |e| e == '?' } then
      cost = cost + find_known_pattern(line)
    else
      cost = cost + find_unknown_pattern(line)
    end
  end

  cost
end

def part_2(input)
	# There's no fucking way...
	find_unknown_pattern(input.join)
end

example = %w[rgbrgbrgbr ?rv o??v???y ??bg?v?? ??b????? ???]

example_two = %w[rro?? ?g ?g??? ??r????? ??g? ?? yy?v?o ???v b?g?? ?y??v?or ????r?o ?? ????? ?r??v?r]

puts "Part 1 (Example): #{part_1(example)}"
puts "Part 2 (Example): #{part_2(example_two)}"

file = InputFile.new
puts "Part 1: #{part_1(file.get_file)}"
puts "Part 2: #{part_2(file.get_file)}"