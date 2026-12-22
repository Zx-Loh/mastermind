require_relative "lib/codemaker"
require_relative "lib/codebreaker"
require_relative "lib/game"

# Initialize objects
codemaker = Codemaker.new
codebreaker = Codebreaker.new
game = Game.new(codemaker, codebreaker)

# Main game loop
puts "Welcome to Mastermind!"
puts "The objective of this game is to guess a 4 letter secret code made of these colors:"
puts "Red, Green, Blue, Yellow, Orange and Purple"
puts "We will be using the short form in your guesses, represented by the first letter of each color"
game.play_round until game.game_over?
