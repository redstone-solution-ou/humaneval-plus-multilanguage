source ./solution.sh

# check CASE EXPECTED [NUMBER...] THRESHOLD
# EXPECTED is "true" (exit status 0) or "false" (exit status 1).
check() {
  local c=$1; shift
  local expected=$1; shift
  local status result
  ( has_close_elements "$@" )
  status=$?
  case $status in
    0) result=true ;;
    1) result=false ;;
    *) result="exit status $status" ;;
  esac
  if [[ $result != "$expected" ]]; then
    echo "case $c: got $result, expected $expected" >&2
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 true 1.0 2.0 3.9 4.0 5.0 2.2 0.3
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 false 1.0 2.0 3.9 4.0 5.0 2.2 0.05
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 true 1.0 2.0 5.9 4.0 5.0 0.95
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 false 1.0 2.0 5.9 4.0 5.0 0.8
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 true 1.0 2.0 3.0 4.0 5.0 2.0 0.1
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 true 1.1 2.2 3.1 4.1 5.1 1.0
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 false 1.1 2.2 3.1 4.1 5.1 0.5
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 false 1.0 2.5 3.0 4.5 5.0 6.5 0.4
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 false 1.0 2.0 3.0 2.9 5.0 6.0 0.1
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 false 0.5 0.6 0.7 0.8 0.9 0.05
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 false 10.5 20.5 30.5 25.5 40.5 4.0
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 false 1.1 2.2 3.3 4.4 5.5 6.6 7.7 0.2
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 false 0.1 0.5 1.0 1.5 2.0 0.1
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 false 1.2 2.4 3.6 4.8 0.8
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 false -1.0 -0.5 0.0 0.5 1.0 0.3
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 true -2.0 2.0 3.0 4.0 1.5
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 false 1.0 2.0 3.0 4.0 5.0 0.5
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 true 1.0 2.0 2.9 5.0 6.0 4.4
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 false 1.0 2.0 3.0 4.0 5.0 1.0
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 true 1.0 2.0 3.0 4.0 5.0 4.0 6.6
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 true 1.0 2.5 3.0 4.5 5.0 6.5 0.5837785211547324
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 true 1.0 2.0 3.0 6.0 1.4684959831900988
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 true 1.0 2.0 3.0 4.0 5.0 4.0 1.5
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 true 0.1 0.5 1.0 1.5 2.0 5.0
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 false 1.0 2.0 3.0 6.0 0.5
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 true 1.0 2.0 3.0 4.0 5.0 4.0 3.1145064227603365 1.5
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 false 1.0 2.0 3.0 2.9 5.0 6.0 6.6 0.1
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 true -2.0 2.0 3.0 4.0 1.7909669082553559
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 false -1.0 -0.5 0.0 0.5 1.0 0.05
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 false 0.1 0.5 1.5 2.0 0.1
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 false 10.5 20.5 30.5 25.5 40.5 -1.0 4.0
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 true 1.0 1.4684959831900988 3.0 4.0 5.0 4.0 6.6
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 true 1.0 2.0 3.0 1.4684959831900988
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 false 1.0 2.0 3.0 2.9 5.0 3.1145064227603365 6.6 0.001597775988153055
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 true 1.0 2.0 3.0 4.0 5.0 4.0 0.001597775988153055 6.622770022559026
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 false 0.5 0.7 0.8 0.9 0.05
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 true 1.0 2.0 3.0 4.0 5.0 1.4453152842907233
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 false 1.0 2.5 3.0 4.5 5.0 6.5 0.3
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 false 2.2 3.3 4.4 5.5 6.6 7.7 0.2
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 false 1.0 3.0 4.0 5.0 0.5
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 true 0.1 0.5 1.0 1.5 2.0 0.5 0.4
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 true 1.0 2.0 3.0 2.9 5.0 6.0 2.0 2.0 0.4395081641974091
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 false 1.0 2.5 3.0 4.5 6.5 0.3
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 true 1.0 2.0 3.0 4.0 5.0 2.4442803957785837 1.0 0.5
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 true 1.0 3.0 4.0 5.0 30.5
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 true 1.0 2.5 3.0 4.5 5.0 5.40171670636793 5.40171670636793 0.3
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 true 0.5 0.6 0.7 0.8 3.1145064227603365
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 true 1.0 2.0 6.0 1.4684959831900988
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 true 1.2 2.4 5.5 4.8 2.4
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 true 2.2 3.3 4.4 5.5 6.6 7.7 5.5 0.2
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 false 1.0 2.0 3.0 6.0 0.4
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 true -2.0 3.0 4.0 1.7909669082553559
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 false 0.1 0.5 1.0 1.5 2.0 0.4
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 true 0.1 0.5 1.0 1.5 2.0 6.0 4.029509770611085
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 true 1.2 2.4 6.622770022559026 4.8 3.0791117034371744
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 true 1.0 2.5 3.0 4.5 5.0 6.5 5.51097214523066 0.5837785211547324
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 true 0.1 0.5 1.0 1.5 2.0 4.8
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 true 1.0 2.0 3.0 2.9 5.0 3.1145064227603365 6.6 25.5
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 true 1.0 2.0 3.0 2.9 5.0 6.0 2.0 2.0 10.5
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 true 1.0 3.0 4.28359856787508
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 false 1.0 2.0 3.0 2.9 6.0 0.1
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 true 1.2 2.4 6.32960401348287 4.8 2.4
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 true -2.0 4.029509770611085 3.0 4.0 1.5
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 true 1.2 2.4 6.32960401348287 4.8 2.5
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 true 1.0 2.0 3.0 2.9 5.0 6.0 2.0 0.1
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 false 1.2 2.4 6.32960401348287 4.8 0.1
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 true 1.2 2.4 6.32960401348287 4.220732489926661 1.5434921314453987
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 true -1.0 -0.5 0.0 0.5 1.0 3.0791117034371744
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 false 2.0 3.0 0.4
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 true 0.1 0.5 1.0 1.5 2.0 0.5 0.5872031050795127
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 false 10.5 20.5 30.5 25.5 40.5 4.08640576656449
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 true 0.5 0.7 0.8 0.9 0.5956038469909051
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 true 1.0 2.0 3.0 4.0 5.0 4.0 3.1145064227603365 3.7502832308571223 1.5
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 true -2.0 2.0 3.0 4.0 6.622770022559026
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 false 10.5 30.5 25.5 40.5 4.08640576656449
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 true 0.1 0.5 1.0 1.5 2.0 0.5872031050795127
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 true 1.0 2.0 3.0 4.0 5.0 4.0 0.001597775988153055 4.08640576656449 6.622770022559026
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 true 1.0 2.0 3.0 6.0 2.0 0.4
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 true 1.2 2.4 6.32960401348287 4.8 2.4 2.4
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 true 1.2 2.4 6.622770022559026 4.8 9.342174793939517
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 true 2.4 6.32960401348287 4.8 2.4
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 true 1.2 2.4 6.622770022559026 4.8 7.7
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 true 1.0 9.342174793939517 4.0 5.0 30.5
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 true 1.0 2.0 3.0 4.0 5.0 6.622770022559026
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 true 0.1 0.5 1.0 1.5 2.0 2.7536386742063454 0.5872031050795127
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 true 0.5 0.6 0.7 0.8 0.5956038469909051 7.7
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 true -1.0 1.0 0.0 0.5 1.0 0.3
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 true 1.0 2.0 3.0 2.9 5.0 6.0 2.0 2.0 5.5
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 true 1.0 2.0 3.0 2.9 5.0 6.0 2.0 2.0 0.46346457679116604
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 true 1.0 2.5 3.0 5.0 6.5 0.4395081641974091 0.5837785211547324
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 true 2.2 3.3 4.4 5.5 6.6 7.7 5.5 3.3
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 false -2.0 2.0 3.0 4.0 0.05
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 true 2.2 3.3 4.4 5.5 6.6 7.7 5.5 0.22976043999045262
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 true 1.2 2.4 6.622770022559026 4.8 1.5434921314453987
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 true 1.2 2.4 6.622770022559026 4.8 1.6376315868318712
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 true 2.2 3.3 4.4 5.5 7.7 5.5 0.22976043999045262
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 true 1.0 0.0 0.5 1.0 0.3
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 false 1.2 2.4 6.32960401348287 4.8 0.22976043999045262
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 true 1.2 2.4 6.32960401348287 4.8 2.4 0.22976043999045262
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 true 1.2 2.4 3.6 4.8 1.2 0.8
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 true 1.0 2.0 3.0 2.9 5.0 6.0 1.2
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 true 1.0 2.0 3.0 4.0 5.0 4.0 3.1145064227603365 3.7502832308571223 4.814818917148268 1.5
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 true 1.2 2.4 6.32960401348287 4.8 1.8783433029023973
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 true 1.2 2.4 6.32960401348287 4.8 4.8 1.6616978677034633 0.09078602525716209
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 true 1.0 2.5 3.0 3.907675941633249 5.0 6.5 4.5 0.6417930585021959
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 true 1.0 2.0 3.0 2.9 5.0 6.0 2.518151204418766 2.0 2.0
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 true -2.0 4.029509770611085 3.0 4.0 25.5
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 false 1.0 2.0 3.0 4.0 5.0 6.0 7.0 1.0
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 false 0.0001 0.0002 0.0003 0.0004 0.0005 1e-05
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 false 0.01 0.02 0.03 0.04 0.05 0.001
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 false 1.0 2.0 3.0 4.0 5.0 6.0 7.0 0.1
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 false 1.0 2.0 3.0 4.0 5.0 6.0 7.0 1e-07
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 false 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 0.5
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 false 0.5 1.5 2.5 3.5 4.5 0.25
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 false 2.0 4.0 6.0 8.0 10.0 0.4
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 false 0.01 0.02 0.03 0.04 0.05 0.06 0.001
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 true 1.0 2.0 2.9 3.0 3.1 4.0 5.0 6.0 0.2
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 1.0 1.0
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 false 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 0.0002
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 false 1.0 2.0 3.0 4.0 5.0 6.0 7.0 0.01
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 false 2.0 4.0 6.0 0.4 10.0 0.3534420658062394
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 true 1.0 0.02 3.0 4.0 5.0 6.0 7.0 0.02 0.01
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 false 0.5 1.5 2.5 3.5 4.5 1e-05
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 false 0.01 2.9 0.03 0.04 0.05 0.06 0.001
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 1.1411672170968274
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 false 2.0 4.0 6.0 8.0 10.0 0.02
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 false 1.0 2.0 3.0 4.0 5.0 6.0 7.0 0.0002
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 true 0.5 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 0.7151289158513581
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 true 2.0 4.0 6.0 8.0 10.0 4.5
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 1.0 0.5876482754436165
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 true 0.01 2.9 0.03 0.04 0.05 0.06 0.01 0.001
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 true 0.01 1e-07 0.03 0.04 0.05 0.06 0.03
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 false 1.0 2.0 3.0 4.0 5.0 6.0 7.0 0.05
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 false 0.01 0.03 0.04 0.06 0.001
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 false 0.01 0.02 0.03 0.04 0.05 0.0009536407568491921
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 true 0.0001 0.0002 0.0003 0.0004 0.0005 3.0
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 true 0.5 1.5 2.5 3.5 4.5 10.0
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 3.0 0.0002
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 true 1.0 2.0 3.0 4.0 0.05 5.0 6.0 7.0 1.1411672170968274
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 false 0.01 0.02 0.03 0.03791583967678999 0.05 0.06 0.001
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 0.5815567161870863
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 false 0.01 2.9 2.419821239840023 0.03 0.04 0.05 0.06 0.001
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 false 0.01 0.02 0.03 0.03791583967678999 0.06 0.001
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 true 0.0001 0.0002 0.0003 0.0004 0.0005 3.496608712535931
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 false 1.0 2.0 3.0 4.0 5.0 6.0 0.001 7.0 1e-07
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 false 1.0 2.0 3.0 4.0 0.05 5.0 6.0 7.0 0.01
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.0001 3.0
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 true 0.0001 0.0002 0.0003 -0.27533868871906764 0.0004 0.0005 3.0
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 false 5.0 0.01 0.02 0.03 0.03791583967678999 0.05 0.06 0.001
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 true 0.01 0.02 0.03 2.419821239840023 0.04 0.05 0.4
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 true 1.0 2.0 2.9 3.0 3.1 4.0 5.0 6.0 0.7065364188537329
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 false 5.0 0.01 0.02 0.03 0.05 0.06 0.001
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 false 2.0 4.0 6.0 5.4033516333681195 0.4 0.3534420658062394
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.03791583967678999
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 true 1.0 2.0 2.9 3.0 3.1 4.0 5.0 6.0 0.23476792155713733
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 false 0.01 0.0005 0.03 0.04 0.06 0.001
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 false 2.0 4.0 6.0 10.0 0.02
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 1.0 1.4554927325266915
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 false 1.0 2.0 3.0 4.0 5.0 6.0 7.0 0.5387982733401486
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 true 0.01 0.02 0.03 0.03791583967678999 0.06 0.06 0.001
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 true 1.0 2.4342970911810413 3.0 4.0 0.05 5.0 6.0 7.0 1.1411672170968274
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 true 1.0 0.01 2.9 3.0 3.1 4.0 5.0 6.0 0.2
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 false 1.0 2.0 3.0 4.0 5.0 6.0 7.0 0.03
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 true 1.0 0.01 2.9 3.0 5.582758456545748 3.1 4.0 5.0 6.0 0.2
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 false 0.01 2.9 2.419821239840023 0.03 0.04 0.04634346891165053 0.06 0.001
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 -1.0 5.582758456545748
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 27.0
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 true 0.01 0.0005 0.03 0.04 0.06 3.5
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 false 2.0 4.0 6.0 8.0 5.403976711699473 10.0 0.02
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 true 1.0 2.419821239840023 2.0 3.0 4.0 5.0 6.0 7.0 1.1411672170968274
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 true 1.0 0.01 3.0 3.1 0.23476792155713733 4.0 5.0 6.0 0.24986270391526247
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 true 0.01 0.02 0.03 2.419821239840023 0.04 0.05 0.05 5.0
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 true 0.01 0.03 0.05 0.06 2.419821239840023
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 true 0.01 0.02 0.03 0.03791583967678999 0.05 0.06 0.01 0.001
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 true 2.0 4.0 6.0 8.0 5.403976711699473 10.0 10.0
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 false 2.0 4.0 6.0 5.4033516333681195 0.4 0.0004
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 true 0.01 0.03 0.04 0.06 0.01 0.001
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 true 1.0 2.0 3.0 4.0 0.0005 6.0 7.0 1.1411672170968274
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 false 1.0 2.0 3.0 4.0 5.0 6.0 1e-07
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 true 0.01 0.0005 0.03 0.04 0.06 1.4554927325266915
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 true 0.0001 0.0002 0.0003 -0.006819962504528854 0.0004 0.0005 5.0
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 true 0.01 0.02 0.03 0.03791583967678999 0.05 0.06 0.01 0.06 0.001
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 true 0.0001 0.0002 0.0003 0.0004 0.0005 4.922894421556738
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 3.0 0.5
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 true 0.01 0.02 0.03 0.05 0.06 0.01 0.8868666223424293
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 true 1.0 2.0 3.0 4.0 5.0 6.0 4.5
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 false 1.0 2.0 3.0 4.0 0.05 5.0 6.0 7.0 0.02
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 true 2.0 8.0 6.0 8.0 10.0 0.04634346891165053
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 true 1.0 0.02 3.0 5.0 6.0 7.0 0.02 0.01
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 true 0.01 0.0005 0.03 0.04 0.06 10.0
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 27.0 0.5
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 true 5.0 0.01 0.02 0.03 0.05 0.06 3.0
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 true 0.0001 0.0002 0.0003 -0.27533868871906764 0.0009536407568491921 0.0004 0.0005 3.0
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 false 0.01 0.02 -0.27533868871906764 0.04 0.05 0.0009536407568491921
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 true 0.0001 0.0002 0.0003 -0.006819962504528854 0.0004 0.0005 7.2430807150773235
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 -1.0 0.0002
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 true 0.0001 0.0003 -0.006819962504528854 0.0004 0.0005 7.2430807150773235
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 true 1.0 2.0 3.0 4.0 5.201263047726941 6.0 2.0 6.228903746346452
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 false 5.0 0.01 0.02 0.03 0.03791583967678999 0.05 0.06 0.0005
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 true 1.0 0.02 3.0 5.0 6.0 7.0 0.02 1e-07
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 false 2.0 4.0 6.0 5.403976711699473 10.0 0.02
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 true 0.0001 0.0002 0.0003 0.0004 0.0005 4.054570532215202
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 true 2.0 4.0 6.0 8.0 10.0 4.0 4.553455122105357
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 0.9542865797125952
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 true 0.01 0.02 0.03 0.05 0.06 0.01 1.51437445552473
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 true 1.0 2.4342970911810413 3.0 4.0 0.05 5.0 6.0 7.0 27.0
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 26.282659737726185
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 false 0.5 1.5 2.5 3.5 4.5 1.0
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 true 5.0 0.01 0.02 0.03 0.03791583967678999 0.05 0.7065364188537329 0.04
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 true 5.0 0.01 0.027867437909801628 0.02 0.03 0.03791583967678999 0.05 0.7065364188537329 0.0541052002900725
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 true 1.0 0.01 2.9 3.0 3.1 4.0 5.0 6.0 3.0 0.2
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 true 1.0 0.01 2.9 3.0 3.1 4.0 5.0 6.0 27.0
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 4.553455122105357
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 true 1.0 0.06 2.0 3.0 4.0 5.0 6.0 4.5
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 true 0.0001 -0.22767713648120685 0.0002 0.0003 0.0004 0.0005 4.304215741453683
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 false 2.0 4.0 6.0 8.0 10.0 1e-07
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.0001 4.213857109216827
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 true 0.0002 0.0003 -0.27533868871906764 0.0004 0.0005 0.0005 3.0
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 true 1.0 2.0 3.1860965862717294 3.0 4.0 5.0 6.0 7.0 1.0
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 true 1.0 2.0 3.0 4.0 5.201263047726941 6.0 2.0 0.0541052002900725
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 1.0 0.2
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.0004 3.0
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 true 2.0 8.0 6.0 8.0 10.0 8.0 0.04634346891165053
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 true 5.0 0.5 0.01 0.027867437909801628 0.02 0.03 0.03791583967678999 0.05 0.7065364188537329 0.0541052002900725
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 true 0.0 -1.0 1.0 2.0 3.0 4.0 3.377369558845854 27.0 -3.5 3.5 0.9542865797125952
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.0003 0.03791583967678999
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 true 1.0 5.0733752090151265 0.01 2.9 3.0 3.1 4.0 5.0 6.0 4.213857109216827
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 true 0.01 0.02 0.03 0.05 0.06 0.01 0.02 0.8868666223424293
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 4.304215741453683 3.5 0.9542865797125952
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 true 2.0 4.0 6.0 5.4033516333681195 0.4 4.0 27.0
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 true 0.5 2.5 3.5 4.5 1.51437445552473
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 false 0.01 0.02 0.03 0.04 0.05 0.06 0.0010156175400534142
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 false 1.0 3.0 4.0 0.05 5.0 6.0 7.0 0.02
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 false 0.0 -1.0 1.0 2.0 3.0 2.0606451994556956 27.0 -3.5 3.5 0.0002
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 true 1.0 2.0 3.0 4.0 0.05 5.0 6.0 7.0 2.0 1.1411672170968274
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 7.0
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 true 1.0 0.06 2.0 3.0 4.0 5.0 6.0 4.707106369313676
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 true 0.01 0.02 0.03 0.04 0.05 0.02 0.9542865797125952
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 true 2.0 4.0 6.0 8.0 5.403976711699473 10.0 8.0 10.0
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 true 0.0003 0.0 -1.0 1.0 2.0 3.336555491090113 4.0 27.0 -3.5 3.5 4.0 7.0
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 0.789287426857672
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 false 1.0 2.601345997419306 3.7751560509542523 0.0003 5.0 3.849505997336694 6.0 7.0 0.05
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 false 0.01 2.9 0.03 0.04 0.05 0.06 1.4554927325266915 0.001
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 1.0 0.6094785215808805
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 true 0.01 0.02 0.03 0.04 0.05 0.01227074844619054 0.9542865797125952
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 true 0.01 2.9 0.03 0.04 0.05 0.06 1.4554927325266915 0.03 0.05 0.001
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 true 1.0 2.4342970911810413 3.0 4.0 0.05 5.0 6.0 7.0 5.403976711699473
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 true 5.0 0.01 0.001 0.027867437909801628 0.02 0.03 0.03791583967678999 0.05 0.7065364188537329 0.0541052002900725
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 true 1.0 -0.681675841101453 3.0 5.0 6.0 7.0 0.02 1.0 0.00997168438031408
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 true 1.9946586793360759 0.01 2.9 3.0 3.1 4.0 6.0 0.2
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 true 2.0 4.0 6.0 0.4 10.0 7.0
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 true 5.0 0.01 0.001 0.027867437909801628 0.02 0.03 0.03791583967678999 0.05 0.7065364188537329 4.054570532215202
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 false 1.0 2.0 3.0 4.0 5.0 6.0 0.8868666223424293 7.0 0.05
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 false 0.01 2.9 0.03 0.006716836510310619 0.04 0.05 0.06 0.0003
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 true 0.0001 0.0002 0.0003 0.0004 0.0005 2.6773314921583236
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 true 0.0002 0.0003 0.0004 0.0005 0.0003 0.0003 0.789287426857672
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 false 5.0 0.01 0.02 0.042389595586331735 0.03791583967678999 0.05 0.06 0.0006358241690821189
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 true 1.0 2.0 3.0 4.0 5.201263047726941 6.0 2.0 7.480123341777553
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 true 2.0 3.0 4.0 0.05 5.0 6.0 7.0 2.0 7.0 0.49458134691437805
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 true 1.0 -0.681675841101453 3.0 5.0 6.0 7.0 0.02 1.0 0.009949556820244546
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 true 0.0 -1.0 2.601345997419306 2.0 3.0 4.0 27.0 -3.5 3.5 0.789287426857672
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.0005 2.6773314921583236
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 true 0.01 0.0005 0.03 0.05932438898119835 0.04 0.06 10.0
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 true 1.0 0.02 3.0 5.0 6.0 4.304215741453683 7.0 0.02 1e-07
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 true 0.01 2.9 2.419821239840023 0.03 0.04 0.05 0.06 2.9
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 true 1.0 3.0 4.0 0.0005 6.0 7.0 1.1411672170968274
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.0005 0.0004 3.538513332792748
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 true 0.01 0.04197400456083985 0.02 0.03 0.04 0.05 0.01227074844619054 3.1860965862717294
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 false 2.0 8.0 10.0 1e-07
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 true 0.01 0.02 0.03 0.04 0.05 0.02 0.02 0.9542865797125952
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 true -0.7729905017969014 2.0 3.0 4.0 0.05 5.0 6.0 7.0 2.0 7.0 0.49458134691437805
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 true 0.0 -1.0 1.0 2.0 3.0 4.0 26.59683000784765 -3.5 3.5 0.5815567161870863
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 true 1.0 0.02 3.0 5.0 6.0 0.0010156175400534142 7.0 0.4999502067248638 0.02 0.01
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 false 1.0 2.601345997419306 3.7751560509542523 0.0003 5.0 3.849505997336694 6.0 0.05
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 true 0.5 1.5 4.707106369313676 3.5 4.5 0.25
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 true 0.0002 0.0003 0.0004 0.0005 0.0003 0.0003 0.594009877170475
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 true 2.0 4.0 6.0 8.0 10.0 4.0 8.0 4.553455122105357
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 true 0.5 1.5 4.707106369313676 3.5 4.5 0.24838213403805887
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 true 0.01 0.02 0.03 0.04 0.05 0.02 0.04 1.4178614302725
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 true 0.0001 0.8142288290952835 0.0002 0.0003 0.0004 0.0005 0.006716836510310619
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 true 1.0 2.0 3.0 4.0 0.05 5.0 6.0 7.0 6.228903746346452
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 true 1.0 2.0 0.01227074844619054 3.0 3.1 4.0 5.0 6.0 0.2
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 true 1.0 2.0 3.0 4.0 0.0005 6.0 7.0 3.7751560509542523
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 true 0.0001 0.0003 -0.006819962504528854 0.0004 0.0005 2.9
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 true 1.0 0.0003 -0.006819962504528854 0.0004 0.0005 0.0004
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 false 1.0 2.0 3.0 4.0 0.05 5.0 6.0 7.0 0.24838213403805887
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 false 0.007380301819928131 0.03 0.04 0.06 0.001
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 true 2.0 4.0 6.0 3.336555491090113 0.4 4.0 27.0
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 true 0.01 0.02 0.03 0.04 0.05 0.9542865797125952
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 true 1.0 2.4342970911810413 3.0 4.0 5.0 6.0 7.0 1.1411672170968274
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 true 0.01 0.02 0.03 0.03791583967678999 0.893857238944507 0.06 0.01 0.0005073629595648167
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 1.0 0.2827959124952115
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 true 0.01 0.0005 0.03 0.04 0.06 0.0005 0.03791583967678999
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 true 0.01 0.04197400456083985 0.02 0.03 0.04 0.05 0.01227074844619054 3.683063618088875
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 true 0.01 0.0005 0.03 0.04 0.06 2.1457170401182233
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 6.228903746346452
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 false 1.0 3.0 4.0 5.0 6.0 7.0 0.5387982733401486
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 true 2.0 4.0 6.0 5.4033516333681195 0.4 4.0 0.0001
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 true 1.0 2.0 3.0 4.0 5.0 6.0 0.001 7.0 2.4342970911810413
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 true 1.0 2.4342970911810413 4.0 0.05 5.0 6.0 7.0 27.0
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 true 1.0 0.01 3.0 3.1 0.23476792155713733 4.0 5.0 6.0 3.1 0.24986270391526247
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 true 1.0 2.0 3.0 4.0 2.9127653829256737 6.0 7.0 1.0 1.4554927325266915
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 true 1.0 2.0 4.0 5.0 6.0 7.0 1.0 1.0
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 true 1.0 3.0 4.0 0.0005 6.0 7.0 6.0 1.9664900052081806
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 true 0.01 2.9 0.03 0.04 0.05 0.06 1.4554927325266915 0.03 0.05 0.9542865797125952
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 true 3.1 0.0002 0.0003 -0.006819962504528854 0.0004 0.0005 8.017463880968485
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 true 5.0 0.01 0.02 0.03 0.03791583967678999 0.045686543793516186 0.05 0.7065364188537329 0.04
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 true 1.0 0.02 5.0 6.0 7.0 0.02 2.1457170401182233
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 false 1.0 2.0 3.0 3.977951750230848 0.05 5.0 6.0 7.0 0.24838213403805887
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 false 1.0 2.0 3.0 4.0 5.0 6.0 0.001 7.0 6.590944440727386e-08
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 true 1.0 0.02 5.0 6.0 7.0 0.02 2.08429105386396
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 false 1.0 0.0004 2.0 3.0 4.0 5.0 6.0 0.8868666223424293 7.0 0.05
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 true 1.0 3.0 4.0 5.0 6.0 7.0 1.4554927325266915
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 true 0.01 0.02 0.03 0.04 0.05 0.8868666223424293
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 false 0.01 0.02 0.03 0.04 0.05 0.0009414791763702169
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 true 1.0 2.0 3.0 3.315607661618798 0.05 5.0 6.0 7.0 2.0 0.7065364188537329
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 true 2.0 4.0 6.0 0.4 4.0 27.47663087802621
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 true 1.0 2.0 3.1860965862717294 3.0 4.0 5.0 6.0 7.0 1.708086464468263
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 true 1.0 2.0 3.0 4.0 0.05 5.0 6.0 7.0 3.387037059022768
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 true 2.5634647535263566 2.0 8.0 6.0 1.9946586793360759 8.0 10.0 8.0 0.04634346891165053
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 true 1.0 2.4342970911810413 4.0 0.05 5.0 6.0 7.0 1.1577330360863296
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 true 0.01 2.9 2.419821239840023 0.03 0.04 0.04634346891165053 0.06 8.0
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 true 0.01 0.02 0.03 0.04 0.05 0.02 0.02 1.755200520787744
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 true 1.0 2.419821239840023 2.0 3.0 4.0 5.0 6.0 7.0 0.8508774465041627
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 true 0.0001 0.0002 0.0003 0.0004 0.0001 4.213857109216827
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 true 0.5 1.5111094718118094 2.5 3.5 4.5 1.0
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 2.08429105386396
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 false 2.08429105386396 2.0 3.0 4.0 5.0 6.0 7.0 0.05
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 true 2.0 4.0 6.0 0.5625447923410594 1.51437445552473 8.0 10.0 4.0 8.0 4.553455122105357
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.0004 4.38462765702552
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 true 0.0001 0.0002 0.0003 -0.006819962504528854 0.0004 0.0005 2.9127653829256737
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 false 0.007380301819928131 0.03 0.04 0.001
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 false 1.0 2.0 3.0 4.0 5.0 6.0 7.0 0.7229390243163002
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 true 1.0 2.4342970911810413 4.0 0.05 5.0 6.0 7.0 0.05 27.0
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 false 1.0 2.0 3.0 4.0 5.0 6.0 2.419821239840023 7.0 0.24838213403805887
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 3.0 4.553455122105357
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 true 0.01 0.02 0.03 0.03791583967678999 4.054570532215202 0.06 0.01 0.06 0.06 0.001
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 false 0.01 0.02 -0.27533868871906764 0.04 0.05 0.0011586532919994855
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 true 0.01 2.9 2.419821239840023 0.03 0.04 0.04634346891165053 0.06 0.03 8.0
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 true 0.0003 -0.006819962504528854 0.0004 0.0005 2.9
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 1.0 0.0002
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 true 0.01 0.02 0.03 2.419821239840023 0.04 0.05 0.05 5.0733752090151265
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 true 0.01 0.02 0.03 0.04 0.05 0.01227074844619054 1.6744630044015771
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 true 0.0001 0.0003 -0.006819962504528854 0.0004 0.0005 0.0005 7.2430807150773235
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 true 1.0 0.01 2.9 3.0 3.1 4.0 5.0 6.0 2.9 27.0
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 true 0.01 0.02 0.03 0.059325791236410234 0.05 0.02 0.02 1.755200520787744
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 true 5.0 0.01 0.02 0.03 0.05 0.06 0.2827959124952115
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 true 0.01 0.0005 0.013650230553729176 -0.06780664179497922 0.06 2.1457170401182233
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 false 2.0 4.0 5.014828008723355 0.4 0.0003 0.0001
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 true 1.0 0.02 5.0 6.0 7.0 0.02 2.3274149956104866
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 false 4.0 5.014828008723355 0.4 0.0003 0.0001
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 true 0.01 0.02 0.03 0.05 0.06 0.01 0.02 0.4669443330518358
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 true 1.0 2.4342970911810413 3.0 4.0 0.05 5.0 6.0 7.0 7.0 1.1411672170968274
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 false 1.0 2.0 3.0 4.0 5.0 6.9402189819540485 6.0 5.014828008723355 1e-07
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 true 0.01 0.02 0.03 0.04 2.6773314921583236 0.02 0.9542865797125952
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 true 0.0001 0.0003 -0.27533868871906764 0.0009536407568491921 0.0004 0.0005 3.0
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 true 0.5 1.5 2.5 3.5 4.825003994623336 10.0
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 true 0.01 0.03 0.04 0.05 0.02 0.02 1.755200520787744
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 false 2.0 6.0 8.0 10.0 0.04634346891165053
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 true 2.0 6.0 0.4 4.0 5.3502494242670515
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 6.68643143495309
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 false 1.0 2.4342970911810413 3.0 0.05 5.0 6.0 0.013650230553729176 0.007380301819928131
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 false 1.0 2.0 3.0 4.0 5.0 6.0 0.8868666223424293 7.0 0.03791583967678999
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 true 0.0 -1.0 1.0 2.0 3.829071338957891 3.0 4.0 27.0 -3.5 3.5 1.0 0.2827959124952115
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 false 0.5 1.5 2.5 4.5 1.0
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 4.304215741453683 3.5 3.7751560509542523
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 true 2.0 4.0 6.0 0.4 10.0 4.0 0.3534420658062394
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 true 2.0 4.0 6.0 0.4 10.0 6.7444627022613926
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 true 3.1 0.0002 0.0003 -0.006819962504528854 0.0004 0.0005 10.642878332731314
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 true 2.5634647535263566 2.0 8.0 6.0 1.9946586793360759 8.0 10.0 8.0 0.0010156175400534142
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 true 4.825003994623336 0.0003 0.0004 0.0005 0.0003 0.0003 0.594009877170475
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 false 1.0 2.0 3.0 4.0 5.0 6.0 7.0 0.600290365588201
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 true 0.01 -0.8949378651725157 0.03 0.06 0.0005 0.03791583967678999
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 true 1.0 2.0 3.0 4.0 0.05 5.0 6.0 7.0 3.683063618088875
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 false 5.0 0.01 0.02 0.042389595586331735 0.05 0.06 0.0006358241690821189
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 false 1.0 2.0 3.0 4.0 5.0 7.399847577172071 0.8868666223424293
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 true 0.0 -1.0 1.0 2.0 3.829071338957891 3.0 4.0 27.0 -3.5 3.5 1.0 10.0
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 true 1.0 2.0 3.0 4.0 5.0 7.0 10.642878332731314
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 false 1.0 2.0 3.0 4.0 5.0 6.9402189819540485 7.399847577172071 5.014828008723355 1e-07
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 false 0.0001 0.0002 0.0003 0.0004 1e-05
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 false 1.0 3.0 4.0 0.0002 6.0 7.0 0.6470225461664522
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 false 0.01 2.9 2.419821239840023 0.03 0.05 0.06 0.0008004009304922934
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 true 1.0 0.01 2.9 3.0 3.1 4.0 5.0 6.0 2.9 5.201263047726941
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 true 3.1 0.0003 -0.006819962504528854 0.0004 0.0005 7.399847577172071
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 true 2.5634647535263566 2.0 8.0 6.0 1.9946586793360759 10.0 8.0 0.0010156175400534142
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 true 1.0 2.0 2.9 3.0 3.1 4.0 5.0 6.0 5.0 0.25
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 true 1.0 2.0 3.0 4.0 0.05 5.0 6.0 7.0 2.0 3.683063618088875
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 true 0.9444541835001738 0.01 0.03 0.05 0.06 2.419821239840023
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 true 1.0 2.4342970911810413 3.0 4.0 1e-05 5.0 6.0 7.0 27.0
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 true 0.0 0.4999502067248638 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 27.0
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 true 0.5 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 27.0 0.7151289158513581
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 true 0.01 2.9 0.03 0.04 0.05 0.06 1.4554927325266915 0.03 0.05 0.01 1.0360154563405675
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 true 0.5 1.5 2.5 0.04 2.5 1.0
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 true 0.9444541835001738 0.01 0.03 0.05 0.06 2.3395504526237794
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 false 1.0 2.0 0.05 4.0 5.0 6.0 7.0 0.8868666223424293
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 false 1.0 2.0 2.9 3.0 3.1 4.0 5.0 6.0 0.007380301819928131
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 true 1.0 2.0 3.0 4.0 0.05 5.0 6.0 2.0 2.0 3.683063618088875
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 true 1.0 0.01 2.9 3.0 3.1 5.0 6.0 2.9 27.0
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.0002 0.0005 2.6773314921583236
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 7.225039884550139
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 true 0.5 -1.0 4.269982226498507 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 27.0 0.5711414757852395
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 true 1.0 0.01 3.0 3.1 0.23476792155713733 4.0 5.0 6.0 1.0360154563405675
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 true 1.0 2.0 4.0 5.0 6.0 7.0 1.0 0.3890763430948263
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 true 1.0 2.0 3.0 2.0606451994556956 4.0 0.05 5.0 6.0 7.0 2.0 1.102977098003074
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 true 0.01 0.02 0.03791583967678999 0.05 0.06 0.01 0.001
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 true 2.0 4.0 6.0 5.4033516333681195 2.3395504526237794 0.4 0.3534420658062394
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 true 0.01 0.02 0.03 0.059325791236410234 0.05 0.02 0.02 0.027867437909801628
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 4.304215741453683 3.5 3.5 3.131534811796164
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 false 1.0 2.0 3.0 4.0 5.0 6.0 7.0 0.0502891524344419
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 true 1.0 2.0 3.0 2.0606451994556956 8.37882881008273 4.0 0.05 5.0 6.0 7.0 2.0 1.102977098003074
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 true 1.0 0.9871331053114625 0.02 5.0 6.0 7.0 0.02 0.02 2.08429105386396
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 true 0.01 0.0005 0.03 0.05932438898119835 -0.7326221293497102 0.04 0.06 6.183363942162173
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 true 1.0 0.9871331053114625 0.02 1.0 5.0 6.0 7.0 0.02 0.02 2.08429105386396
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 true 1.0 2.0 3.0 4.0 5.0 7.0 10.185523116280718
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 true 1.0 2.0 3.0 0.0009414791763702169 5.0 6.0 7.0 27.193721294621852
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.0004 3.2821767032590996
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 true 1.0 2.0 3.0 4.0 0.05 5.0 6.0 7.0 2.0 7.0 3.683063618088875
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 true 0.0001 0.0002 0.0003 0.0004 0.0005 2.9402582316081283
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 true 1.0 2.0 3.0 5.0 6.0 7.0 26.282659737726185
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 false 2.0 4.0 6.0 8.0 5.403976711699473 10.0 0.0009414791763702169
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 true 0.0002 0.0003 0.0004 0.0005 0.0003 5.014828008723355 0.0003 0.789287426857672
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 true 0.5 -1.0 4.269982226498507 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 27.0 0.0003
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 true 1.0 0.02 3.0 5.0 6.0 7.0 0.02 0.042389595586331735
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 true 1.0 2.0 3.0 4.0 0.05 5.0 6.0 7.0 2.0 0.3534420658062394
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 2.0 0.01
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 true 0.01 0.02 0.03 0.03791583967678999 0.05 0.06 0.01 0.06 4.304215741453683
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 true 1.0 0.02 3.0 6.0 7.0 0.02 0.042389595586331735
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 false 0.02 0.03 0.04 1.0360154563405675 0.05 0.01227074844619054 0.0003
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 true 0.0 -1.0 1.0 0.04197400456083985 2.0 3.829071338957891 3.0 4.0 27.0 -3.5 3.5 1.0 0.2827959124952115
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 true 0.01 0.02 0.03 0.04 2.6773314921583236 0.02 0.005887799165131287
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 true 0.01 0.02 0.03 0.059325791236410234 0.05 0.02 0.02 1.4993923432941396
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 true 1.0 2.0 3.0 4.0 0.05 5.0 6.0 7.0 3.7839809460634433
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 true 2.0 4.0 6.0 8.0 10.0 4.0 8.0 5.131388046991181
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 true -0.7729905017969014 2.9 2.419821239840023 0.03 0.04 0.04634346891165053 0.06 8.0
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 true 0.0001 0.01227074844619054 0.0002 0.0003 0.0004 0.0005 0.03791583967678999
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 true 0.5 4.707106369313676 3.5 4.5 0.9398359014750373
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 true 1.0 2.0 3.0 4.0 0.05 5.0 6.0 7.0 0.9558014097399574
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 true 0.01 2.9 2.419821239840023 0.03 0.04 0.05 0.06 2.419821239840023 0.001
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 true 0.01 2.9 2.419821239840023 0.03 0.04 0.04634346891165053 0.06 3.336555491090113
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 true 5.0 0.01 0.02 0.03 0.03791583967678999 0.05 0.06 3.1860965862717294
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 true 1.0 0.02 5.0 6.0 7.0 0.5263830228573201 0.02 2.1457170401182233
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 false 0.01 2.9 0.03 0.04 0.05 0.06 0.0006673677650111161
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 true 1.0 2.0 3.0 4.0 0.05 5.0 7.0 2.0 0.3534420658062394
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 true 0.01 2.9 0.03 0.04 8.37882881008273 0.05 0.06 1.4554927325266915 0.03 0.05 0.0008725863467467227
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 true 1.0 2.0 3.0 4.0 5.0 6.0 0.001 7.0 7.0
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 true 2.0 2.75293271310049 4.0 6.0 8.0 10.0 4.0 8.0 0.013650230553729176
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 true 1.0 2.0 3.0 2.0606451994556956 8.37882881008273 4.0 0.05 5.0 6.0 7.0 2.0 1.618801007880505
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 false 1.0 2.0 3.0 4.0 5.0 6.0 0.5387982733401486
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 true 0.0001 0.0002 0.0003 -0.006819962504528854 0.0004 0.0005 0.24838213403805887
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 true 1.0 2.0 3.0 4.0 5.0 6.0 2.419821239840023 7.0 2.419821239840023 0.24838213403805887
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 true 1.0 0.01 -0.06815452088182485 2.9 3.0 3.1 4.0 5.0 6.0 27.0
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 true 5.0 0.01 0.02 0.042389595586331735 0.05 0.06 1.0847366056573635
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 true 0.0002 0.0003 0.0004 0.0005 0.0003 1.708086464468263 0.0003 2.75293271310049
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 true 0.0 -1.0 1.0 2.0 5.014828008723355 3.0 4.0 26.59683000784765 -3.5 3.5 0.5815567161870863
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 true 0.0001 0.0003 -0.030250000422550983 -0.006819962504528854 0.0004 0.0005 2.9
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 true 0.0001 0.0002 0.0003 -0.006819962504528854 0.0004 0.0005 -0.006819962504528854 5.0
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 true 0.7096432995314886 2.0 3.0 4.0 0.05 5.0 6.0 2.0 2.0 3.683063618088875
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 1.100738298890903 -3.5 4.304215741453683 3.5 0.9542865797125952
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 true 0.0 -1.0 1.0 2.0 5.014828008723355 3.0 4.0 26.59683000784765 -3.5 3.5 0.9050379093359746
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 true 0.01 0.02 0.03 0.01 4.054570532215202 0.06 0.01 0.06 0.06 0.006716836510310619
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 true 1.0 2.0 3.0 4.0 0.05 5.0 6.0 0.05 2.0 7.0 3.683063618088875
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 false 1.4993923432941396 3.1860965862717294 4.0 6.0 8.0 10.0 0.4
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 false 2.0 4.0 6.0 5.4033516333681195 0.4 0.0004122425760694817
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 false 0.5 1.5 2.5 -0.27533868871906764 3.5 4.5 1e-05
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 true 0.0003 -0.006819962504528854 0.0004 0.0005 7.399847577172071
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 true 0.01 0.02 0.03 0.05 0.01 0.02 0.02 0.8868666223424293
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 3.683063618088875
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 false 1.0 2.0 3.0 4.0 5.0 7.399847577172071 0.0005073629595648167
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 true 0.01 0.02 0.04 0.05 0.9542865797125952
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 true 0.5 1.102977098003074 4.707106369313676 3.5 4.5 4.5 0.9398359014750373
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 true 0.01 0.021833973753664755 0.03 0.03791583967678999 0.06 0.06 0.001
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 true 0.0002 0.0003 0.0004 0.0005 0.0003 5.014828008723355 0.0003 1.3212198385239968
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 true 0.0 -1.0 1.0 -0.16326763997955143 2.0 3.829071338957891 3.0 4.0 27.0 -3.5 3.5 1.0 8.061836554982653
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 true 0.0003 -0.006819962504528854 0.0004 0.0005 4.269616913125106
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 true 0.0001 -0.27533868871906764 0.0009536407568491921 0.0004 0.0005 3.0
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 true 2.0 8.0 6.0 8.0 10.0 8.0 6.228903746346452
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 true 4.825003994623336 0.0003 0.0004 0.0005 0.0003 0.0003 5.403976711699473
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 false 5.0 0.01 0.02 0.042389595586331735 0.05 3.2821767032590996 0.06 0.0006358241690821189
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 true 2.9 2.419821239840023 0.03 0.04 0.04634346891165053 0.06 0.03 8.0
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 true 0.0001 0.0002 -0.27533868871906764 0.0004 0.0005 0.0005 2.6773314921583236
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 true 0.01 0.02 0.03 0.04 0.05 0.06 0.7725607080713995
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 7.70121119631152
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 3.0 0.4331831907404256
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 true 4.207007693261625 1.0 2.4342970911810413 3.0 4.0 5.0 6.0 7.0 1.0106005504771685
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 true 2.0 4.0 6.0 8.0 10.0 4.0 5.131388046991181
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 true 1.0 0.02 3.0 5.0 1.618801007880505 6.0 4.304215741453683 7.0 0.02 1e-07
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 true 1.0 2.0 3.1860965862717294 3.0 4.0 5.0 6.0 7.0 2.0
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 true 1.0 2.0 3.0 4.0 0.05 5.0 6.0 7.0 0.05 3.683063618088875
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 true 1.0 0.01 3.0 3.1 0.23476792155713733 4.0 5.0 6.0 0.2772899676429811
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 true 1.0 2.0 3.0 4.0 5.0 6.0 8.37882881008273 1.0 0.2
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 true 1.0 0.02 5.0 6.0 7.0 0.02 1.9860730410164709
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 true 2.0 4.0 6.0 5.4033516333681195 0.4 4.0 3.315607661618798
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 true 1.0 0.02 3.0 5.0 6.0 7.0 0.02 0.01227074844619054
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 true 2.3400273371960676 4.0 6.0 5.4033516333681195 4.0 5.4033516333681195 0.0001
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.580482925816506 -3.5 3.5 27.0 0.5
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 true 1.0 0.06 2.0 3.0 4.118042003638617 5.0 6.0 4.5
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 true 0.0001 0.0002 0.0003 -0.006819962504528854 0.9398359014750373 0.0004 0.0005 7.2430807150773235
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 false 2.0 6.0 9.216677069885835 8.0 10.0 0.04634346891165053
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 true 0.0001 -0.22767713648120685 0.0002 0.0003 0.0004 0.0005 5.211766856970217
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 true 1.0 2.0 3.0 4.0 5.0 6.0 2.56619380468057 2.419821239840023 7.0 0.24838213403805887
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 false 4.825003994623336 0.5 1.5 2.5 3.5 4.5 0.25
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 true 1.0 2.0 3.0 3.977951750230848 0.05 5.0 6.0 7.0 6.632548653669971
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 false 1.0 2.0 3.0 4.0 -0.9072789910697825 0.05 5.0 6.0 7.0 0.02
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 true 0.01 0.0005 0.03 0.04 6.9402189819540485 0.893857238944507
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 27.47663087802621
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 false 0.0 -1.0 1.0 2.0 3.0 4.0 3.377369558845854 27.0 -3.5 3.5 0.0004
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 true 1.0 0.02 3.0 5.0 6.0 7.0 0.02 5.0 0.01
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 false 0.6655714742375217 1.0 2.4342970911810413 3.0 0.021833973753664755 0.05 5.0 6.0 0.013650230553729176 0.007380301819928131
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 true 0.01 2.9 2.419821239840023 0.03 0.04 0.04634346891165053 0.06 0.04634346891165053 2.679379582047326
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 true 4.825003994623336 0.0003 0.0004 0.0005 0.0003 0.0003 5.411626898204074
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 true 0.0001 0.0003 -0.006819962504528854 0.0005 7.2430807150773235
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 true 1.0 2.0 3.0 4.0 0.05 5.0 6.0 2.0 7.0 0.5711414757852395
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 true 1.0 2.0 3.0 4.0 0.05 5.0 6.0 2.0 0.022759404545522027
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 true 0.01 0.02 0.03 0.04 0.05 0.02 1.755200520787744
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 true 1.0 0.01 2.9 3.1 4.0 5.0 6.0 2.9 27.0
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 true 0.02 0.059325791236410234 0.05 0.02 0.02 1.4993923432941396
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 true 0.0003 -0.006819962504528854 0.0004 0.0005 4.340828290832549
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 true 2.0 4.0 6.0 8.0 5.403976711699473 10.0 8.0 6.0 10.0
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 true 0.0001 0.0003 -0.27533868871906764 0.0009536407568491921 0.0004 0.0005 0.7414707820047213
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 false 1.0 2.0 3.0 4.0 5.0 6.0 0.44762851805972015
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 true 0.01 2.9 1.0360154563405675 0.04 0.05 0.06 1.4554927325266915 0.03 0.05 0.01 0.03 1.0360154563405675
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 false 1.0 2.4342970911810413 4.0 0.05 5.0 6.0 7.0 0.802637240504182
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 false 2.0 6.0 8.0 10.0 1e-07
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 true 0.0002 0.0003 0.0004 0.0005 0.0003 0.0003 0.6489175574170188
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 3.5 6.228903746346452
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 -3.5 0.9542865797125952
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 true 0.01 0.0005 0.03 0.05932438898119835 0.04 0.06 10.790844489872772
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 7.0
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 true 1.0 2.0 3.0 4.0 0.05 5.0 7.0 2.0 0.05 3.0 0.3534420658062394
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 false 2.0 4.0 6.0 0.4 10.0 0.9558014097399574
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 true 1.0 2.4342970911810413 4.0 0.05 0.04 6.0 7.0 27.0
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 true 0.0 2.659980261058331 -1.0 1.0 2.0 0.021833973753664755 4.0 27.0 -3.5 3.5 3.5 6.228903746346452
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 true 4.255813280022656 6.0 8.0 5.403976711699473 10.0 0.7956675398145175
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 true 0.01 0.24838213403805887 0.02 0.03 0.04 2.6773314921583236 0.02 0.005887799165131287
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 true 0.0002 0.0003 0.0004 0.0004485548180518373 0.0003 0.0003 0.594009877170475
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 true 0.0001 0.0002 0.0003 3.336555491090113 0.0004 0.0005 3.1
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 true 1.0 2.0 3.0 4.0 5.0 6.0 6.0 4.5
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 false 1.0 3.0 4.0 5.0 6.0 7.0 0.4532228429190308
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 true 1.0 2.9 3.0 3.1 4.0 6.3735257878253915 6.0 2.9 27.0
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 true 0.01 0.03 0.04 0.05 0.02 0.02 0.0008004009304922934
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 true 0.01 1e-07 0.03 0.04 0.05 0.06 0.06 1.7911713583873752
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 true 1.0 2.0 3.922035319334845 8.37882881008273 4.0 0.05 5.0 6.0 7.0 2.0 1.102977098003074
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 true 0.01 0.03 0.03791583967678999 0.893857238944507 0.06 0.01 0.0005073629595648167
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 true 0.0 -1.0 2.5 2.0 3.0 4.0 27.0 -3.5 4.304215741453683 3.5 3.7751560509542523
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 true 1.0 0.02 5.0 6.0 7.0 0.02 5.0 2.3274149956104866
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 false 1.0 2.601345997419306 3.7751560509542523 0.0003 5.0 3.849505997336694 6.0 7.0 0.021833973753664755
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 true -4.3252207937307645 0.0 -1.0 1.0 2.0 3.0 4.0 -3.580482925816506 -3.5 3.5 27.0 0.5
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 true 0.01 0.02 0.03 0.04 0.05 0.04 0.0009414791763702169
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 true 0.0 1.0 2.0 3.0 4.0 27.0 3.5 -1.0 5.582758456545748
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 false 1.0 2.0 6.7444627022613926 3.0 4.0 -0.9072789910697825 0.05 5.0 6.0 7.0 0.02
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 true 1.0 2.0 3.0 4.0 0.05 5.0 7.0 2.0 0.6470225461664522
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 true 0.0 -1.0 2.0 5.014828008723355 3.0 4.0 26.59683000784765 -3.5 3.5 0.9050379093359746
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 true 1.9946586793360759 0.01 0.0005 2.9 3.0 3.1 4.0 6.0 0.2
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 false 0.01 2.9 0.03 0.04 0.05 0.06 1.4554927325266915 0.0012719939355331437
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 true 1.0 3.0 4.0 0.0005 6.0 7.0 1.7911713583873752
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 true 2.0 4.0 6.0 0.4 0.3447084736360619 10.0 7.0
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.0005 0.0004 0.0001 3.538513332792748
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 false 0.0 -1.0 1.0 2.0 3.0 4.0 -3.5140033340302423 27.0 -3.5 3.5 0.0002
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 true 1.0 2.9620795172535885 3.0 4.0 0.0005 6.0 7.0 1.7911713583873752
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.6489175574170188
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 true 0.0005 0.03 0.06 0.01 2.1457170401182233
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 true 0.5 1.5 2.5 3.5 4.825003994623336 9.90308269933195
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 false 1.0 2.0 3.0 4.0 5.0 6.0 27.0 0.600290365588201
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.0001 2.9402582316081283
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 false 1.0 2.0 3.0 4.0 5.0 6.0 7.0 0.9444541835001738
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 false 2.0 4.218733523206513 6.0 5.4033516333681195 3.5285735945225642 0.4 0.00023229691767854852
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 true 0.5 1.5 4.707106369313676 3.342595209123399 4.5 0.24838213403805887
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 true 0.0001 0.0002 0.0003 0.8896291569375017 -0.006819962504528854 0.9398359014750373 0.0004 0.0005 7.2430807150773235
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 true 2.5634647535263566 2.0 8.0 6.0 1.9946586793360759 8.0 10.0 8.0 0.059957016595901566
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 true 5.0 0.01 0.02 0.03 0.05 0.06 1.9664900052081806
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 true 0.5 4.707106369313676 3.5 4.5 4.5 0.9398359014750373
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 true 1.0 0.01 3.0 3.1 0.23476792155713733 5.0 6.0 6.0 1.0360154563405675
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 true 0.01 0.03 0.04 0.05 0.02 0.02 1.6364588638792592
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 false 1.0 2.0 6.7444627022613926 3.0 4.0 -0.9072789910697825 0.05 5.0 4.426265028179823 7.0 0.02
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 true 0.5 -1.0 4.269982226498507 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 27.0 0.17240258123693275
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 false 2.0 4.0 8.0 10.0 0.02
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 true 0.0001 0.0002 0.0003 -0.006819962504528854 0.9398359014750373 0.0004 0.0005 0.893857238944507
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 true 0.01 2.9 2.419821239840023 0.03 0.04 0.04634346891165053 0.06 0.03 0.03 8.0
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 true 0.01 0.02 0.03 3.336555491090113 0.04 2.6773314921583236 0.02 0.005887799165131287
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 true 4.825003994623336 0.0003 0.0004 5.904014104282201 0.0005 0.0003 0.0003 0.0005 5.403976711699473
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 true 0.0001 0.0002 0.0003 0.0004 3.0
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 true 0.802637240504182 0.01 0.02 0.03 0.04 0.05 0.02 0.02 0.9542865797125952
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 true 0.01 0.02 0.03 0.059325791236410234 0.05 0.02 0.02 1.144602497157043
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 true 0.8142288290952835 0.0002 0.0003 0.0004 0.0005 0.0003 0.0003 0.006716836510310619
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 false 6.7444627022613926 2.0 4.0 6.0 8.0 10.0 0.4
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 true 1.0 0.02 3.0 5.0 6.0 7.0 0.02 0.021833973753664755
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 true 0.01 0.03 0.05 0.06892408290740569 2.419821239840023
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 true 1.0 3.0 5.0 6.0 7.0 26.282659737726185
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 true 1.0 2.4342970911810413 3.0 4.0 0.033961556329515134 5.0 6.0 7.0 27.0
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 true 1.0 2.0 3.0 7.038704429028608 0.009949556820244546 2.9127653829256737 6.0 7.0 1.0 1.4554927325266915
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 true 0.0 -1.0 1.0 2.0 3.829071338957891 3.0 4.0 27.0 -3.5 3.5 1.0 0.8548480106066842
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 true 2.0 4.0 6.0 0.5625447923410594 1.51437445552473 8.0 10.0 4.0 8.0 1.100738298890903
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 1.0 0.05807174308470063
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 false 5.0 0.01 0.02 0.03 0.05 0.06 0.000867131833869878
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 true 0.01 2.9 2.419821239840023 0.03 0.04634346891165053 0.06 3.849505997336694
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 true 1.0 2.0 3.0 5.0 6.0 0.001 7.0 7.0 3.7751560509542523
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 true 0.01 0.0005 0.03 0.05932438898119835 0.04 0.06 0.01 10.0
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 true 0.01 2.9 0.03 0.04 8.37882881008273 0.05 0.06 1.4554927325266915 0.05 1.144602497157043
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 true 1.0 0.02 3.0 5.0 6.0 7.0 4.207007693261625 0.02 0.042389595586331735
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 true 0.01 0.02 0.03 0.059325791236410234 0.05 0.02 0.02 0.02 1.144602497157043
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -2.8177684712300657 3.5 0.789287426857672
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 true 0.01 0.02 0.03 0.04 0.05 0.029170043001495866 0.9542865797125952
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 false 0.02 0.03 0.04 0.009949556820244546 0.05 0.01227074844619054 0.0003
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 true 0.0001 0.0002 -0.27533868871906764 0.0004 0.0005 2.6773314921583236
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 true 0.01 0.03 0.04 0.05 0.06 1.4554927325266915 0.03 0.05 0.001
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 true 1.0 2.4342970911810413 4.0 0.05 5.325152364221977 6.0 7.0 27.0
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 true 0.5 4.707106369313676 3.5 4.5 1.3488978560690985
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 true 0.7725607080713995 0.01 0.0005 0.013650230553729176 -0.06780664179497922 0.06 2.1457170401182233
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 true 0.01 0.03 0.05 0.06 3.1860965862717294
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 true 0.0 -1.0 1.0 2.0 3.829071338957891 3.0 4.0 27.0 -3.5 3.5 1.0 2.601345997419306
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 true 1.0 2.0 3.0 4.0 0.0005 6.0 7.0 4.437496596436557
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 true 0.01 0.02 -0.27533868871906764 0.04 0.05 26.59683000784765
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 true 0.0 1.0 2.0 3.0 4.0 27.0 3.5 -1.0 5.000839689569684
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 true 1.0 2.0 3.0 4.0 0.0005 6.0 7.0 4.0 1.1411672170968274
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 true 0.0 -1.0 1.0 2.0 3.829071338957891 3.0 4.0 27.423951036085555 -3.5 3.5 1.0 0.8548480106066842
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 true 0.01 0.02 0.03 0.04 0.05 1.755200520787744
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 true 0.007380301819928131 0.03 0.04 0.06 4.255813280022656
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 false 0.5
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 false 1.0 2.0 3.0 4.0 5.0 6.0 0.5
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 false 1.0 1.5 2.0 2.5 3.0 0.25
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 true 1.0 2.0 3.0 1.5
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 true 1.0 1.0 1.0 0.01
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 false 0.1
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 false 1.0 0.5
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 true 2.0 2.0 2.0 2.0 0.1
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 true 1.0 1.0 1.0 0.5
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 true 1.0 1.0 1.0 1.0 0.1
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 false 0.5 1.5 2.5 3.5 4.5 0.05
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 0.7083071514757247
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 true 0.01 0.02 0.03 0.04 0.05 0.06 0.06
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 true 0.01 0.02 0.04 0.05 0.06 5.0
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 true 0.01 0.02 0.03 0.04 0.05 0.06 0.5
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 false 0.01 0.02 0.03 0.04 0.05 0.0008183165574820457
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 2.0
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 false 0.01 0.02 0.03 0.04 0.05 0.06 0.0005
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 false 0.0001 0.0003 0.0004 0.0005 1e-05
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 true 0.01 0.02 0.04 0.05 0.06 0.06 6.0
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 false 2.7988043965985527 1.0 2.0 3.0 4.0 5.0 6.0 7.0 1e-07
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.0005 1e-05
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 4.0 4.0
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 false 0.0001 0.0002 0.0004 1e-05
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 false 2.7988043965985527 1.0 2.0 3.0 4.0 5.0 6.0 7.0 6.188660714217425e-08
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.0005 0.25
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 4.0
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 2.0 1.058764554720106
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 false 0.01 0.02 0.03 0.04 0.05 0.0007771726708529467
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 2.0 10.0
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 false 0.01 0.02 3.1 0.04 0.05 0.0008183165574820457
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 true 0.01 0.02 0.03 0.04 0.05 0.19855506282254765 0.02 0.0008183165574820457
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 true 0.0001 0.0002 0.0003 0.0004 0.0005 2.5 0.0007771726708529467
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 true 0.0 -1.0 1.0 0.25 2.0 3.0 4.0 27.0 -3.5 3.5 2.0 10.360620825036374
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.0007771726708529467
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 true 0.01 0.02 0.03 0.04 0.05 0.06 0.03651838361176652
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 true 0.01 0.02 0.03 0.04 0.05 0.06 0.9236125030833611
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 true 0.01 0.02 0.03 0.04 0.05 0.06 0.9737832702287503
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 2.0 3.4789370733342704
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 false 0.0001 0.0002 0.0003 0.0004 0.0005 2.5 1e-07
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 true 0.01 0.02 0.8648911287584085 0.04 0.05 0.06 0.9737832702287503
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 true 2.7988043965985527 2.0 3.0 4.0 5.0 5.932113294381724 7.0 5.932113294381724 1e-07
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 true 8.295393364433108e-05 0.0001 0.0002 0.0003 0.0004849742100830799 0.0005 0.0007771726708529467
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 false 1.0 2.0 3.0 4.0 5.0 6.0 7.0 0.7083071514757247
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 4.0 3.0 3.4789370733342704
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 false 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 0.03651838361176652
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 true 0.01 0.02 0.03 0.04 0.05 0.19855506282254765 0.02 0.000548796898517503
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 true 0.0 -1.0 1.0 2.0 3.0 4.369218129512683 27.0 -3.5 3.5 2.9779710358778804 1.058764554720106
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 true 0.01 0.02 0.03 0.04 0.05 0.19855506282254765 0.02 3.0
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 true 0.01 0.02 0.03 0.04 0.05 0.19855506282254765 0.02 0.5
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 4.0 3.0 3.0 3.4789370733342704
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 4.0 5.0 4.0
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 4.193063041333624
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.0005 0.46351556489778956
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 true 0.01 0.02 0.03 0.7320067664244609 0.05 0.06 0.9236125030833611
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 true 0.0001 0.0002 0.0003 0.0004 0.0005 2.5 1.4543394246565962
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 27.0
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 false 0.5 1.5 2.5 3.5 4.5 0.8425562127638513
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 true 2.7988043965985527 2.0 3.0 5.0 5.932113294381724 7.0 5.932113294381724 2.9
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 true 0.0001 0.0002 0.0003 0.0004 0.0005 2.5 0.0005 1e-07
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 true 1.0 2.0 3.0 4.0 4.369218129512683 6.0 7.0 4.0 3.0 3.0 3.4789370733342704
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 false 0.0001 0.0002 0.0004 9.79457777984249e-06
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 true 0.0001 0.0002 0.0004 0.0005 0.0005 1e-05
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 true 1.0 2.0 0.5976080106510826 3.0 4.0 5.0 2.3835494666772767 6.0 7.0 4.0 4.0
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 true 0.01 0.02 0.0129477300365736 0.8648911287584085 8.295393364433108e-05 0.05 0.06 0.05 0.6516471400282701
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 true 1.0 0.5976080106510826 3.0 4.0 0.0003 5.0 2.3835494666772767 6.0 7.0 4.0 10.0
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 0.0 0.03651838361176652
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 false 2.7988043965985527 1.0 2.0 3.0 5.0 6.0 7.0 6.188660714217425e-08
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 true 1.0 3.4789370733342704 2.0 3.0 4.0 5.0 3.1 6.0 7.0 1.0
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.0005 0.34173466739005054
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 true 0.9737832702287503 0.01 0.02 0.03 0.04 0.05 0.19855506282254765 0.05 0.0008183165574820457
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 true 2.546056560331472 0.5 1.5 2.5 3.5 4.5 0.8425562127638513
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 true -0.5687577928549921 0.02 0.03 0.7830519816499151 0.05 2.448487275020626
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 true 1.0 0.7320067664244609 2.0 3.0 4.0 5.0 6.0 7.0 1.0
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 true 0.01 0.02 0.026252400299697134 0.04 0.05 0.06 0.06
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 true 0.0001 0.0002 0.0004 0.06
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 false 1.0 2.0 3.0 5.0 6.0 7.0 0.01
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 true 0.0001 0.0003 0.0004 0.0005 0.0005 0.34173466739005054
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 true 1.0 2.0 3.0 4.0 5.0 7.0 1.0 0.1
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 true 0.01 0.02 0.03 0.7320067664244609 0.05 0.06 1.8768547940848141
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 true 6.0 1.0 2.0 3.0 5.0 6.0 6.628754599790156 6.188660714217425e-08
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 false 0.01 0.02 0.03 0.04 0.05 0.2 0.06 0.0005
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 true 0.01 0.02 0.03 0.04 0.05 0.06 0.05 0.24915745094654063
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 true 0.01 0.02 0.03 0.04 0.05 0.06 0.05 0.25
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 false 1.0 2.0 3.0036344781111617 5.0 6.0 7.0 0.01
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 true 0.0001 0.0003 0.0004 0.0005 0.0005 0.5
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 true 0.0001 0.0002 0.0003 -0.18624228324769193 0.0005 0.0005 0.34173466739005054
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 true 0.0001 0.0003 0.0003 0.0004 0.0005 0.0005 1e-05
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 true 0.01 0.02 0.03 0.04 0.05 0.19855506282254765 0.02 0.0007771726708529467
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 true 0.0001 0.0002 0.0003 10.360620825036374 0.0004 0.0005 2.5 0.0007771726708529467
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.0005 0.24915745094654063
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 2.0 12.782206302056885
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.0005 6.0
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 true 2.7988043965985527 2.0 3.0 4.0 5.0 5.932113294381724 7.0 5.932113294381724 1.1599131633343557e-07
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 4.0 5.0 4.535382522457198
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 2.0 -1.0 12.782206302056885
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 true 0.39978460419272444 0.0001 0.0002 0.0003069198215320421 0.06
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 true 1.0 0.06 2.0 3.0 4.0 5.0 6.0 7.0 2.3835494666772767
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 true 0.01 0.02 0.03 0.04 0.05 0.19855506282254765 0.02 0.04 0.19855506282254765 0.038336138077083304
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 false 0.01 0.02 0.04 0.05 0.0008183165574820457
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 true 0.01 0.02 0.03 0.7320067664244609 0.05 0.06 3.1
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 true 1.0 2.0 3.0 4.0 4.369218129512683 6.0 7.0 4.0 3.0 3.0 0.0002
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 true 0.0 -1.0 1.0 2.0 3.0 0.038336138077083304 27.0 -3.5 1.0 2.0 3.4789370733342704
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 true 0.01 5.0 0.02 0.8648911287584085 0.04 0.05 0.06 0.9737832702287503
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 true 0.0 -1.0 1.0 0.25 2.0 3.0 4.0 26.131925753714437 3.5 2.0 10.360620825036374
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 2.0 -1.0 6.551485608067754
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 0.0 0.027058224311019348
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 false 0.01 0.02 3.1 0.04 -0.6675338170546472 0.0008183165574820457
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 true 0.0001 0.0003 0.24915745094654063 0.0004 0.0005 2.3835494666772767
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 true 1.0 0.7320067664244609 2.0 3.0 4.0 5.0 6.0 7.0 4.369218129512683
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 true 0.0 -1.0 1.0 3.0 4.0 27.0 -3.5 3.5 4.0
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 true 0.01 0.02 0.03 0.04 3.0036344781111617 0.05 0.06 0.9413670070035324
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 true 0.0001 0.0002 0.0003 10.360620825036374 0.0004 0.0005 2.5 0.0003 10.360620825036374 0.0007771726708529467
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 true 0.01 0.02 0.04 0.05 0.06 0.06 1.0
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 true 0.01 0.02 0.04 -0.5226764317934198 0.06 5.0
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 8.963196087815385 4.0 5.0 5.0
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 true 5.6316080215521163e-05 0.0002 0.0003 10.360620825036374 0.0004 0.0005 2.5 0.0003 10.360620825036374 0.0007771726708529467
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 true 0.01 0.02 0.03 0.05 -0.5687577928549921 0.9737832702287503
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 true 0.01 0.02 0.03 0.04 0.05 0.19855506282254765 0.02 0.04 0.19855506282254765 0.001
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 false 0.0001 0.0002 -0.49573144003113767 0.0003 0.0004 0.0005 1e-05
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 3.5 0.5
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 true 0.0 -1.0 1.0 2.0 3.0 0.038336138077083304 27.0 -3.5 1.0 2.0 4.508041211533442
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 true 1.0 2.0 0.001 4.0 5.0 6.0 7.0 4.0 3.0 4.895244991168478
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 true 1.0 0.06 3.0 4.0 5.0 6.0 7.0 4.193063041333624
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 true 0.01 0.02 0.03 0.04 0.05 0.19855506282254765 -0.16633421178266497 2.9
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 true 0.01 0.02 0.03 0.04 0.05 0.06 0.06 0.03
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 true 1.0 2.0 3.0 4.0 4.369218129512683 6.0 7.0 4.0 3.0 3.0 0.0001
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 true 0.0 -1.0 0.03 0.25 2.0 3.0 4.0 26.131925753714437 3.5 10.196572439827747
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 true 0.01 0.02 0.03 0.04 0.05 0.19855506282254765 -0.15838574353129323 0.02 0.04 0.19855506282254765 0.8688009538391689
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 false 2.0 4.0 6.0 8.0 10.0 0.03
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 false 0.30040935056104573 1.5 3.5 4.5 0.9404814236833526
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 false 0.01 0.02 0.8648911287584085 0.04 0.05 0.06 1e-05
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 true 0.01 0.02 0.03 0.04 0.05 0.19855506282254765 0.02 0.04 0.19855506282254765 0.19855506282254765 0.038336138077083304
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 true 0.01 0.03 0.04 0.05 0.06 0.03651838361176652
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 false 0.0001 0.0002 0.0003 0.0005 2.5 1.3415761364417404e-07
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 0.6516471400282701
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 true 0.01 0.02 0.03 0.04 0.05 0.05 0.0007771726708529467
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 4.0 3.0 3.0 3.3079084352327763
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 true 0.0 -1.0 1.0 4.508041211533442 3.0 4.0 27.0 -3.5 3.5 4.0
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 true 0.0001 -1.0 0.0003 -0.18624228324769193 0.0005 0.0005 0.34173466739005054
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 true 0.01 0.02 0.03 0.04 0.05 0.06 0.05 0.3601068642901701
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 true 0.01 0.02 0.03 0.04 0.05 0.7083071514757247
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 true 2.0 5.297027774100714 4.0 6.0 8.0 10.0 2.0 0.4
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 true 0.01 0.02 0.03 0.04 0.03 0.06 0.3646604168795644
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 false 0.01 0.02 0.03 0.04 0.05 0.2 0.0001 0.06 0.0005
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 true 0.01 0.02 0.03 0.04 3.0036344781111617 0.05 0.06 12.782206302056885
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 8.963196087815385 4.0 5.0 0.9404814236833526
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 true 0.0 -1.0 1.0 2.0 3.0 4.0 26.894236797260636 -3.5 3.5 2.0
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 true 2.0 3.0 5.0 5.932113294381724 7.0 5.932113294381724 0.9737832702287503
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 true 0.027058224311019348 0.0001 0.0002 0.0003 0.0004 0.0005 0.0005 0.05
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 true 1.0 2.0 3.0 4.0 4.369218129512683 6.0 7.0 4.0 3.0 3.2337339304353026 0.0001
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 true 0.0001 0.0003 0.24915745094654063 0.0004 0.0005 2.1338227658168414
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 true 1.0 2.0 3.0 5.0 6.0 7.0 4.0 3.0 0.6516471400282701
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 true 0.0 -1.1790457336152256 1.0 3.0 4.0 27.0 -3.5 3.5 -1.0 4.0
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 true 1.0 2.0 3.0 4.0 5.0 7.0 4.0 3.0 3.0 3.0 4.35968221414135
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 true 0.0001 0.0004 0.7830519816499151 0.0005 0.0005 0.5
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 true 0.01 0.02 0.04 0.05 -3.5 0.06 0.06 6.0
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 true 2.0 3.0 5.0 5.932113294381724 7.0 5.932113294381724 7.0
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 true 0.01 0.02 0.03 0.04 0.05 0.19855506282254765 -0.15838574353129323 0.02 0.04 0.19855506282254765 1.3659999377482905
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 true 0.0001 0.0004 0.7830519816499151 0.0005 0.0005 0.0005 0.0004 1.058764554720106
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 4.0 5.0 4.0 4.0 3.75736209595818
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 true 0.01 0.02 0.03 0.7830519816499151 0.04 0.05 0.06 6.628754599790156
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 true 0.01 0.3646604168795644 0.02 0.04 0.05 0.06 5.0
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 true 0.01 0.02 0.03 0.04 0.05 0.19855506282254765 0.02 0.05 0.6596019358748902
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 true 2.278701849044938 2.0 3.0 5.0 5.932113294381724 7.0 5.932113294381724 0.9737832702287503
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 true 2.7988043965985527 2.0 3.0 4.0 5.0 5.932113294381724 7.0 5.932113294381724 0.4721319649371413
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 true 0.01 0.02 0.03 0.05 -0.5687577928549921 0.01 0.9737832702287503
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 true 0.01 0.02 0.03 0.05 -0.1725130799260981 0.01 0.6998622328872788
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 true 0.01 0.02 3.1 0.04 -0.6675338170546472 0.5
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 true 0.01 0.02 0.03 0.04 0.05 0.06 0.01 0.9236125030833611
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 true 0.0 -1.0 1.0 2.0 0.5 3.0 4.0 27.0 -3.5 3.5 0.7083071514757247
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 true 0.0001 0.0002 0.0003 10.360620825036374 0.0004 0.0005 2.5 0.0003 10.360620825036374 0.8425562127638513
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 4.0 3.0 27.0
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 true 0.0001 0.0002 -0.49573144003113767 0.0003 0.0004 0.0005 0.4721319649371413
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 true 2.0 3.0 5.0 5.932113294381724 7.0 7.480929430338095 5.932113294381724 0.9737832702287503
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 true 1.0 4.320267231190421 2.0 3.0 4.0 5.0 6.0 7.0 8.963196087815385 4.0 5.0 5.0
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 true 0.01 0.02 0.0 3.1 0.04 -0.6675338170546472 0.4489610242046808
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 true 1.0 2.0 2.9779710358778804 5.0 6.0 7.0 4.0 3.0 0.15194559879904446
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 false 0.5 1.5 -0.6675338170546472 3.5 6.188660714217425e-08 0.05
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 false 0.01 0.02 0.03 0.04 3.0036344781111617 0.05 0.06 6.188660714217425e-08
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 true 0.01 0.02 0.0005 3.1 0.04 -0.6675338170546472 0.5
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 true 0.0001 0.0002 -0.27655008252474683 0.0003 0.0004 0.0005 0.4721319649371413
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 true 0.0001 0.0004 0.7830519816499151 0.0005 1.5 0.0005 0.0005 0.0004 0.0005 1.058764554720106
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 1.4543394246565962
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 false 0.01 0.02 0.04 0.05 0.06 1e-05
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 true 0.01 0.9236125030833611 0.02 0.03 0.04 0.05 0.19855506282254765 0.02 0.00046679034231423134
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 true 2.0 3.0 5.0 5.932113294381724 7.0 5.932113294381724 4.35968221414135
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 true 0.01 0.03 0.04 0.06 0.9236125030833611
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 true 0.01 0.02 0.03 0.04 0.05 0.19855506282254765 0.02 0.04 0.19855506282254765 0.8688009538391689
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 true 1.0 2.0 3.0 4.0 5.0 -0.15838574353129323 6.0 7.0 1.6347671280320832
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 true 0.01 0.02 0.03 0.04 0.19855506282254765 0.02 0.02 0.0007771726708529467
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 false 2.0 4.0 6.60147586581634 8.0 10.0 1.058764554720106
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 true 2.546056560331472 1.5 2.5 3.5 4.5 0.8425562127638513
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 true 0.01 0.02 0.03 0.04 0.05 0.04 0.0007771726708529467
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 true 0.01 0.02 0.03 0.04 0.05 0.19855506282254765 0.02 2.2853262845343103
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 true 0.0 -1.0 1.0 2.0 3.0 4.0 0.0003069198215320421 -3.5 3.5 0.03651838361176652
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 false 0.01 0.0004849742100830799 0.04 0.05 0.06 1e-05
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 true 0.01 0.02 0.03 0.04 0.05 0.19855506282254765 0.02 0.04 0.19855506282254765 0.0006401492478098946
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 true 0.5 0.7830519816499151 1.5 2.5 3.5 4.5 2.546056560331472
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 1.0 4.0
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 true 2.9 0.0002 0.0004 0.06
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 false 0.0001 1.5 0.0004 0.0005 1e-05
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 2.0 17.62685224168221
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 true 0.01 0.02 0.03 0.04 0.05 0.19855506282254765 -0.16633421178266497 26.894236797260636
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 true 0.0001 0.0002 -0.49573144003113767 0.0003 0.0004 0.0008183165574820457
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 true 6.0 1.0 2.0 3.0 5.0 6.0 6.628754599790156 6.60147586581634
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 true 0.5 1.5 2.5 3.5 4.5 2.1338227658168414
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 true 1.0 2.0 0.001 4.0 5.0 6.0 7.0 4.0 3.0 4.0 4.895244991168478
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 true 2.0 3.0 5.0 5.932113294381724 7.0 5.932113294381724 5.932113294381724 7.0
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 true 0.0 -1.0 1.0 0.25 2.0 3.0 4.0 27.0 -3.5 3.5 4.320267231190421
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 true 0.0001 0.0002 0.0003 0.0004 0.0005 2.5 10.196572439827747
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 true 1.0 2.0 2.9 3.0 3.1 4.0 5.0 6.0 4.0 0.2
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 true 1.0 0.06 3.0 4.0 6.0 7.0 1.0 4.0
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 true 0.01 -0.2596313061937332 0.03 0.7320067664244609 0.05 0.06 0.01
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 true 0.01 0.02 0.0129477300365736 0.8648911287584085 0.028469429733457938 8.295393364433108e-05 0.05 0.06 0.07357941163309117 2.448487275020626
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 true 0.0 -1.0 2.293054850153645 1.0 2.0 6.551485608067754 0.5 3.0 4.0 27.0 -3.5 3.5 0.5067916393688855
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 true 0.01 0.02 0.03 0.04 0.05 0.05 0.0129477300365736
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 false 0.01 0.03 0.04 0.001355158686300474
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 0.01 -3.5 3.5 2.0 -1.0 12.782206302056885
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 false 2.7988043965985527 1.0 2.0 3.0 4.0 6.0 7.0 6.188660714217425e-08
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 false 0.01 0.02 0.03 0.04 0.05 0.0007523447834387034
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 true 5.6316080215521163e-05 0.0002 0.0003 0.000217866811863406 10.360620825036374 0.0004 0.0005 2.5 0.0003 10.360620825036374 0.0007771726708529467
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 true 0.0001 0.0002 0.0003 0.0004 0.0005 8.963196087815385 2.5 0.0001 0.0007771726708529467
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 true 1.0 2.0 3.0 4.0 5.0 -0.15838574353129323 6.0 7.0 1.5873257099119467
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 true 1.0 0.5976080106510826 3.0 4.0 0.0003 5.0 2.3835494666772767 6.0 7.0 4.0 10.576387435085449
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 true 0.01 0.03 0.04 0.05 0.06 0.24915745094654063
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 true 2.7988043965985527 2.0 3.0 4.0 5.0 5.932113294381724 7.0 5.932113294381724 2.9
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.0005 5.217263160604513e-06
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 true 0.0001 0.0002 0.0003 0.8319124631222921 0.0004 0.0005 8.963196087815385 2.5 0.0001 0.0007771726708529467
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 true 0.01 0.03 0.04 0.06 0.01 0.9236125030833611
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 true 1.0 4.5 2.0 3.0 4.0 10.0 6.0 7.0 8.963196087815385 4.0 5.0 0.9404814236833526
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 true 2.546056560331472 0.5 1.5 2.5 3.5 4.5 0.8670068029182352
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 true 0.0 4.862049768627548 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 3.5 4.862049768627548 0.5
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 true 0.01 0.02 0.03 0.04 0.05 0.06 0.05 0.6700689435351999
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 true 1.0 2.0 0.001 4.0 5.0 6.0 7.0 4.0 3.0 4.19635402796494
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 false 1.0 2.0 2.9779710358778804 5.0 6.0 7.0 4.0 0.15194559879904446
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 true 0.0001 0.0002 0.0003 0.8319124631222921 0.0004 2.293054850153645 0.0005 2.5 0.0001 0.0007771726708529467
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 true 0.01 0.02 0.03 0.04 0.05 0.05 0.0007523447834387034
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 false 0.0 -1.0 2.293054850153645 1.0 2.0 6.551485608067754 0.5 3.0 4.0 27.0 -3.5 3.5 0.15962354277733998
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 true 2.0 3.0 5.0 5.932113294381724 7.0 5.932113294381724 2.9
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 true 1.0 2.0 3.0 4.0 4.369218129512683 6.0 7.0 4.0 3.0 3.0 0.1
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 false 0.01 0.02 0.03 0.04 3.0036344781111617 0.05 -0.15838574353129323 0.06 4.235601995851823e-08
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.0005 0.1884230532937705
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 true 0.0001 0.0003 0.0003 0.0004 0.0005 0.0005 0.0001 1e-05
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.0005 4.19635402796494
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 8.963196087815385 4.0 5.0 5.0 0.9404814236833526
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 true 0.6509268804873074 0.01 0.02 0.03 0.7320067664244609 0.05 0.06 0.9236125030833611
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 true 1.0 0.06 3.0 4.0 5.0 6.0 0.4 7.0 4.0 4.193063041333624
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 true 0.01 0.02 0.03 0.04 0.05 0.19855506282254765 0.029259605557749088 2.2853262845343103
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 true 0.027058224311019348 0.0001 0.0002 0.0003 0.0006401492478098946 0.0005 0.0005 0.05
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 true 0.6700689435351999 1.0 2.0 3.0 4.0 5.0 5.2880862432816444 7.0 8.963196087815385 4.0 5.0 5.0 0.9404814236833526
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 true 0.0 4.862049768627548 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 3.5 0.5
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 true 0.48528650783474536 0.0001394108335292097 0.0004 0.7830519816499151 0.0005 0.0005 0.5
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 true 2.546056560331472 0.5 1.5 2.5 3.5 4.5 2.546056560331472 0.8670068029182352
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 true 0.01 0.02 0.03 0.04 0.05 3.0036344781111617
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 true 0.01 0.02 0.04 0.05 0.6596019358748902
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 true 12.782206302056885 3.0 5.0 5.932113294381724 7.0 5.932113294381724 6.197009991875982
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 true 1.0 2.0 3.0 4.0 4.369218129512683 6.0 7.0 4.0 3.0 3.2337339304353026 6.0 0.0001
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 true 0.00021046356442728928 0.0001 0.0002 -0.49573144003113767 0.0003 0.0004 0.0008183165574820457
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 false 1.0 2.0 2.016188570538227 3.0 5.0 6.0 7.0 0.008289598692317044
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 false 2.0 4.0 6.0 8.0 6.188660714217425e-08 0.4
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 true 0.0001 0.0002 0.0003 0.15962354277733998 0.0005 0.15194559879904446
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 true 2.7988043965985527 2.0 3.0 4.0 5.0 5.932113294381724 4.554151651658612 7.0 5.932113294381724 0.27170830572348736
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 3.5 0.0 0.5
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 true 0.01 0.02 0.03 0.05 -0.5687577928549921 0.01 1.025567025768271
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 true 0.01 0.02 0.03 0.04 0.19855506282254765 0.02 0.000548796898517503
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 2.0 2.0 10.0
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 0.5377076279022561
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 true 1.0 2.0 4.0 5.0 6.0 7.0 4.0 3.0 3.0 3.4789370733342704
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 true 1.0 2.0 0.5976080106510826 3.0 4.0 5.0 2.3835494666772767 6.0 7.0 4.0 4.605516620713152
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.17466430323995194
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 true 1.0 4.5 2.0 3.0 4.0 10.0 6.0 7.0 8.963196087815385 4.0 5.0 6.0 0.00021046356442728928
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 2.0 -1.0 10.375423940437729
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 true 0.0001 0.0002 0.0004 0.0005 0.0005 1.258526307128289e-05
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 true 2.0 3.0 5.0 5.932113294381724 7.0 5.932113294381724 5.932113294381724 5.932113294381724 7.0
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 true 0.01 4.862049768627548 0.03 0.04 0.05 0.19855506282254765 0.02 0.04 0.19855506282254765 0.7690733466089933
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 true 0.01 0.02 0.03 0.04 0.05 0.03 0.0007523447834387034
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 -1.0 0.5377076279022561
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 true 2.7988043965985527 2.0 3.0 4.0 5.0 5.932113294381724 7.0 5.932113294381724 7.0 1e-07
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 true 0.0001 0.0003 0.0003 0.0004 0.0005 0.0005 0.0001 0.0003 1e-05
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 true 0.01 0.02 0.025810774039815212 0.04 0.05 0.06 3.3079084352327763
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 true 0.0 -1.0 1.0 2.0 3.426546370607161 3.0 4.0 27.0 -3.5 3.5 3.5 0.5
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 4.0 5.0 4.0 4.0 7.0 5.361067326145201
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 true 0.01 0.02 0.04 0.05 0.06 0.24915745094654063
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.0005 17.62685224168221
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 true 4.709144679909934e-05 0.0002 0.0003 0.000217866811863406 10.360620825036374 0.0004 2.5 0.0003 10.360620825036374 0.0007771726708529467
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 true 5.6316080215521163e-05 0.0002 0.0003 0.000217866811863406 10.360620825036374 0.0004 0.0005 2.5 0.0003 0.0007771726708529467 10.360620825036374 0.0007771726708529467
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 true 4.554151651658612 0.02 0.03 0.04 0.05 3.0036344781111617
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 true 0.027058224311019348 0.0001 0.0002 0.0003 0.0006401492478098946 0.0005 0.0005 0.0005 0.05
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 true 0.01 0.8688009538391689 0.04 0.05 0.06 0.06 1.0
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 true 0.0001 0.0002 0.0003 0.0004 0.0005 5.932113294381724
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 true 0.01 0.02 0.03 0.04 0.05 0.19855506282254765 0.02 0.04 0.19855506282254765 0.01 0.8688009538391689
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 true 0.0001 0.0002 0.0004 0.0005 0.0007771726708529467 0.0005 0.0129477300365736
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 false 5.361067326145201 0.0002 0.0003 10.360620825036374 0.0004 0.0005 2.5 1.3415761364417404e-07
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 true 0.01 0.02 0.03 0.04 0.05 0.19855506282254765 0.02 4.193063041333624
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 true 0.9737832702287503 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 2.0 -1.0 10.375423940437729
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 true 0.0 -1.0 -0.09112009829948176 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 2.0 3.4789370733342704
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 true 0.0 -1.0 0.03 0.25 2.0 3.0 4.0 26.131925753714437 3.5 0.8648911287584085
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 true 0.0 -1.0 1.0 2.0 3.0 4.0 0.0004 27.0 0.01 -3.5 3.5 2.0 -1.0 -1.0 12.782206302056885
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 true 0.0001 0.0002 0.0003 0.0004 0.0005 8.963196087815385 2.5 0.0007771726708529467
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 true 0.0001 0.0003 0.0003 0.0004 0.0005 0.0005 0.0001 0.0003 1.4084871604544225e-05
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 true 0.01 0.02 0.03 0.04 0.03 0.055920116891141534 0.06 0.00046679034231423134
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 4.605516620713152
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 true 2.546056560331472 0.5 1.5 2.5 0.07357941163309117 3.5 4.5 2.546056560331472 0.8670068029182352
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 true 0.01 0.02 0.04 0.05 0.06 0.06 0.06 1.0
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 true 0.5 1.5 -0.6675338170546472 3.5 6.188660714217425e-08 3.5 0.05
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 true 0.9429851565684986 0.02 0.05 0.06 5.0
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 true 2.0 3.0 5.0 5.932113294381724 7.0 5.932113294381724 1.5
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 true 1.0 0.5976080106510826 3.0 4.0 0.0003 5.0 2.3835494666772767 6.0 7.0 4.0 2.016188570538227
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 true 0.01 0.02 0.03 0.04 0.05 0.06 1.1237222218893332
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 false 2.0 5.297027774100714 4.0 6.0 10.0 0.4
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 true 2.7988043965985527 2.0 3.0 5.932113294381724 7.0 5.932113294381724 2.7988043965985527 2.9
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 true 2.7988043965985527 2.0 3.0 4.0 5.0 5.932113294381724 7.0 5.932113294381724 0.03
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 true 0.01 0.02 0.03 0.04 0.05 0.19855506282254765 0.02 0.04 0.19855506282254765 1.3659999377482905
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 true 0.0 -1.0 1.0 2.0 3.0 4.0 0.0004 27.0 0.01 -3.5 2.0 -1.0 -1.0 12.782206302056885
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 true 0.027058224311019348 0.0001 0.0002 0.0003 0.0004 0.0005 0.0005 0.0005 0.05
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 false 0.01 0.02 0.03 0.04 0.05 0.2 0.0001 0.06 0.0006477611300912572
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 true 1.0 2.0 4.0 5.0 6.0 7.0 4.0 3.0 2.9704822295205475
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 true 1.0 2.0 4.0 5.0 6.0 7.0 4.0 3.0 3.0 3.4247215250962464
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 8.963196087815385 4.0 5.0 5.0 8.963196087815385 0.9404814236833526
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 true 0.01 0.02 0.8648911287584085 0.04 0.9109419404486887 0.05 0.06 1.6936908783494355
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 true 0.0 -1.0 1.0 2.0 3.0 4.0 -3.5 3.5 2.188339151118696
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 true 2.546056560331472 0.5 1.5 2.5 3.5 4.5 2.546056560331472 0.6099166929571569
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 false 6.628754599790156 0.02 0.03 0.04 0.05 0.0008183165574820457
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 true 0.0 -1.0 1.0 2.0 4.0 26.894236797260636 -3.5 3.5 2.0
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 true 2.0 3.0 5.0 5.932113294381724 7.0 5.932113294381724 0.8648911287584085
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 true 0.0 -1.0 1.0 2.0 3.0 4.0 0.0003069198215320421 -3.5 3.5 0.8425562127638513
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 false 0.01 0.02 0.03 0.04 0.05 0.2 0.06 0.0003117156621997555
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 true 0.01 3.5 0.02 0.03 0.022911737757520884 0.05 4.859769869019803
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 false 0.01 0.02 0.03 0.04 0.0007771726708529467
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 true 0.01 -0.6791689619001537 0.02 0.03 0.04 0.05 0.06 0.06
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 true 0.0001 0.0003 0.0004 0.0005 0.0005 4.5
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 true 0.0001 0.0002 0.0003 10.360620825036374 0.0004 0.0005 2.5 0.0003 10.360620825036374 0.4
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 true 0.01 0.02 0.03 0.7830519816499151 0.04 0.05 0.06 0.05 0.01 6.628754599790156
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 true 0.01 0.02 0.03 0.04 0.05 0.7851321679403163 0.05 0.0007771726708529467
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 true 0.01 0.02 0.03 0.04 0.05 0.05061822472212914 0.06 0.01 0.9236125030833611
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 true 0.01 0.03 0.04 2.293054850153645
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 true 1.0 2.0 3.0 4.0 5.0 6.0 7.0 4.0 3.0 3.0 7.0 3.4789370733342704
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 true 1.0 2.0 3.0 4.0 5.0 3.1 6.0 7.0 1.0
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 true 1.0 2.0 3.0 4.0 5.0 3.1 6.0 7.0 1.0784243887241944
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 true 0.01 0.02 0.03 0.04 0.05 0.06 5.2880862432816444
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 true 0.01 0.02 3.1 0.04 0.05 0.055920116891141534
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 true 5.8932460669743824e-05 0.0002 0.0003 0.0004 0.0005 0.0005 0.1884230532937705
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 true 0.01 0.02 0.03 0.04 2.121475900327617 0.05 0.06 12.782206302056885
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 true 7.327698262552655e-05 0.24915745094654063 -0.49573144003113767 0.0003 0.0004 0.0008183165574820457
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 true 1.0 0.06 3.0 4.0 5.0 7.0 4.193063041333624
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 true 0.01 0.02 0.8648911287584085 0.04 0.05 0.7851321679403163 0.06 0.8648911287584085 0.9737832702287503
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 false 1.0 3.4789370733342704 2.0 3.0 4.0 5.0 3.1 6.0 7.0 0.0129477300365736
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 true 0.01 0.02 0.03 0.04 0.05 0.04 0.0005172209537761298
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.10215110330888037
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 3.80230126436164
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 true 2.0 5.297027774100714 4.0 6.0 8.0 10.0 2.0 0.4194505759272462
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 true 0.8688009538391689 0.0003 0.24915745094654063 0.0004 0.0005 2.1338227658168414
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 true 0.0001 0.0003 0.0003 0.0004 0.0005 0.0005 0.0001 0.0003 0.0003 1.4084871604544225e-05
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 false 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 0.3993502229658934
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 true 1.0 2.0 3.0 4.0 4.369218129512683 3.610794371373272 6.0 7.0 0.8688009538391689 3.0 3.2337339304353026 6.0 4.554151651658612
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 true 1.0 2.0 3.0 4.0 4.369218129512683 6.0 7.0 4.0 3.0 3.0 4.0 3.4789370733342704
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 true 0.0 -1.0 1.0 2.0 0.5 3.0 4.0 27.0 -3.5 3.5 0.9164049075273353
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 true 0.01 0.02 0.0 3.1 0.04 4.320267231190421 0.4489610242046808
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 true 2.9 0.0002 0.0004 0.06551718965331986
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 true 0.0001 0.0002 0.0003 0.0004 3.0 0.0003 5.932113294381724
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 true 0.027058224311019348 0.0001 0.0002 0.0003 4.320267231190421 0.0004 0.0005 0.0005 0.0004 0.05
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 true 0.0001 0.0002 0.0003 0.0004 0.9236125030833611 0.0005 0.0005 0.34173466739005054
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 true 0.01 0.03 0.04 0.05 0.06 1.9255680498201777
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 true 1.0 2.0 3.0 4.0 5.0 3.1 6.0 7.0 0.7923707008984809
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 true 0.01 0.03 0.04 0.05 0.06 0.04 0.01 0.24915745094654063
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 true 1.0 2.0 3.0 4.0 5.0 7.0 4.831203365732389 1.0 0.1
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 true 0.01 0.03 0.04 0.05 0.7083071514757247
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 0.6732530490080072
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 true 5.6316080215521163e-05 0.0002 0.0003 10.360620825036374 0.0004 0.0005 2.5 0.0003 10.360620825036374 0.000864368171540714
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 4.0 3.80230126436164
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 true 0.0001 0.0002 0.0003 0.0004 0.0005 0.2366548975305903
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 true 0.01 0.02 0.03 0.04 0.05 0.06 3.80230126436164
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 true 2.546056560331472 1.5 2.5 3.5 4.5 0.9748345950231323
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 true 0.0001 4.0 0.0004 0.0005 0.0005 1.258526307128289e-05
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 false 0.5 1.5 0.0004849742100830799 2.5 3.5 4.5 0.05766460375946958
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 true 1.0 2.0 3.0 4.0 4.369218129512683 6.0 7.0 4.0 0.7690733466089933 3.0 10.360620825036374
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 true 1.0 3.4789370733342704 2.0 3.0 4.0 5.0 3.1 6.0 7.0 0.4721319649371413
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 true 4.554151651658612 0.02 0.03 0.04 0.05 3.307663458004549
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 0.5803213720025598
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 true 0.0 -1.0 1.0 2.0 3.0 4.0 27.0 -3.5 3.5 3.75736209595818
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 true 0.5 0.7830519816499151 1.5 2.5 3.5 4.5 2.9252594886571455
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 true 1.0 2.0 3.0 4.0 5.0 7.0 4.0 3.0 3.0 3.0 4.0 4.35968221414135
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 true 2.0 3.0 0.2366548975305903 5.932113294381724 7.0 5.932113294381724 3.6353279062810095
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 true 0.0001 0.0003 0.0004 0.0005 0.0005 0.0001 0.0003 0.0003 0.0003 1.4084871604544225e-05
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
  check 1002 true 0.0001 0.0002 -0.49573144003113767 0.0003 0.0004 0.008289598692317044
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
  check 1003 false 0.01 0.02 0.03 0.04 3.0036344781111617 0.05 -0.15838574353129323 0.06 2.8139825387707576e-08
  [ $? -eq 0 ] && echo "ok 1003 HEP_OK_TOKEN"
  check 1004 true 6.0 1.0 2.0 3.0 5.0 6.0 8.427615438201482
  [ $? -eq 0 ] && echo "ok 1004 HEP_OK_TOKEN"
  check 1005 true 0.0001 0.0002 0.0003 0.9236125030833611 0.0005 0.10215110330888037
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
