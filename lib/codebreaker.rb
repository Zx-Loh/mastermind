# Codebreak class
# This will be the class representing the player trying to successfully guess the hidden code
class Codebreaker
  attr_accessor :guess_number

  # Initialize with an array to store list of guesses made
  def initialize
    @guess_number = 0
    @guess_history = []
  end

  # Method to obtain a player guess
  def obtain_guess
    player_guess = ""

    until valid_guess?(player_guess)
      print "Please enter a 4 character string as your guess: "
      player_guess = gets.chomp
    end

    @guess_history << player_guess
    @guess_number += 1

    # Return player_guess
    player_guess
  end

  # Method to check whether a given player guess is valid
  def valid_guess?(guess)
    colors = "RGBYOP"

    return false if guess.length != 4

    guess.split("").each do |char|
      return false unless colors.include? char
    end

    true
  end
end
