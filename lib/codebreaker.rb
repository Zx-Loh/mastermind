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

    loop do
      print "Please enter a 4 character string as your guess: "
      player_guess = gets.chomp
      break if valid_guess?(player_guess)
    end

    @guess_history << player_guess
    @guess_number += 1

    # Return player_guess
    player_guess
  end

  # Method to check whether a given player guess is valid
  def valid_guess?(guess)
    colors = "RGBYOP"

    if guess.length != 4
      puts "Guess must be 4 characters long"
      return false
    end

    guess.split("").each do |char|
      unless colors.include? char
        puts "Guess does not contain valid color string"
        return false
      end
    end

    true
  end
end
