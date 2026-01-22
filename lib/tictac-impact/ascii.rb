# frozen_string_literal: true

module TictacImpact
  module Ascii
    ##
    # Box Drawing unicode mapping
    # - down right (┏)
    # - down left (┓)
    # - up right (┗)
    # - up left (┛)
    # - horizontal (━)
    # - vertical (┃)
    # - down horizontal (┳)
    # - up horizontal (┻)
    # - vertical right (┣)
    # - vertical left (┫)
    # - vertical horizontal (╋)
    #
    # There are more of these unicode symbols. See [Wikipedia: Box Drawing](https://en.wikipedia.org/wiki/Box_Drawing)
    BOX_DRAWING = {
      heavy: {
        down_right: "\u250F",
        down_left: "\u2513",
        up_right: "\u2517",
        up_left: "\u251B",
        horizontal: "\u2501",
        vertical: "\u2503",
        down_horizontal: "\u2533",
        up_horizontal: "\u253B",
        vertical_right: "\u2523",
        vertical_left: "\u252B",
        vertical_horizontal: "\u254B"
      }
    }

    def self.box(type = :heavy)
      BOX_DRAWING.fetch(type)
    end
  end
end
