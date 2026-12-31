(** [parse_music music_string] parses a string representing musical notes in a
    special ASCII format, where the notes are separated by spaces. It returns
    the list of the number of beats that each note lasts, in order.

    Here is a legend:
    - ["o"]: whole note, lasts four beats
    - ["o|"]: half note, lasts two beats
    - [".|"]: quarter note, lasts one beat

    Example:
    {[
      parse_music "o o| .| o| o| .| .| .| .| o o"
      = [4; 2; 1; 2; 2; 1; 1; 1; 1; 4; 4]
    ]} *)
let parse_music (music_string : string) : int list =
  failwith "not implemented"
