source ./solution.sh

# check CASE STRING [EXPECTED_WORD...]
check() {
  local c=$1 s=$2; shift 2
  local -a want=("$@") got=()
  local i ok=1
  mapfile -t got < <(words_string "$s")
  if (( ${#got[@]} != ${#want[@]} )); then
    ok=0
  else
    for (( i = 0; i < ${#want[@]}; i++ )); do
      if [[ "${got[i]}" != "${want[i]}" ]]; then
        ok=0
        break
      fi
    done
  fi
  if (( ! ok )); then
    printf 'case %s: got (%s), expected (%s)\n' "$c" "${got[*]@Q}" "${want[*]@Q}"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'Hi, my name is John' $'Hi' $'my' $'name' $'is' $'John'
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'One, two, three, four, five, six' $'One' $'two' $'three' $'four' $'five' $'six'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'Hi, my name' $'Hi' $'my' $'name'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'One,, two, three, four, five, six,' $'One' $'two' $'three' $'four' $'five' $'six'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $''
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'ahmed     , gamal' $'ahmed' $'gamal'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $',,,,'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $' '
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'Elephant,giraffe,,lion,zebra' $'Elephant' $'giraffe' $'lion' $'zebra'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'Hi,there is,a lot,of,space   ,     ,' $'Hi' $'there' $'is' $'a' $'lot' $'of' $'space'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'        '
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'apple,' $'apple'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'cat dog, fish' $'cat' $'dog' $'fish'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'hello,  world' $'hello' $'world'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'One,two ,  three , four' $'One' $'two' $'three' $'four'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'The quick brown fox jumps over the lazy dog' $'The' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'hello,  oworld' $'hello' $'oworld'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'         '
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'The quick brown f the lazy dog' $'The' $'quick' $'brown' $'f' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'          '
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'The quickbrown f the lazy dog' $'The' $'quickbrown' $'f' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'   '
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'The quickbrowny f the lazy dog' $'The' $'quickbrowny' $'f' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'The quTick brown f the lazy dog' $'The' $'quTick' $'brown' $'f' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'The quick brown fox jumps over tohe lazy dog' $'The' $'quick' $'brown' $'fox' $'jumps' $'over' $'tohe' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'The quickbrown y dog' $'The' $'quickbrown' $'y' $'dog'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'One,two ,  three , fouOne,two ,  three , fourr' $'One' $'two' $'three' $'fouOne' $'two' $'three' $'fourr'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'cagt dog, fish' $'cagt' $'dog' $'fish'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'Elephant,gieraffe,,lion,zebra' $'Elephant' $'gieraffe' $'lion' $'zebra'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $',,'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'The quickbrown  dog' $'The' $'quickbrown' $'dog'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $',The quTick brown f the lazy dog,' $'The' $'quTick' $'brown' $'f' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'cat dofish' $'cat' $'dofish'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'hehello,  oworldllo,  oworld' $'hehello' $'oworldllo' $'oworld'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $' cat dofish       ' $'cat' $'dofish'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $',         ,The quickbrown  dog' $'The' $'quickbrown' $'dog'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'The quTick brown f One,two ,  three , fourthe lazy dog' $'The' $'quTick' $'brown' $'f' $'One' $'two' $'three' $'fourthe' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $',The quTick bThe quick brown fox jumps over tohe lazy dogrown f the lazy dog,' $'The' $'quTick' $'bThe' $'quick' $'brown' $'fox' $'jumps' $'over' $'tohe' $'lazy' $'dogrown' $'f' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'The quTickf the lazy dog' $'The' $'quTickf' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'app cat dofish       e,' $'app' $'cat' $'dofish' $'e'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'The quTicat dog, fishckf the lazy dog' $'The' $'quTicat' $'dog' $'fishckf' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'The quTicat dog, fishckf the lazy doyg' $'The' $'quTicat' $'dog' $'fishckf' $'the' $'lazy' $'doyg'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $',,,,,'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'         appl e,' $'appl' $'e'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'The qucfTickf the lazy dog' $'The' $'qucfTickf' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'XUI' $'XUI'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'hllo,  wold' $'hllo' $'wold'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'One,two ,  three , fouOne,thello,  oworldwo ,  three , fourr' $'One' $'two' $'three' $'fouOne' $'thello' $'oworldwo' $'three' $'fourr'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'app,The quTick brown f the lazy dog, cat dofish       e,' $'app' $'The' $'quTick' $'brown' $'f' $'the' $'lazy' $'dog' $'cat' $'dofish' $'e'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $' The quTickf the lazy dog  ' $'The' $'quTickf' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'cat dofis' $'cat' $'dofis'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'Theh quTicat dog, fishckf the lazy doyg' $'Theh' $'quTicat' $'dog' $'fishckf' $'the' $'lazy' $'doyg'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'The quTickTheh quTicat dog, fishckf the lazy doyg brown f the lazy dog' $'The' $'quTickTheh' $'quTicat' $'dog' $'fishckf' $'the' $'lazy' $'doyg' $'brown' $'f' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'Tx jumps over tohe lazy dog' $'Tx' $'jumps' $'over' $'tohe' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'The quick brown f,The quTick br own f the lazy dog,ox jumps over tohe lazy dog' $'The' $'quick' $'brown' $'f' $'The' $'quTick' $'br' $'own' $'f' $'the' $'lazy' $'dog' $'ox' $'jumps' $'over' $'tohe' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'cat dhofishOne,two ,  three , four' $'cat' $'dhofishOne' $'two' $'three' $'four'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'The quick brown fox jumps over tohe lazy dog      ' $'The' $'quick' $'brown' $'fox' $'jumps' $'over' $'tohe' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'cT he quTick brown f One,two ,  three , fourthe lazy dogt dofis' $'cT' $'he' $'quTick' $'brown' $'f' $'One' $'two' $'three' $'fourthe' $'lazy' $'dogt' $'dofis'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $',,,'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'The quTick brownThe quickbrown y dog f One,two ,  three , fourthe lazy dog' $'The' $'quTick' $'brownThe' $'quickbrown' $'y' $'dog' $'f' $'One' $'two' $'three' $'fourthe' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'The quTicat dog, fishckf the l         appl e,azy dog' $'The' $'quTicat' $'dog' $'fishckf' $'the' $'l' $'appl' $'e' $'azy' $'dog'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'The quTick brown f the lazy The quicThe quick brown f,The quTick br own f the lazy dog,ox jumps over tohe lazy dogk brown f,The quTick brgdog' $'The' $'quTick' $'brown' $'f' $'the' $'lazy' $'The' $'quicThe' $'quick' $'brown' $'f' $'The' $'quTick' $'br' $'own' $'f' $'the' $'lazy' $'dog' $'ox' $'jumps' $'over' $'tohe' $'lazy' $'dogk' $'brown' $'f' $'The' $'quTick' $'brgdog'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'The hquickbg' $'The' $'hquickbg'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'Tx xjumps over tohe lazy dog' $'Tx' $'xjumps' $'over' $'tohe' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'The quTick brownThe quickbrown y dog f One,two ,  three , fourthe flazy dog' $'The' $'quTick' $'brownThe' $'quickbrown' $'y' $'dog' $'f' $'One' $'two' $'three' $'fourthe' $'flazy' $'dog'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'Elephant,         appl e,giraffe,,lion,zebra' $'Elephant' $'appl' $'e' $'giraffe' $'lion' $'zebra'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'The quTicat dog, fishckf the l         appl e,azy dogI' $'The' $'quTicat' $'dog' $'fishckf' $'the' $'l' $'appl' $'e' $'azy' $'dogI'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'   Theh quTicat dog, fishckf the lazy doyg      ' $'Theh' $'quTicat' $'dog' $'fishckf' $'the' $'lazy' $'doyg'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $' he quTickf the lazy dog  ' $'he' $'quTickf' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'Theh quTicat dog, fishckf the lazy The qucfTickf the lazy dogdoyg' $'Theh' $'quTicat' $'dog' $'fishckf' $'the' $'lazy' $'The' $'qucfTickf' $'the' $'lazy' $'dogdoyg'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'cat dfofish' $'cat' $'dfofish'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'XI' $'XI'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'Hi,there is,a lot,of,space  cT he quTick brown f One,two ,  three , fourthe lazy dogt dofis ,     ,' $'Hi' $'there' $'is' $'a' $'lot' $'of' $'space' $'cT' $'he' $'quTick' $'brown' $'f' $'One' $'two' $'three' $'fourthe' $'lazy' $'dogt' $'dofis'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'eesrvDWbLL' $'eesrvDWbLL'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'The quick bThe quick brown f the lazy dogrown fox jumps over tohe lazy dog' $'The' $'quick' $'bThe' $'quick' $'brown' $'f' $'the' $'lazy' $'dogrown' $'fox' $'jumps' $'over' $'tohe' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'cagt dogfish' $'cagt' $'dogfish'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $' hOne,two ,  three , foure quTickf the lazy dog  ' $'hOne' $'two' $'three' $'foure' $'quTickf' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'The qkuickbrown y dog' $'The' $'qkuickbrown' $'y' $'dog'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $',The quTick bT,,,,he quick brown fox jumps over tohe lazy dogrown f the lazy dog,' $'The' $'quTick' $'bT' $'he' $'quick' $'brown' $'fox' $'jumps' $'over' $'tohe' $'lazy' $'dogrown' $'f' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'  '
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'app cat dofish       e,Elephant,gieraffe,,lion,zebra' $'app' $'cat' $'dofish' $'e' $'Elephant' $'gieraffe' $'lion' $'zebra'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'The quTick brown f the lazy The quThe quickbrown f the lazy dogicThe quick brown f,The quTick br own f the lazy dog,ox jumps over tohe lazy dogk brown f,The quTick brgdog' $'The' $'quTick' $'brown' $'f' $'the' $'lazy' $'The' $'quThe' $'quickbrown' $'f' $'the' $'lazy' $'dogicThe' $'quick' $'brown' $'f' $'The' $'quTick' $'br' $'own' $'f' $'the' $'lazy' $'dog' $'ox' $'jumps' $'over' $'tohe' $'lazy' $'dogk' $'brown' $'f' $'The' $'quTick' $'brgdog'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'   Theh quTicat dog, fishckf the lazy doyg     ' $'Theh' $'quTicat' $'dog' $'fishckf' $'the' $'lazy' $'doyg'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $',         ,The quickbrown  dobg' $'The' $'quickbrown' $'dobg'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'The quTiThe queri tohe lazy dogk brown f,The quTick brgdogckf the lazy dog' $'The' $'quTiThe' $'queri' $'tohe' $'lazy' $'dogk' $'brown' $'f' $'The' $'quTick' $'brgdogckf' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $' The quTickf the lazy dog The quick brown f the lazy dog ' $'The' $'quTickf' $'the' $'lazy' $'dog' $'The' $'quick' $'brown' $'f' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'The qu  dog' $'The' $'qu' $'dog'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'hello, l oworld' $'hello' $'l' $'oworld'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $',The quTick bT,,,,he quick bro,wn fox jumps over tohe lazy dogrown f the lazy dog,' $'The' $'quTick' $'bT' $'he' $'quick' $'bro' $'wn' $'fox' $'jumps' $'over' $'tohe' $'lazy' $'dogrown' $'f' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'Elephant,         appl e,girTx xjumps over tohe lazy dogaffe,,lion,zebra' $'Elephant' $'appl' $'e' $'girTx' $'xjumps' $'over' $'tohe' $'lazy' $'dogaffe' $'lion' $'zebra'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'       '
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'The quick ybrown f the lazy dog' $'The' $'quick' $'ybrown' $'f' $'the' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'One,two ,  three , fouOne,two ,  thre fourr' $'One' $'two' $'three' $'fouOne' $'two' $'thre' $'fourr'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'cat dhofishne,two ,  three , four' $'cat' $'dhofishne' $'two' $'three' $'four'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'cat dofiElephant,         a,ppl e,girTx xjumps over tohe lazy dogaffe,,lion,zebras' $'cat' $'dofiElephant' $'a' $'ppl' $'e' $'girTx' $'xjumps' $'over' $'tohe' $'lazy' $'dogaffe' $'lion' $'zebras'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'TThe quTick brown f One,two ,  three , fourthe lazy doghe qck brown f the he quTickf the lazy dog   lazy dog' $'TThe' $'quTick' $'brown' $'f' $'One' $'two' $'three' $'fourthe' $'lazy' $'doghe' $'qck' $'brown' $'f' $'the' $'he' $'quTickf' $'the' $'lazy' $'dog' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'hello,  woXUIrld' $'hello' $'woXUIrld'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $' hOne,two ,  three , foure quTickf thef lazy dog  ' $'hOne' $'two' $'three' $'foure' $'quTickf' $'thef' $'lazy' $'dog'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'Hi,there is,a lot,of,space  cT he quTick brown f One,two ,  three , fourthe lazy dogyt dofis ,     ,' $'Hi' $'there' $'is' $'a' $'lot' $'of' $'space' $'cT' $'he' $'quTick' $'brown' $'f' $'One' $'two' $'three' $'fourthe' $'lazy' $'dogyt' $'dofis'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'Theh quTicat diog, fishckf the lhazy The qucfTickf the lazy dogdoyg' $'Theh' $'quTicat' $'diog' $'fishckf' $'the' $'lhazy' $'The' $'qucfTickf' $'the' $'lazy' $'dogdoyg'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'cat dog,  fish' $'cat' $'dog' $'fish'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'         apple,' $'apple'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'hHi,there is,a lot,of,space  cT he quTick brown f One,two ,  three , fourthe lazy dogt dofis ,     ,llo,  wold' $'hHi' $'there' $'is' $'a' $'lot' $'of' $'space' $'cT' $'he' $'quTick' $'brown' $'f' $'One' $'two' $'three' $'fourthe' $'lazy' $'dogt' $'dofis' $'llo' $'wold'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'hwoXUhIrld' $'hwoXUhIrld'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'Hi, my    name   is John. How     are    you?   ' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'are' $'you?'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'The,quick,brown,fox,jumps,over,the,lazy,dog.' $'The' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'Two spaces after,  one space before  , and no spaces in between' $'Two' $'spaces' $'after' $'one' $'space' $'before' $'and' $'no' $'spaces' $'in' $'between'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $',,,,,,No words, here,,,,,,' $'No' $'words' $'here'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'   A  random    string    with     no    commas     or   spaces' $'A' $'random' $'string' $'with' $'no' $'commas' $'or' $'spaces'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'Amazing, how a sentence can change, meaning just by, adding or removing, commas!' $'Amazing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'just' $'by' $'adding' $'or' $'removing' $'commas!'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'Multi\nline\nstring\nHello,\nworld!\n' $'Multi' $'line' $'string' $'Hello' $'world!'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'President, John, F, Kennedy' $'President' $'John' $'F' $'Kennedy'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'The quick brown fox jumps over the lazy dog.' $'The' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'ThisStringHasNoSpaces' $'ThisStringHasNoSpaces'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'Muluti' $'Muluti'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'   A  random    string    wiorth     no    commas     or   spaces' $'A' $'random' $'string' $'wiorth' $'no' $'commas' $'or' $'spaces'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'eB' $'eB'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'   A  random    string    with      no    commas     or   spaces' $'A' $'random' $'string' $'with' $'no' $'commas' $'or' $'spaces'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'Multi\nline\n\nstring\nHello,\nworld!\n' $'Multi' $'line' $'string' $'Hello' $'world!'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'Amazing, how a sentence can changee, meaning just by, adding or removing, commas!' $'Amazing' $'how' $'a' $'sentence' $'can' $'changee' $'meaning' $'just' $'by' $'adding' $'or' $'removing' $'commas!'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'The quick brown fox jumps over the lazydog.' $'The' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazydog.'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'The quick brown fox jumps over th e lazy dog.' $'The' $'quick' $'brown' $'fox' $'jumps' $'over' $'th' $'e' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'The quick browner th e lazy dochangee,g.' $'The' $'quick' $'browner' $'th' $'e' $'lazy' $'dochangee' $'g.'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'B' $'B'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'change,' $'change'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'is' $'is'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'Multi\nline!\nstring\nHello,i\nworld!\n' $'Multi' $'line!' $'string' $'Hello' $'i' $'world!'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'th' $'th'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'line' $'line'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'you?' $'you?'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'The quick brown fox jumps over change,the lazydog.' $'The' $'quick' $'brown' $'fox' $'jumps' $'over' $'change' $'the' $'lazydog.'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'Mullti' $'Mullti'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'   A  random    string    with      no    commas     or    spaces' $'A' $'random' $'string' $'with' $'no' $'commas' $'or' $'spaces'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'yMulti\nline!\nstring\nHello,i\nworld!\n?' $'yMulti' $'line!' $'string' $'Hello' $'i' $'world!' $'?'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'line!' $'line!'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'Hi, my    name   is   A  random    string    wiorth     no    commas     or   spaces John. How     are    you?   ' $'Hi' $'my' $'name' $'is' $'A' $'random' $'string' $'wiorth' $'no' $'commas' $'or' $'spaces' $'John.' $'How' $'are' $'you?'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'space' $'space'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'The quick brown fox jumps over tarelazy dog.' $'The' $'quick' $'brown' $'fox' $'jumps' $'over' $'tarelazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'The quick browner th e lazy do changee,g.' $'The' $'quick' $'browner' $'th' $'e' $'lazy' $'do' $'changee' $'g.'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'BeB' $'BeB'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'jumps' $'jumps'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'   A  random    string    with      no    commas    r or   spaces' $'A' $'random' $'string' $'with' $'no' $'commas' $'r' $'or' $'spaces'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'Hello,i' $'Hello' $'i'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'The quick brown fox jumpwiorths over tarelazy dog.' $'The' $'quick' $'brown' $'fox' $'jumpwiorths' $'over' $'tarelazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'onwords,e' $'onwords' $'e'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'The quick brown fox jumps ovMultier tarelazy dog.' $'The' $'quick' $'brown' $'fox' $'jumps' $'ovMultier' $'tarelazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'Amazing, how a sentence can change, meaning ovMultierjust by, adding or removing, commas!' $'Amazing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'ovMultierjust' $'by' $'adding' $'or' $'removing' $'commas!'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'just' $'just'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'   A  random    string    wiorth     no    commases' $'A' $'random' $'string' $'wiorth' $'no' $'commases'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'Hi, my    name   is JohThe,quick,brown,fox,jumps,over,the,lazy,dog. you?   ' $'Hi' $'my' $'name' $'is' $'JohThe' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.' $'you?'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'Helllol,' $'Helllol'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'Hicommases, my    name   is John. How     are    you?   ' $'Hicommases' $'my' $'name' $'is' $'John.' $'How' $'are' $'you?'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'The quick b rown fox jumps over the lazy dog.' $'The' $'quick' $'b' $'rown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'   A  random    string    wiorth     no    commas     or   spacesth' $'A' $'random' $'string' $'wiorth' $'no' $'commas' $'or' $'spacesth'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'The qmpwiorths over tarelazy dog.' $'The' $'qmpwiorths' $'over' $'tarelazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'NWUyMDWJAr' $'NWUyMDWJAr'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'   A  random    string    with      no    commas     or   spacesNWUyMDWJAr' $'A' $'random' $'string' $'with' $'no' $'commas' $'or' $'spacesNWUyMDWJAr'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'HellloThe quick brown fox jumps over tarelazy dog.' $'HellloThe' $'quick' $'brown' $'fox' $'jumps' $'over' $'tarelazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'spacesNWUyMDDWJAr' $'spacesNWUyMDDWJAr'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'ladzydog.' $'ladzydog.'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'Amazing, how a sentence can change, meaning just by, adding or removing, commasAmazing, how a sentence can change, meaning just by, addingThe quick browner th e lazy dochangee,g. or removing, commas!!' $'Amazing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'just' $'by' $'adding' $'or' $'removing' $'commasAmazing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'just' $'by' $'addingThe' $'quick' $'browner' $'th' $'e' $'lazy' $'dochangee' $'g.' $'or' $'removing' $'commas!!'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'The quick b rown fox jumps over the lazy dog.commases' $'The' $'quick' $'b' $'rown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.commases'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'iis' $'iis'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'dog.commases' $'dog.commases'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'justt' $'justt'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'spaces' $'spaces'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'   A  rand om    string    with      no    commas     or with' $'A' $'rand' $'om' $'string' $'with' $'no' $'commas' $'or' $'with'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'Multi\nline\nstring\nHi,rld!\n' $'Multi' $'line' $'string' $'Hi' $'rld!'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'John.' $'John.'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'The quick browneer th e lazy dochangee,g.' $'The' $'quick' $'browneer' $'th' $'e' $'lazy' $'dochangee' $'g.'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'The quick browner th e lazy randdocPresident, John, F, Kennedyhangee,.' $'The' $'quick' $'browner' $'th' $'e' $'lazy' $'randdocPresident' $'John' $'F' $'Kennedyhangee' $'.'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'HellloThe quickx brown fox jumps over tarelazy tarelazydog.' $'HellloThe' $'quickx' $'brown' $'fox' $'jumps' $'over' $'tarelazy' $'tarelazydog.'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'Hi, my    name   is J you?   ' $'Hi' $'my' $'name' $'is' $'J' $'you?'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'after,' $'after'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'TwoB' $'TwoB'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'quickx' $'quickx'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'   A  random    string    wiorth     no    commas' $'A' $'random' $'string' $'wiorth' $'no' $'commas'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'TheHi, my    name   is John. How     are    you?    quick brown fox jumpwiorths over tarelazy dog.' $'TheHi' $'my' $'name' $'is' $'John.' $'How' $'are' $'you?' $'quick' $'brown' $'fox' $'jumpwiorths' $'over' $'tarelazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'the' $'the'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'yldadzydoJohn,' $'yldadzydoJohn'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'in' $'in'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'cmyTwwoe,' $'cmyTwwoe'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'The qmpwiorths over tarelazy dog.changee,g.' $'The' $'qmpwiorths' $'over' $'tarelazy' $'dog.changee' $'g.'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'Multi\nline\nstring\nHwords,\n' $'Multi' $'line' $'string' $'Hwords'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'The quick browner th e lazqy dochangee,g.' $'The' $'quick' $'browner' $'th' $'e' $'lazqy' $'dochangee' $'g.'
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'H   A  rand om    string    with      no    commas     or withicommases, my    name   is John. How     are    you?   ' $'H' $'A' $'rand' $'om' $'string' $'with' $'no' $'commas' $'or' $'withicommases' $'my' $'name' $'is' $'John.' $'How' $'are' $'you?'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'Hicommases, my    name   is are    you?   ' $'Hicommases' $'my' $'name' $'is' $'are' $'you?'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'The quick b rown fox jumps oveor the lazy dog.' $'The' $'quick' $'b' $'rown' $'fox' $'jumps' $'oveor' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'    A  random    string    with      no    comtmas     or    spaces' $'A' $'random' $'string' $'with' $'no' $'comtmas' $'or' $'spaces'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'cThe quick browner th e lazy dochangee,g.ommas' $'cThe' $'quick' $'browner' $'th' $'e' $'lazy' $'dochangee' $'g.ommas'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'jumpwiorths' $'jumpwiorths'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'Two spaces after,  one space before  , and no speaces in between' $'Two' $'spaces' $'after' $'one' $'space' $'before' $'and' $'no' $'speaces' $'in' $'between'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'Hi,rld!' $'Hi' $'rld!'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'spacesThe quick browneer Uth e lazy dochangee,g.NWUyMDDWJAr' $'spacesThe' $'quick' $'browneer' $'Uth' $'e' $'lazy' $'dochangee' $'g.NWUyMDDWJAr'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'The' $'The'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'MAmazing, how a sentencse can change, meaning just by, adding or removing, commas!uluti' $'MAmazing' $'how' $'a' $'sentencse' $'can' $'change' $'meaning' $'just' $'by' $'adding' $'or' $'removing' $'commas!uluti'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'dog.commaTheHi, my    name   is John. How     are    yo   A  random    string    with      no    commas    r or   spacesu?    quick brown fox jumpwiorths over tsarelazy dog.ses' $'dog.commaTheHi' $'my' $'name' $'is' $'John.' $'How' $'are' $'yo' $'A' $'random' $'string' $'with' $'no' $'commas' $'r' $'or' $'spacesu?' $'quick' $'brown' $'fox' $'jumpwiorths' $'over' $'tsarelazy' $'dog.ses'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $',ThisStringHasNNoSpaces,,,,,No words, here,,,,,,' $'ThisStringHasNNoSpaces' $'No' $'words' $'here'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'TheHi, my    name   is John. How     are    you?    quick brown fox jumpwiorths over tareadding' $'TheHi' $'my' $'name' $'is' $'John.' $'How' $'are' $'you?' $'quick' $'brown' $'fox' $'jumpwiorths' $'over' $'tareadding'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'MAmazing, how a sentencse cant by, adding or removing, commas!uluti' $'MAmazing' $'how' $'a' $'sentencse' $'cant' $'by' $'adding' $'or' $'removing' $'commas!uluti'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'ThTHello,e' $'ThTHello' $'e'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'The qmpwiorths ovchange,theer tarelazy dogwords,ngee,g.' $'The' $'qmpwiorths' $'ovchange' $'theer' $'tarelazy' $'dogwords' $'ngee' $'g.'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'ujumps' $'ujumps'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'do' $'do'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'Hi, my    nam e   is J you?   ' $'Hi' $'my' $'nam' $'e' $'is' $'J' $'you?'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'on' $'on'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'Multi\nl\nstring\nHello,\nworld!\n' $'Multi' $'l' $'string' $'Hello' $'world!'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'Multi\nline\nstrin   A  random    string    wiorth     no    commas     or   spacesthg\nHi,rld!\n' $'Multi' $'line' $'strin' $'A' $'random' $'string' $'wiorth' $'no' $'commas' $'or' $'spacesthg' $'Hi' $'rld!'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'yldadzydoJowithhn,' $'yldadzydoJowithhn'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'lninie!' $'lninie!'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'Hi, my    name   is John. How     oare    you?   ' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'oare' $'you?'
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'lniniie!' $'lniniie!'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'or' $'or'
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'The quick browner th e lazy randdocPresident, John, F,n Kennedyhangee,.' $'The' $'quick' $'browner' $'th' $'e' $'lazy' $'randdocPresident' $'John' $'F' $'n' $'Kennedyhangee' $'.'
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'are' $'are'
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'H' $'H'
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'   A  random    string    wiorth     no    c ommas     or   spaces' $'A' $'random' $'string' $'wiorth' $'no' $'c' $'ommas' $'or' $'spaces'
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'by,' $'by'
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'Hi, my    name   is J you   ' $'Hi' $'my' $'name' $'is' $'J' $'you'
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'The quick brown fox jumpzs over th e lazy dog.' $'The' $'quick' $'brown' $'fox' $'jumpzs' $'over' $'th' $'e' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'HellloThe quiUthx jumps over tarelazy dog.' $'HellloThe' $'quiUthx' $'jumps' $'over' $'tarelazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'uThe quick brown fox jumpzs over th e lazy dog.jumps' $'uThe' $'quick' $'brown' $'fox' $'jumpzs' $'over' $'th' $'e' $'lazy' $'dog.jumps'
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'chhownge,' $'chhownge'
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'linee' $'linee'
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'   A  random    string    with      no    commwords,as     or   spaces' $'A' $'random' $'string' $'with' $'no' $'commwords' $'as' $'or' $'spaces'
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'nlniniie!' $'nlniniie!'
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $' A  ' $'A'
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'you??' $'you??'
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'jumpwiordog.ths' $'jumpwiordog.ths'
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'Two spaces after,  one space before s , and no speaces in between' $'Two' $'spaces' $'after' $'one' $'space' $'before' $'s' $'and' $'no' $'speaces' $'in' $'between'
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'ThTH   A  random    string    with      no    commas     or   spacesello,e' $'ThTH' $'A' $'random' $'string' $'with' $'no' $'commas' $'or' $'spacesello' $'e'
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'BB' $'BB'
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'The quick b rown fox jumps oazy dog.' $'The' $'quick' $'b' $'rown' $'fox' $'jumps' $'oazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'om' $'om'
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'ThTHrownello,e' $'ThTHrownello' $'e'
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'dog.commaTheHi, my    name   is John. How     are    yo   A  random    string    with      no    comma  quick brown fdog.ses' $'dog.commaTheHi' $'my' $'name' $'is' $'John.' $'How' $'are' $'yo' $'A' $'random' $'string' $'with' $'no' $'comma' $'quick' $'brown' $'fdog.ses'
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'spacesu?' $'spacesu?'
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'yldadzydcommas!uluti,' $'yldadzydcommas!uluti'
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'Multi\nline\nstrin   A  random    string    wiorth     no    commas     or   spacesthg\nHi,rtld!\nH' $'Multi' $'line' $'strin' $'A' $'random' $'string' $'wiorth' $'no' $'commas' $'or' $'spacesthg' $'Hi' $'rtld!' $'H'
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'The quick brown fox jumg.' $'The' $'quick' $'brown' $'fox' $'jumg.'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'chhowngec,' $'chhowngec'
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'rdandom' $'rdandom'
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'wiorth' $'wiorth'
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'meaning' $'meaning'
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $',,,,,,No words, her,e,,,,,,' $'No' $'words' $'her' $'e'
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'Amazing, how a sentence can change, meaning just by, addinhg or removing, comma!' $'Amazing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'just' $'by' $'addinhg' $'or' $'removing' $'comma!'
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'rdmandom' $'rdmandom'
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'John,' $'John'
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'rown' $'rown'
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'Multi\nline\nstrHwords,\n' $'Multi' $'line' $'strHwords'
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'TheHi, my    name   is John. How     are    you?    quick brown fox jumpwiorths over tareaddHi, my    nam e   is J you?   ing' $'TheHi' $'my' $'name' $'is' $'John.' $'How' $'are' $'you?' $'quick' $'brown' $'fox' $'jumpwiorths' $'over' $'tareaddHi' $'my' $'nam' $'e' $'is' $'J' $'you?' $'ing'
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'ynldadzydoJohn,' $'ynldadzydoJohn'
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'and' $'and'
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'dog.H' $'dog.H'
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'s' $'s'
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'jusAmazing, how a sentence can cnamehange, meaning ovMultierjust by, adding or removing, commas!tt' $'jusAmazing' $'how' $'a' $'sentence' $'can' $'cnamehange' $'meaning' $'ovMultierjust' $'by' $'adding' $'or' $'removing' $'commas!tt'
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'dog.commaTheHi, my    name   is John. How     are    yo   A  random    string    with      no    comma  quick brown cThefdog.ses' $'dog.commaTheHi' $'my' $'name' $'is' $'John.' $'How' $'are' $'yo' $'A' $'random' $'string' $'with' $'no' $'comma' $'quick' $'brown' $'cThefdog.ses'
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'sentence' $'sentence'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'n.' $'n.'
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'cheange,' $'cheange'
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'no' $'no'
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'Homicommases, my    name   is are    you?   ' $'Homicommases' $'my' $'name' $'is' $'are' $'you?'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'brown' $'brown'
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'TThTH' $'TThTH'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'changee,g.' $'changee' $'g.'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $',,,,,,No' $'No'
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'spacesNDWUyMDDWJAr' $'spacesNDWUyMDDWJAr'
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'Multid\nline\nstring\nHello,\nworld!\n' $'Multid' $'line' $'string' $'Hello' $'world!'
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'you?o?' $'you?o?'
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'   A  random    string    wiorth  ThTHello,e   no    c ommas     or   spaces' $'A' $'random' $'string' $'wiorth' $'ThTHello' $'e' $'no' $'c' $'ommas' $'or' $'spaces'
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'eBThTHello,e' $'eBThTHello' $'e'
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'cheangeg,' $'cheangeg'
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'yo' $'yo'
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'showu?' $'showu?'
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'spsaces' $'spsaces'
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'H    A  rand om    string    with      no    commas     or withicommases, my    name   is John. How     are    you?   ' $'H' $'A' $'rand' $'om' $'string' $'with' $'no' $'commas' $'or' $'withicommases' $'my' $'name' $'is' $'John.' $'How' $'are' $'you?'
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'dog.comyldadzydcommas!uluti,mases' $'dog.comyldadzydcommas!uluti' $'mases'
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'The quick brown fox jAmazing, how a sentence can change, meaning just by, adding or removing, commasAmazing, how a sentence can change, meaning just by, addingThe quick browner th e lazy dochangee,g. or removing, commas!!umg.cheangeg,' $'The' $'quick' $'brown' $'fox' $'jAmazing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'just' $'by' $'adding' $'or' $'removing' $'commasAmazing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'just' $'by' $'addingThe' $'quick' $'browner' $'th' $'e' $'lazy' $'dochangee' $'g.' $'or' $'removing' $'commas!!umg.cheangeg'
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'BrandomeB' $'BrandomeB'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'   A  random    string    with       no    commas     or   spaces' $'A' $'random' $'string' $'with' $'no' $'commas' $'or' $'spaces'
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'The qu ick b rown fox jumps over the lazy dog.commases' $'The' $'qu' $'ick' $'b' $'rown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.commases'
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'Bra' $'Bra'
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'iiis' $'iiis'
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'rdmandoom' $'rdmandoom'
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'words,' $'words'
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'spacesNDWUyMDDWJAspacesNDWUyMDDWJArr' $'spacesNDWUyMDDWJAspacesNDWUyMDDWJArr'
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'Multi\nlinjumpzs\nworld!\n' $'Multi' $'linjumpzs' $'world!'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'i' $'i'
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'browns' $'browns'
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'how' $'how'
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'cThe quchange,theick browner th e lazy dochangee,g.ommas' $'cThe' $'quchange' $'theick' $'browner' $'th' $'e' $'lazy' $'dochangee' $'g.ommas'
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'change.e,g.' $'change.e' $'g.'
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'rThe quick brown fox jumps over change,the lazydog.dmandoom' $'rThe' $'quick' $'brown' $'fox' $'jumps' $'over' $'change' $'the' $'lazydog.dmandoom'
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'lninile!' $'lninile!'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'Multi\nline\nstrin   A jumpwiordog.ths random    string    wiorth     no    commas     or   spacesthg\nHi,rtld!\nH' $'Multi' $'line' $'strin' $'A' $'jumpwiordog.ths' $'random' $'string' $'wiorth' $'no' $'commas' $'or' $'spacesthg' $'Hi' $'rtld!' $'H'
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'sshowu?' $'sshowu?'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'   A  random    string    wiorth  ThTHello,e comma!  no    c ommas     or   spaces' $'A' $'random' $'string' $'wiorth' $'ThTHello' $'e' $'comma!' $'no' $'c' $'ommas' $'or' $'spaces'
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'jumpzs' $'jumpzs'
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'quiUthx' $'quiUthx'
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'o' $'o'
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'commas!!' $'commas!!'
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'commas!' $'commas!'
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'   A  random    string    with     no    commas     or   spacesNWUyMDWJAr' $'A' $'random' $'string' $'with' $'no' $'commas' $'or' $'spacesNWUyMDWJAr'
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'cThe quick browniiiser th angee,g.ommas' $'cThe' $'quick' $'browniiiser' $'th' $'angee' $'g.ommas'
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'l   A  random    string    wiorth     no    commas     or   spacesth' $'l' $'A' $'random' $'string' $'wiorth' $'no' $'commas' $'or' $'spacesth'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'sentesnce' $'sentesnce'
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'brn' $'brn'
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'cThe theick browner th e lazy dochangee,gn.ommasThTH' $'cThe' $'theick' $'browner' $'th' $'e' $'lazy' $'dochangee' $'gn.ommasThTH'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'cnamehange,' $'cnamehange'
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'oveor' $'oveor'
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'taMultireaddHi,' $'taMultireaddHi'
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'rdmandoHello,' $'rdmandoHello'
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'Multi\nline\nstring\nHi,rd!\n' $'Multi' $'line' $'string' $'Hi' $'rd!'
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'commasAmazing,' $'commasAmazing'
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'BBThe qmpwiorths over tarelazy dog.changee,g.' $'BBThe' $'qmpwiorths' $'over' $'tarelazy' $'dog.changee' $'g.'
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'spacesNDWUThe qmpwiorths over tarelazy dog.changee,g.yMDDWJAr' $'spacesNDWUThe' $'qmpwiorths' $'over' $'tarelazy' $'dog.changee' $'g.yMDDWJAr'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'FLoaost' $'FLoaost'
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'before' $'before'
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'namouu?' $'namouu?'
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'   A  random    string    with      no    c' $'A' $'random' $'string' $'with' $'no' $'c'
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'The qmpwiorlazy dog.' $'The' $'qmpwiorlazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'sadding' $'sadding'
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'uThe quick brown fox jumpzs oveth e lazy dog.jumps' $'uThe' $'quick' $'brown' $'fox' $'jumpzs' $'oveth' $'e' $'lazy' $'dog.jumps'
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'Hi, my    name   is John. How   i  oare    you?   ' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'i' $'oare' $'you?'
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'cThe quick browner th e lazy dochangee,g.omm,as' $'cThe' $'quick' $'browner' $'th' $'e' $'lazy' $'dochangee' $'g.omm' $'as'
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'tarelazy' $'tarelazy'
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'inor' $'inor'
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'wBBTheith' $'wBBTheith'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'spaace' $'spaace'
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'Multi\nline\nstTherHwords,r\n' $'Multi' $'line' $'stTherHwords' $'r'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'orHi,' $'orHi'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'yo   A  random    string    wiorth     no    commas???' $'yo' $'A' $'random' $'string' $'wiorth' $'no' $'commas???'
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'quick' $'quick'
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'H    A  rand om    string    with      no    commas     or withicommases, my    name   is John. How  spaace   are    you?u   ' $'H' $'A' $'rand' $'om' $'string' $'with' $'no' $'commas' $'or' $'withicommases' $'my' $'name' $'is' $'John.' $'How' $'spaace' $'are' $'you?u'
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'adding' $'adding'
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'jumThe qu ick b rown fox jumps over the lazy dog.commasespzzs' $'jumThe' $'qu' $'ick' $'b' $'rown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.commasespzzs'
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'The quick b rown fox quickjumps over the lazy dog.' $'The' $'quick' $'b' $'rown' $'fox' $'quickjumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'spFLoaostacesNDWUyMDDWJAr' $'spFLoaostacesNDWUyMDDWJAr'
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'oazy' $'oazy'
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'dochangee,g.ommas' $'dochangee' $'g.ommas'
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'sho?wu?' $'sho?wu?'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'tTwo spaces after,  one space before  , and no spaces in betweenh' $'tTwo' $'spaces' $'after' $'one' $'space' $'before' $'and' $'no' $'spaces' $'in' $'betweenh'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'yMulti\nline!\nstrin!g\nHello,i\nworld!\n?' $'yMulti' $'line!' $'strin!g' $'Hello' $'i' $'world!' $'?'
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'Two spaces aaf,ter,  one space before  , and no speaces in between' $'Two' $'spaces' $'aaf' $'ter' $'one' $'space' $'before' $'and' $'no' $'speaces' $'in' $'between'
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'o   A  random    string    wiorth     no    commases' $'o' $'A' $'random' $'string' $'wiorth' $'no' $'commases'
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'brlineen' $'brlineen'
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'The quick brown fox jumps over tqhe lazydog.' $'The' $'quick' $'brown' $'fox' $'jumps' $'over' $'tqhe' $'lazydog.'
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'JohThe,quick,brown,fox,jumps,over,the,lazy,dog.' $'JohThe' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'dochangee,g.' $'dochangee' $'g.'
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'The,quick,brown,foxdogwords,ngee,g.er,the,lazy,dog.' $'The' $'quick' $'brown' $'foxdogwords' $'ngee' $'g.er' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'juust' $'juust'
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $'   A  random    string    with     n o    commas     or   spaces' $'A' $'random' $'string' $'with' $'n' $'o' $'commas' $'or' $'spaces'
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'   A  random    string    wiorth  ThTHelo,e comma!  no    c ommas browner    or   spaces' $'A' $'random' $'string' $'wiorth' $'ThTHelo' $'e' $'comma!' $'no' $'c' $'ommas' $'browner' $'or' $'spaces'
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'spacesu?,,,No' $'spacesu?' $'No'
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'ii' $'ii'
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'Homicommases, my    name   is are    you' $'Homicommases' $'my' $'name' $'is' $'are' $'you'
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'brlJohn.bineen' $'brlJohn.bineen'
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'youlniniie!?o?' $'youlniniie!?o?'
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'sadspacesNWUyMDWHellloThe quickx brown fox jumps over tarelazy tarelazydog.JArding' $'sadspacesNWUyMDWHellloThe' $'quickx' $'brown' $'fox' $'jumps' $'over' $'tarelazy' $'tarelazydog.JArding'
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'s!!' $'s!!'
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $'beore' $'beore'
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'spa   A  random    string    wiorth     no    c ommas     or   spacesace' $'spa' $'A' $'random' $'string' $'wiorth' $'no' $'c' $'ommas' $'or' $'spacesace'
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'iThe quick brown fox jumps ovMultier tarelazy dog.' $'iThe' $'quick' $'brown' $'fox' $'jumps' $'ovMultier' $'tarelazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'n' $'n'
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'l   A  random    string    wiorth     no    commas     or   spaesth' $'l' $'A' $'random' $'string' $'wiorth' $'no' $'commas' $'or' $'spaesth'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'The quick brown fox jAmazing, how a sentence can change, meaning just by, adding or removing, commasAmazing, how a sentence can change, meaning just by, addingThe quick browner th e ulazy dochangee,g. or removing, commas!!umg.cheangeg,' $'The' $'quick' $'brown' $'fox' $'jAmazing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'just' $'by' $'adding' $'or' $'removing' $'commasAmazing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'just' $'by' $'addingThe' $'quick' $'browner' $'th' $'e' $'ulazy' $'dochangee' $'g.' $'or' $'removing' $'commas!!umg.cheangeg'
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'change,jumpwiths' $'change' $'jumpwiths'
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'   A  random    string    with      no    commas     or   spaceTheHi, mry    name   is John. How     are    you?    quick brown fox jumpwiorths over tareaddHi, my    nam e   is J you?   ingsNWUyMDWJAr' $'A' $'random' $'string' $'with' $'no' $'commas' $'or' $'spaceTheHi' $'mry' $'name' $'is' $'John.' $'How' $'are' $'you?' $'quick' $'brown' $'fox' $'jumpwiorths' $'over' $'tareaddHi' $'my' $'nam' $'e' $'is' $'J' $'you?' $'ingsNWUyMDWJAr'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'cochange,themmas!!' $'cochange' $'themmas!!'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'tTwo spaces after,and no spaces in betweenh' $'tTwo' $'spaces' $'after' $'and' $'no' $'spaces' $'in' $'betweenh'
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'MAmazing,' $'MAmazing'
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'The quick browspacesNWUyMDDWJArn fox jumps over th e lazy dog.' $'The' $'quick' $'browspacesNWUyMDDWJArn' $'fox' $'jumps' $'over' $'th' $'e' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'?' $'?'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'   A  rand om   i string    with      no    commas     or with' $'A' $'rand' $'om' $'i' $'string' $'with' $'no' $'commas' $'or' $'with'
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'dog.commaTheHi, my    name   is John. How     are    yo   A  random    string    withrown      fno    comma  quick brown fdog.ses' $'dog.commaTheHi' $'my' $'name' $'is' $'John.' $'How' $'are' $'yo' $'A' $'random' $'string' $'withrown' $'fno' $'comma' $'quick' $'brown' $'fdog.ses'
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'ulazy' $'ulazy'
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'tTwo' $'tTwo'
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'rdmaoom' $'rdmaoom'
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'HelloH,i' $'HelloH' $'i'
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $'arBBThe qmpwiorths over tarelazy dog.changee,g.e' $'arBBThe' $'qmpwiorths' $'over' $'tarelazy' $'dog.changee' $'g.e'
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'Mulluti' $'Mulluti'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'Two spaces after,  one space before  , and no speaces in sbetween' $'Two' $'spaces' $'after' $'one' $'space' $'before' $'and' $'no' $'speaces' $'in' $'sbetween'
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'e' $'e'
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'onon' $'onon'
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'seHellloThe quiUthx jumps over tarelazy dog.ntesnce' $'seHellloThe' $'quiUthx' $'jumps' $'over' $'tarelazy' $'dog.ntesnce'
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'ooazy' $'ooazy'
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'   A  random    string    with      no    commwords,as     The qmpwiorths over tarelazy dog.changee,g.or   spaces' $'A' $'random' $'string' $'with' $'no' $'commwords' $'as' $'The' $'qmpwiorths' $'over' $'tarelazy' $'dog.changee' $'g.or' $'spaces'
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'oare' $'oare'
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'Hhe' $'Hhe'
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'Multi\nline\nstrin   A jumpwiordog.ths random    string    wiorth     no    commas     or   spacesthg\nHig,rtld!\nH' $'Multi' $'line' $'strin' $'A' $'jumpwiordog.ths' $'random' $'string' $'wiorth' $'no' $'commas' $'or' $'spacesthg' $'Hig' $'rtld!' $'H'
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'yo   A  random    string c   wiorth     no    commas???' $'yo' $'A' $'random' $'string' $'c' $'wiorth' $'no' $'commas???'
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'   A  random    string    with  ddHi, my    nam e   is J you?   ingsNWUyMDWJAr' $'A' $'random' $'string' $'with' $'ddHi' $'my' $'nam' $'e' $'is' $'J' $'you?' $'ingsNWUyMDWJAr'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'random' $'random'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'H   A  rand om    string    with      no     commas     or Hwithicommases, my    name   is John. How     are    you?   ' $'H' $'A' $'rand' $'om' $'string' $'with' $'no' $'commas' $'or' $'Hwithicommases' $'my' $'name' $'is' $'John.' $'How' $'are' $'you?'
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'dog.commaTheHi, my    name   is John. How     are    yo   A  random    string    with      no h   comma  quick brown cThefdog.ses' $'dog.commaTheHi' $'my' $'name' $'is' $'John.' $'How' $'are' $'yo' $'A' $'random' $'string' $'with' $'no' $'h' $'comma' $'quick' $'brown' $'cThefdog.ses'
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'nrandon' $'nrandon'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'sbetween' $'sbetween'
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'dog.commaTheHi, my    name   is John. How     are    yo  s A  random    string    with      no    commas    r or   spacesu?    quick brown fox jumpwiorths over tsarelazy dog.ses' $'dog.commaTheHi' $'my' $'name' $'is' $'John.' $'How' $'are' $'yo' $'s' $'A' $'random' $'string' $'with' $'no' $'commas' $'r' $'or' $'spacesu?' $'quick' $'brown' $'fox' $'jumpwiorths' $'over' $'tsarelazy' $'dog.ses'
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'jumThe' $'jumThe'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'FLspacesTheoaost' $'FLspacesTheoaost'
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $' e  A  rand ocommas     or with' $'e' $'A' $'rand' $'ocommas' $'or' $'with'
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'President,' $'President'
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'Hello,' $'Hello'
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'jumg.' $'jumg.'
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'ocommams' $'ocommams'
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'commas???lniniie!' $'commas???lniniie!'
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'angee,g.ommas' $'angee' $'g.ommas'
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $'broowns' $'broowns'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'FWR' $'FWR'
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'quicckx' $'quicckx'
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'The quick browsl   A  random    string    wiorth     no    commas     or   spacesthpacesNWUyMDDWJArn fox jumps over th e lazy dog.' $'The' $'quick' $'browsl' $'A' $'random' $'string' $'wiorth' $'no' $'commas' $'or' $'spacesthpacesNWUyMDDWJArn' $'fox' $'jumps' $'over' $'th' $'e' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $',,,,,,,No words, here,,,,,,' $'No' $'words' $'here'
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'   A  random    string    with      no    commwords,as     odr   spaces' $'A' $'random' $'string' $'with' $'no' $'commwords' $'as' $'odr' $'spaces'
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'President,yldadzydoJowithhn, John, F, her,e,,,,,,Kennedy' $'President' $'yldadzydoJowithhn' $'John' $'F' $'her' $'e' $'Kennedy'
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'yldadzydog.jumpslydoJowithhn,' $'yldadzydog.jumpslydoJowithhn'
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'Hellloll,' $'Hellloll'
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'Two spaces after,  one spaces beforfe  , and no spaces in beMulti\nline\nstring\nHwords,\ntween' $'Two' $'spaces' $'after' $'one' $'spaces' $'beforfe' $'and' $'no' $'spaces' $'in' $'beMulti' $'line' $'string' $'Hwords' $'tween'
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'   A  random    string    wiorth  ThTHelo,e comma!  no   c ommas browner    or   spaces' $'A' $'random' $'string' $'wiorth' $'ThTHelo' $'e' $'comma!' $'no' $'c' $'ommas' $'browner' $'or' $'spaces'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'br   A  random    string    with      no    dcoowns' $'br' $'A' $'random' $'string' $'with' $'no' $'dcoowns'
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $','
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'nn' $'nn'
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'H    A  rand om    string    with      no   her,e,,,,,, commas     or withicommases, my    name   is John. How  spaace   are    you?u   ' $'H' $'A' $'rand' $'om' $'string' $'with' $'no' $'her' $'e' $'commas' $'or' $'withicommases' $'my' $'name' $'is' $'John.' $'How' $'spaace' $'are' $'you?u'
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $'commasMullti!!' $'commasMullti!!'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'The quick brown fox jAmazing, how a sentence can change, meaning just by, adding or removing, commasAmazing, how a sentence can change, meaning just by, addingThe quick browner th e ulazy dochangmas!!umg.cheangeg,' $'The' $'quick' $'brown' $'fox' $'jAmazing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'just' $'by' $'adding' $'or' $'removing' $'commasAmazing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'just' $'by' $'addingThe' $'quick' $'browner' $'th' $'e' $'ulazy' $'dochangmas!!umg.cheangeg'
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'cThe theick browner th e lazy l   A  random    string    wiorth     no    commas     or   spaesthdochanngee,gn.ommasThTH' $'cThe' $'theick' $'browner' $'th' $'e' $'lazy' $'l' $'A' $'random' $'string' $'wiorth' $'no' $'commas' $'or' $'spaesthdochanngee' $'gn.ommasThTH'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'The qfuick brown fox jumg.' $'The' $'qfuick' $'brown' $'fox' $'jumg.'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'commas!!umg.cheangeg,' $'commas!!umg.cheangeg'
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'taHelloH,iMultireaddHi,' $'taHelloH' $'iMultireaddHi'
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'youlniniie!?o?   A  random    string    with      no    commwords,as     or   spaces' $'youlniniie!?o?' $'A' $'random' $'string' $'with' $'no' $'commwords' $'as' $'or' $'spaces'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'John.inor' $'John.inor'
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'oyo' $'oyo'
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'The quick brown fox jumps over the lazyy dog.' $'The' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazyy' $'dog.'
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'TheHi, my    name   is John. How     are    y ou?    quick brown fox jumpwiorths over tareaddHi, my    nam e   is J you?   ing' $'TheHi' $'my' $'name' $'is' $'John.' $'How' $'are' $'y' $'ou?' $'quick' $'brown' $'fox' $'jumpwiorths' $'over' $'tareaddHi' $'my' $'nam' $'e' $'is' $'J' $'you?' $'ing'
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'ThTHelo,e' $'ThTHelo' $'e'
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'The quick brown fox jAmazing, how a sentence can change, meaning just by, adding or removing, commasAmazing, how a sThe,quick,brown,foxdogwords,ngee,g.er,the,lazy,dog.entence can change, meaning just by, addingThe quick browner th e ulazy dochangmas!!umg .cheangeg,' $'The' $'quick' $'brown' $'fox' $'jAmazing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'just' $'by' $'adding' $'or' $'removing' $'commasAmazing' $'how' $'a' $'sThe' $'quick' $'brown' $'foxdogwords' $'ngee' $'g.er' $'the' $'lazy' $'dog.entence' $'can' $'change' $'meaning' $'just' $'by' $'addingThe' $'quick' $'browner' $'th' $'e' $'ulazy' $'dochangmas!!umg' $'.cheangeg'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $'The qmpwiorths ovchange,withs,ngee,g.' $'The' $'qmpwiorths' $'ovchange' $'withs' $'ngee' $'g.'
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'oyoo' $'oyoo'
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'Hi,rd!' $'Hi' $'rd!'
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'Two spaces after,  one space before  , andspFLoaostacesNDWUyMDDWJArspeaces in between' $'Two' $'spaces' $'after' $'one' $'space' $'before' $'andspFLoaostacesNDWUyMDDWJArspeaces' $'in' $'between'
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'The quick b rown fox jumps over the lazy dmases' $'The' $'quick' $'b' $'rown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dmases'
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'yldadzydog.jumpslydoJowthhnu,' $'yldadzydog.jumpslydoJowthhnu'
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'spaesth' $'spaesth'
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'The qmpwiorths ovchange,withs,ngee,g.Hi,rd!' $'The' $'qmpwiorths' $'ovchange' $'withs' $'ngee' $'g.Hi' $'rd!'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'cThe quick browner th e lazy dochangee,g.omjumThe qu ick b rown fox jumps over the lazy dog.commasespzzsmas' $'cThe' $'quick' $'browner' $'th' $'e' $'lazy' $'dochangee' $'g.omjumThe' $'qu' $'ick' $'b' $'rown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.commasespzzsmas'
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'HigarBBThe qmpwiorths over tarelazy dog.changee,g.e,rtld!' $'HigarBBThe' $'qmpwiorths' $'over' $'tarelazy' $'dog.changee' $'g.e' $'rtld!'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'adnd' $'adnd'
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'jarBBTheuust' $'jarBBTheuust'
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'jummps' $'jummps'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'F,n' $'F' $'n'
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'dog.commaTheHi, my    name   is John. How     are    yo  s A  random    string    with      no    commas    r or   spacesu?    quick brown fox jumpwiorths over tsases' $'dog.commaTheHi' $'my' $'name' $'is' $'John.' $'How' $'are' $'yo' $'s' $'A' $'random' $'string' $'with' $'no' $'commas' $'r' $'or' $'spacesu?' $'quick' $'brown' $'fox' $'jumpwiorths' $'over' $'tsases'
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'dog.cogmmases' $'dog.cogmmases'
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'   A  random    string    wiorth  ThTHespacesNDWUyMDDWJAspacesNDWUyMDDWJArrlo,e comma!  no   c ommas browner    or   spaces' $'A' $'random' $'string' $'wiorth' $'ThTHespacesNDWUyMDDWJAspacesNDWUyMDDWJArrlo' $'e' $'comma!' $'no' $'c' $'ommas' $'browner' $'or' $'spaces'
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'linee!' $'linee!'
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'Hicommases,' $'Hicommases'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'nTLxTIkG' $'nTLxTIkG'
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'cTehe quick browner th e lazy dochangee,g.ommas' $'cTehe' $'quick' $'browner' $'th' $'e' $'lazy' $'dochangee' $'g.ommas'
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'dog.commaTheHi, my    name   is John. How     are    yo  s A  random    string  ThTHuick brown fox jumpwiorths over tsases' $'dog.commaTheHi' $'my' $'name' $'is' $'John.' $'How' $'are' $'yo' $'s' $'A' $'random' $'string' $'ThTHuick' $'brown' $'fox' $'jumpwiorths' $'over' $'tsases'
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'TheHi, my    name   is John. How     are    you?    quick brown fox jumpwiortyhs over tarelazy dog.' $'TheHi' $'my' $'name' $'is' $'John.' $'How' $'are' $'you?' $'quick' $'brown' $'fox' $'jumpwiortyhs' $'over' $'tarelazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'cnamehangrandome,' $'cnamehangrandome'
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'cThe quick browner th e lazy docahangee,g.omjumThe qu ick b rown fox jumps over the lazy dog.commasespzzsmas' $'cThe' $'quick' $'browner' $'th' $'e' $'lazy' $'docahangee' $'g.omjumThe' $'qu' $'ick' $'b' $'rown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.commasespzzsmas'
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'ce' $'ce'
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'sa' $'sa'
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'oo' $'oo'
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'MAmazing, how a sentencse can change, meaningb just by, addin!ulunti' $'MAmazing' $'how' $'a' $'sentencse' $'can' $'change' $'meaningb' $'just' $'by' $'addin!ulunti'
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'TheHi, my    name   is John. How     are    aryou?    quick brown fox jumpwiortyhs over tarelazy dog.' $'TheHi' $'my' $'name' $'is' $'John.' $'How' $'are' $'aryou?' $'quick' $'brown' $'fox' $'jumpwiortyhs' $'over' $'tarelazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'ddHi,' $'ddHi'
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'   A  random    string    with      no    commwords,as The quick browneer th e lazy dochangee,g.    The qmpwiorths over tarelazy dog.changee,g.or   spaces' $'A' $'random' $'string' $'with' $'no' $'commwords' $'as' $'The' $'quick' $'browneer' $'th' $'e' $'lazy' $'dochangee' $'g.' $'The' $'qmpwiorths' $'over' $'tarelazy' $'dog.changee' $'g.or' $'spaces'
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'dog.commaTheHi, my    name   is John. xHow     are    yo  s A  random    string    with      no    commas    r or   spacesu?    quick brown fox jumpwiorths over tsases' $'dog.commaTheHi' $'my' $'name' $'is' $'John.' $'xHow' $'are' $'yo' $'s' $'A' $'random' $'string' $'with' $'no' $'commas' $'r' $'or' $'spacesu?' $'quick' $'brown' $'fox' $'jumpwiorths' $'over' $'tsases'
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'spacesNDWUWyMDDWJAspacesNDWUyMDDWJArr' $'spacesNDWUWyMDDWJAspacesNDWUyMDDWJArr'
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'rddandom' $'rddandom'
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'lin' $'lin'
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'chspacesNDWUThe qmpwiorths over tarelazy dog.changee,g.yMDDWJArwngec,' $'chspacesNDWUThe' $'qmpwiorths' $'over' $'tarelazy' $'dog.changee' $'g.yMDDWJArwngec'
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'lazydog.' $'lazydog.'
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'ovchange,theer' $'ovchange' $'theer'
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'theick' $'theick'
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'The quick brown fox jumps over th e l dog.' $'The' $'quick' $'brown' $'fox' $'jumps' $'over' $'th' $'e' $'l' $'dog.'
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'b' $'b'
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'cheangMulti\nline!\nstring\nHello,i\nworld!\ne,' $'cheangMulti' $'line!' $'string' $'Hello' $'i' $'world!' $'e'
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'Hello,rds,ngee,g.' $'Hello' $'rds' $'ngee' $'g.'
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'saspa   A  random    string    wiorth     no    c ommas     or   spacesacedding' $'saspa' $'A' $'random' $'string' $'wiorth' $'no' $'c' $'ommas' $'or' $'spacesacedding'
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'JohThe,quick,brown,fox,jumps,over,the,tlazy,dog.' $'JohThe' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'tlazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $'uThe quick brown fox jumpzs over th e lHi, my    name   is   A  random    string    wiorth     no    commas     or   spaces John. How     are    you?   azy dog.jumps' $'uThe' $'quick' $'brown' $'fox' $'jumpzs' $'over' $'th' $'e' $'lHi' $'my' $'name' $'is' $'A' $'random' $'string' $'wiorth' $'no' $'commas' $'or' $'spaces' $'John.' $'How' $'are' $'you?' $'azy' $'dog.jumps'
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'The qmpwiorths over tarickelazy dog.changee,g.' $'The' $'qmpwiorths' $'over' $'tarickelazy' $'dog.changee' $'g.'
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $' AMulti\nline\nstTherHwords,r\n  ' $'AMulti' $'line' $'stTherHwords' $'r'
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'uThe quick brown fox jumpzs over th e lHi, my    name   is   A  random    string   Multi\nline\n\nstring\nHello,\nworld!\n wiorth     no    commas     or   spaces John. How     are    you?   azy dog.jumps' $'uThe' $'quick' $'brown' $'fox' $'jumpzs' $'over' $'th' $'e' $'lHi' $'my' $'name' $'is' $'A' $'random' $'string' $'Multi' $'line' $'string' $'Hello' $'world!' $'wiorth' $'no' $'commas' $'or' $'spaces' $'John.' $'How' $'are' $'you?' $'azy' $'dog.jumps'
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'iiiis' $'iiiis'
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'   A  randomstrHwords,    string    with      no    commas    r or   spaces' $'A' $'randomstrHwords' $'string' $'with' $'no' $'commas' $'r' $'or' $'spaces'
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'yo   A  randomas???' $'yo' $'A' $'randomas???'
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'spsacesTheHi, my    name   is John.The quick b rown fox quickjumps over the lazy dog.readding' $'spsacesTheHi' $'my' $'name' $'is' $'John.The' $'quick' $'b' $'rown' $'fox' $'quickjumps' $'over' $'the' $'lazy' $'dog.readding'
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'commas???lnine!' $'commas???lnine!'
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'dog.' $'dog.'
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'The quick brown fox jueBThTHello,emps over change,the lazydog.' $'The' $'quick' $'brown' $'fox' $'jueBThTHello' $'emps' $'over' $'change' $'the' $'lazydog.'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'spa' $'spa'
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'dog.commaTheHi, my    name   is John. How  Two spaces after,  one space before  , and no spaces in between   are    yo   A  random    string    with      no    commas    r or   spacesu?    quick brown fox jumpwiorths over tsarelazy dog.ses' $'dog.commaTheHi' $'my' $'name' $'is' $'John.' $'How' $'Two' $'spaces' $'after' $'one' $'space' $'before' $'and' $'no' $'spaces' $'in' $'between' $'are' $'yo' $'A' $'random' $'string' $'with' $'no' $'commas' $'r' $'or' $'spacesu?' $'quick' $'brown' $'fox' $'jumpwiorths' $'over' $'tsarelazy' $'dog.ses'
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'yMulti' $'yMulti'
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'ingsNWUyMDWJAr' $'ingsNWUyMDWJAr'
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'The quick brown fox jumps over tarelazy doTwo spaces aaf,ter,  one space before  , and no speaces in betweeng.' $'The' $'quick' $'brown' $'fox' $'jumps' $'over' $'tarelazy' $'doTwo' $'spaces' $'aaf' $'ter' $'one' $'space' $'before' $'and' $'no' $'speaces' $'in' $'betweeng.'
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'omas' $'omas'
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'uHjumThe' $'uHjumThe'
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'aaf,ter,' $'aaf' $'ter'
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'jusAmazing, how a sentence can cnamehange, meaning ovMultierjust by, adding or removing, commas!tquickxtUth' $'jusAmazing' $'how' $'a' $'sentence' $'can' $'cnamehange' $'meaning' $'ovMultierjust' $'by' $'adding' $'or' $'removing' $'commas!tquickxtUth'
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $',T' $'T'
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'rom' $'rom'
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'dog.changee,g.yMDDWJAr' $'dog.changee' $'g.yMDDWJAr'
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'ldog.changee,g.yMDDWJArwngec,zydog.' $'ldog.changee' $'g.yMDDWJArwngec' $'zydog.'
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'The quick brown fox jAmazing, how a sentence can change, meaning just by, adding or removing, commatTwosAmazing, how a sThe,quick,brown,foxdogwords,ngee,g.er,the,lazy,dog.entence can change, meaning just by, addingThe quick browner th e ulazy dochangm!!umg .cheangeg,' $'The' $'quick' $'brown' $'fox' $'jAmazing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'just' $'by' $'adding' $'or' $'removing' $'commatTwosAmazing' $'how' $'a' $'sThe' $'quick' $'brown' $'foxdogwords' $'ngee' $'g.er' $'the' $'lazy' $'dog.entence' $'can' $'change' $'meaning' $'just' $'by' $'addingThe' $'quick' $'browner' $'th' $'e' $'ulazy' $'dochangm!!umg' $'.cheangeg'
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'yMulti\nline!\nstring\nHecThe quick browner th e lazy docahangee,g.omjumThe qu ick b rown fox jumps over the lazy dog.commasespzzsmasloyolo,i\nworld!\n?' $'yMulti' $'line!' $'string' $'HecThe' $'quick' $'browner' $'th' $'e' $'lazy' $'docahangee' $'g.omjumThe' $'qu' $'ick' $'b' $'rown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.commasespzzsmasloyolo' $'i' $'world!' $'?'
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'lazy' $'lazy'
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'Multi\nline\nstTheerHwords,r\n' $'Multi' $'line' $'stTheerHwords' $'r'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'Amazing, how a sentence can change, meaning ovMultspeacesierjust by, adding or removing, commas!' $'Amazing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'ovMultspeacesierjust' $'by' $'adding' $'or' $'removing' $'commas!'
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'yMulti\nline!\nstring\nHello,i\nworl!\n?' $'yMulti' $'line!' $'string' $'Hello' $'i' $'worl!' $'?'
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'F,' $'F'
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'dog.commaTheHi, my    name   is John. How     are    yo   A  random    string    withrown      fno    comma  quick brs' $'dog.commaTheHi' $'my' $'name' $'is' $'John.' $'How' $'are' $'yo' $'A' $'random' $'string' $'withrown' $'fno' $'comma' $'quick' $'brs'
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'TheHi, my    name   is John. How     are    you?    quick brown fox jumpwiorths ov er tareaddHi, my  jusAmazing,  nam e   is J you?   ing' $'TheHi' $'my' $'name' $'is' $'John.' $'How' $'are' $'you?' $'quick' $'brown' $'fox' $'jumpwiorths' $'ov' $'er' $'tareaddHi' $'my' $'jusAmazing' $'nam' $'e' $'is' $'J' $'you?' $'ing'
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'The quick  b rown fox jumps over the lazy dog.' $'The' $'quick' $'b' $'rown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'eBThTHelleo,e' $'eBThTHelleo' $'e'
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'cTehe' $'cTehe'
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'Ammazing, how a sentence can changee, meaning just by, adding or removing, commas!' $'Ammazing' $'how' $'a' $'sentence' $'can' $'changee' $'meaning' $'just' $'by' $'adding' $'or' $'removing' $'commas!'
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'h' $'h'
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'chspacesNDWUThe qmpwiorths over tarelazy dog.changee,g.yMtDDWJArwngec,' $'chspacesNDWUThe' $'qmpwiorths' $'over' $'tarelazy' $'dog.changee' $'g.yMtDDWJArwngec'
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $'jumpwiortyhs' $'jumpwiortyhs'
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'Hi, my    nameonon   is J you?   ' $'Hi' $'my' $'nameonon' $'is' $'J' $'you?'
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'Two spaces after,  one spaces beforfe  , and no saces in beMulti\nline\nstring\nHwords,\ntween' $'Two' $'spaces' $'after' $'one' $'spaces' $'beforfe' $'and' $'no' $'saces' $'in' $'beMulti' $'line' $'string' $'Hwords' $'tween'
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $'ohvchange,tMulti\nlinjumpzs\nworld!\nheer' $'ohvchange' $'tMulti' $'linjumpzs' $'world!' $'heer'
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'eBtarickelazy' $'eBtarickelazy'
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $'yldadzydog.jumpslydoJowithhnn,' $'yldadzydog.jumpslydoJowithhnn'
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $'hth' $'hth'
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'The qmpwiortths ovchange,withs,TwoBngee,g.Hi,rd!' $'The' $'qmpwiortths' $'ovchange' $'withs' $'TwoBngee' $'g.Hi' $'rd!'
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'Hicommases, my    namem   is are    you?   ' $'Hicommases' $'my' $'namem' $'is' $'are' $'you?'
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'uThe quick brown fox jumpzs over th e lHi, my    namer   is   A  random    string    witTwo spaces ohn. How     are    you?   azy dog.jumps' $'uThe' $'quick' $'brown' $'fox' $'jumpzs' $'over' $'th' $'e' $'lHi' $'my' $'namer' $'is' $'A' $'random' $'string' $'witTwo' $'spaces' $'ohn.' $'How' $'are' $'you?' $'azy' $'dog.jumps'
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'cThe q,uick browner th e lazy dochangee,g.omm,as' $'cThe' $'q' $'uick' $'browner' $'th' $'e' $'lazy' $'dochangee' $'g.omm' $'as'
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $'comminors???' $'comminors???'
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $'dog.changee,youlniniie!?o?g.yMDDWJAr' $'dog.changee' $'youlniniie!?o?g.yMDDWJAr'
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'Multi\nline\nstrin   A  random    string    th     no    commas     or   spacesthg\nHi,rtld!\nH' $'Multi' $'line' $'strin' $'A' $'random' $'string' $'th' $'no' $'commas' $'or' $'spacesthg' $'Hi' $'rtld!' $'H'
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'Multi\nline\nstring\nHello,qmpwiorths\nworld!\n' $'Multi' $'line' $'string' $'Hello' $'qmpwiorths' $'world!'
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'browsl' $'browsl'
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'   A  random    string    wiorth  ThTHelo,e comma!  no   c oarBBThe qmpwiorths over tarelazy dog.changee,g.emmas browner    or   spaces' $'A' $'random' $'string' $'wiorth' $'ThTHelo' $'e' $'comma!' $'no' $'c' $'oarBBThe' $'qmpwiorths' $'over' $'tarelazy' $'dog.changee' $'g.emmas' $'browner' $'or' $'spaces'
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $'comminmors???' $'comminmors???'
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'F,,n' $'F' $'n'
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'yyQwaoYdS' $'yyQwaoYdS'
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'you?y?' $'you?y?'
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'browner' $'browner'
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'kquickcommas???lniniie!' $'kquickcommas???lniniie!'
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'   A  rand om   i string    with      no   commas     or with' $'A' $'rand' $'om' $'i' $'string' $'with' $'no' $'commas' $'or' $'with'
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'shbeMulti?wu?' $'shbeMulti?wu?'
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'brli A  neen' $'brli' $'A' $'neen'
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'spacesNDWUThe' $'spacesNDWUThe'
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'HelllroThe quickx brown fox jumps over tarelazy tarelazydog.' $'HelllroThe' $'quickx' $'brown' $'fox' $'jumps' $'over' $'tarelazy' $'tarelazydog.'
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'ThTH   A  random     string    with      no    commas     or   spacesello,e' $'ThTH' $'A' $'random' $'string' $'with' $'no' $'commas' $'or' $'spacesello' $'e'
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'spacesThe quick browneeWr Uth e lazy dochangee,g.NWUyMDDWJArdog.H' $'spacesThe' $'quick' $'browneeWr' $'Uth' $'e' $'lazy' $'dochangee' $'g.NWUyMDDWJArdog.H'
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'ntesn' $'ntesn'
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'saddiang' $'saddiang'
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'BBThe' $'BBThe'
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'HecThe' $'HecThe'
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'nam' $'nam'
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'cMulti\nline\nstTherHwords,r\nommas!' $'cMulti' $'line' $'stTherHwords' $'r' $'ommas!'
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'noiin' $'noiin'
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'eBThTHelloh,e' $'eBThTHelloh' $'e'
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'The quick brown fox jumpsThe quick browspacesNWUyMDDWJArn fox jumps over th e lazy dog. over the lazy dog.' $'The' $'quick' $'brown' $'fox' $'jumpsThe' $'quick' $'browspacesNWUyMDDWJArn' $'fox' $'jumps' $'over' $'th' $'e' $'lazy' $'dog.' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'randomas???' $'randomas???'
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $'thebrliick' $'thebrliick'
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'cnamehangeThe quick brown fox jumps over change,the lazydog.,' $'cnamehangeThe' $'quick' $'brown' $'fox' $'jumps' $'over' $'change' $'the' $'lazydog.'
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'Homicommase s, my    name   is are    youbetween?   ' $'Homicommase' $'s' $'my' $'name' $'is' $'are' $'youbetween?'
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'The,ThisStringHasNNoSpaces,,,,,No words, here,,,,,, quick .cheangeg,brown fox jumps over th e l dog.' $'The' $'ThisStringHasNNoSpaces' $'No' $'words' $'here' $'quick' $'.cheangeg' $'brown' $'fox' $'jumps' $'over' $'th' $'e' $'l' $'dog.'
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'eHi, my   i namck,brown,fox,jumps,over,the,lazy,dog. you?   zy' $'eHi' $'my' $'i' $'namck' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.' $'you?' $'zy'
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'removing,' $'removing'
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'Raav' $'Raav'
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'ThTTHelo,e' $'ThTTHelo' $'e'
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'namem' $'namem'
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'sbetwecTeheen' $'sbetwecTeheen'
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'heer' $'heer'
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'ujummThe qfuick brown fox jumg.ps' $'ujummThe' $'qfuick' $'brown' $'fox' $'jumg.ps'
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'ck browner th e lazy dochangee,g.ommas' $'ck' $'browner' $'th' $'e' $'lazy' $'dochangee' $'g.ommas'
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'zy' $'zy'
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $'The quick bsrowspacesNWUyMDDWJArn fox jumps over th e lazy dog.' $'The' $'quick' $'bsrowspacesNWUyMDDWJArn' $'fox' $'jumps' $'over' $'th' $'e' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'cnaranddocPresident,mehange,' $'cnaranddocPresident' $'mehange'
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'upjumps' $'upjumps'
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'cThe quick browniiiser th you?uangee,g.ommas' $'cThe' $'quick' $'browniiiser' $'th' $'you?uangee' $'g.ommas'
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'ing' $'ing'
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'bbrlJohn.binee' $'bbrlJohn.binee'
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'hnoiin' $'hnoiin'
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'   A  random    string    with      no    commwords,asver tarelazy dog.changee,g.or   spaces' $'A' $'random' $'string' $'with' $'no' $'commwords' $'asver' $'tarelazy' $'dog.changee' $'g.or' $'spaces'
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'cnamcehange,' $'cnamcehange'
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $',,,,,,N,o' $'N' $'o'
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'The quick browne fox jumps over tarelazy doTwo spaces aaf,ter,  one space before  , and no speaces in betweeng.' $'The' $'quick' $'browne' $'fox' $'jumps' $'over' $'tarelazy' $'doTwo' $'spaces' $'aaf' $'ter' $'one' $'space' $'before' $'and' $'no' $'speaces' $'in' $'betweeng.'
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'!s!s!' $'!s!s!'
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'ss' $'ss'
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'Multi\nline\nstrbrowslin   A jumpwiordog.ths random    string    wiorth     no    commas     or   spacesthg\nHig,rtld!\nH' $'Multi' $'line' $'strbrowslin' $'A' $'jumpwiordog.ths' $'random' $'string' $'wiorth' $'no' $'commas' $'or' $'spacesthg' $'Hig' $'rtld!' $'H'
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 $'betweeng.' $'betweeng.'
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 $'brThe quick b rown fox jumps over the lazy dog.n' $'brThe' $'quick' $'b' $'rown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.n'
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'seHelllThe quick browner th e lazy do changee,g.oThe' $'seHelllThe' $'quick' $'browner' $'th' $'e' $'lazy' $'do' $'changee' $'g.oThe'
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'sbbetwecTeheen' $'sbbetwecTeheen'
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 $'randomstrHwords,' $'randomstrHwords'
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 $'Hi, my    name  you?   ' $'Hi' $'my' $'name' $'you?'
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'ladzydoga.' $'ladzydoga.'
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 $'ovchange,withs,ngee,g.Hi,rd!' $'ovchange' $'withs' $'ngee' $'g.Hi' $'rd!'
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'jumpwiorF,ntyhs' $'jumpwiorF' $'ntyhs'
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 $'iiicommas!ulutiis' $'iiicommas!ulutiis'
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 $'BrH    A  rand om    string    with      no   her,e,,,,,, commas     or withicommases, my    name   is John. How  spaace   are    you?u   spaacea' $'BrH' $'A' $'rand' $'om' $'string' $'with' $'no' $'her' $'e' $'commas' $'or' $'withicommases' $'my' $'name' $'is' $'John.' $'How' $'spaace' $'are' $'you?u' $'spaacea'
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'sshoHhew?' $'sshoHhew?'
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'oom' $'oom'
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $'dstTherHwords,r' $'dstTherHwords' $'r'
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 $'cheangge,' $'cheangge'
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'The quick brown fox jAmazing, how a sentence can change, meaning just by, adding or removing, commasAmazing, how a sThe,quick,brown,foxdogwords,ngee,g.er,the,lazy,dog.entecThe quick browner th e lazy dochangee,g.omm,asaning just by, addingThe quick browner th e ulazy dochangmas!!umg .cheangeg,' $'The' $'quick' $'brown' $'fox' $'jAmazing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'just' $'by' $'adding' $'or' $'removing' $'commasAmazing' $'how' $'a' $'sThe' $'quick' $'brown' $'foxdogwords' $'ngee' $'g.er' $'the' $'lazy' $'dog.entecThe' $'quick' $'browner' $'th' $'e' $'lazy' $'dochangee' $'g.omm' $'asaning' $'just' $'by' $'addingThe' $'quick' $'browner' $'th' $'e' $'ulazy' $'dochangmas!!umg' $'.cheangeg'
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'The qmpwioBBrths over tarelazy dog.changee,g.' $'The' $'qmpwioBBrths' $'over' $'tarelazy' $'dog.changee' $'g.'
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'d   A  random    string    wiorth     no    c ommas     or   spacesV' $'d' $'A' $'random' $'string' $'wiorth' $'no' $'c' $'ommas' $'or' $'spacesV'
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'cant' $'cant'
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'jommas!umg.' $'jommas!umg.'
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'Hi,my,name,is,John' $'Hi' $'my' $'name' $'is' $'John'
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'Hi,my,name,is,John,' $'Hi' $'my' $'name' $'is' $'John'
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $',    , , , ,    ,'
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'1,2,3,4,5,6' $'1' $'2' $'3' $'4' $'5' $'6'
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 $'Hi!My,Name     is John' $'Hi!My' $'Name' $'is' $'John'
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 $'Two spaces after,  one space before  , and no spaces in betwstringeen' $'Two' $'spaces' $'after' $'one' $'space' $'before' $'and' $'no' $'spaces' $'in' $'betwstringeen'
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $'   A  srandom    string    with     no    commaAs     or   spaces' $'A' $'srandom' $'string' $'with' $'no' $'commaAs' $'or' $'spaces'
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $'The,quick,rbrown,fox,jumps,over,the,lazy,dog.' $'The' $'quick' $'rbrown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 $'President, John, F, KennedyThe,quick,brown,fox,jumps,over,the,lazy,dog.' $'President' $'John' $'F' $'KennedyThe' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'Hi, my    naF,me   is John. How     are    you?   ' $'Hi' $'my' $'naF' $'me' $'is' $'John.' $'How' $'are' $'you?'
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $'President, John, F, KennedyThe,quick,brown,fox,jumps,over,Hi, my    name   is John. How     ar e    you?   the,lazy,dog.' $'President' $'John' $'F' $'KennedyThe' $'quick' $'brown' $'fox' $'jumps' $'over' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'ar' $'e' $'you?' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 $'my' $'my'
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'Hi, my    name   is John. How     are    ychange,ou?   ' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'are' $'ychange' $'ou?'
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 $'President, John, F, KennedyThe,orquick,brown,fox,jumps,over,the,lazy,dog.' $'President' $'John' $'F' $'KennedyThe' $'orquick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'Ama zing, how a sentence can change, meaning just by, adding or removing, commas!' $'Ama' $'zing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'just' $'by' $'adding' $'or' $'removing' $'commas!'
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $'srandom' $'srandom'
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'Thbetweene,quick,brown,fox,jumps,over,the,lazy,dog.' $'Thbetweene' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 $'Kennedy' $'Kennedy'
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'beThe,quick,rbrown,fox,jumps,over,the,lazy,dog.fore' $'beThe' $'quick' $'rbrown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.fore'
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'icommaAs' $'icommaAs'
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 $'beThe,quick,rbrown,fox,jumps,over,the,lazy,do,g.fore' $'beThe' $'quick' $'rbrown' $'fox' $'jumps' $'over' $'the' $'lazy' $'do' $'g.fore'
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 $'Two spaces atfter,  one space before  , and no spaces in betwstringeen' $'Two' $'spaces' $'atfter' $'one' $'space' $'before' $'and' $'no' $'spaces' $'in' $'betwstringeen'
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 $'jHello,ust' $'jHello' $'ust'
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $'Hi, my    naF,me   is Johow     areover    you?   ' $'Hi' $'my' $'naF' $'me' $'is' $'Johow' $'areover' $'you?'
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'zing,' $'zing'
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'beThe' $'beThe'
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $'dsrandom' $'dsrandom'
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 $'comMubeThe,quick,rbrown,fox,jumps,over,the,lazy,do,g.foreltimaAs' $'comMubeThe' $'quick' $'rbrown' $'fox' $'jumps' $'over' $'the' $'lazy' $'do' $'g.foreltimaAs'
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 $'sMulti\nline\nstring\nHello,\nworld!\npaceno' $'sMulti' $'line' $'string' $'Hello' $'world!' $'paceno'
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 $'Twrandomo spaces after,  one space before  , aTwond no spaces in between' $'Twrandomo' $'spaces' $'after' $'one' $'space' $'before' $'aTwond' $'no' $'spaces' $'in' $'between'
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $'Hi,  my    name   is John. How     are    ychange,ou? aTwond' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'are' $'ychange' $'ou?' $'aTwond'
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'EeJKnUSVXF' $'EeJKnUSVXF'
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 $'qk' $'qk'
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'world!' $'world!'
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 $'President, John, F, K,ennedyThe,quicjumpsk,brown,fox,jumps,over,Hi, my    name   is John. How     ar e    you?   the,lazy,dog.' $'President' $'John' $'F' $'K' $'ennedyThe' $'quicjumpsk' $'brown' $'fox' $'jumps' $'over' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'ar' $'e' $'you?' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 $'y' $'y'
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'   A  srandom    string    with     no    commaAs     ort   spaces' $'A' $'srandom' $'string' $'with' $'no' $'commaAs' $'ort' $'spaces'
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $'world!!' $'world!!'
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 $'ychange,ou?' $'ychange' $'ou?'
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 $'Amazing, how a sentence ianing just jHello,ustby, adding or removing, commas!' $'Amazing' $'how' $'a' $'sentence' $'ianing' $'just' $'jHello' $'ustby' $'adding' $'or' $'removing' $'commas!'
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 $'moving,' $'moving'
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'   A  srandom     string    with     no    commaAs     ort   spaces' $'A' $'srandom' $'string' $'with' $'no' $'commaAs' $'ort' $'spaces'
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'ychange,Hi, my    name   is John. How     are    ychange,ou?   ou?' $'ychange' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'are' $'ychange' $'ou?' $'ou?'
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $'BCKkvp' $'BCKkvp'
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'azing,re' $'azing' $'re'
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'eKenney' $'eKenney'
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 $'Hi,  my    name   is oJohn. How     are    ychange,ou? aTwond' $'Hi' $'my' $'name' $'is' $'oJohn.' $'How' $'are' $'ychange' $'ou?' $'aTwond'
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'Hi,  my    name   is John. How     are    ychaKennedyThe,quick,brown,fox,jumps,over,Hi,nge,ou? aTwond' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'are' $'ychaKennedyThe' $'quick' $'brown' $'fox' $'jumps' $'over' $'Hi' $'nge' $'ou?' $'aTwond'
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 $'cosmmasychancge,ou?!' $'cosmmasychancge' $'ou?!'
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 $'lazyThe,quick,rbrown,fox,jumps,over,the,lazy,dog.' $'lazyThe' $'quick' $'rbrown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'beforsMultiethe,lazy,dog.' $'beforsMultiethe' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 $'Two spTwrandomoaces atfter,  one space before  , and no spaces in betwstringeen' $'Two' $'spTwrandomoaces' $'atfter' $'one' $'space' $'before' $'and' $'no' $'spaces' $'in' $'betwstringeen'
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 $'sMulti\nline\nsaddingtring\nHello,\nworld!\npaceno' $'sMulti' $'line' $'saddingtring' $'Hello' $'world!' $'paceno'
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 $'lazAmazing, how a sentence can change, meaning just by, adding or removing, commas!y' $'lazAmazing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'just' $'by' $'adding' $'or' $'removing' $'commas!y'
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 $'beTh' $'beTh'
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 $'ychange,Hi, my    name   is John. How     are    ychang e,ou?   ou?' $'ychange' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'are' $'ychang' $'e' $'ou?' $'ou?'
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 $'How' $'How'
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 $'HoJohn,w' $'HoJohn' $'w'
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 $'comm' $'comm'
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 $'leine' $'leine'
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 $'Tjumps,over,the,lazy,dog.' $'Tjumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 $'spTwrandomoaces' $'spTwrandomoaces'
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 $'lei' $'lei'
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 $'commma!' $'commma!'
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 $'ychaKennedyThe,quick,brown,fox,jumps,over,Hi,nge,ou?' $'ychaKennedyThe' $'quick' $'brown' $'fox' $'jumps' $'over' $'Hi' $'nge' $'ou?'
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 $'boeThe,quick,rbrown,fox,jumps,over,the,lazy,dog.fore' $'boeThe' $'quick' $'rbrown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.fore'
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 $'aftThe,quick,brown,fox,jumps,over,the,lazy,dog.er,' $'aftThe' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.er'
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 $'   A  srandom     string    with     no    comJohn.maAs     ort   spaces' $'A' $'srandom' $'string' $'with' $'no' $'comJohn.maAs' $'ort' $'spaces'
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 $'Hi, my    naF,me   is Johow     areover    you?   ello,ust' $'Hi' $'my' $'naF' $'me' $'is' $'Johow' $'areover' $'you?' $'ello' $'ust'
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 $'HoJohn' $'HoJohn'
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 $'   A  sranadom    string    with     no    dcommaAs     or   spaces' $'A' $'sranadom' $'string' $'with' $'no' $'dcommaAs' $'or' $'spaces'
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 $'lazAmazing,' $'lazAmazing'
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 $'ychaKennedyThe,quick,brown,fox,jumps,ovesMulti\nline\nsaddingtring\nHello,\nworld!\npacenor,Hi,nge,ou?' $'ychaKennedyThe' $'quick' $'brown' $'fox' $'jumps' $'ovesMulti' $'line' $'saddingtring' $'Hello' $'world!' $'pacenor' $'Hi' $'nge' $'ou?'
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 $'atfter,' $'atfter'
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 $'President, John, F, KennedyThnamee,quick,brown,fox,jumps,over,the,lazy,dog.' $'President' $'John' $'F' $'KennedyThnamee' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 $'yXdEXoUU' $'yXdEXoUU'
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 $'EeJKnUSVF' $'EeJKnUSVF'
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 $'Hi,  my    name   is John. How     are    ycPresident, John, F, Kennedyhange,ou? aTwond' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'are' $'ycPresident' $'John' $'F' $'Kennedyhange' $'ou?' $'aTwond'
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 $'BCKkvqkp' $'BCKkvqkp'
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 $'BC   A  srandom     string    with     no    commaAs     ort   spaceskvp' $'BC' $'A' $'srandom' $'string' $'with' $'no' $'commaAs' $'ort' $'spaceskvp'
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 $'yu?' $'yu?'
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 $'The,quick,rbrown,fox,jumps,over,tog.' $'The' $'quick' $'rbrown' $'fox' $'jumps' $'over' $'tog.'
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 $'cosmmasychamnce,ou?!' $'cosmmasychamnce' $'ou?!'
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 $'Pre, F, K,ennedyThe,quicjumpsk,brown,fox,jumps,over,Hi, my    name   is John. How     ar e    you?   the,lazy,dog.' $'Pre' $'F' $'K' $'ennedyThe' $'quicjumpsk' $'brown' $'fox' $'jumps' $'over' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'ar' $'e' $'you?' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 $'Two spTwrandomoaces atfter,  one space before  , and no spaces in betwstri ngeen' $'Two' $'spTwrandomoaces' $'atfter' $'one' $'space' $'before' $'and' $'no' $'spaces' $'in' $'betwstri' $'ngeen'
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 $'ychange,Hi, my     name   is John. How     are    ychange,ou?   ou?' $'ychange' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'are' $'ychange' $'ou?' $'ou?'
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 $'Hi, my    naF,me   is Jomhow     areover    you?   ello,ust' $'Hi' $'my' $'naF' $'me' $'is' $'Jomhow' $'areover' $'you?' $'ello' $'ust'
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 $'KennedyThe,orquick,brown,fox,jumps,over,the,lazy,dog.' $'KennedyThe' $'orquick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 $'adJohowding' $'adJohowding'
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 $'Twrandomo spaces after,  one space before  , aTwond no spaceHi,  my    name   is John. How     are    ychange,ou? aTwonds in between' $'Twrandomo' $'spaces' $'after' $'one' $'space' $'before' $'aTwond' $'no' $'spaceHi' $'my' $'name' $'is' $'John.' $'How' $'are' $'ychange' $'ou?' $'aTwonds' $'in' $'between'
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 $'hinow' $'hinow'
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 $'The quick brown fox jukmps over the lazy dog.' $'The' $'quick' $'brown' $'fox' $'jukmps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 $'spTwradomoaces' $'spTwradomoaces'
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 $'Hi,srandom my    name   is John. How  spaces   are    ychange,ou?   ' $'Hi' $'srandom' $'my' $'name' $'is' $'John.' $'How' $'spaces' $'are' $'ychange' $'ou?'
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 $'aftThe,quickThbetweene,quick,brown,fox,jumps,over,the,lazer,tthe,lazy,dog.er,' $'aftThe' $'quickThbetweene' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazer' $'tthe' $'lazy' $'dog.er'
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 $'quicck' $'quicck'
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 $'Pr, F, KennedyThe,orquick,brown,fox,jumps,over,the,lazy,dog.' $'Pr' $'F' $'KennedyThe' $'orquick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 $'aftThe,quickThbetweene,quick,brown,fox,jAma zing, how a sentence can change, meaning just by, adding or removing, commas!umps,over,the,lazer,tthe,lazy,dog.er,' $'aftThe' $'quickThbetweene' $'quick' $'brown' $'fox' $'jAma' $'zing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'just' $'by' $'adding' $'or' $'removing' $'commas!umps' $'over' $'the' $'lazer' $'tthe' $'lazy' $'dog.er'
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 $'lazAmazjing, how a sentence can change, meaning just by, adding or removing, commas!y' $'lazAmazjing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'just' $'by' $'adding' $'or' $'removing' $'commas!y'
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 $'atfterHi, my    name   is John. How     are    ychange,ou?   ,' $'atfterHi' $'my' $'name' $'is' $'John.' $'How' $'are' $'ychange' $'ou?'
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 $'dcommaAs' $'dcommaAs'
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 $'between' $'between'
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 $'jumpychange,Hi, my    name   is John. How     are    ychange,ou?   ou?s' $'jumpychange' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'are' $'ychange' $'ou?' $'ou?s'
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 $'Pre,' $'Pre'
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 $'Tjumps,over,thThe,quick,rbrown,fox,jumps,over,tog.e,lazy,dog.' $'Tjumps' $'over' $'thThe' $'quick' $'rbrown' $'fox' $'jumps' $'over' $'tog.e' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 $'EeJPre, F, K,ennedyThe,quicjumpsk,brown,fox,jumps,over,Hi, my    name   is John. How     ar e    you?   the,lazy,dog.KnUSVF' $'EeJPre' $'F' $'K' $'ennedyThe' $'quicjumpsk' $'brown' $'fox' $'jumps' $'over' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'ar' $'e' $'you?' $'the' $'lazy' $'dog.KnUSVF'
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 $'ycick,brown,fox,jcommas!umps,over,the,lazer,tthe,lazy,dog.er,umps,over,the,lazy,dog.world!\npacenor,Hi,nge,ou?' $'ycick' $'brown' $'fox' $'jcommas!umps' $'over' $'the' $'lazer' $'tthe' $'lazy' $'dog.er' $'umps' $'over' $'the' $'lazy' $'dog.world!' $'pacenor' $'Hi' $'nge' $'ou?'
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 $'over' $'over'
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 $'beThe,quick,rbrown,feox,jumps,over,the,lazy,dog.fomre' $'beThe' $'quick' $'rbrown' $'feox' $'jumps' $'over' $'the' $'lazy' $'dog.fomre'
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 $'spa,,e,,,,No word,s, here,,,,,,ces' $'spa' $'e' $'No' $'word' $'s' $'here' $'ces'
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 $'ychange,Hi, my space   name   is John. How     are    ychang e,ou?   ou?' $'ychange' $'Hi' $'my' $'space' $'name' $'is' $'John.' $'How' $'are' $'ychang' $'e' $'ou?' $'ou?'
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 $'after,BCKkvqkp' $'after' $'BCKkvqkp'
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 $'Multi' $'Multi'
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 $'jHello,usst' $'jHello' $'usst'
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 $'OPvfQ' $'OPvfQ'
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 $'a' $'a'
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 $'OPQvfQ' $'OPQvfQ'
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 $'   A  srandom      string    with     no    commaAs     ort   spaces' $'A' $'srandom' $'string' $'with' $'no' $'commaAs' $'ort' $'spaces'
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 $'ThisSaTwondstringHasNoSpaces' $'ThisSaTwondstringHasNoSpaces'
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 $'Tjumps,over,thThe,quick,rbrown,fox,jumps,over,tog.e,laz.' $'Tjumps' $'over' $'thThe' $'quick' $'rbrown' $'fox' $'jumps' $'over' $'tog.e' $'laz.'
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 $'qPresident, John, F, Kennedyuicck' $'qPresident' $'John' $'F' $'Kennedyuicck'
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 $'ort' $'ort'
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 $'onejHello,ust' $'onejHello' $'ust'
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 $'sPresident, John, F, Kennedyrandom' $'sPresident' $'John' $'F' $'Kennedyrandom'
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 $'ThisStringHasNocosmmasychancge,ou?!Spaces' $'ThisStringHasNocosmmasychancge' $'ou?!Spaces'
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 $'icommaAMultis' $'icommaAMultis'
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 $'Pe,' $'Pe'
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 $'The,quick,brown,fox,j,umps,over,the,lazy,dog.' $'The' $'quick' $'brown' $'fox' $'j' $'umps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 $'HoJohnyu?' $'HoJohnyu?'
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 $'spTwradomoaEeJPre,s' $'spTwradomoaEeJPre' $'s'
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 $'Keneello,ustdy' $'Keneello' $'ustdy'
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 $'   A  random    string    with     no    commas     o r   spaces' $'A' $'random' $'string' $'with' $'no' $'commas' $'o' $'r' $'spaces'
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 $'dcommaA' $'dcommaA'
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 $'adJohownding' $'adJohownding'
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 $'Hi,  my    name   is John. How     are    ychaKennedyThe,quick,brown,fox,jumps,over,Hi,nge,ou? aTwoHnd' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'are' $'ychaKennedyThe' $'quick' $'brown' $'fox' $'jumps' $'over' $'Hi' $'nge' $'ou?' $'aTwoHnd'
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 $'qquick' $'qquick'
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 $'Hi,  my    name   is John. HoHw     are  dsrandom  ychange,ou? aTwond' $'Hi' $'my' $'name' $'is' $'John.' $'HoHw' $'are' $'dsrandom' $'ychange' $'ou?' $'aTwond'
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 $'lazrandomy' $'lazrandomy'
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 $'jumpychange,Hi,' $'jumpychange' $'Hi'
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 $'KBCKkvqkp' $'KBCKkvqkp'
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 $'aTwoycick,brown,fox,jcommas!umps,over,the,lazer,tthe,lazy,dog.er,umps,over,the,lazy,dog.world!\npacenor,Hi,nge,ou?nds' $'aTwoycick' $'brown' $'fox' $'jcommas!umps' $'over' $'the' $'lazer' $'tthe' $'lazy' $'dog.er' $'umps' $'over' $'the' $'lazy' $'dog.world!' $'pacenor' $'Hi' $'nge' $'ou?nds'
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 $'K,ennedyThe,quicjumpsk,brown,fox,jumps,over,Hi,' $'K' $'ennedyThe' $'quicjumpsk' $'brown' $'fox' $'jumps' $'over' $'Hi'
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 $'yort?' $'yort?'
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 $'HoJomoving,hnyu?' $'HoJomoving' $'hnyu?'
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 $'adJohowdMulti\nline\nstring\nHello,\nworld!\ning' $'adJohowdMulti' $'line' $'string' $'Hello' $'world!' $'ing'
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 $'sPresident,' $'sPresident'
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 $'Two spTwrandomoaces atfter,  one space before  , and no spaces in betwstri ngeen   A  random    string    with     no    commas     or   spaces' $'Two' $'spTwrandomoaces' $'atfter' $'one' $'space' $'before' $'and' $'no' $'spaces' $'in' $'betwstri' $'ngeen' $'A' $'random' $'string' $'with' $'no' $'commas' $'or' $'spaces'
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 $'areover' $'areover'
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 $'movingover,' $'movingover'
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 $'ychaKennedyThe,quick,brown,fAmazing, how a sentence ianing just jHello,ustby, adding or removing, commas!ou?' $'ychaKennedyThe' $'quick' $'brown' $'fAmazing' $'how' $'a' $'sentence' $'ianing' $'just' $'jHello' $'ustby' $'adding' $'or' $'removing' $'commas!ou?'
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 $'ychange,Hi, my space   name   issMulti\nline\nstring\nHello,\nworld!\npaceno John. How     are    ychang e,ou?   ou?' $'ychange' $'Hi' $'my' $'space' $'name' $'issMulti' $'line' $'string' $'Hello' $'world!' $'paceno' $'John.' $'How' $'are' $'ychang' $'e' $'ou?' $'ou?'
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 $'beThe,quick,rbrown,feeox,jumps,over,the,lazy,dog.fomre' $'beThe' $'quick' $'rbrown' $'feeox' $'jumps' $'over' $'the' $'lazy' $'dog.fomre'
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 $'ou?' $'ou?'
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 $'The quick brown fox jukmps over the  lazy dog.' $'The' $'quick' $'brown' $'fox' $'jukmps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 $'Amazing, how a senteence can change, meaning just by, adding or removing, commas!' $'Amazing' $'how' $'a' $'senteence' $'can' $'change' $'meaning' $'just' $'by' $'adding' $'or' $'removing' $'commas!'
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 $'here,,,,,,' $'here'
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 $'m' $'m'
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 $'   A  random    string  n  with     no    commas     o r   spaces' $'A' $'random' $'string' $'n' $'with' $'no' $'commas' $'o' $'r' $'spaces'
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 $'The,quick,rbrown,fox,jumpsu,over,jumpychange,Hi, my    name   is John. How     are    ychange,ou?   ou?sg.' $'The' $'quick' $'rbrown' $'fox' $'jumpsu' $'over' $'jumpychange' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'are' $'ychange' $'ou?' $'ou?sg.'
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 $'ycPresident,' $'ycPresident'
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 $'ychang' $'ychang'
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 $'adJohoweding' $'adJohoweding'
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 $'spa,,e,,,,NolazrTwrandomoandomy' $'spa' $'e' $'NolazrTwrandomoandomy'
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 $'lazAmazing, how a sentence can change, meaning just by, addinge or removing, cogmmas!y' $'lazAmazing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'just' $'by' $'addinge' $'or' $'removing' $'cogmmas!y'
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 $'spTwradomoaEeJP,s' $'spTwradomoaEeJP' $'s'
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 $'oPe,?' $'oPe' $'?'
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 $'yuu?' $'yuu?'
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 $'ychaKennedyThJohn.e,quick,brown,fox,jumps,over,Hi,nge,ou?' $'ychaKennedyThJohn.e' $'quick' $'brown' $'fox' $'jumps' $'over' $'Hi' $'nge' $'ou?'
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 $'saddingtring' $'saddingtring'
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 $'Hi,  my    name   is John. How     are   d' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'are' $'d'
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 $'The,quick,rbrown,fox,jumps,over,the,lazy,dogou?.' $'The' $'quick' $'rbrown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dogou?.'
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 $'Hi, my    naF,me   is Jomhow      areover    you?   ello,ust' $'Hi' $'my' $'naF' $'me' $'is' $'Jomhow' $'areover' $'you?' $'ello' $'ust'
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 $'betwstringeen' $'betwstringeen'
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 $'qqck' $'qqck'
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 $'movingovrandomer,' $'movingovrandomer'
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 $'dsrand' $'dsrand'
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 $'d' $'d'
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 $'ju' $'ju'
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 $'Multi\nline\nstring\nHcosmmasychancge,ou?!ello,\nworld!\n' $'Multi' $'line' $'string' $'Hcosmmasychancge' $'ou?!ello' $'world!'
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 $'zin' $'zin'
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 $'spTwradomoBCKkvpaEeJPre,s' $'spTwradomoBCKkvpaEeJPre' $'s'
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 $'K,ennedyThe,quicjumpsk,brown,fox,jump,s,over,Hi,' $'K' $'ennedyThe' $'quicjumpsk' $'brown' $'fox' $'jump' $'s' $'over' $'Hi'
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 $'sMulti\nline\nsaddingtring\nHel' $'sMulti' $'line' $'saddingtring' $'Hel'
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 $'ychange,Hi, my    name  ThisSaTwondstringHasNoSpaces is John. How     are    ychang e,ou?   ou?' $'ychange' $'Hi' $'my' $'name' $'ThisSaTwondstringHasNoSpaces' $'is' $'John.' $'How' $'are' $'ychang' $'e' $'ou?' $'ou?'
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 $'Kennedyucck' $'Kennedyucck'
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 $'aftThe,quick,brown,fox,jumps,over,the,lazy,do,' $'aftThe' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'do'
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 $'ThisStringHasNocosmmasychjumpychange,Hi, my    name   is John. How     are    ySchange,ou?   ou?sancge,ou?!Spaces' $'ThisStringHasNocosmmasychjumpychange' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'are' $'ySchange' $'ou?' $'ou?sancge' $'ou?!Spaces'
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 $'Ama zing, how a sentence can meaningemoving, commas!' $'Ama' $'zing' $'how' $'a' $'sentence' $'can' $'meaningemoving' $'commas!'
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 $'The quick brownTwrandomo f the lazy dog.' $'The' $'quick' $'brownTwrandomo' $'f' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 $'HoJohyu?' $'HoJohyu?'
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 $'Hi, my    naF,me   is Jomhow     areover    yremoving,ou?   ello,ust' $'Hi' $'my' $'naF' $'me' $'is' $'Jomhow' $'areover' $'yremoving' $'ou?' $'ello' $'ust'
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 $'areoveyuu?r' $'areoveyuu?r'
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 $'Pretsident, John, F, Kennedy' $'Pretsident' $'John' $'F' $'Kennedy'
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 $'spaceskvp' $'spaceskvp'
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 $'President, Joychange,Hi, my space   name   issMulti\nline\nstring\nHello,\nworld!\npaceno John. How     are    ychang e,ou?   ou?hn, F, KennedyThe,quick,brown,fox,jumps,over,the,lazy,dog.' $'President' $'Joychange' $'Hi' $'my' $'space' $'name' $'issMulti' $'line' $'string' $'Hello' $'world!' $'paceno' $'John.' $'How' $'are' $'ychang' $'e' $'ou?' $'ou?hn' $'F' $'KennedyThe' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 $'sPresident, John, F,n Kennedyrandom' $'sPresident' $'John' $'F' $'n' $'Kennedyrandom'
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 $'Pretsident,' $'Pretsident'
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 $'lazAmazing, how a sentence can change, meaning just by, adding or removing, coHi, my    naF,me   is Johow     areover    you?   ello,ustmmas!y' $'lazAmazing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'just' $'by' $'adding' $'or' $'removing' $'coHi' $'my' $'naF' $'me' $'is' $'Johow' $'areover' $'you?' $'ello' $'ustmmas!y'
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 $'dcdommaA' $'dcdommaA'
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 $'yy' $'yy'
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 $'KtowRydY' $'KtowRydY'
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 $'Presidenpacenor,Hi,nge,ou?ndst, John, F, KennedyThnamee,quick,brown,fox,jumps,over,the,lazy,dog.' $'Presidenpacenor' $'Hi' $'nge' $'ou?ndst' $'John' $'F' $'KennedyThnamee' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 $'jukumps' $'jukumps'
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 $'yXdEonejHello,ustXoUU' $'yXdEonejHello' $'ustXoUU'
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 $'sMulti\nline\nstring\nHello,\nmeaningemoving,world!\npaceno' $'sMulti' $'line' $'string' $'Hello' $'meaningemoving' $'world!' $'paceno'
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 $'Presidenpacenor,Hi,nge,ou?ndst, Johdn, F, KennedyThnamee,quick,brown,fox,jumps,over,the,lazy,dog.' $'Presidenpacenor' $'Hi' $'nge' $'ou?ndst' $'Johdn' $'F' $'KennedyThnamee' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 $'hiKennedyuccknow' $'hiKennedyuccknow'
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 $'qPresident,' $'qPresident'
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 $'dsrandello,ustmmas!y' $'dsrandello' $'ustmmas!y'
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 $'JHoJohnyu?' $'JHoJohnyu?'
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 $'belazAmazing,tweenn' $'belazAmazing' $'tweenn'
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 $'lenine' $'lenine'
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 $'JkohThe quick brownTwrandomo f the lazy dog.n.' $'JkohThe' $'quick' $'brownTwrandomo' $'f' $'the' $'lazy' $'dog.n.'
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 $'S' $'S'
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 $'atfterHi, my    name   is John. How     are    ychange ,ou?   ,' $'atfterHi' $'my' $'name' $'is' $'John.' $'How' $'are' $'ychange' $'ou?'
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 $'aychaKennedyThe,quick,brown,fAmazing, how a sentence ianing just jHello,ustby, adding or removing, commas!ou?ding' $'aychaKennedyThe' $'quick' $'brown' $'fAmazing' $'how' $'a' $'sentence' $'ianing' $'just' $'jHello' $'ustby' $'adding' $'or' $'removing' $'commas!ou?ding'
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 $'aftThe,quick,brown,fumps,over,the,lazy,do,' $'aftThe' $'quick' $'brown' $'fumps' $'over' $'the' $'lazy' $'do'
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 $'aTwond' $'aTwond'
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 $'ou?s' $'ou?s'
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 $'ello,ustmmas!y' $'ello' $'ustmmas!y'
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 $'araeover' $'araeover'
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 $'   A  random    string  n  with     no    scommas o    o r   spaces' $'A' $'random' $'string' $'n' $'with' $'no' $'scommas' $'o' $'o' $'r' $'spaces'
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 $'pDWegu' $'pDWegu'
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 $'pacenor,Hi,nge,ou?nds' $'pacenor' $'Hi' $'nge' $'ou?nds'
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 $'Tjumps.,over,thThe,quick,rbrown,fox,jumps,over,tog.e,lazy,dog.' $'Tjumps.' $'over' $'thThe' $'quick' $'rbrown' $'fox' $'jumps' $'over' $'tog.e' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 $'EeJPre,' $'EeJPre'
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 $'slMulti\nline\nsaddingtring\nHel' $'slMulti' $'line' $'saddingtring' $'Hel'
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 $'betwstringee' $'betwstringee'
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 $'hjumpychange,Hi,' $'hjumpychange' $'Hi'
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 $'a,tfter,' $'a' $'tfter'
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 $'qPresident, Jiohn, F, Kennedyuicck' $'qPresident' $'Jiohn' $'F' $'Kennedyuicck'
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 $'brownTwrandomo' $'brownTwrandomo'
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 $'Tjumps,over,uick,rbrown,fox,jumps,over,tog.e,laz.' $'Tjumps' $'over' $'uick' $'rbrown' $'fox' $'jumps' $'over' $'tog.e' $'laz.'
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 $'dog.a.Twonds' $'dog.a.Twonds'
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 $'VqVNGKV' $'VqVNGKV'
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 $'Twrandomo spaces after,  one space before  , aTwond no spaceHi,  my    name   isworld! John. How     are    ychange,ou? aTwonds in between' $'Twrandomo' $'spaces' $'after' $'one' $'space' $'before' $'aTwond' $'no' $'spaceHi' $'my' $'name' $'isworld!' $'John.' $'How' $'are' $'ychange' $'ou?' $'aTwonds' $'in' $'between'
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 $'HoJohye,ou?u?' $'HoJohye' $'ou?u?'
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 $'Hi, myJoychange,Hi,   t' $'Hi' $'myJoychange' $'Hi' $'t'
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 $'paceno' $'paceno'
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 $'beTbh' $'beTbh'
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 $'chan,ge,' $'chan' $'ge'
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 $'spa,,e,,,,No' $'spa' $'e' $'No'
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 $'behTbh' $'behTbh'
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 $'aychaKennedyThe,quick,brown,fAmazing, how a sentence ianing just jHello,ustby, adding odog.r removing, commas!ou?ding' $'aychaKennedyThe' $'quick' $'brown' $'fAmazing' $'how' $'a' $'sentence' $'ianing' $'just' $'jHello' $'ustby' $'adding' $'odog.r' $'removing' $'commas!ou?ding'
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 $'thlazAmazing,' $'thlazAmazing'
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 $'KeKnnedynucck' $'KeKnnedynucck'
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 $'aTwoycick,brown,fox,jcommas!umps,over,the,lazer,tthe,lazy,dog.er,umps,over,the,lazy,dog.world!\npacenor?nds' $'aTwoycick' $'brown' $'fox' $'jcommas!umps' $'over' $'the' $'lazer' $'tthe' $'lazy' $'dog.er' $'umps' $'over' $'the' $'lazy' $'dog.world!' $'pacenor?nds'
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 $'HoJohye,ou?uKennedyThe,orquick,brown,fox,jumps,over,the,lazy,dog.' $'HoJohye' $'ou?uKennedyThe' $'orquick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 $'lAeSbnrM' $'lAeSbnrM'
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 $'The quick brown fox juTwrandomo spaces after,  one space before  , aTwond no spaces in betweenkmps over the lazy dog.' $'The' $'quick' $'brown' $'fox' $'juTwrandomo' $'spaces' $'after' $'one' $'space' $'before' $'aTwond' $'no' $'spaces' $'in' $'betweenkmps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 $'adJohowdMulti' $'adJohowdMulti'
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 $'Twrandomo spaces after,  one space before  , aTwond no spaceHi,  my    name   iswostringrld! John. How     are    ychange,ou? aTwonds in between' $'Twrandomo' $'spaces' $'after' $'one' $'space' $'before' $'aTwond' $'no' $'spaceHi' $'my' $'name' $'iswostringrld!' $'John.' $'How' $'are' $'ychange' $'ou?' $'aTwonds' $'in' $'between'
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 $'dsrand,ello,ustmmas!y' $'dsrand' $'ello' $'ustmmas!y'
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 $'naF,me' $'naF' $'me'
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 $'.Hi,  my    name   is John. HoHw     are  dsrandom  ychange,ou? aTwond' $'.Hi' $'my' $'name' $'is' $'John.' $'HoHw' $'are' $'dsrandom' $'ychange' $'ou?' $'aTwond'
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 $'e  lazy doge,ou?.' $'e' $'lazy' $'doge' $'ou?.'
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 $'   A  sranadom    string    with     no    dcomma     or   spaces' $'A' $'sranadom' $'string' $'with' $'no' $'dcomma' $'or' $'spaces'
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 $'The quick brow n fox jumps over the lazy dog.' $'The' $'quick' $'brow' $'n' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 $'Amazing, how aa sentence ianing just jHello,ustby, adding or removing, commas!' $'Amazing' $'how' $'aa' $'sentence' $'ianing' $'just' $'jHello' $'ustby' $'adding' $'or' $'removing' $'commas!'
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 $'qPresident, Jiohn, F, Kedog.a.TwondsnnedyuicckHoohnyu?' $'qPresident' $'Jiohn' $'F' $'Kedog.a.TwondsnnedyuicckHoohnyu?'
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 $'dsrandelmlo,ustmmas!y' $'dsrandelmlo' $'ustmmas!y'
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 $'comJohn.maAsjukmps' $'comJohn.maAsjukmps'
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 $'eTjumps,over,the,lazy,dog.' $'eTjumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 $'BCKkvq.Hi,  my    name   is John. HoHw     are  dsrandom  ychange,ou? aTwondkp' $'BCKkvq.Hi' $'my' $'name' $'is' $'John.' $'HoHw' $'are' $'dsrandom' $'ychange' $'ou?' $'aTwondkp'
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 $'Tjumps,over,thThe,quick,rbrown,fox,jumyremoving,ou?ps,over,tog.e,lazy,dog.' $'Tjumps' $'over' $'thThe' $'quick' $'rbrown' $'fox' $'jumyremoving' $'ou?ps' $'over' $'tog.e' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 $'oThisStringHasNocosmmasychamncge,ou?!Spaceser' $'oThisStringHasNocosmmasychamncge' $'ou?!Spaceser'
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 $'here,,,,,,cesne' $'here' $'cesne'
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 $'qPresident, Jiohn, F, Kennedy,uicck' $'qPresident' $'Jiohn' $'F' $'Kennedy' $'uicck'
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 $'lazAmazing, ehow a sentence can change, meaning just by, addinge or removing, cogmmas!y' $'lazAmazing' $'ehow' $'a' $'sentence' $'can' $'change' $'meaning' $'just' $'by' $'addinge' $'or' $'removing' $'cogmmas!y'
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 $'lazAmazing, how a sentence can change, meaning justodog.r by, addinge or removing, cogmmas!y' $'lazAmazing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'justodog.r' $'by' $'addinge' $'or' $'removing' $'cogmmas!y'
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 $'izin' $'izin'
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 $'dsrandello,ustmbehTbhmas!' $'dsrandello' $'ustmbehTbhmas!'
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 $'mmy' $'mmy'
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 $'KBCCKkvqkp' $'KBCCKkvqkp'
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 $'aftThe,quickThbetweene,quick,brown,fox,jAma' $'aftThe' $'quickThbetweene' $'quick' $'brown' $'fox' $'jAma'
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 $'sMulti\nline\nstring\nHello,\nworld!\ndom' $'sMulti' $'line' $'string' $'Hello' $'world!' $'dom'
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 $'pnaceno' $'pnaceno'
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 $'here,,,,,,addinge' $'here' $'addinge'
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 $'Pe,aTwoHnd' $'Pe' $'aTwoHnd'
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 $'Two spaces after,  one space nbefore  , and no spaces in betwstringeenHel' $'Two' $'spaces' $'after' $'one' $'space' $'nbefore' $'and' $'no' $'spaces' $'in' $'betwstringeenHel'
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 $'brownbeThe,quick,rbrown,feox,jumps,over,the,lazy,dog.fomre' $'brownbeThe' $'quick' $'rbrown' $'feox' $'jumps' $'over' $'the' $'lazy' $'dog.fomre'
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 $'spTwradomoa,s' $'spTwradomoa' $'s'
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 $'na,F,me' $'na' $'F' $'me'
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 $'Ama' $'Ama'
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 $'ng' $'ng'
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 $'meaningemoving,' $'meaningemoving'
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 $'The quick brown mfox juTwrandomo spaces after,  one space before  , aTwond no spaces in betweenkmps over the lazy dog.' $'The' $'quick' $'brown' $'mfox' $'juTwrandomo' $'spaces' $'after' $'one' $'space' $'before' $'aTwond' $'no' $'spaces' $'in' $'betweenkmps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 $'lazAmazing, how a sentence can change, meaning just by, adding or removing, commas!yeKnney' $'lazAmazing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'just' $'by' $'adding' $'or' $'removing' $'commas!yeKnney'
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 $'President, John, F, KennedyThnamee,quick,brown,fox,jumps,over,the,ychange,Hi, my    name   is John. How     are    ychange,ou?   ou?lazy,dog.' $'President' $'John' $'F' $'KennedyThnamee' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'ychange' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'are' $'ychange' $'ou?' $'ou?lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 $'HoJohHi, myJoychange,Hi,   tu?u?' $'HoJohHi' $'myJoychange' $'Hi' $'tu?u?'
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 $'quicc' $'quicc'
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 $'comHoJohyu?m' $'comHoJohyu?m'
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 $'c!ommas!!' $'c!ommas!!'
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 $'Joychange,Hi,' $'Joychange' $'Hi'
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 $'aTwoycick,brown,fox,jcommas!umps,over,the,lazer,tthe,lazy,dog.er,uThe quick brown mfox juTwrandomo spaces after,  one space before  , aTwond no spaces in betweenkmps over the lazy dog.mps,over,the,lazy,dog.world!\npacenor?nds' $'aTwoycick' $'brown' $'fox' $'jcommas!umps' $'over' $'the' $'lazer' $'tthe' $'lazy' $'dog.er' $'uThe' $'quick' $'brown' $'mfox' $'juTwrandomo' $'spaces' $'after' $'one' $'space' $'before' $'aTwond' $'no' $'spaces' $'in' $'betweenkmps' $'over' $'the' $'lazy' $'dog.mps' $'over' $'the' $'lazy' $'dog.world!' $'pacenor?nds'
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 $'onaftThe,quickThbetweene,quick,brown,fox,jAma zing, how a sentence can change, meaning just by, adding or removing, commas!umps,over,the,lazer,tthe,lazy,dog.er,' $'onaftThe' $'quickThbetweene' $'quick' $'brown' $'fox' $'jAma' $'zing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'just' $'by' $'adding' $'or' $'removing' $'commas!umps' $'over' $'the' $'lazer' $'tthe' $'lazy' $'dog.er'
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 $'Mychange,Hi, my space   name   issMulti\nline\nstring\nHello,\nworld!\npaceno John. How     are    ychang e,ou?   ou?' $'Mychange' $'Hi' $'my' $'space' $'name' $'issMulti' $'line' $'string' $'Hello' $'world!' $'paceno' $'John.' $'How' $'are' $'ychang' $'e' $'ou?' $'ou?'
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 $'brownbeThe,quick,rbrown,feox,jumps,over,the,lazy,edog.fomre' $'brownbeThe' $'quick' $'rbrown' $'feox' $'jumps' $'over' $'the' $'lazy' $'edog.fomre'
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 $'ychaKennedyThe,quick,brown,fAmazing,' $'ychaKennedyThe' $'quick' $'brown' $'fAmazing'
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 $'Hi,  my    name   is John. HowbeforsMultiethe,lazy,dog.     are    Tjumps,over,uick,rbrown,fox,jumps,over,tog.e,laz.ychaKennedyThe,quick,brown,fox,jumps,over,Hi,nge,ou? aTwoHnd' $'Hi' $'my' $'name' $'is' $'John.' $'HowbeforsMultiethe' $'lazy' $'dog.' $'are' $'Tjumps' $'over' $'uick' $'rbrown' $'fox' $'jumps' $'over' $'tog.e' $'laz.ychaKennedyThe' $'quick' $'brown' $'fox' $'jumps' $'over' $'Hi' $'nge' $'ou?' $'aTwoHnd'
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 $'Tjumps,over,thThe,quick,rbrown,fox,jumyrefmoving,ou?ps,over,tog.e,lazy,dog.' $'Tjumps' $'over' $'thThe' $'quick' $'rbrown' $'fox' $'jumyrefmoving' $'ou?ps' $'over' $'tog.e' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 $'The quick brown fox jukmps over the  lazy dog.chan,ge,' $'The' $'quick' $'brown' $'fox' $'jukmps' $'over' $'the' $'lazy' $'dog.chan' $'ge'
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 $'A' $'A'
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 $'cosmmasychancgeu?!' $'cosmmasychancgeu?!'
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 $'President, John, F, KennedyThe,quick,brown,fox,jumps,over,Hi, mye    name   is John. How     ar e    you?   the,lazy,dog.' $'President' $'John' $'F' $'KennedyThe' $'quick' $'brown' $'fox' $'jumps' $'over' $'Hi' $'mye' $'name' $'is' $'John.' $'How' $'ar' $'e' $'you?' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 $'BCKdog.a.Twondskvp' $'BCKdog.a.Twondskvp'
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 $'dsrandd' $'dsrandd'
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 $'ello,ust' $'ello' $'ust'
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 $'meaningemovning,' $'meaningemovning'
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 $'Tjumps,over,tdsrand,ello,ustmmas!yhThe,quick,rbrown,fox,jumyremoving,ou?ps,over,tog.e,lazy,dogspaceHi,' $'Tjumps' $'over' $'tdsrand' $'ello' $'ustmmas!yhThe' $'quick' $'rbrown' $'fox' $'jumyremoving' $'ou?ps' $'over' $'tog.e' $'lazy' $'dogspaceHi'
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 $'nae,F,me' $'nae' $'F' $'me'
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 $'Jiohn,' $'Jiohn'
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 $'adJohoychaKennedyThe,quick,brown,fAmazing,dMulti' $'adJohoychaKennedyThe' $'quick' $'brown' $'fAmazing' $'dMulti'
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 $'HoJohyei,ou?uKennedyThe,orquick,brown,fox,jumps,over,the,lazy,dog.' $'HoJohyei' $'ou?uKennedyThe' $'orquick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 $'The,quick,rbrown,fox,jumpsu,over,jumpychange,Hi, my    name   is Johdsrandn. How     are    ychange,ou?   ou?sg.' $'The' $'quick' $'rbrown' $'fox' $'jumpsu' $'over' $'jumpychange' $'Hi' $'my' $'name' $'is' $'Johdsrandn.' $'How' $'are' $'ychange' $'ou?' $'ou?sg.'
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 $'Twoyort?' $'Twoyort?'
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 $'KennedyThe,orquick,brown,fox,jumps,over,the,lazy,doTjumps.,over,thThze,quick,rbrown,fox,jumps,over,tog.e,lazy,dog.g.' $'KennedyThe' $'orquick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'doTjumps.' $'over' $'thThze' $'quick' $'rbrown' $'fox' $'jumps' $'over' $'tog.e' $'lazy' $'dog.g.'
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 $'srapacenor,Hi,nge,ou?ndoehowm' $'srapacenor' $'Hi' $'nge' $'ou?ndoehowm'
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 $'cosmmasychsPresident, John, F,n Kennedyrandomansrandomcge,ou?!' $'cosmmasychsPresident' $'John' $'F' $'n' $'Kennedyrandomansrandomcge' $'ou?!'
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 $'Kennedyrandom' $'Kennedyrandom'
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 $'brownTwranhere,,,,,,cesnedomwo' $'brownTwranhere' $'cesnedomwo'
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 $'bfA' $'bfA'
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 $'OPvleifQbelazAmazing,tweenn' $'OPvleifQbelazAmazing' $'tweenn'
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 $'Twoyor?' $'Twoyor?'
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 $'spa,,e,,,,eNo' $'spa' $'e' $'eNo'
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 $'lazAmazing, how a sentence can change, meaning justodog.r' $'lazAmazing' $'how' $'a' $'sentence' $'can' $'change' $'meaning' $'justodog.r'
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 $'pnacHello,eno' $'pnacHello' $'eno'
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 $'adoJohowdingi' $'adoJohowdingi'
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 $'HoJohye,ou?uKennedyThe,orquick,brown,fox,spacesjumps,over,the,lazy,dog.' $'HoJohye' $'ou?uKennedyThe' $'orquick' $'brown' $'fox' $'spacesjumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 $'Mychange,Tjumps,over,uick,rbrown,fox,jumps,over,tog.e,laz.ychaKennedyThe,quick,brown,fox,jumps,over,Hi,nge,ou?Hi,' $'Mychange' $'Tjumps' $'over' $'uick' $'rbrown' $'fox' $'jumps' $'over' $'tog.e' $'laz.ychaKennedyThe' $'quick' $'brown' $'fox' $'jumps' $'over' $'Hi' $'nge' $'ou?Hi'
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 $'   A  srandom      string    with   paces' $'A' $'srandom' $'string' $'with' $'paces'
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 $'Hi, my    naF,me   is Jomhowlo,ust' $'Hi' $'my' $'naF' $'me' $'is' $'Jomhowlo' $'ust'
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 $'HoJohye,ouo?u?' $'HoJohye' $'ouo?u?'
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 $'after,BCKkvkp' $'after' $'BCKkvkp'
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 $'HoJohye,ou?uKenneodyThe,orquick,brown,fox,jumps,over,the,lazy,dog.' $'HoJohye' $'ou?uKenneodyThe' $'orquick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 $'wHow' $'wHow'
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 $'KtowRydYThe quick brow n fox jumps over the lazy dog.' $'KtowRydYThe' $'quick' $'brow' $'n' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 $'annd' $'annd'
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 $'e  lazy dge,ou?.' $'e' $'lazy' $'dge' $'ou?.'
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 $'ychaKennedyThe,quick,brown,ifox,jumps,ovesMulti' $'ychaKennedyThe' $'quick' $'brown' $'ifox' $'jumps' $'ovesMulti'
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 $'wychange,Hi, my    name  ThisSaTwondstringHasNoSpaces is John. How     are    ychang e,ou?   ou?orld!!' $'wychange' $'Hi' $'my' $'name' $'ThisSaTwondstringHasNoSpaces' $'is' $'John.' $'How' $'are' $'ychang' $'e' $'ou?' $'ou?orld!!'
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 $'areoveyuur' $'areoveyuur'
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 $'meaningemosMulti\nline\nstring\nHello,\nmeaningemoving,world!\npacenoving,' $'meaningemosMulti' $'line' $'string' $'Hello' $'meaningemoving' $'world!' $'pacenoving'
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 $'lazAmazing, homeaningemoving,w a sentence can change, meaning jusfoxt by, aaddinge or removing, cogmmas!y' $'lazAmazing' $'homeaningemoving' $'w' $'a' $'sentence' $'can' $'change' $'meaning' $'jusfoxt' $'by' $'aaddinge' $'or' $'removing' $'cogmmas!y'
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 $'VqVVNGVKV' $'VqVVNGVKV'
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 $'spTwradoa,s' $'spTwradoa' $'s'
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 $'ou?snaeme' $'ou?snaeme'
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 $'lazAmazing, how a sentence can changewojrd,s,g just by, adding or removiyng, commas!y' $'lazAmazing' $'how' $'a' $'sentence' $'can' $'changewojrd' $'s' $'g' $'just' $'by' $'adding' $'or' $'removiyng' $'commas!y'
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 $'usst' $'usst'
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 $'betwstringbeen' $'betwstringbeen'
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 $'hereHi,srandom my    name   is John. How  spaces   are    ychange,ou?   ' $'hereHi' $'srandom' $'my' $'name' $'is' $'John.' $'How' $'spaces' $'are' $'ychange' $'ou?'
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 $'Pre, F, K,ennedyThe,rquicjumpsk,brown,fox,jumps,over,Hi, my    n   A  srandom      string    with   pacesohn. How     ar e    you?   the,lazy,dog.' $'Pre' $'F' $'K' $'ennedyThe' $'rquicjumpsk' $'brown' $'fox' $'jumps' $'over' $'Hi' $'my' $'n' $'A' $'srandom' $'string' $'with' $'pacesohn.' $'How' $'ar' $'e' $'you?' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 $'   A  sranadom    string    with     no    dcommaAs     adJohowdMulti\nline\nstring\nHello,\nworld!\ningor   spaces' $'A' $'sranadom' $'string' $'with' $'no' $'dcommaAs' $'adJohowdMulti' $'line' $'string' $'Hello' $'world!' $'ingor' $'spaces'
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 $'Hi, myJoychangVqVVNGVKVe,Hi,   t' $'Hi' $'myJoychangVqVVNGVKVe' $'Hi' $'t'
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 $'cthlasentencezAmazing,osmmaKennedyThnamee,quick,brown,fox,jumps,over,the,ychange,Hi,sychancgeu?!' $'cthlasentencezAmazing' $'osmmaKennedyThnamee' $'quick' $'brown' $'fox' $'jumps' $'over' $'the' $'ychange' $'Hi' $'sychancgeu?!'
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 $'President, John, F, KennedyThe,quick,brown,fox,jumps,over,Hi, mye    name   is John. How     ar e    lazy,dog.' $'President' $'John' $'F' $'KennedyThe' $'quick' $'brown' $'fox' $'jumps' $'over' $'Hi' $'mye' $'name' $'is' $'John.' $'How' $'ar' $'e' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 $'qqquick' $'qqquick'
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 $'lazy,dog.' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 $'r' $'r'
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 $'HoJohye,ou?uKennedyThe,orquick,brown,fox,spacesjumps,onver,the,lazy,dog.' $'HoJohye' $'ou?uKennedyThe' $'orquick' $'brown' $'fox' $'spacesjumps' $'onver' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 $'coychange,ou?ammma!' $'coychange' $'ou?ammma!'
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 $'comJohn.mthbetweenkmpseaAsjukmps' $'comJohn.mthbetweenkmpseaAsjukmps'
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 $'YNe' $'YNe'
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 $'brow' $'brow'
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 $'yremoving,ou?' $'yremoving' $'ou?'
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 $'lazAmazjing, how a sentence can change, meaninglAeSbnrM just by, adding or removing, commas!y' $'lazAmazjing' $'how' $'a' $'sentence' $'can' $'change' $'meaninglAeSbnrM' $'just' $'by' $'adding' $'or' $'removing' $'commas!y'
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 $'aTwoycick,brown,fox,jcommas!umps,onkmps over the lazy dog.mps,over,the,lazy,dog.world!\npacenor?nds' $'aTwoycick' $'brown' $'fox' $'jcommas!umps' $'onkmps' $'over' $'the' $'lazy' $'dog.mps' $'over' $'the' $'lazy' $'dog.world!' $'pacenor?nds'
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 $'ycPresidenadJohowdingt,' $'ycPresidenadJohowdingt'
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 $'.Hi,  my    name   is John. HoHw     are  d  ychange,ou? aTwond' $'.Hi' $'my' $'name' $'is' $'John.' $'HoHw' $'are' $'d' $'ychange' $'ou?' $'aTwond'
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 $'beThe,quick,rbrown,fox,jumups,over,the,lazy,do,g.fore' $'beThe' $'quick' $'rbrown' $'fox' $'jumups' $'over' $'the' $'lazy' $'do' $'g.fore'
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 $'jHelloo,usst' $'jHelloo' $'usst'
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 $'dd' $'dd'
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 $'he,,,,,' $'he'
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 $'voTB' $'voTB'
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 $'President, John, F, KennedyThe,quick,brown,fox,jumps,over,Hi, my    name   is John. How     ar he    you?   the,lazy,dog.' $'President' $'John' $'F' $'KennedyThe' $'quick' $'brown' $'fox' $'jumps' $'over' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'ar' $'he' $'you?' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 $'dsrandelmlo,ustmmHi,srandom my    name   Pre, F, K,ennedyThe,quicjumpsk,brown,fox,jumps,over,Hi, my    name   is John. How     ar e    you?   the,lazy,dog.is John. How  spaces   are    ychange,ou?   as!y' $'dsrandelmlo' $'ustmmHi' $'srandom' $'my' $'name' $'Pre' $'F' $'K' $'ennedyThe' $'quicjumpsk' $'brown' $'fox' $'jumps' $'over' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'ar' $'e' $'you?' $'the' $'lazy' $'dog.is' $'John.' $'How' $'spaces' $'are' $'ychange' $'ou?' $'as!y'
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 $'HoJohye,ou?uKenneodyThe,orq,uick,brown,fox,jumps,over,the,lazy,dog.' $'HoJohye' $'ou?uKenneodyThe' $'orq' $'uick' $'brown' $'fox' $'jumps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 $'lazAmazjing, how a sentence can change, meaninglAeSbnrM just by, addcing or removing, commas!y' $'lazAmazjing' $'how' $'a' $'sentence' $'can' $'change' $'meaninglAeSbnrM' $'just' $'by' $'addcing' $'or' $'removing' $'commas!y'
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 $'dcoTjumps,over,uick,rbrown.e,laz.mmaA' $'dcoTjumps' $'over' $'uick' $'rbrown.e' $'laz.mmaA'
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 $'ychange,Hi, my    name   is John. How     ychange,Hi,are    ychang e,ou?   ou?' $'ychange' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'ychange' $'Hi' $'are' $'ychang' $'e' $'ou?' $'ou?'
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 $'yeKenney' $'yeKenney'
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 $'ou?sg.' $'ou?sg.'
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 $'beThe,quick,rbrown,feox,jumps,over,the,lazy,dog.focommas!ou?mre' $'beThe' $'quick' $'rbrown' $'feox' $'jumps' $'over' $'the' $'lazy' $'dog.focommas!ou?mre'
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 $'areobrownTwrandomover' $'areobrownTwrandomover'
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 $'qPresidenJiohn, F, Kennedy,uicck' $'qPresidenJiohn' $'F' $'Kennedy' $'uicck'
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 $'issMulti' $'issMulti'
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 $'the,lazy,dog.BCKkvp' $'the' $'lazy' $'dog.BCKkvp'
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 $'agdJohownding' $'agdJohownding'
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 $'Pre, F, K,ennedyThe,rquicjumpsk,brown,feox,jumps,over,Hi, my    n   A  srandom      string    with   pacesohn. How     ar e    you?   the,lazy,dog.' $'Pre' $'F' $'K' $'ennedyThe' $'rquicjumpsk' $'brown' $'feox' $'jumps' $'over' $'Hi' $'my' $'n' $'A' $'srandom' $'string' $'with' $'pacesohn.' $'How' $'ar' $'e' $'you?' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 $'qqk' $'qqk'
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 $'noThe quick brown fox juTwrandomo spaces aPresident, John, F, K,ennedyThe,quicjumpsk,brown,fox,jumps,over,Hi, my    name   is John. How     ar e    you?   the,lazy,dog.fter,  one space before  , aTwond no spaces in betweenkmps over the lazy dog.' $'noThe' $'quick' $'brown' $'fox' $'juTwrandomo' $'spaces' $'aPresident' $'John' $'F' $'K' $'ennedyThe' $'quicjumpsk' $'brown' $'fox' $'jumps' $'over' $'Hi' $'my' $'name' $'is' $'John.' $'How' $'ar' $'e' $'you?' $'the' $'lazy' $'dog.fter' $'one' $'space' $'before' $'aTwond' $'no' $'spaces' $'in' $'betweenkmps' $'over' $'the' $'lazy' $'dog.'
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 $'lazAmazjing, how a sentence can change, meaninglAeSbnrM just by, adding or removing, commams!y' $'lazAmazjing' $'how' $'a' $'sentence' $'can' $'change' $'meaninglAeSbnrM' $'just' $'by' $'adding' $'or' $'removing' $'commams!y'
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 $'mye' $'mye'
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 $'spaceskpvp' $'spaceskpvp'
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
  check 1002 $'BCKkvq.Hi,  my    name   is John. HJohowoHw     are  dsr andom  ychange,ou? aTwondkp' $'BCKkvq.Hi' $'my' $'name' $'is' $'John.' $'HJohowoHw' $'are' $'dsr' $'andom' $'ychange' $'ou?' $'aTwondkp'
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
  check 1003 $'sMulti' $'sMulti'
  [ $? -eq 0 ] && echo "ok 1003 HEP_OK_TOKEN"
  check 1004 $'dsrawithndd' $'dsrawithndd'
  [ $? -eq 0 ] && echo "ok 1004 HEP_OK_TOKEN"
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
