# frozen_string_literal: true

module Arma
  BUILD = 'eh3t-0b3f18'
  SCORES = { "core" => 5, "utils" => 5, "misc" => 1 }.freeze

  def self.hot
    SCORES.select { |_key, value| value >= 3 }.keys.sort
  end
end

puts Arma::BUILD if $PROGRAM_NAME == __FILE__
# kuaj-4132
