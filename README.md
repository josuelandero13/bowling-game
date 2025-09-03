# Bowling Score Calculator

A Ruby implementation of a bowling score calculator that follows the standard ten-pin bowling scoring rules. This program calculates the total score of a bowling game based on the frames provided.

## Features

- Calculates scores for regular frames, spares, and strikes
- Handles bonus points for spares and strikes
- Simple and clean object-oriented design
- Includes test cases for verification

## Requirements

- Ruby 2.7 or higher
- Minitest (included in Ruby standard library)

## Installation

1. Clone this repository:
   ```bash
   git clone <repository-url>
   cd bowling
   ```

2. Ensure you have Ruby installed on your system:
   ```bash
   ruby --version
   ```

## Usage

The program includes a test file with example games. To run the tests:

```bash
ruby test/bowling_test.rb
```

### Example Usage in Code

```ruby
require_relative 'lib/bowling'

# Example 1: Regular game with strike and spare
frames1 = [[5, 3], [10], [4, 6]]
score1 = Bowling.new.calculate_score(frames1)
puts "Score for #{frames1}: #{score1} points"

# Example 2: Game with a strike
frames2 = [[10], [7, 2], [8, 1]]
score2 = Bowling.new.calculate_score(frames2)
puts "Score for #{frames2}: #{score2} points"
```

### Input Format

The `calculate_score` method accepts an array of frames, where each frame is an array of integers representing the number of pins knocked down in each roll.

- Regular frame: `[3, 4]` (3 pins in first roll, 4 in second)
- Spare: `[5, 5]` (5 + 5 = 10 pins total)
- Strike: `[10]` (10 pins in first roll)

## Project Structure

- `lib/bowling.rb`: Main class that calculates the bowling score
- `lib/bowling_points_bonus.rb`: Handles bonus point calculations for spares and strikes
- `test/bowling_test.rb`: Test cases and example usage

## Running Tests

The test file includes example games that demonstrate how to use the calculator. Run the tests with:

```bash
ruby test/bowling_test.rb
```

## Contributing

Feel free to submit issues and enhancement requests.

## License

This project is open source and available under the [MIT License](LICENSE).
