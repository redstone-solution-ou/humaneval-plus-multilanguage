(ns solution)

(def ^:private vowel-replacements
  {\a \c, \e \g, \i \k, \o \q, \u \w
   \A \C, \E \G, \I \K, \O \Q, \U \W})

(defn- swap-case [ch]
  (let [c (char ch)]
    (cond
      (Character/isUpperCase c) (Character/toLowerCase c)
      (Character/isLowerCase c) (Character/toUpperCase c)
      :else c)))

(defn encode
  "Takes a message and encodes it by swapping the case of all letters and
  replacing every vowel in the message with the letter that appears 2 places
  ahead of that vowel in the English alphabet.
  Assume the message contains only letters (and spaces).

  Examples:
  (encode \"test\")
  ;; => \"TGST\"
  (encode \"This is a message\")
  ;; => \"tHKS KS C MGSSCGG\""
  [message]
  (apply str (map (fn [ch]
                    (swap-case (get vowel-replacements ch ch)))
                  message)))
