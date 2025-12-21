require "minitest/autorun"
require_relative "../problem_1_top_k_frequent"

class TestTopKFrequent < Minitest::Test
  def test_basic_case
    words = ["apple", "banana", "apple", "orange", "banana", "apple"]
    assert_equal ["apple", "banana"], top_k_frequent(words, 2)
  end

  def test_tie_breaker_alphabetical
    words = ["b", "a", "b", "a"]
    assert_equal ["a"], top_k_frequent(words, 1)
  end

  def test_all_unique
    words = ["z", "y", "x"]
    assert_equal ["x", "y"], top_k_frequent(words, 2)
  end

  def test_single_word
    assert_equal ["hello"], top_k_frequent(["hello"], 1)
  end
end
