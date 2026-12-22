# Codemaker class that generates random code on initialization
# Also handles guess evaluation by comparing it to the hidden code
class Codemaker
  # The 6 colors used in mastermind are Red, Green, Blue, Yellow, Orange, Purple
  # For simplicity, we will be shortening each color to its first letter
  def initialize(human)
    # Generates a random code and stores it on init
    @code = []

    # Create secret code
    generate_code(human)

    puts @code
  end

  # Method that generates code depending on whether codemaker is human or computer controlled
  def generate_code(human)
    # If human, get code from manual input
    if human == true
      print "Please enter the secret code: "
      @code = gets.chomp.split("")

    # Otherwise, randomly generate code
    else
      @colors = ["R", "G", "B", "Y", "O", "P"]
      4.times do
        random_color = @colors.sample
        @code << random_color
      end
    end
  end

  # Pass a copy of the code array when called to avoid mutating the original array
  def code
    @code.dup
  end
end
