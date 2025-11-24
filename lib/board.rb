# Class Board
class Board
  attr_accessor :arr, :current_player, :player1, :player2

  def initialize(player1, player2)
    @player1 = player1
    @player2 = player2
    @current_player = player1
    @arr = %w[1 2 3 4 5 6 7 8 9]
  end

  def update_board
    puts %(|#{@arr[0]}|#{@arr[1]}|#{@arr[2]}|\n|#{@arr[3]}|#{@arr[4]}|#{@arr[5]}|\n|#{@arr[6]}|#{@arr[7]}|#{@arr[8]}|)
    puts "Enter a number: "
    @current_player.player_choice = gets
    @arr[current_player.player_choice.to_i - 1] = @current_player.name
    switch_player
    update_board
  end

  def switch_player
    @current_player = if @current_player == @player1
                        @player2
                      else
                        @player1
                      end
  end
end
