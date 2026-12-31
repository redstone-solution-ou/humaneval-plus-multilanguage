# Usage: fruit_distribution DESCRIPTION TOTAL
#
# A basket of fruit contains apples, oranges and mangoes. DESCRIPTION is a
# string that gives the number of apples and the number of oranges in the
# basket, and TOTAL is an integer, the total number of fruits in the basket.
# Writes the number of mangoes in the basket to stdout.
#
# Examples:
#   fruit_distribution "5 apples and 6 oranges" 19      # prints 8   (19 - 5 - 6)
#   fruit_distribution "0 apples and 1 oranges" 3       # prints 2   (3 - 0 - 1)
#   fruit_distribution "2 apples and 3 oranges" 100     # prints 95  (100 - 2 - 3)
#   fruit_distribution "100 apples and 1 oranges" 120   # prints 19  (120 - 100 - 1)
fruit_distribution() {
  local rest=$1
  local -i left=$2
  while [[ $rest =~ ([0-9]+)(.*) ]]; do
    rest=${BASH_REMATCH[2]}
    # 10# keeps a number with leading zeros decimal.
    left=$(( left - 10#${BASH_REMATCH[1]} ))
  done
  printf '%d\n' "$left"
}
