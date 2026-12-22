require_relative "lib/codemaker"
require_relative "lib/codebreaker"
require_relative "lib/game"

# Initialize objects
codemaker = Codemaker.new
codebreaker = Codebreaker.new
game = Game.new(codemaker, codebreaker)

# Main game loop
game.play_round until game.game_over?
