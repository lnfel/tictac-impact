# frozen_string_literal: true

require "irozuku"

module TictacImpact
  module Constants
    # Toggle debugging
    DEBUG = true

    # Ruby ANSI escape sequence
    CSI = "\e["

    # Game settings
    MIN_PLAYERS = 2
    MAX_PLAYERS = Irozuku::Constants::HEX_COLOR_MAP.transform_keys(&:to_sym).keys.count { |key| ![:black, :white].include?(key) }

    # https://blog.reedsy.com/character-name-generator/language/japanese/
    RANDOM_NAMES = [
      "Sayuri",
      "Misaki",
      "Furukawa",
      "Akihiko",
      "Mika",
      "Minori",
      "Soma",
      "Takao",
      "Tomiko",
      "Toshiyuki",
      "Yuki",
      "Yuriko",
      "Nobuyuki",
      "Hisashi",
      "Mariko",
      "Aoi",
      "Natsumi",
      "Kyo",
      "Kazuo"
    ]

    # https://en.wikipedia.org/wiki/Dingbat
    RANDOM_MARKERS = ("\u2734".."\u2746").to_a
  end
end
