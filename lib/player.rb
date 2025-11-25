# Class Player
class Player
  attr_reader :name, :symbol
  attr_accessor :choice

  def initialize(name, symbol)
    @name = name
    @symbol = symbol
  end
end
