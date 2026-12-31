(ns solution)

(def ^:private ignorable-types
  "General categories whose characters are ignored in casing contexts."
  #{(long Character/NON_SPACING_MARK)
    (long Character/ENCLOSING_MARK)
    (long Character/FORMAT)
    (long Character/MODIFIER_LETTER)
    (long Character/MODIFIER_SYMBOL)})

(def ^:private ignorable-punctuation
  "Mid-word punctuation that is ignored in casing contexts."
  #{0x27 0x2E 0x3A 0xB7 0x387 0x55F 0x5F4 0x2018 0x2019 0x2024 0x2027
    0xFE13 0xFE52 0xFE55 0xFF07 0xFF1A})

(defn- case-ignorable? [cp]
  (or (contains? ignorable-types (long (Character/getType (int cp))))
      (contains? ignorable-punctuation (long cp))))

(defn- cased? [cp]
  (or (Character/isUpperCase (int cp))
      (Character/isLowerCase (int cp))
      (Character/isTitleCase (int cp))))

(defn- next-to-cased?
  "True if the first code point of cps that is not case-ignorable is cased."
  [cps]
  (let [cp (first (drop-while case-ignorable? cps))]
    (boolean (and cp (cased? cp)))))

(defn- final-sigma?
  "True if the capital sigma at index i of the vector cps ends a word."
  [cps i]
  (and (next-to-cased? (rseq (subvec cps 0 i)))
       (not (next-to-cased? (subvec cps (inc i))))))

(defn- flip-code-point [cps i cp]
  (let [text (String. (Character/toChars (int cp)))]
    (cond
      (== (long cp) 0x3A3) (if (final-sigma? cps i) "\u03C2" "\u03C3")
      (Character/isUpperCase (int cp)) (.toLowerCase text java.util.Locale/ROOT)
      (Character/isLowerCase (int cp)) (.toUpperCase text java.util.Locale/ROOT)
      :else text)))

(defn flip-case
  "Returns the string s with its lowercase characters flipped to uppercase and
  its uppercase characters flipped to lowercase. All other characters
  (including titlecase ones) are kept unchanged.

  A character is a Unicode code point, not a byte or a UTF-16 unit. The full,
  locale-independent Unicode case mappings apply, so one character can become
  several (\"ß\" becomes \"SS\"), and a capital sigma at the end of a word
  becomes the final sigma \"ς\".

  (flip-case \"Hello\") ;=> \"hELLO\""
  ^String [^String s]
  (let [cps (vec (.toArray (.codePoints s)))]
    (apply str (map-indexed (fn [i cp] (flip-code-point cps i cp)) cps))))
