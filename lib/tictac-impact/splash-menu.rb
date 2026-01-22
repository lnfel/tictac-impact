# frozen_string_literal: true

require "irozuku"
require_relative "navigation"
require_relative "screen"
require_relative "ascii"

module TictacImpact
  module SplashMenu
    ##
    # Game's title in ascii art
    # Font: DOS Rebel
    #
    # See [Asciiart.eu - Text to ASCII](https://www.asciiart.eu/text-to-ascii-art)
    def self.title
      <<~SPLASH.split("\n").map { |line| line.center(Screen.winsize[:cols] - 2) }.join("\n")
         ███████████  ███            █████                           
         ░█░░░███░░░█ ░░░            ░░███                            
         ░   ░███  ░  ████   ██████  ███████    ██████    ██████      
             ░███    ░░███  ███░░███░░░███░    ░░░░░███  ███░░███     
             ░███     ░███ ░███ ░░░   ░███      ███████ ░███ ░░░      
             ░███     ░███ ░███  ███  ░███ ███ ███░░███ ░███  ███     
             █████    █████░░██████   ░░█████ ░░████████░░██████      
           ░░░░░    ░░░░░  ░░░░░░     ░░░░░   ░░░░░░░░  ░░░░░░       
                                                                    
         █████                                               █████   
         ░░███                                               ░░███    
         ░███  █████████████   ████████   ██████    ██████  ███████  
         ░███ ░░███░░███░░███ ░░███░░███ ░░░░░███  ███░░███░░░███░   
         ░███  ░███ ░███ ░███  ░███ ░███  ███████ ░███ ░░░   ░███    
         ░███  ░███ ░███ ░███  ░███ ░███ ███░░███ ░███  ███  ░███ ███
         █████ █████░███ █████ ░███████ ░░████████░░██████   ░░█████ 
         ░░░░░ ░░░░░ ░░░ ░░░░░  ░███░░░   ░░░░░░░░  ░░░░░░     ░░░░░  
                               ░███                                  
                               █████                                 
                               ░░░░░                                  
      SPLASH
    end

    def self.start_prompt
      start_prompt = "Press enter to start".center(Screen.winsize[:cols] - 2)
      start_prompt.prepend(Irozuku.bold.yellow(Ascii.box[:vertical]))
      start_prompt << Irozuku.bold.yellow(Ascii.box[:vertical])
    end

    ##
    # Draw splash screen menu
    def self.draw
      Screen.clear
      print Irozuku.bold.yellow(top_border), "\n"
      bordered_title = title.split("\n").map do |line|
        line = line.prepend(Ascii.box[:vertical])
        line << Ascii.box[:vertical]
        line
      end
      print Irozuku.bold.yellow(bordered_title.join("\n")), "\n"
      print Irozuku.bold(start_prompt), "\n"
      print title.split("\n").count
      Navigation.move_to(Screen.winsize[:rows] - 1)
      Navigation.move_to(Screen.winsize[:rows])
      print Irozuku.bold.yellow(bottom_border), "\n"
    end

    ##
    # Not implemented
    # See [tty-box](https://github.com/piotrmurach/tty-box)
    def self.frame

    end

    def self.top_border
      horizontal_lines_width = Screen.winsize[:cols] - 2
      Ascii.box[:down_right] + Ascii.box[:horizontal] * horizontal_lines_width + Ascii.box[:down_left]
    end

    def self.bottom_border
      horizontal_lines_width = Screen.winsize[:cols] - 2
      Ascii.box[:up_right] + Ascii.box[:horizontal] * horizontal_lines_width + Ascii.box[:up_left]
    end

    def self.empty_line_border
      content_width = Screen.winsize[:cols] - 2
      Ascii.box[:vertical] + " " * content_width + Ascii.box[:vertical]
    end

    def self.center(text)
      screen = Screen.winsize
      text.split("\n").map { |line| line.center(screen[:cols]) }.join("\n")
    end
  end
end
