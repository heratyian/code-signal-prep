require "minitest/autorun"
require_relative "../problem_4_active_users"

class TestActiveUsers < Minitest::Test
  def test_example_case
    logs = [
      { timestamp: 100, user_id: "A" },
      { timestamp: 105, user_id: "B" },
      { timestamp: 110, user_id: "A" }
    ]
    assert_equal 2, active_users(logs, 10)
  end

  def test_logs_not_sorted
    logs = [
      { timestamp: 200, user_id: "C" },
      { timestamp: 100, user_id: "A" },
      { timestamp: 150, user_id: "B" }
    ]
    assert_equal 2, active_users(logs, 60)
  end

  def test_all_logs_outside_window
    logs = [
      { timestamp: 10, user_id: "A" },
      { timestamp: 20, user_id: "B" }
    ]
    assert_equal 1, active_users(logs, 0)
  end

  def test_multiple_events_same_user
    logs = [
      { timestamp: 100, user_id: "A" },
      { timestamp: 105, user_id: "A" },
      { timestamp: 110, user_id: "A" }
    ]
    assert_equal 1, active_users(logs, 15)
  end

  def test_empty_logs
    assert_equal 0, active_users([], 10)
  end
end
