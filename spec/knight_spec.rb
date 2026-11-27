# frozen_string_literal: true

require_relative '../lib/knight'

RSpec.describe Knight do
  subject(:knight) { described_class.new }

  describe '#valid_position?' do
    it 'accepts positions inside the board' do
      expect(knight.valid_position?([0, 0])).to be true
      expect(knight.valid_position?([7, 7])).to be true
    end

    it 'rejects positions outside the board' do
      expect(knight.valid_position?([-1, 0])).to be false
      expect(knight.valid_position?([8, 7])).to be false
    end

    it 'rejects malformed positions' do
      expect(knight.valid_position?([1])).to be false
      expect(knight.valid_position?([1, 2, 3])).to be false
      expect(knight.valid_position?(['a', 2])).to be false
    end
  end

  describe '#possible_moves' do
    it 'returns two legal moves from a corner' do
      expect(knight.possible_moves([0, 0])).to contain_exactly(
        [2, 1],
        [1, 2]
      )
    end

    it 'returns eight legal moves from the center' do
      expect(knight.possible_moves([3, 3]).length).to eq(8)
    end

    it 'rejects an invalid position' do
      expect { knight.possible_moves([-1, 0]) }
        .to raise_error(ArgumentError)
    end
  end

  describe '#knight_moves' do
    it 'returns a path when the destination is one move away' do
      expect(knight.knight_moves([0, 0], [1, 2]))
        .to eq([[0, 0], [1, 2]])
    end

    it 'returns the starting position when start equals destination' do
      expect(knight.knight_moves([3, 3], [3, 3]))
        .to eq([[3, 3]])
    end

    it 'finds a shortest path in two moves' do
      path = knight.knight_moves([0, 0], [3, 3])

      expect(path.length - 1).to eq(2)
    end

    it 'finds a shortest path across the board' do
      path = knight.knight_moves([0, 0], [7, 7])

      expect(path.length - 1).to eq(6)
    end

    it 'only uses legal knight moves' do
      path = knight.knight_moves([0, 0], [7, 7])

      path.each_cons(2) do |first, second|
        expect(knight.possible_moves(first)).to include(second)
      end
    end

    it 'rejects invalid starting and ending positions' do
      expect { knight.knight_moves([-1, 0], [7, 7]) }
        .to raise_error(ArgumentError)

      expect { knight.knight_moves([0, 0], [8, 7]) }
        .to raise_error(ArgumentError)
    end
  end
end
