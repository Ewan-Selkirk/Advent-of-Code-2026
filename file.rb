class InputFile
	def initialize(filename = "input")
		@filename = filename
	end

	def get_file
		lines = []
		File.open("#{@filename}", "r") do |f|
			f.each_line do |line|
				lines.push(line.gsub("\n", "").to_i)
			end
		end

		return lines
	end
end