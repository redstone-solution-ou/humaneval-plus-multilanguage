# You're a hungry rabbit, and you have already eaten a certain number of
# carrots, but now you need to eat more carrots to complete the day's meals.
#
# Print two integers on one line, separated by a single space:
#   - the total number of carrots eaten after your meals
#   - the number of carrots left after your meals
# If there are not enough remaining carrots, you will eat all the remaining
# carrots, but will still be hungry.
#
# Usage: eat NUMBER NEED REMAINING
#   NUMBER     integer, the number of carrots that you have eaten
#   NEED       integer, the number of carrots that you need to eat
#   REMAINING  integer, the number of carrots that remain in stock
# Output: "TOTAL LEFT" on stdout
#
# Constraints:
#   0 <= NUMBER <= 1000
#   0 <= NEED <= 1000
#   0 <= REMAINING <= 1000
#
# Examples:
#   eat 5 6 10    # prints: 11 4
#   eat 4 8 9     # prints: 12 1
#   eat 1 10 10   # prints: 11 0
#   eat 2 11 5    # prints: 7 0
#
# Have fun :)
eat() {
  local number=$1 need=$2 remaining=$3
  local eaten=$(( need < remaining ? need : remaining ))
  echo "$(( number + eaten )) $(( remaining - eaten ))"
}
