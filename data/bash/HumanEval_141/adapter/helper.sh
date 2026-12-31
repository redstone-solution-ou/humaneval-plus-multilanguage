check() {
  local c=$1; shift
  local file_name=$1 expected=$2 result
  result=$(file_name_check "$file_name")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$result" "$expected"
    exit 1
  fi
}
