# Game class that stores important information about the game state
class Game
  # Initializes the class
  def initialize(codemaker, codebreaker)
    @codemaker = codemaker
    @codebreaker = codebreaker
  end

  # Method to check if game is over
  def game_over?
    if @codebreaker.guess_number == 12
      return true
    end
  end
end
