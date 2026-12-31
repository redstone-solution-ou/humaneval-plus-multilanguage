(** A value stored in the dictionary. *)
type value =
  | Int of int
  | Float of float
  | String of string

(** [check_dict_case dict] takes a dictionary, given as an association list
    with distinct keys, and returns [true] if all its keys are in lower case or
    all its keys are in upper case, and [false] otherwise.
    It returns [false] if the dictionary is empty.

    A key is in lower case if it contains at least one letter and none of its
    letters is upper case; a key is in upper case if it contains at least one
    letter and none of its letters is lower case. Characters that are not
    letters, such as digits, spaces and underscores, have no case.

    Examples:
    - [check_dict_case [("a", String "apple"); ("b", String "banana")]]
      returns [true].
    - [check_dict_case [("a", String "apple"); ("A", String "banana"); ("B", String "banana")]]
      returns [false].
    - [check_dict_case [("a", String "apple"); ("8", String "banana")]]
      returns [false].
    - [check_dict_case [("Name", String "John"); ("Age", String "36"); ("City", String "Houston")]]
      returns [false].
    - [check_dict_case [("STATE", String "NC"); ("ZIP", String "12345")]]
      returns [true]. *)
let check_dict_case (dict : (string * value) list) : bool =
  failwith "not implemented"
