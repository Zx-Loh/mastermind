# Game class that stores important information about the game state
class Game
  # Initializes the class
  def initialize(codemaker, codebreaker)
    @codemaker = codemaker
    @codebreaker = codebreaker
  end

  # Method to check if game is over
  def game_over?
    return unless @codebreaker.guess_number == 12

    true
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
    # Check if player guessed secret code correctly,
    # Otherwise, provide feedback depending on how many were either:
    # Correct but in the wrong position,
    # Correct and in the correct position
    if player_guess.split("") == secret_code
      true
    else
      provide_guess_feedback(player_guess, secret_code)
    end
  end

  # Method that takes in a guess and returns feedback on the guess
  def provide_guess_feedback(player_guess, secret_code)
    guess = player_guess.split("")
    correct_pos = correct_position(guess, secret_code)
    wrong_pos = incorrect_position(guess, secret_code)

    # Return feedback on the guess
    puts "#{wrong_pos} correct colors but incorrect position"
    puts "#{correct_pos} correct colors and in the correct position"
  end

  # Method that takes in guess and code and returns how many colors are in the code and in the correct position
  def correct_position(guess, secret_code)
    correct_pos = 0
    guess.each_with_index do |color, index|
      correct_pos += 1 if color == secret_code[index]
    end

    correct_pos
  end

  # Method that takes in guess and code and returns how many colors are in the code but in the wrong position
  def incorrect_position(guess, secret_code)
    incorrect_pos = 0
    guess_freq = guess.each_with_object(Hash.new(0)) do |col, dict|
      dict[col] += 1
    end
    code_freq = secret_code.each_with_object(Hash.new(0)) do |col, dict|
      dict[col] += 1
    end

    guess_freq.each do |char, count|
      # Check if secret code includes character
      # If so, return the lower value
      next unless code_freq.include?(char)

      g = count
      c = code_freq[char]
      min_value = [g, c].min
      incorrect_pos += min_value
    end

    incorrect_pos
  end
end
