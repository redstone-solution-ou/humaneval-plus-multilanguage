source ./solution.sh

check() {
  local c=$1; shift
  local input=$1 expected=$2 actual
  # The sentinel keeps the trailing newlines that belong to the result.
  actual=$(make_palindrome "$input"; printf 'x')
  actual=${actual%x}
  actual=${actual%$'\n'}
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$actual" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'' $''
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'x' $'x'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'xyz' $'xyzyx'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'xyx' $'xyx'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'jerry' $'jerryrrej'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'race' $'racecar'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'level' $'level'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'tenet' $'tenet'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'noon' $'noon'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'redder' $'redder'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'refer' $'refer'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'dewed' $'dewed'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'madam' $'madam'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'malayalam' $'malayalam'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'radar' $'radar'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'r' $'r'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'rrefrerace' $'rrefreracecarerferr'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'erace' $'eracecare'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'raracece' $'raracececarar'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'rrrefrear' $'rrrefrearaerferrr'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'raceredder' $'raceredderecar'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'araracecae' $'araracecaeacecarara'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'rradar' $'rradarr'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'racrrefreraceereddrce' $'racrrefreraceereddrcecrddereecarerferrcar'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'levevl' $'levevlvevel'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'lracrrefreraceereddrceevel' $'lracrrefreraceereddrceeveleveecrddereecarerferrcarl'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'rrefreracrefere' $'rrefreracreferefercarerferr'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'rardar' $'rardaradrar'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'levevltenet' $'levevltenetlvevel'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'racrrefreraceeredrdrce' $'racrrefreraceeredrdrcecrdrdereecarerferrcar'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'racrrefracrrefreraceereddrceaceereddrce' $'racrrefracrrefreraceereddrceaceereddrcecrddereecaecrddereecarerferrcarferrcar'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'ararracrrefreraceeredrdrceacecae' $'ararracrrefreraceeredrdrceacecaecrdrdereecarerferrcarrara'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'noradarolevevln' $'noradarolevevlnlveveloradaron'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'rrefreralevevlce' $'rrefreralevevlceclvevelarerferr'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'racrrefreraceereddrcerrefrerace' $'racrrefreraceereddrcerrefreracecarerferrecrddereecarerferrcar'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'onoon' $'onoono'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'rrefreraracecee' $'rrefreraraceceececararerferr'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'tene' $'tenet'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'racrrefddrce' $'racrrefddrcecrddferrcar'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'dedwed' $'dedwedewded'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'erradarrace' $'erradarracecarradarre'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'acece' $'acececa'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'leevel' $'leeveleveel'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'racrrefrracrrefracrrefreraceereddrceaceereddrceacrrefreraceereddrceaceereddrce' $'racrrefrracrrefracrrefreraceereddrceaceereddrceacrrefreraceereddrceaceereddrcecrddereecaecrddereecarerferrcaecrddereecaecrddereecarerferrcarferrcarrferrcar'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'rr' $'rr'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'rrefreracrdewede' $'rrefreracrdewedewedrcarerferr'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'rrrarteneacecee' $'rrrarteneaceceececaenetrarrr'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'malaylalam' $'malaylalamalalyalam'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'rarcrrefreraceereddrcerrefrerace' $'rarcrrefreraceereddrcerrefreracecarerferrecrddereecarerferrcrar'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'rrraertracrrefracrrefreraceereddrceaceereddrceeneacededwedcee' $'rrraertracrrefracrrefreraceereddrceaceereddrceeneacededwedceecdewdedecaeneecrddereecaecrddereecarerferrcarferrcartrearrr'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'erradarracerradarracee' $'erradarracerradarraceecarradarrecarradarre'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'lveevel' $'lveeveleveevl'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'rrefreracreerradarracefere' $'rrefreracreerradarraceferefecarradarreercarerferr'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'lracrrefreraceereddrceeveltenet' $'lracrrefreraceereddrceeveltenetleveecrddereecarerferrcarl'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'rrraertracrrefraclracrrefreraceereddrceeveltenetrrefreraceereddrceaceereddrceeneacededwedcee' $'rrraertracrrefraclracrrefreraceereddrceeveltenetrrefreraceereddrceaceereddrceeneacededwedceecdewdedecaeneecrddereecaecrddereecarerferrtenetleveecrddereecarerferrcarlcarferrcartrearrr'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'rardaar' $'rardaaraadrar'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'erradarracerrlracrrefreraceereddrceeveladarracee' $'erradarracerrlracrrefreraceereddrceeveladarraceecarradaleveecrddereecarerferrcarlrrecarradarre'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'levevllevevl' $'levevllevevlvevellvevel'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'rrerradarracerradarraceeefreracrefere' $'rrerradarracerradarraceeefreracreferefercarerfeeecarradarrecarradarrerr'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'maadam' $'maadamadaam'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'ded' $'ded'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'CIB' $'CIBIC'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'rarcrrefreraceereddrcerrrefrefrace' $'rarcrrefreraceereddrcerrrefrefracecarferferrrecrddereecarerferrcrar'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'lvevl' $'lvevl'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'re' $'rer'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'lracrrefreraceedewedreddrceevel' $'lracrrefreraceedewedreddrceeveleveecrdderdewedeecarerferrcarl'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'rrraertracrrefraclracrrefreraceereddrceeveltenetrrefreraceereddrceaceerceddrceeneacededwedcee' $'rrraertracrrefraclracrrefreraceereddrceeveltenetrrefreraceereddrceaceerceddrceeneacededwedceecdewdedecaeneecrddecreecaecrddereecarerferrtenetleveecrddereecarerferrcarlcarferrcartrearrr'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'racrraefracrrefreraceereddrcerrraertracrrefracrrefreraceereddrceaceereddrceeneacededwedceeaceereddrce' $'racrraefracrrefreraceereddrcerrraertracrrefracrrefreraceereddrceaceereddrceeneacededwedceeaceereddrcecrddereecaeecdewdedecaeneecrddereecaecrddereecarerferrcarferrcartrearrrecrddereecarerferrcarfearrcar'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'rdewedr' $'rdewedr'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'rrraertracrrefraclracrrefreracceereddrceeveltenetrrefreraceereddrceaceerceddrceeneacededwedcee' $'rrraertracrrefraclracrrefreracceereddrceeveltenetrrefreraceereddrceaceerceddrceeneacededwedceecdewdedecaeneecrddecreecaecrddereecarerferrtenetleveecrddereeccarerferrcarlcarferrcartrearrr'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'mraceredderadam' $'mraceredderadamadaredderecarm'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'onnoon' $'onnoonno'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'lenet' $'lenetenel'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'lrrraertracrrefracrrefreraceereddrceaceereddrceeneacededwedceeveevel' $'lrrraertracrrefracrrefreraceereddrceaceereddrceeneacededwedceeveeveleveeveecdewdedecaeneecrddereecaecrddereecarerferrcarferrcartrearrrl'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'racrraefracrrefreraceereddrcerrraertracrrefracerrefreraceereddrceaceereddrceeneacededwedceeaceereddrce' $'racrraefracrrefreraceereddrcerrraertracrrefracerrefreraceereddrceaceereddrceeneacededwedceeaceereddrcecrddereecaeecdewdedecaeneecrddereecaecrddereecarerferrecarferrcartrearrrecrddereecarerferrcarfearrcar'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'malalam' $'malalam'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'erac' $'eracare'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'malaararacecaelam' $'malaararacecaelamaleacecararaalam'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'levelevellonoon' $'levelevellonoonollevelevel'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'acracrrefreraceeredrdrcee' $'acracrrefreraceeredrdrceecrdrdereecarerferrcarca'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'errradarracerradarracee' $'errradarracerradarraceecarradarrecarradarrre'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'rarcrrefreraceereddrccerrrefrefrace' $'rarcrrefreraceereddrccerrrefrefracecarferferrreccrddereecarerferrcrar'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'malatenetlam' $'malatenetlamaltenetalam'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'levelevellonoonracrrefddrce' $'levelevellonoonracrrefddrcecrddferrcarnoonollevelevel'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'malatenetlamrardaar' $'malatenetlamrardaaraadrarmaltenetalam'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'rrefreralevevlmalalamce' $'rrefreralevevlmalalamcecmalalamlvevelarerferr'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'malalllam' $'malalllamalllalam'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'rraddar' $'rraddarr'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'acracrrerardaarcee' $'acracrrerardaarceecraadrarerrcarca'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'lracrrefrereddrceeveltenet' $'lracrrefrereddrceeveltenetleveecrddererferrcarl'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'CCIB' $'CCIBICC'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'racelevevlredder' $'racelevevlredderlvevelecar'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'redderradar' $'redderradarredder'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'mracereddreradam' $'mracereddreradamadarerdderecarm'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'rarcrrefreraceereddrrrefreralevevlmalalamcecerrefrerace' $'rarcrrefreraceereddrrrefreralevevlmalalamcecerrefreracecarerferrececmalalamlvevelarerferrrddereecarerferrcrar'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'rarcrrefreraceereddrcerlevelevellonoonracrrefddrcerrefrefrace' $'rarcrrefreraceereddrcerlevelevellonoonracrrefddrcerrefrefracecarferferrecrddferrcarnoonollevelevelrecrddereecarerferrcrar'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'errrefrerar' $'errrefrerarerferrre'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'malarrefreracraeerradarraceferelam' $'malarrefreracraeerradarraceferelamalerefecarradarreearcarerferralam'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'rlevevltenetrefreracrdewede' $'rlevevltenetrefreracrdewedewedrcarerfertenetlvevelr'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'rrraertracrrefraclracrrefreraceereddrceeveltenetrrefreraceereddrceaceereddrceeneaceredderdedwedcee' $'rrraertracrrefraclracrrefreraceereddrceeveltenetrrefreraceereddrceaceereddrceeneaceredderdedwedceecdewdedredderecaeneecrddereecaecrddereecarerferrtenetleveecrddereecarerferrcarlcarferrcartrearrr'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'rrraertracrrefraclracrrefreraceereddrceeveltenetrrerfreraceereddrceaceereddrceeneacededwedcee' $'rrraertracrrefraclracrrefreraceereddrceeveltenetrrerfreraceereddrceaceereddrceeneacededwedceecdewdedecaeneecrddereecaecrddereecarerfrerrtenetleveecrddereecarerferrcarlcarferrcartrearrr'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'rmraceredderadamefer' $'rmraceredderadameferefemadaredderecarmr'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'malalllnoonam' $'malalllnoonamanoonlllalam'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'zzzazyzzz' $'zzzazyzzzyzazzz'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'racecar' $'racecar'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'pneumonoultramicroscopicsilicovolcanoconiosis' $'pneumonoultramicroscopicsilicovolcanoconiosisoinoconaclovociliscipocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'babad' $'babadabab'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'abab' $'ababa'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'a' $'a'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'ab' $'aba'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'abc' $'abcba'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'abacabadabacaba' $'abacabadabacaba'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'aaaaa' $'aaaaa'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'aabc' $'aabcbaa'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'racababecar' $'racababecaracebabacar'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'abacabadabaccaba' $'abacabadabaccabadabacaba'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'zzzabzz' $'zzzabzzbazzz'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'abbc' $'abbcbba'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'m' $'m'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'abaacabadabacaba' $'abaacabadabacabadabacaaba'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'baad' $'baadaab'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'zzzabaacabadabacabaazyzzz' $'zzzabaacabadabacabaazyzzzyzaabacabadabacaabazzz'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'rababecar' $'rababecaracebabar'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'dbabad' $'dbabadababd'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'baabacabadabaccabaad' $'baabacabadabaccabaadaabaccabadabacabaab'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'P' $'P'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'zzabaazyzzz' $'zzabaazyzzzyzaabazz'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'p' $'p'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'aaab' $'aaabaaa'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'racabaacabadabacabaecar' $'racabaacabadabacabaecaraceabacabadabacaabacar'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'aapneumonoultranmicroscopicsilicovolcanoconiosis' $'aapneumonoultranmicroscopicsilicovolcanoconiosisoinoconaclovociliscipocsorcimnartluonomuenpaa'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'Pdbabad' $'PdbabadababdP'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'abacacbadabacaba' $'abacacbadabacabadabcacaba'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'pnababamicroscopicsilicovolcanoconiosis' $'pnababamicroscopicsilicovolcanoconiosisoinoconaclovociliscipocsorcimababanp'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'pneumonoultramicroscopicsilicovolcanoconiosi' $'pneumonoultramicroscopicsilicovolcanoconiosisoinoconaclovociliscipocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'aaa' $'aaa'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'pneumonoultramicroscoabacabadabaccababapicsilicovolcanoconiosis' $'pneumonoultramicroscoabacabadabaccababapicsilicovolcanoconiosisoinoconaclovociliscipababaccabadabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'baabacabadabaccabaadaaab' $'baabacabadabaccabaadaaabaaadaabaccabadabacabaab'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'mp' $'mpm'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'pneumonoultramicroscoabiacabadabaccababapicsilicovolcanoconiosis' $'pneumonoultramicroscoabiacabadabaccababapicsilicovolcanoconiosisoinoconaclovociliscipababaccabadabacaibaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'abacacbadabacabababad' $'abacacbadabacabababadabababacabadabcacaba'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'abacabaaaabdabacca' $'abacabaaaabdabaccabadbaaaabacaba'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'racabaacabadabacababcaecar' $'racabaacabadabacababcaecaraceacbabacabadabacaabacar'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'bbac' $'bbacabb'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'baabacabadabcabaccabaadaaab' $'baabacabadabcabaccabaadaaabaaadaabaccabacbadabacabaab'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'pnevolcanoconiosi' $'pnevolcanoconiosisoinoconaclovenp'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'Pdbababd' $'PdbababdP'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'pneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconiosis' $'pneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconiosisoinoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'mm' $'mm'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'pneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosis' $'pneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'pneumonoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosis' $'pneumonoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisoinoconaclovocicbaliscipababaccabadabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'abaad' $'abaadaaba'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'pneumonoacabadabaccababapicsilicovolcanoconiosis' $'pneumonoacabadabaccababapicsilicovolcanoconiosisoinoconaclovociliscipababaccabadabacaonomuenp'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'pneumonoultramicroscopicsilicovconiosis' $'pneumonoultramicroscopicsilicovconiosisoinocvociliscipocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'pnababascopicsilicovolcanoconiosis' $'pnababascopicsilicovolcanoconiosisoinoconaclovociliscipocsababanp'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'abca' $'abcacba'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'zzabaazabacacbadabacabayzzz' $'zzabaazabacacbadabacabayzzzyabacabadabcacabazaabazz'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'raabacabaecar' $'raabacabaecaraceabacabaar'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'bbaracababecarc' $'bbaracababecarcracebabacarabb'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'pneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosis' $'pneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'mmm' $'mmm'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'babbc' $'babbcbbab'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'pneumonoultramicroscoabacabadabaccababapicsilabcicbabadovolcanoconiosis' $'pneumonoultramicroscoabacabadabaccababapicsilabcicbabadovolcanoconiosisoinoconaclovodababcicbaliscipababaccabadabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'mmmlicovolcanoconiosis' $'mmmlicovolcanoconiosisoinoconaclovocilmmm'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'abaadd' $'abaaddaaba'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'azzabaazyzzz' $'azzabaazyzzzyzaabazza'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'pnababascopicsilicovolcaanoconiosis' $'pnababascopicsilicovolcaanoconiosisoinoconaaclovociliscipocsababanp'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'rababecrar' $'rababecrarcebabar'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'pnebaabacabadabaccabaadaaabumonoultramicroscopicsilicovconiosis' $'pnebaabacabadabaccabaadaaabumonoultramicroscopicsilicovconiosisoinocvociliscipocsorcimartluonomubaaadaabaccabadabacabaabenp'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'rpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecar' $'rpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecaracecasisoinoconaclovocicbaliscipababaccabadabacabaocsorcimartluonomuenpr'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'apneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconiosisb' $'apneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconiosisbsisoinoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'ppneumonoacabadabaccababapicsilicovolcanoconiosis' $'ppneumonoacabadabaccababapicsilicovolcanoconiosisoinoconaclovociliscipababaccabadabacaonomuenpp'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'mmmlicovolcanoconiosiabcas' $'mmmlicovolcanoconiosiabcasacbaisoinoconaclovocilmmm'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'pneumonoultramicroscoabioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoconiosis' $'pneumonoultramicroscoabioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoconiosisoinoconaclovociliscsisoinocvociliscipocsorcimartluonomuenpipababaccabadabacaoibaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'pneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosis' $'pneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccomuenpdabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'racabbabecar' $'racabbabecaracebabbacar'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'aaaa' $'aaaa'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'apneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconniosisb' $'apneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconniosisbsisoinnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'pnababamicrosopicsilicovolcanoconiosis' $'pnababamicrosopicsilicovolcanoconiosisoinoconaclovocilisciposorcimababanp'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'pneumonoultramicroscoabiacaracababecarbadabaccababapicsilicovolcanoconiosiabcas' $'pneumonoultramicroscoabiacaracababecarbadabaccababapicsilicovolcanoconiosiabcasacbaisoinoconaclovociliscipababaccabadabracebabacaracaibaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'d' $'d'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'apneumonoultramicroscopicsilicovconiosis' $'apneumonoultramicroscopicsilicovconiosisoinocvociliscipocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'rpneumoncoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecar' $'rpneumoncoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecaracecasisoinoconaclovocicbaliscipababaccabadabacabaocsorcimartluocnomuenpr'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'mmpneumonoultramicroscoabioacabadabaccababapicsilicovolcanooniosis' $'mmpneumonoultramicroscoabioacabadabaccababapicsilicovolcanooniosisoinoonaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpmm'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'zzzabaacabadabacabammmlicovolcanoconiosiabcas' $'zzzabaacabadabacabammmlicovolcanoconiosiabcasacbaisoinoconaclovocilmmmabacabadabacaabazzz'
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'aaaaabab' $'aaaaababaaaaa'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'zzzabaacababdabazyzzz' $'zzzabaacababdabazyzzzyzabadbabacaabazzz'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'pneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosis' $'pneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'zzzabaacababdababaadazyzzz' $'zzzabaacababdababaadazyzzzyzadaababadbabacaabazzz'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'babbbc' $'babbbcbbbab'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'pneumonoultramicroscoabiacaracababecarbadabaccilicovolcanoconiosiabcas' $'pneumonoultramicroscoabiacaracababecarbadabaccilicovolcanoconiosiabcasacbaisoinoconaclovociliccabadabracebabacaracaibaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'babbcabca' $'babbcabcacbacbbab'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'ababad' $'ababadababa'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'babbcabcad' $'babbcabcadacbacbbab'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'abacacbadabacaaba' $'abacacbadabacaabaacabadabcacaba'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'pneumonoultramicroscopicsilicovolcnanoconiosis' $'pneumonoultramicroscopicsilicovolcnanoconiosisoinoconanclovociliscipocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'pneuababadmonoultramicroscopicsilicovconiosis' $'pneuababadmonoultramicroscopicsilicovconiosisoinocvociliscipocsorcimartluonomdababauenp'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'dd' $'dd'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'abbcabpneumonoultramicroscoabiacabadabaccababapicsilicovolcanoconiosiscad' $'abbcabpneumonoultramicroscoabiacabadabaccababapicsilicovolcanoconiosiscadacsisoinoconaclovociliscipababaccabadabacaibaocsorcimartluonomuenpbacbba'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'apneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisb' $'apneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisbsisoinoconsisoinoconaclovociliscipocsorcimababanpaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'baabacabca' $'baabacabcacbacabaab'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'raceacar' $'raceacaracaecar'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'zzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosisz' $'zzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazz'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'apneumonoultramicroscoabioacabadabaccababapicsilibaad' $'apneumonoultramicroscoabioacabadabaccababapicsilibaadaabiliscipababaccabadabacaoibaocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'pneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosis' $'pneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisoimnoconaclovocisisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpliscipababaccabadabacaoibaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'pppneumonoacabadabaccababapicsilicovolcanoconiosisneumonoacabadabaccababapicsilicovolcanoconiosis' $'pppneumonoacabadabaccababapicsilicovolcanoconiosisneumonoacabadabaccababapicsilicovolcanoconiosisoinoconaclovociliscipababaccabadabacaonomuensisoinoconaclovociliscipababaccabadabacaonomuenppp'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'bbbabbbc' $'bbbabbbcbbbabbb'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'mmpnababamicroscopicsilicovolcanoconiosisP' $'mmpnababamicroscopicsilicovolcanoconiosisPsisoinoconaclovociliscipocsorcimababanpmm'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'pneumonoultramicroscoabracabbabecarioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoconiosis' $'pneumonoultramicroscoabracabbabecarioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoconiosisoinoconaclovociliscsisoinocvociliscipocsorcimartluonomuenpipababaccabadabacaoiracebabbacarbaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'aa' $'aa'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'ppneumonoacabadabaccababapicsilicovoilcanoconiosis' $'ppneumonoacabadabaccababapicsilicovoilcanoconiosisoinoconacliovociliscipababaccabadabacaonomuenpp'
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'UBI' $'UBIBU'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'UBIracabaacabadabacababcaecarI' $'UBIracabaacabadabacababcaecarIraceacbabacabadabacaabacarIBU'
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'pneumonoacabadabaccababapicsilicovolcis' $'pneumonoacabadabaccababapicsilicovolcisiclovociliscipababaccabadabacaonomuenp'
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'aaaaabzzabaazyzzzab' $'aaaaabzzabaazyzzzabazzzyzaabazzbaaaaa'
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'WXcKAI' $'WXcKAIAKcXW'
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'rar' $'rar'
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'bbabad' $'bbabadababb'
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'pneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaapneumonoultramicroscopicsilicovconiosislcanoconiosis' $'pneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaapneumonoultramicroscopicsilicovconiosislcanoconiosisoinoconaclsisoinocvociliscipocsorcimartluonomuenpaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'pneumonaaaaoacabadabaccababapicsilicovolcis' $'pneumonaaaaoacabadabaccababapicsilicovolcisiclovociliscipababaccabadabacaoaaaanomuenp'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'baabaacabadabcabaccabab' $'baabaacabadabcabaccababaccabacbadabacaabaab'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'abacabadaabaccaba' $'abacabadaabaccabaadabacaba'
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'apneumonoultramicrovolcanoconiosisnoconoiosisb' $'apneumonoultramicrovolcanoconiosisnoconoiosisbsisoionoconsisoinoconaclovorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'pneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicsilicovolcanoconiosis' $'pneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicsilicovolcanoconiosisoinoconaclovociliscipabazsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzbaccabadaboacaonomuenp'
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'aba' $'aba'
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'apneunmonoultramisclibaad' $'apneunmonoultramisclibaadaabilcsimartluonomnuenpa'
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'bc' $'bcb'
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'UBIzzabaazyzzz' $'UBIzzabaazyzzzyzaabazzIBU'
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'abacabaaaabdabacc' $'abacabaaaabdabaccabadbaaaabacaba'
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'zzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmlicovolcanoconiosiabcas' $'zzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmlicovolcanoconiosiabcasacbaisoinoconaclovocilmmmabsiclovociliscipababaccabadabacaonomuenpacabadabacaabazzz'
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'add' $'adda'
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'mmpnababamicroscopicsilcicovolcanoconiosisP' $'mmpnababamicroscopicsilcicovolcanoconiosisPsisoinoconaclovocicliscipocsorcimababanpmm'
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'rabaabecrar' $'rabaabecrarcebaabar'
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'racabbar' $'racabbarabbacar'
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'rapneumonoacabadabaccababapicsilicovolcisr' $'rapneumonoacabadabaccababapicsilicovolcisrsiclovociliscipababaccabadabacaonomuenpar'
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'pneumonoacabadabaccababapicsiliecovolcanoconiosis' $'pneumonoacabadabaccababapicsiliecovolcanoconiosisoinoconaclovoceiliscipababaccabadabacaonomuenp'
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'rrar' $'rrarr'
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'mmmlicovolcanoconiosiabcaracabbars' $'mmmlicovolcanoconiosiabcaracabbarsrabbacaracbaisoinoconaclovocilmmm'
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'apneumonoultramicroscozzabaazabacacbadabacabayzzzabioacabadabaccababapicsilibad' $'apneumonoultramicroscozzabaazabacacbadabacabayzzzabioacabadabaccababapicsilibadabiliscipababaccabadabacaoibazzzyabacabadabcacabazaabazzocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'aracabbpneumonoultramicroscoabioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoconiosisabecar' $'aracabbpneumonoultramicroscoabioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoconiosisabecaracebasisoinoconaclovociliscsisoinocvociliscipocsorcimartluonomuenpipababaccabadabacaoibaocsorcimartluonomuenpbbacara'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'apneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaad' $'apneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaadaabiliscabacabadabacabaipababaccabsisoinoconaclovociliscipocsorcimartluonomuenpabdabacaoibaocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'rpneumoncoultramicroscoabacabadabaccababapicsbaabaacabadabcabaccababilabcicovolcanoconiosisacecar' $'rpneumoncoultramicroscoabacabadabaccababapicsbaabaacabadabcabaccababilabcicovolcanoconiosisacecaracecasisoinoconaclovocicbalibabaccabacbadabacaabaabscipababaccabadabacabaocsorcimartluocnomuenpr'
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'raracecarcabaacabadabacabaecar' $'raracecarcabaacabadabacabaecaraceabacabadabacaabacracecarar'
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'pneumonoultramicroscoabioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsailicovolcanoconiosis' $'pneumonoultramicroscoabioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsailicovolcanoconiosisoinoconaclovociliascsisoinocvociliscipocsorcimartluonomuenpipababaccabadabacaoibaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'pneumonoultramicroscopicsilicovolcanoaosis' $'pneumonoultramicroscopicsilicovolcanoaosisoaonaclovociliscipocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'abba' $'abba'
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'pnoeumonoultramicroscoabacabadabaccababapicsilabcicbabadovolcanoconiosis' $'pnoeumonoultramicroscoabacabadabaccababapicsilabcicbabadovolcanoconiosisoinoconaclovodababcicbaliscipababaccabadabacabaocsorcimartluonomueonp'
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'aaabababbaracababecarc' $'aaabababbaracababecarcracebabacarabbababaaa'
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'racababecaar' $'racababecaaraacebabacar'
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'rpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanobabbcconiosisacecar' $'rpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanobabbcconiosisacecaracecasisoinoccbbabonaclovocicbaliscipababaccabadabacabaocsorcimartluonomuenpr'
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'baabacabadabcabacaab' $'baabacabadabcabacaabaacabacbadabacabaab'
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'pneumonoultramicroscoabacabadabaccababapicsilabcimcovolcanoconiosis' $'pneumonoultramicroscoabacabadabaccababapicsilabcimcovolcanoconiosisoinoconaclovocmicbaliscipababaccabadabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'zzzabaacabbabdabazyzzz' $'zzzabaacabbabdabazyzzzyzabadbabbacaabazzz'
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'mmmlirababecrarcovolcanoconiosiabcaracabbars' $'mmmlirababecrarcovolcanoconiosiabcaracabbarsrabbacaracbaisoinoconaclovocrarcebabarilmmm'
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'ammmlicovolcanoconiosiabcasb' $'ammmlicovolcanoconiosiabcasbsacbaisoinoconaclovocilmmma'
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'babba' $'babbab'
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'pneumonoultramiroscopicsilicovolcanoaosis' $'pneumonoultramiroscopicsilicovolcanoaosisoaonaclovociliscipocsorimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'pneumonoultramirbadabaccababapicsilicovolcanoconiosiabcas' $'pneumonoultramirbadabaccababapicsilicovolcanoconiosiabcasacbaisoinoconaclovociliscipababaccabadabrimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'bbaracabaabacabadabcabacbaabaacabadabcabaccababcabaadaaabbabecarc' $'bbaracabaabacabadabcabacbaabaacabadabcabaccababcabaadaaabbabecarcracebabbaaadaabacbabaccabacbadabacaabaabcabacbadabacabaabacarabb'
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'raceacrpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecardr' $'raceacrpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecardracecasisoinoconaclovocicbaliscipababaccabadabacabaocsorcimartluonomuenprcaecar'
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'rababecraar' $'rababecraarcebabar'
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'canoconiosisnoconoiosisb' $'canoconiosisnoconoiosisbsisoionoconsisoinoconac'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'abaaabacabadabacaba' $'abaaabacabadabacabaaaba'
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'mmpnababamicroscopicsilicovzzabaazyzzzolcanoconiosisP' $'mmpnababamicroscopicsilicovzzabaazyzzzolcanoconiosisPsisoinoconaclozzzyzaabazzvociliscipocsorcimababanpmm'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'rabaecraar' $'rabaecraarceabar'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'pppneumonoacabadabaccababapicsilicovolcanoconiosisneumonoacapbadabaccababapicsilicovolcanoconiosis' $'pppneumonoacabadabaccababapicsilicovolcanoconiosisneumonoacapbadabaccababapicsilicovolcanoconiosisoinoconaclovociliscipababaccabadabpacaonomuensisoinoconaclovociliscipababaccabadabacaonomuenppp'
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'pnevolcanocoabcaniobabbcabcadsi' $'pnevolcanocoabcaniobabbcabcadsisdacbacbbaboinacbaoconaclovenp'
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'abacabadaaabacaba' $'abacabadaaabacabaaadabacaba'
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'bbaracababebaabacabcacarc' $'bbaracababebaabacabcacarcracacbacabaabebabacarabb'
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'babbcbc' $'babbcbcbbab'
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'pneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacabaabacabadabaccabaadaaabnoconiosisabaccababapicsilabcicovolcanoconiosis' $'pneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacabaabacabadabaccabaadaaabnoconiosisabaccababapicsilabcicovolcanoconiosisoinoconaclovocicbaliscipababaccabasisoinoconbaaadaabaccabadabacabaabacaaalovociliscizzzyzaabacabadabacaabazzzpababaccomuenpdabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'pppneumonoacabadabaccababapicsilicovolcanoconiocovolcanoconiosis' $'pppneumonoacabadabaccababapicsilicovolcanoconiocovolcanoconiosisoinoconaclovocoinoconaclovociliscipababaccabadabacaonomuenppp'
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'abaaabacabadabacaaba' $'abaaabacabadabacaabaacabadabacabaaaba'
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'pnev' $'pnevenp'
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'pneumonoultramicroscopicsilicovconiois' $'pneumonoultramicroscopicsilicovconioisioinocvociliscipocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'yzzzabaacabadabacabaazyzzz' $'yzzzabaacabadabacabaazyzzzyzaabacabadabacaabazzzy'
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'mmmm' $'mmmm'
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'apneumonoultramicrpneumonoacabadabaccababapicsiliecovolcanoconiosisoscopicsilimmcovconiosis' $'apneumonoultramicrpneumonoacabadabaccababapicsiliecovolcanoconiosisoscopicsilimmcovconiosisoinocvocmmiliscipocsosisoinoconaclovoceiliscipababaccabadabacaonomuenprcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicsilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosis' $'pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicsilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababacsisoinoconaclovociliscipabazsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzbaccabadaboacaonomuenpcomuenpdabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'baabacabadabaccabaadaaaab' $'baabacabadabaccabaadaaaabaaaadaabaccabadabacabaab'
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'pneumonoultramicroscoabacabadabaccababapicsilabcimcovolcanoconaaaaioabacabaaaabdabaccsis' $'pneumonoultramicroscoabacabadabaccababapicsilabcimcovolcanoconaaaaioabacabaaaabdabaccsisccabadbaaaabacabaoiaaaanoconaclovocmicbaliscipababaccabadabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'baabacabadabaccabaadaaaaab' $'baabacabadabaccabaadaaaaabaaaaadaabaccabadabacabaab'
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'abaca' $'abacaba'
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'pneumonoultramicroscoabacabadabaccababapicsilabcimcovolcanocon' $'pneumonoultramicroscoabacabadabaccababapicsilabcimcovolcanoconaclovocmicbaliscipababaccabadabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'pneumonoultramicroscoasbacabadabaccababapicsilabcimcovolcanocon' $'pneumonoultramicroscoasbacabadabaccababapicsilabcimcovolcanoconaclovocmicbaliscipababaccabadabacabsaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'mmpnababamicroscopicsilicovzzabzzolcanoconiosisP' $'mmpnababamicroscopicsilicovzzabzzolcanoconiosisPsisoinoconaclozzbazzvociliscipocsorcimababanpmm'
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'baabba' $'baabbaab'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'rpneumoncoultramicroscoabacabadabaccababapicsbaabaacabadabcabaccababpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaapneumonoultramicroscopicsilicovconiosislcanoconiosis' $'rpneumoncoultramicroscoabacabadabaccababapicsbaabaacabadabcabaccababpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaapneumonoultramicroscopicsilicovconiosislcanoconiosisoinoconaclsisoinocvociliscipocsorcimartluonomuenpaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpbabaccabacbadabacaabaabscipababaccabadabacabaocsorcimartluocnomuenpr'
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'zzabaazabacacbadabacabazz' $'zzabaazabacacbadabacabazzabacabadabcacabazaabazz'
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'apneumonoultramicroscoabioacabadabaaaaaaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisb' $'apneumonoultramicroscoabioacabadabaaaaaaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisbsisoinoconsisoinoconaclovociliscipocsorcimababanpaclovociliscipababaccaaaaaabadabacaoibaocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'pnababascopicspneumonoultramicroscopicsilicovolcanoaosisilicovolcanocoosis' $'pnababascopicspneumonoultramicroscopicsilicovolcanoaosisilicovolcanocoosisooconaclovocilisisoaonaclovociliscipocsorcimartluonomuenpscipocsababanp'
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'pneumonoultramicroscoabiacaracabazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszbecarbadabaccilicovolcanoconiosiabcas' $'pneumonoultramicroscoabiacaracabazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszbecarbadabaccilicovolcanoconiosiabcasacbaisoinoconaclovociliccabadabracebzsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzabacaracaibaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'abbaa' $'abbaabba'
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'zzzzz' $'zzzzz'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'baacbacabadabaccabaadaaaab' $'baacbacabadabaccabaadaaaabaaaadaabaccabadabacabcaab'
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'apneuapneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisbmonoultramicroscozzabaazabacacbadabacabayzzzabioacabadabaccababapicsilibad' $'apneuapneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisbmonoultramicroscozzabaazabacacbadabacabayzzzabioacabadabaccababapicsilibadabiliscipababaccabadabacaoibazzzyabacabadabcacabazaabazzocsorcimartluonombsisoinoconsisoinoconaclovociliscipocsorcimababanpaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpauenpa'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'IuyepBB' $'IuyepBBpeyuI'
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'aapneumonoultranmicroscopicasialicovolcanoconiosis' $'aapneumonoultranmicroscopicasialicovolcanoconiosisoinoconaclovocilaisacipocsorcimnartluonomuenpaa'
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'abaaabacabadabacabazzzazyzzz' $'abaaabacabadabacabazzzazyzzzyzazzzabacabadabacabaaaba'
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'amma' $'amma'
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'abacabadabaaccaba' $'abacabadabaaccabaccaabadabacaba'
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'baabaacabadabcabacbaabbacabab' $'baabaacabadabcabacbaabbacababacabbaabcabacbadabacaabaab'
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'UBUI' $'UBUIUBU'
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'zzzabaacabammpnababamicroscopicsilicovzzabzzolcanoconiosisPbdababaadazyzzz' $'zzzabaacabammpnababamicroscopicsilicovzzabzzolcanoconiosisPbdababaadazyzzzyzadaababadbPsisoinoconaclozzbazzvociliscipocsorcimababanpmmabacaabazzz'
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'zzzabaacabbabdabazabzyzzz' $'zzzabaacabbabdabazabzyzzzyzbazabadbabbacaabazzz'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'abacabadabaaccacbaa' $'abacabadabaaccacbaabcaccaabadabacaba'
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'raddar' $'raddar'
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'pneumonoultramicroscoasbacabadrpneumoncoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecarabaccababapicsilabcimcocanocon' $'pneumonoultramicroscoasbacabadrpneumoncoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecarabaccababapicsilabcimcocanoconacocmicbaliscipababaccabaracecasisoinoconaclovocicbaliscipababaccabadabacabaocsorcimartluocnomuenprdabacabsaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'abacaa' $'abacaacaba'
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'pneevolcanoconiosi' $'pneevolcanoconiosisoinoconacloveenp'
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'pneuababadmonoultramicroscopicsilrababecaricovconiosis' $'pneuababadmonoultramicroscopicsilrababecaricovconiosisoinocvociracebabarliscipocsorcimartluonomdababauenp'
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'reabaecraarbaad' $'reabaecraarbaadaabraarceabaer'
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'pneumonoultramicnroscoabacabadabaccababapicsilabcicbabadovolcanoconiosis' $'pneumonoultramicnroscoabacabadabaccababapicsilabcicbabadovolcanoconiosisoinoconaclovodababcicbaliscipababaccabadabacabaocsorncimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'pneumonoacabadacbaccababapicsiliecovolcanoconiosis' $'pneumonoacabadacbaccababapicsiliecovolcanoconiosisoinoconaclovoceiliscipababaccabcadabacaonomuenp'
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'pneumonoultramicroscoasbacabadabaccababapibcimcovolcanocon' $'pneumonoultramicroscoasbacabadabaccababapibcimcovolcanoconaclovocmicbipababaccabadabacabsaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'pneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzizicsilicovolaaacanoconiosis' $'pneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzizicsilicovolaaacanoconiosisoinoconacaaalovociliscizizzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'ddbaabacabadabcabacaab' $'ddbaabacabadabcabacaabaacabacbadabacabaabdd'
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'aaabababbaracabapneumonoultramicrpneumonoacaebadabaccababapicsiliecovolcanoconiosisoscopicsiblimmcovabaadconiosiscarc' $'aaabababbaracabapneumonoultramicrpneumonoacaebadabaccababapicsiliecovolcanoconiosisoscopicsiblimmcovabaadconiosiscarcracsisoinocdaabavocmmilbiscipocsosisoinoconaclovoceiliscipababaccabadabeacaonomuenprcimartluonomuenpabacarabbababaaa'
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'pnevoaapneumonoultranmicroscopicasialicovolcanoconiosiscanoconiosi' $'pnevoaapneumonoultranmicroscopicasialicovolcanoconiosiscanoconiosisoinoconacsisoinoconaclovocilaisacipocsorcimnartluonomuenpaaovenp'
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'baabacabbadabaccabaadaaaab' $'baabacabbadabaccabaadaaaabaaaadaabaccabadabbacabaab'
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'mmmlicovolcanoconiosiabccaracabbars' $'mmmlicovolcanoconiosiabccaracabbarsrabbacaraccbaisoinoconaclovocilmmm'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'baadcbacabadabaccabaadaaaab' $'baadcbacabadabaccabaadaaaabaaaadaabaccabadabacabcdaab'
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'pnevoaapneumonoultranmicroscopicasialicovolcanoconioosiscanoconiosi' $'pnevoaapneumonoultranmicroscopicasialicovolcanoconioosiscanoconiosisoinoconacsisooinoconaclovocilaisacipocsorcimnartluonomuenpaaovenp'
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'rrababecrar' $'rrababecrarcebabarr'
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'abacabadaabaccaaapneumonoultranmicroscopicsilicovolcanoconiosisba' $'abacabadaabaccaaapneumonoultranmicroscopicsilicovolcanoconiosisbabsisoinoconaclovociliscipocsorcimnartluonomuenpaaaccabaadabacaba'
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'mmpcnababamicroscopicsilicovzzabzzolcanoconiosisP' $'mmpcnababamicroscopicsilicovzzabzzolcanoconiosisPsisoinoconaclozzbazzvociliscipocsorcimababancpmm'
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'RgxE' $'RgxExgR'
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'abaadracababecadrd' $'abaadracababecadrdacebabacardaaba'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'abacacbadabacabcababaad' $'abacacbadabacabcababaadaababacbacabadabcacaba'
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'pneumonoultrpneumonoultramiroscommpnababamicroscopicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoabacabadababacaaaccababapicsilabcimcovolcanocon' $'pneumonoultrpneumonoultramiroscommpnababamicroscopicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoabacabadababacaaaccababapicsilabcimcovolcanoconaclovocmicbaliscipababaccaaacababadabacabaocsorcimasisoaonaclovociliscipPsisoinoconaclovociliscipocsorcimababanpmmocsorimartluonomuenprtluonomuenp'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'abd' $'abdba'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'rpneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdar' $'rpneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdaradsisoimnoconaclovocisisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpliscipababaccabadabacaoibaocsorcimartluonomuenpr'
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'pneumonoultramicroscoabacabadabaccababapicsilabcimcovolcaabacabadaaabacabaconiosis' $'pneumonoultramicroscoabacabadabaccababapicsilabcimcovolcaabacabadaaabacabaconiosisoinocabacabaaadabacabaaclovocmicbaliscipababaccabadabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'bababacabca' $'bababacabcacbacababab'
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'pneumonoultramicroscoabacabadabaccababapicsilabcimcovolcaabacabadbbabadaaabacabaconiosis' $'pneumonoultramicroscoabacabadabaccababapicsilabcimcovolcaabacabadbbabadaaabacabaconiosisoinocabacabaaadababbdabacabaaclovocmicbaliscipababaccabadabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicspneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosis' $'pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicspneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababacsisoinoconaclovocilisisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccomuenpdabacabaocsorcimartluonomuenpscipabazsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzbaccabadaboacaonomuenpcomuenpdabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'pneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovoolaaacanoconiosisabaccababapicsilabcicovolcanoconiosis' $'pneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovoolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisoinoconaclovocicbaliscipababaccabasisoinoconacaaaloovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'pneumonoultramicnroscoabacababadovolcanoconiosis' $'pneumonoultramicnroscoabacababadovolcanoconiosisoinoconaclovodababacabaocsorncimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'pppneumonoacabadabaccababapicsilicovolcanocoiniosisneumonoacabadabaccababapicsilicovolcanoconiosis' $'pppneumonoacabadabaccababapicsilicovolcanocoiniosisneumonoacabadabaccababapicsilicovolcanoconiosisoinoconaclovociliscipababaccabadabacaonomuensisoinioconaclovociliscipababaccabadabacaonomuenppp'
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'rrmmmlicovolcanoconiosiabcaracabbarsababecrar' $'rrmmmlicovolcanoconiosiabcaracabbarsababecrarcebabasrabbacaracbaisoinoconaclovocilmmmrr'
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'aapneunmonoultramisclibaaddd' $'aapneunmonoultramisclibaadddaabilcsimartluonomnuenpaa'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'aad' $'aadaa'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'abacabadabacaa' $'abacabadabacaacabadabacaba'
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'apneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconicosisb' $'apneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconicosisbsisocinoconsisoinoconaclovociliscipocsorcimababanpaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'pneumonoultramicroscoabioaacabadabaccababapicsilicovolcanoconmiosis' $'pneumonoultramicroscoabioaacabadabaccababapicsilicovolcanoconmiosisoimnoconaclovociliscipababaccabadabacaaoibaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'zzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmlicovolcanoconiosiabca' $'zzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmlicovolcanoconiosiabcacbaisoinoconaclovocilmmmabsiclovociliscipababaccabadabacaonomuenpacabadabacaabazzz'
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'rpneumonoultramicroscoabacasbadabaccababapicsilabcicovolcanobabbcconiosisacecar' $'rpneumonoultramicroscoabacasbadabaccababapicsilabcicovolcanobabbcconiosisacecaracecasisoinoccbbabonaclovocicbaliscipababaccabadabsacabaocsorcimartluonomuenpr'
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'abacabadabaaccrpneumoncoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecar' $'abacabadabaaccrpneumoncoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecaracecasisoinoconaclovocicbaliscipababaccabadabacabaocsorcimartluocnomuenprccaabadabacaba'
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'pnn' $'pnnp'
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'canoconiosisnoconoiommmmsisb' $'canoconiosisnoconoiommmmsisbsismmmmoionoconsisoinoconac'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'rpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanocosniosisacecar' $'rpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanocosniosisacecaracecasisoinsoconaclovocicbaliscipababaccabadabacabaocsorcimartluonomuenpr'
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $'bbarbabecarc' $'bbarbabecarcracebabrabb'
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'apneumonoultramicbbaracababecarcbadabaaaaaaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisb' $'apneumonoultramicbbaracababecarcbadabaaaaaaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisbsisoinoconsisoinoconaclovociliscipocsorcimababanpaclovociliscipababaccaaaaaabadabcracebabacarabbcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'raacababecar' $'raacababecaracebabacaar'
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'pneumonoultramiacroscoabacabadabaccababapicsilabcimcovolcanoconiosis' $'pneumonoultramiacroscoabacabadabaccababapicsilabcimcovolcanoconiosisoinoconaclovocmicbaliscipababaccabadabacabaocsorcaimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'abacabaaaabdazzabaazyzzzbacc' $'abacabaaaabdazzabaazyzzzbaccabzzzyzaabazzadbaaaabacaba'
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'UBIzzbabaazyzzz' $'UBIzzbabaazyzzzyzaababzzIBU'
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'pneumonoacabadabaccababapicsiliecovolcanoconiosais' $'pneumonoacabadabaccababapicsiliecovolcanoconiosaisiasoinoconaclovoceiliscipababaccabadabacaonomuenp'
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'zzabaazabacacbaadabacabazz' $'zzabaazabacacbaadabacabazzabacabadaabcacabazaabazz'
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'apneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnpneumonoultramicroscoabacabadabaccababapicsilicovolcanoconiosisoconiosisb' $'apneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnpneumonoultramicroscoabacabadabaccababapicsilicovolcanoconiosisoconiosisbsisoinocosisoinoconaclovociliscipababaccabadabacabaocsorcimartluonomuenpnsisoinoconaclovociliscipocsorcimababanpaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $'pneuababadmonoultramicrosis' $'pneuababadmonoultramicrosisorcimartluonomdababauenp'
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'mmpnababamiicroscopicsilicovzzabaazyzzzolcanoconiosisP' $'mmpnababamiicroscopicsilicovzzabaazyzzzolcanoconiosisPsisoinoconaclozzzyzaabazzvociliscipocsorciimababanpmm'
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'abacabadabcaccaba' $'abacabadabcaccabaccacbadabacaba'
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'pneumonoultrazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszbadabaccababapicsilabcimcovolcanoconn' $'pneumonoultrazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszbadabaccababapicsilabcimcovolcanoconnoconaclovocmicbaliscipababaccabadabzsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzartluonomuenp'
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'baabacabadabcabaccabaadaaabpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicsilicovolcanoconiosis' $'baabacabadabcabaccabaadaaabpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicsilicovolcanoconiosisoinoconaclovociliscipabazsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzbaccabadaboacaonomuenpbaaadaabaccabacbadabacabaab'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'zzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadasilicovolcanoconmiosisz' $'zzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadasilicovolcanoconmiosiszsisoimnoconaclovocilisadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazz'
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'rdracabbabecarar' $'rdracabbabecararacebabbacardr'
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'rpneumoncoultramicroscoabacabadabaccababapicsilabciacovolcanoconiosisacecar' $'rpneumoncoultramicroscoabacabadabaccababapicsilabciacovolcanoconiosisacecaracecasisoinoconaclovocaicbaliscipababaccabadabacabaocsorcimartluocnomuenpr'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'apneumonoultramicroscoabacabadabaccababapicsilabcimcovolcanoconiosisbacabadabacaba' $'apneumonoultramicroscoabacabadabaccababapicsilabcimcovolcanoconiosisbacabadabacabadabacabsisoinoconaclovocmicbaliscipababaccabadabacabaocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaczcababapicsilicovolcanoconmiosiszabapicspneumonoultramicroscoabacabaddpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconpneumonopneumonoacabadabaccababapicsilicovolcisultramicroscoabioacabadabaccababapicsilicovolcanoconiosisiosis' $'pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaczcababapicsilicovolcanoconmiosiszabapicspneumonoultramicroscoabacabaddpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconpneumonopneumonoacabadabaccababapicsilicovolcisultramicroscoabioacabadabaccababapicsilicovolcanoconiosisiosisoisisoinoconaclovociliscipababaccabadabacaoibaocsorcimartlusiclovociliscipababaccabadabacaonomuenponomuenpnoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababacsisoinoconaclovocilisisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccomuenpddabacabaocsorcimartluonomuenpscipabazsisoimnoconaclovociliscipababaczcabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzbaccabadaboacaonomuenpcomuenpdabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'ddbaabacabadabcabacaaab' $'ddbaabacabadabcabacaaabaaacabacbadabacabaabdd'
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'aceacar' $'aceacaracaeca'
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'abacabadabacaaabacabadaaabacaba' $'abacabadabacaaabacabadaaabacabaaadabacabaaacabadabacaba'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'pneumonoultrpneumonoultramiroscommpnababamicroscopicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoabacabadababacaaaccababapicsilabcimcovolcaanocon' $'pneumonoultrpneumonoultramiroscommpnababamicroscopicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoabacabadababacaaaccababapicsilabcimcovolcaanoconaaclovocmicbaliscipababaccaaacababadabacabaocsorcimasisoaonaclovociliscipPsisoinoconaclovociliscipocsorcimababanpmmocsorimartluonomuenprtluonomuenp'
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'zzzaraddarabazabzyzzz' $'zzzaraddarabazabzyzzzyzbazabaraddarazzz'
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'abbacacbadabacabcababaad' $'abbacacbadabacabcababaadaababacbacabadabcacabba'
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'apneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconniabaacabadabacabaosisb' $'apneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconniabaacabadabacabaosisbsisoabacabadabacaabainnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'abacabadaaabaaaaaabzzabaazyzzzabcaba' $'abacabadaaabaaaaaabzzabaazyzzzabcabacbazzzyzaabazzbaaaaaabaaadabacaba'
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'pneumonoultramicroscoabacabadabaccababapicsilabcimcabdovolcanoconiosis' $'pneumonoultramicroscoabacabadabaccababapicsilabcimcabdovolcanoconiosisoinoconaclovodbacmicbaliscipababaccabadabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $'pneumonoultrpneumonoultramiroscommpnababamicroscopicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoababbcabcadbacabadababacaaaccababapicsilabcimcovolcaanocon' $'pneumonoultrpneumonoultramiroscommpnababamicroscopicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoababbcabcadbacabadababacaaaccababapicsilabcimcovolcaanoconaaclovocmicbaliscipababaccaaacababadabacabdacbacbbabaocsorcimasisoaonaclovociliscipPsisoinoconaclovociliscipocsorcimababanpmmocsorimartluonomuenprtluonomuenp'
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'mmmlicovolrpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanocosniosisacecarcanoconiosis' $'mmmlicovolrpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanocosniosisacecarcanoconiosisoinoconacracecasisoinsoconaclovocicbaliscipababaccabadabacabaocsorcimartluonomuenprlovocilmmm'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'pnnn' $'pnnnp'
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'pneumonoultramicroscoabracabbabecarioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoco' $'pneumonoultramicroscoabracabbabecarioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoconaclovociliscsisoinocvociliscipocsorcimartluonomuenpipababaccabadabacaoiracebabbacarbaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'pneumonoultrpneumonoultramiroscommpnababamracabaacabadabacabaecaricpnababascopicspneumonoultramicroscopicsilicovolcanoaosisilicovolcanocoosisroscopicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoabacabadababacaaaccababapicovolcaanocon' $'pneumonoultrpneumonoultramiroscommpnababamracabaacabadabacabaecaricpnababascopicspneumonoultramicroscopicsilicovolcanoaosisilicovolcanocoosisroscopicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoabacabadababacaaaccababapicovolcaanoconaaclovocipababaccaaacababadabacabaocsorcimasisoaonaclovociliscipPsisoinoconaclovociliscipocsorsisooconaclovocilisisoaonaclovociliscipocsorcimartluonomuenpscipocsababanpciraceabacabadabacaabacarmababanpmmocsorimartluonomuenprtluonomuenp'
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'zzzabaacabadabacapneumonoacabadabaccababapicsilicovolcissiabcas' $'zzzabaacabadabacapneumonoacabadabaccababapicsilicovolcissiabcasacbaissiclovociliscipababaccabadabacaonomuenpacabadabacaabazzz'
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'abaabbadd' $'abaabbaddabbaaba'
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'abaapneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisd' $'abaapneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisdsisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpaaba'
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'apneunmonoultramismclibaad' $'apneunmonoultramismclibaadaabilcmsimartluonomnuenpa'
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'baabacabbaad' $'baabacabbaadaabbacabaab'
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'IuyepB' $'IuyepBpeyuI'
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'bbabaabcad' $'bbabaabcadacbaababb'
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'mmmmm' $'mmmmm'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'pneumonoultramicroscoabibabecarbadabaccababapicsilicovolcanoconiosiabcas' $'pneumonoultramicroscoabibabecarbadabaccababapicsilicovolcanoconiosiabcasacbaisoinoconaclovociliscipababaccabadabracebabibaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'pneumonaaaaoacabadabaccababapicsilicobvolcis' $'pneumonaaaaoacabadabaccababapicsilicobvolcisiclovbociliscipababaccabadabacaoaaaanomuenp'
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'mmpnababamicroscsilicovolcanoconiosisP' $'mmpnababamicroscsilicovolcanoconiosisPsisoinoconaclovociliscsorcimababanpmm'
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'aaaabab' $'aaaababaaaa'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'Pdbabzzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmlicovolcanoconiosiaaaabababcad' $'PdbabzzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmlicovolcanoconiosiaaaabababcadacbababaaaaisoinoconaclovocilmmmabsiclovociliscipababaccabadabacaonomuenpacabadabacaabazzzbabdP'
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'pneumonoultramicroscoabracabbabecarioacabadabaccaabacacbadabacaababoabapipneumonoultramicroscopicsilicovconiosiscsilicovolcansoco' $'pneumonoultramicroscoabracabbabecarioacabadabaccaabacacbadabacaababoabapipneumonoultramicroscopicsilicovconiosiscsilicovolcansocosnaclovociliscsisoinocvociliscipocsorcimartluonomuenpipabaobabaacabadabcacabaaccabadabacaoiracebabbacarbaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'apneumonoultramicroscoabioacabadabaccababapicsiosisb' $'apneumonoultramicroscoabioacabadabaccababapicsiosisbsisoiscipababaccabadabacaoibaocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'mmmlicovolcanocpneumonoultramicroscoabacabadabaccababapicsilabcimcovolcanocononpnevolcanoconiosiiosiabcaracabbars' $'mmmlicovolcanocpneumonoultramicroscoabacabadabaccababapicsilabcimcovolcanocononpnevolcanoconiosiiosiabcaracabbarsrabbacaracbaisoiisoinoconaclovenpnonoconaclovocmicbaliscipababaccabadabacabaocsorcimartluonomuenpconaclovocilmmm'
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $'mmpcnababamiicroscopicsilicovzzabzzolcanoconiosisP' $'mmpcnababamiicroscopicsilicovzzabzzolcanoconiosisPsisoinoconaclozzbazzvociliscipocsorciimababancpmm'
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'baabaacababacacbadabacabcababaadadabcabacbaabbacabab' $'baabaacababacacbadabacabcababaadadabcabacbaabbacababacabbaabcabacbadadaababacbacabadabcacababacaabaab'
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'zzzabzzz' $'zzzabzzzbazzz'
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'rpneumonoultramicroscoabioacabadabaccababapicsilpneumonoulbtramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdar' $'rpneumonoultramicroscoabioacabadabaccababapicsilpneumonoulbtramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdaradsisoimnoconaclovocisisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartbluonomuenpliscipababaccabadabacaoibaocsorcimartluonomuenpr'
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'abbacacbadabacabpnevoaapneumonoultranmicroscopicasialicovolcanoconioosiscanoconiosicababbbabaabcadaad' $'abbacacbadabacabpnevoaapneumonoultranmicroscopicasialicovolcanoconioosiscanoconiosicababbbabaabcadaadacbaababbbabacisoinoconacsisooinoconaclovocilaisacipocsorcimnartluonomuenpaaovenpbacabadabcacabba'
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'pneumonoultramicroscoabioaacabadabaccababapicsilbicovolcanoconmiosis' $'pneumonoultramicroscoabioaacabadabaccababapicsilbicovolcanoconmiosisoimnoconaclovocibliscipababaccabadabacaaoibaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'zzzabaacabbabdabazabzzzz' $'zzzabaacabbabdabazabzzzzbazabadbabbacaabazzz'
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $'pppneumonoacabadabaccababapicsilicovolcanoconiosisneccababapicsilicovolcanoconiosis' $'pppneumonoacabadabaccababapicsilicovolcanoconiosisneccababapicsilicovolcanoconiosisoinoconaclovociliscipababaccensisoinoconaclovociliscipababaccabadabacaonomuenppp'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'apneumonoultramicroscoabioacabadabaccababapimcsilicovolcapnababamicroscopicsilicovolcanocbabadoniosisnoconiosisb' $'apneumonoultramicroscoabioacabadabaccababapimcsilicovolcapnababamicroscopicsilicovolcanocbabadoniosisnoconiosisbsisoinoconsisoinodababconaclovociliscipocsorcimababanpaclovociliscmipababaccabadabacaoibaocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'racarpneumoncoultramicroscoabacabadabaccababapicsbaabaacabadabcabaccababpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaapneumonoultramicroscopicsilicovconiosislcanoconiosisbbar' $'racarpneumoncoultramicroscoabacabadabaccababapicsbaabaacabadabcabaccababpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaapneumonoultramicroscopicsilicovconiosislcanoconiosisbbarabbsisoinoconaclsisoinocvociliscipocsorcimartluonomuenpaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpbabaccabacbadabacaabaabscipababaccabadabacabaocsorcimartluocnomuenpracar'
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'yzzzabaacabadabacaybaazyzzz' $'yzzzabaacabadabacaybaazyzzzyzaabyacabadabacaabazzzy'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $'aaaaabzzaabaazyzzzaab' $'aaaaabzzaabaazyzzzaabaazzzyzaabaazzbaaaaa'
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'pneumonoultramicrosoconmiosis' $'pneumonoultramicrosoconmiosisoimnocosorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'apneumonoultramicroscozzabaazabacacbadabacabayzzzabioaacabadabaccababapicsilibad' $'apneumonoultramicroscozzabaazabacacbadabacabayzzzabioaacabadabaccababapicsilibadabiliscipababaccabadabacaaoibazzzyabacabadabcacabazaabazzocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'pneumonoultramicrapneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaadoscopicsilicovolcanoconiosi' $'pneumonoultramicrapneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaadoscopicsilicovolcanoconiosisoinoconaclovociliscipocsodaabiliscabacabadabacabaipababaccabsisoinoconaclovociliscipocsorcimartluonomuenpabdabacaoibaocsorcimartluonomuenparcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'pneumonoultramicrosconiosis' $'pneumonoultramicrosconiosisoinocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'abammpnaaaaababamicroscsilicovolcanoconiosisP' $'abammpnaaaaababamicroscsilicovolcanoconiosisPsisoinoconaclovociliscsorcimababaaaaanpmmaba'
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'mpp' $'mppm'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'aabaad' $'aabaadaabaa'
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'pneumonoultraddarosi' $'pneumonoultraddarosisoraddartluonomuenp'
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'pneumonoultramicrosilabcimcovolcanoconaaaaioabacabaaaabdabaccsis' $'pneumonoultramicrosilabcimcovolcanoconaaaaioabacabaaaabdabaccsisccabadbaaaabacabaoiaaaanoconaclovocmicbalisorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'apneuapneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisbmonoulpneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosistramicroscozzabaazabacacbadabacabayzzzabioacabadabaccababapicsilibad' $'apneuapneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisbmonoulpneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosistramicroscozzabaazabacacbadabacabayzzzabioacabadabaccababapicsilibadabiliscipababaccabadabacaoibazzzyabacabadabcacabazaabazzocsorcimartsisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccomuenpdabacabaocsorcimartluonomuenpluonombsisoinoconsisoinoconaclovociliscipocsorcimababanpaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpauenpa'
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $'pneumonoultrazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszbadabaccababapicsilabcimacovolcanoconn' $'pneumonoultrazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszbadabaccababapicsilabcimacovolcanoconnoconaclovocamicbaliscipababaccabadabzsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzartluonomuenp'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'pneumonoultrpneumonoultramiroscommpnababamicroscoapicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoababbcabcadbacabadababacaaaccababapicsilabcimcovolcaanocon' $'pneumonoultrpneumonoultramiroscommpnababamicroscoapicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoababbcabcadbacabadababacaaaccababapicsilabcimcovolcaanoconaaclovocmicbaliscipababaccaaacababadabacabdacbacbbabaocsorcimasisoaonaclovociliscipPsisoinoconaclovociliscipaocsorcimababanpmmocsorimartluonomuenprtluonomuenp'
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'aaazzzabzaacabbabdabazabzyzzza' $'aaazzzabzaacabbabdabazabzyzzzazzzyzbazabadbabbacaazbazzzaaa'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'abpneumonoultrpneumonoultramiroscommpnababamicroscopicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoabacabadababacaaaccababapicsilabcimcovolcaanoconabbadd' $'abpneumonoultrpneumonoultramiroscommpnababamicroscopicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoabacabadababacaaaccababapicsilabcimcovolcaanoconabbaddabbanoconaaclovocmicbaliscipababaccaaacababadabacabaocsorcimasisoaonaclovociliscipPsisoinoconaclovociliscipocsorcimababanpmmocsorimartluonomuenprtluonomuenpba'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'pnababapneumonoultramiroscopicsilicovolcanoaosisosis' $'pnababapneumonoultramiroscopicsilicovolcanoaosisosisoaonaclovociliscipocsorimartluonomuenpababanp'
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'pnzzzabaacabadabacabammmlicovolcanoconiosiabcasoeumonoultramicroscoabacabadabaccababapicsilabcicbabadovolcanoconiosis' $'pnzzzabaacabadabacabammmlicovolcanoconiosiabcasoeumonoultramicroscoabacabadabaccababapicsilabcicbabadovolcanoconiosisoinoconaclovodababcicbaliscipababaccabadabacabaocsorcimartluonomueosacbaisoinoconaclovocilmmmabacabadabacaabazzznp'
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'rpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanocosniosisaceccar' $'rpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanocosniosisaceccaraccecasisoinsoconaclovocicbaliscipababaccabadabacabaocsorcimartluonomuenpr'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'pppneumonoacabadabaccababapicsilicovolcanoconiosisneumonoacapbadabaccababapicsilicovolcanocs' $'pppneumonoacabadabaccababapicsilicovolcanoconiosisneumonoacapbadabaccababapicsilicovolcanocsconaclovociliscipababaccabadabpacaonomuensisoinoconaclovociliscipababaccabadabacaonomuenppp'
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'raaacababecar' $'raaacababecaracebabacaaar'
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'babbbrpneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdarc' $'babbbrpneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdarcradsisoimnoconaclovocisisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpliscipababaccabadabacaoibaocsorcimartluonomuenprbbbab'
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'raacaebabecar' $'raacaebabecaracebabeacaar'
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'abacabadaabacaba' $'abacabadaabacabaadabacaba'
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'mmmlirababecrarcovolcainoconiosiabcaracabbars' $'mmmlirababecrarcovolcainoconiosiabcaracabbarsrabbacaracbaisoinoconiaclovocrarcebabarilmmm'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $'pneumonoupneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicspneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisltramiacroscoabacabadabaccababapicsilabcimcovolcanoconiosis' $'pneumonoupneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicspneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisltramiacroscoabacabadabaccababapicsilabcimcovolcanoconiosisoinoconaclovocmicbaliscipababaccabadabacabaocsorcaimartlsisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababacsisoinoconaclovocilisisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccomuenpdabacabaocsorcimartluonomuenpscipabazsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzbaccabadaboacaonomuenpcomuenpdabacabaocsorcimartluonomuenpuonomuenp'
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'gPHBVvlHnc' $'gPHBVvlHncnHlvVBHPg'
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'rababaecrmmmmmaar' $'rababaecrmmmmmaaraammmmmrceababar'
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'ammmlicovolcanoconiosiabcaracabbarscca' $'ammmlicovolcanoconiosiabcaracabbarsccaccsrabbacaracbaisoinoconaclovocilmmma'
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'bbaracababebaabacabcaca' $'bbaracababebaabacabcacacbacabaabebabacarabb'
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'pneumonoacabadabaccababapicsiliscovolcis' $'pneumonoacabadabaccababapicsiliscovolcisiclovocsiliscipababaccabadabacaonomuenp'
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'pabca' $'pabcacbap'
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'pneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzizicsiliconoconiosis' $'pneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzizicsiliconoconiosisoinoconociliscizizzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'pneumonoultramicroscoabacabadabaccababapicsilabcicbabadovolcanoconioabacabadaaabacabasis' $'pneumonoultramicroscoabacabadabaccababapicsilabcicbabadovolcanoconioabacabadaaabacabasisabacabaaadabacabaoinoconaclovodababcicbaliscipababaccabadabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'pneumonoultramicroscoabioacabadabaccababapicsilcanoconmiosis' $'pneumonoultramicroscoabioacabadabaccababapicsilcanoconmiosisoimnoconacliscipababaccabadabacaoibaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'abzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadasilicovolcanoconmiosiszd' $'abzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadasilicovolcanoconmiosiszdzsisoimnoconaclovocilisadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzba'
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'rpneumoncoultramicroscoabacabadabaccababapicsbaasbaacabadabcabaccababilacbcicovolcanoconiosisacecar' $'rpneumoncoultramicroscoabacabadabaccababapicsbaasbaacabadabcabaccababilacbcicovolcanoconiosisacecaracecasisoinoconaclovocicbcalibabaccabacbadabacaabsaabscipababaccabadabacabaocsorcimartluocnomuenpr'
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'pnevamma' $'pnevammavenp'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'zzzabaacabadabaccabammmlicovolcanoconiosiabcas' $'zzzabaacabadabaccabammmlicovolcanoconiosiabcasacbaisoinoconaclovocilmmmabaccabadabacaabazzz'
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'mmmlicovoloconiosis' $'mmmlicovoloconiosisoinocolovocilmmm'
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'pneumonoultramicroscoabacabadabaccabbapicsilicovolcanoconiosis' $'pneumonoultramicroscoabacabadabaccabbapicsilicovolcanoconiosisoinoconaclovociliscipabbaccabadabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'rpneumonouddbaabacabadabcabacaaabltramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecar' $'rpneumonouddbaabacabadabcabacaaabltramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecaracecasisoinoconaclovocicbaliscipababaccabadabacabaocsorcimartlbaaacabacbadabacabaabdduonomuenpr'
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'zzzazyzzzz' $'zzzazyzzzzyzazzz'
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'zzzabaacabadaapneumonoultramicroscozzabaazabacacbadabacabayzzzabioacabadabaccababapicsilibadbacabaazyzzz' $'zzzabaacabadaapneumonoultramicroscozzabaazabacacbadabacabayzzzabioacabadabaccababapicsilibadbacabaazyzzzyzaabacabdabiliscipababaccabadabacaoibazzzyabacabadabcacabazaabazzocsorcimartluonomuenpaadabacaabazzz'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'abadabacaba' $'abadabacabadaba'
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'VNPgo' $'VNPgogPNV'
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'pneumonoultramicrpneumoncoultramicroscoabacabadabaccababapicsbaasbaacabadabcabaccababilacbcicovolcanoconiosisacecarroscoabiacaracabazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapiocsilicovolcanoconmiosiszbecarbadabaccilicovolcanoconiosiabcas' $'pneumonoultramicrpneumoncoultramicroscoabacabadabaccababapicsbaasbaacabadabcabaccababilacbcicovolcanoconiosisacecarroscoabiacaracabazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapiocsilicovolcanoconmiosiszbecarbadabaccilicovolcanoconiosiabcasacbaisoinoconaclovociliccabadabracebzsisoimnoconaclovociliscoipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzabacaracaibaocsorracecasisoinoconaclovocicbcalibabaccabacbadabacaabsaabscipababaccabadabacabaocsorcimartluocnomuenprcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'abacacbadabd' $'abacacbadabdbadabcacaba'
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'racarpneumoncoultramicroscoabacabadabaccababapicsbaabaacabadabcabaccababaapneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisdabpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaapneumonoultramicroscopicsilicovconiosislcanoconiosisbbar' $'racarpneumoncoultramicroscoabacabadabaccababapicsbaabaacabadabcabaccababaapneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisdabpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaapneumonoultramicroscopicsilicovconiosislcanoconiosisbbarabbsisoinoconaclsisoinocvociliscipocsorcimartluonomuenpaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpbadsisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpaababaccabacbadabacaabaabscipababaccabadabacabaocsorcimartluocnomuenpracar'
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'bunqzNWMJ' $'bunqzNWMJMWNzqnub'
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'pneumonoultramirbabbbcbadabaccababapicsilicoivolcanoconiosiabcas' $'pneumonoultramirbabbbcbadabaccababapicsilicoivolcanoconiosiabcasacbaisoinoconacloviociliscipababaccabadabcbbbabrimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'mmmlicovolrpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanocosniosisacebaadcbacabadabaccabaadaaaabcarcanoconiosis' $'mmmlicovolrpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanocosniosisacebaadcbacabadabaccabaadaaaabcarcanoconiosisoinoconacracbaaaadaabaccabadabacabcdaabecasisoinsoconaclovocicbaliscipababaccabadabacabaocsorcimartluonomuenprlovocilmmm'
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'poniosis' $'poniosisoinop'
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'aazzzazyzzzzad' $'aazzzazyzzzzadazzzzyzazzzaa'
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'pneumonoultramicroscoabioacabadabaccababapicsilpneumonoultrneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanocsisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosis' $'pneumonoultramicroscoabioacabadabaccababapicsilpneumonoultrneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanocsisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisoimnoconaclovocisisoinoconaclovocicbaliscipababaccabasisconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenrtluonomuenpliscipababaccabadabacaoibaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'pmpp' $'pmppmp'
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'abacabacaba' $'abacabacaba'
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'pneumonoultramicrpneumoncoultramicroscoabacabadabaccababapicsbaasbaacabadabcabaccababilacbcicovolcanoconiosisacecarroscoabiacaracabazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapiocsilicovolcanoconmiosiszbecarbadabaccilicovolcanoconiorarsiabcas' $'pneumonoultramicrpneumoncoultramicroscoabacabadabaccababapicsbaasbaacabadabcabaccababilacbcicovolcanoconiosisacecarroscoabiacaracabazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapiocsilicovolcanoconmiosiszbecarbadabaccilicovolcanoconiorarsiabcasacbaisraroinoconaclovociliccabadabracebzsisoimnoconaclovociliscoipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzabacaracaibaocsorracecasisoinoconaclovocicbcalibabaccabacbadabacaabsaabscipababaccabadabacabaocsorcimartluocnomuenprcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'aaba' $'aabaa'
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'babbbrpneumonoultrasmicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdarc' $'babbbrpneumonoultrasmicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdarcradsisoimnoconaclovocisisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpliscipababaccabadabacaoibaocsorcimsartluonomuenprbbbab'
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'abbcabpneumonoultramicroscoabiacabadabaccababapicsilicpneumonoultramicroscoabiacaracababecarbadabaccababapicsilicovolcanoconiosiabcasovolcanoconiosiscad' $'abbcabpneumonoultramicroscoabiacabadabaccababapicsilicpneumonoultramicroscoabiacaracababecarbadabaccababapicsilicovolcanoconiosiabcasovolcanoconiosiscadacsisoinoconaclovosacbaisoinoconaclovociliscipababaccabadabracebabacaracaibaocsorcimartluonomuenpciliscipababaccabadabacaibaocsorcimartluonomuenpbacbba'
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'pneumonoultramabacabadaabaccaaapneumonoultranmicroscopicsilicovolcanoconiosisbaicroscopicsilicovolcanoconiosis' $'pneumonoultramabacabadaabaccaaapneumonoultranmicroscopicsilicovolcanoconiosisbaicroscopicsilicovolcanoconiosisoinoconaclovociliscipocsorciabsisoinoconaclovociliscipocsorcimnartluonomuenpaaaccabaadabacabamartluonomuenp'
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'pneumonoultrpneumonoultramiroscommpnababamicroscoapicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoababbcabcadbacabadababacaaaccsababapicsilabcimcovolcaanocon' $'pneumonoultrpneumonoultramiroscommpnababamicroscoapicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoababbcabcadbacabadababacaaaccsababapicsilabcimcovolcaanoconaaclovocmicbaliscipababasccaaacababadabacabdacbacbbabaocsorcimasisoaonaclovociliscipPsisoinoconaclovociliscipaocsorcimababanpmmocsorimartluonomuenprtluonomuenp'
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'rpneumonoultramicroscoacabadabacabaazyzzzicsilicovolcvolcanoconmiosisdar' $'rpneumonoultramicroscoacabadabacabaazyzzzicsilicovolcvolcanoconmiosisdaradsisoimnoconaclovclovociliscizzzyzaabacabadabacaocsorcimartluonomuenpr'
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'apnracababecaareumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaad' $'apnracababecaareumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaadaabiliscabacabadabacabaipababaccabsisoinoconaclovociliscipocsorcimartluonomuenpabdabacaoibaocsorcimartluonomueraacebabacarnpa'
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'pneumonoultramiroscopipneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosiscsilicovolcanoaosis' $'pneumonoultramiroscopipneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosiscsilicovolcanoaosisoaonaclovociliscsisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpipocsorimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'bunqzNWMJJ' $'bunqzNWMJJMWNzqnub'
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'racabar' $'racabarabacar'
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'ppneuzzzabzzzcababapicsilicovolcanoconiosis' $'ppneuzzzabzzzcababapicsilicovolcanoconiosisoinoconaclovociliscipababaczzzbazzzuenpp'
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'abbacacbadabacabpnevoaapneumonoultranmicroscopicasialivcovolcanoconioosiscanoconiosicababbbabaabcadaad' $'abbacacbadabacabpnevoaapneumonoultranmicroscopicasialivcovolcanoconioosiscanoconiosicababbbabaabcadaadacbaababbbabacisoinoconacsisooinoconaclovocvilaisacipocsorcimnartluonomuenpaaovenpbacabadabcacabba'
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'pneumonoultramicroscoabioacabadabaccababapipneumonoultramicroscopicsilicovconabacaiosiscsailicovolcanoconiosis' $'pneumonoultramicroscoabioacabadabaccababapipneumonoultramicroscopicsilicovconabacaiosiscsailicovolcanoconiosisoinoconaclovociliascsisoiacabanocvociliscipocsorcimartluonomuenpipababaccabadabacaoibaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $'pvamma' $'pvammavp'
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'pnnmmmlirababecrarcovolcanoconiosiabcaracabbars' $'pnnmmmlirababecrarcovolcanoconiosiabcaracabbarsrabbacaracbaisoinoconaclovocrarcebabarilmmmnnp'
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'IpBB' $'IpBBpI'
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'pneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzizicsilciconoconiosis' $'pneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzizicsilciconoconiosisoinoconocicliscizizzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'rpneumonoultramicroscoacabadabacabaazyzzzicsilicovolcvzzzabaacabadabacapneumonoacabadabaccababapicsilicovolcissiabcasolcanoconmiosisdar' $'rpneumonoultramicroscoacabadabacabaazyzzzicsilicovolcvzzzabaacabadabacapneumonoacabadabaccababapicsilicovolcissiabcasolcanoconmiosisdaradsisoimnoconaclosacbaissiclovociliscipababaccabadabacaonomuenpacabadabacaabazzzvclovociliscizzzyzaabacabadabacaocsorcimartluonomuenpr'
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'pneumonoacaobadabaccabzzabaappneumonoacabadabaccababapicsilicovolcanoconiosiszabacacbadabacabayzpneumonoultramicroscoaabioacabadabaccababapicsilicovolcanoconmiosiszabapicsilicovolcanoconiosis' $'pneumonoacaobadabaccabzzabaappneumonoacabadabaccababapicsilicovolcanoconiosiszabacacbadabacabayzpneumonoultramicroscoaabioacabadabaccababapicsilicovolcanoconmiosiszabapicsilicovolcanoconiosisoinoconaclovociliscipabazsisoimnoconaclovociliscipababaccabadabacaoibaaocsorcimartluonomuenpzyabacabadabcacabazsisoinoconaclovociliscipababaccabadabacaonomuenppaabazzbaccabadaboacaonomuenp'
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'zzzzabaacabadbdababaadazyzzzapneumonoultramicroscopicsilicovconiosis' $'zzzzabaacabadbdababaadazyzzzapneumonoultramicroscopicsilicovconiosisoinocvociliscipocsorcimartluonomuenpazzzyzadaababadbdabacaabazzzz'
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'pneumonoacadbadabaccababapicsiliscovolcis' $'pneumonoacadbadabaccababapicsiliscovolcisiclovocsiliscipababaccabadabdacaonomuenp'
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramiczyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconpneumonopneumonoacabadabaccababapicsilicovolcisultramicroscoabioacabadabaccababapicsilicovolcanoconiosisiosis' $'pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramiczyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconpneumonopneumonoacabadabaccababapicsilicovolcisultramicroscoabioacabadabaccababapicsilicovolcanoconiosisiosisoisisoinoconaclovociliscipababaccabadabacaoibaocsorcimartlusiclovociliscipababaccabadabacaonomuenponomuenpnoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzcimartluonomuenpzyabacabadabcacabazaabazzbaccabadaboacaonomuenpcomuenpdabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'apneumonoultrapnevoaapneumonoultranmicroscopicasialicovolcanoconioosiscanoconiosimicbbaracababecarcbadabaaaaaaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisb' $'apneumonoultrapnevoaapneumonoultranmicroscopicasialicovolcanoconioosiscanoconiosimicbbaracababecarcbadabaaaaaaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconiosisbsisoinoconsisoinoconaclovociliscipocsorcimababanpaclovociliscipababaccaaaaaabadabcracebabacarabbcimisoinoconacsisooinoconaclovocilaisacipocsorcimnartluonomuenpaaovenpartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'zbgPHBVvlHnczNWMJzzabaacabbabdabazabzyzz' $'zbgPHBVvlHnczNWMJzzabaacabbabdabazabzyzzyzbazabadbabbacaabazzJMWNzcnHlvVBHPgbz'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'RgxEE' $'RgxEExgR'
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'raaacababecammmlicovolcanoconiosiabcaracabbarsr' $'raaacababecammmlicovolcanoconiosiabcaracabbarsrabbacaracbaisoinoconaclovocilmmmacebabacaaar'
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'babbcaa' $'babbcaacbbab'
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'apneumonoultramicroscoabioaocabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconicosisb' $'apneumonoultramicroscoabioaocabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconicosisbsisocinoconsisoinoconaclovociliscipocsorcimababanpaclovociliscipababaccabadabacoaoibaocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'abacabaabacabbadabaccabaadaaaab' $'abacabaabacabbadabaccabaadaaaabaaaadaabaccabadabbacabaabacaba'
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'pneumonoultramicroscbabbcoabacabadabaccababapicsilabcicbabadovolcanoconiosis' $'pneumonoultramicroscbabbcoabacabadabaccababapicsilabcicbabadovolcanoconiosisoinoconaclovodababcicbaliscipababaccabadabacabaocbbabcsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'zzzabaacabadabacabammmlicovolcanoconiosiabcacs' $'zzzabaacabadabacabammmlicovolcanoconiosiabcacscacbaisoinoconaclovocilmmmabacabadabacaabazzz'
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'apneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosiccababapiabacabadabacabacsilibaad' $'apneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosiccababapiabacabadabacabacsilibaadaabiliscabacabadabacabaipababaccisoinoconaclovociliscipocsorcimartluonomuenpabdabacaoibaocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'pnrrababecrarlcanoconiosi' $'pnrrababecrarlcanoconiosisoinoconaclrarcebabarrnp'
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'racabbpneumonoultramicroscopicsilicovolcnanoconiosisabecar' $'racabbpneumonoultramicroscopicsilicovolcnanoconiosisabecaracebasisoinoconanclovociliscipocsorcimartluonomuenpbbacar'
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'am' $'ama'
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'abaapneumonoultramicroscoabacabadpneumonoultramicroscoabioacabaammadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisd' $'abaapneumonoultramicroscoabacabadpneumonoultramicroscoabioacabaammadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisdsisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadammaabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpaaba'
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'pnababascopicsapneumonoultramicroscoabioacabadabaccababapicsiosisbilicovolcanoconiosis' $'pnababascopicsapneumonoultramicroscoabioacabadabaccababapicsiosisbilicovolcanoconiosisoinoconaclovocilibsisoiscipababaccabadabacaoibaocsorcimartluonomuenpascipocsababanp'
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'azzaazypneumonoultramicroscoabracabbabecarioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoconiosiszzz' $'azzaazypneumonoultramicroscoabracabbabecarioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoconiosiszzzsisoinoconaclovociliscsisoinocvociliscipocsorcimartluonomuenpipababaccabadabacaoiracebabbacarbaocsorcimartluonomuenpyzaazza'
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'rpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanocosnisaceccar' $'rpneumonoultramicroscoabacabadabaccababapicsilabcicovolcanocosnisaceccaraccecasinsoconaclovocicbaliscipababaccabadabacabaocsorcimartluonomuenpr'
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'abaapneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisd' $'abaapneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisdsisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpaaba'
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'apneumapneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaadonoultramicroscoabacabadabaccababapicsilabcimcovolcanoconiosisbacabadabacaba' $'apneumapneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaadonoultramicroscoabacabadabaccababapicsilabcimcovolcanoconiosisbacabadabacabadabacabsisoinoconaclovocmicbaliscipababaccabadabacabaocsorcimartluonodaabiliscabacabadabacabaipababaccabsisoinoconaclovociliscipocsorcimartluonomuenpabdabacaoibaocsorcimartluonomuenpamuenpa'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'abacabadaaabacab' $'abacabadaaabacabaaadabacaba'
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'baabaacabadabpabcacabaccabab' $'baabaacabadabpabcacabaccababaccabacacbapbadabacaabaab'
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'baabacabadabaccabzzzabzzaadaaaaab' $'baabacabadabaccabzzzabzzaadaaaaabaaaaadaazzbazzzbaccabadabacabaab'
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'baacbcacabammmlicovolcanoconiosisdabaccabaadaaaab' $'baacbcacabammmlicovolcanoconiosisdabaccabaadaaaabaaaadaabaccabadsisoinoconaclovocilmmmabacacbcaab'
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'pabacabaaaabdazzabaazyzzzbaccnevammapneumonoultramicroscopicpneumonoultrpneumonoultramiroscommpnababamicroscoapicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoababbcabcadbacabadababacaaaccababapicsilabcimcovolcaanocon' $'pabacabaaaabdazzabaazyzzzbaccnevammapneumonoultramicroscopicpneumonoultrpneumonoultramiroscommpnababamicroscoapicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoababbcabcadbacabadababacaaaccababapicsilabcimcovolcaanoconaaclovocmicbaliscipababaccaaacababadabacabdacbacbbabaocsorcimasisoaonaclovociliscipPsisoinoconaclovociliscipaocsorcimababanpmmocsorimartluonomuenprtluonomuenpcipocsorcimartluonomuenpammavenccabzzzyzaabazzadbaaaabacabap'
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'babbbrpneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicrosbccoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdarc' $'babbbrpneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicrosbccoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdarcradsisoimnoconaclovocisisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaoccbsorcimartluonomuenpdabacabaocsorcimartluonomuenpliscipababaccabadabacaoibaocsorcimartluonomuenprbbbab'
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'pneumonoultramicroscoabacabadabaccababapicsilicovolcanoconiosisbbarbabrc' $'pneumonoultramicroscoabacabadabaccababapicsilicovolcanoconiosisbbarbabrcrbabrabbsisoinoconaclovociliscipababaccabadabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'aabcpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosis' $'aabcpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpcbaa'
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'apneumonoultramicroscozzabaazabacacbadabacabayzzzabioacabadabacbababacaapneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconicosisbbcacababapicsilibad' $'apneumonoultramicroscozzabaazabacacbadabacabayzzzabioacabadabacbababacaapneumonoultramicroscoabioacabadabaccababapicsilicovolcapnababamicroscopicsilicovolcanoconiosisnoconicosisbbcacababapicsilibadabiliscipababacacbbsisocinoconsisoinoconaclovociliscipocsorcimababanpaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpaacabababcabadabacaoibazzzyabacabadabcacabazaabazzocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'azzabaaazyzzz' $'azzabaaazyzzzyzaaabazza'
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicspneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovlolcanoconiosisilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosis' $'pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicspneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovlolcanoconiosisilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababacsisoinoconaclovocilisisoinoconaclolvocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccomuenpdabacabaocsorcimartluonomuenpscipabazsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzbaccabadaboacaonomuenpcomuenpdabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $'zzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmliolcanoconiosiabca' $'zzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmliolcanoconiosiabcacbaisoinoconacloilmmmabsiclovociliscipababaccabadabacaonomuenpacabadabacaabazzz'
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'pabaapneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapbicsilabcicovolcanoconiosisdnnn' $'pabaapneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapbicsilabcicovolcanoconiosisdnnndsisoinoconaclovocicbaliscibpababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpaabap'
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'pneumonoacabadabaccababapicsiliecovolzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadasilicovolcanoconmiosiszcanoconiosis' $'pneumonoacabadabaccababapicsiliecovolzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadasilicovolcanoconmiosiszcanoconiosisoinoconaczsisoimnoconaclovocilisadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzlovoceiliscipababaccabadabacaonomuenp'
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $'pmppp' $'pmpppmp'
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'UBBBI' $'UBBBIBBBU'
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $'raracUBUIecarcabaacabadabacabaecar' $'raracUBUIecarcabaacabadabacabaecaraceabacabadabacaabacraceIUBUcarar'
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $'cpbabbc' $'cpbabbcbbabpc'
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'rnpneumoncoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecar' $'rnpneumoncoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecaracecasisoinoconaclovocicbaliscipababaccabadabacabaocsorcimartluocnomuenpnr'
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'pbpneumonoacabadabaccababapicsilicovolcanoconiosis' $'pbpneumonoacabadabaccababapicsilicovolcanoconiosisoinoconaclovociliscipababaccabadabacaonomuenpbp'
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'pneumonoultramicrpneumoncoultramicroscoabacabadabaccababapicsbaasbaacabadabcabaccababilacbcicovolcanoconiosisacecarroscoabiacaracabazzabaazabacacbaddabacabayzpneumonoultramicroscoabioacabadabaccababapiocsilicovolcanoconmiosiszbecarbadabaccilicovolcanoconiosiabcas' $'pneumonoultramicrpneumoncoultramicroscoabacabadabaccababapicsbaasbaacabadabcabaccababilacbcicovolcanoconiosisacecarroscoabiacaracabazzabaazabacacbaddabacabayzpneumonoultramicroscoabioacabadabaccababapiocsilicovolcanoconmiosiszbecarbadabaccilicovolcanoconiosiabcasacbaisoinoconaclovociliccabadabracebzsisoimnoconaclovociliscoipababaccabadabacaoibaocsorcimartluonomuenpzyabacabaddabcacabazaabazzabacaracaibaocsorracecasisoinoconaclovocicbcalibabaccabacbadabacaabsaabscipababaccabadabacabaocsorcimartluocnomuenprcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'aUBIzzbabaazyzzzbacacbadabacabcababaad' $'aUBIzzbabaazyzzzbacacbadabacabcababaadaababacbacabadabcacabzzzyzaababzzIBUa'
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $'aapneumonoultranmicpneumonoultramicroscopicsilicovolcanoconiosiroscopconiosis' $'aapneumonoultranmicpneumonoultramicroscopicsilicovolcanoconiosiroscopconiosisoinocpocsorisoinoconaclovociliscipocsorcimartluonomuenpcimnartluonomuenpaa'
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $'pneumonoultrpneumonoultramiroscommpnababamicbbaracababecarcroscoapicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoababbcabcadbacabadababacaaaccsababapicsilabcimcovolcaanocon' $'pneumonoultrpneumonoultramiroscommpnababamicbbaracababecarcroscoapicsilicovolcanoconiosisPpicsilicovolcanoaosisamicroscoababbcabcadbacabadababacaaaccsababapicsilabcimcovolcaanoconaaclovocmicbaliscipababasccaaacababadabacabdacbacbbabaocsorcimasisoaonaclovociliscipPsisoinoconaclovociliscipaocsorcracebabacarabbcimababanpmmocsorimartluonomuenprtluonomuenp'
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'racababecaazzabaazabacacbadabacabazz' $'racababecaazzabaazabacacbadabacabazzabacabadabcacabazaabazzaacebabacar'
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'pneumonoultramicaroscoabioacabadabaccababapicsilicovolcanoconiosis' $'pneumonoultramicaroscoabioacabadabaccababapicsilicovolcanoconiosisoinoconaclovociliscipababaccabadabacaoibaocsoracimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'apneumonoultramicroscoabioacabadbabbbrpneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdarcabaccababapicsilicovolcanoconniabaacabadabacabaosisb' $'apneumonoultramicroscoabioacabadbabbbrpneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdarcabaccababapicsilicovolcanoconniabaacabadabacabaosisbsisoabacabadabacaabainnoconaclovociliscipababaccabacradsisoimnoconaclovocisisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpliscipababaccabadabacaoibaocsorcimartluonomuenprbbbabdabacaoibaocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'aapneumonoultranmicroscopicasiailicovolcanoconiosis' $'aapneumonoultranmicroscopicasiailicovolcanoconiosisoinoconaclovociliaisacipocsorcimnartluonomuenpaa'
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $'pneumonoultramicroscopicsicnanoconiosis' $'pneumonoultramicroscopicsicnanoconiosisoinoconanciscipocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'apneumonoultramicroscoabioacabadabaaaaaaccababapicsilicovolcapnababamicroscopicsaapneumonoultranmicroscopicasiailicovolcanoconiosisilicovolcanoconiosisnoconiosisb' $'apneumonoultramicroscoabioacabadabaaaaaaccababapicsilicovolcapnababamicroscopicsaapneumonoultranmicroscopicasiailicovolcanoconiosisilicovolcanoconiosisnoconiosisbsisoinoconsisoinoconaclovocilisisoinoconaclovociliaisacipocsorcimnartluonomuenpaascipocsorcimababanpaclovociliscipababaccaaaaaabadabacaoibaocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'reabaecraaarbazzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmlicovolcanoconiosiabcad' $'reabaecraaarbazzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmlicovolcanoconiosiabcadacbaisoinoconaclovocilmmmabsiclovociliscipababaccabadabacaonomuenpacabadabacaabazzzabraaarceabaer'
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'pzzabaazabacacbadabacabayzbabadpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosisznnn' $'pzzabaazabacacbadabacabayzbabadpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosisznnnzsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpdababzyabacabadabcacabazaabazzp'
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'pnababamicroscopicsilaaazzzabzaacabbabdabazabzyzzzanoconiosis' $'pnababamicroscopicsilaaazzzabzaacabbabdabazabzyzzzanoconiosisoinoconazzzyzbazabadbabbacaazbazzzaaaliscipocsorcimababanp'
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'reabaecraarbaaad' $'reabaecraarbaaadaaabraarceabaer'
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'aracabbpneumonoultramicroscoabioacabadabaccababapipneumonoultramicroscopicsiliaapneumonoultranmicroscopicasiailicovolcanoconiosiscovconiosiscsilicovolcanoconiosisabecar' $'aracabbpneumonoultramicroscoabioacabadabaccababapipneumonoultramicroscopicsiliaapneumonoultranmicroscopicasiailicovolcanoconiosiscovconiosiscsilicovolcanoconiosisabecaracebasisoinoconaclovociliscsisoinocvocsisoinoconaclovociliaisacipocsorcimnartluonomuenpaailiscipocsorcimartluonomuenpipababaccabadabacaoibaocsorcimartluonomuenpbbacara'
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'pneumonoultnramicroscoabioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoconiosis' $'pneumonoultnramicroscoabioacabadabaccababapipneumonoultramicroscopicsilicovconiosiscsilicovolcanoconiosisoinoconaclovociliscsisoinocvociliscipocsorcimartluonomuenpipababaccabadabacaoibaocsorcimarntluonomuenp'
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'pneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicRgxEovolcanoconiosisicovolcanoconmiosis' $'pneumonoultramicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicRgxEovolcanoconiosisicovolcanoconmiosisoimnoconaclovocisisoinoconaclovoExgRcicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpliscipababaccabadabacaoibaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'zzzzazbzz' $'zzzzazbzzbzazzzz'
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'aaabababbaracababecarcrnpneumoncoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecar' $'aaabababbaracababecarcrnpneumoncoultramicroscoabacabadabaccababapicsilabcicovolcanoconiosisacecaracecasisoinoconaclovocicbaliscipababaccabadabacabaocsorcimartluocnomuenpnrcracebabacarabbababaaa'
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'apneumonoultramicroscobioacabadabaccababapicsilicovolcapnabaobamicroscopicsilicovolcanoconiosisnoconiosisb' $'apneumonoultramicroscobioacabadabaccababapicsilicovolcapnabaobamicroscopicsilicovolcanoconiosisnoconiosisbsisoinoconsisoinoconaclovociliscipocsorcimaboabanpaclovociliscipababaccabadabacaoibocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'RgxErpneumonoultramicroscoabacasbadabaccababapicsilabcicovolcanobabbcconiosisacecar' $'RgxErpneumonoultramicroscoabacasbadabaccababapicsilabcicovolcanobabbcconiosisacecaracecasisoinoccbbabonaclovocicbaliscipababaccabadabsacabaocsorcimartluonomuenprExgR'
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'pneumonoulrpneumonoultramicroscoabacabadabpneumonoultramicroscoabibabecarbadabaccababapicsilicovolcanoconiosiabcasaccababapicsilabcicovolcanocosniosisaceccartramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosis' $'pneumonoulrpneumonoultramicroscoabacabadabpneumonoultramicroscoabibabecarbadabaccababapicsilicovolcanoconiosiabcasaccababapicsilabcicovolcanocosniosisaceccartramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartraccecasisoinsoconaclovocicbaliscipababaccasacbaisoinoconaclovociliscipababaccabadabracebabibaocsorcimartluonomuenpbadabacabaocsorcimartluonomuenprluonomuenp'
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'mmpinababamicroscsilicovolcanocooniosisP' $'mmpinababamicroscsilicovolcanocooniosisPsisoinooconaclovociliscsorcimababanipmm'
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'opneumonoultramicnroscoabacabadabaccababapicsilabcicbabadovolcanoconiosis' $'opneumonoultramicnroscoabacabadabaccababapicsilabcicbabadovolcanoconiosisoinoconaclovodababcicbaliscipababaccabadabacabaocsorncimartluonomuenpo'
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'abacaba' $'abacaba'
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicspneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabbbabaabcadaccababapicsilabcicovlolcanoconiosisilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosis' $'pneumonoultramicroscoabacabadpneumocpneumonoacaobadabaccabzzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabapicspneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabbbabaabcadaccababapicsilabcicovlolcanoconiosisilicovolcanoconiosiscababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababacsisoinoconaclovocilisisoinoconaclolvocicbaliscipababaccadacbaababbbasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccomuenpdabacabaocsorcimartluonomuenpscipabazsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzbaccabadaboacaonomuenpcomuenpdabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'pnababascopicsapneumonoultramicroscoabioacabnadabaccababapicsiosisbilicovolcanoconiosis' $'pnababascopicsapneumonoultramicroscoabioacabnadabaccababapicsiosisbilicovolcanoconiosisoinoconaclovocilibsisoiscipababaccabadanbacaoibaocsorcimartluonomuenpascipocsababanp'
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'babarbabecarc' $'babarbabecarcracebabrabab'
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'pneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacabaabacabadabaccabaadaaabnoconiosisabaccaababapicsilabcicovolcanoconiosis' $'pneumonoultramicroscoabacabadpneumoccababapzzzabaacabadabacabaazyzzzicsilicovolaaacabaabacabadabaccabaadaaabnoconiosisabaccaababapicsilabcicovolcanoconiosisoinoconaclovocicbaliscipababaaccabasisoinoconbaaadaabaccabadabacabaabacaaalovociliscizzzyzaabacabadabacaabazzzpababaccomuenpdabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'pneumonoultramicnroscoabacabadabaccababapicsilabcicbabadovbolcanoconiosis' $'pneumonoultramicnroscoabacabadabaccababapicsilabcicbabadovbolcanoconiosisoinoconaclobvodababcicbaliscipababaccabadabacabaocsorncimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'rpneumonoultramicroscoabacabadabaccababapicsilabcicovcolcanocosniosisacecar' $'rpneumonoultramicroscoabacabadabaccababapicsilabcicovcolcanocosniosisacecaracecasisoinsoconaclocvocicbaliscipababaccabadabacabaocsorcimartluonomuenpr'
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $'rrpneumonoultramicroscoabacabadabaccababapicsilabcicovoabacabadaaabacabalcanobabbcconiosisacecaracabIuyepBBabecaar' $'rrpneumonoultramicroscoabacabadabaccababapicsilabcicovoabacabadaaabacabalcanobabbcconiosisacecaracabIuyepBBabecaaraacebaBBpeyuIbacaracecasisoinoccbbabonaclabacabaaadabacabaovocicbaliscipababaccabadabacabaocsorcimartluonomuenprr'
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'pneumonoultramicroscoabacabadpneumocpnabaccababapicsilicovolcisultramicroscoabioacabadabaccababapicsilicovolcanoconiosisiosis' $'pneumonoultramicroscoabacabadpneumocpnabaccababapicsilicovolcisultramicroscoabioacabadabaccababapicsilicovolcanoconiosisiosisoisisoinoconaclovociliscipababaccabadabacaoibaocsorcimartlusiclovociliscipababaccabanpcomuenpdabacabaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'abaacabcadabacaba' $'abaacabcadabacabadacbacaaba'
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'zzzabaacabammpnababamicrobaabacabadabaccabaadaaabcovzzabzzolcanoconiosisPbdababaadazyzzz' $'zzzabaacabammpnababamicrobaabacabadabaccabaadaaabcovzzabzzolcanoconiosisPbdababaadazyzzzyzadaababadbPsisoinoconaclozzbazzvocbaaadaabaccabadabacabaaborcimababanpmmabacaabazzz'
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'abammpreabaecraaarbazzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmlicovolcanoconiosiabcadnaaaaababamicroscsilicovolcanoconiosisP' $'abammpreabaecraaarbazzzabaacabadabacapneumonoacabadabaccababapicsilicovolcisbammmlicovolcanoconiosiabcadnaaaaababamicroscsilicovolcanoconiosisPsisoinoconaclovociliscsorcimababaaaaandacbaisoinoconaclovocilmmmabsiclovociliscipababaccabadabacaonomuenpacabadabacaabazzzabraaarceabaerpmmaba'
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'panebaabacabadabaccabaadaaabumonoultramicroscopicsilicovconiosis' $'panebaabacabadabaccabaadaaabumonoultramicroscopicsilicovconiosisoinocvociliscipocsorcimartluonomubaaadaabaccabadabacabaabenap'
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'pneumonoacabadabaccababapicsiliscaadovolcis' $'pneumonoacabadabaccababapicsiliscaadovolcisiclovodaacsiliscipababaccabadabacaonomuenp'
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'baabaacabadabcabacbazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabbacabab' $'baabaacabadabcabacbazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabbacababacabbazsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzabcabacbadabacaabaab'
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'pnevolcanocoabcaniobabbceabcadsi' $'pnevolcanocoabcaniobabbceabcadsisdacbaecbbaboinacbaoconaclovenp'
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'reabaecraaarbaad' $'reabaecraaarbaadaabraaarceabaer'
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'pnzzzabaacapneumonoulrpneumonoultramicroscoabacabadabpneumonoultramicroscoabibabecarbadabaccababapicsilicovolcanoconiosiabcasaccababapicsilabcicovolcanocosniosisaceccartramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadapneumapneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaadonoultramicroscoabacabadabaccababapicsilabcimcovolcanoconiosisbacabadabacabaabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosiscanoconiosis' $'pnzzzabaacapneumonoulrpneumonoultramicroscoabacabadabpneumonoultramicroscoabibabecarbadabaccababapicsilicovolcanoconiosiabcasaccababapicsilabcicovolcanocosniosisaceccartramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadapneumapneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaadonoultramicroscoabacabadabaccababapicsilabcimcovolcanoconiosisbacabadabacabaabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosiscanoconiosisoinoconacsisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabaabacabadabacabsisoinoconaclovocmicbaliscipababaccabadabacabaocsorcimartluonodaabiliscabacabadabacabaipababaccabsisoinoconaclovociliscipocsorcimartluonomuenpabdabacaoibaocsorcimartluonomuenpamuenpadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartraccecasisoinsoconaclovocicbaliscipababaccasacbaisoinoconaclovociliscipababaccabadabracebabibaocsorcimartluonomuenpbadabacabaocsorcimartluonomuenprluonomuenpacaabazzznp'
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'ddbaayzzzabaacabadabacabaazyzzzbacabadabcabacaaab' $'ddbaayzzzabaacabadabacabaazyzzzbacabadabcabacaaabaaacabacbadabacabzzzyzaabacabadabacaabazzzyaabdd'
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'apneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiospiccababapiabacabadabacabacsilibaad' $'apneumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiospiccababapiabacabadabacabacsilibaadaabiliscabacabadabacabaipababaccipsoinoconaclovociliscipocsorcimartluonomuenpabdabacaoibaocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'rpneumonoultramicroscoabacabadabaccababappicsilabcicovcolcanocosniosisacecar' $'rpneumonoultramicroscoabacabadabaccababappicsilabcicovcolcanocosniosisacecaracecasisoinsoconaclocvocicbaliscippababaccabadabacabaocsorcimartluonomuenpr'
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $'pneumonnoacabadabaccabapicsiliscaadovolcis' $'pneumonnoacabadabaccabapicsiliscaadovolcisiclovodaacsiliscipabaccabadabacaonnomuenp'
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'mmmlicovolrpneumonoultramicroscoabacabadabaccabocosniosisacecarcanoconiosis' $'mmmlicovolrpneumonoultramicroscoabacabadabaccabocosniosisacecarcanoconiosisoinoconacracecasisoinsocobaccabadabacabaocsorcimartluonomuenprlovocilmmm'
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'zzzabaacabbabdabazabzzz' $'zzzabaacabbabdabazabzzzbazabadbabbacaabazzz'
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'rpneumoncoultramicroscoabacabadabaccababappicsbaabaacabadabcaabaccababilabcicovolcanoconiosisacecar' $'rpneumoncoultramicroscoabacabadabaccababappicsbaabaacabadabcaabaccababilabcicovolcanoconiosisacecaracecasisoinoconaclovocicbalibabaccabaacbadabacaabaabscippababaccabadabacabaocsorcimartluocnomuenpr'
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'baasbaacabadabcabacbazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabbacabab' $'baasbaacabadabcabacbazzabaazabacacbadabacabayzpneumonoultramicroscoabioacabadabaccababapicsilicovolcanoconmiosiszabbacababacabbazsisoimnoconaclovociliscipababaccabadabacaoibaocsorcimartluonomuenpzyabacabadabcacabazaabazzabcabacbadabacaabsaab'
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'opneumonoultramicnrobabbbrpneumonoultrasmicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdarcsilabcicbabadovolcanoconiosis' $'opneumonoultramicnrobabbbrpneumonoultrasmicroscoabioacabadabaccababapicsilpneumonoultramicroscoabacabadpneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzzicsilicovolaaacanoconiosisabaccababapicsilabcicovolcanoconiosisicovolcanoconmiosisdarcsilabcicbabadovolcanoconiosisoinoconaclovodababcicbaliscradsisoimnoconaclovocisisoinoconaclovocicbaliscipababaccabasisoinoconacaaalovociliscizzzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpdabacabaocsorcimartluonomuenpliscipababaccabadabacaoibaocsorcimsartluonomuenprbbbaborncimartluonomuenpo'
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'pneumonoultramicroscoasbacabadrpneumoncoultramicroscoabacabapneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzizicsiliconoconiosisaccababapicsilabcimcocanocon' $'pneumonoultramicroscoasbacabadrpneumoncoultramicroscoabacabapneumonoultramicroscoabioacabadabaccababapzzzabaacabadabacabaazyzzizicsiliconoconiosisaccababapicsilabcimcocanoconacocmicbaliscipababaccasisoinoconociliscizizzyzaabacabadabacaabazzzpababaccabadabacaoibaocsorcimartluonomuenpabacabaocsorcimartluocnomuenprdabacabsaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'zzzabzaacababdabazyzzz' $'zzzabzaacababdabazyzzzyzabadbabacaazbazzz'
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'ddbaabacabadabcabacabab' $'ddbaabacabadabcabacababacabacbadabacabaabdd'
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'abadaapnracababecaareumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaadbaababaabacabadabcabacaabcabadabacaacaba' $'abadaapnracababecaareumonoultramicroscoabioacabadbapneumonoultramicroscopicsilicovolcanoconiosisbaccababapiabacabadabacabacsilibaadbaababaabacabadabcabacaabcabadabacaacabadabacbaacabacbadabacabaababaabdaabiliscabacabadabacabaipababaccabsisoinoconaclovociliscipocsorcimartluonomuenpabdabacaoibaocsorcimartluonomueraacebabacarnpaadaba'
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'zzyzazyzzz' $'zzyzazyzzzyzazyzz'
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'pneumonoultramicroscopneumonoultramicrooscopicsicnanoconiosisabacabadabaccababapicsilabcimcovolcanocon' $'pneumonoultramicroscopneumonoultramicrooscopicsicnanoconiosisabacabadabaccababapicsilabcimcovolcanoconaclovocmicbaliscipababaccabadabacabasisoinoconanciscipocsoorcimartluonomuenpocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'baabacabadabacbcab' $'baabacabadabacbcabadabacabaab'
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'pneumonoultramsiroscopicsilicovolcanoaosis' $'pneumonoultramsiroscopicsilicovolcanoaosisoaonaclovociliscipocsorismartluonomuenp'
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 $'rraraapneumonoultranmicroscopicasiailicovolcanoconiosis' $'rraraapneumonoultranmicroscopicasiailicovolcanoconiosisoinoconaclovociliaisacipocsorcimnartluonomuenpaararr'
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 $'pneuababapdmonoultramicrosis' $'pneuababapdmonoultramicrosisorcimartluonomdpababauenp'
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'pneumonoultramicroscoabioaacabadabaccababapicsilbicovolcanoconmcanoconiosisnoconoiommmmsisbiosis' $'pneumonoultramicroscoabioaacabadabaccababapicsilbicovolcanoconmcanoconiosisnoconoiommmmsisbiosisoibsismmmmoionoconsisoinoconacmnoconaclovocibliscipababaccabadabacaaoibaocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'yyyy' $'yyyy'
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 $'ababbaba' $'ababbaba'
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 $'xyyyx' $'xyyyx'
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'A man, a plan, a canal, Panama!' $'A man, a plan, a canal, Panama!amanaP ,lanac a ,nalp a ,nam A'
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 $'aaaaaaaabac' $'aaaaaaaabacabaaaaaaaa'
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'abcdedcba' $'abcdedcba'
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 $'l4v4l4c4' $'l4v4l4c4l4v4l'
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 $'abacabadabacba' $'abacabadabacbabcabadabacaba'
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'zzzzazyzzz' $'zzzzazyzzzyzazzzz'
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'abacabadabacbaa' $'abacabadabacbaabcabadabacaba'
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $'abababadabacabadabacba' $'abababadabacabadabacbabcabadabacabadabababa'
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 $'abacabadabacab' $'abacabadabacaba'
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'abacabadabacabaabc' $'abacabadabacabaabcbaabacabadabacaba'
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'abaabacabadabacabaaaaaaa' $'abaabacabadabacabaaaaaaabacabadabacabaaba'
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'ababaabacabadabacabaaaaaaaacabadabacaba' $'ababaabacabadabacabaaaaaaaacabadabacabadabacaaaaaaaabacabadabacabaababa'
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'zzzzazyz' $'zzzzazyzazzzz'
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'abacabadaaaaaabacba' $'abacabadaaaaaabacbabcabaaaaaadabacaba'
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'abacabadabacabacabadabacabaabcaba' $'abacabadabacabacabadabacabaabcabacbaabacabadabacabacabadabacaba'
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'bab' $'bab'
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $'pnebabumonoultramicroscopicsilicovolcanoconiosis' $'pnebabumonoultramicroscopicsilicovolcanoconiosisoinoconaclovociliscipocsorcimartluonomubabenp'
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'pneumonoultramicrosracecarcopicsilicovolcanoconiosis' $'pneumonoultramicrosracecarcopicsilicovolcanoconiosisoinoconaclovociliscipocracecarsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 $'abacaabadabacabaabc' $'abacaabadabacabaabcbaabacabadabaacaba'
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 $'babaabcd' $'babaabcdcbaabab'
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $'racecaabacabadaaaaaabacbar' $'racecaabacabadaaaaaabacbarabcabaaaaaadabacabaacecar'
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $'bbab' $'bbabb'
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 $'abacabzzzzazyzzbabadadaabacabaabc' $'abacabzzzzazyzzbabadadaabacabaabcbaabacabaadadababzzyzazzzzbacaba'
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'abacabadabacaabadabacabaabcaba' $'abacabadabacaabadabacabaabcabacbaabacabadabaacabadabacaba'
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $'babb' $'babbab'
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 $'zzzazyabcz' $'zzzazyabczcbayzazzz'
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'abacaabadabacabaabac' $'abacaabadabacabaabacabadabaacaba'
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 $'bazzzzazyzzzbaaabcd' $'bazzzzazyzzzbaaabcdcbaaabzzzyzazzzzab'
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'abaaabacabadaacabaaaaaaa' $'abaaabacabadaacabaaaaaaabacaadabacabaaaba'
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $'abababadabacabadabacbabacabadabacbaa' $'abababadabacabadabacbabacabadabacbaabcabadabacababcabadabacabadabababa'
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'zzzzazyzzzazyzzzz' $'zzzzazyzzzazyzzzzyzazzzyzazzzz'
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 $'abacabadabacbaabacabadabacabaa' $'abacabadabacbaabacabadabacabaabcabadabacaba'
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'abababaabacabadabacabaaaaaaaacabadabacabaacabadabacabaabc' $'abababaabacabadabacabaaaaaaaacabadabacabaacabadabacabaabcbaabacabadabacaabacabadabacaaaaaaaabacabadabacabaabababa'
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'pneumonoultramicroscopicsilicovolcanocovniosis' $'pneumonoultramicroscopicsilicovolcanocovniosisoinvoconaclovociliscipocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 $'bb' $'bb'
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 $'abbab' $'abbabba'
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 $'aaaaabb' $'aaaaabbaaaaa'
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $'ababazzzazyzzzabadabacba' $'ababazzzazyzzzabadabacbabcabadabazzzyzazzzababa'
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'raabacaabadabacabaabcceca' $'raabacaabadabacabaabccecaceccbaabacabadabaacabaar'
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'racecaabacababdaaaaaabacbar' $'racecaabacababdaaaaaabacbarabcabaaaaaadbabacabaacecar'
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $'abacabadabacabacabadabacabaabcabaaabab' $'abacabadabacabacabadabacabaabcabaaababaaabacbaabacabadabacabacabadabacaba'
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 $'baab' $'baab'
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 $'abb' $'abba'
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 $'abacaabadabacbaa' $'abacaabadabacbaabcabadabaacaba'
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $'abababadabacabadpnebabumonoultramicroscopicsilicovolcanoconiosisabacbabacabadabacbaa' $'abababadabacabadpnebabumonoultramicroscopicsilicovolcanoconiosisabacbabacabadabacbaabcabadabacababcabasisoinoconaclovociliscipocsorcimartluonomubabenpdabacabadabababa'
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'pneumonoultramicrosracecarcoipicsilicovolcanoconiosis' $'pneumonoultramicrosracecarcoipicsilicovolcanoconiosisoinoconaclovociliscipiocracecarsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 $'abacaabaabacabadabacabadabacbaa' $'abacaabaabacabadabacabadabacbaabcabadabacabadabacabaabaacaba'
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'dbabaaabcd' $'dbabaaabcdcbaaababd'
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 $'aabacabadabacbaabacabadabacab' $'aabacabadabacbaabacabadabacabaabcabadabacabaa'
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 $'abababaabacabadabacabbbaaaaaaaacabadabacabaacabadabacabaabc' $'abababaabacabadabacabbbaaaaaaaacabadabacabaacabadabacabaabcbaabacabadabacaabacabadabacaaaaaaaabbbacabadabacabaabababa'
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadabacabaabc' $'abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadabacabaabcbaabacabadabacaabacabadabacaaaaadcbaababaaabacabadabacabaabababa'
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $'abacabadabaca' $'abacabadabacaba'
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 $'pneumonoultramabaaabacabadaacabaaaaaaaicrosracecarcopicsilicovolcanoconiosis' $'pneumonoultramabaaabacabadaacabaaaaaaaicrosracecarcopicsilicovolcanoconiosisoinoconaclovociliscipocracecarsorciaaaaaaabacaadabacabaaabamartluonomuenp'
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 $'bbbad' $'bbbadabbb'
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 $'abaabacbbbadabadabacabaaaaaaa' $'abaabacbbbadabadabacabaaaaaaabacabadabadabbbcabaaba'
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'H' $'H'
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'ababaabacabadabacaabadabacabaabcababadabacabadabacba' $'ababaabacabadabacaabadabacabaabcababadabacabadabacbabcabadabacabadababacbaabacabadabaacabadabacabaababa'
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $'zabacabadabacaabadabacabaabcabazz' $'zabacabadabacaabadabacabaabcabazzabacbaabacabadabaacabadabacabaz'
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'zzzzaabacabadabacabacabadabacabaabcabazyz' $'zzzzaabacabadabacabacabadabacabaabcabazyzabacbaabacabadabacabacabadabacabaazzzz'
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'bbabbab' $'bbabbabb'
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 $'ababb' $'ababbaba'
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'zzzzazracecaabacabadaaaaaabacbaryz' $'zzzzazracecaabacabadaaaaaabacbaryzyrabcabaaaaaadabacabaacecarzazzzz'
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 $'abaababazzzzazyzzzbaaabcdcabadabacabaaaaaaa' $'abaababazzzzazyzzzbaaabcdcabadabacabaaaaaaabacabadabacdcbaaabzzzyzazzzzababaaba'
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 $'abacaaabadabacbaa' $'abacaaabadabacbaabcabadabaaacaba'
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'abababaabacabadabacabbbaaaaaaaacaabadabacabaacabadabababaabacabadabacabaaaaaaaacabadabacabaacabadabacabaabcbaabc' $'abababaabacabadabacabbbaaaaaaaacaabadabacabaacabadabababaabacabadabacabaaaaaaaacabadabacabaacabadabacabaabcbaabcbaabacabadabacaabacabadabacaaaaaaaabacabadabacabaabababadabacaabacabadabaacaaaaaaaabbbacabadabacabaabababa'
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 $'abzzzzazyabacabadabacbaazzzazyzzzzbadabacba' $'abzzzzazyabacabadabacbaazzzazyzzzzbadabacbabcabadabzzzzyzazzzaabcabadabacabayzazzzzba'
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 $'bbd' $'bbdbb'
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 $'bbaabacaabaabacabadabacabadabacbaa' $'bbaabacaabaabacabadabacabadabacbaabcabadabacabadabacabaabaacabaabb'
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 $'babaad' $'babaadaabab'
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 $'FBaYOc' $'FBaYOcOYaBF'
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 $'abaababaabacabadabacabaaababaabcdaaaaacabadabacababacabaabc' $'abaababaabacabadabacabaaababaabcdaaaaacabadabacababacabaabcbaabacababacabadabacaaaaadcbaababaaabacabadabacabaababaaba'
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 $'abababadabacaabacabadabacabacabadabacabaabcabaaababbadpnebabumonoultramicroscopicsilicovolcanoconiosisabacbabacabadabacbaa' $'abababadabacaabacabadabacabacabadabacabaabcabaaababbadpnebabumonoultramicroscopicsilicovolcanoconiosisabacbabacabadabacbaabcabadabacababcabasisoinoconaclovociliscipocsorcimartluonomubabenpdabbabaaabacbaabacabadabacabacabadabacabaacabadabababa'
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 $'abacabzzzzazyzzbabadadaabacabadabacabaaabacabaabc' $'abacabzzzzazyzzbabadadaabacabadabacabaaabacabaabcbaabacabaaabacabadabacabaadadababzzyzazzzzbacaba'
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 $'abacabacaabadabacbaaacbaa' $'abacabacaabadabacbaaacbaabcaaabcabadabaacabacaba'
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 $'zzzzaabacabadabacabacabadabacabaabcbazyz' $'zzzzaabacabadabacabacabadabacabaabcbazyzabcbaabacabadabacabacabadabacabaazzzz'
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 $'zzzzazyzz' $'zzzzazyzzyzazzzz'
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 $'abacabadabacaabacaaabadabacbaa' $'abacabadabacaabacaaabadabacbaabcabadabaaacabaacabadabacaba'
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 $'abaabacbbbadabadabbdbacabaaaaaaa' $'abaabacbbbadabadabbdbacabaaaaaaabacabdbbadabadabbbcabaaba'
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 $'babracecaabacabadaaaaaabacbar' $'babracecaabacabadaaaaaabacbarabcabaaaaaadabacabaacecarbab'
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 $'abzzzzazyzzzazyzzzzacabadabacabacabadabacabaabcabaaabab' $'abzzzzazyzzzazyzzzzacabadabacabacabadabacabaabcabaaababaaabacbaabacabadabacabacabadabacazzzzyzazzzyzazzzzba'
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 $'abacaabbbadabacab' $'abacaabbbadabacabadabbbaacaba'
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 $'pneumonoultramicrbabracecaabacabadaaaaaabacbarracecarcopicsilicovolcanoconiosis' $'pneumonoultramicrbabracecaabacabadaaaaaabacbarracecarcopicsilicovolcanoconiosisoinoconaclovociliscipocracecarrabcabaaaaaadabacabaacecarbabrcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 $'raabacabadabacabacabadabacabaabcabaaababecar' $'raabacabadabacabacabadabacabaabcabaaababecaracebabaaabacbaabacabadabacabacabadabacabaar'
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 $'bbaapneumonloultramicrosrpnebabumonoultramicroscopicsilicovolcanoconiosisacecarcopicsilicovolcanoconiosisbacaabaabacabadabacabadabacbaa' $'bbaapneumonloultramicrosrpnebabumonoultramicroscopicsilicovolcanoconiosisacecarcopicsilicovolcanoconiosisbacaabaabacabadabacabadabacbaabcabadabacabadabacabaabaacabsisoinoconaclovociliscipocracecasisoinoconaclovociliscipocsorcimartluonomubabenprsorcimartluolnomuenpaabb'
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 $'pneumonoultramicrosracecarcopiocsilicovolcanoconiosis' $'pneumonoultramicrosracecarcopiocsilicovolcanoconiosisoinoconaclovociliscoipocracecarsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 $'racecaabacababdaaabbabaaabacbar' $'racecaabacababdaaabbabaaabacbarabcabaaababbaaadbabacabaacecar'
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 $'ababaabacabadabaabaababaabacabadabacabaaababaabcdaaaaacabadabacababacabaabccabaaaaaaaacabadabacaba' $'ababaabacabadabaabaababaabacabadabacabaaababaabcdaaaaacabadabacababacabaabccabaaaaaaaacabadabacabadabacaaaaaaaabaccbaabacababacabadabacaaaaadcbaababaaabacabadabacabaababaabaabadabacabaababa'
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 $'zzzzazababaabacabadabacabaaaaaaaabaabacbbbadabadabacabaaaaaaaacabadabacabayzzz' $'zzzzazababaabacabadabacabaaaaaaaabaabacbbbadabadabacabaaaaaaaacabadabacabayzzzyabacabadabacaaaaaaaabacabadabadabbbcabaabaaaaaaaabacabadabacabaababazazzzz'
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 $'apneumonoultramicroscopicsilicovolcanocovniosisbab' $'apneumonoultramicroscopicsilicovolcanocovniosisbabsisoinvoconaclovociliscipocsorcimartluonomuenpa'
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 $'bbaabacaabaabacazzzazyzzzbadabacabadabacbaa' $'bbaabacaabaabacazzzazyzzzbadabacabadabacbaabcabadabacabadabzzzyzazzzacabaabaacabaabb'
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 $'raabacaabadabacabaapnebumonoultramicroscopicsilicovolcanocovniosisbababcceca' $'raabacaabadabacabaapnebumonoultramicroscopicsilicovolcanocovniosisbababccecaceccbababsisoinvoconaclovociliscipocsorcimartluonomubenpaabacabadabaacabaar'
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 $'abacaabbbbadabacab' $'abacaabbbbadabacabadabbbbaacaba'
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 $'zzzzazyzzzazyzzabacabadabacbaabacabadabacabaazzz' $'zzzzazyzzzazyzzabacabadabacbaabacabadabacabaazzzaabacabadabacabaabcabadabacabazzyzazzzyzazzzz'
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 $'abaabacabadabacababaaaaaa' $'abaabacabadabacababaaaaaababacabadabacabaaba'
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 $'zzzzazzyzzzazyzzabacabadabacbaabacabadabacabaazzz' $'zzzzazzyzzzazyzzabacabadabacbaabacabadabacabaazzzaabacabadabacabaabcabadabacabazzyzazzzyzzazzzz'
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 $'abacaabadabacaba' $'abacaabadabacabadabaacaba'
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 $'bbbab' $'bbbabbb'
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 $'bazzzazyzzzbaaabcd' $'bazzzazyzzzbaaabcdcbaaabzzzyzazzzab'
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 $'aabaababaabacabadabacabaaababaabcdaaaaacabadabacababacabaabc' $'aabaababaabacabadabacabaaababaabcdaaaaacabadabacababacabaabcbaabacababacabadabacaaaaadcbaababaaabacabadabacabaababaabaa'
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 $'abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadabacabaFBaYOcabc' $'abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadabacabaFBaYOcabcbacOYaBFabacabadabacaabacabadabacaaaaadcbaababaaabacabadabacabaabababa'
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 $'abzzzzazyzzzazyzzzzacabadaabacabacabadabacababacabadabacbaabacabadabacabaaaabcabaaabab' $'abzzzzazyzzzazyzzzzacabadaabacabacabadabacababacabadabacbaabacabadabacabaaaabcabaaababaaabacbaaaabacabadabacabaabcabadabacababacabadabacabacabaadabacazzzzyzazzzyzazzzzba'
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 $'bazzzazyzzzbaabacaabadabacbaaaabcd' $'bazzzazyzzzbaabacaabadabacbaaaabcdcbaaaabcabadabaacabaabzzzyzazzzab'
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 $'pneumonoultramicroscopicsilicovolcanniosis' $'pneumonoultramicroscopicsilicovolcanniosisoinnaclovociliscipocsorcimartluonomuenp'
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 $'abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadaabacabaabc' $'abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadaabacabaabcbaabacabaadabacaabacabadabacaaaaadcbaababaaabacabadabacabaabababa'
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 $'bazzzzazyzzzbaaababaabacabadabacabaaaaaaaacabadabacabaabcd' $'bazzzzazyzzzbaaababaabacabadabacabaaaaaaaacabadabacabaabcdcbaabacabadabacaaaaaaaabacabadabacabaababaaabzzzyzazzzzab'
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 $'zzzzazababaabacabadabacabaaaaaaababaabacbbbadabadabacabaaaaaaaacabadabacabayzzz' $'zzzzazababaabacabadabacabaaaaaaababaabacbbbadabadabacabaaaaaaaacabadabacabayzzzyabacabadabacaaaaaaaabacabadabadabbbcabaababaaaaaaabacabadabacabaababazazzzz'
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 $'bbaapneumonloultramicrosrpnebabumonoultramicroscopicsilicovolcanoconiosisaababaabacabadabacaabadabacabaabcababadabacabadabacbacecarcopicsilicovolcanoconiosisbacaabaabacabadabacabadabacbaa' $'bbaapneumonloultramicrosrpnebabumonoultramicroscopicsilicovolcanoconiosisaababaabacabadabacaabadabacabaabcababadabacabadabacbacecarcopicsilicovolcanoconiosisbacaabaabacabadabacabadabacbaabcabadabacabadabacabaabaacabsisoinoconaclovociliscipocracecabcabadabacabadababacbaabacabadabaacabadabacabaababaasisoinoconaclovociliscipocsorcimartluonomubabenprsorcimartluolnomuenpaabb'
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 $'abababaabacabadabacabaaaaaaaacabadabacabaacabaabacabadabacbaabacabadabacabaadabacabaabc' $'abababaabacabadabacabaaaaaaaacabadabacabaacabaabacabadabacbaabacabadabacabaadabacabaabcbaabacabadaabacabadabacabaabcabadabacabaabacaabacabadabacaaaaaaaabacabadabacabaabababa'
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 $'acabadabacaebacabadabacabaabcabaaababecar' $'acabadabacaebacabadabacabaabcabaaababecaracebabaaabacbaabacabadabacabeacabadabaca'
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 $'abacabacaabadabacbbabaadaaaa' $'abacabacaabadabacbbabaadaaaadaababbcabadabaacabacaba'
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 $'abababaabacabadabacabbbaaaaaaaacaabadabacabaacabadabababaabacabadabacabaaaaaaaacapneumonoultramicrbabracecaabacabadaaaaaabacbarracecarcopicsilicovolcanoconiosisbadabacabaacabadabacabaabcbaabc' $'abababaabacabadabacabbbaaaaaaaacaabadabacabaacabadabababaabacabadabacabaaaaaaaacapneumonoultramicrbabracecaabacabadaaaaaabacbarracecarcopicsilicovolcanoconiosisbadabacabaacabadabacabaabcbaabcbaabacabadabacaabacabadabsisoinoconaclovociliscipocracecarrabcabaaaaaadabacabaacecarbabrcimartluonomuenpacaaaaaaaabacabadabacabaabababadabacaabacabadabaacaaaaaaaabbbacabadabacabaabababa'
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 $'aaaaabbb' $'aaaaabbbaaaaa'
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 $'zzzzaabacabadabazzzzazyzzacabaabcabazyz' $'zzzzaabacabadabazzzzazyzzacabaabcabazyzabacbaabacazzyzazzzzabadabacabaazzzz'
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 $'abacabacaabaadabacbaaacbaa' $'abacabacaabaadabacbaaacbaabcaaabcabadaabaacabacaba'
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 $'bbbaa' $'bbbaabbb'
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 $'abacabbbacaabacaaabadabacbaa' $'abacabbbacaabacaaabadabacbaabcabadabaaacabaacabbbacaba'
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 $'babbabaadzzzazyzabacabadabacaabadabacabaabcabazzbaaabcd' $'babbabaadzzzazyzabacabadabacaabadabacabaabcabazzbaaabcdcbaaabzzabacbaabacabadabaacabadabacabazyzazzzdaababbab'
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 $'zzzzazz' $'zzzzazzzz'
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 $'abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadababababaabacabadabacabbbaaaaaaaacaabadabacabaacabadabababaabacabadabacabaaaaaaaacabadabacabaacabadabacabaabcbaabcBaYOcabc' $'abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadababababaabacabadabacabbbaaaaaaaacaabadabacabaacabadabababaabacabadabacabaaaaaaaacabadabacabaacabadabacabaabcbaabcBaYOcabcbacOYaBcbaabcbaabacabadabacaabacabadabacaaaaaaaabacabadabacabaabababadabacaabacabadabaacaaaaaaaabbbacabadabacabaababababadabacaabacabadabacaaaaadcbaababaaabacabadabacabaabababa'
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 $'abaabacabadabacababaabacabadabacaabadabacabaabcabaaaaaa' $'abaabacabadabacababaabacabadabacaabadabacabaabcabaaaaaabacbaabacabadabaacabadabacabaababacabadabacabaaba'
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 $'bazzzzazyzzzbaaababaabacbbdabadabacabaaaaaaaacabadabacabaabcd' $'bazzzzazyzzzbaaababaabacbbdabadabacabaaaaaaaacabadabacabaabcdcbaabacabadabacaaaaaaaabacabadabadbbcabaababaaabzzzyzazzzzab'
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 $'abbaab' $'abbaabba'
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 $'babababcd' $'babababcdcbababab'
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 $'bbbb' $'bbbb'
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 $'ababaabacabadabacaabadabacaabaabcababadabacabadabacba' $'ababaabacabadabacaabadabacaabaabcababadabacabadabacbabcabadabacabadababacbaabaacabadabaacabadabacabaababa'
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 $'zzzzazracecaabacabadaaaaaabacbarabacabadabacabayz' $'zzzzazracecaabacabadaaaaaabacbarabacabadabacabayzyabacabadabacabarabcabaaaaaadabacabaacecarzazzzz'
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 $'racecaabacabbabdaaaaaabacbar' $'racecaabacabbabdaaaaaabacbarabcabaaaaaadbabbacabaacecar'
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 $'abacbaababacaabadabacbbabaadaaaa' $'abacbaababacaabadabacbbabaadaaaadaababbcabadabaacababaabcaba'
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 $'bazzzzazyzzzbazaababaabacbbdabadabacabaaaaaaaacabadabacabaabcd' $'bazzzzazyzzzbazaababaabacbbdabadabacabaaaaaaaacabadabacabaabcdcbaabacabadabacaaaaaaaabacabadabadbbcabaababaazabzzzyzazzzzab'
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 $'apneumonouisbab' $'apneumonouisbabsiuonomuenpa'
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 $'abacabadabbacba' $'abacabadabbacbabcabbadabacaba'
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 $'abacaabbbadpnebabumonoultramicroscopicsilnicovolcanoconiosisbacab' $'abacaabbbadpnebabumonoultramicroscopicsilnicovolcanoconiosisbacabsisoinoconaclovocinliscipocsorcimartluonomubabenpdabbbaacaba'
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 $'bazzzaaaacabadabacabaabcd' $'bazzzaaaacabadabacabaabcdcbaabacabadabacaaaazzzab'
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 $'aaaraabacaabadabacabaapnebumonoultramicroscopicsilicovolcanocovniosisbababccecaaabbb' $'aaaraabacaabadabacabaapnebumonoultramicroscopicsilicovolcanocovniosisbababccecaaabbbaaaceccbababsisoinvoconaclovociliscipocsorcimartluonomubenpaabacabadabaacabaaraaa'
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 $'zabzzabababadabacabadabacbabacabadabacbaazzazyabacabadabacbaazzzazyzzzzbadabacba' $'zabzzabababadabacabadabacbabacabadabacbaazzazyabacabadabacbaazzzazyzzzzbadabacbabcabadabzzzzyzazzzaabcabadabacabayzazzaabcabadabacababcabadabacabadabababazzbaz'
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 $'abababaabacabadabadbabaaabcdcabaaababaabcdaaaaacabadabacabaacabadaabacabaabc' $'abababaabacabadabadbabaaabcdcabaaababaabcdaaaaacabadabacabaacabadaabacabaabcbaabacabaadabacaabacabadabacaaaaadcbaababaaabacdcbaaababdabadabacabaabababa'
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 $'ababazzzazyzzzabadabacbaab' $'ababazzzazyzzzabadabacbaabcabadabazzzyzazzzababa'
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 $'abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadabacpneumonoultramicroscopicsilicovolcanniosisabaabc' $'abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadabacpneumonoultramicroscopicsilicovolcanniosisabaabcbaabasisoinnaclovociliscipocsorcimartluonomuenpcabadabacaabacabadabacaaaaadcbaababaaabacabadabacabaabababa'
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 $'ababaabacabadabaabaabababadabacababacabaabccabaaaaaaaacabadabacaba' $'ababaabacabadabaabaabababadabacababacabaabccabaaaaaaaacabadabacabadabacaaaaaaaabaccbaabacababacabadabababaabaabadabacabaababa'
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 $'racecaabacabadaaaaaaabaacbar' $'racecaabacabadaaaaaaabaacbarabcaabaaaaaaadabacabaacecar'
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 $'dabacabaaababaabcdaaaaacabadabacabaacabadabacabaFBaYOcabc' $'dabacabaaababaabcdaaaaacabadabacabaacabadabacabaFBaYOcabcbacOYaBFabacabadabacaabacabadabacaaaaadcbaababaaabacabad'
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 $'zzzz' $'zzzz'
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 $'abacabadabacabacabadababcabaabcaba' $'abacabadabacabacabadababcabaabcabacbaabacbabadabacabacabadabacaba'
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 $'racecaabacabababaababazzzzazyzzzbaaabcdcabadabacabaaaaaaadaaaaaabacbar' $'racecaabacabababaababazzzzazyzzzbaaabcdcabadabacabaaaaaaadaaaaaabacbarabcabaaaaaadaaaaaaabacabadabacdcbaaabzzzyzazzzzababaabababacabaacecar'
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 $'racecaabpneumonoultramicrbabracecaabacabadaaaaaabacbarracecarcopicsilicisaaadaaaaaabacbar' $'racecaabpneumonoultramicrbabracecaabacabadaaaaaabacbarracecarcopicsilicisaaadaaaaaabacbarabcabaaaaaadaaasiciliscipocracecarrabcabaaaaaadabacabaacecarbabrcimartluonomuenpbaacecar'
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 $'ababadbabaaabcdbadabacabadabacbabacabadabacbaa' $'ababadbabaaabcdbadabacabadabacbabacabadabacbaabcabadabacababcabadabacabadabdcbaaababdababa'
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 $'racecaabcacab' $'racecaabcacabacacbaacecar'
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 $'ababazzzazyzzzabadabaa' $'ababazzzazyzzzabadabaabadabazzzyzazzzababa'
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 $'ababaabacadabacabaaababaabcdaaaaacabadabacabaacabadabacabaFBaYOcabcba' $'ababaabacadabacabaaababaabcdaaaaacabadabacabaacabadabacabaFBaYOcabcbacOYaBFabacabadabacaabacabadabacaaaaadcbaababaaabacabadacabaababa'
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 $'ababazzzzzzabadabaa' $'ababazzzzzzabadabaabadabazzzzzzababa'
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 $'zzzzaabzacabadabacabacabadabacabaabcbazabacabacaabadabacbaaacbaayz' $'zzzzaabzacabadabacabacabadabacabaabcbazabacabacaabadabacbaaacbaayzyaabcaaabcabadabaacabacabazabcbaabacabadabacabacabadabacazbaazzzz'
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 $'racecaabacabadaaaaaabacbarabb' $'racecaabacabadaaaaaabacbarabbarabcabaaaaaadabacabaacecar'
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 $'abacabadaabacbaabababacabadaaaaaabacbaacaabadabacbbabaadaaaabacbaa' $'abacabadaabacbaabababacabadaaaaaabacbaacaabadabacbbabaadaaaabacbaabcabaaaadaababbcabadabaacaabcabaaaaaadabacabababaabcabaadabacaba'
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 $'abababaabacabadabacabbbaaaaaaaacabadabacaabaacabadabacabaabc' $'abababaabacabadabacabbbaaaaaaaacabadabacaabaacabadabacabaabcbaabacabadabacaabaacabadabacaaaaaaaabbbacabadabacabaabababa'
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 $'zzzzzazyz' $'zzzzzazyzazzzzz'
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 $'bbaab' $'bbaabb'
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 $'bazzzzazyzzzbaaababaabacabadabdacabaaaaaaaacabadabacabaabcd' $'bazzzzazyzzzbaaababaabacabadabdacabaaaaaaaacabadabacabaabcdcbaabacabadabacaaaaaaaabacadbadabacabaababaaabzzzyzazzzzab'
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 $'abacaabaabacabadabacabadaabacbaa' $'abacaabaabacabadabacabadaabacbaabcabaadabacabadabacabaabaacaba'
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 $'aaaaabbabaaabacabadaacabaaaaaaab' $'aaaaabbabaaabacabadaacabaaaaaaabacaadabacabaaababbaaaaa'
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 $'zzzzazyzzzazyzzabacabadabacbabaababazzzzazyzzzbaaabcdcabadabacabaaaaaaaaabacabadabacabaazzz' $'zzzzazyzzzazyzzabacabadabacbabaababazzzzazyzzzbaaabcdcabadabacabaaaaaaaaabacabadabacabaazzzaabacabadabacabaaaaaaaaabacabadabacdcbaaabzzzyzazzzzababaababcabadabacabazzyzazzzyzazzzz'
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 $'bazzzdzazyzzzbaaababaabacabadabdacabaaaaaaaacabadabacabaabcd' $'bazzzdzazyzzzbaaababaabacabadabdacabaaaaaaaacabadabacabaabcdcbaabacabadabacaaaaaaaabacadbadabacabaababaaabzzzyzazdzzzab'
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 $'ababaabacabadabaabaababaabacabadabacabaaababaabcdaaaaacabadabacababacaaaaaaaaacabadabacaba' $'ababaabacabadabaabaababaabacabadabacabaaababaabcdaaaaacabadabacababacaaaaaaaaacabadabacabadabacaaaaaaaaacababacabadabacaaaaadcbaababaaabacabadabacabaababaabaabadabacabaababa'
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 $'abbapneumonoultramicroscopicsilicovolcanniosis' $'abbapneumonoultramicroscopicsilicovolcanniosisoinnaclovociliscipocsorcimartluonomuenpabba'
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 $'abbaaracecaabacababdaaabbabaaabacbarb' $'abbaaracecaabacababdaaabbabaaabacbarbrabcabaaababbaaadbabacabaacecaraabba'
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 $'ababaabacabadabaabaababaabacabadabacababaababaabcdaaaaacabadabacababacabaabccabaaaaaaaacabadabacaba' $'ababaabacabadabaabaababaabacabadabacababaababaabcdaaaaacabadabacababacabaabccabaaaaaaaacabadabacabadabacaaaaaaaabaccbaabacababacabadabacaaaaadcbaababaababacabadabacabaababaabaabadabacabaababa'
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 $'bazzzazyzzzbaabacaabadabacbaaaabacabadabacbaabcd' $'bazzzazyzzzbaabacaabadabacbaaaabacabadabacbaabcdcbaabcabadabacabaaaabcabadabaacabaabzzzyzazzzab'
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 $'bazzzdzazyzzzbbaaababaabacabadabdacabaaaaaaaacabadabacabaabcd' $'bazzzdzazyzzzbbaaababaabacabadabdacabaaaaaaaacabadabacabaabcdcbaabacabadabacaaaaaaaabacadbadabacabaababaaabbzzzyzazdzzzab'
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 $'pabababaabacabadabacabaaaaaaaacabadabacabaacabadabacabaabcneumoanniosis' $'pabababaabacabadabacabaaaaaaaacabadabacabaacabadabacabaabcneumoanniosisoinnaomuencbaabacabadabacaabacabadabacaaaaaaaabacabadabacabaabababap'
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 $'abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadabacabracecaabacababdaaabbabaaabacbaraabc' $'abababaabacabadabacabaaababaabcdaaaaacabadabacabaacabadabacabracecaabacababdaaabbabaaabacbaraabcbaarabcabaaababbaaadbabacabaacecarbacabadabacaabacabadabacaaaaadcbaababaaabacabadabacabaabababa'
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 $'abacabacaabaadabacbaaacbaabacabadabacabaabca' $'abacabacaabaadabacbaaacbaabacabadabacabaabcaaabcabadaabaacabacaba'
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 $'racecaabacabaar' $'racecaabacabaaraabacabaacecar'
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 $'ababazzzazyzzzbaababazzzzazyzzzbaaababaabacabadabdacabaaaaaaaacabadabacabaabcdcaabadabacbaaaabcdaabc' $'ababazzzazyzzzbaababazzzzazyzzzbaaababaabacabadabdacabaaaaaaaacabadabacabaabcdcaabadabacbaaaabcdaabcbaadcbaaaabcabadabaacdcbaabacabadabacaaaaaaaabacadbadabacabaababaaabzzzyzazzzzababaabzzzyzazzzababa'
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 $'ababaabacabadabacabaaaaaaaacabadabaababaabacabadabaabaababaabacabadabacabaaababaabcdaaaaacabadabacabaabacaaaaaaaaacabadabacabacaba' $'ababaabacabadabacabaaaaaaaacabadabaababaabacabadabaabaababaabacabadabacabaaababaabcdaaaaacabadabacabaabacaaaaaaaaacabadabacabacabadabacaaaaaaaaacabaabacabadabacaaaaadcbaababaaabacabadabacabaababaabaabadabacabaababaabadabacaaaaaaaabacabadabacabaababa'
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 $'abzzzzazyabacabadabacbaaazzzazyzzzzbadabacba' $'abzzzzazyabacabadabacbaaazzzazyzzzzbadabacbabcabadabzzzzyzazzzaaabcabadabacabayzazzzzba'
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 $'abraabacaabadabacabaapnebumonoultramicroscopicsilicovolcanocovniosisbababccecaacaabadabacabaabacbbaabacaabaabacabadabcacabadabacbaa' $'abraabacaabadabacabaapnebumonoultramicroscopicsilicovolcanocovniosisbababccecaacaabadabacabaabacbbaabacaabaabacabadabcacabadabacbaabcabadabacacbadabacabaabaacabaabbcabaabacabadabaacaaceccbababsisoinvoconaclovociliscipocsorcimartluonomubenpaabacabadabaacabaarba'
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 $'raabacaabadabacabaabccecca' $'raabacaabadabacabaabcceccacceccbaabacabadabaacabaar'
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 $'baabazzzdzazyzzzbbaaababaabacabadabdacabaaaaaaaacabadabacabaabcdb' $'baabazzzdzazyzzzbbaaababaabacabadabdacabaaaaaaaacabadabacabaabcdbdcbaabacabadabacaaaaaaaabacadbadabacabaababaaabbzzzyzazdzzzabaab'
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 $'ababaabacabadabacaabadabacaabaabcababadabacaabadabacba' $'ababaabacabadabacaabadabacaabaabcababadabacaabadabacbabcabadabaacabadababacbaabaacabadabaacabadabacabaababa'
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 $'abacaababazzzzazyzzzbazaababaabacbbdabadabacabaaaaaaaacabadabacabaabcddabacbaa' $'abacaababazzzzazyzzzbazaababaabacbbdabadabacabaaaaaaaacabadabacabaabcddabacbaabcabaddcbaabacabadabacaaaaaaaabacabadabadbbcabaababaazabzzzyzazzzzababaacaba'
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 $'racecaaabababadabacabadabacbabacabadabacbaabcacab' $'racecaaabababadabacabadabacbabacabadabacbaabcacabacacbaabcabadabacababcabadabacabadabababaaacecar'
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 $'abacaabbbbadabaababaabacadabacabaaababaabcdaaaaacabadabacabaacabadabacabaFBaYOcabcbacab' $'abacaabbbbadabaababaabacadabacabaaababaabcdaaaaacabadabacabaacabadabacabaFBaYOcabcbacabcbacOYaBFabacabadabacaabacabadabacaaaaadcbaababaaabacabadacabaababaabadabbbbaacaba'
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 $'ababaabacabadabaabaababaabacabadabacabaaababaabcdaaaaacabadabacababacaaaaaaaaacabadabacabaa' $'ababaabacabadabaabaababaabacabadabacabaaababaabcdaaaaacabadabacababacaaaaaaaaacabadabacabaabacabadabacaaaaaaaaacababacabadabacaaaaadcbaababaaabacabadabacabaababaabaabadabacabaababa'
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 $'abacabadabacaabcadabacabaabcaba' $'abacabadabacaabcadabacabaabcabacbaabacabadacbaacabadabacaba'
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 $'abacabadabacabpneumonoultramicrbabracecaabacabadaaaaaabacbarracecarcopicsilicovolcanoconiosis' $'abacabadabacabpneumonoultramicrbabracecaabacabadaaaaaabacbarracecarcopicsilicovolcanoconiosisoinoconaclovociliscipocracecarrabcabaaaaaadabacabaacecarbabrcimartluonomuenpbacabadabacaba'
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 $'pneumonoultramabaaabacabadaacabaaaaaaaicrosracecarcopicsuilicovolcanoconiosis' $'pneumonoultramabaaabacabadaacabaaaaaaaicrosracecarcopicsuilicovolcanoconiosisoinoconaclovociliuscipocracecarsorciaaaaaaabacaadabacabaaabamartluonomuenp'
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 $'aabaababaabacabadabacabaaababaabbcdaaaaacabadabacababacabaaabc' $'aabaababaabacabadabacabaaababaabbcdaaaaacabadabacababacabaaabcbaaabacababacabadabacaaaaadcbbaababaaabacabadabacabaababaabaa'
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 $'oQbCC' $'oQbCCbQo'
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 $'abacaababazzzzazyzzzbazaababaabacbabdabadabacabaaaaaaaacabadabacabaabcddabacbaa' $'abacaababazzzzazyzzzbazaababaabacbabdabadabacabaaaaaaaacabadabacabaabcddabacbaabcabaddcbaabacabadabacaaaaaaaabacabadabadbabcabaababaazabzzzyzazzzzababaacaba'
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 $'ababaabacabadabacaabadabacaabzzzzazyabacabadabacbaazzzazyzzzzbadabacbaabadabacaabadabacba' $'ababaabacabadabacaabadabacaabzzzzazyabacabadabacbaazzzazyzzzzbadabacbaabadabacaabadabacbabcabadabaacabadabaabcabadabzzzzyzazzzaabcabadabacabayzazzzzbaacabadabaacabadabacabaababa'
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 $'zzzazabababaabacabadabacabaaaaaaaacabadabacabaacabadabacabaabcyzzz' $'zzzazabababaabacabadabacabaaaaaaaacabadabacabaacabadabacabaabcyzzzycbaabacabadabacaabacabadabacaaaaaaaabacabadabacabaabababazazzz'
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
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
echo OK
