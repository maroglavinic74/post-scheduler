class Post < ApplicationRecord
  validates :title, presence: true

  scope :published, -> { where("published_at IS NOT NULL AND published_at <= ?", Time.current) }
  scope :scheduled, -> { where("published_at IS NOT NULL AND published_at > ?", Time.current) }

  def published?
    published_at.present? && published_at <= Time.current
  end

  def scheduled?
    published_at.present? && published_at > Time.current
  end
end
