require "colorize"

# Game class that stores important information about the game state
class Game
  # Initializes the class
  def initialize(codemaker, codebreaker)
    @codemaker = codemaker
    @codebreaker = codebreaker
    @game_over = false
  end

  # Method to check if game is over
  def game_over?
    if @codebreaker.guess_number == 12
      # Display secret code if player does not get the answer
      puts "You ran out of guesses!"
      puts "The code was #{@codemaker.code}"
      return true
    elsif @game_over == true
      return true
    end

    false
  end

  # Method to play one round
  def play_round
    # Obtain player guess
    guess = @codebreaker.obtain_guess

    # Evaluate player guess against secret code
    # Pass a copy of the secret code instead of passing by reference to avoid mutating the original array
    puts "You win!" if evaluate_guess(guess, @codemaker.code)
  end

  # Method to compare player guess against secret code
  def evaluate_guess(player_guess, secret_code)
    # Check if player guessed secret code correctly,
    # Otherwise, provide feedback depending on how many were either:
    # Correct but in the wrong position,
    # Correct and in the correct position
    if player_guess.split("") == secret_code
      @game_over = true
    else
      provide_guess_feedback(player_guess, secret_code)
    end
  end

  # Method that takes in a guess and returns feedback on the guess
  def provide_guess_feedback(player_guess, secret_code)
    guess = player_guess.split("")
    correct_pos = correct_position(guess, secret_code)
    wrong_pos = incorrect_position(guess, secret_code, correct_pos)

    # Return feedback on the guess
    puts "#{wrong_pos} correct colors but incorrect position".colorize(:yellow)
    puts "#{correct_pos} correct colors and in the correct position".colorize(:green)
  end

  # Method that takes in guess and code and returns how many colors are in the code and in the correct position
  def correct_position(guess, secret_code)
    correct_pos = 0
    guess.each_with_index do |color, index|
      # Add 1 to counter for every correct color guess
      next unless color == secret_code[index]

      # Add one to correct_pos counter
      correct_pos += 1

      # Remove original items from both the guess and secret array to avoid double counting
      guess[index] = "X"
      secret_code[index] = "X"
    end

    correct_pos
  end

  # Method that takes in guess and code and returns how many colors are in the code but in the wrong position
  def incorrect_position(guess, secret_code, correct_pos)
    max_incorrect = 4 - correct_pos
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
      next unless code_freq.include?(char) && char != "X"

      g = count
      c = code_freq[char]
      incorrect_pos += [g, c].min
    end

    [incorrect_pos, max_incorrect].min
  end
end
