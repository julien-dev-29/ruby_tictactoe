require_relative "player"
require_relative "board"

# Class Game
class Game
  def initialize
    @player1 = Player.new("Player 1", "X")
    @player2 = Player.new("Player 2", "O")
    @current = @player1
    @board = Board.new
  end

  def play
    loop do
      system("clear") || system("cls")
      @board.display

      puts "#{@current.name}, Choose a cell: "
      choice = gets.chomp

      unless @board.valid_move?(choice)
        puts "Invalid choice"
        sleep(1)
        next
      end

      @board.place_symbol(choice, @current.symbol)

      if @board.winner?(@current.symbol)
        end_game("#{@current.name} wins!")
        break
      elsif @board.full?
        end_game("Draw!")
        break
      end

      switch_player
    end
  end

  private

  def switch_player
    @current = @current == @player1 ? @player2 : @player1
  end

  def end_game(message)
    system("clear") || system("cls")
    @board.display
    puts message
  end
end
