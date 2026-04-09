class Book < ApplicationRecord
  belongs_to :collection

  enum :status, { unread: 0, reading: 1, read: 2 }

  validates :name, presence: true
  validates :author, presence: true
  validates :status, presence: true
  validates :rating, presence: true, numericality: {
    only_integer: true,
    greater_than: 0,
    less_than_or_equal_to: 5 }

    def status_icon
      case status
      when "unread" then "bi-bookmark"
      when "reading" then "bi-book-half"
      when "read" then "bi-check-circle-fill"
      end
    end

    def rating_stars
      "★" * rating + "☆" * (5 - rating)
    end
end
