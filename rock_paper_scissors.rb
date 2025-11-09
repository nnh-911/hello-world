#!/usr/bin/env ruby

# Rock Paper Scissors Game
# A simple command-line game where you play against the computer

class RockPaperScissors
  CHOICES = ['rock', 'paper', 'scissors']

  def initialize
    @player_score = 0
    @computer_score = 0
    @ties = 0
  end

  def play
    puts "\n🎮 Welcome to Rock Paper Scissors! 🎮"
    puts "=" * 40

    loop do
      display_score
      player_choice = get_player_choice

      break if player_choice == 'quit'

      computer_choice = get_computer_choice

      display_choices(player_choice, computer_choice)
      determine_winner(player_choice, computer_choice)

      puts "\nPlay again? (yes/no)"
      break unless gets.chomp.downcase.start_with?('y')
    end

    display_final_score
    puts "\nThanks for playing! 👋"
  end

  private

  def get_player_choice
    puts "\nChoose your weapon:"
    puts "  [r] Rock"
    puts "  [p] Paper"
    puts "  [s] Scissors"
    puts "  [q] Quit"
    print "\nYour choice: "

    input = gets.chomp.downcase

    case input
    when 'r', 'rock'
      'rock'
    when 'p', 'paper'
      'paper'
    when 's', 'scissors'
      'scissors'
    when 'q', 'quit'
      'quit'
    else
      puts "Invalid choice! Please try again."
      get_player_choice
    end
  end

  def get_computer_choice
    CHOICES.sample
  end

  def display_choices(player, computer)
    puts "\n" + "-" * 40
    puts "You chose: #{player.upcase}"
    puts "Computer chose: #{computer.upcase}"
    puts "-" * 40
  end

  def determine_winner(player, computer)
    if player == computer
      @ties += 1
      puts "🤝 It's a tie!"
    elsif wins?(player, computer)
      @player_score += 1
      puts "🎉 You win this round!"
    else
      @computer_score += 1
      puts "💻 Computer wins this round!"
    end
  end

  def wins?(player, computer)
    (player == 'rock' && computer == 'scissors') ||
    (player == 'paper' && computer == 'rock') ||
    (player == 'scissors' && computer == 'paper')
  end

  def display_score
    puts "\n📊 SCORE 📊"
    puts "You: #{@player_score} | Computer: #{@computer_score} | Ties: #{@ties}"
  end

  def display_final_score
    puts "\n" + "=" * 40
    puts "FINAL SCORE"
    puts "=" * 40
    puts "You: #{@player_score}"
    puts "Computer: #{@computer_score}"
    puts "Ties: #{@ties}"

    if @player_score > @computer_score
      puts "\n🏆 You are the CHAMPION! 🏆"
    elsif @computer_score > @player_score
      puts "\n💻 Computer wins the match!"
    else
      puts "\n🤝 It's a tie overall!"
    end
  end
end

# Start the game
game = RockPaperScissors.new
game.play
