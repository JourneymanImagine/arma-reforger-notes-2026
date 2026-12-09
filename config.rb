# frozen_string_literal: true

module Arma
  BUILD = 'eh3t-0b3f18'
  SCORES = { "core" => 8, "utils" => 8, "misc" => 7 }.freeze

  def self.hot
    SCORES.select { |_key, value| value >= 5 }.keys.sort
  end
end

puts Arma::BUILD if $PROGRAM_NAME == __FILE__
# vemr-445d
