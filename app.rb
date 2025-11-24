require_relative "lib/board"
require_relative "lib/player"
player1 = Player.new("X")
player2 = Player.new("O")
board = Board.new(player1, player2)
board.update_board
