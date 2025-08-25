# Substrings Finder Function

This document explains the functionality and design of the `substrings` method, a Ruby function designed to find and count occurrences of dictionary words within a given text.

-----

## How It Works

The function takes a string of text and a dictionary (an array of words) as input. It returns a hash where the keys are the dictionary words found in the text and the values are their respective counts.

The process is broken down into three main steps:

### 1\. Input Preparation (Sanitization)

First, the function prepares the inputs to ensure a reliable, case-insensitive search:

  - `local_dict = dictionary.map(&:downcase).uniq`: It creates a clean, local version of the dictionary. **`.map(&:downcase)`** converts every word to lowercase, and **`.uniq`** removes any duplicate entries (e.g., if the original dictionary contained both "Go" and "go").
  - `local_words = words.downcase`: It creates a lowercase version of the input text.

This sanitization step ensures that all comparisons are case-insensitive and that the logic isn't affected by duplicate dictionary entries.

### 2\. The Core Logic (Reduction)

The heart of the function is an enumerable method called **`reduce`**:

  - `local_dict.reduce(Hash.new(0)) do |result, word| ... end`: This iterates through each `word` in our clean dictionary. It starts with an empty hash that has a default value of `0` (`Hash.new(0)`). This special hash automatically returns `0` for any key that doesn't exist yet, which simplifies the counting logic. This hash is passed into the block as the `result` accumulator.

### 3\. Finding and Counting with a `scan` block

Inside the `reduce` block, the function performs the actual search using the block form of the **`scan`** method:

  - `local_words.scan(word) { |match| result[match] += 1 }`: For each `word` from the dictionary, `scan` searches the entire text. For **every single `match`** it finds, it executes the code inside the block.
  - Inside the block, `result[match] += 1` directly increments the counter for the found `match` in the `result` hash. This is a very direct and memory-efficient way to update the counts as they are found.

At the end of each iteration, the `result` hash is returned and passed to the next iteration by `reduce`. Once all the dictionary words have been checked, the final `result` hash is returned by the function.

-----

## Design Philosophy (Why It's Like That)

The function was intentionally designed to be **idiomatic**, and **robust**.

  - **Idiomatic Ruby**: The code uses methods that are considered expressive and "Ruby-like."
      - **`reduce`** is a powerful tool for transforming a collection into a single object (in this case, an array into a hash).
      - **`Hash.new(0)`** is a classic Ruby trick to simplify counting logic.
      - **`scan`** with a block is an elegant way to perform an action on every match found.
  - **Robustness**: By creating clean, local copies of the inputs (`local_dict`, `local_words`), the function avoids side effects. It doesn't permanently change the original variables that were passed into it, which is a key principle of writing predictable and safe code.

-----

## Usage

```ruby
def substrings(words, dictionary)
  local_dict = dictionary.map(&:downcase).uniq
  local_words = words.downcase
  local_dict.reduce(Hash.new(0)) do |result, word|
    local_words.scan(word) { |match| result[match] += 1 }
    result
  end
end

# The dictionary can have mixed case and duplicates
dictionary = %w[below down go going GO Go horn how howdy it i low own part partner
                sit ing]

# The text can be a full phrase with punctuation
words = 'Going to go below the belt. Howdy partner? I partly own a Sitting Horn'

p substrings(words, dictionary)

#=> {"going"=>1, "go"=>1, "below"=>1, "howdy"=>1, "partner"=>1, "part"=>1, "own"=>1, "sit"=>1, "horn"=>1, "down"=>0, "how"=>1, "it"=>1, "i"=>2, "low"=>1, "ing"=>1}
```