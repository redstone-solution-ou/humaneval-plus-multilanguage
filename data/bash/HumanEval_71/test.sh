source ./solution.sh

# check CASE EXPECTED A B C
check() {
  local c=$1; shift
  local expected=$1; shift
  local got
  local number='^[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?$'
  got=$(triangle_area "$@")
  if ! [[ $got =~ $number ]] ||
    ! gawk -v g="$got" -v e="$expected" 'BEGIN {
        g += 0; e += 0
        d = g - e; if (d < 0) d = -d
        m = e < 0 ? -e : e
        exit !(d <= 1e-06 + 1e-7 * m)
      }'; then
    printf 'case %s: triangle_area %s: got %q, expected %s\n' "$c" "$*" "$got" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 6.0 3.0 4.0 5.0
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 -1.0 1.0 2.0 10.0
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 8.18 4.0 8.0 5.0
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 1.73 2.0 2.0 2.0
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 -1.0 1.0 2.0 3.0
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 16.25 10.0 5.0 7.0
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 -1.0 2.0 6.0 3.0
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 0.43 1.0 1.0 1.0
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 -1.0 2.0 2.0 10.0
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 29.93 8.0 9.0 15.0
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 59.81 10.0 12.0 15.0
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 24.49 7.0 7.0 10.0
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 8.63 3.6 4.8 6.1
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 60.0 8.0 15.0 17.0
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 24.0 6.0 8.0 10.0
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 12.0 5.0 5.0 8.0
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 54.0 9.0 12.0 15.0
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 84.0 7.0 24.0 25.0
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 2.9 2.0 3.0 4.0
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 248.55 24.0 23.0 25.0
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 21.22 7.0 7.0 7.0
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 6.0 3.0 5.0 4.0
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 256.1 24.0 24.0 25.0
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 49.16 9.0 11.0 15.0
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 11.62 6.0 8.0 4.0
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 26.78 3.0 23.0 25.0
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 3.8 2.0 5.0 4.0
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 -1.0 8.0 9.0 17.0
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 2.83 3.0 2.0 3.0
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 -1.0 2.0 9.0 2.0
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 19.0 5.0 8.0 8.0
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 -1.0 8.0 15.0 2.0
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 12.18 10.0 12.0 3.0
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 -1.0 6.0 17.0 4.0
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 23.82 7.0 7.0 11.0
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 27.81 10.0 8.0 7.0
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 73.77 9.0 17.0 17.0
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 4.47 3.0 3.0 4.0
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 -1.0 24.0 7.0 5.0
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 35.5 7.0 23.0 17.0
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 11.4 6.0 5.0 10.0
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 -1.0 3.0 22.0 25.0
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 246.95 22.0 25.0 25.0
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 143.98 23.0 17.0 17.0
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 -1.0 6.0 23.0 10.0
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 226.3 22.0 25.0 22.0
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 -1.0 8.0 14.0 2.0
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 68.95 6.0 24.0 23.0
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 14.43 4.8 7.091641840978975 6.1
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 24.44 7.0 11.0 17.0
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 38.25 12.0 18.0 8.0
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 5.56 3.0 4.0 4.0
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 -1.0 12.0 18.0 3.0
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 -1.0 2.0 17.0 10.0
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 -1.0 24.0 7.0 6.0
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 -1.0 4.0 10.0 4.0
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 17.89 6.0 8.0 6.0
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 52.37 15.0 7.0 17.0
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 2.83 2.0 3.0 3.0
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 24.49 10.0 7.0 7.0
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 -1.0 8.0 15.0 4.0
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 256.1 24.0 25.0 24.0
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 -1.0 2.0 4.0 7.0
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 270.63 25.0 25.0 25.0
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 31.94 7.0 11.0 16.0
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 13.64 6.0 5.0 6.0
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 14.14 5.0 9.0 6.0
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 1.98 2.0 2.0 3.0
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 -1.0 4.0 3.0 23.0
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 26.83 9.0 8.0 7.0
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 173.64 16.0 25.0 22.0
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 0.97 2.0 1.0 2.0
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 3.9 3.0 3.0 3.0
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 -1.0 6.0 23.0 6.0
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 -1.0 1.0 17.0 4.0
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 77.95 12.0 13.0 18.0
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 129.8 18.0 17.0 17.0
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 -1.0 8.0 9.0 1.0
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 -1.0 8.0 18.0 1.0
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 52.15 13.0 9.0 12.0
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 51.05 7.0 15.0 15.0
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 31.22 10.0 8.0 8.0
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 64.39 9.0 15.0 15.0
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 47.81 12.0 8.0 15.0
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 -1.0 10.0 5.0 5.0
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 26.99 11.0 18.0 8.0
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 98.29 12.0 18.0 17.0
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 -1.0 7.0 15.0 8.0
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 9.98 4.8 4.8 4.8
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 58.23 7.0 17.0 17.0
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 -1.0 9.0 2.0 3.0
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 0.43 1.0 1.0 1.0
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 -1.0 8.0 17.0 8.0
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 31.95 6.0 17.0 22.0
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 -1.0 9.0 1.0 7.0
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 34.2 9.0 8.0 10.0
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 12.0 6.0 5.0 5.0
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 -1.0 4.0 15.0 2.0
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 44.06 25.0 11.0 15.0
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 7.5 15.0 1.0 15.0
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 -1.0 5.0 5.0 10.0
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 -1.0 16.0 1.0 15.0
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 -1.0 6.0 13.0 6.0
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 10.83 5.0 5.0 5.0
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 6.99 3.6 4.8 3.961122069986524
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 8.66 3.961122069986524 4.8 4.8
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 107.33 16.0 14.0 18.0
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 -1.0 1.0 4.0 11.0
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 14.97 15.0 2.0 15.0
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 -1.0 1.0 1.0 3.0
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 -1.0 3.0 4.0 7.0
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 -1.0 2.0 2.0 5.0
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 1.62 1.5 2.5 3.5
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 43301270.19 10000.0 10000.0 10000.0
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 -1.0 3.0 3.0 6.0
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 -1.0 10.0 10.0 20.0
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 1.11 1.5 2.4 3.7
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 -1.0 2.0 2.0 4.0
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 -1.0 3.0 4.0 12.0
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 1.71 1.5 2.4 2.4
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 10.0 1.0 20.0 20.0
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 1.08 1.5 2.4 1.5
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 -1.0 6.0 10.0 20.0
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 -1.0 1.0 1.0 4.0
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 1.12 1.5 2.243582514020111 1.5
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 1.11 1.5 3.7 2.4
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 2.46 2.243582514020111 3.5 2.243582514020111
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 4.47 3.0 4.0 3.0
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 1.75 1.5 2.5 2.4
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 45.6 12.0 10.0 20.0
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 0.85 1.3641985205078329 1.5 1.3641985205078329
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 -1.0 10.0 6.0 20.0
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 1.85 1.642992027072514 2.4 2.4
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 7.48 3.0 5.0 6.0
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 1.88 1.642992027072514 2.5 3.5
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 -1.0 12.0 1.0 3.0
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 -1.0 1.0 2.0 6.0
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 0.97 1.5 1.5 1.5
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 28.62 6.0 10.0 10.0
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 -1.0 12.0 1.0 1.0
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 1.63 2.4 1.4196153211881317 2.4
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 2.85 2.5 4.195352879634535 2.5
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 -1.0 10000.0 11.0 12.0
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 9.92 5.0 4.0 6.0
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 -1.0 1.0 10.0 20.0
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 -1.0 4.0 3.0 10.0
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 -1.0 10.0 6.0 19.0
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 -1.0 4.0 20.0 4.0
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 -1.0 3.0 5.0 10000.0
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 16.58 6.0 10.0 6.0
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 -1.0 1.5 4.0558686746888934 2.4
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 34.98 12.0 10.0 7.0
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 -1.0 5.0 12.0 5.0
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 -1.0 4.0 4.0 20.0
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 -1.0 1.5 3.7 1.6354243288923729
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 1.98 4.0 1.0 4.0
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 -1.0 12.0 3.0 1.0
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 -1.0 1.0 5.0 1.0
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 57.0 20.0 19.0 6.0
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 -1.0 1.5 2.1563641569599024 4.0558686746888934
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 -1.0 2.0 4.0 2.0
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 -1.0 3.0 10000.0 7.0
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 -1.0 4.0 12.0 4.0
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 8.94 7.0 3.0 6.0
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 1.03 1.5 1.642992027072514 1.5
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 1.51 2.1563641569599024 1.4196153211881317 2.4
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 -1.0 12.0 10.0 1.0
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 -1.0 11.0 6.0 19.0
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 -1.0 9.0 6.0 20.0
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 17.86 12.0 12.0 3.0
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 11.31 6.0 4.0 6.0
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 2.77 1.642992027072514 3.4498437377515523 3.5
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 59.32 6.0 20.0 20.0
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 52.39 19.0 12.0 10.0
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 7.81 5.0 4.0 4.0
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 -1.0 4.0 10.0 6.0
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 -1.0 6.0 10.0 21.0
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 -1.0 1.0 21.0 1.0
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 -1.0 1.5 1.6608803064021642 3.7
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 -1.0 1.5 4.0558686746888934 2.1678576332328428
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 27.5 5.0 11.0 12.0
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 -1.0 10000.0 11.0 20.0
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 -1.0 12.0 3.0 3.0
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 1.43 2.262075142531277 2.1678576332328428 1.3641985205078329
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 6.78 4.0 7.0 4.0
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 -1.0 3.0 12.0 6.0
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 -1.0 6.0 3.0 3.0
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 -1.0 1.5 3.7 2.148304047537571
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 4.65 4.0558686746888934 2.4 4.0558686746888934
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 1.63 1.4196153211881317 2.4 2.4
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 1.75 1.6354243288923729 2.1563641569599024 2.560595193053081
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 1.23 1.5 1.642992027072514 2.1678576332328428
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 -1.0 10000.0 10.0 20.0
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 32.84 6.0 11.0 12.0
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 -1.0 1.0 2.0 4.0
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 0.82 2.33812767354038 0.7033385138748636 2.4
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 0.78 1.5 1.1510404896538393 2.243582514020111
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 -1.0 12.0 1.0 2.0
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 1.04 1.5 2.5 1.5
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 -1.0 0.8437220480478858 4.157230829281458 2.4
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 16.35 11.0 3.0 11.0
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 55.93 21.0 19.0 6.0
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 1.56 1.5 2.4430443203125956 2.0977671953307357
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 0.87 1.4196153211881317 1.4196153211881317 1.4196153211881317
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 9.56 6.0 4.0 9.0
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 -1.0 20.0 4.0 8.0
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 -1.0 21.0 5.0 10.0
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 61.48 13.0 11.0 12.0
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 50.06 18.0 6.0 21.0
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 25000.0 5.0 10000.0 10000.0
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 -1.0 2.0 3.0 11.0
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 3.87 2.0 4.0 4.0
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 1.1 0.9326237111951746 2.4 2.4
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 -1.0 6.0 13.0 3.0
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 0.71 2.262075142531277 2.1678576332328428 0.6542952965279305
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 29.34 5.0 12.0 12.0
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 0.94 2.084281061132473 2.5 0.9326237111951746
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 41.95 17.0 6.0 21.0
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 -1.0 2.0 3.0 18.0
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 -1.0 2.0 1.0 4.0
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 4.17 2.5 3.4498437377515523 3.7
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 1.0 1.3641985205078329 2.243582514020111 1.5
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 4.71 4.157230829281458 4.0558686746888934 2.4
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 -1.0 1.0 5.0 20.0
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 59.32 20.0 20.0 6.0
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 2.18 2.4430443203125956 2.4 1.9698229422274585
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 89.8 10.0 20.0 18.0
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 8.71 3.0 6.0 6.0
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 64.81 10.0 13.0 17.0
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 35.89 12.0 13.0 6.0
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 0.53 0.622155751870696 2.084281061132473 2.5
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 -1.0 10.0 1.0 9.0
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 28.62 10.0 6.0 10.0
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 -1.0 21.0 10.0 10.0
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 -1.0 11.0 3.0 4.0
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 51.5 9.0 13.0 19.0
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 -1.0 1.200314718419552 1.1926090998134464 2.7631966786277014
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 -1.0 10000.0 20.0 6.0
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 1.12 2.243582514020111 1.5 1.5
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 -1.0 3.0 10000.0 6.0
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 -1.0 10.0 3.0 2.0
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 4.62 2.5 4.442719755691903 3.7
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 -1.0 6.0 11.0 21.0
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 -1.0 12.0 3.0 8.0
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 -1.0 6.0 13.0 2.0
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 2.32 2.5 4.195352879634535 2.243582514020111
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 0.77 1.3641985205078329 2.243582514020111 1.267558555857357
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 2.15 2.262075142531277 2.1678576332328428 2.262075142531277
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 -1.0 6.0 10000.0 6.0
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 165.51 18.0 20.0 21.0
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 -1.0 12.0 4.0 6.0
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 122.94 13.0 20.0 20.0
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 -1.0 11.0 4.0 4.0
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 -1.0 12.0 3.0 17.0
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 34639.28 9999.0 10000.0 7.0
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 -1.0 3.9329677858307948 2.128791392500959 1.267558555857357
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 -1.0 4.0558686746888934 0.7033385138748636 0.7033385138748636
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 2.49 2.4 2.4 2.4
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 10.26 3.0 7.0 7.0
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 -1.0 21.0 3.0 10.0
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 -1.0 12.0 6.0 6.0
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 -1.0 19.0 1.0 4.0
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 43304156.7 10000.0 10000.0 10001.0
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 14.7 7.0 6.0 5.0
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 1.09 1.8341166265297297 1.5 1.5
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 3.6 4.0558686746888934 1.8223871525574837 4.0558686746888934
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 2.15 2.3974882322548865 2.4 1.9698229422274585
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 1.62 2.128791392500959 1.6354243288923729 2.1563641569599024
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 1.49 1.3641985205078329 2.243582514020111 2.3432505278674434
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 29997.0 9999.0 6.0 9999.0
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 -1.0 5.0 20.0 4.0
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 -1.0 12.0 3.0 2.0
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 56.28 19.0 6.0 19.0
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 2.07 2.4 2.1647966283290505 2.038421077762675
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 0.53 1.6608803064021642 0.6542952965279305 1.6608803064021642
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 -1.0 6.0 4.0 12.0
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 5.65 3.4498437377515523 3.7 3.7
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 0.68 2.084281061132473 2.1678576332328428 0.6542952965279305
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 -1.0 8.0 10000.0 6.0
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 1.98 1.0 4.0 4.0
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 23.66 4.0 12.0 12.0
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 -1.0 1.0 3.0 4.0
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 -1.0 1.0 5.0 2.0
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 2.49 4.157230829281458 2.4 2.4
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 35.07 9.0 9.0 9.0
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 -1.0 3.0 6.0 3.0
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 57.0 6.0 19.0 20.0
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 -1.0 1.0 6.0 2.0
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 45.17 11.0 9.0 11.0
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 -1.0 4.0 6.0 2.0
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 40.25 9.0 12.0 9.0
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 2.32 2.1647966283290505 2.4 2.4
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 39684.28 8.0 9999.0 10000.0
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 22.45 10.0 5.0 9.0
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 -1.0 1.3641985205078329 0.8706143907765709 2.243582514020111
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 -1.0 2.0 5.0 2.0
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 -1.0 2.0 3.0 17.0
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 1.54 2.128791392500959 2.243582514020111 1.5
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 5.56 6.0 2.0 7.0
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 -1.0 1.0 6.0 10.0
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 32.25 8.0 9.0 9.0
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 0.49 1.8271158639570797 2.262075142531277 0.6542952965279305
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 -1.0 3.0 2.0 11.0
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 -1.0 7.0 13.0 2.0
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 -1.0 10.0 20.0 3.0
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 3.3 3.4498437377515523 2.8483563393502944 2.33812767354038
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 -1.0 3.0 19.0 4.0
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 -1.0 2.0 10001.0 2.0
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 1.45 1.5 1.9329103191414176 2.4430443203125956
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 0.54 1.8271158639570797 2.262075142531277 0.686661599347447
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 -1.0 1.3985411647382533 4.0558686746888934 2.1678576332328428
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 -1.0 1.5 2.5 0.8706143907765709
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 -1.0 3.0 8.0 3.0
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 -1.0 8.0 3.0 2.0
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 16.07 9.0 5.0 13.0
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 -1.0 21.0 6.0 10.0
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 2.03 2.1678576332328428 2.1678576332328428 2.1678576332328428
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 1.08 0.9426819238709225 2.33812767354038 2.33812767354038
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 -1.0 4.0 10001.0 13.0
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 5.33 3.0 6.0 4.0
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 7.17 4.07628098856003 4.0558686746888934 4.07628098856003
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 2.47 2.4 2.2818215819260073 2.494614380837856
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 -1.0 10000.0 17.0 17.0
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 35.62 4.0 18.0 19.0
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 -1.0 12.0 6.0 4.0
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 25.4 17.0 3.0 17.0
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 1.34 1.5 1.9329103191414176 1.9329103191414176
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 2.5 1.642992027072514 3.131397785578148 3.1721622755476457
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 29.93 10.0 6.0 12.0
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 80.48 13.0 21.0 13.0
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 80.48 21.0 13.0 13.0
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 42.43 11.0 9.0 10.0
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 -1.0 18.0 6.0 10.0
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 98.91 21.0 20.0 10.0
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 -1.0 20.0 10.0 4.0
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 60005.99 10001.0 12.0 10001.0
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 14.95 12.0 6.0 7.0
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 -1.0 1.200314718419552 0.9463641485630762 2.7631966786277014
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 13.64 5.0 6.0 6.0
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 -1.0 9999.0 6.0 6.0
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 48.81 11.0 13.0 9.0
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 1.21 1.5 2.038421077762675 1.6354243288923729
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 -1.0 10000.0 1.0 21.0
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 -1.0 0.8437220480478858 4.157230829281458 1.6629322548740264
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 17.86 12.0 3.0 12.0
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 0.84 2.2430034847370095 1.200314718419552 1.5
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 56.72 20.0 11.0 12.0
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 43.82 11.0 13.0 8.0
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 8.94 3.0 6.0 7.0
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 1.6 1.7425763109349286 2.036174656564886 2.036174656564886
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 10.5 1.0 21.0 21.0
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 -1.0 21.0 4.0 13.0
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 28.41 3.0 19.0 19.0
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 -1.0 1.0 3.0 1.0
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 1.29 1.6161161492974772 2.4430443203125956 1.6161161492974772
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 -1.0 9.0 4.0 4.0
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 -1.0 8.0 2.0 2.0
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 1.07 2.5 0.8706143907765709 2.5
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 72.0 17.0 12.0 12.0
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 5.56 4.0 3.0 4.0
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 -1.0 4.0558686746888934 0.7033385138748636 2.262075142531277
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 1.36 1.5 2.4430443203125956 1.82003153357376
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 1.33 2.1678576332328428 1.2865323183268573 2.1678576332328428
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 2.4 2.4 2.2692536905847067 2.4
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 -1.0 2.1647966283290505 3.1362954706820205 0.7547267194279496
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 -1.0 1.0 5.0 4.0
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 0.19 0.6542952965279305 0.6542952965279305 0.6542952965279305
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 37.95 12.0 11.0 7.0
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 25000.0 10000.0 5.0 10000.0
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 3.19 2.1647966283290505 3.1362954706820205 3.1362954706820205
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 60.79 19.0 13.0 10.0
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 5.01 2.5 4.195352879634535 4.195352879634535
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 22.19 9.0 11.0 5.0
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 -1.0 4.0 3.0 8.0
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 2.04 3.131397785578148 2.036174656564886 2.036174656564886
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 -1.0 1.8942368652837256 1.5 3.7
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 49.61 5.0 20.0 20.0
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 -1.0 10001.0 2.0 12.0
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 -1.0 9999.0 6.0 3.0
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 1.38 2.374627814375018 2.1678576332328428 1.2865323183268573
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 -1.0 1.642992027072514 3.4498437377515523 1.1926090998134464
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 -1.0 10001.0 3.0 4.0
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 156.32 19.0 19.0 19.0
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 -1.0 1.0 3.0 9999.0
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 1.3 1.6161161492974772 2.4 1.6161161492974772
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 19.6 10.0 4.0 10.0
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 43295496.59 9999.0 10000.0 9999.0
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 1.04 3.0403331185139235 2.5 0.9326237111951746
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 19.6 10.0 10.0 4.0
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 29581.88 10001.0 6.0 10000.0
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 -1.0 3.0 9.0 3.0
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 -1.0 1.0 1.0 12.0
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 0.63 1.200314718419552 2.4 1.4196153211881317
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 5000.0 10000.0 1.0 10000.0
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 -1.0 8.0 13.0 3.0
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 -1.0 1.0 6.0 11.0
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 1.67 1.5 2.2818215819260073 2.4430443203125956
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 1.55 2.1678576332328428 2.1678576332328428 4.0558686746888934
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 -1.0 1.0 20.0 11.0
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 0.5 3.3846415256380586 2.7631966786277014 0.7033385138748636
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 -1.0 12.0 3.0 10000.0
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 -1.0 9.0 3.0 3.0
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 1.55 2.1563641569599024 1.7425763109349286 1.8467976059297913
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 -1.0 10000.0 10.0 17.0
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 0.98 1.6951729635583077 1.5 1.3641985205078329
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 -1.0 10000.0 1.0 11.0
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 1.02 1.9419930401569185 1.5 1.3641985205078329
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 -1.0 11.0 10000.0 11.0
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 39.8 20.0 4.0 20.0
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 49994.99 9999.0 10.0 9999.0
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 -1.0 4.0 4.0 13.0
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 43298383.2 10000.0 9999.0 10000.0
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 14.7 5.0 7.0 6.0
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 -1.0 1.4196153211881317 0.9326237111951746 3.2842576395462033
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 -1.0 5.0 20.0 6.0
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 -1.0 3.0 5.0 18.0
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 -1.0 0.8437220480478858 5.3599327367069565 2.1678576332328428
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 2.49 2.3974882322548865 2.4 2.3974882322548865
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 7.64 8.0 3.0 6.0
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 -1.0 20.0 2.0 3.0
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 1.43 1.3985411647382533 2.1678576332328428 2.1678576332328428
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 1.53 1.3641985205078329 2.2818215819260073 2.4430443203125956
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 2.25 3.7 4.9453223141324845 1.6354243288923729
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 1.68 2.547296836044605 2.262075142531277 1.5
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 1.29 1.3641985205078329 1.8942368652837256 2.4430443203125956
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 -1.0 10.0 5.0 17.0
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 -1.0 4.0 17.0 13.0
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 -1.0 4.0558686746888934 0.7186421266908659 0.7033385138748636
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 -1.0 2.1678576332328428 1.6354243288923729 4.0558686746888934
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 84999.97 10000.0 17.0 10000.0
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 1.11 3.0403331185139235 0.9426819238709225 2.547296836044605
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 1.09 1.8617258937082115 1.5 1.5
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 14.95 12.0 7.0 6.0
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 39.8 4.0 20.0 20.0
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 -1.0 1.0 21.0 11.0
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 -1.0 5.0 10000.0 5.0
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 7.94 4.0 6.0 4.0
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 -1.0 18.0 2.0 3.0
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 -1.0 1.0 2.0 1.0
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 1.39 2.1678576332328428 1.2865323183268573 2.4292543231973256
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 1.98 2.4 2.1647966283290505 1.9329103191414176
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 4.74 2.4 4.195352879634535 4.07628098856003
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 -1.0 2.0 10000.0 6.0
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 6.0 4.0 3.0 5.0
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 -1.0 5.0 2.0 12.0
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 0.69 2.4292543231973256 0.6587933722848219 2.1678576332328428
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 3.6 1.5 4.8599085277703695 4.8599085277703695
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 -1.0 3.0 6.0 1.0
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 10001.0 10001.0 2.0 10001.0
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 -1.0 1.0 5.0 19.0
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 -1.0 6.0 1.0 2.0
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 -1.0 2.33812767354038 0.8437220480478858 1.267558555857357
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 -1.0 2.084281061132473 0.6542952965279305 0.6542952965279305
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 21.63 7.0 7.0 12.0
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 2.33 2.243154383102723 2.5 2.243154383102723
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 -1.0 2.0 2.0 12.0
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 0.76 4.8599085277703695 2.5 2.4
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 2.09 2.262075142531277 2.1678576332328428 2.1678576332328428
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 -1.0 10.0 6.0 2.0
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 -1.0 10000.0 2.0 12.0
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 4.12 2.5736600105589718 3.4498437377515523 3.4498437377515523
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 8.22 4.195352879634535 4.761807742424063 4.195352879634535
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 18.97 7.0 7.0 6.0
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 -1.0 5.121265754105029 1.5 1.5
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 -1.0 21.0 3.0 9.0
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 1.6 3.9329677858307948 2.128791392500959 2.128791392500959
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 2.19 3.678124396317478 4.9453223141324845 1.6354243288923729
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 2.19 4.9453223141324845 1.6354243288923729 3.678124396317478
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 120.0 16.0 17.0 17.0
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 1.75 1.6354243288923729 2.8483563393502944 2.1563641569599024
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 0.92 2.4292543231973256 1.3641985205078329 1.5
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 48.0 12.0 10.0 10.0
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 -1.0 10001.0 8.0 7.0
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 21.63 11.0 11.0 4.0
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 4.1 2.1678576332328428 3.9329677858307948 3.9329677858307948
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 3.45 1.9329103191414176 3.7 3.7
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 -1.0 12.0 12.0 10001.0
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 1.09 1.5 1.6354243288923729 1.6354243288923729
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 1.61 1.3641985205078329 2.457557909382755 2.4430443203125956
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 17.06 6.0 7.0 6.0
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 2.71 3.678124396317478 1.5 3.7
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 -1.0 5.000194727632692 2.4 2.2818215819260073
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 0.85 1.5 1.3641985205078329 1.3641985205078329
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 68.09 14.0 19.0 10.0
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 -1.0 6.0 12.0 6.0
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 3.68 3.7 2.1563641569599024 4.9453223141324845
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 19.97 2.0 20.0 20.0
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 61.8 7.0 18.0 18.0
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 37.95 14.0 11.0 7.0
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 -1.0 5.000194727632692 2.4 1.4022164083137756
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 109.54 17.0 13.0 20.0
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 -1.0 6.0 6.0 10000.0
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 0.6 1.200314718419552 1.1926090998134464 2.0977671953307357
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 2.16 2.4 2.3065522317615503 2.038421077762675
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 12.0 5.0 6.0 5.0
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 -1.0 10.0 6.0 17.0
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 101.98 21.0 17.0 12.0
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 2.33 2.243154383102723 2.243154383102723 2.5
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 2.6 3.794360538667089 2.4 2.2818215819260073
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 0.98 1.267558555857357 1.672462725576983 1.672462725576983
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 -1.0 12.0 4.0 20.0
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 37.56 19.0 4.0 20.0
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 -1.0 1.5 3.7 1.5
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 26.78 5.0 11.0 11.0
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 54.54 12.0 10.0 12.0
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 -1.0 2.457557909382755 0.6542952965279305 1.2865323183268573
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 10000.0 2.0 10000.0 10000.0
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 25.4 17.0 17.0 3.0
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 -1.0 11.0 20.0 3.0
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 -1.0 5.0 8.0 3.0
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 4.47 4.0 3.0 3.0
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 -1.0 0.6542952965279305 2.1678576332328428 4.0558686746888934
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 1.32 1.9698229422274585 1.6608803064021642 1.6608803064021642
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 -1.0 10.0 1.0 12.0
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 67.53 14.0 11.0 13.0
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 34.86 12.0 12.0 6.0
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 1.38 1.3641985205078329 2.5736600105589718 2.036174656564886
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 -1.0 1.0 21.0 12.0
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 -1.0 10001.0 1.0 16.0
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 58.66 11.0 12.0 12.0
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 1.61 2.3065522317615503 2.5 1.4196153211881317
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 60.4 16.0 11.0 11.0
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 -1.0 1.5 4.0558686746888934 2.084281061132473
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 0.88 1.5806722055724702 1.3641985205078329 1.3641985205078329
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 -1.0 3.0 10001.0 4.0
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 -1.0 4.0 9.0 4.0
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 2.39 2.383272874482817 2.547296836044605 2.1678576332328428
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 -1.0 10.0 2.0 17.0
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 -1.0 1.31630964374628 0.7033385138748636 2.4
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 14.83 10.0 3.0 10.0
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 1.02 2.084281061132473 2.5 0.999057665066928
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 -1.0 16.0 11.0 10001.0
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 -1.0 0.8437220480478858 2.1678576332328428 0.8437220480478858
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 4.46 2.128791392500959 4.761807742424063 4.195352879634535
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 111.47 21.0 21.0 11.0
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 2.41 2.5736600105589718 2.084281061132473 2.5
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 34.2 8.0 9.0 10.0
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 0.59 2.33812767354038 0.5084534820362593 2.4
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 49.48 8.0 13.0 13.0
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 -1.0 4.0 2.0 2.0
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 -1.0 7.0 5.0 10001.0
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 5.42 4.442719755691903 2.444385575870246 5.182676183528757
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 2.16 2.5 1.8942368652837256 2.4430443203125956
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 1.31 1.6161161492974772 2.2818215819260073 1.6161161492974772
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 -1.0 5.0 11.0 2.0
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 -1.0 1.5 1.6629322548740264 3.5
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 -1.0 6.0 19.0 6.0
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 166.27 21.0 19.0 19.0
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 -1.0 1.0 12.0 1.0
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 -1.0 10.0 5.0 18.0
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 -1.0 0.7547267194279496 5.000194727632692 3.678124396317478
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 8.48 4.195352879634535 4.761807742424063 4.379505351125754
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 -1.0 2.1678576332328428 0.5084534820362593 4.0558686746888934
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 23.89 4.0 12.0 13.0
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 35.5 9.0 13.0 8.0
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 0.78 1.1172100175191195 1.5 1.5
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 21.33 8.0 12.0 6.0
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 39.8 20.0 20.0 4.0
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 14.7 5.0 6.0 7.0
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 1.1 1.5 1.8763617511124884 1.5
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 42.79 12.0 11.0 8.0
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 11.79 8.0 8.0 3.0
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 0.79 2.560595193053081 1.4196153211881317 1.4196153211881317
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 -1.0 3.0 14.0 4.0
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 -1.0 13.0 2.0 2.0
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 43.3 10.0 10.0 10.0
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 3.48 3.2842576395462033 2.128791392500959 4.082623609596164
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 1.29 1.5 1.9419930401569185 1.82003153357376
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 2.55 2.6628618810103504 2.2692536905847067 2.4
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 0.79 1.3641985205078329 2.384080250520507 1.3641985205078329
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 27.81 4.0 15.0 14.0
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 1.44 1.5 1.9329103191414176 2.3360169223640765
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 2.45 2.33812767354038 2.4 2.4
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 -1.0 4.0 19.0 2.0
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 -1.0 9.0 1.0 4.0
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 -1.0 0.6287252629258216 0.7547267194279496 3.678124396317478
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 24496.12 5.0 10001.0 10000.0
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 -1.0 19.0 6.0 8.0
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 2.66 2.383272874482817 2.5130512703414154 2.547296836044605
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 16.35 7.0 5.0 7.0
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 -1.0 5.0 8.0 2.0
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 -1.0 3.0 15.0 4.0
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 0.83 1.5 1.201981374203674 1.5
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 24.21 10.0 5.0 10.0
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 4.86 4.0558686746888934 2.4 4.579710571475333
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 3.8 2.0 4.0 5.0
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 150.6 19.0 19.0 18.0
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 -1.0 1.0 10001.0 2.0
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 -1.0 5.0 20.0 1.0
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 -1.0 1.4022164083137756 2.6076642711640567 1.1805686207244295
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 73.48 7.0 22.0 21.0
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 0.77 1.3641985205078329 1.267558555857357 1.3641985205078329
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 24.0 8.0 10.0 6.0
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 -1.0 10001.0 1.0 4.0
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 28.91 20.0 3.0 21.0
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 1.32 1.4196153211881317 2.4 1.8617258937082115
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 5.25 3.4498437377515523 3.5 3.5
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 4.67 3.2842576395462033 3.2842576395462033 3.2842576395462033
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 93.77 10.0 20.0 19.0
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 0.85 1.3985411647382533 1.3985411647382533 1.3985411647382533
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 -1.0 3.0 15.0 11.0
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 81.61 17.0 10.0 22.0
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 -1.0 7.0 2.0 19.0
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 -1.0 10000.0 3.0 17.0
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 -1.0 4.0 3.0 9999.0
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 -1.0 3.0 18.0 4.0
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 -1.0 5.121265754105029 1.5 1.8000031892339765
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 0.7 1.200314718419552 1.200314718419552 1.5
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 -1.0 1.0 1.0 2.0
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 -1.0 10.0 20.0 30.0
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 -1.0 2.0 3.0 6.0
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 0.11 0.5 0.5 0.5
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 0.0 0.1 0.2 0.3
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 500.0 1000.0 1000.0 1.0
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 4.330127018922193e+19 10000000000.0 10000000000.0 10000000000.0
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 -1.0 10000000000.0 10000000000.0 20000000000.0
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 27.5 3.0 19.0 20.0
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 -1.0 10000.0 1.0 1.0
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 3.08 2.5775891893369485 2.4 3.7
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 161.55 19.0 20.0 19.0
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 -1.0 1.5 1.5 3.7
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 14.83 10.0 10.0 3.0
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 -1.0 1.5 0.8664110443033755 3.7
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 2.88 2.5775891893369485 2.5775891893369485 2.5775891893369485
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 -1.0 3.0 2.0 1.0
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 -1.0 2.0 3.0 5.0
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 -1.0 4.0 12.0 3.0
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 2.83 3.0 3.0 2.0
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 6.5 7.0 3.0 5.0
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 31.75 11.0 6.0 11.0
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 94999.96 10000.0 19.0 10000.0
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 167.2 20.0 19.0 20.0
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 39.18 11.0 9.0 9.0
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 -1.0 9.0 3.0 5.0
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 -1.0 1.5 0.503082583107345 3.7
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 -1.0 2.0 5.0 12.0
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 52.68 11.0 19.0 11.0
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 21.93 11.0 12.0 4.0
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 2.5 1.5 3.3689705322719385 3.8779389440890846
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 -1.0 3.7 0.503082583107345 1.5
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 166.27 19.0 21.0 19.0
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 -1.0 3.0 3.0 9.0
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 -1.0 2.5775891893369485 0.503082583107345 3.4328160926834466
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 -1.0 2.0 3.0 1.0
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 1.85 1.5 2.5775891893369485 2.5775891893369485
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 -1.0 1.5 0.8664110443033755 2.5
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 56.92 11.0 18.0 11.0
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 -1.0 3.0 1.0 2.0
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 -1.0 18.0 19.0 10000.0
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 3.32 2.5775891893369485 3.7 2.5775891893369485
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 1.37 1.5 1.9960886727799532 1.9443319502273428
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 -1.0 20.0 2.0 4.0
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 -1.0 3.4328160926834466 1.5 1.5
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 0.6 1.5 0.8664110443033755 1.9938336153289764
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 -1.0 2.0 1.0 1.0
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 -1.0 3.0 3.0 12.0
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 -1.0 4.0 9.0 3.0
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 0.83 3.3689705322719385 0.503082583107345 3.5
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 -1.0 4.0 3.0 12.0
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 45.83 11.0 20.0 11.0
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 28.91 3.0 21.0 20.0
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 2.54 3.5058221358099715 1.9960886727799532 2.5775891893369485
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 4.68 6.0 5.0 2.0
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 5.96 3.4328160926834466 3.6335822420870274 4.207085238320968
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 -1.0 4.207085238320968 0.503082583107345 3.4328160926834466
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 -1.0 1.0 2.0 5.0
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 13.31 9.0 9.0 3.0
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 -1.0 1.9960886727799532 0.8664110443033755 3.7
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 3.31 2.5775891893369485 3.5 2.5775891893369485
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 3.39 1.9960886727799532 4.207085238320968 3.4328160926834466
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 -1.0 1.0 9.0 3.0
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 -1.0 19.0 10000.0 19.0
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 13.31 9.0 3.0 9.0
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 2.37 1.5 3.5 4.360176141608689
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 -1.0 10.0 3.0 3.0
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 -1.0 19.0 9.0 4.0
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 5.45 3.246902781268715 4.207085238320968 3.4328160926834466
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 1.54 1.7553134534575479 2.5 1.7553134534575479
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 1.87 4.207085238320968 2.5775891893369485 1.9960886727799532
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 1.37 1.9960886727799532 1.5 1.9443319502273428
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 -1.0 3.0 21.0 9.0
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 -1.0 0.503082583107345 0.8664110443033755 1.9938336153289764
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 -1.0 1.0 6.0 1.0
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 13.19 6.0 11.0 6.0
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 -1.0 3.5058221358099715 0.5309244958084296 2.5
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 26.66 10.0 9.0 6.0
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 -1.0 2.0 10.0 5.0
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 -1.0 7.0 1.0 1.0
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 -1.0 2.0 5.0 11.0
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 6.32 3.7 3.6335822420870274 4.207085238320968
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 1.98 3.0 2.0 2.0
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 -1.0 1.5 1.9960886727799532 4.917579198095192
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 -1.0 18.0 1.0 2.0
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 4.68 3.3689705322719385 3.246902781268715 3.246902781268715
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 -1.0 10.0 5.0 2.0
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 22.3 3.0 21.0 19.0
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 -1.0 6.0 9.0 20.0
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 -1.0 8.0 5.0 3.0
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 -1.0 1.5 1.5 3.4328160926834466
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 -1.0 6.0 4.0 19.0
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 -1.0 4.0 4.0 12.0
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 2.9 2.0 4.0 3.0
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 -1.0 0.5373016430540158 0.789022824347914 1.5
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 -1.0 10001.0 9.0 3.0
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 -1.0 1.0 1.0 10.0
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 -1.0 1.0689146796445856 1.9960886727799532 4.917579198095192
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 31.98 10.0 11.0 20.0
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 -1.0 10.0 7.0 10001.0
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 -1.0 1.9960886727799532 1.5 3.7
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 36.5 11.0 7.0 11.0
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 1.64 0.789022824347914 4.163437455766259 4.163437455766259
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 -1.0 4.0 7.0 11.0
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 0.38 2.1577955006176532 2.5775891893369485 0.5309244958084296
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 -1.0 4.207085238320968 0.789022824347914 1.9960886727799532
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 -1.0 10.0 3.0 6.0
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 -1.0 1.0 6.0 10000.0
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 -1.0 1.0 4.0 3.0
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 1.79 3.3689705322719385 1.060745627088426 3.5058221358099715
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 1.1 1.5 2.32075270734248 1.5
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 37.42 9.0 9.0 10.0
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 -1.0 6.0 1.0 1.0
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 3.22 1.7804616625202718 3.6335822420870274 4.207085238320968
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 27.5 20.0 3.0 19.0
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 -1.0 1.0689146796445856 2.3063784440650927 4.917579198095192
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 -1.0 0.5373016430540158 1.9960886727799532 4.917579198095192
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 -1.0 1.060745627088426 0.503082583107345 3.4328160926834466
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 17.55 9.0 4.0 9.0
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 4.1 3.367869620967685 2.5775891893369485 3.5
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 0.85 1.2532845399179122 2.32075270734248 1.5
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 -1.0 2.5775891893369485 0.5309244958084296 3.4328160926834466
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 -1.0 2.5775891893369485 0.503082583107345 3.784199020712859
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 1.06 4.207085238320968 0.503082583107345 4.207085238320968
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 36.66 10.0 10.0 8.0
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 -1.0 19.0 2.0 4.0
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 4.19 2.5775891893369485 3.5 3.5
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 1.5 1.5 2.4 3.459071983029828
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 2.24 3.4328160926834466 2.32075270734248 1.9960886727799532
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 2.11 3.4328160926834466 2.5 1.7553134534575479
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 14.7 7.0 5.0 6.0
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 13.27 3.0 10.0 9.0
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 3.62 2.201886913968485 3.5 3.4328160926834466
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 10.95 11.0 2.0 11.0
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 1.53 1.060745627088426 4.360176141608689 3.6335822420870274
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 87.69 9.0 20.0 20.0
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 -1.0 7.0 5.0 12.0
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 37.42 10.0 9.0 9.0
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 -1.0 20.0 7.0 4.0
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 21.61 9.0 5.0 9.0
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 -1.0 9.0 3.0 6.0
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 -1.0 6.0 20.0 6.0
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 161.55 20.0 19.0 19.0
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 12.0 5.0 5.0 6.0
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 11.83 8.0 3.0 9.0
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 -1.0 3.0 10.0 3.0
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 4.68 2.0 6.0 5.0
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 -1.0 3.0 3.0 21.0
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 -1.0 0.789022824347914 2.628975182302735 4.163437455766259
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 31.75 6.0 11.0 11.0
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 -1.0 2.1746667368809547 0.8664110443033755 3.7
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 -1.0 1.0 19.0 20.0
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 -1.0 3.0 12.0 4.0
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 -1.0 2.0 2.0 19.0
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 -1.0 4.0 9999.0 2.0
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 9.81 9.0 5.0 5.0
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 -1.0 1.0 11.0 1.0
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 -1.0 10000.0 4.0 4.0
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 -1.0 4.163437455766259 6.208338272407481 1.9960886727799532
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 4.24 2.5775891893369485 3.5740269495384656 3.5
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 1.01 1.5 2.367970294271218 3.7
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 6.59 3.4328160926834466 4.207085238320968 4.207085238320968
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 -1.0 9.0 5.0 3.0
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 8.15 4.207085238320968 4.64480014813984 4.207085238320968
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 -1.0 1.0 7.0 2.0
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 -1.0 4.917579198095192 1.5 0.3411767253815125
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 10.95 2.0 11.0 11.0
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 -1.0 2.0 1.0 19.0
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 -1.0 7.0 8.0 10000.0
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 -1.0 10.0 20.0 10.0
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 -1.0 9.0 10000.0 10.0
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 -1.0 4.0 9999.0 4.0
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 1.2 1.9960886727799532 1.5 1.6321291998415466
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 5.24 3.5740269495384656 3.367869620967685 3.5
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 5.2 3.246902781268715 3.246902781268715 4.207085238320968
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 13.64 9.0 4.0 12.0
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 2.92 2.5775891893369485 2.4 2.8915419464931533
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 -1.0 18.0 10001.0 5.0
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 1.11 1.5 1.957944137251767 1.5
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 6.93 4.0 4.0 4.0
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 64.33 12.0 18.0 11.0
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 -1.0 3.0 3.0 11.0
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 4.65 2.7339212786584164 4.917579198095192 3.5
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 160.75 20.0 18.0 20.0
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 -1.0 1.0 9.0 4.0
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 42.43 11.0 19.0 10.0
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 -1.0 11.0 9.0 20.0
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 8.71 6.0 3.0 6.0
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 -1.0 4.0 4.0 21.0
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 1.7 2.32075270734248 1.8696675963417573 1.8696675963417573
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 -1.0 9999.0 7.0 5.0
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 -1.0 1.0 9.0 1.0
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 -1.0 9999.0 3.0 12.0
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 1.63 2.1746667368809547 2.628975182302735 1.5
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 -1.0 20.0 7.0 7.0
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 -1.0 10001.0 2.0 11.0
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 -1.0 20.0 3.0 1.0
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 1.32 3.5058221358099715 2.625974596400467 1.2452726682226072
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 23.66 12.0 12.0 4.0
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 1.99 2.32075270734248 1.8696675963417573 2.32075270734248
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 -1.0 11.0 3.0 3.0
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 -1.0 10001.0 4.0 3.0
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 -1.0 7.0 5.0 2.0
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 7.64 8.0 6.0 3.0
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 -1.0 2.0 19.0 1.0
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 -1.0 10001.0 2.0 10.0
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 5.2 3.246902781268715 4.207085238320968 3.246902781268715
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 14140.01 9998.0 9999.0 3.0
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 3.83 2.2381102658017995 3.4328160926834466 4.207085238320968
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 3.8 4.0 2.0 5.0
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 -1.0 9.0 21.0 6.0
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 -1.0 9.0 7.0 10001.0
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 8.94 9.0 2.0 9.0
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 -1.0 10.0 4.0 20.0
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 3.53 2.7809171317859325 2.8915419464931533 2.8915419464931533
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 -1.0 11.0 9998.0 11.0
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 52.39 11.0 11.0 11.0
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 -1.0 4.0 9999.0 5.0
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 45.83 20.0 11.0 11.0
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 -1.0 3.0 10001.0 21.0
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 3.23 3.4328160926834466 2.1577955006176532 3.030511801987072
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 0.46 2.7809171317859325 0.3411767253815125 2.8915419464931533
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 -1.0 9.0 8.0 10001.0
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 -1.0 5.0 11.0 6.0
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 82.46 21.0 8.0 21.0
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 -1.0 1.7804616625202718 3.6335822420870274 1.7804616625202718
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 4.57 2.9484977977737055 3.367869620967685 3.5
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 -1.0 3.0 1.0 1.0
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 21.18 18.0 3.0 20.0
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 15001.5 3.0 10001.0 10001.0
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 -1.0 10.0 19.0 9998.0
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 2.25 2.3815043434381975 1.970201770310558 2.628975182302735
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 -1.0 18.0 12.0 1.0
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 -1.0 20.0 9998.0 21.0
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 -1.0 8.0 1.0 9.0
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 2.65 2.7809171317859325 2.001423133273598 2.8915419464931533
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 -1.0 8.0 9.0 9998.0
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 13.27 9.0 10.0 3.0
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 42.43 11.0 10.0 9.0
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 -1.0 1.0 1.0 9.0
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 -1.0 3.0 19.0 11.0
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 5.49 11.0 1.0 11.0
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 -1.0 10000.0 11.0 11.0
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 -1.0 3.0 3.0 8.0
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 -1.0 0.37177963614389875 2.5775891893369485 3.358804199499412
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 -1.0 9.0 2.0 20.0
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 1.98 2.4 1.7804616625202718 2.4
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 0.51 0.789022824347914 1.482460007714667 1.9960886727799532
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 -1.0 3.0 21.0 12.0
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 13.42 7.0 4.0 9.0
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 5.17 3.3689705322719385 3.5 3.5
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 6.18 3.7 3.5316349895705246 4.207085238320968
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 4.28 2.9484977977737055 3.0318420283066305 3.5661060159465414
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 11.4 10.0 5.0 6.0
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 -1.0 5.0 6.0 19.0
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 34635.82 9999.0 9998.0 7.0
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 3.45 2.325585792582476 3.0318420283066305 3.4328160926834466
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 -1.0 2.5775891893369485 0.40279626268882396 3.4328160926834466
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 27.5 11.0 12.0 5.0
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 -1.0 2.32075270734248 0.503082583107345 3.784199020712859
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 3.32 3.7160244561805635 2.5775891893369485 2.5775891893369485
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 -1.0 4.0 19.0 4.0
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 27.5 11.0 5.0 12.0
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 3.69 3.246902781268715 3.246902781268715 2.4579482734138156
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 -1.0 2.32075270734248 1.1315109995443282 1.1315109995443282
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 3.49 7.0 1.0 7.0
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 4.39 3.5058221358099715 2.625974596400467 3.7
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 11.05 11.0 9.0 3.0
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 16.35 11.0 11.0 3.0
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 0.9 3.5740269495384656 0.503082583107345 3.5740269495384656
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 0.34 3.3689705322719385 0.503082583107345 3.8341243975029715
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 16.0 9.0 4.0 8.0
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 -1.0 9.0 8.0 19.0
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 3.87 4.0 2.0 4.0
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 -1.0 0.3411767253815125 2.5775891893369485 3.5
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 36.5 7.0 11.0 11.0
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 -1.0 0.503082583107345 0.3411767253815125 3.784199020712859
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 5.55 3.4328160926834466 3.316856186690004 4.207085238320968
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 34.2 9.0 10.0 8.0
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 4.31 2.5775891893369485 4.917579198095192 3.5
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 34.29 7.0 10.0 11.0
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 55.32 11.0 12.0 11.0
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 43870.43 9.0 9998.0 10000.0
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 -1.0 10001.0 3.0 20.0
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 9.92 5.0 6.0 4.0
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 -1.0 4.0 10.0 3.0
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 0.56 1.8696675963417573 1.482460007714667 0.789022824347914
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 3.55 2.678861990883893 3.5058221358099715 2.678861990883893
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 4.67 3.5740269495384656 2.8915419464931533 3.5
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 -1.0 7.0 8.0 1.0
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 18.97 6.0 7.0 7.0
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 14.7 6.0 7.0 5.0
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 6.0 5.0 3.0 4.0
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 0.57 2.1577955006176532 0.5309244958084296 2.1577955006176532
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 18.97 2.0 19.0 19.0
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 40.99 11.0 11.0 8.0
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 18.97 7.0 6.0 7.0
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 45.93 11.0 10.0 10.0
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 -1.0 2.5775891893369485 0.5309244958084296 0.5309244958084296
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 -1.0 9998.0 6.0 20.0
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 4.55 4.917579198095192 3.5058221358099715 2.678861990883893
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 -1.0 21.0 6.0 7.0
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 1.2 1.2807265265156114 1.9960886727799532 1.957944137251767
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 -1.0 3.5118964806288524 0.5309244958084296 0.5309244958084296
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 -1.0 1.1315109995443282 0.5067302806822526 3.7
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 -1.0 18.0 5.0 4.0
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 4.14 3.6736564663845668 3.4328160926834466 2.5
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 3.65 1.5 4.917579198095192 4.917579198095192
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 0.65 2.4579482734138156 2.5775891893369485 0.5309244958084296
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 48.99 10.0 11.0 11.0
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 -1.0 1.0 4.0 1.0
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 43298383.2 10000.0 10000.0 9999.0
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 -1.0 19.0 21.0 10000.0
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 59.32 20.0 6.0 20.0
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 24.21 10.0 10.0 5.0
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 4.29 2.367970294271218 3.6335822420870274 4.207085238320968
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 -1.0 9.0 9998.0 9.0
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 101.98 21.0 10.0 21.0
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 23.82 7.0 11.0 7.0
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 160.75 18.0 20.0 20.0
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 0.93 1.5 3.5259793391344623 4.958203166262308
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 45.93 10.0 10.0 11.0
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 -1.0 1.060745627088426 0.503082583107345 2.685971027356751
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 -1.0 10001.0 5.0 5.0
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 2.65 3.4328160926834466 3.023833703810185 1.7553134534575479
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 52.68 19.0 11.0 11.0
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 1.91 2.678861990883893 1.482460007714667 2.678861990883893
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 -1.0 2.0 9.0 5.0
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 16.0 8.0 4.0 9.0
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 -1.0 9.0 8.0 21.0
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 -1.0 10.0 3.0 5.0
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 12.5 5.0 7.0 5.0
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 4.01 2.8915419464931533 3.8444967857751786 2.7809171317859325
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 35.5 11.0 9.0 8.0
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 -1.0 9999.0 18.0 2.0
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 16.58 10.0 6.0 6.0
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 8661.55 2.0 10002.0 10001.0
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 2.3 1.8173129323162371 2.5775891893369485 3.4328160926834466
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 -1.0 9999.0 6.0 12.0
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 -1.0 1.5 4.360176141608689 2.5775891893369485
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 0.86 3.5058221358099715 3.4328160926834466 0.503082583107345
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 172.34 21.0 19.0 20.0
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 -1.0 2.2381102658017995 2.620487660007657 6.208338272407481
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 3.79 2.592531646989002 3.0318420283066305 3.4328160926834466
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 31.75 11.0 11.0 6.0
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 -1.0 21.0 19.0 10001.0
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 0.96 0.52105239573242 3.7 3.7
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 2.18 1.8495977887811454 2.4 2.7495530227213765
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 -1.0 4.0 8.0 4.0
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 -1.0 2.0 3.0 7.0
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 -1.0 9999.0 2.0 5.0
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 2.75 2.3815043434381975 3.7 2.367970294271218
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 5.86 3.7 3.6335822420870274 3.7
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 33537.66 10000.0 9998.0 7.0
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 -1.0 8.0 3.0 3.0
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 7.09 3.784199020712859 4.958203166262308 3.784199020712859
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 1.12 1.8696675963417573 1.2807265265156114 1.8696675963417573
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 -1.0 1.0 9.0 20.0
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 173.21 20.0 20.0 20.0
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 1.18 0.8317897724869179 3.3689705322719385 3.8779389440890846
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 -1.0 0.5309244958084296 3.529512511196066 1.9960886727799532
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 1.59 3.4328160926834466 4.705954992842067 1.5
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 -1.0 3.0 2.0 8.0
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 100.03 11.0 19.0 19.0
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 56.28 6.0 19.0 19.0
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 98.91 20.0 21.0 10.0
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 2.21 1.2807265265156114 3.5058221358099715 3.5058221358099715
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 6.83 3.1220118375734565 4.64480014813984 4.64480014813984
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 -1.0 1.475401013148001 2.3136608539481305 4.360176141608689
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 -1.0 21.0 3.0 1.0
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 10.26 7.0 3.0 7.0
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 -1.0 8.0 2.0 9999.0
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 2.37 1.9960886727799532 2.5775891893369485 2.5775891893369485
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 7.48 3.0 6.0 5.0
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 16.0 4.0 9.0 8.0
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 95009.46 10001.0 19.0 10001.0
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 0.08 0.789022824347914 2.7819271644061514 1.9960886727799532
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 19.97 20.0 2.0 20.0
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 -1.0 7.0 1.0 10002.0
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 -1.0 9998.0 21.0 21.0
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 8.61 4.899278040010196 4.958203166262308 3.784199020712859
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 1.51 2.5775891893369485 1.2734979643607847 2.377135444015496
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 -1.0 0.3411767253815125 4.163437455766259 6.208338272407481
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 -1.0 2.1746667368809547 0.8664110443033755 0.8664110443033755
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 -1.0 4.0 1.0 5.0
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 1.81 3.5058221358099715 2.625974596400467 1.4996802745331441
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 2.67 3.6335822420870274 1.4996802745331441 4.207085238320968
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 -1.0 19.0 9999.0 13.0
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 1.91 2.678861990883893 2.678861990883893 1.482460007714667
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 -1.0 6.0 18.0 11.0
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 -1.0 10000.0 3.0 7.0
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 -1.0 4.0 3.0 10002.0
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 38.53 11.0 10.0 8.0
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 -1.0 4.207085238320968 0.503082583107345 2.678861990883893
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
  check 1002 5.8 4.782093300355605 4.018999343642049 2.8915419464931533
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
  check 1003 12.29 4.0 11.0 8.0
  [ $? -eq 0 ] && echo "ok 1003 HEP_OK_TOKEN"
  check 1004 24498.57 10001.0 10002.0 5.0
  [ $? -eq 0 ] && echo "ok 1004 HEP_OK_TOKEN"
  check 1005 16.35 3.0 11.0 11.0
  [ $? -eq 0 ] && echo "ok 1005 HEP_OK_TOKEN"
}

hep_chunk_0000
hep_chunk_0001
hep_chunk_0002
hep_chunk_0003
hep_chunk_0004
hep_chunk_0005
hep_chunk_0006
hep_chunk_0007
hep_chunk_0008
hep_chunk_0009
hep_chunk_0010
hep_chunk_0011
hep_chunk_0012
hep_chunk_0013
hep_chunk_0014
hep_chunk_0015
hep_chunk_0016
hep_chunk_0017
hep_chunk_0018
hep_chunk_0019
hep_chunk_0020
echo OK
