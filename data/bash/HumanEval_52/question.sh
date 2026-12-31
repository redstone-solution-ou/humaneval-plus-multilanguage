#!/usr/bin/env bash

# Usage: below_threshold THRESHOLD [NUMBER...]
#
# Succeed if every NUMBER is strictly below THRESHOLD.
# THRESHOLD is an integer; each NUMBER is an integer or a decimal number.
# Prints nothing: the result is the exit status, 0 for true and 1 for false.
#
# Examples:
#   $ below_threshold 100 1 2 4 10 && echo yes || echo no
#   yes
#   $ below_threshold 5 1 20 4 10 && echo yes || echo no
#   no
below_threshold() {
  echo "not implemented" >&2; return 1
}
