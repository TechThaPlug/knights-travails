# frozen_string_literal: true

# Represents a knight moving on an 8x8 chessboard.
class Knight
  MOVES = [
    [2, 1],
    [2, -1],
    [-2, 1],
    [-2, -1],
    [1, 2],
    [1, -2],
    [-1, 2],
    [-1, -2]
  ].freeze

  BOARD_SIZE = 8

  def valid_position?(position)
    position.is_a?(Array) &&
      position.length == 2 &&
      position.all? do |coordinate|
        coordinate.is_a?(Integer) &&
          coordinate.between?(0, BOARD_SIZE - 1)
      end
  end

  def possible_moves(position)
    raise ArgumentError, 'Invalid starting position' unless valid_position?(position)

    MOVES.filter_map do |move|
      next_position = [
        position[0] + move[0],
        position[1] + move[1]
      ]

      next_position if valid_position?(next_position)
    end
  end

  def knight_moves(start_position, end_position)
    validate_positions(start_position, end_position)

    queue = [[start_position]]
    visited = [start_position]

    until queue.empty?
      path = queue.shift
      current_position = path.last

      return path if current_position == end_position

      possible_moves(current_position).each do |next_position|
        next if visited.include?(next_position)

        visited << next_position
        queue << (path + [next_position])
      end
    end
  end

  private

  def validate_positions(start_position, end_position)
    return if valid_position?(start_position) && valid_position?(end_position)

    raise ArgumentError, 'Start and end positions must be valid board coordinates'
  end
end
