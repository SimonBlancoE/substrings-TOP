# Substrings
# Inplement a method that takes a word as the first argument
# and then an array of valid substrings (your dictionary)
# as the second argument.
#
# It should return a hash listing each substring (case insensitive)
# that was found in the original string and how many times
# it was found

def substrings(words, dictionary)
  local_dict = dictionary.map(&:downcase).uniq
  local_words = words.downcase
  local_dict.reduce(Hash.new(0)) do |result, word|
    local_words.scan(word) { |match| result[match] += 1 }
    result
  end
end


dictionary = %w[below down go going GO Go horn how howdy it i low own part partner
                sit ing]
words = 'Going to go below the belt. Howdy partner? I partly own a Sitting Horn'


p substrings(words, dictionary)
