# frozen_string_literal: true

require "io/console"

module TictacImpact
  # https://github.com/piotrmurach/tty-cursor/blob/master/lib/tty/cursor.rb
  module Navigation
    def self.get_char_or_sequence(io)
      if io.ready?
        result = io.sysread(1)
        while (TictacImpact::Constants::CSI.start_with?(result) ||
                (result.start_with?(TictacImpact::Constants::CSI) &&
                  !result.codepoints[-1].between?(64, 126))) &&
            (next_char = get_char_or_sequence(io))
          result << next_char
        end
        result
      end
    end

    def self.move_up
      print "#{TictacImpact::Constants::CSI}2A"
    end

    def self.move_down
      print "#{TictacImpact::Constants::CSI}2B"
    end

    def self.move_right
      print "#{TictacImpact::Constants::CSI}4C"
    end

    def self.move_left
      print "#{TictacImpact::Constants::CSI}4D"
    end

    def self.move_to(row = 1, col = 1)
      print "#{TictacImpact::Constants::CSI}#{row};#{col}H"
    end

    def self.home
      print "\r"
    end

    # https://github.com/piotrmurach/tty-cursor/blob/master/lib/tty/cursor.rb#L70-L73
    # def self.move_to_relative(row = 0, col = 0)
    #   print "#{TictacImpact::Constants::CSI}"
    # end

    def self.cursor_position
      "#{TictacImpact::Constants::CSI}6n"
    end

    # https://gist.github.com/egwspiti/593e13664071e35385ac
    def self.current_position
      query_result = ""

      $stdin.raw do |io|
        $stdout << cursor_position
        $stdout.flush
        while (c = io.getc) != "R"
          query_result << c if c
        end
      end

      data = query_result.match(/(?<row>\d+);(?<col>\d+)/)

      {
        row: data[:row].to_i,
        col: data[:col].to_i
      }
    end

    def self.save
      print "#{TictacImpact::Constants::CSI}s"
    end

    def self.restore
      print "#{TictacImpact::Constants::CSI}u"
    end

    def self.clear_line_after
      print "#{TictacImpact::Constants::CSI}0K"
    end
  end
end
