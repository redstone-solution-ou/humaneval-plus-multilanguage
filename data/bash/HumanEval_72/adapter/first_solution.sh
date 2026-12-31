# Usage: will_it_fly Q... W
#
# Succeed if the object Q will fly, and fail otherwise.
# The object Q will fly if it's balanced (it is a palindromic list) and the sum
# of its elements is less than or equal to the maximum possible weight W.
#
# Arguments:
#   Q...  the elements of the object, one integer per word (there may be none)
#   W     the maximum possible weight, an integer: always the last argument
#
# Exit status: 0 if the object will fly, 1 if it won't. Nothing is printed.
#
# Examples:
#   will_it_fly 1 2 5      # Q is (1 2), W is 5: status 1
#   # 1+2 is less than the maximum possible weight, but it's unbalanced.
#
#   will_it_fly 3 2 3 1    # Q is (3 2 3), W is 1: status 1
#   # it's balanced, but 3+2+3 is more than the maximum possible weight.
#
#   will_it_fly 3 2 3 9    # Q is (3 2 3), W is 9: status 0
#   # 3+2+3 is less than the maximum possible weight, and it's balanced.
#
#   will_it_fly 3 5        # Q is (3), W is 5: status 0
#   # 3 is less than the maximum possible weight, and it's balanced.
will_it_fly() {
  local -a q=("${@:1:$#-1}")
  local w=${!#}
  local n=${#q[@]} sum=0 i

  for ((i = 0; i < n; i++)); do
    ((q[i] == q[n - 1 - i])) || return 1
    ((sum += q[i]))
  done

  ((sum <= w))
}
