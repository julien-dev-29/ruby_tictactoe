# Class Board
class Board
  attr_reader :grid

  WIN_COMBOS = [
    [0, 1, 2], [3, 4, 5], [6, 7, 8], # lignes
    [0, 3, 6], [1, 4, 7], [2, 5, 8], # colonnes
    [0, 4, 8], [2, 4, 6] # diagonales
  ].freeze

  def initialize
    @grid = Array.new(9) { |i| (i + 1).to_s }
  end

  def display
    @grid.each_slice(3) do |row|
      puts "-------------"
      puts "| #{row.join(' | ')} |"
    end
    puts "-------------"
  end

  def valid_move?(choice)
    index = choice.to_i - 1
    index.between?(0, 8) && @grid[index] =~ /^\d$/
  end

  def place_symbol(choice, symbol)
    @grid[choice.to_i - 1] = symbol
  end

  def winner?(symbol)
    WIN_COMBOS.any? do |combo|
      combo.all? { |i| @grid[i] == symbol }
    end
  end

  def full?
    @grid.none? { |cell| cell =~ /^\d$/ }
  end
end
