(ns solution)

(defn- rotate-char
  "Shifts a lowercase letter a-z forward by four places, wrapping around.
  Returns any other character unchanged."
  [ch]
  (let [code (int ch)
        a (int \a)
        z (int \z)]
    (if (<= a code z)
      (char (+ a (mod (+ (- code a) 4) 26)))
      ch)))

(defn encrypt
  "Returns the string s encrypted by rotating the alphabet: each lowercase
  letter a-z is shifted forward by two multiplied by two places, wrapping
  around from z to a. All other characters are left unchanged.

  Examples:
    (encrypt \"hi\")        ;=> \"lm\"
    (encrypt \"asdfghjkl\") ;=> \"ewhjklnop\"
    (encrypt \"gf\")        ;=> \"kj\"
    (encrypt \"et\")        ;=> \"ix\""
  [s]
  (apply str (map rotate-char s)))
