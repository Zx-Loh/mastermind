# Codemaker class that generates random code on initialization
# Also handles guess evaluation by comparing it to the hidden code
class Codemaker
  attr_reader :code

  # The 6 colors used in mastermind are Red, Green, Blue, Yellow, Orange, Purple
  # For simplicity, we will be shortening each color to its first letter
  def initialize
    # Generates a random code and stores it on init
    @code = []

    @colors = ["R", "G", "B", "Y", "O", "P"]
    4.times do
      random_color = @colors.sample
      @code << random_color
    end
  end
end
