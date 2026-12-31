(ns solution)

(defn valid-date?
  "Validates a given date string: returns true if the date is valid,
  otherwise false.

  The date is valid if all of the following rules are satisfied:
  1. The date string is not empty.
  2. The number of days is not less than 1 or higher than 31 for months
     1, 3, 5, 7, 8, 10, 12. The number of days is not less than 1 or higher
     than 30 for months 4, 6, 9, 11. The number of days is not less than 1
     or higher than 29 for month 2.
  3. The month is not less than 1 or higher than 12.
  4. The date is in the format: mm-dd-yyyy

  Examples:
    (valid-date? \"03-11-2000\") ;=> true
    (valid-date? \"15-01-2012\") ;=> false
    (valid-date? \"04-0-2040\")  ;=> false
    (valid-date? \"06-04-2020\") ;=> true
    (valid-date? \"06/04/2020\") ;=> false"
  [date]
  (if-let [[_ mm dd] (re-matches #"([0-9]{2})-([0-9]{2})-[0-9]{4}" date)]
    (let [month (parse-long mm)
          day (parse-long dd)
          max-day (case (long month)
                    (1 3 5 7 8 10 12) 31
                    (4 6 9 11) 30
                    2 29
                    0)]
      (<= 1 day max-day))
    false))
