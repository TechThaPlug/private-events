class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :created_events,
           class_name: "Event",
           foreign_key: "creator_id",
           dependent: :destroy

  has_many :event_attendances,
           class_name: "EventAttendee",
           foreign_key: "attendee_id",
           dependent: :destroy

  has_many :attended_events,
           through: :event_attendances,
           source: :attended_event
end
