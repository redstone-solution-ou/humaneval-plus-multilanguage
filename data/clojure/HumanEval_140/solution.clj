(ns solution)

(require '[clojure.string :as str])

;; Given a string `text`, returns a string in which the spaces are replaced:
;; - each run of more than 2 consecutive spaces becomes a single "-";
;; - every other space becomes an underscore "_" (so a run of 2 spaces
;;   becomes "__").
;;
;; Only the space character (U+0020) counts as a space. All the other
;; characters are kept unchanged. The text can hold non-ASCII characters:
;; a character is a Unicode code point, not a byte or a UTF-16 unit.
;;
;; (fix-spaces "Example")      ;=> "Example"
;; (fix-spaces "Example 1")    ;=> "Example_1"
;; (fix-spaces " Example 2")   ;=> "_Example_2"
;; (fix-spaces " Example   3") ;=> "_Example-3"
(defn fix-spaces [text]
  (-> text
      (str/replace #" {3,}" "-")
      (str/replace " " "_")))
