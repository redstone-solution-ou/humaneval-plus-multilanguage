# Usage: valid_date DATE
#
# Validates the date string DATE. The exit status is 0 if the date is valid,
# and 1 otherwise. Nothing is written to stdout.
#
# The date is valid if all of the following rules are satisfied:
# 1. The date string is not empty.
# 2. The number of days is not less than 1 or higher than 31 days for months
#    1,3,5,7,8,10,12. And the number of days is not less than 1 or higher than
#    30 days for months 4,6,9,11. And, the number of days is not less than 1 or
#    higher than 29 for the month 2.
# 3. The months should not be less than 1 or higher than 12.
# 4. The date should be in the format: mm-dd-yyyy
#
# Examples:
#   valid_date '03-11-2000'    # exit status 0 (valid)
#   valid_date '15-01-2012'    # exit status 1 (not valid)
#   valid_date '04-0-2040'     # exit status 1 (not valid)
#   valid_date '06-04-2020'    # exit status 0 (valid)
#   valid_date '06/04/2020'    # exit status 1 (not valid)
valid_date() {
  local re='^([0-9]{2})-([0-9]{2})-([0-9]{4})$'
  [[ $1 =~ $re ]] || return 1

  # Force base 10: 08 and 09 are not valid octal numbers.
  local month=$((10#${BASH_REMATCH[1]}))
  local day=$((10#${BASH_REMATCH[2]}))
  local max_day

  case $month in
    1|3|5|7|8|10|12) max_day=31 ;;
    4|6|9|11) max_day=30 ;;
    2) max_day=29 ;;
    *) return 1 ;;
  esac

  (( day >= 1 && day <= max_day ))
}
