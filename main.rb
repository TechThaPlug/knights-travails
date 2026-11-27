# frozen_string_literal: true

require_relative 'lib/knight'

knight = Knight.new

def display_path(path)
  moves = path.length - 1
  move_word = moves == 1 ? 'move' : 'moves'

  puts "You made it in #{moves} #{move_word}! Here's your path:"

  path.each do |position|
    p position
  end
end

puts '========== KNIGHTS TRAVAILS =========='

start_position = [0, 0]
end_position = [7, 7]

puts "\nStarting position: #{start_position}"
puts "Destination: #{end_position}"

path = knight.knight_moves(start_position, end_position)

display_path(path)

puts "\n========== ADDITIONAL EXAMPLES =========="

examples = [
  [[0, 0], [1, 2]],
  [[0, 0], [3, 3]],
  [[3, 3], [0, 0]],
  [[0, 0], [7, 7]]
]

examples.each do |start, destination|
  puts "\nFrom #{start} to #{destination}:"
  display_path(knight.knight_moves(start, destination))
end
