# check CASE A B C EXPECTED, where EXPECTED is true or false
check() {
  local c=$1; shift
  local expected=$4 got status
  right_angle_triangle "$1" "$2" "$3" >/dev/null
  status=$?
  case $status in
    0) got=true ;;
    1) got=false ;;
    *) got="exit status $status" ;;
  esac
  if [[ $got != "$expected" ]]; then
    echo "case $c: right_angle_triangle $1 $2 $3: got $got, expected $expected"
    exit 1
  fi
}
