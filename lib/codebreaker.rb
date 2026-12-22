# Codebreak class
# This will be the class representing the player trying to successfully guess the hidden code
class Codebreaker
  attr_accessor :guess_number

  # Initialize with an array to store list of guesses made
  def initialize(human)
    @guess_number = 0
    @guess_history = []
    @human = human
    @colors = ["R", "G", "B", "Y", "O", "P"]
  end

  # Method to obtain a player guess
  def obtain_guess
    guess = if @human
              human_guess
            else
              computer_guess
            end

    @guess_history << guess
    @guess_number += 1

    # Return guess
    guess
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

  # Gets human guess and checks if it is valid
  def human_guess
    guess = ""

    loop do
      print "Please enter a 4 character string as your guess: "
      guess = gets.chomp
      break if valid_guess?(guess)
    end

    # Return guess
    guess
  end

  # Returns computer guess
  def computer_guess
    # For now, returns a random combination of colors without checking previous guesses
    guess = ""

    4.times do
      random_color = @colors.sample
      guess << random_color
    end

    # Print out guess
    puts "Computer guessed #{guess}"

    # Return guess
    guess
  end
end
