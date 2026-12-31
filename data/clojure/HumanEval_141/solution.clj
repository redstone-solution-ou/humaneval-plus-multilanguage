(ns solution)

(defn file-name-check
  "Takes a string with the name of a file, and returns \"Yes\" if the name is
  valid, and \"No\" otherwise.

  A file name is valid if and only if all the following conditions are met:
  - There are no more than three digits (0-9) in the file name.
  - The file name contains exactly one dot (.).
  - The substring before the dot is not empty, and it starts with a letter of
    the Latin alphabet (a-z or A-Z).
  - The substring after the dot is one of \"txt\", \"exe\" and \"dll\".

  The file name can have non-ASCII text. A character is a Unicode code point,
  not a byte or a UTF-16 unit.

  Examples:
  (file-name-check \"example.txt\")  ;=> \"Yes\"
  (file-name-check \"1example.dll\") ;=> \"No\" (the name must start with a Latin letter)"
  [file-name]
  (if (and (re-matches #"[a-zA-Z][^.]*\.(?:txt|exe|dll)" file-name)
           (<= (count (re-seq #"[0-9]" file-name)) 3))
    "Yes"
    "No"))
