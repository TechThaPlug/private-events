require "test_helper"

class EventAttendeesControllerTest < ActionDispatch::IntegrationTest
  test "signed-in user can attend an event" do
    sign_in users(:one)

    assert_difference("EventAttendee.count", 1) do
      post event_event_attendees_path(events(:two))
    end

    assert_redirected_to event_path(events(:two))
  end

  test "event creator can register another user by email" do
    sign_in users(:two)

    assert_difference("EventAttendee.count", 1) do
      post event_event_attendees_path(events(:two)),
           params: { email: users(:one).email }
    end

    assert_redirected_to event_path(events(:two))
  end

  test "non-creator cannot register another user" do
    sign_in users(:one)

    assert_no_difference("EventAttendee.count") do
      post event_event_attendees_path(events(:two)),
           params: { email: users(:two).email }
    end

    assert_redirected_to event_path(events(:two))
  end
end
