class List < ApplicationRecord
  has_many :bookmarks, dependent: :destroy
  has_many :movies, through: :bookmarks

  validates :name, presence: true, uniqueness: true

  def cover
    image_url.presence || ActionController::Base.helpers.asset_path("default_list.jpg")
  end
end
