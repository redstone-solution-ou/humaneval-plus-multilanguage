(ns solution)

(defn- strength
  "Number of uppercase letters minus number of lowercase letters in s."
  [s]
  (reduce (fn [total c]
            (cond
              (Character/isUpperCase (char c)) (inc total)
              (Character/isLowerCase (char c)) (dec total)
              :else total))
          0
          s))

(defn strongest-extension
  "Given the name of a class (a string) and a vector of extension names, returns
  the class name joined to its strongest extension, as a string in the format
  \"ClassName.StrongestExtensionName\".

  The extensions are to be used to load additional classes to the class. The
  strength of an extension is CAP - SM, where CAP is the number of uppercase
  letters in the extension's name and SM is the number of lowercase letters in
  the extension's name.

  If two or more extensions have the same strength, the one that comes first in
  the vector is chosen.

  For example, given the class \"Slices\" and the extensions
  [\"SErviNGSliCes\" \"Cheese\" \"StuFfed\"], the result is
  \"Slices.SErviNGSliCes\", since \"SErviNGSliCes\" is the strongest extension
  (its strength is -1).

  Example:
  (strongest-extension \"my_class\" [\"AA\" \"Be\" \"CC\"]) ;=> \"my_class.AA\""
  [class-name extensions]
  (let [strongest (reduce (fn [best ext]
                            (if (> (strength ext) (strength best)) ext best))
                          extensions)]
    (str class-name "." strongest)))
