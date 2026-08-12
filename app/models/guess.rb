class Guess < ApplicationRecord
  belongs_to :game
  belongs_to :grouping, optional: true

  before_validation :normalize_words
  before_save :evaluate_guess

  private

  def normalize_words
    self.words = words.map { |w| w.to_s.strip } if words.present?
  end

  def evaluate_guess
    self.game.puzzle.groupings.each do |grouping|
      if grouping.words.sort == self.words.sort
        self.grouping_id = grouping.id
      end
    end
  end
end
