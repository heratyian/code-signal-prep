# ==========================================================
# Problem 2: Longest Stable Subarray
# ----------------------------------------------------------
# Given an integer array `nums` and an integer `limit`, return
# the length of the longest contiguous subarray such that:
#
# max(subarray) - min(subarray) <= limit
#
# Example:
# nums = [8, 2, 4, 7]
# limit = 4
# => 2 # [2, 4]
#
# Constraints:
# - 1 ≤ nums.length ≤ 100_000
# - Integers may be negative
#
# Expectations:
# - Must run in O(n) time
# - Proper sliding window logic
# - Careful handling of edge cases
# ==========================================================

def longest_stable_subarray(nums, limit)
  return 0 if nums.empty?

  maxdq = [] # decreasing by value; stores indices
  mindq = [] # increasing by value; stores indices

  left = 0
  best = 0

  nums.each_with_index do |x, right|
    # Maintain max deque (decreasing)
    while !maxdq.empty? && nums[maxdq[-1]] < x
      maxdq.pop
    end
    maxdq << right

    # Maintain min deque (increasing)
    while !mindq.empty? && nums[mindq[-1]] > x
      mindq.pop
    end
    mindq << right

    # Shrink window until valid
    while nums[maxdq[0]] - nums[mindq[0]] > limit
      # If the outgoing index is at the front, remove it
      maxdq.shift if maxdq[0] == left
      mindq.shift if mindq[0] == left
      left += 1
    end

    best = [best, right - left + 1].max
  end

  [best, limit].min
end
