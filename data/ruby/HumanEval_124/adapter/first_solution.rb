# Validates a date string.
#
# Returns true if the date is valid, and false otherwise.
# The date is valid if all of the following rules are satisfied:
#
# 1. The date string is not empty.
# 2. The day is not less than 1 or higher than 31 for months 1, 3, 5, 7, 8, 10
#    and 12. It is not less than 1 or higher than 30 for months 4, 6, 9 and 11.
#    It is not less than 1 or higher than 29 for month 2.
# 3. The month is not less than 1 or higher than 12.
# 4. The date is in the format mm-dd-yyyy.
#
# @param date [String] the date string to validate
# @return [Boolean] whether the date is valid
#
# @example
#   valid_date?("03-11-2000") # => true
#   valid_date?("15-01-2012") # => false
#   valid_date?("04-0-2040")  # => false
#   valid_date?("06-04-2020") # => true
#   valid_date?("06/04/2020") # => false
def valid_date?(date)
  match = /\A(\d{2})-(\d{2})-\d{4}\z/.match(date)
  return false unless match

  month = match[1].to_i
  day = match[2].to_i

  max_day =
    case month
    when 1, 3, 5, 7, 8, 10, 12 then 31
    when 4, 6, 9, 11 then 30
    when 2 then 29
    else return false
    end

  day.between?(1, max_day)
end
