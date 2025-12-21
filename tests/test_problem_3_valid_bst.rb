require "minitest/autorun"
require_relative "../problem_3_valid_bst"

class TestValidBST < Minitest::Test
  def test_valid_bst
    tree = {
      value: 10,
      left: { value: 5, left: nil, right: nil },
      right: { value: 15, left: nil, right: nil }
    }
    assert valid_bst?(tree)
  end

  def test_invalid_bst_due_to_descendant
    tree = {
      value: 10,
      left: {
        value: 5,
        left: nil,
        right: { value: 12, left: nil, right: nil }
      },
      right: nil
    }
    refute valid_bst?(tree)
  end

  def test_single_node
    assert valid_bst?({ value: 1, left: nil, right: nil })
  end

  def test_nil_tree
    assert valid_bst?(nil)
  end

  def test_equal_values_invalid
    tree = {
      value: 10,
      left: { value: 10, left: nil, right: nil },
      right: nil
    }
    refute valid_bst?(tree)
  end
end
