#!/usr/bin/env bash

# Usage: closest_integer VALUE
#
# Print to stdout the integer closest to VALUE, a string that represents a
# number. If the number is equidistant from two integers, round it away from
# zero.
#
# Examples:
#   closest_integer "10"      # prints 10
#   closest_integer "15.3"    # prints 15
#
# Note:
#   Rounding away from zero means that if the given number is equidistant from
#   two integers, the one to print is the one that is the farthest from zero.
#   For example, closest_integer "14.5" prints 15 and closest_integer "-14.5"
#   prints -15.
closest_integer() {
  # Exact decimal arithmetic on the digits: no precision is lost, whatever
  # the number of digits.
  local v=$1 sign="" ip fp zeros
  local -i exp=0 n
  v=${v//[[:space:]]/}
  case $v in
    -*) sign=-; v=${v#-} ;;
    +*) v=${v#+} ;;
  esac
  if [[ $v == *[eE]* ]]; then
    local e=${v##*[eE]} esign=""
    v=${v%%[eE]*}
    case $e in
      -*) esign=-; e=${e#-} ;;
      +*) e=${e#+} ;;
    esac
    exp=$((10#${e:-0}))
    [[ -n $esign ]] && exp=$((-exp))
  fi
  if [[ $v == *.* ]]; then
    ip=${v%%.*} fp=${v#*.}
  else
    ip=$v fp=""
  fi
  # Move the decimal point by the exponent.
  if ((exp > 0)); then
    printf -v zeros '%*s' "$exp" ''
    fp+=${zeros// /0}
    ip+=${fp:0:exp}
    fp=${fp:exp}
  elif ((exp < 0)); then
    n=$((-exp))
    printf -v zeros '%*s' "$n" ''
    ip=${zeros// /0}$ip
    fp=${ip:${#ip}-n}$fp
    ip=${ip:0:${#ip}-n}
  fi
  # No leading zeros.
  ip=${ip#"${ip%%[!0]*}"}
  ip=${ip:-0}
  # A fraction of at least one half rounds away from zero.
  if [[ ${fp:0:1} == [5-9] ]]; then
    ip=$(echo "$ip + 1" | BC_LINE_LENGTH=0 bc)
  fi
  [[ $ip == 0 ]] && sign=""
  printf '%s\n' "$sign$ip"
}
