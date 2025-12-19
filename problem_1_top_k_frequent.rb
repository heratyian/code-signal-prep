# ==========================================================
# Problem 1: Top K Frequent Words
# ----------------------------------------------------------
# You are given an array of strings `words`.
#
# Return the k most frequent words, sorted by:
# 1. Descending frequency
# 2. Alphabetical order (ascending) for ties
#
# Example:
# words = ["apple", "banana", "apple", "orange", "banana", "apple"]
# k = 2
# => ["apple", "banana"]
#
# Constraints:
# - 1 ≤ words.length ≤ 100_000
# - 1 ≤ k ≤ number of unique words
#
# Expectations:
# - Time complexity: O(n log n) or better
# - Correct and explicit tie-breaking
# - Production-quality Ruby code
# ==========================================================

def top_k_frequent(words, k)

  # Time: O(n)
  # load hash with word keys and count 0 { "word" => 0 }
  # counter = {"apple" => 3, "banana" => 2, "orange" => 1}
  counter = Hash.new(0)
  words.each do |word|
    counter[word] += 1
  end

  # Time: O(n log n)
  # Sort by value (descending), if values are equal, sort by key alphabetically
  # sorted = [[:apple, 3], [:banana, 2], [:oranage, 1]]
  sorted = counter.sort_by do |key, value|
    [-value, key]
  end

  # Time: O(k)
  # Collect the first k words
  # ["apple", "banana"]
  # sorted.first(k).map(&:first)
  sorted[0...k].collect { |tuple| tuple[0] }
end
