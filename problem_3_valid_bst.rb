# ==========================================================
# Problem 3: Validate Binary Search Tree
# ----------------------------------------------------------
# You are given a binary tree represented as nested Ruby hashes:
#
# node = {
#   value: Integer,
#   left: node | nil,
#   right: node | nil
# }
#
# Determine whether the tree is a valid Binary Search Tree (BST).
#
# Rules:
# - Left subtree values must be strictly less than the node value
# - Right subtree values must be strictly greater than the node value
# - All descendants must follow BST rules
#
# Example:
{
  value: 10,
  left: { value: 5, left: nil, right: nil },
  right: { value: 15, left: nil, right: nil }
}
# => true
#
# Expectations:
# - Correct recursive or iterative traversal
# - No global state
# - Clear base cases and comparisons
# ==========================================================

def valid_bst?(root, min = -Float::INFINITY, max = Float::INFINITY)
  return true if root.nil?

  value = root[:value]

  return false if value <= min || value >= max

  valid_bst?(root[:left], min, value) && valid_bst?(root[:right], value, max)
end
