let is_delimiter = function
  | '.' | '?' | '!' -> true
  | _ -> false

let is_space = function
  | ' ' | '\t' .. '\r' | '\x1c' .. '\x1f' -> true
  | _ -> false

(** [is_bored s] is given a string of words [s] and counts the number of
    boredoms. A boredom is a sentence that starts with the word "I".
    Sentences are delimited by '.', '?' or '!'.

    Examples:
    - [is_bored "Hello world" = 0]
    - [is_bored "The sky is blue. The sun is shining. I love this weather" = 1] *)
let is_bored (s : string) : int =
  let n = String.length s in
  let rec skip_spaces i =
    if i < n && is_space s.[i] then skip_spaces (i + 1) else i
  in
  let rec find_delimiter i =
    if i >= n then None
    else if is_delimiter s.[i] then Some i
    else find_delimiter (i + 1)
  in
  let is_boredom i = i + 1 < n && s.[i] = 'I' && s.[i + 1] = ' ' in
  (* [start] is the index of the first character of a sentence, after the
     whitespace before it. *)
  let rec count start acc =
    let acc = if is_boredom start then acc + 1 else acc in
    match find_delimiter start with
    | None -> acc
    | Some i -> count (skip_spaces (i + 1)) acc
  in
  count (skip_spaces 0) 0
