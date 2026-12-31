# Usage: strongest_extension CLASS_NAME EXTENSION...
#
# You will be given the name of a class and a list of one or more extensions,
# one word per extension. The extensions are to be used to load additional
# classes to the class. The strength of an extension is as follows: let CAP be
# the number of uppercase letters in the extension's name, and let SM be the
# number of lowercase letters in the extension's name; the strength is given by
# the difference CAP - SM.
#
# Find the strongest extension and write a string to stdout in this format:
# ClassName.StrongestExtensionName
# If two or more extensions have the same strength, choose the one that comes
# first in the list.
#
# For example, given "Slices" as the class and the extensions SErviNGSliCes,
# Cheese and StuFfed, write "Slices.SErviNGSliCes", since SErviNGSliCes is the
# strongest extension (its strength is -1).
#
# Example:
#   $ strongest_extension my_class AA Be CC
#   my_class.AA
strongest_extension() {
  local class_name=$1
  shift
  local ext upper lower strength best='' best_strength=''
  for ext in "$@"; do
    upper=${ext//[^[:upper:]]/}
    lower=${ext//[^[:lower:]]/}
    strength=$(( ${#upper} - ${#lower} ))
    if [[ -z $best_strength ]] || (( strength > best_strength )); then
      best=$ext
      best_strength=$strength
    fi
  done
  printf '%s.%s\n' "$class_name" "$best"
}
