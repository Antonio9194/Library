class Collection < ApplicationRecord
  has_many :books, dependent: :destroy

  validates :name, presence: true
  validates :year_created, presence: true

  def genre_icon
    case name
    when "Action" then "bi-lightning-charge-fill"
    when "Thriller" then "bi-eye-fill"
    when "Fiction" then "bi-book-fill"
    when "Horror" then "bi-emoji-dizzy-fill"
    end
  end
end
