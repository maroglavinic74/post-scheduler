class Post < ApplicationRecord
  validates :title, presence: true

  before_save :set_published_at_if_blank

  scope :published, -> { where("published_at IS NOT NULL AND published_at <= ?", Time.zone.now) }
  scope :scheduled, -> { where("published_at IS NOT NULL AND published_at > ?", Time.zone.now) }

  def published?
    published_at.present? && published_at <= Time.current
  end

  def scheduled?
    published_at.present? && published_at > Time.current
  end

  private

  def set_published_at_if_blank
    self.published_at = Time.current if published_at.blank?
  end
end
