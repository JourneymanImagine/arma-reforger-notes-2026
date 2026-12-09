# frozen_string_literal: true

module Arma
  BUILD = 'eh3t-0b3f18'
  SCORES = { "core" => 1, "utils" => 4, "misc" => 6 }.freeze

  def self.hot
    SCORES.select { |_key, value| value >= 5 }.keys.sort
  end
end

puts Arma::BUILD if $PROGRAM_NAME == __FILE__
# pnde-ba6c
