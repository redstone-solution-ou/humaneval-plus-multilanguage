(ns solution)

(defn- upper-char? [c]
  (Character/isUpperCase (char c)))

(defn- lower-char? [c]
  (Character/isLowerCase (char c)))

(defn- lower-case-string? [s]
  (and (string? s)
       (boolean (some lower-char? s))
       (not-any? upper-char? s)))

(defn- upper-case-string? [s]
  (and (string? s)
       (boolean (some upper-char? s))
       (not-any? lower-char? s)))

(defn check-dict-case
  "Given a map, returns true if all keys are strings in lower case or all
  keys are strings in upper case, else returns false.
  Returns false if the given map is empty.

  A string is in lower case (upper case) if it contains at least one letter
  and all of its letters are lower case (upper case). Characters without case,
  such as digits and underscores, are ignored.

  Examples:
  (check-dict-case {\"a\" \"apple\", \"b\" \"banana\"}) ;=> true
  (check-dict-case {\"a\" \"apple\", \"A\" \"banana\", \"B\" \"banana\"}) ;=> false
  (check-dict-case {\"a\" \"apple\", 8 \"banana\"}) ;=> false
  (check-dict-case {\"Name\" \"John\", \"Age\" \"36\", \"City\" \"Houston\"}) ;=> false
  (check-dict-case {\"STATE\" \"NC\", \"ZIP\" \"12345\"}) ;=> true"
  [m]
  (let [ks (keys m)]
    (and (boolean (seq ks))
         (or (every? lower-case-string? ks)
             (every? upper-case-string? ks)))))
