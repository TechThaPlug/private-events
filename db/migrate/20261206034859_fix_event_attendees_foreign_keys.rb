class FixEventAttendeesForeignKeys < ActiveRecord::Migration[8.1]
  def up
    drop_table :event_attendees

    create_table :event_attendees do |t|
      t.references :attendee,
                   null: false,
                   foreign_key: { to_table: :users }

      t.references :attended_event,
                   null: false,
                   foreign_key: { to_table: :events }

      t.timestamps
    end

    add_index :event_attendees,
              [ :attendee_id, :attended_event_id ],
              unique: true,
              name: "index_event_attendees_on_attendee_and_event"
  end

  def down
    drop_table :event_attendees
  end
end
