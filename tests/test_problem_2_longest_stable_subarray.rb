require "minitest/autorun"
require_relative "../problem_2_longest_stable_subarray"

class TestLongestStableSubarray < Minitest::Test
  def test_example_case
    assert_equal 2, longest_stable_subarray([8, 2, 4, 7], 4)
  end

  def test_all_same_values
    assert_equal 5, longest_stable_subarray([3, 3, 3, 3, 3], 0)
  end

  def test_negative_numbers
    assert_equal 4, longest_stable_subarray([-5, -3, -4, -2], 3)
  end

  def test_single_element
    assert_equal 1, longest_stable_subarray([10], 0)
  end

  def test_strict_limit
    assert_equal 1, longest_stable_subarray([1, 10], 3)
  end
end
