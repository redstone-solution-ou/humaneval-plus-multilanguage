# Usage: check_dict_case [KEY VALUE]...
#
# Given a dictionary, passed as alternating KEY and VALUE words, succeed
# (exit status 0) if all keys are in lower case or all keys are in upper case,
# else fail (exit status 1).
# A key is in lower case if it has at least one letter and no upper case
# letter, and in upper case if it has at least one letter and no lower case
# letter. Other characters, such as digits and underscores, are ignored.
# The function fails if the given dictionary is empty (no arguments).
# It prints nothing.
#
# Examples:
#   check_dict_case a apple b banana                  # status 0 (true)
#   check_dict_case a apple A banana B banana         # status 1 (false)
#   check_dict_case a apple 8 banana                  # status 1 (false)
#   check_dict_case Name John Age 36 City Houston     # status 1 (false)
#   check_dict_case STATE NC ZIP 12345                # status 0 (true)
check_dict_case() {
  echo "not implemented" >&2; return 1
}
