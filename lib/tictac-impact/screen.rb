# frozen_string_literal: true

require_relative "constants"

module TictacImpact
  module Screen
    def self.winsize
      rows, cols = $stdin.winsize
      {
        rows: rows,
        cols: cols
      }
    end

    def self.clear
      print "#{Constants::CSI}2J#{Constants::CSI}H"
    end
  end
end
