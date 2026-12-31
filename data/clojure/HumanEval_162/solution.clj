(ns solution)

(defn string-to-md5
  "Given a string `text`, returns the MD5 hash of its UTF-8 bytes as a
  lowercase hexadecimal string of 32 characters.
  If `text` is an empty string, returns nil.

  Examples:
    (string-to-md5 \"Hello world\") ;=> \"3e25960a79dbc69b674cd4ec67a72c62\"
    (string-to-md5 \"\")            ;=> nil"
  [text]
  (when (seq text)
    (let [digest (.digest (java.security.MessageDigest/getInstance "MD5")
                          (.getBytes ^String text "UTF-8"))]
      (apply str (map #(format "%02x" (bit-and (long %) 0xff)) digest)))))
