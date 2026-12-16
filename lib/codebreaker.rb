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

    while player_guess.length != 4
      print "Please enter a 4 character string as your guess: "
      player_guess = gets.chomp
    end

    @guess_number += 1
    puts player_guess
  end
end
