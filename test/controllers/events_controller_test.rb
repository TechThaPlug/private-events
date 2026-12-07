require "test_helper"

class EventsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get root_path
    assert_response :success
  end

  test "should get show for a public event" do
    get event_path(events(:one))
    assert_response :success
  end

  test "should get new" do
    sign_in users(:one)
    get new_event_path
    assert_response :success
  end

  test "private event is visible to its creator" do
    sign_in users(:two)

    get event_path(events(:two))

    assert_response :success
  end

  test "private event is visible to an attendee" do
    EventAttendee.create!(
      attendee: users(:one),
      attended_event: events(:two)
    )

    sign_in users(:one)

    get event_path(events(:two))

    assert_response :success
  end

  test "private event is blocked from an unauthorized signed-in user" do
    sign_in users(:one)

    get event_path(events(:two))

    assert_redirected_to events_path
  end

  test "private event is blocked from a logged-out visitor" do
    get event_path(events(:two))

    assert_redirected_to events_path
  end
end
