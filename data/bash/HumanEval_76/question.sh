# Usage: is_simple_power X N
#
# Succeeds (exit status 0) if the number X is a simple power of N, and
# fails (exit status 1) in other cases. Writes nothing to stdout.
# X is a simple power of N if N**k == X for some integer k.
# X and N are signed 64-bit integers.
#
# For example:
#   is_simple_power 1 4  # => exit status 0 (true)
#   is_simple_power 2 2  # => exit status 0 (true)
#   is_simple_power 8 2  # => exit status 0 (true)
#   is_simple_power 3 2  # => exit status 1 (false)
#   is_simple_power 3 1  # => exit status 1 (false)
#   is_simple_power 5 3  # => exit status 1 (false)
is_simple_power() {
  echo "not implemented" >&2; return 1
}
