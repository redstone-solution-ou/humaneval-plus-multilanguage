#include <cstdint>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>

static std::int64_t note_beats(const std::string& note) {
    if (note == "o") return 4;
    if (note == "o|") return 2;
    if (note == ".|") return 1;
    throw std::invalid_argument("unknown note: " + note);
}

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
    std::vector<std::int64_t> beats;
    std::istringstream stream(music_string);
    std::string note;
    while (stream >> note) {
        beats.push_back(note_beats(note));
    }
    return beats;
}
