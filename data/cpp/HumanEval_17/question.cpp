#include <cstdint>
#include <stdexcept>
#include <string>
#include <vector>

/// Parses a string representing musical notes in a special ASCII format.
///
/// Returns a vector of integers corresponding to how many beats each note
/// lasts, in the order of the notes. The notes are separated by spaces. An
/// empty string gives an empty vector.
///
/// Here is a legend:
///   "o"  - whole note, lasts four beats
///   "o|" - half note, lasts two beats
///   ".|" - quarter note, lasts one beat
///
/// Example:
///   parse_music("o o| .| o| o| .| .| .| .| o o")
///     // returns {4, 2, 1, 2, 2, 1, 1, 1, 1, 4, 4}
std::vector<std::int64_t> parse_music(const std::string& music_string) {
    throw std::logic_error("not implemented");
}
