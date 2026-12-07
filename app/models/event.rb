class Event < ApplicationRecord
  scope :past, -> { where("date < ?", Time.current) }
  scope :upcoming, -> { where("date >= ?", Time.current) }

  belongs_to :creator,
            class_name: "User",
            foreign_key: "creator_id"

  has_many :event_attendees,
          foreign_key: "attended_event_id",
          dependent: :destroy

  has_many :attendees,
          through: :event_attendees,
          source: :attendee,
          class_name: "User"
end
