source ./solution.sh

# check N PLANET1 PLANET2 [EXPECTED_PLANET...]
check() {
  local c=$1; shift
  local planet1=$1 planet2=$2; shift 2
  local -a want=("$@") got=()
  local out status
  # The sentinel "x" keeps the trailing newlines of the output.
  out=$(bf "$planet1" "$planet2"; s=$?; printf x; exit "$s")
  status=$?
  out=${out%x}
  if [[ -n $out ]]; then
    mapfile -t got < <(printf '%s' "$out")
  fi
  if (( status != 0 )); then
    echo "case $c: exit status $status, got (${got[*]@Q}), expected (${want[*]@Q}) with exit status 0"
    exit 1
  fi
  if (( ${#got[@]} != ${#want[@]} )) || [[ "${got[*]@Q}" != "${want[*]@Q}" ]]; then
    echo "case $c: got (${got[*]@Q}), expected (${want[*]@Q})"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'Jupiter' $'Neptune' $'Saturn' $'Uranus'
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'Earth' $'Mercury' $'Venus'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'Mercury' $'Uranus' $'Venus' $'Earth' $'Mars' $'Jupiter' $'Saturn'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'Neptune' $'Venus' $'Earth' $'Mars' $'Jupiter' $'Saturn' $'Uranus'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'Earth' $'Earth'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'Mars' $'Earth'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'Jupiter' $'Makemake'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'Neptune' $'Mercury' $'Venus' $'Earth' $'Mars' $'Jupiter' $'Saturn' $'Uranus'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'Jupiter' $'Mars'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'Mercury' $'Saturn' $'Venus' $'Earth' $'Mars' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'Pluto' $'Mars'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'Mercury' $'Venus'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'Neptune' $'Saturn' $'Uranus'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'Earth' $'Neptune' $'Mars' $'Jupiter' $'Saturn' $'Uranus'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'Uranus' $'Jupiter' $'Saturn'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'Mercury' $'Neptune' $'Venus' $'Earth' $'Mars' $'Jupiter' $'Saturn' $'Uranus'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'Venus' $'Mars' $'Earth'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'NeptunMarse' $'MeurJupitery'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'MercuNeptunMarsery' $'Neptune'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'Mercury' $'Mercury'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'MercuNeptunMarsery' $'Mars'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'' $'NeptuMarsn'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'Pluto' $'Earth'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'rn' $'Sturn'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'ury' $'Mercrury'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'Mar' $'Mar'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'Earth' $'MerVenuscury'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'rnth' $'Earath'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'Pluto' $'Earath'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'' $'NepntuMarsn'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'Pluto' $'UranusEarth'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'Pluto' $'Pluto'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'Sturn' $'Sturn'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'UranusEarth' $'Pluto'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'UranusEarth' $'Mars'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'xrON' $'Mars'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'Puluto' $'Pluto'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'NeptunePluto' $'UrntVenushranusEarth'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'rnth' $'MeurJupitery'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'Mars' $'s'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'tJupiter' $'Mars'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'rnth' $'rntPlutoh'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'rnthh' $'UrntVenushraMercurynusEarth'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'Plo' $'Pluto'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'Puluto' $'Earath'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'Venus' $'MaNepntuMarsnrs'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'Plsuto' $'Pluto'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'Venus' $'UranusEarth'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'Saturn' $'Saturn'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'uSturnPuluto' $'rntPlutohuSturn'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'sMaNepntuMarsnrs' $'s'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'Neptune' $'Neptune'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'Mercrury' $'MarstJupiter'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'Sturn' $'MarstJupiterSturn'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'' $'NepntueMarsn'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'aMars' $'s'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'NeptunMarse' $'s'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'Earath' $'Puluto'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'NepPlutontueMarsn' $'NepntueMarsn'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'NeptunMarse' $'NepntuMarsn'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'ss' $'s'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'MarMr' $'Mar'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'PuluMercruryo' $'Earath'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'NepntueMarsn' $'NepntueMarsn'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'Pluto' $'Plutuo'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'NepPlutontueMarsn' $'NepPlutontueMarsn'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'Neptuneuto' $'NeptunePluto'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'Pluto' $'PMars'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'Pluto' $'PMPPNepntuMarsnars'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'MPlutuoercury' $'Mercury'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'JupUranuser' $'Mars'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'EartMeurJupiteryh' $'Mercury'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'Pluto' $'tEarth'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'Sturn' $'MarstJupiterSturnxrON'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'lPluto' $'lPluto'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'MPlutuoercury' $'MPlutuoPulutoury'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'Pululto' $'Pululto'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'tJupiter' $'PlsutoMars'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'Earth' $'NeptuPulultone'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'tJupiterMercurPMPPNepntuMarsnars' $'tJupiterMercury'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'UrntVenushraMercurynusEarth' $'UrntVenushraMercurynusEarth'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'' $'EarthPuluMercruryo'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'PlutoaMars' $'Pluto'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'rntPlutohuSturn' $'uSturnPuluto'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'JupUranuser' $'ars'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'aMarMMarMrr' $'aMar'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'Pluto' $'MarMr'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'Mar' $'Neptune'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'PxrONlutto' $'tEarth'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'urMarstJupiterSturnxrONy' $'Mercrury'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'Earrth' $'MerVVenusenuscuruy'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'cMerc' $'cMerc'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'rn' $'SaturnStur'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'Mercruy' $'MarsteJupiter'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'Mrnercury' $'Mrnercury'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'MarsteJuer' $'MarsteJupite'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'Earth' $'NeptuPulultonne'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'Earth' $'Sturn'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'Earth' $'Mercy'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'MeruVVenusnuscuruy' $'MeruVVen'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'Mars' $'Neptune' $'Jupiter' $'Saturn' $'Uranus'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'Saturn' $'Mercury' $'Venus' $'Earth' $'Mars' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'Jupiter' $'Venus' $'Earth' $'Mars'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'Jupiter' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'Jupi' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'Meurcury' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'PUranuslMeurcuryuto' $'PUranusluto'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'Jupiter' $'Veneus'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'Jupi' $'Jiter'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'Pluto' $'uto'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'EaMercuryh' $'Pluto'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'PUranuslMeurcuryuto' $'PUranuJiterury'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'uto' $'JupitJupiterer'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'MeVenusrcury' $'PUranusluto'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'Jupi' $'J'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'MeVenusrcurNeptuney' $'MeVenusrcurNeptuney'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'PUranuslMeurcuryuto' $'PUranu'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'Jupi' $'Uranus'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'MeVenusrcurNeptuney' $'s'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'PUranusluto' $'Mars'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'uto' $'uto'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'Venues' $'Venus'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'Merry' $'Mercury'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'VeMeurcurynues' $'Venus'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'JJupiterupiter' $'Vensus'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'PUranu' $'Jupi'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'Venus' $'Venues'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'UrasnUus' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'Venus' $'MeVenusrcurNeptuneyMercury'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'UUranus' $'Jiter'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'Mercury' $'MMercury'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'VeMeurcurynues' $'Plut'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'MMercur' $'MMercur'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'Neptne' $'Neptune'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'Venues' $'MeurcuryVensus'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'Veneu' $'Jiter'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'MeVenusrcury' $'Vensus'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'Venus' $'MeVenusrcury'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'uotoPlut' $'utoPlut'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'JuVeMeurcurynuespi' $'J'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'JuVeMeurcurynuespi' $'MMercury'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'Mercury' $'MrerMcury'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'Uranus' $'Pluto'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'JupiutJupiterer' $'JupiutJupiterer'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'Meuyrccury' $'Meurcury'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'Mercury' $'MJiterercury'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'JupitJupiterer' $'Jupupiterer'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'s' $'Jupi'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'Merry' $'MeVenusrcurNeptuney'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'PlMeuyrccuryu' $'Pluto'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'PUranuslMeurcurryuto' $'PUranuJiterury'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'PlMeuyrcPUranucuryu' $'uto'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'MMercury' $'MMercury'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'MeVenusrcurNeptuney' $'Pluto'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'MeVenusrcurNeptuneyMercury' $'MeVenusrcurNeptuney'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'MeurcuryVensus' $'MeurcuryVensus'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'Jiter' $'Mercury'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'Plut' $'J'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'Satuurn' $'Saturn'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'MMercury' $'JuVeMeurcurynuespi'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'MJSatuurniterercuryPUranuslMeurcuryuto' $'MJSatuurniterercuryPUranuslMeurcuryuto'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'JupMercuryiutJupiterer' $'JupiutJupiterer'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'s' $'JupiMerry'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'JupiMerry' $'JupiMerry'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'JMJSatuurniterercuryPUranuslMeurcuryuto' $'Jupi'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'NpepteunVeneus' $'J'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'MeVenusrcury' $'PUranJMJSatuurniterercuryPUranuslMeurcuryrutousluto'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'uotoPlPut' $'utoPlut'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'Jiter' $'Jiter'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'ss' $'J'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'Uranus' $'Uranus'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'Veneu' $'Veneu'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'PUranu' $'MercuryJupi'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'utSatuurno' $'utoo'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'Venues' $'MeMMercMury'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'Veneu' $'PUranusluto'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'Plut' $'Pluto'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'Vensus' $'MeVenusrcury'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'JMJSatuurniterercuryMeurcuryVensusPUranuslMeurcuryuto' $'s'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'PUranusluto' $'PtUranusluto'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'UUranus' $'s'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'MeMMercMury' $'VenuJupMercuryiutJupiterers'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'Jite' $'Jiter'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'NppepteunVeneus' $'NpepteunVeneus'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'Plut' $'JJupiter'
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'Meuyrccury' $'s'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'Jupiter' $'Venuus'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'JupJupiteriter' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'Earth' $'MercSaturnury'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'Neptne' $'MMercur'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'Jiter' $'Venuus'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'JupJupiteriter' $'MMercury'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'Pluto' $'Earrth'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'JupJupiteriter' $'UrasnUus'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'pNeptne' $'MMercur'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'eVenues' $'Venus'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'s' $'s'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'MrerMcury' $'Venus'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'MJSatuurniterercuryPUranuslMeurcuryuto' $'PUrJJupiterupiteranu'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'MeVenusrcMercuryJupiurNeptuney' $'Pluto'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'PlMeuyrcPUranucuryu' $'MeVenusrcurNeptuneyMercury'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'PUrJJupiterupiteranu' $'ss'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'eVenues' $'eVenues'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'rMerry' $'MercuMeVenusrcurNeptuneyry'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'JupJiter' $'MJiterercury'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'PUrannu' $'PUranu'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'Mars' $'uotoPlPut'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'utSatunurno' $'utoo'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'VeneNpepteunVeneusu' $'Veneu'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'Mas' $'MarMs'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'rMerSaturnry' $'P'
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'SatPUranusVenuJupMercuryiutJupiterersJMJSatuurniterercuryPUranuslMeurcuryutolutourn' $'Mercury'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'JupJiter' $'JupJiter'
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'PUrannu' $'PUrPlutoanu'
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'PUrVeneuJJupiterupiteranuotoPlutu' $'MJSatuurniterercuryPUranuslMeurcuryuto'
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'MarMs' $'JupitJupiterer'
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'NppeepteunVeneus' $'NppepteunVeneus'
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'Mars' $'Mars'
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'JupJtiter' $'JupJiter'
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'JuVeMeurcurynuespiVenuus' $'JuVeMeurcurynuespiVenuus'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'VeMeurcurynues' $'lut'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'MeVenusrcurNeptuneyMercury' $'Mercury'
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'MMercury' $'JuVeMeurcurynruespi'
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'Jiter' $'JitPUranuslMeurcuryutoJer'
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'Vensus' $'MeVenuotoPlPutusrcury'
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'UPUranuJiteruryMarMsranus' $'UPUranuJiteruryMarMsranus'
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'MUrasnUus' $'JMJSatuurniterercuryMeurcuryVensusPUranuslMeurcuryuto'
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'JJupiter' $'Pluto'
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'Meurcuury' $'Meurcury'
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'Saturn' $'Venus' $'Earth' $'Mars' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'PUranuslMeurMMercuryryuto' $'PUranuslMeurcuryuto'
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'JitPUranuslMeurcuryutoJer' $'uotoPlPut'
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'PtUranursluto' $'JMJSatuurniterercuryPUranuslMueurcuryuto'
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'Satuurn' $'Satuurn'
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'Maas' $'MMercur'
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'eVenues' $'eVen'
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'PlMeuyrccuryPu' $'Pluto'
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'MercuMeVenusrurNeptuneyry' $'MercuMeVenusrcurNeptuneyry'
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'JitPUranuslMeurcuryutoJer' $'Vensus'
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'Venus' $'MeMMercMury'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'NppepteunVeneus' $'NppepteunVeneus'
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'pNeptne' $'Jiter'
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'JupiMerry' $'Vensus'
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'Jupi' $'JuPtUranurslutoi'
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'JMJSatuurniterercuryPUranuslMeurcuryuto' $'JMJSatuurniterercuryPUranuslMeurcuryuto'
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'Venus' $'rMerry'
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'UPUranuJiteruryMarMsranus' $'UPUranuJPUrannuiteruryMarMsranus'
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'Venus' $'Venus'
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'Pluo' $'Pluto'
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'MMerMMercurcury' $'VeMeurcEarthurynues'
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'uto' $'UPUranuJiteruryMarMsranus'
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'Jupi' $'PUrJJupitrupiteranu'
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'JupJupiteriMrerMcuryter' $'JupJupiteriter'
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'utoo' $'MeVenuotoPlPutusrcury'
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'VenuPluts' $'MeMMercMury'
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'PlMeuyrcPUranucuryu' $'uuto'
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'JupJtiter' $'Pluto'
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'MeVenusrcury' $'MeVenusJupiutJupitererrcury'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'VeJMJSatuurniterercuryMeurcuryVeneurcuryutous' $'Plut'
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'UUranus' $'Vensus'
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'JJupiteruMercuryJupipiter' $'JJupiterupiter'
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'VenuJupMercuryiutJupiterers' $'MeVenJJupiterusrcMercuryJupiurNeptuney'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'utSatuurno' $'utSatuurno'
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'Jupi' $'PtUranusluto'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'Jupiter' $'Vs'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'utoo' $'NppepteunVeneus'
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'JuVeMeurcurynuespi' $'UrasnUus'
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'PlMeuyrccuryPu' $'Pluo'
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'Mercury' $'MeVenuotoPlPutusrcury'
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'uuto' $'uotoPlPut'
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'PlMeuycPUranucury' $'PlMeuycPUranucuryu'
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'utSatunurno' $'Pluo'
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'uuto' $'MercSaturnury'
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'MercSatucrnury' $'MercSaturnury'
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'JJupiteruMercuryJupipiter' $'JJupiteruMercuryJupipiter'
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'JJupiteruJMercuryJupipiter' $'JJupiteruMercuryJupipiter'
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'s' $'JuJupiterpiter'
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'Venuus' $'Venuus'
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'MeVenusrcurNeptuney' $'MeVenusrcurNeptuMeVenuotoPlPutusrcuryney'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'Venuees' $'MeMMercMury'
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'uotoPlut' $'Satuurn'
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'Neptune' $'NNeptune'
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'PUranuUPUranuJiteruryMarMsranus' $'PUranu'
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'Venus' $'rMery'
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'Jupitreer' $'Jupitrer'
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'rMerSaturnry' $'NpepteunVeneus'
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'JuVeMeurcurynuespiVenuus' $'utSatunurno'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'PMeurcuurytUrano' $'PMeurcuurytUranursluto'
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'s' $'PUrJJupiterupiteranu'
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'eVenues' $'MercuMeVenusrcurNeptuneyry'
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'MeVenusrncury' $'MeVenusrcury'
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'JupJiter' $'JupJiterMeVenusrcury'
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'Plutoo' $'Earth'
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'pNeptne' $'Mercury'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'uotoPlut' $'Vensus'
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'VeMJSatuurniterercuryPUranuslMeurcuryutoMeurcurynues' $'lut'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'ss' $'Jupi'
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'uuto' $'uuto'
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'PUMJSatuurniterernuuslMeurcuryutoranu' $'PUMJSatuurniterercuryPUranuuslMeurcuryutoranu'
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'rMetuneturnry' $'rMerSaNeptuneturnry'
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'MercuMeVenusrccurNeptuneyry' $'MercuMeVenusrcurNeptuneyry'
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'Maas' $'VVeneu'
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'MarMs' $'Mars'
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'MMeurcuryVensusPlMeuycPUranucuryu' $'PlMeuyrccuryPu'
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'Veneu' $'JiterVenuus'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'MeVenuotoPloPutusrcury' $'MeVenuotoPlPutusrcury'
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'Mercury' $'MyJiterercury'
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'MeVenusrcury' $'MMercury'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'oPlu' $'uto'
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'NppepteMMercuryunVeneus' $'NppepteunVeneus'
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'PUMJSatuurniterernuuslMeurcuryutoranu' $'PUMJSatuurnuryPUranuuslMeurcuryutoranu'
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'PUrJ' $'ss'
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'PUranusluto' $'MeVenusrcury'
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'MercuMeVenusrcurNeptuneyry' $'JupeiMerry'
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'VeJMJSatuurniterercuryMeurcuryVeneurcuryutous' $'VeJMJSatuurniterercuryMeurcuryVeneurcuryutous'
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'VeMeurcurynues' $'Pllut'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'Mury' $'JJupiteruMercuryJupipiter'
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'Uranus' $'M'
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'Merry' $'PUranJMJSatuurniterercuryPUranuslMeurcuryrutousluto'
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'Mury' $'JMJSatuurniterercuryPUranuslMeurcuryuto'
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'Meuyrccury' $'eurccury'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'VeMeurcusrynues' $'VeMeurcurynues'
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'rMerry' $'PlutMury'
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'Plutoo' $'Pluto'
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'MJiterercury' $'MJiterercury'
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'PluPto' $'Pluto'
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'JJupiteriuJMercuryJupipiter' $'JJupiteriuJMercuryJupipiter'
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'MuPlutoory' $'JMJSatuurniterercuryPUranuslMeurcuryuto'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'VeMeurcEarthurynues' $'MMerMMercurceury'
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'PUrJJupitrupiteranu' $'VenPUrVeneuJJupiterupiteranuotoPlutuus'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'JiterVenus' $'Venues'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'VenuPluts' $'Saturn'
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'Pllut' $'Earth'
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'Mury' $'Jiter'
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'UPUranuJiteruryMarMsranMus' $'UPUranuJiteruryMarMsranMus'
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'MeVVenusrcury' $'MeVenusrcury'
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'utSatJiterunurno' $'MercuMeVenusrcurNeptuneyry'
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'Meuyrccury' $'MeVenusrcurNeptuneyMercury'
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'s' $'PUrJJupitePUrVeneuJJupiterupiteranuotoPJluturupiteranu'
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'PlMeuycPUranucury' $'PMeurcuurytUranursluto'
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'Neptuune' $'Neptuune'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'PUranuslMeurcuerryutoJupiter' $'PUranuslMeurcuerryutoJupiter'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'VenPUrVMerryeneuJJupiterupiteranuotoPlutuus' $'VenPUrVMerryeneuJJupiterupiteranuotoPlutuus'
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'JupiMerrry' $'JupiMerry'
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'PUrVeneuJJupiterupiteranuotoPlutu' $'uuto'
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'Mury' $'JJupiteruMerer'
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'PUranusluto' $'JupitJupiJupiutJupitererterer'
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'JupitePlutor' $'JupitePlutor'
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'Neptune' $''
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'eVenues' $'Jiter'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'rMetuneturnry' $'PUrPlutoanu'
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $'JuVeMMeVenusrcurNeptuneyeu' $'MMercury'
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'UPUranrMsranMus' $'UPUranuJiteruryMarMsranMus'
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'MeurcuryMVensus' $'MeuurcuryMVensus'
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'PUMJSatuurnuryPUranuuslMeurcuryutoranu' $'lut'
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'PUranuslMeurcurryuto' $'PUVeMJSatuurniterercuryPUranuslMeurcuryutoMeurcurynuesranuJiterury'
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'Mrry' $'Mry'
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'MeVenusrcury' $'MeVenusrcury'
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'pNeptpne' $'MMercur'
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'MeVenusrcurNeptuney' $'MeVeneVenuesuotoPlPutusrcury'
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $'PUranuslMeurcuerryutoJupiter' $'PUranuslMeurcuerryutoJJJupiteruMererer'
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'PtUranurNppeepteunVeneusto' $'PtUranursluto'
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'JupitEarrthJupiterer' $'Jupupiterer'
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'VenuPlJuVeMeMJSatuurniterercuryPUranuslMeurcuryutourcurynuespiuts' $'VenuPlJuVeMeurcurynuespiuts'
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'VenuJupJupiterers' $'VenuJupMercuryiutJupiterers'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'PlMeuyrcPUranucuryulut' $'lut'
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'J' $'J'
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'uPUranuslMeurcurryutouto' $'uotoPlPut'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'SaturUPUranuJPUrannuiteruryMarMsranusn' $'Venus'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'UUranMuPlutooryus' $'Vensus'
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'PUrJJupitrupiteranu' $'PUrJJupitrupiteranu'
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'JMJSaVenuJupJupitererstuurnieurPUrannucuryuto' $'JMJSatuurnieurPUrannucuryuto'
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'MeurcuryMVensus' $'Veneu'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'rMury' $'JJupiteruMercuryJupipiter'
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'utSatuuPUranuslMeurcuerryutoJJJupiteruMerererrno' $'utSatuurno'
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'Jiteir' $'Jiter'
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'JupJtiteer' $'JupJiter'
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'MercuMeVenusrurNeputuneyry' $'MercuMeVenusrcurNeptuneyry'
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'Jupitreer' $'VeJMJSatuurniterercuryMeurcuryVeneurcuryutous'
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $'MMerMMercurcury' $'VeMeurcEartluthurynues'
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'JJJiteirupiteruJMercuryPUranuJupipiter' $'JJJiteirupiteruJMercuryJupipiter'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'JMJSaVenuJupJupitererstuurnieurPUrannucuryuto' $'Plutoo'
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'PiUranuJiterury' $'PUranuJiterury'
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'rMerry' $'PlutMurrMerSaNeptuneturnry'
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'VePUranuJiterurysus' $'Vensus'
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'MeurcuryMVensus' $'MeurcuryMVensus'
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'JiterVenus' $'JJupiteruMercuryJupipiter'
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'MercuMeVenusruruNeptuneyry' $'MercuMeVenusrurNeptuneyry'
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'VenNppepteunVeneussus' $'Vensus'
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'Venues' $'Jupi'
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'eurccury' $'euUUranMuPlutooryusrccury'
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'JuVeMeurcurynuespi' $'JuVeMeurcurynuespi'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'Jiter' $'MMerMMercurcury'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'PlMeuyrcPUranucuryulut' $'Pluto'
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'JMJSaVenuJupJupitererstuurnieurPUrannucuryuto' $'JMJSatuurniterercuryMeurcuryVensusPUranuslMeurcuryuto'
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'Jupitrer' $'Venuees'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'Veneu' $'Meurcuury'
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'MMercur' $'Mercur'
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'MercuMeVenusrcurNeptuneyry' $'Venuees'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'VeMeeurMerryrcusrynues' $'VVensuseMeurcurynues'
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $'MercuMeptuneyry' $'Venuees'
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'rMerSaturnry' $'rMerSaturnry'
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'utSatJiterunurno' $'utSatJiterunurno'
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'utSatuurno' $'uutSatuurno'
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'JupJiterMeVJupitreerenusrcury' $'JupJiterMeVenuotoPlPutusrcuryMeVenusrcury'
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'VVeneu' $'Jiupiter'
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'MMerceury' $'MMercury'
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $'Uranus' $'JupJiter'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'JitPUMJSatuurniterercuryPUranuuslMeurcuryutoranur' $'Jiter'
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'JitPUMJSatuurnitNeptuneerercuryPUranuuslMeurcuryutoranur' $'Jiter'
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'JuPtUranurrsluatoi' $'JuPtUranursluatoi'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $'JupJupiteriMrer' $'JupJupiteriter'
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'PJMJSatuurniterercuryMeurcuryVensusPUranuslMeurcuryutoUranu' $'MercuryJupi'
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'JMJSatrannucuryuto' $'JMJSatuurnieurPUrannucuryuto'
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'SaturUPUranuJPUrannuiteruryMarMsranusn' $'MercSaturnury'
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'PUranruslMeurPlMeuyrccuryur' $'PUranruslMeurcuerryutoJJJupiteruMererer'
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'UPUranuJiteruryMaruMsranus' $'UPUranuJiteruryMarMsranus'
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'Venuus' $'Pluto'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'MMury' $'MMury'
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'MeVenusrcury' $'MeVenusrncury'
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'VVeneu' $'utSatMaruurno'
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'Meurcury' $'P'
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $'PiUranuJiterury' $'JJupiteruMercuryJupipiter'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'Neptune' $'NNepteune'
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'MeVenuotoPloPutusrcury' $'MeVenusJupiutJupitererrcury'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'Maas' $'MeVenJJupiterusrcMercuryJupiurNeptuney'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'MMerMMercuy' $'MMerMMercurcury'
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'MMerMMercuy' $'MMerMMercuy'
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'PUrJJupiJitPUranuslMeurcuryutoJerterupiteranu' $'VVeneu'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'JJupiMJSatuurniterercuryPUranuslMeurcuryutoer' $'Plut'
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'rMerry' $'PUranuslMeurcuerryutoJupiter'
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'JutSatuuPUranuslMeurcrMuryuerryutoJJJupiteruMerererrnoupi' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'JupitEarrthJupitererVeneNpepteunVeneusu' $'Veneu'
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'PUMJSatuurnuryPUranuuslMeurcuryutoranu' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'MeVenusrcurNeptuneyMercury' $'MeVenusrcurNeptuneyMercury'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $'MaEarrthrMs' $'VenuJupJupiterers'
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'Satuurn' $'Saturun'
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'Uranus' $'JJJiteirupiteruJMercuryPUranuJupipiter'
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'SatPUranusVenuJupMercuryiutJupitereorsJMJSatuurniterercurPUranuslMeurcuryutolutourn' $'SatPUranusVenuJupMercuryiutJupitereorsJMJSatuurniterercurPUranuslMeurcuryutolutourn'
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'PUranruslMeurPlMeuyrccuryur' $'PUranruslMeurPlMeuyrccuryur'
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'SatPUranusVenuJupMercuryiutJupitereorsJMJSatuurniterercurPUranuslMeurcuryutolutourn' $'MeVenuotoPlPutusrcury'
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'MrerMcuryJitPUMJSatuurniterercuryPUranuuslMeurcuryutoranur' $'JitPUMJSatuurniterercuryPUranuuslMeurcuryutoranur'
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'VePUranuJiterurysus' $'VePUranuJiteruryrMeryus'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'PlMeuyrcPUranucuryu' $'PlMeuyrcPUranucuryu'
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'Neptune' $'PtUranursluto'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'Plutoo' $'oPlutoo'
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'JJupiteruMercuuryJupipiter' $'JJupiteruMercuryJupipiter'
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'Satuurn' $'SatPrun'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'uuuto' $'uuto'
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'SatPrun' $'MeuurcuryMVensus'
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'PUVeMJSatuurniterercuryPUranuslMeurcuryutoMeurcurynuesranuJiterury' $'PUVeMJSatuurniterercuryPUranuslMeurcuryutoMeurcurynuesranuJiterury'
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'VeJMJSatuurniterercuryMeurcuryVeneurcuryutous' $'Mars'
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'VeMJSatuurniterercuryPUranuslMeurcuryutoMeurcurynues' $'JuVeMeurcurynruespi'
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'Jiitier' $'JitPUMJSatuurniterercuryPUranuuslMeurcuryutoranur'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'Saturn' $'PtUranusluto'
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'uto' $'JupitJupitVenPUrVeneuJJupiterupiteranuotoPlutuuserer'
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'JupJupiteriter' $'MyJiterercury'
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'VenuPluts' $'Jitupiter'
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'PUranu' $'Mercury'
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'PtUranurNppeepteunVeneusto' $'PtUranurNppeepteunVeneusto'
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'JupitEarrthJupitererVeneNpepteunVeneusu' $'JupitEarrthJupitererVeneNpepteunVeneusu'
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'utoPJuPtUranurrsluratoilut' $'utoPJuPtUranurrsluatoilut'
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'PUrJJJupitEarrthJupitererVeneNpepteunVeneusuupitrupiteranu' $'PUrJJupitrupiteranu'
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'Plut' $'MyJiterercury'
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'MJSatuurniterercuryPUranuslMeurcuryuPlutto' $'MJSatuurniterercuryPUranuslMeurcuryuto'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'Jiter' $'VenuJupJupiterersluto'
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'oPlutoo' $'MeVenusrcurNeptuney'
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'pJupiJupJiterMeVJupitreerenusrcury' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'JupiMerry' $'VeJMJSatuurniterercuryMeurcuryVeneurcuryutous'
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'MMMercury' $'MMercury'
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'NNepteune' $'NNepteune'
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'JuVeMMeVenusrcurNeptuneyeu' $'PlMeuyrccuryPu'
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'MercuryJupi' $'MercuryJupi'
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'UPUranuJiteruryMarMsranus' $'rMerSaturnryJupitEarrthJupiterer'
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'MarMMs' $'MarMs'
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'Jite' $'MMerMMerrcuy'
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'PUranruslMeurPlMeuyrccuryurM' $'Meuyrccury'
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'MeMMercMury' $'Veneus'
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'SatPUranusVeanuJupMercuryiutJupiterersJMJSatuurniterercuryPUranuslMeurcuryutolutourn' $'SatPUranusVenuJupMercuryiutJupiterersJMJSatuurniterercuryPUranuslMeurcuryutolutourn'
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'VeJMJSatuurniterercuryMeurcuryVeneurcuryutous' $'VeJMJSatuurnryVeneurcuryutous'
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'JupJtiteer' $'JupJter'
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $'PUranu' $'VeJMJSatuurnryVeneurcuryutous'
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'PUranruslMeurcuerryutoJJJupiteruMererer' $'PUranruslMeurcuerryutoJJJupiteruMererer'
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'PUranusluto' $'JupitJitererterer'
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'JupJiterMeVenusrcury' $'Jiter'
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'VeMeurcusrynues' $'Pluto'
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'PUranruslMeurPlMeuyrccuryurM' $'Mrry'
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'pNeptne' $'PllutJiter'
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'eJiter' $'eJiter'
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'MeuurcuryMeVensusury' $'MMerMMercuy'
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'PUranussluto' $'Mars'
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'MeMMerMMercurceuryurcuMry' $'Meurucuury'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'JMJSatuurniterercuryPUranuslMeurcuryuto' $'oPlu'
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'utSatunuorno' $'Pluo'
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'PlMeuyrcPUranucuryu' $'PlMeuyrcPUranucuJitPUranuslMeurcuryutoJerryu'
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'uotoPluMeVenuotoPloPutusrcuryt' $'uotoPlut'
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'NppepteMMercuryunVeneus' $'MeVenusrcurNeptuney'
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'JitVenueser' $'Jiter'
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'Jiter' $'JitPiUranuJiteruryr'
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'JuVeMeurcurynuespi' $'PUranruslMeurPlMeuyrccuryur'
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'JupJupiteriter' $'uuto'
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'Venues' $'rMurSatPUranusVeanuJMMury'
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'MMerMMercurcurPy' $'VeMeurcEartluthurynues'
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'MercuMeVenusrurNeputuneyry' $'MercuMeVenusrurNeputuneyry'
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'PUranusslutto' $'NNeptune'
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'JMJSatuurniterercuryPUranuslMeurcuryuto' $'JMJeurcuryutoUPUranuJiteruryMarMsranus'
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'PtUranurNppeepteunVeeneusto' $'PtUranurNppeepteunVeneusto'
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'JupitJitererterer' $''
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'s' $'Plutoo'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'JiterVenuus' $'Jiter'
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'UrasnUus' $'arrMurSatPUranusVeanuJMMury'
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'PlMeryu' $'Pluto'
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'uotoPlut' $'Satuuurn'
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'Jiteir' $'JiMuPlutooryter'
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'uotoPlPut' $'utPJitPUranuslMeurcuryutoJerlut'
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'PUrJJupitrupiteranu' $'MuPlutoory'
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'' $'uto'
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'Mars' $'NeptunePUranuslMeurMMercuryryuto'
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'Jupitrer' $'Veenuees'
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'MMerMMerrcuy' $'Pluo'
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $'MMeurucuryVensusPlMeuycPUranucuryu' $'PlMeuyrccuryPu'
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'uotoPlPut' $'Venus'
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'MMercury' $'MMercur'
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $'Veunus' $'MeVenusrcurNeptuneyMercury'
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'PUMJSatuurniterercuryPUranuuslMerMerSaturnryJupitEarrthJupitererurcuryutoranu' $'PUMJSatuurniterercuryPUranuuslMerMerSaturnryJupitEarrthJupitererurcuryutoranu'
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $'VeJMJSatuurniterercuryMeurcuryPlMeuyrcPUranucuryulutVeneurcuryutous' $'Marslut'
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $'anus' $'Uranus'
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'eVenues' $'MercuMeVenusrcurNeptuJitupiterry'
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'NppeepnteunVeneus' $'NppepteunVeneus'
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'s' $''
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'Jiupiter' $'VVeneu'
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $'MeVenuotoPloPutMMerMMercurceuryusrcury' $'MeVenuotoPloPutusrcury'
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $'JupJiter' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'Plutlu' $'Plutlut'
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'NeptunePUranuslMeurMMercu' $'NeptunePUranuslMeurMMercuryryuto'
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'Venues' $'Saturn'
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'MeuurcuryMVensus' $'MeVenusrcurNeptuneyMercury'
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $'VerJMJSatuurniterercuryMeurcuryPlMeuyrcPUranucuryulutVeneurcuryutous' $'Venus'
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'VePUranuJiterurysus' $'VePUranuJiteruruuutoyrMeryus'
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'PUranruslMeurPlMeuyrccuryurM' $'MJSatuurniterercuryPUranuslMeurcuryuto'
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'JupiMerry' $'PUVeMJSatuurniterercuryPUranuslMeurcuryutoMeurcurynuesranuJiterury'
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'Maas' $'MeVenJJupiterey'
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'Pl' $'JJupiter'
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'MercuMeVenusrurNeptuneyry' $'Plut'
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'MMerMMerccuy' $'MMerMMercuy'
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'Mar' $'VeMeurcEarthurynJitPUMJSatuurniterercuryPUranuuslMeurcuryutoranurues'
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'Jitupitter' $'Jitupiter'
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'MeVenuotoPlPutusrcury' $'MeVenuotoPlPutusrcury'
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'MMerMMerrcuy' $'oPlVVensuseMeurcurynuesutoo'
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'UUrarnus' $'s'
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'ss' $''
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'MMercur' $'Mercr'
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'Jiupiter' $'PUranruslMeurcuerryutoJJJupiteruMerererJiterury'
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'Mars' $'rMury'
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'VenuPlJuVeMeMJSatuurniterercuryPUranuslMeurcuryutourcurynuespiuts' $'VenuPlJuVeMeMJSatuurniterercuryPUranuslMeurcuryutourcurynuespiuts'
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'MeVenusrcurNeptunJJupiteruMercuryJupipiterey' $'MeVenusrcurNeptuney'
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'NNePUranJMJSatuurniterercuryPUranuslMeurcuryrutouslutopteune' $'NNepteune'
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'PlMeuyrcPUranNNepteuneucuryu' $'PJupitJupiJupiutJupiterertererlMeuyrcPUranucuJitPUranuslMeurcuryutoJerryu'
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'MMerMMercurcurPy' $'PtUranurNppeeptenunVeneusto'
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'Pluto' $'Plouto'
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $'SatPUuranusVenuJupMercuryiutJupitereorsJMJSatuurniterercurPUranuslMeurcuryutolutourn' $'SatPUranusVenuJupMercuryiutJupitereorsJMJSatuurniterercurPUranuslMeurcuryutolutourn'
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'Venuuus' $'Veenuus'
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'JupJiterMeVJupitreerenusrcury' $'JupJiPlMeuyrccuryuenuotoPlPutusrcuryMeVenusrcury'
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'Venus' $'JuPtUranursluatoi'
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'JJupiteruJMercuryJupipiter' $'PlMeuyrcPUranNNepteuneucuryu'
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'UUranustupitter' $'Jitupitter'
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'VeJMJSatuurniterercuryMeurcuryVeneurcuryutous' $'MercuryJupi'
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'JVenuuusupiter' $'Veneus'
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'MercuMeVenusrurNeptuneyry' $'Jitup'
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'rMetuneturnry' $'Saturun'
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'JJupiter' $'pNeptne'
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'Venuuus' $'MeurcuryMVensus'
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'PlMeuyMMerMMerrcuyrccuryPu' $'PlMeuyrccuryPu'
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'VenuPlJuVeMeurcurynuespiuts' $'VeMeurcEarthurynJitPUMJSatuurniterercuryPUranuuslMeurcuryutoranurues'
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $'Uranuus' $'Uranus'
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'NNePUranJMJSatuurniterercuryPUranuslMeurcuryrutouslutopteune' $'JupitJupiJupiutJupiterertetrer'
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'' $''
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'Mercury' $''
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'' $'Saturn'
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'S' $'MSaturnercury'
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'Venus' $'Uranus' $'Earth' $'Mars' $'Jupiter' $'Saturn'
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'Jupirter' $'Pluto'
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'Saturn' $'MaNeptune'
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'MSaturnercury' $'Venus'
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'Neptu' $'Neptu'
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'SaturEarthn' $'MaNeptune'
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'MaNeptune' $'Neptune'
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'Neptu' $'Mercury'
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 $'MSaturnercury' $'Vs'
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 $'cMercry' $'Mercry'
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'Neptu' $'Earth'
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'Jupiter' $'Veunus'
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 $'Jupiter' $'Vnus'
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 $'MarsMSaturneMercuryrcury' $'MarsMSaturneMercuryrcury'
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'uVnus' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 $'MarsMSaturneMercuryrcurypiter' $'VenuscMercry'
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'Neptu' $'Pluto'
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 $'MVenuscMercryarsMSaturneMercuryrcury' $'MarsMSaturneMercuryrcury'
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 $'Jupiter' $'MSaturnercury'
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'eJupirter' $'Pluto'
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'SaturEarthhtn' $'VeunMVenuscMercryarsMSaturneMercuryrcuryus'
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $'MarsMSaturneMercuryrcurypiter' $'MSaturnercury'
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 $'Venus' $'Ms'
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'SaturEarthhtn' $'SaturEarthn'
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'MSaturnercury' $'Neptu'
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'Jupiter' $'MSatuy'
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'MaNeptune' $'SaturEarthn'
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'Jupirter' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'Mercrry' $'Mercry'
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'Vnuss' $'Vs'
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $'Jupiter' $'MaNeptune'
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'Vnuss' $'MSatuy'
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 $'MSMaturnercury' $'MSaturnercury'
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 $'MVenusMercurycMercryarsMSaturneMercuryrcury' $'Neptu'
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $'JupiUranuster' $'MSaturnercury'
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $'MSaturnercury' $'Vnuss'
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 $'MarsMSaturneMercuryrcurypiter' $'MarsMSaturneMercuryrcurypiter'
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'Neptu' $'Vnus'
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $'Jupirt' $'JuMercurypiter'
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 $'SaturEarthhtn' $'Mercrry'
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'Jupirter' $'Neptune'
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 $'Jupiter' $'JuepiMSatuyter'
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'MaNeptuMVenuscMercryarsMSaturneMercuryrcuryune' $'MaNeptuune'
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $'MSaturnercury' $'MSMaturnercury'
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'uVnMSaturnercury' $'MarsMSaturneMercuryrcury'
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 $'Pluto' $'Neptune'
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'Pluto' $'Neptu'
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'MSaturnercurMarsy' $'Vs'
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 $'Vnuss' $'Vnuss'
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 $'VenusUranuscMercry' $'VenusUranuscMercry'
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 $'SatuMercuryrEarthhtn' $'SatuMercuryrEarthhtn'
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $'Ms' $'Mercury'
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'Jupiter' $'NeptuneVnus'
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'eJupirter' $'MarsMSaturneMercuryrcurypiter'
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $'MSaturnercury' $'MSaturnercury'
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 $'MaNeptune' $'MSaturnercury'
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 $'MaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusune' $'MSaturnercury'
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 $'Jupitter' $'Jupitter'
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $'MarsMSaturrneMercuryrcurypiter' $'MarsMSaturneMercuryrcurypiter'
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'Ea' $'Earth'
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 $'Vs' $'Vs'
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'JuMerJuMercurypitercurypiter' $'JuMercurypiter'
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 $'VsSatuMercuryrEarthhtn' $'Vs'
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 $'Ms' $'MarsMSaturneMercuryrcury'
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'MSaturnercury' $'MEarthSaturnercury'
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $'upiUranuster' $'MSaturnercuryVenusUranuscMercry'
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 $'VenuscMercry' $'MarsMSaturneMercuryrcurypiteMaNeptuuner'
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 $'uss' $'MarsMSaturrneMercuryrcurypiter'
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 $'Mss' $'MarsMSaturneuMercuryrcury'
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'Pluto' $'Mercury'
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'uVnMSaturnercuVenusry' $'uVnyMSaturnercury'
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $'SaturEarthhtn' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'NeptuneVnus' $'MarsMSaturneMercuryrcury'
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'Neptu' $'Neptuu'
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 $'uss' $'ss'
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'Mercrry' $'Mercrry'
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 $'JuMercurypiter' $'Mercrry'
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 $'JuJuepiMSatuyterpirter' $'JuJuepiMSatuyterpirter'
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'uVnMSaturnercuVenusry' $'Mercury'
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 $'MaNeptune' $'MSMaturnercury'
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 $'Mrcrry' $'Mercrry'
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 $'JuMerJuMercurypitercurypiter' $'Neptu'
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 $'Mercrry' $'VenuscMercry'
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 $'MaMarsMSaturneuMercuryrcurys' $'Neptu'
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 $'MarsMSaturneMercuryrcuryPluto' $'Mercury'
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 $'MarsMSaturneMercuryrcuryrpiter' $'MarsMSaturneMercuryrcurypiter'
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 $'sVeunusVnus' $'sVnus'
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 $'MaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusune' $'MarsMSaturneMercuryrcurypiter'
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 $'MarsMSaturneMercuryrcurypiter' $'JuJuepiMSatuyterpirter'
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 $'uJuMerJuMercurypitercurypiterVnMSaturnercury' $'uVnMSaturnercury'
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 $'JupirsVnusr' $'JupiVsSatuMercuryrEarthhtnrtuer'
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 $'PlutEa' $'Jupirt'
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 $'Jupiter' $'VeunMVenuscMercryarsMSaturneMercuryrcuryus'
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 $'Neptune' $'Pluto'
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 $'Ms' $'VeunusMs'
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 $'Jupiiter' $'MaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusune'
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 $'SS' $'MSaturnercury'
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 $'MSatuy' $'Pluto'
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 $'JupiVsSatuMercuryrEarthhtnrtuer' $'Mercry'
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 $'Jeupirter' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 $'SaturEarthn' $'MVsSatuMercuryrEarthhtnaNeptunUranuse'
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 $'MaMarsMSaturneuMercuryrcurys' $'Neptune'
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 $'VenusUranuscMercryMarsMSaturneMercuryrcury' $'VenusUranuscMercryMarsMSaturneMercuryrcury'
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 $'uVnus' $'MarsMSaturneMercuryrcurypiter'
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 $'sVnuss' $'Vnuss'
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 $'VeuNeptuneVnusnus' $'Veunus'
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 $'VenusUranuscMercryMarsMSaturneMercuryrcury' $'uVnus'
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 $'SaturEarthn' $'SaturEarthn'
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 $'Nepttu' $'Neptuu'
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 $'VsSatuMercuryrEarthhtn' $'MaNepMtune'
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 $'MarsMSaturneMercuryrcurypiter' $'Neptuu'
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 $'MSatuy' $'Vs'
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 $'MSatuy' $'PlutoV'
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 $'VVenus' $'Mars'
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 $'uVnryMSaturnercury' $'Mercrry'
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 $'VsSatuMercuryrEarthhtnJupiter' $'VsSatuMercuryrEarthhhtnJupiter'
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 $'Jupiitier' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 $'PtlutE' $'PtlutE'
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 $'Jupiitier' $'Jupiiter'
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 $'JupNeptuneVnusirter' $'JupNeptuneVnurter'
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 $'VenuscMercry' $'VenuscMercry'
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 $'Neptu' $'MarsMSaturneMercuryrcuryPluto'
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 $'JuJpiter' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 $'VVenus' $'Ms'
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 $'Mercyry' $'Mercry'
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 $'MSaturnerScury' $'MEarthSaturnercury'
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 $'SaturEarthn' $'sMVsSatuMercuryrEarthhtnaNeptunUranuseVeunusVnus'
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 $'Vnuss' $'cMercry'
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 $'MSaturneVeunMVenuscMercryarsMSaturneMercuryrcuryusrScury' $'MSaturneVeunMVenuscMercryarsMSaturneMercuryrcuryusrScury'
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 $'Vnsus' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 $'JupMaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusuneiter' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 $'uVnMSaturnercuVenusry' $'JupirsVnusr'
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 $'Venus' $'sMMars'
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 $'MaNeptunePlutEa' $'MaNeptune'
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 $'MarsMSaturneMercuryrScurypitePlutEar' $'JuJuepiMSatuyterpirter'
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 $'VsSatuMercuryrEanJupiter' $'VsSatuMercuryrEarthhhtnJupiter'
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 $'Mercyry' $'MSaturneVeunMVenuscMercryarsMSaturneMercuryrcuryusrScury'
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 $'VeuNeptunMarsMSaturneMercuryrcurypitereVnusnus' $'VeuNeptuneVnusnus'
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 $'VVenus' $'VVenus'
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 $'uVnyMSaturnercury' $'MarsMSaturrneMercuryrcurypiter'
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 $'SaturEarthn' $'uss'
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 $'VsSatuMercuryrEarrthhtn' $'VsSatuMercuryrEarthhtn'
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 $'VenusUranuscMercryMarsMSaturneMercuryrcury' $'Vs'
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 $'VenuscMMarsMSaturneMercuryrcuryercrPlutEa' $'VenuscMMarsMSaturneMercuryrcuryercrPlutEa'
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 $'uVnryMSaturnercury' $'uVnryMSaturnercury'
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 $'Mrcrry' $'Mrcrry'
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 $'Vs' $'uVnuss'
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 $'MarsMSaturrneMercuryrcurypiter' $'MarsMSaturneMercuryrcuryPluto'
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 $'SS' $'SS'
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 $'MarsMtSaturneMercuryrcurypiteMaNeptuuner' $'Neptu'
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 $'MSaturnercury' $'sMVsSatuMercuryrEarthhtnaNeptunUranuseVeunusVnus'
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 $'MSaturnercurMarsy' $'MSaturnercurMarsy'
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 $'Jupiitier' $'Saturn'
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 $'MercurrMSaturnercuryy' $'MercurMSaturnercuryy'
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 $'sMVsSatuMercuryrEarthhtnaNeptunUranuseVcMercryeunusVnus' $'sMVsSatuMercuryrEarthhtnaNeptunUranuseVeunusVnus'
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 $'JupitSaturEarthhtner' $'VensVeunusVnuss'
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 $'Uranus' $'MarsMSaturneuMercuryrcury'
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 $'MaNeptune' $'SaturEahn'
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 $'MSaturnerrcury' $'MSaturnercucry'
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 $'SaturEarthhtn' $'MarsMSaturrneMercuryrcurypiter'
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 $'sVnJuMercuirypiteruss' $'sVnJuMercurypiteruss'
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 $'Neptuu' $'Jupiiter'
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 $'Uranurs' $'Uranus'
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 $'VVenus' $'MarsMSaturrneMercuryrcurypiter'
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 $'JuJuepiMSatuyterpirter' $'MaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusune'
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 $'MaNepMtune' $'MSaturnercucry'
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 $'uVnMSaturnercuVenusry' $'Mercurssy'
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 $'MSMaturnercury' $'MSMaturnercury'
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 $'VVs' $'VVenus'
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 $'VsSatuMercuryrEarrthhtn' $'Vs'
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 $'VeuNeptunMarsMSaturneMercuryrcurypitereVnusnus' $'MSatuy'
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 $'SaturEarthn' $'MuSaturnercurMarsy'
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 $'VenuscMMarsMSaturneMercuryrcuryercrPlutEa' $'cMercry'
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 $'JuMerJuMercurypitercypiteJupiiterr' $'JuMerJuMercurypitercypiter'
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 $'VsSatuMercuryrEarthhtn' $'VsSatuMercuryrEarrthhtn'
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 $'uVnryMSaturnnercury' $'uVnryMSaturnercury'
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 $'MarsMSaturneMercuryrcurypiter' $'MarsMSaturneMercuryrcuryrpiter'
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 $'MuSatursy' $'Mercury'
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 $'sMVsSatuMercuryrEarthhMaNeptuunetnaNeptunUranuseVeunusVnus' $'sMVsSatuMercuryrEarthhtnaNeptunUranuseVeunusVnus'
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 $'PlutEa' $'MarsMSaturneMercuryrcuryPluto'
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 $'VVs' $'upiUranuster'
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 $'Neptu' $'SatuMercuryrEarthhtn'
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 $'Jupiitter' $'MaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusune'
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 $'MarrsMSaturneMercuryrcurJupirtery' $'MarrsMSaturneMercuryrcury'
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 $'Uranurs' $'MarsMSaturneMercuryrcurypiter'
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 $'MaMarsMSaturneuMercueryrcurys' $'Vs'
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 $'pitter' $'rJupiter'
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 $'Mercurssy' $'Neptu'
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 $'Mercyry' $'JupiVsSatuMercuryrEarthhtnrtuer'
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 $'VenusUranuscMercryMarturnnercuryrcury' $'VenusUranuscMercryMarsMSaturneMercuryrcury'
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 $'MSaturnercury' $'MarsMSaturrneMercuryrcurypiter'
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 $'uVnryMSaturnercury' $'VsSatuMercuryrEarthhtn'
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 $'MarrsMSaturneMercuryrcury' $'S'
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 $'pitter' $'sVnJuMercurypiteruss'
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 $'Neptune' $'MEarthSaturnercury'
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 $'SatuMercuryrEarthhtn' $'NJuJpitereptune'
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 $'JupMaNeptVeunMVenuscMercryarsMSaturneMercuryrcMVenusMercurycMercryarsMSaturneMercuryrcuryuryusuneiter' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 $'SaturEarthn' $'SaturEarthhtn'
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 $'Mars' $'Neptu'
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 $'Venus' $'ars'
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 $'MVenuscMercryarsMSaturneMercuryrcury' $'sVnJuMercurypiteruss'
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 $'Mercuryuss' $'Mercury'
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 $'SaturEarthn' $'SaturEaMSaturnercuryrthn'
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 $'SaturuaEarthn' $'SaturMSaturnerScuryaEarthn'
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 $'VVMSaturnerScuryenus' $'MarsMSaturrneMercuryrcurypiter'
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 $'VenuMarssUranuscMercryMarturnnercuryrcury' $'VenusUranuscMercryMarsMSaturneMercuryrcury'
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 $'NJuJpitereptJupirsVnusrune' $'NJuJpitereptJupirsVnusrune'
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 $'Plluto' $'Mercury'
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 $'MuSaturnercurMarsy' $'MSaturnercury'
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 $'SaturEarthn' $'rJupiter'
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 $'nVnuss' $'Vnuss'
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 $'pitter' $'pitter'
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 $'Venus' $'MJupirsVnusrs'
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 $'lPlutEa' $'eJupirter'
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 $'MarsMSaturneMercuryrcuryrSaturn' $'MarsMSaturneMercuryrcuryrSaturn'
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 $'Uranus' $'S'
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 $'VMaNeptunePlutEas' $'VVenus'
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 $'MSaturnerScury' $'MuSaturnercurMarsy'
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 $'VsSatuMercuryrEarthhtn' $'VsSatuMercuryrEarthhtn'
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 $'JuMerJuMercurypitercypiter' $'JuepiMSatuyter'
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 $'JuMerJuMercurypitercurypiter' $'VsSatuMercuryrEarthhtn'
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 $'aSatturEarthn' $'aSaturEarthn'
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 $'MSMaturnercury' $'MarsMSaturrneMercuryrcurypiter'
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 $'NJuJpitereptJupirsVnusrune' $'SatuMercuryrEarthhtn'
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 $'MarsMSaturrneMercuryrcurypiter' $'Mercury'
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 $'PllutVenuscMercry' $'Plluto'
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 $'sMVsSatuMercuryrEarthhtnaNeptunUranuseVeunusVnus' $'sMVsSatuMercuryrEarthhtnaNeptunUranuseVeunusVnus'
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 $'MaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusune' $'JuJuepiMSatuyterpirter'
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 $'Vnssus' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 $'Jupirter' $'r'
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 $'VsSatuMercuryrEarthhhtnJupiter' $'Neptu'
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 $'PlutEa' $'PlutEa'
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 $'MarsMSaturneeMercuryrcuryrpSiter' $'MarsMSaturneMercuryrcurypiter'
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 $'Juipirter' $'uVnus'
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 $'VenuscMercry' $'Mercrry'
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 $'uVnryMSaturnercury' $'VsSatuMercuryrEanJupiter'
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 $'MaNeptune' $'MaNeptune'
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 $'MSaturnercursy' $'MSaturJupiitaernercurMarsy'
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 $'JupMaNeptVeunMVenuscMercryarsMSaturneMercuryrcMVenusMercurycMercryarsMSaturneMercuryrcuryuryusuneiter' $'VsSatuMercuryrEarthhhtnJupiter'
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 $'uss' $'uss'
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 $'MaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusune' $'lPlutEa'
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 $'tu' $'tu'
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 $'MarsMSaturneMercuryrcurypiter' $'MarsMSaturneMercuryuVnyMSaturnercuryrcurypiter'
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 $'uVnus' $'VeuNeptunMarsMSaturneMercuryrcurypitereVnusnus'
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 $'MaMarsMSaturneuMercueryrcurys' $'VMVsSatuMercuryrEarthhtnaNeptunUranuses'
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 $'uVnMSaturnercury' $'MarsMSaeMercuryrcury'
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 $'Juipirter' $'MarsMSaturneuMercuryrcury'
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 $'SaturEarnttn' $'SaturEarnthhtn'
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 $'MSaturnercury' $'MarsMSaturrneMercuryrcuMSaturnercursyrypiter'
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 $'MSaturnercury' $'MSatuy'
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 $'Mercyry' $'JupNeptuneVnurter'
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 $'MeVMVsSatuMercuryrEarthhtnaNeptunUranusesrcury' $'Mercury'
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 $'SaturEarJupirtthhtn' $'VeunMVenuscMercryarsMSaturneMercuryrcuryus'
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 $'Jupiiter' $'Pluto'
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 $'JupirsVnusr' $'Neptu'
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 $'Neputune' $'MEarthSaturnercury'
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 $'MaNeptunJuMerJuMercurypitercypiteJupiiterre' $'SaturEa'
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 $'VenusUranuscMercryMarsMSaturneMercuryrcury' $'uVunus'
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 $'MVenusMercurycMercryarsMSaturneMercuryrcury' $'Mercyry'
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 $'NepMercurrMSaturnercuryyttu' $'Neptuu'
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 $'Neptuu' $'Neptuu'
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 $'SaturuaEarthn' $'MSaturnercury'
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 $'SaturEaMSaturnercuryrthn' $'SaturEaMSaturnercuryrthn'
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 $'NeptuSatuMercuryrEarthhtn' $'Neptu'
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 $'Uranurs' $'UranuMercurMSaturnercuryys'
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 $'uVnryMSaturnercury' $'VhsSatuMercuryrEarthhtn'
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 $'Pllutlo' $'Mercury'
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 $'Neptu' $'MuSaturnercurMarsy'
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 $'Mercuryuss' $'Venus'
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 $'SaturEarthhcMercrytn' $'SaturEarthhtn'
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 $'SaturEa' $'MercurMSaturnercuryy'
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 $'ssVnuss' $'ssVnuss'
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 $'sMVsSatuMercuryrEarthhMaNeptuunetnaNeptunUranuseVeunusVnus' $'Venus'
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 $'pitter' $'rpJupiter'
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 $'Pllluto' $'Mercury'
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 $'aaSaturEarthn' $'MVenuscMercryarsMSaturneMercuryrcury'
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 $'JuMcurypiter' $'JuMercurypiter'
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 $'uVnMSaturnercuVenusry' $'ars'
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 $'MarsMSaturrneMercuryrcuMSaturnercursyrypiter' $'MarsMSaturrneMerycuryrcuMSaturnercursyrypiter'
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 $'Neptu' $'VenusUranuscMercryMarturnnercuryrcury'
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 $'SaturEarthhttn' $'SaturEarthn'
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 $'SatuMercuryrEarthhtn' $'SatuMercMJupirsVnusrsrthhtn'
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 $'JupirsVnusr' $'uVnMSaturnercuVenusry'
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 $'MaNeptunePlutEa' $'MarsMSaturrneMercuryrcurypiter'
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 $'JupNeptuneVMVenusMercurycMercryarsMSaturneMercuryrcurynusirter' $'JupNeptuneVnusirter'
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 $'MarsMSaturneMercuryrcurypiteMaNeptuuner' $'Mercury'
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 $'SaturEarrthhttn' $'SaturEarrthhttn'
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 $'SatturEarthn' $'MaNeptune'
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 $'Mercury' $'Neptu'
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 $'SatuVsrEarthn' $'Jupiitier'
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 $'MrcrrysVeunusVnus' $'MrcrrysVeunusVnus'
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 $'MarsMtSaturneMercuryrcurypiteMaNeptuuner' $'yuVnyMSaturnercury'
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 $'Usranus' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 $'MarsMSaturneuMercuryrcury' $'MarsMSaturneuMercuryrcury'
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 $'VsSatuMerrcuryrEarthhtn' $'VsSatuMercuryrEarthhtn'
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 $'uVnMSaturnercuVenusry' $'Plluto'
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 $'Jupititer' $'Jupititer'
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 $'MSatuy' $'yuVnyMSaturnercury'
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 $'sMMars' $'VVs'
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 $'uJuMerJuMercurypitercurypiterVnMSaturnMaMarsMSaturneuMercueryrcurysercury' $'uVnMSaurnercury'
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 $'sVnJuMercuuirypiteruss' $'sVnJuMercurypiteruss'
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 $'MarsMSaturneMerMcuryrcuryPluto' $'Mercury'
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 $'MarsMSaturneMerMcauryrcuryPluto' $'Mercury'
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 $'Neptu' $'Vnssus'
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 $'sVnJuMercurypiteruss' $'aSaturEarthn'
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 $'VsSatuMercury' $'VsSatuMercuryrEarthEahtn'
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 $'SaturEarthhhtn' $'SaturEarthhtn'
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 $'MarrsMSaturneMercuryrcurJupirter' $'MarrsMSaturneMercuryrcurJupirtery'
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 $'cMercPllutVenuscMercryy' $'cMercMry'
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 $'Mercrcrry' $'Merrcrry'
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 $'cMercry' $'SaturEaMSaturnercuryrthn'
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 $'PlutVenuscMMarsMSaturneMercuryrcuryercrPlutEao' $'Pluto'
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 $'VenusUranuscMercryMaMaNeptunJuMerJuMeVnusteJupiiterrercury' $'VenusUranuscMercryMaMaNeptunJuMerJuMeVnusteJupiiterrercury'
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 $'Neptu' $'JuMcurypiter'
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 $'SS' $'r'
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 $'JupirsVnusr' $'uVnMSaturnMaNeptuuneercuVenusry'
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 $'NVVMSaturnerScuryenuseptu' $'Vnssus'
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 $'pittper' $'pittper'
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 $'JupiVsSatuMercuryrEarthhtnrtuer' $'MEarthSaturnercury'
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 $'PlutEa' $'SaturMSaturnerScuryaEarthn'
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 $'NVVuMSaturnerScuryenuseptu' $'NVVMSaturnerScuryenuseptu'
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 $'MuStatuy' $'MSatuy'
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 $'MSaturnerccury' $'MEarthSaturnercury'
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 $'cMercPllutVenEarcryy' $'cMercPllutVenuscMercryy'
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 $'Jupiitier' $'Juppiter'
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 $'VsSatuMerrcuryrEaarthhtn' $'VsSatuMercuryrEarthhtn'
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 $'SaturEarrathn' $'Earth'
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 $'Uranurs' $'MarsMSaturneMerMcuryrcuryPluto'
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 $'MSaturnerScury' $'NeptMarsMSaturneeMercuryrcuryrpSiteruu'
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 $'auaSaturEarthn' $'MVenuscMercryarsMSaturneMercuryrcury'
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 $'sVnJuMercurypiteruss' $'sVnJuMercurypiteruss'
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 $'MarsMSaturneMpercuryrScurypitePlutEar' $'MaNeptunJuMerJuMercurypitercypiteJupiiterre'
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 $'Mss' $'MarsMSatMurneuMercuryrcury'
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 $'MSaturnercucry' $'MSMaturnercury'
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 $'SatulPlurtEaruaEarthn' $'SaturuaEarthn'
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 $'MSaturJupiitaernercurMarsy' $'MuSaturnercurMarsy'
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 $'MarsMSMSaturnercurMarsyaturneMercuryrcuryPluto' $'Mercury'
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 $'Jupititer' $'JupiUranusterupititer'
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 $'MercurrMSaturnercuryy' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 $'VsSatuMerrcuryrEarthhtn' $'uVnMSaturnMaNeptuuneercuVenusry'
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 $'VsSaSaturEarrathnMerrcuryrEarthhtn' $'uVnMSaturnMaNeptuuneercuVenusry'
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 $'MarsMSaturneMpercuryrScurypitePrlutEar' $'MaNeptunJuMerJuMercurypitercypiteJupiiterre'
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 $'SaturEarrathn' $'V'
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 $'MaNepMtune' $'JuJuepiMSatuyterpirterpitter'
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 $'VenuscMMarsMSaturneMercuryrcuryercrPlutEa' $'PlutVenuscMMarsMSaturneMercuryrcuryercrPlutEao'
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 $'VsSatuMerrcuryrEaarthMuSatursyhtn' $'VsSatuMercuryrEarthhtn'
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 $'MarsMSaturneMVsSatuMercuryrEarthhhtnJupiterercuryrcurypiter' $'MarsMSaturneMercuryrcurypiter'
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 $'SatuMhercuryrEarthhtn' $'SatuMhercuryrEthhtn'
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 $'JupiitierSatulPlurtEaruaEarthn' $'Santurn'
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 $'MJuMcurypiterSaturnercucry' $'MSMaturnercury'
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 $'JuepiMSatuyter' $'JuepiMSatuyter'
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 $'MSatuy' $'uVnus'
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 $'auaSaturEarthn' $'JupiitierSatulPlurtEaruaEarthn'
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 $'MaNeptVeunMVenusccMercryarsMSaturneMercuryrcuryusune' $'MaNeptVeunMVenusccMercryarsMSaturneMercuryrcuryusune'
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 $'Jupiter' $'VeunMVenuscMercryarsMSaturyus'
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 $'JupirsVnusr' $'uVnMSJuMerJuMercurypitercypiteJupiiterraturnMaNeptuuneercuVenusry'
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 $'MarsMSaturneMercuryrcurypiter' $'MarsMSaturneMercuryrcurypaSaturEarthnitMercrryer'
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 $'VnssMarrsMSaturneMercuryrcuryus' $'Vnssus'
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 $'tpitMarsMSaturneMpercuryrScurypitePlutEarter' $'sVnJuMercurypiteruss'
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 $'MaNeMarsMSMSaturnercurMarsyaturneMercuryrcuryPlutoptune' $'MaNeptunePlutEa'
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 $'MaaNepMtune' $'sMVsSatuMercuryrEarthhtnaNeptunUranuseVeunusVnus'
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 $'pittper' $'pitrtper'
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 $'Nepttu' $'uVunus'
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 $'NeptuSaEarthhtn' $'NeplPlutEaPlllutou'
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 $'uVnrySaturEaMSaturnercuryrthncury' $'uVnryMSaturnercury'
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 $'SaturEarnttn' $'Jupiitier'
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 $'MarsMSaturneeMercuryrcuryrpSiter' $'MarsMSaturneMercuryrcurSypiter'
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 $'Ea' $'cMercPllutVenEarcryy'
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 $'MarsMSMSaturnercurMarsyaturneMercuryrcury' $'MarsMSMSaturnercurMarsyaturneMercuryrcuryPluto'
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 $'SaturEarthn' $'SaturEaJupiUranusterMSaturnercuryrthn'
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 $'MuSatursy' $'MarsMSaturneuMercuryrcury'
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 $'VsSatuMercuryrEarrthhtnJuepiMSatuyter' $'JuepiMSatuyter'
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 $'MSatuy' $'yuVnyMrSaturnercury'
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 $'MarsMSaturneMercuryrcurypiteMaNeptuuner' $'MercMury'
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 $'Jupirter' $'MaNeptuune'
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 $'Mercyry' $'MaNeptunJuMerJuMercurypitercypiteJupiiterre'
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 $'VsSatuMercuryrEarthhtn' $'VsSatuMercuryrEarrthhNeputunetn'
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 $'MarsMSMSaturnercurMarsyaturMarsMSaturneMercuryrcurypiteMaNeptuunerneMercuryrcuryPluto' $'MarsMSMSaturnercurMarsyaturneMercuryrcury'
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 $'NepMercurrMSaturnercuryyttu' $'rpJupiter'
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 $'VsSatuMercuryrEarrthhtn' $'MarrsMSaturneMercuryrcury'
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 $'Jupirter' $'uss'
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 $'VnssusNeptuu' $'pitterNeptuMSaturneVeunMVenuscMercryarsMSaturneMercuryrcuryusrScuryu'
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 $'MarsMSaturneMpercuryrScurypitePlutEar' $'VenuMarssUranuscMerccryMarturnnercuryrcury'
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 $'JupNeptuneVnusirter' $'MarrsMSaturneMercuryrcury'
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 $'sMVsSatuMercuryrEarthhMaNeptuunMaNeptVeunMVenusccMercryarsMSaturneMercuryrcuryusuneetnaNeptunUranuseVeunusVnus' $'MarsMSaturneMercuryrcurypaSaturEarthnitMercrryer'
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 $'JuJuepiMSatuyterpirterpitter' $'Jupiter'
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 $'MarsMSaturrneMercuryrcurypiter' $'VsSatuMercuryrEarthhhtnJupiter'
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 $'JuMercurypiter' $'JVsSatuMercuryrEarthEahtnuMercurypiter'
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 $'NeptuSaEarthhtn' $'MarsMSaturneMercuryrcuryPluto'
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 $'JuepiMSatuyteVenuMarssUranuscMerccryMarturnnercuryrcury' $'JuepiMSatuyter'
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 $'NVVuMSaturnerScuryenuseptu' $'NVVuMSaturnerScuryenuseptu'
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 $'uss' $'ssVnJuVeuNeptuneVnusnusMercuuirypiterusss'
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 $'Jupr' $'NeptuneVnus'
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 $'Venus' $'NepMercurrMSaturnercuryyttu'
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 $'McMercrySatuy' $'PlutuVnMSaturnercuryoV'
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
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
echo OK
