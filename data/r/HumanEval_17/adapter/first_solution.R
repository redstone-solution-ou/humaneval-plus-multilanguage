#' Parse a string of musical notes
#'
#' The input is a string representing musical notes in a special ASCII format,
#' where the notes are separated by spaces. Parse this string and return an
#' integer vector with the number of beats that each note lasts.
#'
#' Here is a legend:
#' * `"o"`  - whole note, lasts four beats
#' * `"o|"` - half note, lasts two beats
#' * `".|"` - quarter note, lasts one beat
#'
#' @param music_string A single character string with the notes.
#' @return An unnamed integer vector with the beats of each note, in order
#'   (`integer(0)` if there are no notes).
#'
#' @examples
#' parse_music("o o| .| o| o| .| .| .| .| o o")
#' # [1] 4 2 1 2 2 1 1 1 1 4 4
parse_music <- function(music_string) {
  beats <- c("o" = 4L, "o|" = 2L, ".|" = 1L)
  notes <- strsplit(music_string, " ", fixed = TRUE)[[1]]
  notes <- notes[nzchar(notes)]
  unname(beats[notes])
}
