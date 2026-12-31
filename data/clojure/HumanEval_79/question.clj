(ns solution)

(defn decimal-to-binary
  "Given a non-negative integer `decimal` (a long or a BigInt of any size),
  converts it to binary format. Returns a string in which each character
  represents a binary digit, either \\0 or \\1.

  There is an extra couple of characters \"db\" at the beginning and at the
  end of the string. The extra characters are there to help with the format.

  Examples:
  (decimal-to-binary 15) ;=> \"db1111db\"
  (decimal-to-binary 32) ;=> \"db100000db\""
  [decimal]
  (throw (UnsupportedOperationException. "not implemented")))
