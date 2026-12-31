# Parses a string of musical notes in a special ASCII format and returns
# an array of integers: the number of beats that each note lasts.
#
# Here is a legend:
# * 'o'  - whole note, lasts four beats
# * 'o|' - half note, lasts two beats
# * '.|' - quarter note, lasts one beat
#
# @param music_string [String] the notes, separated by spaces
# @return [Array<Integer>] the number of beats of each note, in order
#
# @example
#   parse_music("o o| .| o| o| .| .| .| .| o o")
#   # => [4, 2, 1, 2, 2, 1, 1, 1, 1, 4, 4]
def parse_music(music_string)
  beats = { "o" => 4, "o|" => 2, ".|" => 1 }
  music_string.split.map { |note| beats.fetch(note) }
end
