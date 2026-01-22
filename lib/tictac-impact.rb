# frozen_string_literal: true

require_relative "tictac-impact/version"
require_relative "tictac-impact/splash-menu"
require_relative "tictac-impact/ascii"
require_relative "tictac-impact/screen"

module TictacImpact
  class Error < StandardError; end

  def self.start
    print SplashMenu.title
  end
end
