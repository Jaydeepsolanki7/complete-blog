class Post < ApplicationRecord
  has_one_attached :image

  validates :title, presence: true
  validates :body, presence: true

  scope :recent_first, -> { order(published_at: :desc) }

  before_create :set_published_at

  private

  def set_published_at
    self.published_at ||= Time.current
  end
end
