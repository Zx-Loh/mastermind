# Codemaker class that generates random code on initialization
# Also handles guess evaluation by comparing it to the hidden code
class Codemaker
  # The 6 colors used in mastermind are Red, Green, Blue, Yellow, Orange, Purple
  # For simplicity, we will be shortening each color to its first letter
  def initialize(human)
    # Generates a random code and stores it on init
    @code = []
    @colors = ["R", "G", "B", "Y", "O", "P"]

    # Create secret code
    generate_code(human)

    puts @code
  end

  # Method that generates code depending on whether codemaker is human or computer controlled
  def generate_code(human)
    # If human, get code from manual input
    if human == true
      human_code
    # Otherwise, randomly generate code
    else
      random_code
    end
  end

  # Pass a copy of the code array when called to avoid mutating the original array
  def code
    @code.dup
  end

  # Method to check if the secret code input is valid
  def valid_code?(code)
    if code.length != 4
      puts "Code must be 4 characters long"
      return false
    end

    code.each do |char|
      unless @colors.include? char
        puts "Code does not contain valid color string"
        return false
      end
    end

    true
  end

  # Get human input code and ensure its a valid input
  def human_code
    loop do
      print "Please enter a secret code: "
      @code = gets.chomp.split("")
      break if valid_code?(@code)
    end
  end

  # Generate random secret code automatically
  def random_code
    4.times do
      random_color = @colors.sample
      @code << random_color
    end
  end
end
