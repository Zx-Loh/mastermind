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
      true
    end
  end

  # Method to play one round
  def play_round
    # Obtain player guess
    guess = @codebreaker.obtain_guess

    # Evaluate player guess against secret code
    puts "You win!" if evaluate_guess(guess, @codemaker.code)
  end

  # Method to compare player guess against secret code
  def evaluate_guess(player_guess, secret_code)
    true if player_guess.split("") == secret_code
  end
end
