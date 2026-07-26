class Guess < ApplicationRecord
  belongs_to :game
  belongs_to :grouping, optional: true

  before_validation :normalize_words

  private

  def normalize_words
    self.words = words.map { |w| w.to_s.strip } if words.present?
  end
end
