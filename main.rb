require_relative "lib/codemaker"
require_relative "lib/codebreaker"
require_relative "lib/game"

# Select role
puts "Welcome to Mastermind!"
puts "Please select if you want to be the codemaker or codebreaker."
print "To play as the guessser, type g. To play as the codemaker, type c: "
human = true if gets.chomp.downcase == "g"
computer = !human

# Initialize objects
codemaker = Codemaker.new(human)
codebreaker = Codebreaker.new
game = Game.new(codemaker, codebreaker)

# Main game loop
puts "The objective of this game is to guess a 4 letter secret code made of these colors:"
puts "Red, Green, Blue, Yellow, Orange and Purple"
puts "We will be using the short form in your guesses, represented by the first letter of each color"
game.play_round until game.game_over?
