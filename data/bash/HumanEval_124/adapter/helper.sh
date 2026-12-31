# check CASE DATE EXPECTED, where EXPECTED is true or false
check() {
  local c=$1; shift
  local date=$1 expected=$2 result status
  ( valid_date "$date" )
  status=$?
  case $status in
    0) result=true ;;
    1) result=false ;;
    *) result="exit status $status" ;;
  esac
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: valid_date %q: got %s, expected %s\n' "$c" "$date" "$result" "$expected"
    exit 1
  fi
}
