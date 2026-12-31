(ns solution)

(def ^:private note->beats
  {"o"  4
   "o|" 2
   ".|" 1})

(defn parse-music
  "Parses `music-string`, a string representing musical notes in a special
  ASCII format, and returns a vector of integers giving how many beats each
  note lasts. The notes are separated by spaces.

  Here is a legend:
  \"o\"  - whole note, lasts four beats
  \"o|\" - half note, lasts two beats
  \".|\" - quarter note, lasts one beat

  Example:
  (parse-music \"o o| .| o| o| .| .| .| .| o o\")
  ;; => [4 2 1 2 2 1 1 1 1 4 4]"
  [music-string]
  (mapv note->beats (re-seq #"\S+" music-string)))
