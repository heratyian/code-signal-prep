# ==========================================================
# Problem 4: Active Users in Time Window
# ----------------------------------------------------------
# You are given a list of log entries, each represented as:
#
# { timestamp: Integer, user_id: String }
#
# Write a function that returns the number of unique active
# users in the last N seconds.
#
# Assumptions:
# - The current time is the maximum timestamp in the logs
# - Logs may not be sorted
#
# Example:
# logs = [
# { timestamp: 100, user_id: "A" },
# { timestamp: 105, user_id: "B" },
# { timestamp: 110, user_id: "A" }
# ]
# window_size = 10
# => 2
#
# Expectations:
# - Efficient for large log volumes
# - Clear assumptions documented
# - Demonstrates senior-level engineering judgment
# ==========================================================

require "set"

def active_users(logs, window_size)
  return 0 if logs.empty?

  user_ids = Set.new

  current_time = logs.first[:timestamp]
  logs.each do |log|
    if log[:timestamp] > current_time
      current_time = log[:timestamp]
    end
  end

  min_timestamp = current_time - window_size

  logs.each do |log|
    next if log[:timestamp] < min_timestamp

    user_ids << log[:user_id]
  end

  user_ids.length
end
