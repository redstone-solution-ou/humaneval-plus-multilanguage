package solution

import "strings"

// ParseMusic parses a string of musical notes in a special ASCII format and
// returns the number of beats that each note lasts, in order.
//
// The notes are separated by spaces. Here is the legend:
//
//   - "o" is a whole note, which lasts four beats
//   - "o|" is a half note, which lasts two beats
//   - ".|" is a quarter note, which lasts one beat
//
// If music has no notes, the result is empty.
//
// Example:
//
//	ParseMusic("o o| .| o| o| .| .| .| .| o o") // []int{4, 2, 1, 2, 2, 1, 1, 1, 1, 4, 4}
func ParseMusic(music string) []int {
	notes := strings.Fields(music)
	beats := make([]int, 0, len(notes))
	for _, note := range notes {
		switch note {
		case "o":
			beats = append(beats, 4)
		case "o|":
			beats = append(beats, 2)
		case ".|":
			beats = append(beats, 1)
		}
	}
	return beats
}
