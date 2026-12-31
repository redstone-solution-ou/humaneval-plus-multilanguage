source ./solution.sh

# check CASE STRING EXPECTED
check() {
  local c=$1; shift
  local input=$1 expected=$2 actual
  # The sentinel keeps the trailing newlines of the result; only the
  # newline that ends the output is removed.
  actual=$(decode_cyclic "$input"; printf 'x')
  actual=${actual%x}
  actual=${actual%$'\n'}
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: decode_cyclic returned %q, expected %q\n' "$c" "$actual" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'uzfplzjfzcltmdly' $'fuzzplzjftcllmdy'
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'nzyegaghrzqwrdzxckn' $'ynzaegrghwzqzrdkxcn'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'zxolecqvzyausohgzdod' $'ozxclezqvuyahsodgzod'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'cjhzuelsabstpbq' $'hcjezualstbsqpb'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'lfgmjpqnvzwvbusr' $'glfpmjvqnvzwsbur'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'cvxcvhmtgbeweum' $'xcvhcvgmtwbemeu'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'jgjvebqagrtwheytsyff' $'jjgbvegqawrtyheytsff'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'swbkfgqnvuahcnqgpcu' $'bswgkfvqnhuaqcncgpu'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'ssjgajmprs' $'jssjgarmps'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'enrrdusnffcnkotf' $'renurdfsnnfctkof'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'cpfgdusjrzf' $'fcpugdrsjzf'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'gconqokfgb' $'ogconqgkfb'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'effmnsvrgsdbhffn' $'fefsmngvrbsdfhfn'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'zwsrgynxlmh' $'szwyrglnxmh'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'nqdjadvhlu' $'dnqdjalvhu'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'fpkocdqllglypkj' $'kfpdoclqlygljpk'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'aosjbowaac' $'saoojbawac'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'fvdumeezuebnlkqnvwfc' $'dfveumueznebqlkwnvfc'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'tzfoanbvufs' $'ftznoaubvfs'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'mnzbtfatwfxpqstecjm' $'zmnfbtwatpfxtqsjecm'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'nkxxaitehrj' $'xnkixahterj'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'nwxwbyaavoevbjbig' $'xnwywbvaavoebbjig'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'gmamklorekv' $'agmlmkeorkv'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'rihdqvrbxaycb' $'hrivdqxrbcayb'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'gwvexchafqe' $'vgwcexfhaqe'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'pymjpgzjnva' $'mpygjpnzjva'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'aobgbpwjritkq' $'baopgbrwjkitq'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'nuccsadagbriq' $'cnuacsgdaibrq'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'gdktamtzhdmj' $'kgdmtahtzjdm'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'dcprihgimgnjx' $'pdchrimgijgnx'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'kljtwssfqty' $'jklstwqsfty'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'frbqiejenuvxwoy' $'bfreqinjexuvywo'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'tjfuyuhxly' $'ftjuuylhxy'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'fimmmlfohx' $'mfilmmhfox'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'xwtgrxfyytcyyjdjoni' $'txwxgryfyytcdyjnjoi'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'bzekhcvbldsd' $'ebzckhlvbdds'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'ghzgwvsorsye' $'zghvgwrsoesy'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'xkaxuitdibnplwpucw' $'axkixuitdpbnplwwuc'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'qcszxfbaocdzseekb' $'sqcfzxobazcdesekb'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'ueaztzzgmex' $'auezztmzgex'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'jsjyrkasqpujtnvrbmtr' $'jjskyrqasjpuvtnmrbtr'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'fyiurdclyxoalovncksg' $'ifyduryclaxovlokncsg'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'erxobpjrpkxbsgobas' $'xerpobpjrbkxosgsba'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'lizudkhwdzwjzziyex' $'zlikuddhwjzwizzxye'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'vpuzbwgjyicrh' $'uvpwzbygjrich'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'sajlxmochmknulkxecik' $'jsamlxhocnmkkulcxeik'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'klzoujwdjfwqzk' $'zkljoujwdqfwzk'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'kiccixaihigbhftw' $'ckixcihaibigthfw'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'hyrkynsmkvndymdepsu' $'rhynkyksmdvndymsepu'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'dplbtwiqweagdz' $'ldpwbtwiqgeadz'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'kjrblffzlakwpz' $'rkjfbllfzwakpz'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'hzdeezpqcoxwcwsyyl' $'dhzzeecpqwoxscwlyy'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'wcxtvtdgeymblafldwgq' $'xwcttvedgbymflawldgq'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'ujgibazfslkfyfu' $'gujaibszfflkuyf'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'oqrngzmyfxddlwpbv' $'roqzngfmydxdplwbv'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'vtmdwyiilv' $'mvtydwliiv'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'vghazccwxyibefx' $'hvgcazxcwbyixef'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'jzyhtisowtzheniomrvr' $'yjzihtwsohtzienromvr'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'eksylebplf' $'sekeyllbpf'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'jxevtanxqvhwb' $'ejxavtqnxwvhb'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'joqwqljwckpb' $'qjolwqcjwbkp'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'dkghzktgig' $'gdkkhzitgg'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'ajbtmlaqsegfktujz' $'bajltmsaqfeguktjz'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'xeggrighqjvgjpt' $'gxeigrqghgjvtjp'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'fgkpcfreaypwkstc' $'kfgfpcarewyptksc'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'ucfyampthmhoh' $'fucmyahptomhh'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'pcyzbxlzmud' $'ypcxzbmlzud'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'hualgpgmtpv' $'ahuplgtgmpv'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'dofgkmknkdhimryg' $'fdomgkkknidhymrg'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'btvvhktzpvkuekialfq' $'vbtkvhptzuvkiekfalq'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'hbvgnvmuxckcqjvx' $'vhbvgnxmucckvqjx'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'qhwrawfsmuevokszgfqy' $'wqhwramfsvuesokfzgqy'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'uakqzvnihhfcwz' $'kuavqzhnichfwz'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'rlnvwwhoxlwkyibhnjg' $'nrlwvwxhoklwbyijhng'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'cmprarjwtqovlcizhgpu' $'pcmrratjwvqoilcgzhpu'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'rbfrlfpxzfm' $'frbfrlzpxfm'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'lutbkxocedmbfctzmuy' $'tluxbkeocbdmtfcuzmy'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'oajodvoerl' $'joavodroel'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'bvmxponldendphf' $'mbvoxpdnldenfph'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'jdliznkftyvzwdqty' $'ljdniztkfzyvqwdty'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'hkbaihpjquf' $'bhkhaiqpjuf'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'hhneeogusm' $'nhhoeesgum'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'qvnehikoshpzahmfkep' $'nqviehskozhpmahefkp'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'urrclsjxeosc' $'rursclejxcos'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'ghfmyzjawzulrop' $'fghzmywjalzupro'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'ycqtsqaatceckf' $'qycqtstaaccekf'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'ipybztxdkypoxjuhf' $'yiptbzkxdoypuxjhf'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'ozjthdoukvrqjb' $'jozdthkouqvrjb'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'ipfbolvlrwwtznrdbta' $'fiplborvltwwrzntdba'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'xzhjnclgnihoinfs' $'hxzcjnnlgoihfins'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'pfkwcebjnkoudgosogtj' $'kpfewcnbjukoodggsotj'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'aqbojzzuehqwirlx' $'baqzojezuwhqlirx'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'mulyzumnbuzr' $'lmuuyzbmnruz'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'nzdtnhuxogdzdguy' $'dnzhtnouxzgdudgy'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'juvowhyjstne' $'vjuhowsyjetn'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'ybzdvuvvwyeyxepv' $'zybudvwvvyyepxev'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'dyunpcsjbdozu' $'udycnpbsjzdou'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'hfbhubqoykkyrwjx' $'bhfbhuyqoykkjrwx'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'bkkjxpyfzrtcqpqna' $'kbkpjxzyfcrtqqpna'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'hpncxsmjpus' $'nhpscxpmjus'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'abcdefghijk' $'cabfdeighjk'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'abcdefghijklmnopqrstuvwxyz' $'cabfdeighljkomnrpqustxvwyz'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'1234567890' $'3126459780'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'The quick brown fox jumps over the lazy dog.' $'eThu qkicr bnowo fjx pumos rveh tle yazo dg.'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'Testing 123, testing 123.' $'sTenti1g ,23e tist ng312.'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'abc' $'cab'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'ab' $'ab'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'a' $'a'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'' $''
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'foo bar' $'ofoa br'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'5670' $'7560'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'Testing 123, testi3ng 123.' $'sTenti1g ,23e tistg3n2 13.'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'aaTesting 123, testi3ng 123.b' $'Taatesgin2 1 3,ste3ti ng312.b'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'Testing5670 123, testingabc 123.' $'sTenti6g5 70312t, tesgincab2 13.'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'DQVw' $'VDQw'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'bc' $'bc'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'aTesting 123, testi3ng 123.ab' $'eaTist ng312t, tesni31g .23ab'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.' $'sTenti6g5h7Tqe cuibk wrofn  oxmju pseovtr  hezlady .og10 ,23sTenti1g ,23e tist ng312t. tesgincab2 13.'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'Testing567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.' $'sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312r.bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312.'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'Testing 123, testi3ng 123..' $'sTenti1g ,23e tistg3n2 1.3.'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'aTesting 123, tTesting 123, testi3ng 123..esti3ng 123.ab' $'eaTist ng312t, sTenti1g ,23e tistg3n2 1.3.tesni31g .23ab'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'Testing567The quick Testing567The quick brown fox jumps over the lazy dog.0 123abcdefghijklmnopqrstuvwxyz,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.' $'sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1b3aecdhfgkijnlmqoptrswuvzxye,Tist ng312t, tesgin2 1 3.stentibga1c .23obr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .23'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'aTesteing 123, tTesting 123, testi3ng 123..esti3ng 123.ab' $'eaTestgin2 1 3,etTist ng312t, tesni31g .23s.e3ti ng312b.a'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'Testing 123, tessting 123.' $'sTenti1g ,23e ttssgin2 13.'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'Testing 123, testi3ng 12a3..' $'sTenti1g ,23e tistg3n2 1.a3.'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'Testing 123t, testi3ng 123..' $'sTenti1g t23t, tesni31g .23.'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'Testing 123, tsessting 123.' $'sTenti1g ,23s tsesnti1g .23'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'Tabcdefghijklmnopqrstuvwxyzesting 123t, testi3ng 123..' $'bTaecdhfgkijnlmqoptrswuvzxytesgin2 1,3te tistg3n2 1.3.'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'aabc' $'baac'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'aaTesbting 123, testi3ng 123.b' $'Taabesnti1g ,23e tistg3n2 1b3.'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testinTesting567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.g 123. testingabc 123.' $'sTenti6g5h7Tqe cuibk wrofn  oxmju pseovtr  hezlady .og10 ,23sTenti1g ,23e tistenTist5ngT67 heiqu cksTenti6g5h7Tqe cuibk wrofn  oxmju pseovtr  hezlady .og10 ,23sTenti1g ,23e tist ng312t. tesgincab2 1b3.wrofn  oxmju pseovtr  hezlady .og10 ,23sTenti1g ,23e tist ng312t. tesgincab2 1g3.2 1 3.stentibga1c .23'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'Testing 123, tes1ting 123..' $'sTenti1g ,23e tts1gin2 1.3.'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'Testin,g5670 123, testingabc 123.' $'sTenti5,g0672 1 3,stentibga1c .23'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'cEEXtcV' $'EcEcXtV'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'Testing567The quick Testing567The quick brown fox jumps over the lazy dog.0 123abcdefghijklmnopqrstuvwxyz,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.1234567890' $'sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1b3aecdhfgkijnlmqoptrswuvzxye,Tist ng312t, tesgin2 1 3.stentibga1c .23obr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .233126459780'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'bbc' $'cbb'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'Testing,g5670 123, testing3abc 123.' $'sTentigg,75610 ,23e tist3ngcab2 13.'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'acaabc' $'aaccab'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'Testing567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testinTesting567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.g 123. testingabc 123.0 123,Testing 123, testing 123. testingabc 123.' $'sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312r.bnowo fjx pumos rveh tle yazo dTg.tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stentisTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312r.bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312 .g312t. tesgincab2 103.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312.'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'Testing 123Testing 123, tsessting 123., testi3ng 12a3..' $'sTenti1g T23tesgin2 1 3,etstssgin2 1,3.e tistg3n2 1.a3.'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'Testing567The quick Testing567The quick brown fox jumps over tn fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.1234567890' $'sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rven to fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc3122.153486790'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'abcdefgghijk' $'cabfdehggkij'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'The quicox jumps over the lazy dog.' $'eThu qoicjx pumos rveh tle yazo dg.'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'Testing567The quick Testing567The quick brown fox jumps over the lazy dog.0 123abcdefghijklmnopqrstuvwxyz,Testing 123, testing 123. testingabc 123.brown fox jumps over the l1234567890azy dog.0 123,Testing 123, testing 123. testingabc 123.' $'sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1b3aecdhfgkijnlmqoptrswuvzxye,Tist ng312t, tesgin2 1 3.stentibga1c .23obr wnxfou jsmpv o ereth1 l423756089yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312.'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'Testing 123, tesstinng 123.' $'sTenti1g ,23e ttssnin1g .23'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'Testing Tabcdefghijklmnopqrstuvwxyzesting 123t, testi3ng 123..123, tes1ting 123..' $'sTentiTg cabfdeighljkomnrpqustxvweyzist ng312 t,ste3ti ng3121..,23e tts1gin2 1.3.'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'Testing567Tohe quick brown fox jumps over the lazy dog.0 123,Testing 123, testinTesting567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.g 123. testingabc 123.' $'sTenti6g5o7T heiqu ckobr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesTintesgin756eThu qkice Tist5ngT67 heiqu ckobr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .23obr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .231g .23e tistang bc312.'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'aTesting 123, tTesti3ng 123..estii3ng 123.ab' $'eaTist ng312t, sTe3ti ng312e..istni31g .23ab'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'aing 123, testi3ng 123.b' $'nai1g ,23e tistg3n2 1b3.'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'TestiTesting567The quick Testing567The quick browThe quick brown fox jumps over the lazy dog.n fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.ng 123t, testi3ng 123..' $'sTeTtitesgin756eThu qkice Tist5ngT67 heiqu ckobrhwTqe cuibk wrofn  oxmju pseovtr  hezlady .ogfn  oxmju pseovtr  hezlady .og10 ,23sTenti1g ,23e tist ng312t. tesgincab2 1b3.wrofn  oxmju pseovtr  hezlady .og10 ,23sTenti1g ,23e tist ng312t. tesgincab2 1n3.1g t23t, tesni31g .23.'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'Testing567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testinTesting567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123,  123,Testing 123, testing 123. testingabc 123.' $'sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312r.bnowo fjx pumos rveh tle yazo dTg.tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stentisTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312.'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'Testing 123, ttetsti3ng 123.' $'sTenti1g ,23t tset3ti ng312.'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'Testing567The quick Testing567The quick brown fox jumps over tn fox jumps ovrer the lazy dog.0 123,Testing 123, testing 123. testingabc 123.1234567890' $'sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rven to fjx pumos evrtr  hezlady .og10 ,23sTenti1g ,23e tist ng312t. tesgincab2 113.423756089'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'aaTesbting 123, testi3ng 123.babc' $'Taabesnti1g ,23e tistg3n2 1b3.cab'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'The quick brown fox jumps over the la' $'eThu qkicr bnowo fjx pumos rveh tle a'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'aaTesbting a123, testi3ng 123.bTesting 123, tessting 123.abc' $'Taabesntiag 312t, tesni31g .23ebTist ng312t, sesnti1g .23cab'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'Testing567Tohe quick brown fock brown fox jumps over the lazy dog.0 123,Testing 123, teaing 123, testi3ng 123.bsting 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.g 123. testingabc 123.' $'sTenti6g5o7T heiqu ckobr wncfobk wrofn  oxmju pseovtr  hezlady .og10 ,23sTenti1g ,23e tnai1g ,23e tistg3n2 1b3.ist ng312t. tesgincab2 1b3.wrofn  oxmju pseovtr  hezlady .og10 ,23sTenti1g ,23e tist ng312t. tesgincab2 1g3.2 1 3.stentibga1c .23'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'Te1sting 123, tes1ting 123..' $'1Teist ng312t, 1esnti1g .23.'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'The quick brows over the lazy dog.' $'eThu qkicr bsowv o eretha l zygdo.'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'The quick brown fTesting567The quick Testing567The quick brown fox jumps over the lazy dog.0 123abqcdefghijklmnopqrstuvwxyz,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.ox jumps over the la' $'eThu qkicr bnowT ftesgin756eThu qkice Tist5ngT67 heiqu ckobr wnxfou jsmpv o eretha l zygdo .0312qabecdhfgkijnlmqoptrswuvzxye,Tist ng312t, tesgin2 1 3.stentibga1c .23obr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .23 oxmju pseovtr  hela'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'The quick brown fox jumTesting567The quick Testing567The quick brown fox jumps over tn fox jumps ovrer the lazy dog.0 123,Testing 123, testing 123. testingabc 123.1234567890 lazy dog.' $'eThu qkicr bnowo fjx Tumtesgin756eThu qkice Tist5ngT67 heiqu ckobr wnxfou jsmpv o er tnxfou jsmpv orreh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc3122.1534867 90zlady .og'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'Testing 123, ttetst123.' $'sTenti1g ,23t tset2t13.'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'Testing 123Testing 123, tsessting 123., testi3nTesting567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.2a3..' $'sTenti1g T23tesgin2 1 3,etstssgin2 1,3.e tistT3ntesgin756eThu qkice Tist5ngT67 heiqu ckobr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .23obr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .2332a..'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'Testing 123, ti3ng 123.' $'sTenti1g ,23i tg3n2 13.'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'Testing 123, testi3ng 12' $'sTenti1g ,23e tistg3n2 1'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'Testing5670 123, testingbabc 123.' $'sTenti6g5 70312t, tesginbba1c .23'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'aTesting 123, tTesting 123, testi3ng 1Testing567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testinTesting567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.g 123. testingabc 123.0 123,Testing 123, testing 123. testingabc 123.23.ab' $'eaTist ng312t, sTenti1g ,23e tistg3nT 1tesgin756eThu qkice Tist5ngT67 heiqu ckobr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .23obr wnxfou jsmpv o eretha l zygdoe.Tist5ngT67 heiqu ckobr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesTintesgin756eThu qkice Tist5ngT67 heiqu ckobr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .23obr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .231g .23e tistang bc312 .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .23.23ab'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'Testing 123, ttetst123.V' $'sTenti1g ,23t tset2t1V3.'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'aTesting 123, tTesti3ng 123.Te1sting 123, tes1ting 123..' $'eaTist ng312t, sTe3ti ng312e.Tt1sgin2 1 3,stei1t ng312..'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'The quick brown fox jumTesting567The quick Testing567The quick brown fox jumps over tn fox jumps ovrer the lazy dog.0 123,Testing 1Testing 123,aTesting 123, tTesti3ng 123..estii3ng 123.ab ti3ng 123.23, testing 123. testingabc 123.1234567890 lazy dog.' $'eThu qkicr bnowo fjx Tumtesgin756eThu qkice Tist5ngT67 heiqu ckobr wnxfou jsmpv o er tnxfou jsmpv orreh tle yazo d0g.2 1T3,tesginT 1tesgin2 1a3,sTenti1g ,23T ttesni31g .23s.eitig3n2 1a3.tb ni31g .23,23e tist ng312t. tesgincab2 113.423756089a l zygdo.'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'Te1stingTesting 123, testi3ng 12a3.. 123, tes1ting 123..' $'1TeistTngtesgin2 1 3,ste3ti nga12.3.2 1 3,stei1t ng312..'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'aTesting 123, testi3ng 123..caabc' $'eaTist ng312t, tesni31g .23a.ccab'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'c' $'c'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'Te2sting 123, ttetstTesting 123, ttetst123.V123.V' $'2Teist ng312t, tteTsttesgin2 1 3,etttts3121.V.23V'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'Testing567The quick Testing567The quick brown fox jumps over the lazy dog.0 123abcdefgTesting,g5670 123, testing3abc 123.hijklmnopqrstuvwxyz,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.1234567890' $'sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1b3aecdTfgtesgin5,g0672 1 3,stentiag3 bc312i.hljkomnrpqustxvw,yzsTenti1g ,23e tist ng312t. tesgincab2 1b3.wrofn  oxmju pseovtr  hezlady .og10 ,23sTenti1g ,23e tist ng312t. tesgincab2 113.423756089'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'cc' $'cc'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'The quick brown fTesting567The quick Testing567The quick brown fox jumps over the lazy dog.0 123abqzcdefghijklmnopqrstuvwxyz,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.ox jumps over the la' $'eThu qkicr bnowT ftesgin756eThu qkice Tist5ngT67 heiqu ckobr wnxfou jsmpv o eretha l zygdo .0312qabdzcgefjhimklpnosqrvtuywxTz,tesgin2 1 3,stenti1g .23e tistang bc312r.bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312x.ou jsmpv o eretha l'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'The quick brown fTesting567The quick Testing567The quick brown fox jumps over the lazy dog.0 123abqzcdefghijklmnopqrstuvwxyz,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.ox jumps over the laabcdefgghijk' $'eThu qkicr bnowT ftesgin756eThu qkice Tist5ngT67 heiqu ckobr wnxfou jsmpv o eretha l zygdo .0312qabdzcgefjhimklpnosqrvtuywxTz,tesgin2 1 3,stenti1g .23e tistang bc312r.bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312x.ou jsmpv o eretha lcabfdehggkij'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'TeaTesting 123, tTesti3ng 123..estii3ng 123.absting567The quick brownn fox jump' $'aTesTenti1g ,23T ttesni31g .23s.eitig3n2 1a3.tbsgin756eThu qkicr bnowfn  oxmjup'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'Testing567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.TestingaTesteing 123, tTesting 123, testi3ng 123..esti3ng 123.ab567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testinTesting567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.g 123. testingabc 123.0 123,Testing 123, testing 123. testingabc 123.' $'sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312r.bnowo fjx pumos rveh tle yazo dTg.tesgineaTestgin2 1 3,etTist ng312t, tesni31g .23s.e3ti ng312b.a756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stentisTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312r.bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312 .g312t. tesgincab2 103.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312.'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'Testing 1Testing567The quick Testing567The quick brown fox jumps over tn fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.123456789023, tsessting 123.' $'sTenti1g sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rven to fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc3122.1534867290 3,etstssgin2 13.'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'Testing,g56123456789070 123, testing3abc 123.' $'sTentigg,156423756089 70312t, tesginb3a1c .23'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'2Testing567Tohe quick brown fock brown fox jumps over the lazy dog.0 123,Testing 123, teaing 123, testi3ng 123.bsting 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.g 123. testingabc 123.bc' $'e2Tist5ngT67eohu qkicr bnowo f ckobr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, iea ng312t, tesni31g .23tbsgin2 1 3.stentibga1c .23obr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .231g .23e tistang bc312c.b'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'aTesting 1Testing567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.esti3ng 123..caabc' $'eaTist nge1Tist5ngT67 heiqu cksTenti6g5h7Tqe cuibk wrofn  oxmju pseovtr  hezlady .og10 ,23sTenti1g ,23e tist ng312t. tesgincab2 1b3.wrofn  oxmju pseovtr  hezlady .og10 ,23sTenti1g ,23e tist ng312t. tesgincab2 1e3.istg3n2 1.3.acabc'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'Testisng 123, tes1ting 123..' $'sTesti ng312t, 1esnti1g .23.'
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'Tabcdefghijklmnopqrstyzesting 123t, testi3ng 123..' $'bTaecdhfgkijnlmqoptrseyzist ng312 t,ste3ti ng312..'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'Te1stingTesting 123, testTesting567The quick Testing567The quick bro1wn fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.i3ng 12a3.. 123, tes1ting 123..' $'1TeistTngtesgin2 1 3,steetTist5ngT67 heiqu cksTenti6g5h7Tqe cuibk 1ro wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .23obr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .23ni31g 32a ..312t, 1esnti1g .23.'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'Te1sting 123, tesng 123..' $'1Teist ng312t, nes1g .23.'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'abcdefghfijk' $'cabfdefghkij'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'aing 123, 2gtesti3ng 123.b' $'nai1g ,23g 2ste3ti ng312.b'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'aTesteinbg 123, tTesting 123, testi3ng 123..esti3ng 123.ab' $'eaTestbin1g ,23T ttesgin2 1 3,ste3ti ng312e..istg3n2 1a3.b'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 12cc3, testing 123. testingabc 123.' $'sTenti6g5h7Tqe cuibk wrofn  oxmju pseovtr  hezlady .og10 ,23sTenti1g c2c 3,stenti1g .23e tistang bc312.'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'Testing 123, aaTesbting 123, testi3ng 123.babctesti3ng 12a3..' $'sTenti1g ,23a asTeibt ng312t, tesni31g .23bbaectistg3n2 1.a3.'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'aTesting 123,aTesting 123, tTesting 123, testi3ng 1Testing567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testinTesting567The quick Testing567The quick brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.g 123. testingabc 123.0 123,Testing 123, testing 123. testingabc 123.23.ab3..' $'eaTist ng312T,atesgin2 1 3,etTist ng312t, tesni31g sTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312r.bnowo fjx pumos rveh tle yazo dTg.tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stentisTenti6g5h7Tqe cuiTk tesgin756eThu qkicr bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312r.bnowo fjx pumos rveh tle yazo d0g.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc312 .g312t. tesgincab2 103.2 1T3,tesgin2 1 3,stenti1g .23e tistang bc3123.2b.a.3.'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'Testing567The quick brownz fox jumps over the lazy dog.0 123,Testing 123, testing 1203. testingabc 123.' $'sTenti6g5h7Tqe cuibk wro nzxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1.03e tistang bc312.'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'Testing567The quick Testing567The qujick brown fox jumps over tn fox jumps ovrer the lazy dog.0 123,Testing 123, testing 123. testingabc 123.1234567890' $'sTenti6g5h7Tqe cuiTk tesgin756eThu qcjibk wrofn  oxmju pseovtr fn  oxmju psrov eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .233126459780'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'Tesbting 123, aaTesbtin3g 123, testi3ng 123.babctesti3ng 12a3..' $'sTeibt ng312a, eaTtsb3in1g ,23e tistg3n2 1b3.cabste3ti nga12.3.'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'aTeststi3ng g123.ab' $'eaTsst3ti ng2g1a3.b'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'aTesting 123, tTesti3ng 123..estii3ng 123.Te2sting 123, ttetstTesting 123, ttetst123.V123.V' $'eaTist ng312t, sTe3ti ng312e..istni31g .232Teist ng312t, tteTsttesgin2 1 3,etttts3121.V.23V'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'Te1stingTesting 123, testTesting567The quick Testing567The quick bro1wn fox jumps over the lazy dog.0 123,Testing 123, testing 123. testingabc 123.brown fox jumps over the lazy dog.0 123,Testing 123, testincg 123. testingabc 123.i3ng 12a3.. 123, tes1ting 123..' $'1TeistTngtesgin2 1 3,steetTist5ngT67 heiqu cksTenti6g5h7Tqe cuibk 1ro wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tesgin2 1 3.stentibga1c .23obr wnxfou jsmpv o eretha l zygdo .0312e,Tist ng312t, tescin1g .23e tistang bc3123.i nga12.3.2 1 3,stei1t ng312..'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'thisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectly' $'ithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortecly'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'hjghgicuegtfbawqwemumeuifsunakjqskjpskabdh' $'ghjihgecufgtwbaeqwmmuieuufsknasjqpkjaskhbd'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'4%^&*876tylrmlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfug' $'^4%8&*t76rylsmlokonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfu'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ' $'cabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTXVWYZ'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'abcd' $'cabd'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'abcdefghijklmno' $'cabfdeighljkomn'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'abcdefghijklmnop' $'cabfdeighljkomnp'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'123456' $'312645'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'ababccdd' $'aabcbcdd'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'ababccdababccdd' $'aabcbcbdacabdcd'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'abcdefghijklmnopqrstuvwxyzabc' $'cabfdeighljkomnrpqustxvwayzbc'
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'abcdefghjijklmnopqrstuvwxyzabc' $'cabfdejghkijnlmqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'aabcdefghijklmnopqrstuvwxyzbcd' $'baaecdhfgkijnlmqoptrswuvzxydbc'
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'abcdefghijklmnopqrstuvwxy' $'cabfdeighljkomnrpqustxvwy'
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'abcdefghijklmnopqrstuvwxyzbabc' $'cabfdeighljkomnrpqustxvwbyzcab'
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'ababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyababccdd' $'aabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytlaabcbcdd'
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'abcdefghjijklnopqrstuvwxyzabc' $'cabfdejghkijolnrpqustxvwayzbc'
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'thisisaverylongstringbutitshouldstillbabcdefghijklmnopeencodedanddecodedcorrecly' $'ithssieavlrygonrstgintbusituhosldltialbdbcgefjhimklpnoneedcoaeddndoecddercocrely'
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'abcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabc' $'cabfdeighljkomnrpqustxvwbyaecdhfgkijnlmzopbbac'
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'ababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccdd' $'aabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddrncdeeododcerrlctbyacabdcd'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'abcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyababccddcdefghijklmnopzbabc' $'cabfdeighljkomnrpqustxvwbyaaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytlaabcbccddfdeighljkomnbpzcab'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'abcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabc' $'cabfdeighljkomnrpqcabfdeighljkomnrpqustxvwsyzvtuywxcabfdeighljkomnbpzcab'
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfug' $'^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytcccjbnfukug'
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'abcdefghijklmnopqrstuvbc' $'cabfdeighljkomnrpqustcvb'
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'hjghgicuegtfbawqwemeuifsunakjqskjpskabdh' $'ghjihgecufgtwbaeqwumesifaunqkjjskkpsdabh'
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'abcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'abcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabc' $'cabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddrncdeeododcerrlctbyacabdcdighljkomnrpqustxvwayzbc'
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'abcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmno' $'cabfdeighljkbaaecdhfgjjinklpohsqrvtuywxbzancmo'
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'abcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugc' $'cabfdejghkijnlmqoptrswuvzxy4ab&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfgc'
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'abcdefghijklmnopqrstuvwxyabcdefghjklmnopzbabc' $'cabfdeighljkomnrpqustxvwbyaecdhfgljkomnbpzcab'
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'abcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugc' $'cabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytcccjbnfukcug'
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'abcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooifnmwdddf%*^&yttcccbnjukfugc' $'cabfdejghkijnlmqoptrswuvzxy4ab&%^7*8y6tryllmtoskfoiwnmddd*f%y^&cttbccunjukfgc'
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'hhjghabcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcgicuegtfbawqwemumeuifsunakjqskjpskabdh' $'jhhaghdbcgefihjljkomnrpqustxvwayz%b4*^&687ytymlrstlokonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfuicgecufgtwbaeqwmmuieuufsknasjqpkjaskhbd'
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'4%^&*876tylrmlskoukfug' $'^4%8&*t76rylsmlukoukfg'
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'abcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'abccdd' $'cabdcd'
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'abcdefghijklmunopqrstuvbc' $'cabfdeighljknmuqoptrsbuvc'
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'abcdefghijklmnopmqrstuvwxyzbabc' $'cabfdeighljkomnqpmtrswuvzxybbac'
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'abcc' $'cabc'
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'abcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'abcdefghijklmunopqrstnuvbc' $'cabfdeighljknmuqoptrsvnubc'
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'abcdefghijklaabcdefghjijklnohpqrsmtuvwxyzabcmno' $'cabfdeighljkbaaecdhfgjjinklpohsqrumtxvwayzmbcno'
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'abcdefghjijklnopqlsbnjukfuguvwxyzabc' $'cabfdejghkijolnlpqnsbkjugfuwuvzxycab'
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'abcdefghijklmnopqrstabccdduvwxyabcdefghjklmnopzbalbc' $'cabfdeighljkomnrpqastcbcuddxvwbyaecdhfgljkomnbpzbalc'
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'thisisaverylongstringbutitshouldstillbeencodedanddelcodedcorrectly' $'ithssieavlrygonrstgintbusituhosldltielbceneodndaeddolcddercocreytl'
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'SVmyrpYEn' $'mSVpyrnYE'
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'abcdefghuijklmthisisaveryloklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughkijtlmshiaisrveoylmklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'thisisaverylongstringbueencodedanddecodedcorrecly' $'ithssieavlrygonrstginebuceneodndaedddcocedrorlecy'
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'abcdefghijkabcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyababccddcdefghijklmnopzbabclmnvwxyzabccddbabc' $'cabfdeighajkdbcgefjhimklpnosqrvtuywxaabbbadccithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortecalybbadccddcgefjhimklpnoazblbcvmnywxbzadccadbbc'
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'aabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabc' $'baaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbadcchdgkijnlmqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'thisisaverylongstringbllbeencodedanddecodedcorrectly' $'ithssieavlrygonrstginlblebeoncddedancdeeododcerrlcty'
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'abcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvyzabc' $'cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrsyuvbzac'
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzac'
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'aabcdefghijdklmnopqrzbd' $'baaecdhfgdijmklpnozqrbd'
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'SVmyrSpYEn' $'mSVSyrEpYn'
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'abcdefghjdijklnopqrstuvwxyzabc' $'cabfdejghjdinklqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'abcdefghuijklmthisisaeverylongstringbutitshouldabcdefghijklmnostillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvyzabc' $'cabfdeughkijtlmshiaiseevlrygonrstgintbusituhoalddbcgefjhimklsnoltialbcabfdeighcjbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuayzbc'
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'adabcdefghijklmnopqrstuvwxyzbcd' $'aaddbcgefjhimklpnosqrvtuywxczbd'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'abcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabacbdfdeighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzac'
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'abcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefgheijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabacbdfdeeghkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzbc'
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'4%^&*8%*^&yttcccbnj123456kfug' $'^4%8&*^%*t&yctcncb2j1534f6kug'
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabc' $'cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepennyqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'abcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^%*^&yttcccbnjukfugc' $'cabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyytrm*^%y^&cttbccunjukfgc'
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'abcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^%*^&yttcccbnjukfabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^%*^&yttcccbnjukfugcugc' $'cabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyytrm*^%y^&cttbccunjakfdbcgefihjljkomnrpqustxvwzhy4ab&%^7*8y6tryl^mt^%*t&yctcncbkjugfugcuc'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'ababccdabcdefghijkabcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyababccddcdefghijklmnopzbabclmnvwxyzabccddbabc' $'aabcbcbdaecdhfgkijcabfdeighljkomnrpqustxvwbyaaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytlaabcbccddfdeighljkomnbpzcabnlmxvwayzcbcbddcab'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'aabcdefababccdthisisaverylongstringbutitshouldstillbeencodedardnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabc' $'baaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedardndoecddercocreytlaabcbcgddjhimklpnosqrvtuywxbzac'
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'thisisaverylongstringbllbieencodedanddecodedcorrectly' $'ithssieavlrygonrstginlblebiceneodndaedddcocedrortecly'
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'abcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrstuvwxabcdefghjijklnopqrstuvwxyzabcyzabc' $'cabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddrncdeeododcerrlctbyacabdcdighljkomnrpqustxvwcabfdejghkijolnrpqustxvwayzybcbzac'
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'aabcdefghijklmnopqrstuvwxyabcdefghjklmnopzbabcbcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabc' $'baaecdhfgkijnlmqoptrswuvaxydbcgefkhjnlmzopbbaccbfdeighljkomnrpqcabfdeighljkomnrpqustxvwsyzvtuywxcabfdeighljkomnbpzcab'
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'abcabcdefghijklmnopdefghijklmunopqrstuvbc' $'cabcabfdeighljkomnepdhfgkijulmpnosqrvtubc'
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'abcdefghijklmunopqrstuvbcaabcdefghijklmnopqrstuvwxyzbcd' $'cabfdeighljknmuqoptrsbuvacadbcgefjhimklpnosqrvtuywxczbd'
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'ababccdabcdefghijkabcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecod4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugedcorrectlyababccddcdefghijklmnopzbabclmnvwxyzabccddbabc' $'aabcbcbdaecdhfgkijcabfdeighljkomnrpqustxvwbyaaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoec%d4*^&687ytymlrstlokonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfucedrortecalybbadccddcgefjhimklpnoazblbcvmnywxbzadccadbbc'
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'acbcc' $'baccc'
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'abcdefghijklmnopxqrstuvwxyabcdefghijklmnopzbabc' $'cabfdeighljkomnqpxtrswuvaxydbcgefjhimklpnoazbbc'
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'abkcdefghijklmno' $'kabecdhfgkijnlmo'
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'abcddefghijklmnop' $'cabeddhfgkijnlmop'
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'abcdefghjdijklnopqrstuvwxyzeabc' $'cabfdejghjdinklqoptrswuvzxybeac'
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'abcdefghlrmtlskooifnmwdddf%*^&yttcccbnjukfugc' $'cabfdelghtrmklsioomfndwd%df&*^tytcccjbnfukcug'
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'abcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmopzbabc' $'cabfdeighljkomnrpqcabfdeighljkomnrpqustxvwsyzvtuywxcabfdeighljkpmoazbbc'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'aabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklm123456nopqrstuvwxyzabc' $'baaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbadcchdgkij1lm423n56qoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'xabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ' $'bxaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSWUVZXY'
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'abkcdefghjklmnoabcdefghijklaabcdefghjijklnohpqrsmtuvwxyzabcmno' $'kabecdhfgljkomncabfdeighljkbaaecdhfgjjinklpohsqrumtxvwayzmbcno'
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijkabcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnolmnopbcdefghijklmnopeenynopqrstuvwxyzabc' $'cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighajkdbcgefjhiaklcabfdejghkijolnqhptrswuvzxycabomnnlmbopecdhfgkijnlmeopyenpnosqrvtuywxbzac'
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'4%^&*876tyylrmtlskooifnmwddabcdefghijklmnopqrstuvwxyzbabcdffrrehfyj^%*^&yttcccbnjukfug' $'^4%8&*t76lyytrmklsioomfndwdcabfdeighljkomnrpqustxvwbyzcabfdferryhf%j^&*^tytcccjbnfukug'
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'abcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefgheijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqwxyzabc' $'cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabacbdfdeeghkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynwpqzxycab'
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'abababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd' $'aabbbaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbcabfdeighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzacccdd'
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'aabcdabcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcefghijklmnopqrstuvwxyabcdefghjklmnopzbabcbcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabc' $'baaacddbcgefjhimklpnosqrvtuywxcabfdeighljkomnbpzcabgefjhimklpnosqrvtuywxcabfdejghmklpnoazbbbcecdhfgkijnlmqopbraecdhfgkijnlmqoptrswuvzxyustxvwbyaecdhfgkijnlmzopbbac'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'abfcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooifnmwdddf%*^^&yttcccbnjukfugc' $'fabecdhfgjjimklpnosqrvtuywxbza^4%8&*t76lyytrmklsioomfndwd%df^*^t&yctcncbkjugfuc'
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'awxyabcdefghijklmnopzbazbc' $'xawbyaecdhfgkijnlmzopzbabc'
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'hhjghabcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcgabcdefghijklmnopqrstuvwxyzicuegtfbawqwemumeuifsunakjqskjpskabdh' $'jhhaghdbcgefihjljkomnrpqustxvwayz%b4*^&687ytymlrstlokonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfuacgdbcgefjhimklpnosqrvtuywxcziguebtfqawmweeumfuinsujakkqssjpbkadh'
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'aabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababcmnobc' $'baaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbancmcob'
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'thisisaverylongstringbutitshouldstillbeencodedanddelcodedcoaabcdefghijdklmnopqrzbdrrectly' $'ithssieavlrygonrstgintbusituhosldltielbceneodndaeddolcddeacocabfdeighkjdnlmqopbrzrdrtecly'
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'abcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopgeencodedanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoegeoncddedancdeeododcerryclpnosqrvtuywxbzac'
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'abcabcdefghijklmnopmqrstuvwxyzbabccdd' $'cabcabfdeighljkomnqpmtrswuvzxybbadccd'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'thisisaverylcongstringbutitshouldstillbeencodedanddelcodedcorrectly' $'ithssieavlryncotgsnriugbttioshdulistbllneedcoaeddndceleododcerrlcty'
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'thisisaverylongstrinababccdabcdefghijkabcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbijklmnopzbabclmnvwxyzabccddbabcdanddelcod4%^&*876tyylrmtlskooifnmwddabcdefghijklmnopqrstuvwxyzbabcdffrrehfyj^%*^&yttcccbnjukfugrectly' $'ithssieavlrygonrstainbbadcccabfdeighajkdbcgefjhimklpnosqrvtuywxaabbbadccithssieavlrygonrstgintbusituhosldltiilbljkomnbpzcabnlmxvwayzcbcbddcabndaeddolc%d4*^&687ytymlrstlokonifdmwbdaecdhfgkijnlmqoptrswuvzxybbafcdrfrfeh^yj^%*t&yctcncbkjugfucreytl'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'abcdefghjijklmncopqrstuvwxyzabc' $'cabfdejghkijnlmpcosqrvtuywxbzac'
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'thiedanddecodedcorrectly' $'ithaeddndoecddercocreytl'
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'thisisaverylongstringbllbeencodeabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZdanddecodedcorrectly' $'ithssieavlrygonrstginlblebeoncadedbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUYWXaZddndoecddercocreytl'
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'abcdefghijkabcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanabcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcopzbabclmnvwxyzabccddbabc' $'cabfdeighajkdbcgefjhimklpnosqrvtuywxaabbbadccithssieavlrygonrstgintbusituhosldltielbceneodndacabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabzopbbamclwnvzxycabdcdbbac'
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'abcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmopzbabcabkcdefghjklmnoabcdefghijklaabcdefghjijklnohpqrsmtuvwxyzabcmno' $'cabfdeighljkomnrpqcabfdeighljkomnrpqustxvwsyzvtuywxcabfdeighljkpmoazbabccbkfdejghmklanodbcgefjhiaklcabfdejghkijolnqhpmrsvtuywxbzancmo'
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'cabcdefghijklmnopqrstuvwxyabcdefghjklmnopzbabc' $'bcaecdhfgkijnlmqoptrswuvaxydbcgefkhjnlmzopbbac'
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'thisisaverylongstringbllbeencodedanddecyodedcorrectly' $'ithssieavlrygonrstginlblebeoncddedancdedyocedrortecly'
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'abcdefghijklmnhhjghabcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcgicuegtfbawqwemumeuifsunakjqskjpskabdhbcdefghijklmopzbabc' $'cabfdeighljkhmnghjbhaecdhfgjjimklpnosqrvtuywxbza^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytcccjbnfukcugcgiguebtfqawmweeumfuinsujakkqssjpbkabdhecdhfgkijolmbpzcab'
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'abcdefghjdiabcdefghuijklmthisisaeverylongstringbutitshouldabcdefghijklmnostillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvyzabcjkln' $'cabfdejghadidbcgefihuljkhmtiisesarveoylsngitrbngiuthtsloubdaecdhfgkijnlmtoslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrsyuvbzakcjln'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclabccddbaabcdefghijkabcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnolmnopbcdefghijklmnopeenynopqrstuvwxyzabc' $'cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabbladccadbcabfdeighajkdbcgefjhiaklcabfdejghkijolnqhptrswuvzxycabomnnlmbopecdhfgkijnlmeopyenpnosqrvtuywxbzac'
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnoplmnopbcdefghijklmnopeenynopqrstuvwxyzabc' $'cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmlopomncpbfdeighljkomnepennyqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'abcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^fghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^%*^&yttcccbnjukfugcugc' $'cabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyytrmg^fihjljkomnrpqustxvwzhy4ab&%^7*8y6tryl^mt^%*t&yctcncbkjugfugcuc'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'abcdefghijklmnopqrstabccdduvwxyabcdefighjklmnopzbalbc' $'cabfdeighljkomnrpqastcbcuddxvwbyaecdgfikhjnlmzoplbabc'
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'aabcdefghiujklmnopqhrstuvwxyabcdefghjklmnopzbabcbcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabc' $'baaecdhfgjiumklpnorqhustxvwbyaecdhfgljkomnbpzcabdbcgefjhimklpnoaqrdbcgefjhimklpnosqrvtuywxtzswuvaxydbcgefjhimklpnoazbbc'
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'aabcdefghiujklmnopqhrstuvwxyabcdefghjklmnopzbabcbcdefghijklmnopqrabcdefmnopzbabc' $'baaecdhfgjiumklpnorqhustxvwbyaecdhfgljkomnbpzcabdbcgefjhimklpnoaqrdbcmefpnoazbbc'
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'abcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrmstuvwxabcdefghjijklnopqrstuvwxyzabcyzabc' $'cabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddrncdeeododcerrlctbyacabdcdighljkomnrpqtmswuvbxaecdhfgjjinklqoptrswuvzxycabayzbc'
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'abcdefghuijklmthisisaverylongstringbutitshouabcdefghjdijklnopqrstuvwxyzabcldstillbaabcdefghijbcdefghijklmn' $'cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsaoudbcgefdhjkijolnrpqustxvwayzlbctdslilabadbcgefjhidbcgefjhimkln'
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'abfcdefghjijklmnopqrstuvwxythisisaverylongstringbllbeencodedanddecyodedcorrectlyzab4%^&*876tyylrmtlskooifnmwdddf%*^^&yttcccbnjukfugc' $'fabecdhfgjjimklpnosqrvtuywxithssieavlrygonrstginlblebeoncddedancdedyocedrorteczly4ab&%^7*8y6tryllmtoskfoiwnmddd*f%&^^tytcccjbnfukcug'
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'aabcdabcdefghijpklmnopqrstuvwxyabcdefghijklmnopzbabcefghijklmnopqrstuvwxyabcdefghjklmnopzbabcbcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabc' $'baaacddbcgefjhilpkomnrpqustxvwbyaecdhfgkijnlmzopbbafceighljkomnrpqustxvwbyaecdhfgljkomnbpzcabdbcgefjhimklpnoaqrdbcgefjhimklpnosqrvtuywxtzswuvaxydbcgefjhimklpnoazbbc'
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'abcdefghijkabcdefghjdiabcdefghuijklmthisisaeverylongstringbutitshouldabcdefghijklmnostillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvyzabcjklnlmunopqrstuvbc' $'cabfdeighajkdbcgefdhjbiaecdhfgjuimklithssivaeyernlotgsnriugbttioshdulcabfdeighljkomnistbllbaaecdhfgbijecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustzvycabljkmnlounrpqustcvb'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'hhjghabcdefghjijklmnopqrstuvwzxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcgabcdefghijklmnopqrstuvwxyzicuegtfbawqwemumeuifsunakjqskjpskabdh' $'jhhaghdbcgefihjljkomnrpqustzvwzxy4ab&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfggccabfdeighljkomnrpqustxvwiyzecufgtwbaeqwmmuieuufsknasjqpkjaskhbd'
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'adabcdefghijklmnopqrstuvwxyzbcSVmyrSpYEnd' $'aaddbcgefjhimklpnosqrvtuywxczbmSVSyrEpYnd'
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'bcdefghijklmnopzbazc' $'dbcgefjhimklpnoazbzc'
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'abcdefghijklmnopqrsctuvwxyabcdefghjklmnopzbabc' $'cabfdeighljkomnrpqtscwuvaxydbcgefkhjnlmzopbbac'
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'abababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd' $'aabbbaecdhfgkijnlmqoptrswuvaxydbcgefjhimklpnoazbabcdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcd'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'abcdnopqvrstuvwxyzabc' $'cabodnvpqtrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'JFkV' $'kJFV'
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'abcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopstuvwxyzabc' $'cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoustxvwayzbc'
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'adabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodedcorrectlybcSVmyrSpYEnd' $'aaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaeddndoecddercocreytlSbcyVmprSnYEd'
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'12341556' $'31254156'
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'abcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcyzbabc' $'cabfdeighljkomnbpaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzybcazbbc'
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'xXabcdefghijklmaabcdefababccdthisisaverylongstringbutitshouldstillbeencodedardnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabcxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ' $'axXdbcgefjhimklbaaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedardndoecddercocreytlaabcbcgddjhimklpnosqrvtuywxbzaycx1z0423756A89DBCGEFJHIMKLPNOSQRVTUYWXZ'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'abcdef4%^&*876tyylrmtlskooifnmwddabcdefghijklmnopqrstuvwxyzbabcdffrrehfyj^%*^&yttcccbnjukfugghjijklnopqrstuvwxyzaxbc' $'cabfde^4%8&*t76lyytrmklsioomfndwdcabfdeighljkomnrpqustxvwbyzcabfdferryhf%j^&*^tytcccjbnfukgugihjljkpnosqrvtuywxxzabc'
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'abcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzaubc' $'cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxybauc'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'abcdefghijklmnopqrstuvwxyabcdefghibc' $'cabfdeighljkomnrpqustxvwbyaecdhfgcib'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'abcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabc' $'cabfdeughbiajcdmklithisdvsayernlotgsnriugbttioshdulistblaecdhfgjjimklpnosqrvtuywxbzabclbaaecdhfgkijnlmbopecdhfgkijnlmeopyenpnosqrvtuywxbzac'
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdmefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbedmhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzbc'
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'abcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooababccdabcdefghijkabcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyababccddcdefghijklmnopzbabclmnvwxyzabccddbabcifnmwdddf%*^&yttcccabcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcbnjukfugc' $'cabfdejghkijnlmqoptrswuvzxy4ab&%^7*8y6tryllmtoskboacabacddbcgefjhibkaecdhfgkijnlmqoptrswuvaxybbacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedancdeeododcerrlctbyacabdcdecdhfgkijnlmzopbbamclwnvzxycabdcdbbafciwnmddd*f%y^&cttaccdbcgefjhimklpnosqrvtuywxcabfdeighljkomnbpzcabjbnfukcug'
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'abfcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooifnmwddtdf%*^^&yttcccbnjukabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcfugc' $'fabecdhfgjjimklpnosqrvtuywxbza^4%8&*t76lyytrmklsioomfndwdftd^%*y^&cttbccunjbkaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzfbccug'
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'thisisaverylongstringbutitdshouldstillbabcdefghijklmnopeencodedanddecodedcorrecly' $'ithssieavlrygonrstgintbuditoshdulistbllcabfdeighljkomnepeoncddedancdeeododcerrycl'
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'adabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^%*^&yttcccbnjukfugcedcorrectlybcSVmyrSpYEnd' $'aaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaeddndoecbdaecdhfgjjimklpnosqrvtuhwxayz%b4*^&687ytymlr%t^&*^tytcccjbnfukcugcedrortecblyVcSrmyYSpdEn'
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'4%^&*876tylrmlskothisisaverylongstringbllbeencodedanddecyodedcorrectlykug' $'^4%8&*t76rylsmltkoshiaisrveoylsngitrbngbllneedcoaeddndyeceododcerrlctuykg'
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'adabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodedcorrectlybSVmyrpYEncSVmyrSpYEnd' $'aaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaeddndoecddercocreytlVbSrmyEpYSncyVmprSnYEd'
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'abcdefhhjghabcdefghjijklmnopqrstuvwzxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcgabcdefghijklmnopqrstuvwxyzicuegtfbawqwemumeuifsunakjqskjpskabdhghijklmnopqrstuvwxyzabc' $'cabfdejhhaghdbcgefihjljkomnrpqustzvwzxy4ab&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfggccabfdeighljkomnrpqustxvwiyzecufgtwbaeqwmmuieuufsknasjqpkjaskhbdighljkomnrpqustxvwayzbc'
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'abcdefghuijklmthisisaveryloklmnopbcdefghijklmnopeencodedanddecodedcorrecl' $'cabfdeughkijtlmshiaisrveoylmklpnodbcgefjhimklpnoneedcoaeddndoecddercocrel'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'abcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqrstabccdduvwxyabcdefighjklmnopzbalbc' $'cabfdeighajkbbacabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabdccmdlpnosqrbtadccvduywxcabfdehigljkomnbpzbalc'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'abcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddmnopqrmstuvwxabcdefghjijklnopqrstuvwxyzabcyzabc' $'cabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddrncdeeododcerrlctbyacabdcdomnrpqtmswuvbxaecdhfgjjinklqoptrswuvzxycabayzbc'
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'aabcdefghijdklomnopqrzbd' $'baaecdhfgdijoklomnrpqdzb'
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'bpcdefghijklmnopzbazc' $'cbpfdeighljkomnbpzcaz'
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'xXabcdefghijklmaabcdthisisaverylongstringbllbieencodedanddecodedcorrectly23456789ABCDEFGHIJKLMNOPQRSTUVWXYZ' $'axXdbcgefjhimklbaatcdshiaisrveoylsngitrbngblleieoncddedancdeeododcerrlct3y2645978CABFDEIGHLJKOMNRPQUSTXVWYZ'
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'acbccabcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabc' $'bacaccdbcgefjhimklpnoaqrdbcgefjhimklpnosqrvtuywxtzswuvaxydbcgefjhimklpnoazbbc'
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'adabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^%*^&ydttcccbnjukfugcedcorrectlybcSVmyrSpYEnd' $'aaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaeddndoecbdaecdhfgjjimklpnosqrvtuhwxayz%b4*^&687ytymlr%t^&*^tydctcncbkjugfudcercocreytlSbcyVmprSnYEd'
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'abcdefghijkabcdefghijkzabccddbabc' $'cabfdeighajkdbcgefjhiakzcbcbddcab'
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'4%^&*876tyylrmtlskifnmwdddffrrehfyj^%*^&yttcccbnjukfug' $'^4%8&*t76lyytrmklsnifdmwfddrfrfeh^yj^%*t&yctcncbkjugfu'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'abcdefghijklmunopqabcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcrstnuevbc' $'cabfdeighljknmuqopcabfdeighljkomnrpqustxvwbyaecdhfgkijnlmzopbbascrutnbevc'
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $'thisisaverylongstringbutitshouldabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcstillbeencodedanddelcodedcoaabcdefghijdklmnopqrzbdrrectly' $'ithssieavlrygonrstgintbusituhoalddbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzsbcltielbceneodndaeddolcddeacocabfdeighkjdnlmqopbrzrdrtecly'
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'abcdefghuijklmtxyzabc' $'cabfdeughkijtlmzxycab'
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'ababccdabcdefghijkabcdefghijklmnopqrstuvwxyababaobccdthisisaverylongstringbutitshouldstillbeencodedanddecod4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugedcorrectlyababccddcdefghijklmnopzbabclmnvwxyzabccddbabc' $'aabcbcbdaecdhfgkijcabfdeighljkomnrpqustxvwbyaaabcobtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedancde4od&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfdgercocreytlaabcbccddfdeighljkomnbpzcabnlmxvwayzcbcbddcab'
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'abababcdefghuijklmthisisaveryelongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd' $'aabbbaecdhfgjuimklithssieaverynlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcd'
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'SVmyrSpYEnhhjghabcdefghjijklmnopqrstuvwzxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcgabcdefghijklmnopqrstuvwxyzicuegtfbawqwemumeuifsunakjqskjpskabdh' $'mSVSyrEpYhnhhjgcabfdejghkijnlmqoptrswuvyzxbza^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytcccjbnfukcugbgaecdhfgkijnlmqoptrswuvzxyuictegafbwwquemumesifaunqkjjskkpsdabh'
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'abcdefghijkabcdefghjdiabcdefghuijkabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZreclynopqrstuvyzabcjklnlmunopqrstuvbc' $'cabfdeighajkdbcgefdhjbiaecdhfgjuibkaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSWUVZXYcrenlyqoptrsyuvbzakcjllnnmuqoptrsbuvc'
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'abcdelmno' $'cabldeomn'
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'SVmyabcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeencdecodedcorreclynopqrstuvwxyzabcYEn' $'mSVbyaecdhfgjuimklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepedncoecddercocrenlyqoptrswuvzxycabnYE'
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'abccabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzaubcdd' $'cabbcaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbcabfdeighcjbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxuzadbcd'
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $'abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdmefghijklmnopabccabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopawxyabcdefghijklmnopzbazbcencodedanddecodedcorreclynopqrstuvwxyzaubcddeencodedanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbedmhfgkijnlmaopcbccabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhidbcgefjhimklpnoxawbyaecdhfgkijnlmzopzbaebconcddedancdeeododcerryclpnosqrvtuywxuzadbcedeoncddedancdeeododcerryclpnosqrvtuywxbzac'
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'4%^&*876tylrmlskooifnmwddffrrehfyj^%*^&yttcccbnjukfug' $'^4%8&*t76rylsmlokonifdmwfdferryhf%j^&*^tytcccjbnfukug'
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'adabcdefghijklmabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZqrstuvwxyzbcSVmyrSpYEnd' $'aaddbcgefjhimklcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTXVWqYZtrswuvzxySbcyVmprSnYEd'
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'xXabcdefghijklmaabcdthisisaverylongstringbllbieencodedanddecodedcorrectly23456789ABCDEFGHIJKLNOPQRSTUVWXYZ' $'axXdbcgefjhimklbaatcdshiaisrveoylsngitrbngblleieoncddedancdeeododcerrlct3y2645978CABFDEIGHLJKPNOSQRVTUYWXZ'
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'abcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstabccdduvwxyabcdefighjklmnopzbalbc' $'cabfdeighajkbbacabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabdccmdlpnorqcastcbcuddxvwbyaecdgfikhjnlmzoplbabc'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'ahbcdefghlrmtlskooifnmwdddf%*^&yttcccbnjukfugc' $'bahecdhfgmlrstlokonifdmwfdd^%*t&yctcncbkjugfuc'
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'abcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefabcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcyzbabcghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabacbdfdecabfdeighljkomnbpaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzybcazbgbcjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'babababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnoabcabcdefghijklmnopmqrstuvwxyzbabccddpbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd' $'bbaaabdbcgefjhimklpnosqrvtuywxcabfdeighljkomnbpzcabcabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhimklanoabcdbcgefjhimklpnormqustxvwbyzcabdcdcpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzacccdd'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'abcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopabcdefghijklmnopqrstuvwxyzbabcbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcyzbabc' $'cabfdeighljkomnbpaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmaopdbcgefjhimklpnosqrvtuywxazbbbcecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzybcazbbc'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'ababdccdababccdd' $'aabcbdacdbbadccd'
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'abcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbc123456defghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstabccdduvwxyabcdefighjklmnopzbalbc' $'cabfdeighajkbbacabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhimklpno1bc423d56gefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabdccmdlpnorqcastcbcuddxvwbyaecdgfikhjnlmzoplbabc'
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'abcdefghiabcdjklmnopqrstuvwxybc' $'cabfdeighcabkdjnlmqoptrswuvbxyc'
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'bcdefghijklmnopzbaabcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzaabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabcreclynopqrstuvawxyzabcc' $'dbcgefjhimklpnoazbcabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxybaaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbadcchdgkijnlmqoptrswuvzxycabcrenlyqoptrsauvywxbzacc'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'123414556' $'312441655'
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'abcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqrstabccdduvwxyabcdefighjklmnopzbal123414556' $'cabfdeighajkbbacabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabdccmdlpnosqrbtadccvduywxcabfdehigljkomnbpz1al42351456'
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'1243456' $'4125346'
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'abcdefghuijklmthisisaveryloklmnopbcdefghijklmnopeencodeddanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughkijtlmshiaisrveoylmklpnodbcgefjhimklpnoneedcodeddancdeeododcerryclpnosqrvtuywxbzac'
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'abkcdefghijeklmno' $'kabecdhfgeijmklno'
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'thisisaverylcongstringbutitshouldstillbeencodedadelcodedcorrectly' $'ithssieavlryncotgsnriugbttioshdulistbllneedcoaedldedcocedrortecly'
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $'thisisaverylongstringblglbeencodedanddecodedcorrectly' $'ithssieavlrygonrstgingblelbceneodndaedddcocedrortecly'
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'abcdefghuiabcdjklmthisisaverylongstringbutitshoul12341556wxyzabc' $'cabfdeughbiajcdmklithssieavlrygonrstgintbusituho2l1134655ywxbzac'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'abcdefghijklmnopqrstuvxwxyabcdefghibc' $'cabfdeighljkomnrpqustwvxaxydbcgefbhic'
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'aabcdefababccdthisisaverylongstringbutitshouldstillbabccddghijklm123456nopqrstuvwxyzabc' $'baaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilbbadcchdgkij1lm423n56qoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIKLMNOPQRSTUVWXYZ' $'cabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHMKLPNOSQRVTUYWXZ'
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'abcdefababccdthisisaverylongstringbutitshouldstillbeencodedarabcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabcnddecodedcorrectlyababccddmnopqrmstuvwxabcdefghjijklnopqrstuvwxyzabcyzabc' $'cabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaedbraecdhfgkijnlmqopbraecdhfgkijnlmqoptrswuvzxyustxvwbyaecdhfgkijnlmzopbbadcncdeeododcerrlctbyacabdcdomnrpqtmswuvbxaecdhfgjjinklqoptrswuvzxycabayzbc'
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'abcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&ytqtcccbnjukfugc' $'cabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^qytctcncbkjugfuc'
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'abcdefghjijklmnopjqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugc' $'cabfdejghkijnlmjopsqrvtuhwxayz%b4*^&687ytymlrstlokonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfuc'
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'ababdccdaabccdd' $'aabcbdacdcabdcd'
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'abcdefghuijklmthisisavewrylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzaubc' $'cabfdeughkijtlmshiaiswvelrygonrstgintbusituhosldltialbcabfdeighcjbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxuzabc'
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'abcabcdefghuijklmthisisavewrylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzaubcdefghjijklmncopqrstuvwxyzabc' $'cabcabfdeughkijtlmshiaiswvelrygonrstgintbusituhosldltialbcabfdeighcjbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxuzadbcgefihjljkcmnqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'abcdefghijklaabcdefghjijklnohpqrsmtuvwxyzababcdefghijklmnopqrscabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcghjklmnopzbabccmno' $'cabfdeighljkbaaecdhfgjjinklpohsqrumtxvwayzbbaecdhfgkijnlmqopcrscabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytcccjbnfukcugjghmklpnoazbcbcomn'
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'abcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefgihjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabc' $'cabfdeughbiajcdmklithisdvsayernlotgsnriugbttioshdulistblaecdifgihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoneeoynrpqustxvwayzbc'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'gabcdefghijklmnopqrstuvwxy' $'bgaecdhfgkijnlmqoptrswuvxy'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'abcdefghijklmnopmqrrstuvwxyzbabcadabcdefghijklmnopqrstuvwxyzbcSVmyrSpYEnd' $'cabfdeighljkomnqpmsrrvtuywxazbabcbdaecdhfgkijnlmqoptrswuvzxySbcyVmprSnYEd'
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'4%^&*876tyylrmtlskifnmwdddffrrehfyj^%*^xXabcdefghijklmaabcdthisisaverylongstringbllbieencodedanddecodedcorrectly23456789ABCDEFGHIJKLNOPQRSTUVWXYZ&yttcccbnjukfug' $'^4%8&*t76lyytrmklsnifdmwfddrfrfeh^yj^%*axXdbcgefjhimklbaatcdshiaisrveoylsngitrbngblleieoncddedancdeeododcerrlct3y2645978CABFDEIGHLJKPNOSQRVTUYWXyZ&cttbccunjukfg'
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'abccc' $'cabcc'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'thissisaverylongstringbllbieencodedanddecodedcorrectly' $'ithissvsayernlotgsnrilgbilbneedcoaeddndoecddercocreytl'
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'abcdefghjdijklnyopqrstuvwxyzabc' $'cabfdejghjdinklpyosqrvtuywxbzac'
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'abcdefghuijklmthisisaverylongsxXabcdefghijklmaabcdefababccdthisisaverylongstringbutitshouldstillbeencodedardnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabcxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZtringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopgeencodedanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughkijtlmshiaisrveoylsngaxXdbcgefjhimklbaaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedardndoecddercocreytlaabcbcgddjhimklpnosqrvtuywxbzaycx1z0423756A89DBCGEFJHIMKLPNOSQRVTUYWXrZtgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepgceneodndaedddcocedrorlecoynrpqustxvwayzbc'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'abcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvtwxyzabc' $'cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabacbdfdeighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuxtwayzbc'
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $'12556' $'51256'
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'abcdefghijkabcdefghjdiabcdefghuijkabcdefghijklmnopqrstuvwxabfcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooifnmwddtdf%*^^&yttcccbnjukabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcfugcyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZreclynopqrstuvyzabcjklnlmunopqrstuvbc' $'cabfdeighajkdbcgefdhjbiaecdhfgjuibkaecdhfgkijnlmqoptrswuvbxadfcgefihjljkomnrpqustxvwayz%b4*^&687ytymlrstlokonifdmwddt*f%&^^tytcccjbnaukdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaddcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabgfuzcy201534867B9AECDHFGKIJNLMQOPTRSWUVZXYcrenlyqoptrsyuvbzakcjllnnmuqoptrsbuvc'
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'abcdefghjijklmnopqrtsthisisaverylongstringbutitshouldabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcstillbeencodedanddelcodedcoaabcdefghijdklmnopqrzbdrrectlyuvwxyzabc' $'cabfdejghkijnlmqopsrtithssieavlrygonrstgintbusituhoalddbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzsbcltielbceneodndaeddolcddeacocabfdeighkjdnlmqopbrzrdrteculyxvwayzbc'
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'thiedandabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcdecodedcorrectly' $'ithaedanddbcgefihjljkomnrpqustxvwzhy4ab&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfdgcoecddercocreytl'
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'babababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylonglstringbutitshouldstillbaabcdefghijklmnoabcabcdefghijklmnopmqrstuvwxyzbabccddpbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd' $'bbaaabdbcgefjhimklpnosqrvtuywxcabfdeighljkomnbpzcabcabfdeughkijtlmshiaisrveoyllngrstgintbusituhosldltialbcabfdeighljkomncabcabfdeighljkomnqpmtrswuvzxybbadccbdpecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcd'
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'abaxabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZbccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyababccdd' $'aabbxaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSWUVZXYcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytlaabcbcdd'
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'aoabcdefghijklmnopqrstuvwxyzbcd' $'aaodbcgefjhimklpnosqrvtuywxczbd'
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $'abcdefghuijklmthisisaverylongstringbutitshiouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstcuvwxyzabc' $'cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsuiosldltialbcabfdeighcjbfdeighljkomnepeoncddedancdeeododcerryclpnosqrutcxvwayzbc'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'abkcdefghijeknlmnabcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstabccdduvwxyabcdefighjklmnopzbalbco' $'kabecdhfgeijlknamndbcgefjhibkaaabdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdnlmqopscrbtadccvduywxcabfdehigljkomnbpzbalco'
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'adabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^%*^&ydttccabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabccbnjukfugcedcorrectlybcSVmyrSpYEnd' $'aaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaeddndoecbdaecdhfgjjimklpnosqrvtuhwxayz%b4*^&687ytymlr%t^&*^tydctccabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddrncdeeododcerrlctbyacabdcdighljkomnrpqustxvwayzcbcjbnfukcugcedrortecblyVcSrmyYSpdEn'
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'babababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylonglstringbutitshouldstillbaabcdefghijddpbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd' $'bbaaabdbcgefjhimklpnosqrvtuywxcabfdeighljkomnbpzcabcabfdeughkijtlmshiaisrveoyllngrstgintbusituhosldltialbcabfdeighdjdcpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzacccdd'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $'ivGgx' $'Givgx'
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'thisisavlerylongstringbutitdshouldstillbabcdefghijklmnopeencodedanddecodedcorrecly' $'ithssilavyernlotgsnriugbttihdsloutdslilbbaecdhfgkijnlmeopceneodndaedddcocedrorlecy'
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'ababccdabcdefghijkabcdefghijklmnopqrstuvwxyababaobccdthisisaverylongstringbutitshouldstillbeencodedanddecod4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugedcorrectlyababccddcdefghijklmnopzbabclmnvwxyzabccddbadbc' $'aabcbcbdaecdhfgkijcabfdeighljkomnrpqustxvwbyaaabcobtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedancde4od&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfdgercocreytlaabcbccddfdeighljkomnbpzcabnlmxvwayzcbcbddbadc'
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcadefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdmefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabeadhfgjjimklpnosqrvtuywxbzabclbaaecdhfgkijnlmbopmcdgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'ababccdababcthisisaverylongstringbllbeencodedanddecyodedcorrectlycdd' $'aabcbcbdacabithssieavlrygonrstginlblebeoncddedancdedyocedrortecclydd'
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'thiedandorrectly' $'ithaedonderrlcty'
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'abcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqrstabccdduvwxyabcdefighjklmnopzbal123414556' $'cabfdeighajkbbacabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhimklpnodbcgefjhimklomnepeoncddedancdeeododcerryclpnosqrvtuywxbzaccclddomnrpqastcbcuddxvwbyaecdgfikhjnlmzoplba312441655'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'abcdefghijkabcdefghjdiabcdefghuijkabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZreclynopqrstuvyzabYcjklnlmunopqrstuvbc' $'cabfdeighajkdbcgefdhjbiaecdhfgjuibkaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSWUVZXYcrenlyqoptrsyuvbzajYcnklulmpnosqrvtubc'
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'abcdefghijklmumnopqrstnuvbc' $'cabfdeighljkmmupnosqrutncvb'
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'bcdefgabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefabcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcyzbabcghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabchijklmnopzbazc' $'dbcgefcabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabacbdfdecabfdeighljkomnbpaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzybcazbgbcjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabjhimklpnoazbzc'
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%abc*^&yttcccbnjukfug' $'^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^cab&*^tytcccjbnfukug'
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $'abcdefghijklmnopqrstuvwxyababcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefgihjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabccdefghibc' $'cabfdeighljkomnrpqustxvwbyacabfdeughbiajcdmklithisdvsayernlotgsnriugbttioshdulistblaecdifgihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoneeoynrpqustxvwayzcbcfdeighbc'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'4%^&*876tylrmlskooifnmwdddffrrehfyj^%*^&yttcccbnjbpcdefghijklmnopzbazcukfug' $'^4%8&*t76rylsmlokonifdmwfddrfrfeh^yj^%*t&yctcncbpjbecdhfgkijnlmzopzbakcugfu'
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'ahbcdefghlrmtlskooifnmbwdddf%*^&ytabcdefghijklmnopmqrstuvwxyzbabctcccbnjukfugc' $'bahecdhfgmlrstlokonifwmbddd*f%y^&btaecdhfgkijnlmmopsqrvtuywxazbtbccccjbnfukcug'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'abcdefghuijklmthisisaverylongstringbutitshouabcdefghjdiabcdefghijklmnopqrstabccdduvwxyabcdefghjklmnopzbalbcjklnopqrstuvwxyzabcldstillbaabcdefghijbcdefghijklmn' $'cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsaoudbcgefdhjbiaecdhfgkijnlmqoptrscabdcdwuvaxydbcgefkhjnlmzoplbajbcnklqoptrswuvzxycabsldltialbcabfdeighcjbfdeighljkmn'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'ahbcdefghlrmtlskooifnmbwdddf%*^&ytabcdefghijklmnopmqrstctcccbnjukfugc' $'bahecdhfgmlrstlokonifwmbddd*f%y^&btaecdhfgkijnlmmopsqrttccccjbnfukcug'
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'abcabcdefghijklmnopddefghijklmunopqrstuvbc' $'cabcabfdeighljkomndpdgefjhimklounrpqustcvb'
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'abcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzthisisaverylcongstringbutitshouldstillbeencodedanddelcodedcorrectlystuvwxyabcdefghijklmopzbabc' $'cabfdeighljkomnrpqcabfdeighljkomnrpqustxvwtyzshiaisrvecylgonrstgintbusituhosldltielbceneodndaeddolcddercocreytlustxvwbyaecdhfgkijolmbpzcab'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'abcdefghijklmnorabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmopzbabc' $'cabfdeighljkomnbraecdhfgkijnlmqoptrswuvzxyustxvwbyaecdhfgkijolmbpzcab'
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'abcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttgc' $'cabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytgc'
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'xXabcdefghijklmaabcdefababccdthisisaverylongstringbutitshouldstillbeencodedardnddecodedcorrectlabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarabcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabcnddecodedcorrectlyababccddmnopqrmstuvwxabcdefghjijklnopqrstuvwxyzabcyzabcyababccddghijklmnopqrstuvwxyzabcxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ' $'axXdbcgefjhimklbaaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedardndoecddercocreatldbcaefbbadccithssieavlrygonrstgintbusituhosldltielbceneodrdacabfdeighljkomnrpqcabfdeighljkomnrpqustxvwsyzvtuywxcabfdeighljkomnbpzcabdndoecddercocreytlaabcbcmddpnomqrustxvwcabfdejghkijolnrpqustxvwayzybcbzaacybbadcchdgkijnlmqoptrswuvzxycabzxy201534867B9AECDHFGKIJNLMQOPTRSWUVZXY'
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'abcdefghjijkdlnopqrstuvwxyzabc' $'cabfdejghkijndlqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'abcdefghjdiabcdefabcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabcghuijklmthisisaeverylongstringbutitshouldabcdefghijklmnostillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvyzabcjkln' $'cabfdejghadidbcaefdbcgefihucabkdjtlmshisdieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepennyqoptrswuvzxycabughkijtlmshiaiseevlrygonrstgintbusituhoalddbcgefjhimklsnoltialbcabfdeighcjbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuayzjbcnkl'
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclba4%^&*876tylrmlskooifnmwdddffrrehfyj^%*^&yttcccbnjbpcdefghijklmnopzbazcukfuglmnopeencodedanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalb^4%8&*t76rylsmlokonifdmwfddrfrfeh^yj^%*t&yctcncbpjbecdhfgkijnlmzopzbakcugfunlmeopceneodndaedddcocedrorlecoynrpqustxvwayzbc'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $'abcdefghijkabcdefghabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyababccddcdefghijklmnopzbabclmnvwxyzabccddbabc' $'cabfdeighajkdbcgefbhaaabdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdkijnlmqoptrswuvaxybbacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedancdeeododcerrlctbyacabdcdecdhfgkijnlmzopbbamclwnvzxycabdcdbbac'
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'abcdecfababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrmstuvwxabcdefghjijklnopqrstuvwxyzabcyzabc' $'cabcdebfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbadcchdgkijnlmqopsrmvtuawxdbcgefihjljkpnosqrvtuywxbzazcycab'
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'thisisaverylongstringbutitshouldabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodaabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklm123456nopqrstuvwxyzabcedcorreclynopqrstuvwxyzabcstillbeencodedanddelcodedcoaabcdefghijdklmnopqrzbdrrectly' $'ithssieavlrygonrstgintbusituhoalddbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcobaaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbadcchdgkij1lm423n56qoptrswuvzxycabcedrorlecoynrpqustxvwayzsbcltielbceneodndaeddolcddeacocabfdeighkjdnlmqopbrzrdrtecly'
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'abcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzthisisaverylcongstringbutitshouldstillbeencodedabcabcdefghijklmnopddefghijklmunopqrstuvbcanddelcodedcorrectlystuvwxyabcdefghijklmopzbabc' $'cabfdeighljkomnrpqcabfdeighljkomnrpqustxvwtyzshiaisrvecylgonrstgintbusituhosldltielbceneodbdabcaecdhfgkijnlmdopfdeighljknmuqoptrsbuvncaeddolcddercocreytlustxvwbyaecdhfgkijolmbpzcab'
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'abcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrmstuvwxabcdefghjdijklnopqrstuvwxyzabcyzabc' $'cabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddrncdeeododcerrlctbyacabdcdighljkomnrpqtmswuvbxaecdhfgijdljkpnosqrvtuywxbzazcycab'
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'abcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdeabcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbc123456defghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstabccdduvwxyabcdefighjklmnopzbalbcfghijklmnopbcdefghijklmnopgeencodedanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcbeaecdhfgkijaabbbaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbcabfdeighljkomncpb312645fdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzaccclddomncpqtrscabdcdwuvaxydbciefjghmklpnoazbclbhfgkijnlmbopecdhfgkijnlmgopneedcoaeddndoecddercocrenlyqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'abocdefijklmnop' $'oabecdjfimklpno'
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'almno' $'malno'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'abababcdefghuijklmthisisaveryelongstringbutitshouldstillbaabcdefghijklmnopbabababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylonglstringbutitshouldstillbaabcdefghijddpbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd' $'aabbbaecdhfgjuimklithssieaverynlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopaabbbaecdhfgkijnlmqoptrswuvaxydbcgefjhimklpnoazbabcdbcgefihuljkhmtiisvsayernlosglitrbngiuthtsloutdslilabadbcgefjhipdddbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabdcccdbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzacccdd'
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'X' $'X'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'abcdefghijklmnopqababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyababccddrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmopzbabc' $'cabfdeighljkomnapqbbadccithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortecalybbadccadrdbcgefjhimklpnosqrvtuywxtzswuvaxydbcgefjhimklzopbbac'
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'abcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcouvwxyzabcyzabc' $'cabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddrncdeeododcwuvzxycabayzbc'
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'abcdefghjijklmnopqrtsthisisaverylongstringbutitshouldabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcstillbeencodedanddelcodedcoaabcdefghijdklmnopqrzbdrrectlyuvwxyzabc' $'cabfdejghkijnlmqopsrtithssieavlrygonrstgintbusituhoalddbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzdbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUYWXbZatcslilebeoncddedanldedcocedaoadbcgefjhildkomnrpqdzberrlctvyuywxbzac'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'ababdccdaabcdefghjijklmncopqrstuvwxyzabcbabcdd' $'aabcbdacdcabfdejghkijnlmpcosqrvtuywxbzaacbdbcd'
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'aobcabcdefghijklmnopddefghijklmunopqrstuvbc' $'baobcaecdhfgkijnlmdopfdeighljknmuqoptrsbuvc'
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'awxyabcdefabcdefghijklmnopqrstabccdduvwxyabcdefighjklmnopzbalbcghijklmnopzbazbc' $'xawbyaecdbfaecdhfgkijnlmqoptrscabdcdwuvaxydbciefjghmklpnoazbclbighljkomnbpzbazc'
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'aboacdefijklmno' $'oabdaciefljkomn'
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'abcdefababccdthisisaverylongstringbutitshouldstillebeencodedarabcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabcnddecodedcorrectlyababccddmnopqrmstuvwxabcdefghjijklnopqrstuvwxyzabcyzabc' $'cabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistellebeoncddeaardbcgefjhimklpnoaqrdbcgefjhimklpnosqrvtuywxtzswuvaxydbcgefjhimklpnoazbnbcedddcocedrortecalybbadccndmqopsrmvtuawxdbcgefihjljkpnosqrvtuywxbzazcycab'
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'abcdefghijklmnopqrstabccdduvwxyabcdefighjklmnopSVmyrSpYEnzbalbc' $'cabfdeighljkomnrpqastcbcuddxvwbyaecdgfikhjnlmSopyVmprSnYEazbclb'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'abcdefghijklmnopqrabcdefghijklmnofpqrstuvwxyzstuvwxyabcdefghijklmnopzbabc' $'cabfdeighljkomnrpqcabfdeighljkomnqfptrswuvzxyustxvwbyaecdhfgkijnlmzopbbac'
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'abcccdd' $'cabdccd'
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'aabcdefghijdkaabcdabcdefghijpklmnopqrstuvwxyabcdefghijklmnopzbabcefghijklmnopqrstuvwxyabcdefghjklmnopzbabcbcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabcpqrzbd' $'baaecdhfgdijakadbccabfdeighkjpnlmqoptrswuvaxydbcgefjhimklpnoazbebchfgkijnlmqoptrswuvaxydbcgefkhjnlmzopbbaccbfdeighljkomnrpqcabfdeighljkomnrpqustxvwsyzvtuywxcabfdeighljkomnbpzcabrpqdzb'
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'abccddabcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdmefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc' $'cabdcdcabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbedmhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzbc'
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'abcdefghjijklmnopqrstuvwxhyzab4%^&*876tyj^%*^&ytqtcccbnjukfugc' $'cabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76^yj^%*t&ycqtbccunjukfgc'
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclba4%^&*876tylrmlskooifnmwdddffrrehfyjabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvyzabc^%*^&yttcccbnjbpcdefghijklmnopzbazcukfuglmnopeencodedanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalb^4%8&*t76rylsmlokonifdmwfddrfrfehayjdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgbijecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustzvycab*^%y^&cttbccbnjdpcgefjhimklpnoazbuzcukfmglpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'abcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopfeencodedanddecodedcorreclynopqrstuvtwxyzabc' $'cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabacbdfdeighljkomncpbfdeighljkomnepfceneodndaedddcocedrorlecoynrpqustwvtzxycab'
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'babababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaveryaobcabcdefghijklmnopddefghijklmunopqrstuvbclongstringbutitshouldstillbaabcdefghijklmnoabcabcdefghijklmnopmqrstuvwxyzbabccddpbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd' $'bbaaabdbcgefjhimklpnosqrvtuywxcabfdeighljkomnbpzcabcabfdeughkijtlmshiaisrveoyaabcdbcgefjhimklpnoeddhfgkijulmpnosqrvtulbcgonrstgintbusituhosldltialbcabfdeighljkomncabcabfdeighljkomnqpmtrswuvzxybbadccbdpecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcd'
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'4%^&*8%*^&yttcccbnj123456kfugg' $'^4%8&*^%*t&yctcncb2j1534f6kgug'
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'abcdefghijklmunopqrstuvbthisisaverylongstringbueencodedanddecodedcorreclycaabcdefghijklmnopqrstuvwxyzbcd' $'cabfdeighljknmuqoptrsbuvithssieavlrygonrstginebuceneodndaedddcocedrorlecayccabfdeighljkomnrpqustxvwbyzcd'
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'aabcabcdefghijklmnopddeadabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^%*^&ydttccabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabccbnjukfugcedcorrectlybcSVmyrSpYEndfghijklmunopqrsuvbc' $'baabcaecdhfgkijnlmdopadebdaecdhfgkijnlmqopithssieavlrygonrstginlblebiceneodndaedddcocabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyytrm*^%y^&tdtaccdbcaefbbadccithssieavlrygonrstgintbusituhosldltielbceneodrdadndoecddercocreytlaabcbcgddjhimklpnosqrvtuywxbzabccunjukfegcodcerrlctcybmSVSyrEpYfndighljknmuqopurscvb'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'abcdefghjijklmnopqrtsthisisaverylongstringbutitshouldabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUnVWXYZabcstillbeencodedanddelcodedcoaabcdefghijdklmnopqrzbdrrectlyuvwxyzabc' $'cabfdejghkijnlmqopsrtithssieavlrygonrstgintbusituhoalddbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzdbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRnTUXVWaYZsbcltielbceneodndaeddolcddeacocabfdeighkjdnlmqopbrzrdrteculyxvwayzbc'
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'acbccabcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzqbabc' $'bacaccdbcgefjhimklpnoaqrdbcgefjhimklpnosqrvtuywxtzswuvaxydbcgefjhimklpnobzqcab'
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'acbccabcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzqbc' $'bacaccdbcgefjhimklpnoaqrdbcgefjhimklpnosqrvtuywxtzswuvaxydbcgefjhimklpnobzqc'
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'abcabcdefijklmnopddefghijklmunopqrstuvbc' $'cabcabfdekijnlmdopfdeighljknmuqoptrsbuvc'
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'thisisaverylongstringbutitshouldstillbeencodedanddelcodedcorrectlabcdefghijklmnopabcdefghuijklmthiabcbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcyzbabcy' $'ithssieavlrygonrstgintbusituhosldltielbceneodndaeddolcddercocreatldbcgefjhimklpnocabfdeughkijtlmahibbcecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzybcazbybc'
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'4%^&*8%*^&y&ttcccbnj123456kfug' $'^4%8&*^%*&&ycttbcc1nj423k56gfu'
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'abkcdefghijeeklmn' $'kabecdhfgeijlekmn'
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'abababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylongstringbutitshouldstillbaaabcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqrstabccdduvwxyabcdefighjklmnopzbalbcbcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd' $'aabbbaecdhfgkijnlmqoptrswuvaxydbcgefjhimklpnoazbabcdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllaaadbcgefjhibkaaabdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdnlmqoptrscabdcdwuvaxydbciefjghmklpnoazbclbdbcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabdccd'
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdmefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzaabababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylongstringbutitshouldstillbdcorreclynopqrstuvwxyzabcccddbc' $'cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbedmhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzaabbbaecdhfgkijnlmqoptrswuvaxydbcgefjhimklpnoazbabcdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllodcerryclpnosqrvtuywxbzacccbddc'
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'thisisaverylongstringbutitshoabcdefghijklmnopqrstuvwxyababcdefghuiabcdjklmthisdisaverylongstringbutitshouldstiaabcdefghijdklmnopqrzbdlabcdefgihjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabccdefghibceencodedanddecodedcorrectly' $'ithssieavlrygonrstgintbusitahodbcgefjhimklpnosqrvtuywxaabdbcgefihucabkdjtlmshisdieavlrygonrstgintbusituhosldaticabfdeighkjdnlmqopbrzadldbcgefjihkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepennyqoptrswuvzxycabecdhfgcibneedcoaeddndoecddercocreytl'
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'abcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorrebc' $'cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercobrec'
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'124345abcdefghuijklmthisisaveryloklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc6' $'412534cabfdeughkijtlmshiaisrveoylmklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycab6'
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'abcdefhhjghabcdefghjijklmnopqrstuvwzxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcgabcdefghijklmnopqrstuvwxyzicuegtfbawqwemumeuifsunakjqskjpskabdhghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIKLMNOPQRSTUVWXYZopqrstuvwxyzabc' $'cabfdejhhaghdbcgefihjljkomnrpqustzvwzxy4ab&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfggccabfdeighljkomnrpqustxvwiyzecufgtwbaeqwmmuieuufsknasjqpkjaskhbdighljkamndbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFKHINLMQOPTRSWUVZXYqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'abcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmabcdefghjijklmnopjqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugct^%*^&yttcccbnjukfugc' $'cabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyyarmdbcgefihjljkomnqpjtrswuvyxhbza^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytcccjbnfukcug%t^&*^tytcccjbnfukcug'
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'bPRUlgbabkcdefghjklmnoabcdefghijklaabcdefghjijklnohpqrsmtuvwxyzabcmnoluX' $'RbPgUlbbadkcgefkhjnlmboaecdhfgkijaladbcgefihjljkhnorpqtsmwuvzxycabomnXlu'
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'abfcdefghjijklmnopqrstuvwxythisisaverylodcorrectlyzabb4%^&*876tyylrmtlskooifnmwdddf%*^^&yttcccbnjukfugc' $'fabecdhfgjjimklpnosqrvtuywxithssieavlrycodrorteczlybab^4%8&*t76lyytrmklsioomfndwd%df^*^t&yctcncbkjugfuc'
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $'abcdefghjdiabcdefghuijklmthisisaeveSVmyabcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeencdecodedcorreclynopqrstuvwxyzabcYEneclynopqrstuvyzabcjkln' $'cabfdejghadidbcgefihuljkhmtiisesaSveyVmcabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoneeecddcocedrorlecoynrpqustxvwayzYbceEnyclpnosqrvtuayzjbcnkl'
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'xXabcdefghijklmaabcdthisisaverylongstringbllbieencodedanddecodedcorrectly23456789ABCcDEFGHIJKLNOPQRSTUVWXYZ' $'axXdbcgefjhimklbaatcdshiaisrveoylsngitrbngblleieoncddedancdeeododcerrlct3y2645978CABEcDHFGKIJOLNRPQUSTXVWYZ'
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'abababcdefghuijklmthisisaveryelongstringbutitshouldstilthisisaverylongstringbllbeencodedanddecodedcorrectlylbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd' $'aabbbaecdhfgjuimklithssieaverynlotgsnriugbttioshdulisthltiisvsayernlotgsnrilgbelbceneodndaedddcocedrortecllyabadbcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabdccd'
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'aabcmnopqrzbd' $'baancmqopbrzd'
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'SVmyrrpYEn' $'mSVryrEpYn'
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'ivxGgx' $'xivxGg'
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'1lmnopeencodedanddecodedcoorreclynopqrstuvwxyzabc6' $'m1lpnoneedcoaeddndoecddeocoerryclpnosqrvtuywxbzac6'
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'abcdefghuijklmthisisaverylongstringbutitshouabcdefghjdiabcdeefghijklmnopqrstabccdduvwxyabcdefghjklmnopzbalbcjklnopqrstuvwxyzabcldstillbaabcdefghijbcdefghijklmn' $'cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsaoudbcgefdhjbiaecdgefjhimklpnosqrbtadccvduywxcabfdejghmklpnoazbclbljkpnosqrvtuywxbzadclistbllbaaecdhfgbijecdhfgkijnlm'
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'abcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyabaabcdefghijkabcdefghjdiabcdefghuijkabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZreclynopqrstuvyzabYcjklnlmunopqrstuvbcijklmnopzbabc' $'cabfdeighljkomnrpqustxvwbyaaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytlaabcabfdeighajkdbcgefdhjbiaecdhfgjuibkaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSWUVZXYcrenlyqoptrsyuvbzajYcnklulmpnosqrvtuibcljkomnbpzcab'
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'aabthisisaverylongstringbllbeencodeabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZdanddecodedcorrectlycdefghijklmnopqrstuvwxyzbcd' $'baaithssieavlrygonrstginlblebeoncadedbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUYWXaZddndoecddercocreytlecdhfgkijnlmqoptrswuvzxydbc'
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'abcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbc123456defghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstab123456ccdduvwxyabcdefighjklmnopzbalbc' $'cabfdeighajkbbacabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhimklpno1bc423d56gefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabdccmdlpnorqcast2b1534c6cuddxvwbyaecdgfikhjnlmzoplbabc'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'abcdefgxXabcdefghijklmaabcdthisisaverylongstringbllbieencodedanddecodedcorresctly23456789ABCcDEFGHIJKLNOPQRSTUVWXYZhijklmnopxqrstuvwxyabcdefghijklmnopzbabc' $'cabfdeXgxcabfdeighljkamadbcithssieavlrygonrstginlblebiceneodndaedddcocedrorcesytl423756A89cBCFDEIGHLJKPNOSQRVTUYWXiZhljkomnqpxtrswuvaxydbcgefjhimklpnoazbbc'
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'abcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopabcdefghijklmnopqrstuvwxyzbabcbcdefghijklmnopeencodedanddecodedcoabcdefghuiabcdjklmthisisaverylongstringbutitshoul12341556wxyzabcrreclynopqrstuvwxyzabcyzbabc' $'cabfdeighljkomnbpaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmaopdbcgefjhimklpnosqrvtuywxazbbbcecdhfgkijnlmeopceneodndaedddcocedboaecdhfgauidbcljkhmtiisvsayernlotgsnriugbttiosh1ul423515x6wayzrbccrenlyqoptrswuvzxycabbyzcab'
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'abcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefgihjijklmnopqrstuvwxyzabclbaabcdefghijaklmnopbcdefghijklmnopeenynopqrstuvwxyzabc' $'cabfdeughbiajcdmklithisdvsayernlotgsnriugbttioshdulistblaecdifgihjljkomnrpqustxvwayzlbcabadbcgefjhilakomncpbfdeighljkomnepennyqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'abcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvabcdefghuijklmthisisaverylongstringbutitshouabcdefghjdijklnopqrstuvwxyzabcldstillbaabcdefghijbcdefghijklmnyzabc' $'cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrsauvdbcgefihuljkhmtiisvsayernlotgsnriugbttioshbuaecdhfgijdljkpnosqrvtuywxbzadclistbllbaaecdhfgbijecdhfgkijnlmayzbc'
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'abcdefghjijklnonpqrstuvwxyzabc' $'cabfdejghkijolnqnptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'abcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefgihjijklmnopqrsabc' $'cabfdeughbiajcdmklithisdvsayernlotgsnriugbttioshdulistblaecdifgihjljkomnrpqbsac'
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'abcdefghijklmnopmqrstuvabcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefgihjijklmnopqrstuvwxyzabclbaabcdefghijaklmnopbcdefghijklmnopeenynopqrstuvwxyzabcwxyzbabc' $'cabfdeighljkomnqpmtrsauvdbcgefihucabkdjtlmshisdieavlrygonrstgintbusituhosldlticabfdehgijjimklpnosqrvtuywxbzabclbaaecdhfgaijmklpnodbcgefjhimklpnoneeoynrpqustxvwayzwbczxybbac'
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'abcdefgkhjijklnopqrstuvwxyzabc' $'cabfdehgkjjinklqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'hjghhgicuegtfbawqwemeuifsunakjqskjpskh' $'ghjghhuictegafbwwqeemfuinsujakkqssjpkh'
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghimnopbcdmefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighomncpbedmhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzbc'
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'abcdefghijkabababcdefghuijklmthisisaverylongsabcdefghuiabcdjklmthisisaverylongstringbutitshoul12341556wxyzabctringbutitshouldstillbaabcdefghijklmnopbc123456defghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstab123456ccdduvwxyabcdefighjklmnopzbalbc' $'cabfdeighajkbbacabfdeughkijtlmshiaisrveoylsngcabfdeughbiajcdmklithssieavlrygonrstgintbusituho2l1134655ywxbzarctgintbusituhosldltialbcabfdeighljkomncpb312645fdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzaccclddomncpqtrs1ab423c56dcdwuvaxydbciefjghmklpnoazbclb'
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'4%^&*876tylrmlskooifnmwdddffrrehfyj^%*^&yttccabcdefghijklmnopqababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyababccddrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmopzbabccbnjukfug' $'^4%8&*t76rylsmlokonifdmwfddrfrfeh^yj^%*t&yctccabfdeighljkomnapqbbadccithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortecalybbadccadrdbcgefjhimklpnosqrvtuywxtzswuvaxydbcgefjhimklzopbbabccunjukfg'
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'abcdefghuijklmtxabcdefghijklaabcdefghjijklnohpqrsmtuvwxyzababcdefghijklmnopqrscabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcghjklmnopzbabccmnobc' $'cabfdeughkijtlmbxaecdhfgkijaladbcgefihjljkhnorpqtsmwuvzxyaabdbcgefjhimklpnosqrbcaecdhfgjjimklpnosqrvtuhwxayz%b4*^&687ytymlrstlokonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfuhcgljkomnbpzcabncmcob'
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'ababccdabcdefghijkabcdefgabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^%*^&yttcccbnjukfabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^%*^&yttcccbnjukfugcugchijklmnopqrstuvwxyababaobccdthisisaverylongstringbutitshouldstillbeencodedanddecod4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugedcorrectlyababccddcdefghijklmnopzbabclmnvwxyzabccddbabc' $'aabcbcbdaecdhfgkijcabfdebgaecdhfgjjimklpnosqrvtuhwxayz%b4*^&687ytymlr%t^&*^tytcccjbnfukcabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyytrm*^%y^&cttbccunjukfugchgckijnlmqoptrswuvaxybbabaodccithssieavlrygonrstgintbusituhosldltielbceneodndaedddco^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytcccjbnfukeugodcerrlctbyacabdcdecdhfgkijnlmzopbbamclwnvzxycabdcdbbac'
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'abcdefghijklmnopqrabcdefghijklmbnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabc' $'cabfdeighljkomnrpqcabfdeighljknmbqoptrswuvzxyustxvwbyaecdhfgkijnlmzopbbac'
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'xXabcdefghijklmaabcdthisisaverylongstringbllbieencabcccdecodedcorrectly23456789ABCcDEFGHIJKLNOPQRSTUVWXYZ' $'axXdbcgefjhimklbaatcdshiaisrveoylsngitrbngblleieanccbcecddcocedrortec2ly534867B9ADCcGEFJHINKLQOPTRSWUVZXY'
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'abcdefghijklmnopqrstuvwxyzabcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclabccddbaabcdefghijkabcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnolmnopbcdefghijklmnopeenynopqrstuvwxyzabcbabc' $'cabfdeighljkomnrpqustxvwayzdbcgefihucabkdjtlmshiaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbccabdcdabadbcgefjhibkaecdhfgkijaladbcgefihjljkhnorpqustxvwayzmbclnoomncpbfdeighljkomnepennyqoptrswuvzxycabbbac'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'ababdccdaabcdefghjijklmncopqrstuvwxyzabcdbabcdd' $'aabcbdacdcabfdejghkijnlmpcosqrvtuywxbzabcdcabdd'
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'thissisaverylongstringbllbieencodedanddecoddcorrectly' $'ithissvsayernlotgsnrilgbilbneedcoaeddndoeccddrortecly'
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'abcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbc123456defghijklmnopyeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstabccdduvwxyabcdefighjklmnopzbalbc' $'cabfdeighajkbbacabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhimklpno1bc423d56gefjhimklpnoeyeoncddedancdeeododcerryclpnosqrvtuywxbzaccclddomncpqtrscabdcdwuvaxydbciefjghmklpnoazbclb'
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'4%^&*8%*^&y&ttcccbnjabcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddklmopzbabc123456kfug' $'^4%8&*^%*&&ycttbccanjdbcgefjhimklpnoaqrdbcgefjhimklpnosqrvtuywxtzswuvaxydbcgefjhiaabbbaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbcabfdeighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzaccckddolmbpzcab312645ukfg'
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'abcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefghjijyklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabc' $'cabfdeughbiajcdmklithisdvsayernlotgsnriugbttioshdulistblaecdhfgjjilykomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoneeoynrpqustxvwayzbc'
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'abcabcdefghuijklmthisisavewrylongstringbutitshouldstillbaasbcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzaubcdefghjijklmncopqrstuvwxyzabc' $'cabcabfdeughkijtlmshiaiswvelrygonrstgintbusituhosldltialbbasecdhfgbijecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcubfdejghkijnlmpcosqrvtuywxbzac'
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'nalmno' $'lnaomn'
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'abcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvywxyabcdefghijklmnopzbabc' $'cabfdeighljkomnrpqcabfdeighljkomnrpqustxvwsyzvtuxywbyaecdhfgkijnlmzopbbac'
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'ivabcdefghijklmnopqrabcdefghijklmnofpqrstuvwxyzstuvwxyabcdefghijklmnopzbabcGgx' $'aivdbcgefjhimklpnoaqrdbcgefjhimklfnorpqustxvwsyzvtuywxcabfdeighljkomnbpzcabxGg'
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'abcdefghjijkabcdefghijklmnopqrabcdefghijklmbnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabclnonpqrstuvwxyzabc' $'cabfdejghkijcabfdeighljkomnrpqcabfdeighljknmbqoptrswuvzxyustxvwbyaecdhfgkijnlmzopbbanclponsqrvtuywxbzac'
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'abcabcdecfababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrmstuvwxabcdefghjijklnopqrstuvwxyzabcyzabcd' $'cabcabcdebfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbadcchdgkijnlmqopsrmvtuawxdbcgefihjljkpnosqrvtuywxbzazcycabd'
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $'babababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylonglstringbutitshouldstillbaabcdefghijklmnoabcabcdefghijklmnopmqrstuvwxyzbabccddpbcdefghijklmnopeencodedanddabcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopstuvwxyzabcecodedcorreclynopqrstuvwxyzabcccdd' $'bbaaabdbcgefjhimklpnosqrvtuywxcabfdeighljkomnbpzcabcabfdeughkijtlmshiaisrveoyllngrstgintbusituhosldltialbcabfdeighljkomncabcabfdeighljkomnqpmtrswuvzxybbadccbdpecdhfgkijnlmeopceneodndaadddbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistblaecdhfgjjimklpnosqrvtuywxbzabclbaaecdhfgkijnlmbopecdhfgkijnlmsopvtuywxbzacceeododcerryclpnosqrvtuywxbzacccdd'
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'adabcdefghijklmabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZqrstuvwxyzbcSVabcdefghjdiabcdefabcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabcghuijklmthisisaeverylongstringbutitshouldabcdefghijklmnostillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvyzabcjklnmyrSpYEnd' $'aaddbcgefjhimklcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTXVWqYZtrswuvzxySbcbVaecdhfgijdcabfdecabfdeughbiajcdmklithisdvsayernlotgsnriugbttioshdulistblaecdhfgjjimklpnosqrvtuywxbzabclbaaecdhfgkijnlmbopecdhfgkijnlmeopyenpnosqrvtuywxbzahcgjuimklithssivaeyernlotgsnriugbttioshdulcabfdeighljkomnistbllbaaecdhfgbijecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustzvycabljkynmprSnYEd'
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'abcdefghijklmnopqrabcdefghiaabcdabcdefghijpklmnopqrstuvwxyabcdefghijklmnopzbabcefghijklmnopqrstuvwxyabcdefghjklmnopzbabcbcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabcjklmnopqrstuvwxyzstuvwxyabcdefghijklmopzbabc' $'cabfdeighljkomnrpqcabfdeighbaaacddbcgefjhilpkomnrpqustxvwbyaecdhfgkijnlmzopbbafceighljkomnrpqustxvwbyaecdhfgljkomnbpzcabdbcgefjhimklpnoaqrdbcgefjhimklpnosqrvtuywxtzswuvaxydbcgefjhimklpnoazbjbcmklpnosqrvtuywxtzswuvaxydbcgefjhimklzopbbac'
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $'abcdefghijkabcdefghjdiabcdefghuijkabcdefghijklmnopqrstuvwxyz01abcdefghuijklmthisisaveryloklmnopbcdefghijklmnopeencodedanddecodedcorrecl23456789ABCDEFGHIJKLMNOPQRSTUVWXYZreclynopqrstuvyzabYcjklnlmunopqrstuvbc' $'cabfdeighajkdbcgefdhjbiaecdhfgjuibkaecdhfgkijnlmqoptrswuvzxya01dbcgefihuljkhmtiisvsayerklonlmbopecdhfgkijnlmeopceneodndaedddcocedrorlec423756A89DBCGEFJHIMKLPNOSQRVTUYWXeZryclpnosqrvtuayzcbYljkmnlounrpqustcvb'
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'adabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodabcdefghjijklmnopqvrstuvwxhyzab4%^&*876tyylrmt^%*^&ydttccabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghifjklmnopqrstuvwxyzabccbnjukfugcedcorrectlybcSVmyrSpYEnd' $'aaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaeddndoecbdaecdhfgjjimklpnorqvustxvwzhy4ab&%^7*8y6tryl^mt^%*d&ycttbcaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbadcchdgjifmklpnosqrvtuywxbzabccunjukfegcodcerrlctcybmSVSyrEpYnd'
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $'xXabcdefghijklmaabcdthisisaverylongstringbllbieencodabcdefghijklmnopqrstuvwxyabcdefghibcrrectly23456789ABCDEFGHIJKLNOPQRSTUVWXYZ' $'axXdbcgefjhimklbaatcdshiaisrveoylsngitrbngblleieoncbdaecdhfgkijnlmqoptrswuvaxydbcgefbhircrtec2ly534867B9AECDHFGKIJOLNRPQUSTXVWYZ'
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $'4%^&*8%*^&y&ttcccabcdefghijklmnopqrstuvwxyabcdefghjklmnopzbabcbnj123456kfug' $'^4%8&*^%*&&ycttaccdbcgefjhimklpnosqrvtuywxcabfdejghmklpnoazbbbc1nj423k56gfu'
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'4%^&*876tyylrmtlskifnmwdabcccddffrrehfyj^%*^xXabcdefghijklmaabcdthisisaverylongstringbllbieencodedanddecodedcorrectly23456789ABCDEFGHIJKLNOPQRSTUVWXYZ&yttcccbnjukfug' $'^4%8&*t76lyytrmklsnifdmwcabdccfdferryhf%j^x*^bXaecdhfgkijalmcabhdtiisvsayernlotgsnrilgbilbneedcoaeddndoecddercocreytl423756A89DBCGEFJHINKLQOPTRSWUVZXYt&yctcncbkjugfu'
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'abcdefcghijklmnopqrstuvwxy' $'cabfdehcgkijnlmqoptrswuvxy'
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'1labfcdefghjijklmnopqrstuvwxythisisaverylongstringbllbeencodedanddecyodedcorrectlyzab4%^&*876tyylrmtlskooifnmwdddf%*^^&yttcccbnjukfugcmnopeencodedanddecodedcoorreclynopqrstuvwxyzabc6' $'a1lcbffdejghkijnlmqoptrswuvtxyshiaisrveoylsngitrbngbllneedcoaeddndyeceododcerrlctayz%b4*^&687ytymlrstlokonifdmwfdd^%*y^&cttbccunjukfmgcpnoneedcoaeddndoecddeocoerryclpnosqrvtuywxbzac6'
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'abcdefghijklmunopqrstuvbthisisaverylongstringbueencodedajnddecodedcorreclycaabcdefghijklmnopqrstuvwxyzbcd' $'cabfdeighljknmuqoptrsbuvithssieavlrygonrstginebuceneodjdadndoecddercocreclybaaecdhfgkijnlmqoptrswuvzxydbc'
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $'abkcdefghijklabcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbc123456defghijklmnopyeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstabccdduvwxyabcdefighjklmnopzbalbcmno' $'kabecdhfgkijblaecdhfgkijaabbbaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbcabfdeighljkomncpb312645fdeighljkomnepyceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdnlmqopscrbtadccvduywxcabfdehigljkomnbpzbalncmo'
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $'bPRUlgbabkcabcdefghuijklmthisisavewrylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzaubcdefghjklmnoabcdefghijklaabcdefghjijklnohpqrsmtuvwxyzabcmnoluX' $'RbPgUlbbaakcdbcgefihuljkhmtiisvsarewoylsngitrbngiuthtsloutdslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxybauecdhfgljkomncabfdeighljkbaaecdhfgjjinklpohsqrumtxvwayzmbclnouX'
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'aijklmnopddefghijklmuvbc' $'jaimklpnoeddhfgkijulmcvb'
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'XX' $'XX'
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'xXabcdefghijklmaabcdthisisaverylongstringbllbieencodOPQRSTUVWXYZ' $'axXdbcgefjhimklbaatcdshiaisrveoylsngitrbngblleieoncPdOSQRVTUYWXZ'
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'abcabcdefghijklmnopdefghijklmmunopqrstuvbc' $'cabcabfdeighljkomnepdhfgkijmlmounrpqustcvb'
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $'abcdefghijklaabcdefabcdefnghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcghjijklnohpqrsmtuvwxyzabcmno' $'cabfdeighljkbaaecdbfaecdgfnihjljkomnrpqustxvwzhy4ab&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfggcihjljkhnorpqtsmwuvzxycabomn'
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'abcdefghijkabababcdefghuijklmthisisaverylongstrinabcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijkabcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnolmnopbcdefghijklmnopeenynopqrstuvwxyzabcgbutitshouldstillbaabcdefghijklmnopbc123456defghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstab123456ccdduvwxyabcdefighjklmnopzbalbc' $'cabfdeighajkbbacabfdeughkijtlmshiaisrveoylsngitrbnaecdhfgauidbcljkhmtiisvsayernlotgsnriugbttioshdulistblaecdhfgjjimklpnosqrvtuywxbzabclbaaecdhfgkijcabfdeighljkbaaecdhfgjjinklpohsqrvtuywxbzancmmolpnodbcgefjhimklpnoneeoynrpqustxvwayzgbctbusituhosldltialbcabfdeighljkomncpb312645fdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzaccclddomncpqtrs1ab423c56dcdwuvaxydbciefjghmklpnoazbclb'
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'SVmabababcdefghuijklmthisisaveryelongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddyrSpYEn' $'mSVaabbbaecdhfgjuimklithssieaverynlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdSyrEpYn'
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'abcdefghijklmnopqrstuvwxyabababccdthisisaverylongstrinqrstuvyzabYcjklnlmunopqrstuvbcijklmnopzbabc' $'cabfdeighljkomnrpqustxvwbyaaabcbchdtiisvsayernlotgsnrisqrvtuayzcbYljkmnlounrpqustcvbkijnlmzopbbac'
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'abababcdefghuijklmthisisaveryelongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklodedcorreclynopqrstuvwxyzabcccdd' $'aabbbaecdhfgjuimklithssieaverynlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijdlocedrorlecoynrpqustxvwayzcbcdcd'
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'ababdccdaabcdefghjijklmnbcopqrstuvwxyzabcdbabcdd' $'aabcbdacdcabfdejghkijnlmobcrpqustxvwayzdbcbbadcd'
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'ababcabcdefghijklmnopdefghijklmmunopqrstuvbcababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd' $'aababcdbcgefjhimklpnofdeighljkummpnosqrvtuabcbbaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbcabfdeighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzacccdd'
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'abcdefghuijklmtxabcdefghijklaabcdefghjijklnohpqrsmtuvwxyzababcdefghijklmnopqrscabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&ytabcdefghijklmnotcccbnjukfugcghjklmnopzbabccmnobc' $'cabfdeughkijtlmbxaecdhfgkijaladbcgefihjljkhnorpqtsmwuvzxyaabdbcgefjhimklpnosqrbcaecdhfgjjimklpnosqrvtuhwxayz%b4*^&687ytymlrstlokonifdmwfddrfrfeh^yj^%*t&ycabfdeighljkomnctcncbkjugfuhcgljkomnbpzcabncmcob'
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'thisisaverylongstringbutitdshoiuldstillbabcdefgly' $'ithssieavlrygonrstgintbuditoshliutdslilbbaecdlfgy'
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'bcdefgabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefabcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddecodedcabccabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzaubcddorreclynopqrstuvwxyzabcyzbabcghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabchijklmnopzbazc' $'dbcgefcabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabacbdfdecabfdeighljkomnbpaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedcabbcaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbcabfdeighcjbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxuzadbcrdocrenlyqoptrswuvzxycabbyzcabighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzaichljkomnbpzcaz'
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'abcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmabkcdefghjklmnoabcdefghijklaabcdefghjijklnohpqrsmtuvwxyzabcmnowdddffrrehfyj^%*^&yttcccbnjukfugc' $'cabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyytrmklsioomfnkabecdhfgljkomncabfdeighljkbaaecdhfgjjinklpohsqrumtxvwayzmbcwnodddrffhrejfy*^%y^&cttbccunjukfgc'
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'abcdefghijklmnopqrstabccdefghjklmnopzbalbc' $'cabfdeighljkomnrpqastcbcfdejghmklpnoazbclb'
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'abcdefghuijklmthisisaverylongstringbutitsbhouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughkijtlmshiaisrveoylsngitrbngiutbtsuhosldltialbcabfdeighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzac'
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'abcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyabaabcdefghijkabcddefghjdiabcdefghuijkabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZreclynopqrstuvyzabYcjklnlmunopqrstuvbcijklmnopzbabc' $'cabfdeighljkomnrpqustxvwbyaaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytlaabcabfdeighajkdbcfdejghadidbcgefihuajkdbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUYWXeZryclpnosqrvtuayzcbYljkmnlounrpqustcvbkijnlmzopbbac'
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'abcabcdefghijklmnopdekfghijklmunopqrstuvbc' $'cabcabfdeighljkomnepdgkfjhimklounrpqustcvb'
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'1labfcdefghjijklmnopqrstuvwxythisisaverylongstringbllbeencodedanddecyodedcorrectlyzab4%^&*876tyylrmtlskooifnmwdddf%*^^&yttcccbnjukfugcmnopeencodedbabababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylonglstringbutitshouldstillbaabcdefghijklmnoabcabcdefghijklmnopmqrstuvwxyzbabccddpbcdefghijklmnopeencodedanddabcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopstuvwxyzabcecodedcorreclynopqrstuvwxyzabcccddqrstuvwxyzabc6' $'a1lcbffdejghkijnlmqoptrswuvtxyshiaisrveoylsngitrbngbllneedcoaeddndyeceododcerrlctayz%b4*^&687ytymlrstlokonifdmwfdd^%*y^&cttbccunjukfmgcpnoneedcobedaabbbaecdhfgkijnlmqoptrswuvaxydbcgefjhimklpnoazbabcdbcgefihuljkhmtiisvsayernlosglitrbngiuthtsloutdslilabadbcgefjhimklanoabcdbcgefjhimklpnormqustxvwbyzcabdcdcpbfdeighljkomnepeoncddedanbdaecdhfgjuimklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomntpswuvzxycaboecddercocrenlyqoptrswuvzxycabdccrdqustxvwayz6bc'
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'abcdefghuijklmthisisaverylongsxXabcdefghijklmaabcdefababccdthisisaverylongstringbutitshouldstillbeencodedardnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabcxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZtringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopgeencodedanddecodedcorreclynopqrstuvwxyahbcdefghlrmtlskooifnmwdddf%*^&yttcccbnjukfugczabc' $'cabfdeughkijtlmshiaisrveoylsngaxXdbcgefjhimklbaaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedardndoecddercocreytlaabcbcgddjhimklpnosqrvtuywxbzaycx1z0423756A89DBCGEFJHIMKLPNOSQRVTUYWXrZtgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepgceneodndaedddcocedrorlecoynrpqustxvwhyadbcgefrhllmtoskfoiwnmddd*f%y^&cttbccunjukfzgccab'
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'4%^&*8d%*^&y&ttcccbnjabcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddklmopzbabc123456kfug' $'^4%8&**d%y^&t&tcccjbncabfdeighljkomnrpqcabfdeighljkomnrpqustxvwsyzvtuywxcabfdeighbjaaabdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdmklzopbba2c1534f6kug'
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'4%^&*876tylrmlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugabcd' $'^4%8&*t76rylsmlokonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfucabd'
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'1lmnopeencodedanddecodeudcoorreclynopqrstuvwxyzabc6' $'m1lpnoneedcoaeddndoecudeodcrorlecoynrpqustxvwayz6bc'
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'bcdefgabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefathisisaverylongstringbutitshoabcdefghijklmnopqrstuvwxyababcdefghuiabcdjklmthisdisaverylongstringbutitshouldstiaabcdefghijdklmnopqrzbdlabcdefgihjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabccdefghibceencodedanddecodedcorrectlybcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcyzbabcghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabchijklmnopzbazc' $'dbcgefcabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabacbdfdehatiisvsayernlotgsnriugbttioshcabfdeighljkomnrpqustxvwbyacabfdeughbiajcdmklithisdvsayernlotgsnriugbttioshdulistbaaecdhfgdijmklpnozqrlbdcabfdehgijjimklpnosqrvtuywxbzabclbaaecdhfgkijnlmbopecdhfgkijnlmeopyenpnosqrvtuywxbzadccgefbhieceoncddedancdeeododcerrlctcybfdeighljkomnbpaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzybcazbgbcjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabjhimklpnoazbzc'
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'hhjghabcdefghjijklmnopqrstuvwzxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&abcdefghijklmnopjpskabdh' $'jhhaghdbcgefihjljkomnrpqustzvwzxy4ab&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%a^&dbcgefjhimklpnosjpbkadh'
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'abcdefghijklmnopqrstuvwxyabcdefabccabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzaubcddghijklmnopzbabc' $'cabfdeighljkomnrpqustxvwbyaecdbfaaccdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgbijecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcubgddjhimklpnoazbbc'
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $'hjghgicuegtfbawqwemeuifsunakjqskjabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmabcdefghjijklmnopjqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugct^%*^&yttcccbnjukfugcpskabdh' $'ghjihgecufgtwbaeqwumesifaunqkjjskcabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyyarmdbcgefihjljkomnqpjtrswuvyxhbza^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytcccjbnfukcug%t^&*^tytcccjbnfukcugkpsdabh'
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'dabkcdefghijeeklmn' $'bdadkcgefjhikeenlm'
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'ieencodedanddecoddcorrectly' $'eieoncddedancdedodrcocreytl'
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'abcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbc123456defghijklmnopyeencodedanddecodedcorreclynopqrstuvwxyzabcccdabcdefghlrmtlskooifnmwdddf%*^&yttcccbnjukfugcdlmnopqcrstabccdduvabcdefghijkabababcdefghuijklmthisisaverylongsabcdefghuiabcdjklmthisisaverylongstringbutitshoul12341556wxyzabctringbutitshouldstillbaabcdefghijklmnopbc123456defghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstab123456ccdduvwxyabcdefighjklmnopzbalbcwxyabcdefighjklmnopzbalbc' $'cabfdeighajkbbacabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhimklpno1bc423d56gefjhimklpnoeyeoncddedancdeeododcerryclpnosqrvtuywxbzacccbdaecdhfgmlrstlokonifdmwfdd^%*t&yctcncbkjugfulcdomncpqtrscabdcdauvdbcgefjhibkaaabdbcgefihuljkhmtiisvsayernloagsdbcgefihucabkdjtlmshiaisrveoylsngitrbngiuthtslou312541w56zxycabitrbngiuthtsloutdslilabadbcgefjhimklpno1bc423d56gefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabdccmdlpnorqcast2b1534c6cuddxvwbyaecdgfikhjnlmzoplbawbcaxydbciefjghmklpnoazbclb'
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'1456' $'5146'
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'abkcdefghijeklmhjghgicuegtfbawqwemeuifsunakjqskjabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmabcdefghjijklmnopjqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugct^%*^&yttcccbnjukfugcpskabdhno' $'kabecdhfgeijmklghjihgecufgtwbaeqwumesifaunqkjjskcabfdejghkijnlmqoptrswuvyxhbza^4%8&*t76lyyarmdbcgefihjljkomnqpjtrswuvyxhbza^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytcccjbnfukcug%t^&*^tytcccjbnfukcugkpsdabohn'
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'adabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodabcdefghjijklmnopqrstuvwxhyabcdefghijklmnopqrstuvwxyzzab4%^&*876tyylrmt^%*^&ydttcccbnjukfugcedcorrectlybcSVmyrSpYEnd' $'aaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaeddndoecbdaecdhfgjjimklpnosqrvtuhwxbyaecdhfgkijnlmqoptrswuvzxybza^4%8&*t76lyytrm*^%y^&tdtcccjbnfukcugcedrortecblyVcSrmyYSpdEn'
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'abcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyababccddcdefghijklomnopzbabc' $'cabfdeighljkomnrpqustxvwbyaaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytlaabcbccddfdeighljknomzopbbac'
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'abcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreb' $'cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercobre'
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'anbcdefghjijklnonxpqrstuvwxyzabc' $'banecdhfgjjinklxonrpqustxvwayzbc'
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'abccabcdefghuijklmthisefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzaubcdd' $'cabbcaecdhfgjuimklithfseighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxuzadbcd'
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'abcdefghuijklmthisisaverylongstringbutitsbhouldstillbaabcdefghijklmnopbcdefghijklmnopeencocorreclynopqrstuvwxyzabc' $'cabfdeughkijtlmshiaisrveoylsngitrbngiutbtsuhosldltialbcabfdeighljkomncpbfdeighljkomnepeoncrcocrenlyqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'abcdefghijkabcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutiytshouldstillbeencodedanabcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcopzbabclmnvwxyzabccddbabc' $'cabfdeighajkdbcgefjhimklpnosqrvtuywxaabbbadccithssieavlrygonrstgintbutiyoshdulistbllneedcoaedbnaecdhfgjuimklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzapcoazblbcvmnywxbzadccadbbc'
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'abcabcdefghijklmnopddefghijklmunopqrabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorrebcstuvbc' $'cabcabfdeighljkomndpdgefjhimklounrpqcabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercobretcsbuvc'
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $'abacbccdababdccdd' $'aabccbacdbbacdcdd'
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'babcdefghijklmnop' $'bbaecdhfgkijnlmop'
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'uabcdefghjijklnonpqrstuvwxjyzabc' $'buaecdhfgjjinklponsqrvtujwxayzbc'
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'thietyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcdecodedcorrectly' $'ithyetryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfdgcoecddercocreytl'
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'ababdccdaabaabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabccdefghjijklmncopqrstuvwxyzabcbabcdd' $'aabcbdacdaabcabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddrncdeeododcerrlctbyacabdcdighljkomnrpqustxvwayzcbcfdejghkijnlmpcosqrvtuywxbzaacbdbcd'
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'abcdefghjijklnonpqrstuvwxyzabcabocdp' $'cabfdejghkijolnqnptrswuvzxycaboabpcd'
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'abaxabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZbccdthisisaabccdd' $'aabbxaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSWUVZXYcbchdtiisasacbcdd'
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'babababcdefghijklmahbcdefghlrmtlskooifnmbwdddf%*^&ytabcdefghijklmnopmqrstuvwxyzbabctcccbnjukfugcfghijklmnopeeancodedanddecodedcorreclynopqrstuvwxyzabcccdd' $'bbaaabdbcgefjhimklbahecdhfgmlrstlokonifwmbddd*f%y^&btaecdhfgkijnlmmopsqrvtuywxazbtbccccjbnfukcughfgkijnlmeopneadcoaeddndoecddercocrenlyqoptrswuvzxycabdccd'
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'abcdefghabcdefgkhjijklnopqrstuvwxyzabcjijkdlnopqrstuvwxyzabc' $'cabfdeaghdbcgefjkhkijolnrpqustxvwayzjbckijndlqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'abcdefghijkabcdefghjdiabcdefghuijklmthisgisaeverylongstringbutitshouldabcdefghijklmnostillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvyzabcjklnlmunopqrstuvbc' $'cabfdeighajkdbcgefdhjbiaecdhfgjuimklithisgesarveoylsngitrbngiuthtsloubdaecdhfgkijnlmtoslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrsyuvbzakcjllnnmuqoptrsbuvc'
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'thisisaverylongstringbutitdshoiuldstillbabcdgly' $'ithssieavlrygonrstgintbuditoshliutdslilbbagcdly'
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'4%^&*8%*^&ytcbnj123456kfug' $'^4%8&*^%*t&yncb2j1534f6kug'
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'ivabcdefghijklmnopqrabcdeabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvtwxyzabcfghijklmnofpqrstuvwxyzstuvwxyabcdefghijklmnopzbabcGgx' $'aivdbcgefjhimklpnoaqrdbcbeaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustwvtzxycabhfgkijnlmpofsqrvtuywxtzswuvaxydbcgefjhimklpnoazbGbcgx'
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'abcdefghijklmnopqrstabccdduvwxyabcdefighjklmnoabcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefghjijyklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabcpzbalbc' $'cabfdeighljkomnrpqastcbcuddxvwbyaecdgfikhjnlmboaecdhfgauidbcljkhmtdisaisrveoylsngitrbngiuthtsloutdsaildbcgefihjkjynlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepennyqoptrswuvzxycabbpzbalc'
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 $'abcdefghjijklmnopqrstuvwxhyzghijklaabcdefghjijklnohpqrsmtuvwxyzabcmnowdddffrrehfyj^%*^adabcdefghijklmabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZqrstuvwxyzbcSVmyrSpYEnd&yttcccbnjukfugc' $'cabfdejghkijnlmqoptrswuvyxhhzgkijaladbcgefihjljkhnorpqtsmwuvzxycabomndwdfdferryhf%j^a*^bdaecdhfgkijalmdbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUYWXrZqustxvwbyzVcSrmyYSpdEnt&yctcncbkjugfuc'
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 $'abcdefghijkabababcdefghadabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodabcdefghjijklmnopqvrstuvwxhyzab4%^&*876tyylrmt^%*^&ydttccabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghifjklmnopqrstuvwxyzabccbnjukfugcedcorrectlybcSVmyrSpYEndopzbalbc' $'cabfdeighajkbbacabfdeaghbdaecdhfgkijnlmqopithssieavlrygonrstginlblebiceneodndaedddcocabfdejghkijnlmqopsvrvtuhwxayz%b4*^&687ytymlr%t^&*^tydctccabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddrncdeeododcerrlctbyacabdcdighkfjnlmqoptrswuvzxycabncbkjugfudcercocreytlSbcyVmprSnYEpdoazbclb'
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'rthiedabcdefhhjghabcdefghjijklmnopqrstuvwzxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcgabcdefghijklmnopqrstuvwxyzicuegtfbawqwemumeuifsunakjqskjpskabdhghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIKLMNOPQRSTUVWXYZopqrstuvwxyzabcandorrectlyababccdd' $'hrtdiecabfdejhhaghdbcgefihjljkomnrpqustzvwzxy4ab&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfggccabfdeighljkomnrpqustxvwiyzecufgtwbaeqwmmuieuufsknasjqpkjaskhbdighljkamndbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFKHINLMQOPTRSWUVZXYqoptrswuvzxycabdanrortecalybbadccd'
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'awxyabcdefghijklmnopzbazc' $'xawbyaecdhfgkijnlmzopzbac'
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 $'abkcdefghijeknlmnabcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstabccdduvwxyabcdefighjklmahbcdefghlrmtlskooifnmbwdddf%*^&ytabcdefghijklmnopmqrstctcccbnjukfugcnopzbalbco' $'kabecdhfgeijlknamndbcgefjhibkaaabdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdnlmqopscrbtadccvduywxcabfdehigljkhmadbcgefrhllmtoskfoibnmdwd%df&*^aytdbcgefjhimklpnormqcstctcncbkjugfuocnbpzbalco'
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 $'abcdefghijkabababcdefghuijklmthisisavnerylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqrstabccdduvwxyabcdefighjklmnopzbal123414556' $'cabfdeighajkbbacabfdeughkijtlmshiaisevnlrygonrstgintbusituhosldltialbcabfdeighljkomncpbfdeighljknmmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdnlmqoptrscabdcdwuvaxydbciefjghmklpnoazb2l11345456'
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'thisisaverylongstringbutbitdshoiuldstillbabcdefgly' $'ithssieavlrygonrstgintbutbihdsuoisldltialbdbcgefly'
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 $'xXabcdefghijklmaabcdefababccdthisisaverylongstringbutitshouldstillbeencodedardnddecodedcorrectlabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarabcdefghijklmnopqraabcdefghijklmnobcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabcnddecodedcorrectlyababccddmnopqrmstuvwxabcdefghjijklnopqrstuvwxyzabcyzabcyababccddghijklmnopqrstuvwxyzabcxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ' $'axXdbcgefjhimklbaaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedardndoecddercocreatldbcaefbbadccithssieavlrygonrstgintbusituhosldltielbceneodrdacabfdeighljkomnrpqbaaecdhfgkijnlmcobfdeighljkomnrpqustxvwsyzvtuywxcabfdeighljkomnbpzcabdndoecddercocreytlaabcbcmddpnomqrustxvwcabfdejghkijolnrpqustxvwayzybcbzaacybbadcchdgkijnlmqoptrswuvzxycabzxy201534867B9AECDHFGKIJNLMQOPTRSWUVZXY'
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'thisisaverylongstringbutitshouldstillbeencodedanddelcodbabababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylonglstringbutitshouldstillbaabcdefghijklmnoabcabcdefghijklmnopmqrstuvwxyzbabccddpbcdefghijklmnopeencodedanddabcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopstuvwxyzabcecodedcorreclynopqrstuvwxyzabcccddedcoaabcdefghijdklmnopqrzbdrrectly' $'ithssieavlrygonrstgintbusituhosldltielbceneodndaeddolcadbbbacabfdeighljkomnrpqustxvwbyaecdhfgkijnlmzopbbabcaecdhfgjuimklithssieavlrygontlsnriugbttioshdulistbllbaaecdhfgkijnlmboabcaecdhfgkijnlmmopsqrvtuywxazbcbcpdddbcgefjhimklpnoneedcoaeddndcabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoustxvwayzebcdcocedrorlecoynrpqustxvwayzcbcdcdcedaoadbcgefjhildkomnrpqdzberrlcty'
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 $'babababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylongnlstringbutitshouldstillbaabcdefghijddpbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdd' $'bbaaabdbcgefjhimklpnosqrvtuywxcabfdeighljkomnbpzcabcabfdeughkijtlmshiaisrveoylnngtlsnriugbttioshdulistbllbaaecdhfgdijbdpecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcd'
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 $'thisisasverylongstringbutitdshoiuldstillbabcdgly' $'ithssivasyernlotgsnriugbttihdsuoisldltialbdbcygl'
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'abcdefghijklmnopqrstuvwxyabcdefghijkabcdefghuijklmthisisaverylongsxXabcdefghijklmaabcdefababccdthisisaverylongstringbutitshouldstillbeencodedardnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabcxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZtringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopgeencodedanddecodedcorreclynopqrstuvwxyzabclmnopzbabc' $'cabfdeighljkomnrpqustxvwbyaecdhfgkijcabfdeughkijtlmshiaisrveoylsngaxXdbcgefjhimklbaaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedardndoecddercocreytlaabcbcgddjhimklpnosqrvtuywxbzaycx1z0423756A89DBCGEFJHIMKLPNOSQRVTUYWXrZtgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepgceneodndaedddcocedrorlecoynrpqustxvwayzlbcomnbpzcab'
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'abkcdefghjklmnoabcdefghijklaabcdefghjijklnohpqrsmtuvwxthisisaveabcdefghijkabcdefghjdiabcdefghuijklmthisisaeverylongstringbutitshouldabcdefghijklmnostillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvyzabcjklnlmunopqrstuvbcyyzabcmnabcdo' $'kabecdhfgljkomncabfdeighljkbaaecdhfgjjinklpohsqrumtxvwithssieavcabfdeighajkdbcgefdhjbiaecdhfgjuimklithssivaeyernlotgsnriugbttioshdulcabfdeighljkomnistbllbaaecdhfgbijecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustzvycabljkmnlounrpqustcvbzyycabamndbco'
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $'abcdefghjijklmnopqrtsthisisaverylongstringbutitshouldabcdefghuijabcdefgkhjijklnopqrstuvwxyzabcwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcstillbeababdccdababccddrrectlyuvwxyzabc' $'cabfdejghkijnlmqopsrtithssieavlrygonrstgintbusituhoalddbcgefihubjaecdkfgihjljkpnosqrvtuywxbzaxcw0yz312645978CABFDEIGHLJKOMNRPQUSTXVWaYZsbcltielbaabcbdacdbbadccrdrteculyxvwayzbc'
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 $'abcdefghijkabababcitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqrstabccdduvwxyabcdefighjklmnopzbal123414556' $'cabfdeighajkbbacabsituhosldltialbcabfdeighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzaccclddomnrpqastcbcuddxvwbyaecdgfikhjnlmzoplba312441655'
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'abcdefgefghibc' $'cabfdefgeighbc'
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'abkcabcdefghijklmnodefghijeeklmn' $'kabbcaecdhfgkijnlmeodhfgeijlekmn'
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcadefghjijklmnopqrstuvwxyzabclbaabcdefghijklmrreclynopqrstuvwxyzabc' $'cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabeadhfgjjimklpnosqrvtuywxbzabclbaaecdhfgkijrlmcrenlyqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'abcdefghuiabcdjklmthisiesaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijkabcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnolmnopbcdefghijklmnopeenynopqrstuvwxyzabc' $'cabfdeughbiajcdmklithesivsayernlotgsnriugbttioshdulistblaecdhfgjjimklpnosqrvtuywxbzabclbaaecdhfgkijcabfdeighljkbaaecdhfgjjinklpohsqrvtuywxbzancmmolpnodbcgefjhimklpnoneeoynrpqustxvwayzbc'
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'ababdccdaabcabcabcdefghijklmnopdefghijklmunopqrstuvbccdd' $'aabcbdacdcabcabcabfdeighljkomnepdhfgkijulmpnosqrvtucbcdd'
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'abcdefghjijklmnopqrstuvwx%^&*876tyylrmt^%*^&yttcccbnjukfugc' $'cabfdejghkijnlmqoptrswuv^x%8&*t76lyytrm*^%y^&cttbccunjukfgc'
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'abcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddabcyzbabc' $'cabfdeighljkomnbpaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmbopecdhfgkijnlmeopceneodndaaddybcazbbc'
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $'4%^&*876tyylrmtlskooifnmwddabcdefghijacbccklmnopqrstuvwxyzbabcdffrrehfyj^%*^&yttcccbnjukfug' $'^4%8&*t76lyytrmklsioomfndwdcabfdeighcjacbcmklpnosqrvtuywxazbdbcrffhrejfy*^%y^&cttbccunjukfg'
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'abcdefghijkldmnthiedandabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcdecodedcorrectlyopqrabcdefghijklmnofpqrstuvwxyzstuvwxyabcdefghijklmnopzbabc' $'cabfdeighljkndmithaedanddbcgefihjljkomnrpqustxvwzhy4ab&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfdgcoecddercocreytlqopbraecdhfgkijnlmpofsqrvtuywxtzswuvaxydbcgefjhimklpnoazbbc'
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 $'abcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnoabcdefghijklmunopqrstuvbcaabxXabcdefghijklmaabcdthisisaverylongstringbllbieencodabcdefghijklmnopqrstuvwxyabcdefghibcrrectly23456789ABCDEFGHIJKLNOPQRSTUVWXYZcdefghijklmnopqrstuvwxyzbcd' $'cabfdeighljkbaaecdhfgjjinklpohsqrvtuywxbzancmboaecdhfgkijulmpnosqrvtuabcxabbXaecdhfgkijalmcabhdtiisvsayernlotgsnrilgbilbneedcocabfdeighljkomnrpqustxvwbyaecdhfgciberrlct3y2645978CABFDEIGHLJKPNOSQRVTUYWXdZcgefjhimklpnosqrvtuywxczbd'
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 $'babababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabddefghijklmunopqrstuvbclongstringbutitshouldstillbaabcdefghijklmnoabcabcdefghijklmnopmqrstuvwxyzbabccddpbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwadabcdefghijklmabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZqrstuvwxyzbcSVabcdefghjdiabcdefabcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabcghuijklmthisisaeverylongstringbutitshouldabcdefghijklmnostillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvyzabcjklnmyrSpYEndxyzabcccdd' $'bbaaabdbcgefjhimklpnosqrvtuywxcabfdeighljkomnbpzcabdabfdeighljknmuqoptrsbuvoclsngitrbngiuthtsloutdslilabadbcgefjhimklanoabcdbcgefjhimklpnormqustxvwbyzcabdcdcpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtudwacabfdeighljkbmaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSWUVZXYsqrvtuywxczbaSVdbcgefdhjbiaecdbfaecdhfgauidbcljkhmtdisaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoneeoynrpqustxvwayzgbcihuljkhmtiisesarveoylsngitrbngiuthtsloubdaecdhfgkijnlmtoslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrsyuvbzakcjmlnSyrEpYxndayzcbcdcd'
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $'thisisaverylongstringbutitshouldstillbeencodedanddelcodbabababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijkbabababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylongnlstringbutitshouldstillbaabcdefghijddpbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmthisisaverylonglstringbutitshouldstillbaabcdefghijklmnoabcabcdefghijklmnopmqrstuvwxyzbabccddpbcdefghijklmnopeencodedanddabcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopstuvwxyzabcecodedcorreclynopqrstuvwxyzabcccddedcoaabcdefghijdklmnopqrzbdrrectjly' $'ithssieavlrygonrstgintbusituhosldltielbceneodndaeddolcadbbbacabfdeighljkomnrpqustxvwbyaecdhfgkijnlmzopbbabcaecdhfgjuiakbbbacabfdeighljkomnrpqustxvwbyaecdhfgkijnlmzopbbabcaecdhfgjuimklithssieavlrygonsnlitrbngiuthtsloutdslilabadbcgefjhipdddbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabdccmdlithssieavlrygontlsnriugbttioshdulistbllbaaecdhfgkijnlmboabcaecdhfgkijnlmmopsqrvtuywxazbcbcpdddbcgefjhimklpnoneedcoaeddndcabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoustxvwayzebcdcocedrorlecoynrpqustxvwayzcbcdcdcedaoadbcgefjhildkomnrpqdzberrjctly'
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $'abcdefghjdiabcdefghuijklmthisisaeverylongstringbutitshouldabcdefghijklmnabcdefghjijkdlnopqrstuvwxyzabcostillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvyzabcjkln' $'cabfdejghadidbcgefihuljkhmtiisesarveoylsngitrbngiuthtsloubdaecdhfgkijnlmcabfdejghkijndlqoptrswuvzxycabtoslilabadbcgefjhidbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrsyuvbzakcjln'
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 $'ababdccdaabcabcabcdefghijklmnopdefghijklmunopqrstuvbccddabcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabc' $'aabcbdacdcabcabcabfdeighljkomnepdhfgkijulmpnosqrvtucbcadddbcgefihucabkdjtlmshisdieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepennyqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'abcdefghuijklmthisisavewrylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrsabcdefghijklmunopqabcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcrstnuevbctuvwxyzaubc' $'cabfdeughkijtlmshiaiswvelrygonrstgintbusituhosldltialbcabfdeighcjbfdeighljkomnepeoncddedancdeeododcerryclpnosqrcabfdeighljknmuqopcabfdeighljkomnrpqustxvwbyaecdhfgkijnlmzopbbascrutnbevuctxvwayzcub'
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $'XabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddmnopqrmstuvwxabcdefghjijklnopqrstuvwxyzabcyzabcX' $'bXaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbadccndmqopsrmvtuawxdbcgefihjljkpnosqrvtuywxbzazcycabX'
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 $'abcdefghijklmnopqrstuvwxyzbaabcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopabcdefghijklmnopqrstuvwxyzbabcbcdefghijklmnopeencodedanddecodedcoabcdefghuiabcdjklmthisisaverylongstringbutitshoul12341556wxyzabcrreclynopqrstuvwxyzabcyzbabcbc' $'cabfdeighljkomnrpqustxvwbyzbaaecdhfgkijnlmaopdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaddcgefjhimklpnocabfdeighljkomnrpqustxvwbyzcabdbcgefjhimklpnoneedcoaeddndoecddeacodbcgefihucabkdjtlmshiaisrveoylsngitrbngiuthtslou312541w56zxycaberryclpnosqrvtuywxbzazcybbaccb'
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'ababdccdaabaabcdefababccdthisisaverylongostringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrstuvwxyzabccdefghjijklmncopqrstuvwxyzabcbabcdd' $'aabcbdacdaabcabfdeaabcbchdtiisvsayernlosgoitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbadcchdgkijnlmqoptrswuvzxycabecdhfgjjimkloncrpqustxvwayzbbccabdd'
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 $'VPchkSpKkj' $'cVPShkkpKj'
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'abcdefghijklaaabcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnoabcdefghijklmunopqrstuvbcaabxXabcdefghijklmaabcdthisisaverylongstringbllbieencodabcdefghijklmnopqrstuvwxyabcdefghibcrrectly23456789ABCDEFGHIJKLNOPQRSTUVWXYZcdefghijklmnopqrstuvwxyzbcdbcdefghjijklnohpqrstuvwxyzabcmno' $'cabfdeighljkaaadbcgefjhiaklcabfdejghkijolnqhptrswuvzxycabomncabfdeighljknmuqoptrsbuvacaXbxcabfdeighljkamadbcithssieavlrygonrstginlblebicenaoddbcgefjhimklpnosqrvtuywxcabfdeighrbccreytl423756A89DBCGEFJHINKLQOPTRSWUVZXYecdhfgkijnlmqoptrswuvzxydbcdbcgefihjljkhnorpqustxvwayzmbcno'
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $'abcdefghijkabcdefghjdiabcdefghuijkabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZrecabaabcdefghiujklmnopqhrstuvwxyabcdefghjklmnopzbabcbcdefghijklmnopqrabcdefmnopzbabccdefghijklmnopqrstuvwxyzabcpqrstuvbc' $'cabfdeighajkdbcgefdhjbiaecdhfgjuibkaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSWUVZXYcreaabcabfdeighkujnlmqopshrvtuywxcabfdejghmklpnoazbbbcecdhfgkijnlmqopbraecdnfmzopbbadccgefjhimklpnosqrvtuywxbzaqcptrsbuvc'
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'abcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopabcdefghijklmnopqrstuvwxyzbabcbcdefghijklmnopeencodedanddecodawxyabcdefghijklmnopzbazcedcoabcdefghuiabcdjklmthisisaverylongstringbutitshoul12341556wxyzabcrreclynopqrstuvwxyzabcyzbabc' $'cabfdeighljkomnbpaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmaopdbcgefjhimklpnosqrvtuywxazbbbcecdhfgkijnlmeopceneodndaedddcoxawbyaecdhfgkijnlmzopzbadceacodbcgefihucabkdjtlmshiaisrveoylsngitrbngiuthtslou312541w56zxycaberryclpnosqrvtuywxbzazcybbac'
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 $'4%^&*8%*^&yttcccbnj123456kfababccdabcdefghijkabcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecod4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugedcorrectlyababccddcdefghijklmnopzbabclmnvwxyzabccddbabcug' $'^4%8&*^%*t&yctcncb2j1534f6kaabcbcbdaecdhfgkijcabfdeighljkomnrpqustxvwbyaaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoec%d4*^&687ytymlrstlokonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfucedrortecalybbadccddcgefjhimklpnoazblbcvmnywxbzadccadbubcg'
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'abcdefghijklmnopqrstabccdduvwxyabcdefighjklmnoabcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdeqfghjijyklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabcpzbalbc' $'cabfdeighljkomnrpqastcbcuddxvwbyaecdgfikhjnlmboaecdhfgauidbcljkhmtdisaisrveoylsngitrbngiuthtsloutdsaildbcfeqjghyijmklpnosqrvtuywxbzabclbaaecdhfgkijnlmbopecdhfgkijnlmeopyenpnosqrvtuywxbzazcplbabc'
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'abcdefpqrstuvwxyabcdefghibc' $'cabfderpqustxvwbyaecdhfgcib'
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 $'abfcdefghjijklmnopqrababccdababccddstuvwxyzab4%^&*876tyylrmtlskooifnmwdddf%*^^&yttcccbnjukfugc' $'fabecdhfgjjimklpnoaqrbbadccaabcbcsddvtuywxbza^4%8&*t76lyytrmklsioomfndwd%df^*^t&yctcncbkjugfuc'
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 $'abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcadefghjynopqrstuvwxyzabc' $'cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabeadhfgnjyqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 $'abcdefghuiagbcdjklmthisdisaverylongstrinbcdefgihjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabc' $'cabfdeughgiadbcljkhmtdisaisrveoylsngitrcnbfdehgijjimklpnosqrvtuywxbzabclbaaecdhfgkijnlmbopecdhfgkijnlmeopyenpnosqrvtuywxbzac'
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $'thisisaverylongstringbutitshouldstillbeencodedanddelcodedcorrabcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcadefghjijklmnopqrstuvwxyzabclbaabcdefghijklmrreclynopqrstuvwxyzabcopabcdefghuijklmthiabcbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcyzbabcy' $'ithssieavlrygonrstgintbusituhosldltielbceneodndaeddolcddercobraecdhfgauidbcljkhmtiisvsayernlotgsnriugbttioshdulistbladcagefihjljkomnrpqustxvwayzlbcabadbcgefjhimklerryclpnosqrvtuywxbzapcocabfdeughkijtlmahibbcecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzybcazbybc'
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'4%^&*876tyylrmtlskifnmw4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugdddffrrehfyj^%*^&yttcccbnjukfug' $'^4%8&*t76lyytrmklsnif4mw&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfdgdfdferryhf%j^&*^tytcccjbnfukug'
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'thisisaverylongstringbllbieencodedanddecodrrectl' $'ithssieavlrygonrstginlblebiceneodndaedddcoerrlct'
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $'adabcdefghijklmnopqthisisaverylongstringbllbieencodedagabcdefghijklmnopqrstuvwxynddecodabcdefghjijklmnopqrstuvwxhyabcdefghijklmnopqrstuvwxyzzab4%^&*876tyylrmt^%*^&ydttcccbnjukfugcedcorrectlybcSVmyrSpYEnd' $'aaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaedbgaecdhfgkijnlmqoptrswuvnxyedddcocabfdejghkijnlmqoptrswuvyxhcabfdeighljkomnrpqustxvwzyz4ab&%^7*8y6tryl^mt^%*d&ycttbccunjukfegcodcerrlctcybmSVSyrEpYnd'
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 $'abcdefghuijklmthisisaveryloklmnopbcdefghijklmnopeencodedanddecodedcorrabcdefgefghibceclynopqrstuvwxyzabc' $'cabfdeughkijtlmshiaisrveoylmklpnodbcgefjhimklpnoneedcoaeddndoecddercobraecdefghfgciblecoynrpqustxvwayzbc'
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 $'aabcdefghijklmnopqrstuvwxyabcdefghjklmnopzbuabcbcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabc' $'baaecdhfgkijnlmqoptrswuvaxydbcgefkhjnlmzopabubbcecdhfgkijnlmqopbraecdhfgkijnlmqoptrswuvzxyustxvwbyaecdhfgkijnlmzopbbac'
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 $'abcdefababccdthisisavertringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghijklmnopqrmstuvwxabcdefghjdijklnopqrstuthissisaverylongstringbllbieencodedanddecoddcorrectlyvwxyzabcyzabc' $'cabfdeaabcbchdtiisvsaternriugbttioshdulistbllneedcoaeddrncdeeododcerrlctbyacabdcdighljkomnrpqtmswuvbxaecdhfgijdljkpnosqrttushissieavlrygonrstginlblebiceneodndaedddcoodcerrlctwyvzxycabayzbc'
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $'abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdmefghijklmnopaabcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzthisisaverylcongstringbutitshouldstillbeencodedanddelcodedcorrectlystuvwxyabcdefghijklmopzbabcbccabcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijbcdefghijklmnopawxyabcdefghijklmnopzbazbcencodedanddecodedcorreclynopqrstuvwxyz4%^&*8%*^&yttcccbnj123456kfuggdedanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbedmhfgkijnlmaopcabfdeighljkomnrpqcabfdeighljkomnrpqustxvwtyzshiaisrvecylgonrstgintbusituhosldltielbceneodndaeddolcddercocreytlustxvwbyaecdhfgkijolmbpzcabcbccabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdslilabadbcgefjhidbcgefjhimklpnoxawbyaecdhfgkijnlmzopzbaebconcddedancdeeododcerryclpnosqrvtuywx%z4*^&*8%y^&cttbcc1nj423k56gfuegdndaedddcocedrorlecoynrpqustxvwayzbc'
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'abcdefghjiaboacdefijklmnojklmnopqrsbtuvwx%^&*876tyylrmthisisaverylongstringbueencodedanddecodedcorreclyt^%*^&yttcccbnjukfugc' $'cabfdejghbiacoafdekijnlmkojnlmqopbrsvtu%wx*^&687ytymlrithssieavlrygonrstginebuceneodndaedddcocedrorlec^yt^%*t&yctcncbkjugfuc'
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 $'abcdefghijklmnopqrstuvwxyabcdefghijklmnabcdefghjijklnopqrstuvwxyzabcopzbabc' $'cabfdeighljkomnrpqustxvwbyaecdhfgkijnlmcabfdejghkijolnrpqustxvwayzobcbpzcab'
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'abcdefghjdijklnyopqrstuvfwxyzabc' $'cabfdejghjdinklpyosqrvtuxfwayzbc'
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 $'4%^&*8%*^&yttcccbnjxXabcdefghijklmaabcdefababccdthisisaverylongstringbutitshouldstillbeencodedardnddecodedcorrectlabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarabcdefghijklmnopqraabcdefghijklmnobcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabcnddecodedcorrectlyababccddmnopqrmstuvwxabcdefghjijklnopqrstuvwxyzabcyzabcyababccddghijklmnopqrstuvwxyzabcxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ' $'^4%8&*^%*t&yctcncbXjxcabfdeighljkamadbcaefbbadccithssieavlrygonrstgintbusituhosldltielbceneodrdaddncdeeododcerrlctcabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaedbraecdhfgkijnlmqoparadbcgefjhimklbnoecdhfgkijnlmqoptrswuvzxyustxvwbyaecdhfgkijnlmzopbbadcncdeeododcerrlctbyacabdcdomnrpqtmswuvbxaecdhfgjjinklqoptrswuvzxycabayzybcaabcbcgddjhimklpnosqrvtuywxbzaycx1z0423756A89DBCGEFJHIMKLPNOSQRVTUYWXZ'
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 $'abababcdefghijklmnopqrstuvwxyabcdefghijklmnopzbabcabcdefghuijklmthisisaverylongstringbutitshouldstillbaaabcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqrstabccdduvwxyabmcdefighjklmnopzbalbabkcdefghijklabcdefghijkabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbc123456defghijklmnopyeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqcrstabccdduvwxyabcdefighjklmnopzbalbcmnoabcccdd' $'aabbbaecdhfgkijnlmqoptrswuvaxydbcgefjhimklpnoazbabcdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllaaadbcgefjhibkaaabdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdnlmqoptrscabdcdwuvaxycbmfdehigljkomnbpzbalkabecdhfgkijblaecdhfgkijaabbbaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbcabfdeighljkomncpb312645fdeighljkomnepyceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdnlmqopscrbtadccvduywxcabfdehigljkomnbpzbalncmboacccdd'
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'abcdefghuiabcdjklmthisiesaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijkabcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnolmnopbcabcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefghjijyklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabcuvwxyzabc' $'cabfdeughbiajcdmklithesivsayernlotgsnriugbttioshdulistblaecdhfgjjimklpnosqrvtuywxbzabclbaaecdhfgkijcabfdeighljkbaaecdhfgjjinklpohsqrvtuywxbzancmmolpnoabcdbcgefihucabkdjtlmshisdieavlrygonrstgintbusituhosldlticabfdejghyijmklpnosqrvtuywxbzabclbaaecdhfgkijnlmbopecdhfgkijnlmeopyenpnosqrvtuywxbzavcuywxbzac'
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $'adabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmt^%*^&ydttccabcdefababccdthisisaverylongstringbutitshouldstillbeencodqrstuvwxyzabccbnjukfugcedcorrectlybcSVmyrSpYEnd' $'aaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaeddndoecbdaecdhfgjjimklpnosqrvtuhwxayz%b4*^&687ytymlr%t^&*^tydctccabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcosqrvtuywxbzabccunjukfegcodcerrlctcybmSVSyrEpYnd'
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 $'abfcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooiabcdef4%^&*876tyylrmtlskooifnmwddabcdefghijklmnopqrstuvwxyzbabcdffrrehfyj^%*^&yttcccbnjukfugghjijklnopqrstuvwxyzaxbcfnmwddtdf%*^^&yttcccbnjukabcdpqrstuvwxyzabcfugc' $'fabecdhfgjjimklpnosqrvtuywxbza^4%8&*t76lyytrmklsioocabfde^4%8&*t76lyytrmklsioomfndwdcabfdeighljkomnrpqustxvwbyzcabfdferryhf%j^&*^tytcccjbnfukgugihjljkpnosqrvtuywxxzafbcwnmtdd%df^*^t&yctcncbkjucabqdptrswuvzxycabgfuc'
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 $'abcabcdefghijklmnSVmyabcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeencdecodedcorreclynopqrstuvwxyzabcYEn' $'cabcabfdeighljkSmnyVmcabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoneeecddcocedrorlecoynrpqustxvwayzYbcEn'
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 $'abcdefabcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmopzbabchjijklmncopqrstuvwxyzabc' $'cabfdecabfdeighljkomnrpqcabfdeighljkomnrpqustxvwsyzvtuywxcabfdeighljkpmoazbhbcjjimkloncrpqustxvwayzbc'
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'abacbccdababdccdabcdefghjdijklnopqrstuvwxyzeabcd' $'aabccbacdbbacdcbdaecdhfgijdljkpnosqrvtuywxazedbc'
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'abcdefghuijklmthisisaverylongstringbutiabcdefghijkabcdefghijkzabccddbabctshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughkijtlmshiaisrveoylsngitrbngiutcabfdeighajkdbcgefjhiakzcbcbddcabhtsloutdslilabadbcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $'abcdefghabcdefghijkabcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutiytshouldstillbeencodedanabcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcopzbabclmnvwxyzabccddbabcjijklnopqrstuvwxyzabc' $'cabfdeaghdbcgefjhibkaecdhfgkijnlmqoptrswuvaxybbacabtcdshiaisrveoylsngitrbngiutsytuhosldltielbceneodndacabfdeughkijtlmshiaisrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabzopbbamclwnvzxycabdcdbbaicjljkpnosqrvtuywxbzac'
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'abcdefghijklmunopqrstuvbthisisaverylongstringbueababccddencodedanddecodedcorreclycaabcdefghijklmnopqrstuvwxyzbcd' $'cabfdeighljknmuqoptrsbuvithssieavlrygonrstginebuaabcbceddoncddedancdeeododcerryclacadbcgefjhimklpnosqrvtuywxczbd'
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'thisisaverylongstrinababccdabcdefghijkabcdefghijklmnopqrstuvwxyabababccdthiseisaverylongstringbutitshouldstillbijklmnopzbabclmnvwxyzabccddbabcdanddelcod4%^&*876tyylrmtlskooifnmwddabcdefghijklmnopqrstuvwxyzbabcdffrrehfyj^%*^&yttcccbnjukfugrectly' $'ithssieavlrygonrstainbbadcccabfdeighajkdbcgefjhimklpnosqrvtuywxaabbbadccithisevsayernlotgsnriugbttioshdulistbllkijnlmzopbbamclwnvzxycabdcdbbaacddndcel4od&%^7*8y6tryllmtoskfoiwnmadddbcgefjhimklpnosqrvtuywxazbdbcrffhrejfy*^%y^&cttbccunjukfegrlcty'
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 $'hhjghabcdefghjiijklmnopqrstuvwzxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&abcdefghijklmnopjpskabdh' $'jhhaghdbcgefihjkijnlmqoptrswuvyzxbza^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^cabfdeighljkomnppjaskhbd'
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'abcdefghjijklrmtlskooifnmwdddf%*^&yttcccbnjukfugc' $'cabfdejghkijmlrstlokonifdmwfdd^%*t&yctcncbkjugfuc'
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 $'abcdefghijklmnopqababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyababccddrabcdefghijklmnopqrstuvwxyzstutvwxyabcdefghijklmopzbabc' $'cabfdeighljkomnapqbbadccithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortecalybbadccadrdbcgefjhimklpnosqrvtuywxtzsvutywxcabfdeighljkpmoazbbc'
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 $'aabc4%^&*8%*^&y&ttcccbnjabcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddklmopzbabc123456kfugklmnopqrstuvwxyabcdefghjklmnopzbuabcbcdefghijklmnopqrabcdefgpqrstuvwxyzstuvwxyabcdefghijklmnopzbabc' $'baa%c4*^&*8%y^&t&tcccjbncabfdeighljkomnrpqcabfdeighljkomnrpqustxvwsyzvtuywxcabfdeighbjaaabdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdmklzopbba2c1534f6kkugnlmqoptrswuvaxydbcgefkhjnlmzopabubbcecdhfgkijnlmqopbraecdpfgsqrvtuywxtzswuvaxydbcgefjhimklpnoazbbc'
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'abcdefghuijklmthisisaverylongstringbutitsabcdefghijklmnohouldstillbaabdcdefgheijklmnopbcdefghijklmnopeencodedanddecodedcorrecrthiedabcdefhhjghabcdefghjijklmnopqrstuvwzxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcgabcdefghijklmnopqrstuvwxyzicuegtfbawqwemumeuifsunakjqskjpskabdhghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIKLMNOPQRSTUVWXYZopqrstuvwxyzabcandorrectlyababccddlynopqrstuvwxyzabc' $'cabfdeughkijtlmshiaisrveoylsngitrbngiutatsdbcgefjhimklhnoloutdslilabacbdfdeeghkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorrecithaeddbchefghjbhaecdhfgjjimklpnosqrvtuxwzayz%b4*^&687ytymlrstlokonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfuacgdbcgefjhimklpnosqrvtuywxcziguebtfqawmweeumfuinsujakkqssjpbkagdhjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGLIKOMNRPQUSTXVWoYZrpqustxvwayzabconderrlctbyacabdcdnlyqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 $'thisisavlerylongstringbutitdshouldstillbabcdefghijklmnopeencoahbcdefghlrmtlskooifnmwdddf%*^&yttcccbnjukfugcdednanddecodedcorrecly' $'ithssilavyernlotgsnriugbttihdsloutdslilbbaecdhfgkijnlmeopcenhoadbcgefrhllmtoskfoiwnmddd*f%y^&cttbccunjukfdgcneddancdeeododcerrycl'
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 $'abcdefghijklmnopqrstabccdduvwxyabcdefighabcdefghijkabababcdefghadabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodabcdefghjijklmnopqvrstuvwxhyzab4%^&*876tyylrmt^%*^&ydttccabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddghifjklmnopqrstuvwxyzabccbnjukfugcedcorrectlybcSVmyrSpYEndopzbalbcjklmnopSVmyrSpYEnzbalbc' $'cabfdeighljkomnrpqastcbcuddxvwbyaecdgfibhaecdhfgkijaabbbaecdhfgaaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaeddndoecbdaecdhfgjjimklpnorqvustxvwzhy4ab&%^7*8y6tryl^mt^%*d&ycttbcaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbadcchdgjifmklpnosqrvtuywxbzabccunjukfegcodcerrlctcybmSVSyrEpYondbpzbalkcjnlmSopyVmprSnYEazbclb'
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 $'acbcabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&ytqtcccbnjukfugc' $'bacbcaecdhfgjjimklpnosqrvtuhwxayz%b4*^&687ytymlrstlokonifdmwfddrfrfeh^yj^%*t&ycqtbccunjukfgc'
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 $'abcdabcdefghuiabcdjklmthisiesaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijkabcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnolmnopbcabcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefghjijyklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabcuvwxyzabcefghijklmnopqrstuvwxy' $'cabbdaecdhfgauidbcljkhmtiisaesrveoylsngitrbngiuthtsloutdsaildbcgefihjljkomnrpqustxvwayzlbcabadbcgefjhibkaecdhfgkijaladbcgefihjljkhnorpqustxvwayzmbclnoomncpbcabfdeughbiajcdmklithisdvsayernlotgsnriugbttioshdulistblaecdhfgjjilykomnrpqustxvwayzlbcabadbcgefjhimklpnodbcgefjhimklpnoneeoynrpqustxvwayzubcxvwayzebchfgkijnlmqoptrswuvxy'
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 $'abcdefghuiabcdjklmthisilsaverylongstringbutitshouldstilabcadefghjijklmnopqrstuvwxyzabclbaabcdefghijklmrreclynopqrstuvwxyzabc' $'cabfdeughbiajcdmklithlsivsayernlotgsnriugbttioshdulistbladcagefihjljkomnrpqustxvwayzlbcabadbcgefjhimklerryclpnosqrvtuywxbzac'
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 $'abcdefghjijkabcdefghijklmnopqrabcdefghijklmbnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopabcdefghijklmnopqrstuvwxyzbabcbcdefghijklmnopeencodedanddecodawxyabcdefghijklmnopzbazcedcoabcdefghuiabcdjklmthisisaverylongstringbutitshoul12341556wxyzabcrreclynopqrstuvwxyzabcyzbabcabclnonpqrstuvwxyzabc' $'cabfdejghkijcabfdeighljkomnrpqcabfdeighljknmbqoptrswuvzxyustxvwbyaecdhfgkijnlmzopbbaecdhfgkijnlmaopdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaddcgefjhimklpnocabfdeighljkomnrpqustxvwbyzcabdbcgefjhimklpnoneedcoaeddndoecwdaaxydbcgefjhimklpnoazbezcodccabfdeughbiajcdmklithssieavlrygonrstgintbusituho2l1134655ywxbzarcrlecoynrpqustxvwayzybcazbabclbcnnorpqustxvwayzbc'
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 $'thiedandabcdefghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttncccbnjukfugcdecodedcorrectly' $'ithaedanddbcgefihjljkomnrpqustxvwzhy4ab&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%y^&nttcccjbnfukcugcdeeododcerrlcty'
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 $'abcdefghijkabababcdefghuijklmthisadabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodedcorrectlybSVmyrpYEncSVmyrSpYEndnopbcdefghijklmmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqrstabccdduvwxyabcdefighjklmnopzbal123414556' $'cabfdeighajkbbacabfdeughkijtlmshiaaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaeddndoecddercocreytlVbSrmyEpYSncyVmprSnYEodncpbfdeighljknmmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdnlmqoptrscabdcdwuvaxydbciefjghmklpnoazb2l11345456'
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 $'abcdefghijklmualmnonopqrstnuvbc' $'cabfdeighljkamunlmoonrpqnstbuvc'
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 $'aabcdefababccdthisisaverylolngstringbutitshouldstillbabccddghijklm123456nopqrstuvwxyzabc' $'baaecdbfacabtcdshiaisrveoylglnrstgintbusituhosldltialbcbcgddjhimkl312645pnosqrvtuywxbzac'
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 $'abcdefghijklmnopqrstuvwxyababcdefghuiabcdjklmthisdisaverylongstringabcdefghuijklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccdefghibc' $'cabfdeighljkomnrpqustxvwbyacabfdeughbiajcdmklithisdvsayernlotgsnribgaecdhfgjuimklithssieavlrygonrstgintbusituhosldlticabfdejghkijnlmqoptrswuvzxycabalbcabfdeighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuywxbzacccfdeighbc'
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 $'abcdefghijklmnopqrstabccdduvwxyabcabababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopzbalbc' $'cabfdeighljkomnrpqastcbcuddxvwbyabcaaabdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcbcdcdnlmzoplbabc'
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 $'tarbAuy' $'rtaubAy'
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 $'abcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnoabcdefghijklmunopqrstuvbcaabxXabcdefghijklmaabcdthisisaverylongstriIngbllbieencodabcdefghijklmnopqrstuvwxyabcdefghibcrrectly23456789ABCDEFGHIJKLNOPQRSTUVWXYZcdefghijklmnopqrstuvwxyzbcd' $'cabfdeighljkbaaecdhfgjjinklpohsqrvtuywxbzancmboaecdhfgkijulmpnosqrvtuabcxabbXaecdhfgkijalmcabhdtiisvsayernlotgsIribngblleieoncbdaecdhfgkijnlmqoptrswuvaxydbcgefbhircrtec2ly534867B9AECDHFGKIJOLNRPQUSTXVWcYZfdeighljkomnrpqustxvwbyzcd'
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 $'abcdefghijklmnopqrstuvwxyababcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefgihjijklmnopqrstuvwxyzabclbaabcdefghijklmadabcdefghijklmnopqthisisaverylongstringbllbieencodedanddecodedcorrectlybSVmyrpYEncSVmyrSpYEndnopbcdefghijklmnopeenynopqrstuvwxyzabccdefghibc' $'cabfdeighljkomnrpqustxvwbyacabfdeughbiajcdmklithisdvsayernlotgsnriugbttioshdulistblaecdifgihjljkomnrpqustxvwayzlbcabadbcgefjhimklaaddbcgefjhimklpnohqtiisvsayernlotgsnrilgbilbneedcoaeddndoecddercocreytlVbSrmyEpYSncyVmprSnYEodncpbfdeighljkomnepennyqoptrswuvzxycabecdhfgcib'
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 $'abcdefghuijklmthisisaveryylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopfeencodedanddecodedcorreclynopqrstuvtwxyzabc' $'cabfdeughkijtlmshiaisrvelyygonrstgintbusituhosldltialbdabecdhfgkijnlmbopecdhfgkijnlmfopneedcoaeddndoecddercocrenlyqoptrstuvywxbzac'
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 $'abcdefghuiabcdjklmthisisaverylongstringbutitshouldstilabcdefghjijnklmnoplmnopbcdefghijklmnopeenynopqrstuvwxyzabc' $'cabfdeughbiajcdmklithssieavlrygonrstgintbusituhosldlticabfdejghnijmklpnonlmbopecdhfgkijnlmeopyenpnosqrvtuywxbzac'
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 $'abcdabcdefghuiabcdjklmthisiesaverylongstringbutitshouldstilabawxyabcdefghijklmnopzbazccdefghjijklmnopqrstuvwxyzabclbaabcdefghijkabcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnolmnopbcabcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefghjijyklmnopqrstuvwxyzaabcdefghijklmnopabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopabcdefghijklmnopqrstuvwxyzbabcbcdefghijklmnopeencodedanddecodedcoabcdefghuiabcdjklmthisisaverylongstringbutitshoul12341556wxyzabcrreclynopqrstuvwxyzabcyzbabcbclbaabcdefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabcuvwxyzabcefghijklmnopqrstuvwxy' $'cabbdaecdhfgauidbcljkhmtiisaesrveoylsngitrbngiuthtsloutdsailwbaaxydbcgefjhimklpnoazbczcfdejghkijnlmqoptrswuvzxycabalbcabfdeighajkdbcgefjhiaklcabfdejghkijolnqhptrswuvzxycabomnnlmbopbcaecdhfgauidbcljkhmtdisaisrveoylsngitrbngiuthtsloutdsaildbcgefihjkjynlmqoptrswuvzxybaaecdhfgkijnlmaopdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaddcgefjhimklpnocabfdeighljkomnrpqustxvwbyzcabdbcgefjhimklpnoneedcoaeddndoecddeacodbcgefihucabkdjtlmshiaisrveoylsngitrbngiuthtslou312541w56zxycaberryclpnosqrvtuywxbzazcybbaccbalbcabfdeighljkomncpbfdeighljkomnepennyqoptrswuvzxycabwuvzxycabgefjhimklpnosqrvtuywx'
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 $'abababcdefghuijklmthisisaverylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxhhjghabcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcgabcdefghijklmnopqrstuvwxyzicuegtfbawqwemumeuifsunakjqskjpskabdhyzabcccdd' $'aabbbaecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbcabfdeighljkomncpbfdeighljkomnepeoncddedancdeeododcerryclpnosqrvtuhwxghjbhaecdhfgjjimklpnosqrvtuywxbza^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytcccjbnfukcugbgaecdhfgkijnlmqoptrswuvzxyuictegafbwwquemumesifaunqkjjskkpsdabzhycabdccd'
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 $'4%^&*8%*^&yttcccbnjxXabcdefghijklmaabcdefababccdthisisaverylongstringbutitshouldstillbeencodedardnddecodedcorrectlabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarabcdefghijklmnopqraabcdefghijklmnobcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabcnddecodedcorrectlyababccddmnopqrmstuvwxabcdefghjiivGgxjklnopqrstuvwxyzabcyzabcyababccddghijklmnopqrstuvwxyzabcxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ' $'^4%8&*^%*t&yctcncbXjxcabfdeighljkamadbcaefbbadccithssieavlrygonrstgintbusituhosldltielbceneodrdaddncdeeododcerrlctcabfdeaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaedbraecdhfgkijnlmqoparadbcgefjhimklbnoecdhfgkijnlmqoptrswuvzxyustxvwbyaecdhfgkijnlmzopbbadcncdeeododcerrlctbyacabdcdomnrpqtmswuvbxaecdhfgijigvGkxjolnrpqustxvwayzybcbzaacybbadcchdgkijnlmqoptrswuvzxycabzxy201534867B9AECDHFGKIJNLMQOPTRSWUVZXY'
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 $'abcdefghuijklmthisisaverylongstringbutitshouabcdefghjdijklnopqrstuvwxyzabclghijbcdefghijklmn' $'cabfdeughkijtlmshiaisrveoylsngitrbngiuthtsaoudbcgefdhjkijolnrpqustxvwayzlbcighcjbfdeighljkmn'
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 $'abcdefghijkabcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutiytshouldstillbeencodedanabcdefghuijklmthisisaverylongstringbutitshouldstilabcderfghjijklmnopqrstuvwxyzabclbaabcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcopzbabclmnvwxyzabccddbabc' $'cabfdeighajkdbcgefjhimklpnosqrvtuywxaabbbadccithssieavlrygonrstgintbutiyoshdulistbllneedcoaedbnaecdhfgjuimklithssieavlrygonrstgintbusituhosldlticabrdehfgjjimklpnosqrvtuywxbzabclbaaecdhfgkijnlmbopecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzobcbpzcabnlmxvwayzcbcbddcab'
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 $'abcdefghijklaaabcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnoabcdefghijklmunopqrstuvbcaabxXabcdefghijklmaabcdthWXYZcdefghijklmnopqrstuvwxyzbcdbcdefghjijklnohpqrstuvwxyzabcmno' $'cabfdeighljkaaadbcgefjhiaklcabfdejghkijolnqhptrswuvzxycabomncabfdeighljknmuqoptrsbuvacaXbxcabfdeighljkamadbcWthZXYecdhfgkijnlmqoptrswuvzxydbcdbcgefihjljkhnorpqustxvwayzmbcno'
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 $'abcdefghuiabcdjklmthisiesaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghijkabcdefghijklaabcdefghjijklnohpqrstuvwxyzabcmnolmnopbcabcdefghuiabcdjklmthisdisaverylongstringbutitshouldstilabcdefghjijyklmnopqrstuvwxyzabclbaabgcdahbcdefghlrmtlskooifnmbwdddf%*^&ytabcdefghijklmnopmqrstctcccbnjukfugcefghijklmnopbcdefghijklmnopeenynopqrstuvwxyzabcuvwxyzabc' $'cabfdeughbiajcdmklithesivsayernlotgsnriugbttioshdulistblaecdhfgjjimklpnosqrvtuywxbzabclbaaecdhfgkijcabfdeighljkbaaecdhfgjjinklpohsqrvtuywxbzancmmolpnoabcdbcgefihucabkdjtlmshisdieavlrygonrstgintbusituhosldlticabfdejghyijmklpnosqrvtuywxbzabclbaadgcbahecdhfgmlrstlokonifwmbddd*f%y^&btaecdhfgkijnlmmopsqrttccccjbnfukcuggefjhimklpnodbcgefjhimklpnoneeoynrpqustxvwayzubcxvwayzbc'
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 $'abcdefghuiabcdjklmthisisaverylongstringbutitshoculdstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghimnopbcdmefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughbiajcdmklithssieavlrygonrstgintbusitchodulistblaecdhfgjjimklpnosqrvtuywxbzabclbaaecdhfgnimbopmcdgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 $'abcdefghijklmunopqrgsabcdefghuijklmthisisaverylongstringbutitshouabcdefghjdiabcdeefghijklmnopqrstabccdduvwxyabcdefghjklmnopzbalbcjklnopqrstuvwxvyzabcldstillbaabcdefghijbcdefghijklmntnuvbc' $'cabfdeighljknmuqopsrgcabfdeughkijtlmshiaisrveoylsngitrbngiuthtsaoudbcgefdhjbiaecdgefjhimklpnosqrbtadccvduywxcabfdejghmklpnoazbclbljkpnosqrvtuvwxayzlbctdslilabadbcgefjhidbcgefjhimklnntbuvc'
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 $'abcdefghijklmnopqrstuvwxyabcdefghijklmnabcdefghjijklnopqrstuvwxyzabcopzjbabc' $'cabfdeighljkomnrpqustxvwbyaecdhfgkijnlmcabfdejghkijolnrpqustxvwayzobcjpzbbac'
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 $'aabcdefabab4%^&*8%*^&yttcccbnj123456kfababccdabcdefghijkabcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecod4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugedcorrectlyababccddcdefghijklmnopzbabclmnvwxyzabccddbabcugccdthisisaverylolngstringbutitshouldstillbabccddghijklm123456nopqrstuvwxyzabc' $'baaecdbfa4ab&%^%*8&*^tytcccjbn312645akfbbadcccabfdeighajkdbcgefjhimklpnosqrvtuywxaabbbadccithssieavlrygonrstgintbusituhosldltielbceneodndaedddco^4%8&*t76lyytrmklsioomfndwdfdferryhf%j^&*^tytcccjbnfukeugodcerrlctbyacabdcdecdhfgkijnlmzopbbamclwnvzxycabdcdbbagcudccithssieavlrynoltgsnriugbttioshdulistbllcabdcdighljk2m1534o6nrpqustxvwayzbc'
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 $'abfcdefghjijklmnopqrstuvwxyzab4%^&*876tyylrmtlskooifnmwddtdf%*^^&yttcccbnjbukabcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcfugc' $'fabecdhfgjjimklpnosqrvtuywxbza^4%8&*t76lyytrmklsioomfndwdftd^%*y^&cttbccbnjaukdbcgefihuljkhmtiisvsayernlotgsnriugbttioshdulistbllbaaddcgefjhimklpnodbcgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycabgfuc'
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 $'abcdryylongstringbutitshouldstillbaabdcdefghijklmnopbcdefghijklmnopfeencoalmnodedanddecolynopqrstuvtwxyzabc' $'cabydroylsngitrbngiuthtsloutdslilabacbdfdeighljkomncpbfdeighljkomnepfcenloaomnddedancdeyolpnosqrvtuxtwayzbc'
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 $'abcdefghjijklmnopqrstuvwxhyzghijklaabcdefghjijklnohpqrsmtuvwgxyzabcmnowdddffrrehfyj^%*^adabcdefghijklmabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZqrstuvwxyzbcSVmyrSpYEnd&yttcccbnjukfugc' $'cabfdejghkijnlmqoptrswuvyxhhzgkijaladbcgefihjljkhnorpqtsmwuvygxbzancmdowfddrfrfeh^yj^%*aaddbcgefjhimklcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTXVWqYZtrswuvzxySbcyVmprSnYEyd&cttbccunjukfgc'
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 $'abcdefghijklaabcdefabcdefnghjijklmnopqrstuvwxhyzab4%^&*876tyylrmtlskooifnmwdddffrrehfyj^%*gcghjijklnohpqrsmtuvwxyzabcmno' $'cabfdeighljkbaaecdbfaecdgfnihjljkomnrpqustxvwzhy4ab&%^7*8y6tryllmtoskfoiwnmdddrffhrejfy*^%ggcihjljkhnorpqtsmwuvzxycabomn'
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 $'abcdefghijklmnthisisaverylongstringbutitshouldstillbeencodedanddelcodedcorrectlybcdefghuijklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopabcdefghijklmnopqrstuvwxyzbabcbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabcyzbabc' $'cabfdeighljktmnshiaisrveoylsngitrbngiuthtsloutdslilebeoncddedanldedcocedrortecblyecdhfgjuimklithssieavlrygonrstgintbusituhosldltialbdabecdhfgkijnlmaopdbcgefjhimklpnosqrvtuywxazbbbcecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzybcazbbc'
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 $'4%^&*876tyylrmtlskifnmwdabcccddffrrehfyj^%*^xXabcdefghijklmaabcdthisisaverylongstringbllbieencodedanddecodedcorrectly23456789ABCDEFGHIJKLNOPQRSTUVWXYZ&Vyttcccbnjukkfug' $'^4%8&*t76lyytrmklsnifdmwcabdccfdferryhf%j^x*^bXaecdhfgkijalmcabhdtiisvsayernlotgsnrilgbilbneedcoaeddndoecddercocreytl423756A89DBCGEFJHINKLQOPTRSWUVZXYy&Vcttbccunjfkkug'
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 $'abcdefghjijkabcdefghijklmnopqrabcdefghijklmbnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabcdefghijklmnopabcdefghuijahbcdefghlrmtlskooifnmbwdddf%*^&ytabcdefghijklmnopmqrstctcccbnjukfugcklmthisisaverylongstringbutitshouldstillbaabdcdefghijklmnopabcdefghijklmnopqrstuvwxyzbabcbcdefghijklmnopeencodedanddecodawxyabcdefghijklmnopzbazcedcoabcdefghuiabcdjklmthisisaverylongstringbutitshoul12341556wxyzabcrreclynopqrstuvwxyzabcyzbabcabclnonpqrstuvwxyzabc' $'cabfdejghkijcabfdeighljkomnrpqcabfdeighljknmbqoptrswuvzxyustxvwbyaecdhfgkijnlmzopbbaecdhfgkijnlmaopdbcgefihuhjadbcgefrhllmtoskfoibnmdwd%df&*^aytdbcgefjhimklpnormqcstctcncbkjugfulckhmtiisvsayernlotgsnriugbttioshdulistbllbaaddcgefjhimklpnocabfdeighljkomnrpqustxvwbyzcabdbcgefjhimklpnoneedcoaeddndoecwdaaxydbcgefjhimklpnoazbezcodccabfdeughbiajcdmklithssieavlrygonrstgintbusituho2l1134655ywxbzarcrlecoynrpqustxvwayzybcazbabclbcnnorpqustxvwayzbc'
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 $'abcdefghuiatbcdjklmthisisaverylongstringbutitshouldstilabcdefghjijklmnopqrstuvwxyzabclbaabcdefghimnopbcdmefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzabc' $'cabfdeughtiadbcljkhmtiisvsayernlotgsnriugbttioshdulistblaecdhfgjjimklpnosqrvtuywxbzabclbaaecdhfgnimbopmcdgefjhimklpnoneedcoaeddndoecddercocrenlyqoptrswuvzxycab'
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 $'abcabcdefghuijklmthisisavewrylongstringbwutitshouldstillbaabcdefghijbcdefghijklmnopeencodedanddecodedcorreclynopqrstuvwxyzaubcdefghjijklmncopqrstquvwxyzabc' $'cabcabfdeughkijtlmshiaiswvelrygonrstginubwttioshdulistbllbaaecdhfgbijecdhfgkijnlmeopceneodndaedddcocedrorlecoynrpqustxvwayzcubfdejghkijnlmpcosqrutqxvwayzbc'
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 $'abcdefghijkabababcdefghuijklmthisisavnerylongstringbutitshouldstillbaabcdefghijklmnopbcdefghijklabcdefghjijklmnopqrstuvwxhyzghijklaabcdefghjijklnohpqrsmtuvwgxyzabcmnowdddffrrehfyj^%*^adabcdefghijklmabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZqrstuvwxyzbcSVmyrSpYEnd&yttcccbnjukfugcmmnopeencodedanddecodedcorreclynopqrstuvwxyzabcccddlmnopqrstabccdduvwxyabcdefighjklmnopzbal123414556' $'cabfdeighajkbbacabfdeughkijtlmshiaisevnlrygonrstgintbusituhosldltialbcabfdeighljkomncpbfdeighljkcabfdejghkijnlmqoptrswuvyxhhzgkijaladbcgefihjljkhnorpqtsmwuvygxbzancmdowfddrfrfeh^yj^%*aaddbcgefjhimklcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTXVWqYZtrswuvzxySbcyVmprSnYEyd&cttbccunjukfmgcomnepeoncddedancdeeododcerryclpnosqrvtuywxbzaccclddomnrpqastcbcuddxvwbyaecdgfikhjnlmzoplba312441655'
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 $'abcdefghjijklmnopqrstuvwxhyzab4%^&**876tyj^%*^&ytqtcccbnjukfugc' $'cabfdejghkijnlmqoptrswuvyxhbza^4%*&*687jty*^%y^&ttqcccjbnfukcug'
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 $'abcdefghijkabcdefghjdiabcdefghuijklmthisisaeverylongstringbutitshouldabcdefghijklmnostillbaabcdefghijbcdefghijklmnopeencoababdccdaabcdefghjijklmnbcopqrstuvwxyzabcdbabcddqrstuvbc' $'cabfdeighajkdbcgefdhjbiaecdhfgjuimklithssivaeyernlotgsnriugbttioshdulcabfdeighljkomnistbllbaaecdhfgbijecdhfgkijnlmeopcenboadabdccbaaecdhfgjjimklcnbqoptrswuvzxycabadbdbcrdqustcvb'
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 $'aabcdabcdefghijpklmnopqrstuvwxyabcdefghijklmnopzbabcefahbcdefghlrmtlskooifnmwdddf%*^&yttcccbnjukfugcghijklmnopqrstuvwxyabcdefghjklmnopzbabcbcdefghijklmnopqrabcdefghijklmnopqrstuvwxyzstuvwxyabcdefghijklmnopzbabc' $'baaacddbcgefjhilpkomnrpqustxvwbyaecdhfgkijnlmzopbbafcebahecdhfgmlrstlokonifdmwfdd^%*t&yctcncbkjugfuhcgkijnlmqoptrswuvaxydbcgefkhjnlmzopbbaccbfdeighljkomnrpqcabfdeighljkomnrpqustxvwsyzvtuywxcabfdeighljkomnbpzcab'
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 $'abcdefghijklmnopqrstuvwxyabababccdthisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyabaabcdefghijkabcddefghjdiabcdefghuijkabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWSVmyrrpYEnXYZreclynopqrstuvyzabYcjklnlmunopqrstuvbcijklmnopzbabc' $'cabfdeighljkomnrpqustxvwbyaaabcbchdtiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytlaabcabfdeighajkdbcfdejghadidbcgefihuajkdbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUVWSrmyYrpXEnrYZlecoynrpqustzvyYabkcjllnnmuqoptrsbuvjcimklpnoazbbc'
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 $'thisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlyabcdefghijklmnopqrstabccdduvwxyabcdefghjklmnopzbalbc' $'ithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortecalydbcgefjhimklpnosqrbtadccvduywxcabfdejghmklpnoazbclb'
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 $'XabcdefababccdthisisaverylongstringbutitshouldstillbeencodedarnddecodedcorrectlyababccddmnxopqrmstuvwxabcdefghjiuvwxyzabcyzabcX' $'bXaecdbfacabtcdshiaisrveoylsngitrbngiuthtsloutdslilebeoncddenaredddcocedrortecalybbadccndmpxomqrustxvwcabfdejghviuywxbzazcycabX'
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 $'abcdefhhjghabcdefghjijklmnopqrstuvwzxyzab4%^&*8uabcdefghjijklnonpqrstuvwxjyzabc76tyylrmtlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcgabcdefghijklmnopqrstuvwxyzicuegtfbawqwemumeuifsunakjqskjpskabdhghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIKLMNOPQRSTUVWXYZopqrstuvwxyzabc' $'cabfdejhhaghdbcgefihjljkomnrpqustzvwzxy4ab&%^u*8cabfdejghkijolnqnptrswuvyxjbza6c7ytymlrstlokonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfuacgdbcgefjhimklpnosqrvtuywxcziguebtfqawmweeumfuinsujakkqssjpbkagdhjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGLIKOMNRPQUSTXVWoYZrpqustxvwayzbc'
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 $'abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZ' $'cabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTVZ'
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 $'4%^&*876tylrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfug' $'^4%8&*t76rylsmlokyfoiwnmdddrffhrejfy*^%y^&cttbccunjukfg'
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 $'hjghgicuegtfbawqwemumeuifsunaikjqskjpskabdh' $'ghjihgecufgtwbaeqwmmuieuufsinaqkjjskkpsdabh'
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 $'abcdefghijklmnoabcd' $'cabfdeighljkomncabd'
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 $'4%^&*876tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfug' $'^4%8&*t76fyllrmyskioomfndwdfdferryhf%j^&*^tytcccjbnfukug'
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 $'abcdefghijklmgnopqrstuvwxyz' $'cabfdeighljknmgqoptrswuvzxy'
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 $'habcdefghijklmgnopqrstuvwxyzbawqwemumeuifsunaikjqskjpskabdh' $'bhaecdhfgkijglmpnosqrvtuywxazbwwquemumesifaunjikkqssjpbkadh'
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 $'ad' $'ad'
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 $'abcdefghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcd' $'cabfdeighljkamndbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUaZodbc'
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 $'abLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZ' $'Labecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUV'
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 $'121234563456' $'112423356645'
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 $'abbcd' $'babcd'
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 $'adabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZklmnoabcd' $'aaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTkVZnlmboacd'
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 $'abccd' $'cabcd'
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 $'athisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd' $'hatiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbc'
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 $'athisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd' $'hatiisvsayernlotgscabidrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabd'
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 $'habcdefghijklmgnopqrstuvwxyzbsawqwemumeuifsunaikjqskjpskabdh' $'bhaecdhfgkijglmpnosqrvtuywxszbqawmweeumfuinsukaisjqpkjaskhbd'
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 $'abcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcd' $'cabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZcabd'
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 $'abcdefghijkabccdpqrstuvwxyz' $'cabfdeighajkcbcqdptrswuvzxy'
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 $'thisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectly' $'ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldltielbceneodndaedddcocedrortecly'
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 $'adabcdefghijabcdefghijklmnopqrstuvwxyz01OPQRSTUVZklmnoabcd' $'aaddbcgefjhicabfdeighljkomnrpqustxvw0yzP1OSQRVTUlZkomncabd'
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 $'adabcdefghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcd' $'aaddbcgefjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVboacd'
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 $'abLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNQOPQRSTUVZ' $'Labecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMPQOSQRVTUZ'
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 $'abcdefghijklmnopqrstuvwxyzs0123456789ABCDEFGHIJKLMNOPQRSTUVZ' $'cabfdeighljkomnrpqustxvwsyz201534867B9AECDHFGKIJNLMQOPTRSZUV'
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 $'addhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdh' $'dadghjihgecufgtwbaeqwmmuieuufsinaqkjjskkpsdabh'
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 $'habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh' $'bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgtwbaeqwmmuieuufsinaqkjjskkpsdabwhaeqwmmuieuufsinaqkjjskkpsdabh'
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 $'acbcd' $'baccd'
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 $'1211234563456' $'1123126455346'
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 $'habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh' $'bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgtwbaaqwdbcaefdbcighljkamndbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUaZodbcuemumesifaunjikkqssjpbkaadhwwquemumesifaunjikkqssjpbkadh'
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 $'abcdefabcdghijklmnabcdefghijklmnop7qrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcd' $'cabfdecabhdgkijnlmcabfdeighljkomnqp7trswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVboacd'
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 $'abLcdefghijklmnopqrstuvwxyz0123456789ABvCDEFGHIJKLMNOPQRSTUVZ' $'Labecdhfgkijnlmqoptrswuvzxy201534867B9ADvCGEFJHIMKLPNOSQRVTUZ'
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 $'1212314563456' $'1121236455346'
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 $'abLcdefghijklmnopqrstuvwxyz012b3456789ABCDEFGHIJKLMNOPQRSTUVZ' $'Labecdhfgkijnlmqoptrswuvzxy2014b3756A89DBCGEFJHIMKLPNOSQRVTUZ'
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 $'abcbcd' $'cabdbc'
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 $'4%^&r*876tylrmlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfug' $'^4%*&r687ltylrmoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfg'
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 $'abcdefghijklmnopqrstabcdefghijklmgnopqrstuvwxyzZ' $'cabfdeighljkomnrpqastdbcgefjhimklognrpqustxvwZyz'
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 $'abLcdefghijklmnopqrstuvwxabcdefghijklmnoyz0123456789ABCDEFGHIJKLMNOPQRSTUVZ' $'Labecdhfgkijnlmqoptrswuvbxaecdhfgkijnlmzoy201534867B9AECDHFGKIJNLMQOPTRSZUV'
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 $'athisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd' $'hatiisvsayernlotgscabddrgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboacd'
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 $'13233456' $'21343356'
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 $'athisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghiathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd' $'hatiisvsayernlotgscabidrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighhatiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcljkomncabbd'
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 $'acbcdhabcdefghijklmgnopqrstuvwxyzbathisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdsaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh' $'bachcdcabfdeighljknmgqoptrswuvzxytbashiaisrveoylsngbtarcdgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboascddadghjihgecufgtwbaeqwmmuieuufsinaqkjjskkpsdabwhaeqwmmuieuufsinaqkjjskkpsdabh'
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 $'adabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcd' $'aaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645978CABFDEaGHithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboaIcdLJKOMNRPQUSTkVZnlmboacd'
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 $'abcdefghijklmnopqrstuvwxyzs0123456789ABCDEUVZ' $'cabfdeighljkomnrpqustxvwsyz201534867B9AECDZUV'
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 $'abcdefghijklmn123456o' $'cabfdeighljk1mn423o56'
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 $'abcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZcoabcd' $'cabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTcVZboacd'
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 $'abLcdefghijklmnopqrstuvwxabcdefghijklmnoyz0123abcdefghijklmnopqrstabcdefghijklmgnopqrstuvwxyzZ456789ABCDEFGHIJKLMNOPQRSTUV' $'Labecdhfgkijnlmqoptrswuvbxaecdhfgkijnlmzoy201b3aecdhfgkijnlmqoptrscabfdeighljknmgqoptrswuvzxy5Z4867B9AECDHFGKIJNLMQOPTRSUV'
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 $'abcdefghijklmnopqrstuvwxyabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcd' $'cabfdeighljkomnrpqustxvwbyaecdbfagcdjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVboacd'
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 $'abLcd3efghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZ' $'Lab3cdgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUZ'
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 $'abLcdefghijklmnopqrsz0123abcdefghijklmnopqrstabcdefghijklmgnopqrstuvwxyzZ456789ABCDEFGHIJKLMNOPQRSTUV' $'Labecdhfgkijnlmqopzrs201b3aecdhfgkijnlmqoptrscabfdeighljknmgqoptrswuvzxy5Z4867B9AECDHFGKIJNLMQOPTRSUV'
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 $'abcabcdefghijklmgnopqrstuvwxyzbcd' $'cabcabfdeighljknmgqoptrswuvzxydbc'
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 $'athisisaverylongstabcdringbutitshouldstillbeencodedecodedcorrectlybcdefghijklmnohabcd' $'hatiisvsayernlotgscabidrbngiuthtsloutdslilebeoncddeoecddercocreytldbcgefjhimklhnocabd'
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 $'dabccd' $'bdadcc'
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 $'thisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectlyabcdefabcdghijklmnabcdefghijklmnop7qrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcd' $'ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldltielbceneodndaedddcocedrortecalydbcaefdbcighljkamndbcgefjhimklpnor7qustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZcabd'
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 $'adabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZklmnoabcd' $'aaddbcgefjhicabfdeighljknkmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVmklanodbc'
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 $'addhjghgicuegtfbawqwemumeuifsunaikjqskjpskabedh' $'dadghjihgecufgtwbaeqwmmuieuufsinaqkjjskkpseabdh'
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 $'1234656' $'3125466'
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 $'1212313456' $'1121235346'
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 $'abbacbcdcd' $'babbacccdd'
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 $'hjgathisisaverylongstabcdringbutitshouldstillbeencodedecodedcorrectlybcdefghijklmnohabcdhgicuegtfbawqwemumeuifsunaikjqskjpskabdh' $'ghjhatiisvsayernlotgscabidrbngiuthtsloutdslilebeoncddeoecddercocreytldbcgefjhimklhnocabgdhuictegafbwwquemumesifaunjikkqssjpbkadh'
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 $'abcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz012m3456789ABCDEFGHIJKLMNOPQRSTUVZoabcd' $'cabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yzm12534867B9AECDHFGKIJNLMQOPTRSZUVboacd'
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 $'4%^&u*876t*ylfrmlskyooifnmwdadabcdefghijabcdefghijklmnopqrstuvwxyz01OPQRSTUVZklmnoabcdcbnjukfug' $'^4%*&u687yt*rlfsmlokyfoiwnmddacabfdeighbjaecdhfgkijnlmqoptrswuvzxyO01RPQUSTkVZnlmboaccdjbnfukug'
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 $'abLcdefghijklmnopqrstuvwxyz01abcdefghijklmn123456o23456789ABCDEFGHIJKLMNOPQRSTUVZ' $'Labecdhfgkijnlmqoptrswuvzxya01dbcgefjhimkl2n153426o534867B9AECDHFGKIJNLMQOPTRSZUV'
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 $'addhjghgicuegtfbawqwemumeuinaikjqskjpskabedh' $'dadghjihgecufgtwbaeqwmmuieuinaqkjjskkpseabdh'
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 $'abcdefghijklmn12athisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghiathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd6o' $'cabfdeighljk1mnt2ashiaisrveoylsngbtarcdgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgtiashiaisrveoylsngitrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabkdjnlmboadcb6o'
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 $'thisisaverylongstringbutitshabcdefghijkababbacbcdcdccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectly' $'ithssieavlrygonrstgintbusitbhaecdhfgkijaababbccbddcdccrpqustxvwoyzdulistbllneedcoaeddndoecddercocreytl'
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 $'habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwemumeuifsunaiskjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh' $'bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgtwbaeqwmmuieuufsinajskkqssjpbkaadhwwquemumesifaunjikkqssjpbkadh'
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 $'4%^&*876tylfrmlskyooifnmwdddffrrehfy^j^%*^&yttcccbnjukfug' $'^4%8&*t76fyllrmyskioomfndwdfdferryhf^^j^%*t&yctcncbkjugfu'
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 $'abbbcd' $'babdbc'
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 $'51212313456' $'25131241356'
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 $'addhjghgicuegtfbawqwemumeuinaikjqskjpaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdhskabedh' $'dadghjihgecufgtwbaeqwmmuieuinaqkjjskdpajdhgghuictegafbwwquemumesifaunjikkqssjpbkasdhbkahed'
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 $'abcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZodabcd' $'cabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZbdacd'
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 $'abcdefg23456o' $'cabfde3g2645o'
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 $'abcbdefghbijklmnop' $'cabebdhfgjbimklpno'
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 $'51habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwemumeuifsunaiskjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh212313456' $'h51cabfdeighljknmgqoptrswuvzxyabshddhjgcgiguebtfqawmweeumfuinsusaiqkjjskkpsdabwhaeqwmmuieuufsinaqkjjskkpsdab1h21235346'
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 $'4%^&*876ehfyj^%*^&yttcccbnjukfug' $'^4%8&*e76yhf%j^&*^tytcccjbnfukug'
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 $'athisisaverylongstabcdringbutitshouldstillbeencodedanddecodeditshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd' $'hatiisvsayernlotgscabidrbngiuthtsloutdslilebeoncddedancdeeodtdioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcljkomncabbd'
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 $'abcdefabcdghijklmnabcdefBghijklmnopqrstuvwxyz012m3456789ABCDEFGHIJKLMNOPQRSTUVZoabcd' $'cabfdecabhdgkijnlmcabfdehBgkijnlmqoptrswuvzxy2014m3756A89DBCGEFJHIMKLPNOSQRVTUaZodbc'
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 $'4%^&&*876tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfug' $'^4%*&&687ltymfrklsoyonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfu'
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 $'4%^&&*876tylfrmlskyooifnmwddodffrrehfyj^%*^&yttcccbnjukfug' $'^4%*&&687ltymfrklsoyonifdmwddorffhrejfy*^%y^&cttbccunjukfg'
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 $'abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZHrpX' $'cabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTXVWHYZXrp'
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 $'abcdefghadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZklmnoabcdijklmn123456o' $'cabfdeaghbdaecdhfgaijdbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUlZkomncabjdimkl2n15346o'
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 $'athisisaverylongstrinathisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdgbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd' $'hatiisvsayernlotgsnrihatiisvsayernlotgscabddrgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboagcdtbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboacd'
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 $'512313456' $'251331645'
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 $'athisisaverylongstabcdringbutitshoadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcduldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd' $'hatiisvsayernlotgscabidrbngiuthtsdoacabfdeighbjaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGhatiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcKIJNLMQOPTRSZUVmklanodbcdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbc'
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 $'athisisaverylongstabcdringbutitshouldstillbeencodedanddecodeditshouldstillbeencodedeanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd' $'hatiisvsayernlotgscabidrbngiuthtsloutdslilebeoncddedancdeeodtdioshdulistbllneedcoeeddancdeeododcerrlctcybfdeighljkomncabkdjnlmboadcb'
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 $'4%^&*876tylrmlskooifnmwdddffrrehfyj^%*^&yttcccbnju*kfug' $'^4%8&*t76rylsmlokonifdmwfddrfrfeh^yj^%*t&yctcncb*juukfg'
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 $'121231456abcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZodabcd' $'112123645cabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZbdacd'
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 $'Mveen' $'eMven'
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 $'abLcdefghijklmnopqrstuvwxyz012b3456789ABVZ' $'Labecdhfgkijnlmqoptrswuvzxy2014b3756A89ZBV'
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 $'abcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCabcdefghijklmn12athisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghiathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd6oDEFGHIJKLMNOPQRSTUVZodabcd' $'cabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABcabfdeighljk1mnt2ashiaisrveoylsngbtarcdgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgtiashiaisrveoylsngitrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabkdjnlmboadcbD6oGEFJHIMKLPNOSQRVTUdZocabd'
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 $'addhjghgicuegtabcdefghijklmnopqrstuvwxyzifsunaikjqskjpskabdh' $'dadghjihgecuagtdbcgefjhimklpnosqrvtuywxfzinsukaisjqpkjaskhbd'
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 $'abLcdefghijklmnopqrstuvwxyz01abcdefghijklmn123456o23456789ABCDEFGHIJKLMNOPQRSTUVZabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZcoabcd' $'Labecdhfgkijnlmqoptrswuvzxya01dbcgefjhimkl2n153426o534867B9AECDHFGKIJNLMQOPTRSZUVcabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTcVZboacd'
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 $'abcdefghijklmno1212313456p' $'cabfdeighljkomn1121235346p'
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 $'addhjghgicuegtf1212313456bawqwemumeuinaikjqskjpskqabedh' $'dadghjihgecufgt112123534a6bwwquemumeainjikkqssjpakqdbeh'
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 $'habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwabcdefatbcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh' $'bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgtwbaaqwdbcaefctbhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZcabmdeeumfuinsukaisjqpkjaskhbdqawmweeumfuinsukaisjqpkjaskhbd'
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 $'thisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeeqncodedanddecodedcorrectly' $'ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldltielbneqdcoaeddndoecddercocreytl'
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 $'athisisaverylongstabcdringbutitshouldstillbeencodedanddecodeditsheouldstillbeencodedeanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd' $'hatiisvsayernlotgscabidrbngiuthtsloutdslilebeoncddedancdeeodtdieshloutdslilebeoncddeneaedddcocedrortecblyecdhfgkijnlmboajcdmklanobbcd'
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 $'abbc' $'babc'
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 $'athisisaverylongstabcdrdingbutitshouldstillboeencodedanddecodedcorrectlybcdefghijklmnoabcd' $'hatiisvsayernlotgscabddrgintbusituhosldltiolbneedcoaeddndoecddercocreytldbcgefjhimklanodbc'
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 $'athisisaverylongstrinathisisaverylongstabcdrddefghijklmnoabcd' $'hatiisvsayernlotgsnrihatiisvsayernlotgscabddrfdeighljkomncabd'
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 $'YcX' $'XYc'
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 $'abcdefabcdghijklmnabcdefBghijklmnopqrstuvwxyz012m3456789ABCFGHIJKLMNOPQRSTUVZoabcd' $'cabfdecabhdgkijnlmcabfdehBgkijnlmqoptrswuvzxy2014m3756A89FBCIGHLJKOMNRPQUSToVZcabd'
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 $'habcdefghijklmgnopqrstuvwxyzbsawqwemumeathisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdskjpskabdh' $'bhaecdhfgkijglmpnosqrvtuywxszbqawmweeumhatiisvsayernlotgscabddrgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboascdpkjaskhbd'
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 $'4%ttcccbnjukfug' $'t4%ctcncbkjugfu'
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 $'121231345' $'112123534'
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 $'athisisaverylongstababcbdefghbijklmnopcdringbutitshoadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylonlgstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcduldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd' $'hatiisvsayernlotgsaabbbcfdebghkijnlmcopidrbngiuthtsdoacabfdeighbjaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGhatiisvsayernloslgitrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabJdIMKLPNOSQRVTUlZkomncabldutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabd'
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 $'adabcdefghijabcdefghijklmnopqrstuvwxyz01OPQRSTUVZklmnoabc1212314563456' $'aaddbcgefjhicabfdeighljkomnrpqustxvw0yzP1OSQRVTUlZkomncab1121236455346'
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 $'121231abbacbcdcd4563456' $'112123babbacccd5d446356'
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 $'abLcdefghijklmnopqrstuvwxyz01abcdefghijklmn123456o2345678athisisaverylongstrinathisisaverylongstabcdrddefghijklmnoabcd9ABCDEFGHIJKLMNOPQRSTUVZ' $'Labecdhfgkijnlmqoptrswuvzxya01dbcgefjhimkl2n153426o534867hatiisvsayernlotgsnrihatiisvsayernlotgscabddrfdeighljkomncabAd9DBCGEFJHIMKLPNOSQRVTUZ'
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 $'4%^&*876tyrlrmlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfug' $'^4%8&*t76lyrlrmoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfg'
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 $'abbacabLcdefghijklmnopqrstuvwxabcdefghijklmnoyz0123456789ABCDEFGHIJKLMNOPQRSTUVZbcdcd' $'babaaccbLfdeighljkomnrpqustxvwcabfdeighljkomn0yz312645978CABFDEIGHLJKOMNRPQUSTbVZccdd'
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 $'13233abLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZ456' $'213a33cbLfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUST4VZ56'
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 $'abcdefabcdghijklmnabcdefghijklmhjghgicuegtfbawqweabccdmumeuifsunakjqskjpskabdhdabcd' $'cabfdecabhdgkijnlmcabfdeighljkjmhgghuictegafbwwqbeadccmmuieuufsknasjqpkjaskhbdbdacd'
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 $'adabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRhjghgicuegtfbawqwemumeuifsunakjqskjpskabdhSTUVZklmnoabcd' $'aaddbcgefjhicabfdeighljknkmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPjRhgghuictegafbwwquemumesifaunqkjjskkpsdabThSZUVmklanodbc'
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 $'thisisaverylongstringbutitsehabcdefghijkababbacbcdcdccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectly' $'ithssieavlrygonrstgintbusitaehdbcgefjhibkababbacccdcdcqdptrswuvzxyloutdslilebeoncddedancdeeododcerrlcty'
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 $'abcdefghijklmnopqrstuvwxyzs0123456789AkBCDEUVZ' $'cabfdeighljkomnrpqustxvwsyz201534867k9ADBCVEUZ'
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 $'thisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeeqncodedanddecodedcor4%^&*876tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfugrectly' $'ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldltielbneqdcoaeddndoecdderco^4%8&*t76fyllrmyskioomfndwdfdferryhf%j^&*^tytcccjbnfukrugtecly'
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 $'4%^&*876tylrmlskooifabcbdefghbijklmnopnmwdddffrrehfyj^%*^&yttcccbnjukfug' $'^4%8&*t76rylsmlokoaifbbcfdebghkijnlmnopdmwfddrfrfeh^yj^%*t&yctcncbkjugfu'
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 $'4%^&*876tylfrmlskyooifn13233456mwdddffrre3hfy^j^%*^&yttcccbnjukfug' $'^4%8&*t76fyllrmyskioo1fn332534w6mdddrff3reyhf^^j^%*t&yctcncbkjugfu'
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 $'adabcdefghijabcdefghijklmnopc1212314563456' $'aaddbcgefjhicabfdeighljkomn1pc221431356645'
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 $'abcbdefghbiaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdhjklmnop' $'cabebdhfgabihddhjgcgiguebtfqawmweeumfuinsukaisjqpkjaskhbdljkomnp'
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 $'112346356' $'211634635'
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 $'adabcdefghijabcdefghijklmnopqrstuvwxyz012345678B9ABCDEFGHNOPQRSTUVZklmnoabcd' $'aaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645B78B9AECDHFGPNOSQRVTUlZkomncabd'
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 $'abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMabcdefghijklmgnopqrstuvwxyzNOPQRSTUVZ' $'cabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKbMaecdhfgkijglmpnosqrvtuywxOzNRPQUSTVZ'
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 $'4%ttcabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdccbnjukfug' $'t4%atcdbcaefdbcighljkamndbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUaZodbcbccunjukfg'
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 $'YcYX' $'YYcX'
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 $'9abLcd3efghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZ' $'b9adLcf3eighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTVZ'
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 $'athisisaverylongstababcbdefghbijklmnopcdringbutitshoadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylonlgstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmncoabcduldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd' $'hatiisvsayernlotgsaabbbcfdebghkijnlmcopidrbngiuthtsdoacabfdeighbjaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGhatiisvsayernloslgitrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabJdIMKLPNOSQRVTUlZkcmnboaucdsldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboacd'
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 $'4%^&*876tyrlrmlskooifnmwdddffrrehfyj^%*^&yabcdefabcdghijklmnabcdefghijklmnop7qrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUUVZoabcdukfug' $'^4%8&*t76lyrlrmoskfoiwnmdddrffhrejfy*^%y^&cabfdecabhdgkijnlmcabfdeighljkomnqp7trswuvzxy201534867B9AECDHFGKIJNLMQOPTRSVUUaZodbcfukug'
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 $'abLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQcRSTUVZ' $'Labecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPScRVTUZ'
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 $'habcdefghijklmgnopqrstuvwxyzbsawqwemumeathisisaverylongstabcdrdingbutitshouldstillbectlybcdefghijklmnoabcdskjpskabdh' $'bhaecdhfgkijglmpnosqrvtuywxszbqawmweeumhatiisvsayernlotgscabddrgintbusituhosldltielblctcybfdeighljkomncabkdssjpbkadh'
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 $'abLcdefghijklmnopqrstuvwxyz01abckdefghijklmn123456o23456789ABCDEFGHIJKLMNOPQRSTUVZ' $'Labecdhfgkijnlmqoptrswuvzxya01kbcfdeighljk1mn423o56423756A89DBCGEFJHIMKLPNOSQRVTUZ'
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 $'abbcabcdefabcdghijklmnabcdefBghijklmnopqrstuvwxyz012m3456789ABCDEFGHIJKLMNOPQRSTUVZoabcd' $'babbcaecdbfagcdjhimklbnaecdgfBjhimklpnosqrvtuywx1z032m645978CABFDEIGHLJKOMNRPQUSToVZcabd'
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 $'abcdeathisisaverylongstababcbdefghbijklmnopcdringbutitshoadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylonlgstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcduldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdfghijklmno' $'cabadeithssieavlrygonastbbadcbgefihbljkomndpcnriugbttioshaaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645978CABFDEaGHithssieavlrylontgsnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcKIJNLMQOPTRSZUVmklanodbcdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbchfgkijnlmo'
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 $'YcXabbacbcdcd' $'XYcbabbacccdd'
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 $'Ycabcdefg23456oX' $'aYcdbcgef423o56X'
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 $'HbLl' $'LHbl'
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 $'123athisisaverylongstrinathisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdgbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd456' $'312hatiisvsayernlotgsnrihatiisvsayernlotgscabddrgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboagcdtbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboa4cd56'
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 $'abcdefghijklmnopqrstuvwxyabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789AhBCDEFGHIJKLMNOPQRSTUVZoabcd' $'cabfdeighljkomnrpqustxvwbyaecdbfagcdjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867h9ADBCGEFJHIMKLPNOSQRVTUaZodbc'
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 $'4112346356%^&&*876tylfrmlskyooifnmwddodffrrehfyj^%*^&yttcccbnjukfug' $'141423563^6%*&&687ltymfrklsoyonifdmwddorffhrejfy*^%y^&cttbccunjukfg'
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 $'123athisisaverylongstrinathisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdgefghijklmnoabcdgbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd456' $'312hatiisvsayernlotgsnrihatiisvsayernlotgscabddrgintbusituhosldltielbceneodndaedddcocedrortecblygcdgefjhimklanodbcugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbc645'
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 $'4%^&&*87r6tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfugabcbc' $'^4%*&&r87y6trlfsmlokyfoiwnmdddrffhrejfy*^%y^&cttbccunjukfbgaccb'
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 $'abcdefghijklmgnpopqrstuvwxyz' $'cabfdeighljknmgpposqrvtuywxz'
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 $'ddabccd' $'addcbcd'
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 $'abcdefghij' $'cabfdeighj'
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 $'thisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldsathisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdtillbeeqncodedanddecodedcorrectly' $'ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldhatiisvsayernlotgscabddrgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboatcdlilebecqneodndaedddcocedrortecly'
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 $'abcdefghijklmnopqrstuvwxyabcdefabcdghijklmnabcdefghijklmnopqrstuvkwxyz0123456789AhBCDEFGHIJKLMNOPQRSTUVZoabcd' $'cabfdeighljkomnrpqustxvwbyaecdbfagcdjhimklbnaecdhfgkijnlmqoptrskuvywx1z0423756A89ChBFDEIGHLJKOMNRPQUSToVZcabd'
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 $'13233abLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUathisisaverylongstababcbdefghbijklmnopcdringbutitshoadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylonlgstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcduldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdVZ456' $'213a33cbLfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSThatiisvsayernlotgsaabbbcfdebghkijnlmcopidrbngiuthtsdoacabfdeighbjaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGhatiisvsayernloslgitrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabJdIMKLPNOSQRVTUlZkomncabldutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabZdV645'
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 $'adabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGzHIJKLMNOPQRSTbUVZklmnoabcd' $'aaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645978CABFDEHGzKIJNLMQOPTRSVbUlZkomncabd'
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 $'adabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZkplmnoabcd' $'aaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645978CABFDEaGHithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboaIcdLJKOMNRPQUSTkVZmplanodbc'
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 $'abLcdefghijklmnopsqrstuvwxyz0123456789ABCDEFQGHIJKLMNOPQcRSTUVZ' $'Labecdhfgkijnlmsopsqrvtuywx1z0423756A89DBCQEFIGHLJKOMNcPQTRSZUV'
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 $'athisiisaverylongstrinathisisaverylongstabcdrddefghijklmnoabcd' $'hatiisaisrveoylsngitrtnashiaisrveoylsngbtarcdeddhfgkijnlmboacd'
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 $'4%^&*&yttcccbnjukfug' $'^4%&&*tytcccjbnfukug'
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 $'13233abLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUathisisaverylongstababcbdefghbijklmnopcdringbutitshoadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylonlgstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcduldstillbeencodedanddecodcorrectlybcdefghijklmnoabcdVZ456' $'213a33cbLfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSThatiisvsayernlotgsaabbbcfdebghkijnlmcopidrbngiuthtsdoacabfdeighbjaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGhatiisvsayernloslgitrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabJdIMKLPNOSQRVTUlZkomncabldutdslilebeoncddedancdecodrortecblyecdhfgkijnlmboaVcd5Z46'
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 $'abLcdefghijklmnopsqrstuvwxyz0123addhjghgicuegtf1212313456bawqwemumeuinaikjqskjpskqabedh456789ABCDEFQGHIJKLMNOPQcRSTUVZ' $'Labecdhfgkijnlmsopsqrvtuywx1z0a23hddhjgcgigue1tf221331645wbaeqwmmuieuinaqkjjskkpsbqahed645978CABFDEHQGKIJNLMQOPScRVTUZ'
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 $'addhjghgicuegtfbawqwemumeuifsunaiiikjqskjpskabedh' $'dadghjihgecufgtwbaeqwmmuieuufsinakiisjqpkjaskdbeh'
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 $'adabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectl51212313456ybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcd' $'aaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645978CABFDEaGHithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortec1l5221331645cybfdeighljkomncabJdIMKLPNOSQRVTUlZkomncabd'
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 $'acbcdhabcadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZkplmnoabcddefghijklmgnopqrstuvwxyzbathisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdsaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh' $'bachcdcabaaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645978CABFDEaGHithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboaIcdLJKOMNRPQUSTkVZmplanodbcfdeighljknmgqoptrswuvzxytbashiaisrveoylsngbtarcdgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboascddadghjihgecufgtwbaeqwmmuieuufsinaqkjjskkpsdabwhaeqwmmuieuufsinaqkjjskkpsdabh'
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 $'adabcdefghijabcd123145663456' $'aaddbcgefjhicab2d14316565346'
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 $'4%^&*876tylrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfthisisaverylongstringbutitsehabcdefghijkababbacbcdcdccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectlyug' $'^4%8&*t76rylsmlokyfoiwnmdddrffhrejfy*^%y^&cttbccunjtkfshiaisrveoylsngitrbngiutetsbhaecdhfgkijaababbccbddcdccrpqustxvwoyzdulistbllneedcoaeddndoecddercocreytlug'
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 $'abcdefghijklmnabLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZ123456o' $'cabfdeighljkamncbLfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUST1VZ423o56'
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 $'addhjghgicuegtfbawqwemumeuifsunaiiikjqskjpshjghgicuegtfbawqwemumeuifsunakjqskjpskabdhabedh' $'dadghjihgecufgtwbaeqwmmuieuufsinakiisjqpkjjshgghuictegafbwwquemumesifaunqkjjskkpsdabbhahed'
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 $'4%^&*&ytttcccbnjukfug' $'^4%&&*tytctcncbkjugfu'
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 $'4%^&*876adabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRhjghgicuegtfbawqwemumeuifsunakjqskjpskabdhSTUVZklmnoabcdtylfrmlskyooifnmwdddffrrehfy^j^%*^&yttcccbnjukfug' $'^4%8&*a76bdaecdhfgaijdbcgefjhikklomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQghjihgecufgtwbaeqwmmuieuufsknasjqpkjaskhbdUSTkVZnlmboatcdfyllrmyskioomfndwdfdferryhf^^j^%*t&yctcncbkjugfu'
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 $'adabcdefghijabcdefghijklmnopqrstuvwx' $'aaddbcgefjhicabfdeighljkomnrpqustxvw'
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 $'habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpsikabdh' $'bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgtwbaeqwmmuieuufsinaqkjjskkpsdabwhaeqwmmuieuufsinaqkjjskipsbkadh'
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 $'abcdefghijkabccdpqkrstuvxyz' $'cabfdeighajkcbcqdpskrvtuzxy'
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 $'abcdefghijklmnabLcdefghijklmnopqrstuvwxyz0124%^&&*87r6tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfugabcbc3456789ABCDEFGHIJKLMNOPQRSTUVZ123456o' $'cabfdeighljkamncbLfdeighljkomnrpqustxvw0yz412&%^8&*67rltymfrklsoyonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfucab3bc645978CABFDEIGHLJKOMNRPQUST1VZ423o56'
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 $'habcdefghijklmgnopqrstuvwxyzbsawqwemumenaikjqskjpskabdh' $'bhaecdhfgkijglmpnosqrvtuywxszbqawmweeuminaqkjjskkpsdabh'
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 $'16' $'16'
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 $'thisisaverylongabbcdstringbutitshabcdefghijkababbacbcdcdccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectly' $'ithssieavlrygonbabscditrbngiuthtscabfdeighajkbbacbadbcccdpcdsqrvtuywxuzosldltielbceneodndaedddcocedrortecly'
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 $'Hbl' $'lHb'
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 $'12123145634' $'11212364534'
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 $'abcdefg234c56o' $'cabfde3g254c6o'
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 $'abcdefghijklmnaebcdefabcdghijklmnabcdefghijklmhjghgicuegtfbawqweabccdmumeuifsunakjqskjpskabdhdabcd12athisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghiathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd6o' $'cabfdeighljkamncebfdecabhdgkijnlmcabfdeighljkjmhgghuictegafbwwqbeadccmmuieuufsknasjqpkjaskhbdbda1cdt2ashiaisrveoylsngbtarcdgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgtiashiaisrveoylsngitrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabkdjnlmboadcb6o'
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 $'47r6tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfugabcbc' $'r47y6trlfsmlokyfoiwnmdddrffhrejfy*^%y^&cttbccunjukfbgaccb'
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 $'athisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoaabcd' $'hatiisvsayernlotgscabidrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomnbaacd'
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 $'adthisisaverylongstringbutitsehabcdefghijkababbacbcdcdccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectly' $'tadshiaisrveoylsngitrbngiutetsbhaecdhfgkijaababbccbddcdccrpqustxvwoyzdulistbllneedcoaeddndoecddercocreytl'
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 $'thisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstilylbeeqncodedanddecodedcorrectly' $'ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldltibylqeeoncddedancdeeododcerrlcty'
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 $'12313456' $'31241356'
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 $'abbacbcdc' $'babbacccd'
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 $'athisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybabcdefghijklmnabcdefghijklmnopqrstuvwxyz0123456789Aoabcdjklmnoabcbd' $'hatiisvsayernlotgscabidrbngiuthtsloutdslilebeoncddedancdeeododcerrlctaybdbcgefjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867o9Acabkdjnlmboadcb'
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 $'acbcdhabcdefghijklmgnongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdsaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh' $'bachcdcabfdeighljknmggonastdbcnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcdsajdhgghuictegafbwwquemumesifaunjikkqssjpbkaadhwwquemumesifaunjikkqssjpbkadh'
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 $'athisislaverylongstabcdmnoabcdjklmnoabcbd' $'hatiisaslrveoylsngbtamcdanodbcljkomncabbd'
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 $'habcdefgaddhjghgicuegtf1212313456bawqwemumeuinaikjqskjpskqabedhhijklmgnopqrstuvwxyzbsawqwemumenaikjqskjpskabdh' $'bhaecdafghddhjgcgigue1tf221331645wbaeqwmmuieuinaqkjjskkpsbqahedjhimklognrpqustxvwbyzwsaeqwmmuaenjikkqssjpbkadh'
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 $'abbacbcdbcd' $'babbacbcdcd'
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 $'123athisisaverylongstrinathisisaverabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZcoabcdylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdgefghijklmnoabcdgbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd456' $'312hatiisvsayernlotgsnrihatiisvsaaerdbcaefdbcighljkamndbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUoZccabldygonastdbcirdbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybedghfgkijnlmboagcdtbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboa4cd56'
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 $'4%^&&*876tylfrmlskyooifnmwdabLcdefghijklmnopsqrstuvwxyz0123addhjghgicuegtf1212313456bawqwemumeuinaikjqskjpskqabedh456789ABCDEFQGHIJKLMNOPQcRSTUVZdodffrrehfyj^%*^&yttcccbnjukfthisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectlyug' $'^4%*&&687ltymfrklsoyonifdmwLabecdhfgkijnlmsopsqrvtuywx1z0a23hddhjgcgigue1tf221331645wbaeqwmmuieuinaqkjjskkpsbqahed645978CABFDEHQGKIJNLMQOPScRVTUoZdfdferryhf%j^&*^tytcccjbnfukithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldltielbceneodndaedddcocedrorteculyg'
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 $'abbaddhjghgicuegtf1212313456bawqwemumeuinaikjqskjpskqabedhacbcdc' $'babdadghjihgecufgt112123534a6bwwquemumeainjikkqssjpakqdbechadbcc'
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 $'AfhJawayHw' $'hAfwJaHayw'
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 $'abLcdefghiHjklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQcRSTUVZ' $'LabecdhfgjiHmklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNORQcUSTVZ'
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 $'thisisaverylongabbcdstringbutitshabcdefghijkababbacbcdcdccdpqrstuvwxyzouldstillbeencodedanddecodedcorhrectly' $'ithssieavlrygonbabscditrbngiuthtscabfdeighajkbbacbadbcccdpcdsqrvtuywxuzosldltielbceneodndaedddcocedhorcreytl'
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 $'abLcdefadabcdefghijabcdefghijklmnopqrstuvwxyz012345678B9ABCDEFGHNOPQRSTUVZklmnoabcdghijklmnopqrstuvwxyz01abcdefghijklmn123456o23456789ABCDEFGHIJKLMNOPQRSTUVZ' $'Labecddfacabfdeighbjaecdhfgkijnlmqoptrswuvzxy201534867AB9DBCGEFOHNRPQUSTkVZnlmboagcdjhimklpnosqrvtuywx1z0cabfdeighljk1mn423o56423756A89DBCGEFJHIMKLPNOSQRVTUZ'
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 $'abcdefghijklmnop4%^&*&ytttcccbnjukfugqrstuvwxyz' $'cabfdeighljkomn%p4*^&t&ycttbccunjukfrgqustxvwyz'
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 $'abcd6efg234c56o' $'cabed62fgc34o56'
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 $'habcdefghijklmgnopqrstuvwxyzbawqwemumeuh' $'bhaecdhfgkijglmpnosqrvtuywxazbwwquemumeh'
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 $'abcdefabcdghijklmnabcdefBghijklmnopqrstuvwxyz012m3456789ABCDEFGHIJKLMoabcd' $'cabfdecabhdgkijnlmcabfdehBgkijnlmqoptrswuvzxy2014m3756A89DBCGEFJHIMKLboacd'
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 $'abcdefghijklmnabLcdefghijklmnopqrstuvwxyz0124%^&&*87r6tylfrmlskyooifnmw5dddffrrehfyj^%*^&yttcccbnjukfugabcbc3456789ABCDEFGHIJKLMNOPQRSTUVZ123456o' $'cabfdeighljkamncbLfdeighljkomnrpqustxvw0yz412&%^8&*67rltymfrklsoyonif5mwdddrffhrejfy*^%y^&cttbccunjukfbgaccb534867B9AECDHFGKIJNLMQOPTRSZUV312645o'
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 $'51214%^&&*876tylfrmlskyooifnmwddodffrrehfyj^%*^&yt3456' $'251%14&^&7*8y6trlfsmlokyfoiwnmoddfdferryhf%j^&*^3yt645'
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 $'abcdefghijklmnabLcdefghijklmnopqrstuvwxyzabLcdefghijklmnopqrstuavwxyz01abcdefghijklmn123456o23456789ABCDEFGHIJKLMNOPQRSTUVZabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZcoabcd6o' $'cabfdeighljkamncbLfdeighljkomnrpqustxvwayzcbLfdeighljkomnrpqustwavzxya01dbcgefjhimkl2n153426o534867B9AECDHFGKIJNLMQOPTRSZUVcabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTcVZboa6cdo'
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 $'adabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZkathisislaverylongstabcdmnoabcdjklmnoabcbdlmnoabcd' $'aaddbcgefjhicabfdeighljknkmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVtkashiliseavlrygonastdbcomncabkdjnlmboadcbnlmboacd'
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 $'habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwabcdefatbcdghijklmnabcdefghijklmnopqrstuvwxyz0123456a789ABCDEFGHIJKLMNOPQRSTUVZoabcdemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh' $'bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgtwbaaqwdbcaefctbhdgkijnlmcabfdeighljkomnrpqustxvw0yz3126458a7B9AECDHFGKIJNLMQOPTRSZUVboaecdmmuieuufsinaqkjjskkpsdabwhaeqwmmuieuufsinaqkjjskkpsdabh'
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 $'abcdefghijklmn12athisisav112346356erylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghiathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd6o' $'cabfdeighljk1mnt2ashiais1v1423563r6eoylsngbtarcdgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgtiashiaisrveoylsngitrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabkdjnlmboadcb6o'
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 $'121123456313233abLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUathisisaverylongstababcbdefghbijklmnopcdringbutitshoadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylonlgstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcduldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdVZ456456' $'112312645331323Labecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRStUashiaisrveoylsngbtacabebdhfgjbimklpnorcdgintbusitahobdaecdhfgaijdbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFtHashiaisrveoylgnlrstgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboaIcdLJKOMNRPQUSTkVZnlmboaucdsldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboaVcd5Z45646'
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 $'addhjghgicuegtfbawqwemumeuiabcdefghijklmno1212313456pfsunaikjqskjpskabedh' $'dadghjihgecufgtwbaeqwmmuieucabfdeighljkomn112123534f6pnsukaisjqpkjaskdbeh'
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 $'4%ttcccbnjabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdukfug' $'t4%ctcncbbjaecdbfagcdjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVboaucdukfg'
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 $'abLcdefghiHjklmnopqrstuvwxyz0123456789ABCDEFadabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRhjghgicuegtfbawqwemumeuifsunakjqskjpskabdhSTUVZklmnoabcdGHIJKLMNOPQcRSTUVZ' $'LabecdhfgjiHmklpnosqrvtuywx1z0423756A89DBCaEFbdaecdhfgaijdbcgefjhikklomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQghjihgecufgtwbaeqwmmuieuufsknasjqpkjaskhbdUSTkVZnlmboaGcdJHIMKLPNORQcUSTVZ'
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 $'abLcdefghijklmnopqrsz0I123abcdefghijklmnopqrstabcdefghijklmgnopqrstuvwxyzZ456789ABCDEFGHIJKLMNOPQRSTUV' $'Labecdhfgkijnlmqopzrs10Ia23dbcgefjhimklpnosqrbtaecdhfgkijglmpnosqrvtuywx4zZ756A89DBCGEFJHIMKLPNOSQRVTU'
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 $'athisisaverylongstabcdreingbutitshouldstillbeencodedanddecodeditsheouldstillbeencodedeanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd' $'hatiisvsayernlotgscabedrgintbusituhosldltielbceneodndaedddcoiedhtsueosldltielbceneodadedndoecddercocreytldbcgefjhimklanodbcljkomncabbd'
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 $'adabcdefjghijabc' $'aaddbcjefighbjac'
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 $'thisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstilylbeeqncodedanddecodedcorrectlyabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz012m3456789ABCDEFGHIJKLMNOPQRSTUVZoabcd' $'ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldltibylqeeoncddedancdeeododcerrlctbyaecdbfagcdjhimklbnaecdhfgkijnlmqoptrswuvzxy2014m3756A89DBCGEFJHIMKLPNOSQRVTUaZodbc'
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 $'4%^&&*876tylfrmlskyooifnmwddodffrrehfyj^%*^g' $'^4%*&&687ltymfrklsoyonifdmwddorffhrejfy*^%^g'
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 $'athisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghiathisisaverylongstringbutitshouldstillbeencodedanddecodeadcorrectlybcdefghijklmnoabcdjklmnoabcbd' $'hatiisvsayernlotgscabidrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighhatiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecadeodcerrlctcybfdeighljkomncabkdjnlmboadcb'
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 $'abLcdefghijklmnopqrstuvwxyz01abcdefghijklmn123456o23456789abLcdefghijklmnopqrsz0I123abcdefghijklmnopqrstabcdefghijklmgnopqrstuvwxyzZ456789ABCDEFGHIJKLMNOPQRSTUVABCDEFGHIJKLMNOPQRSTUVZabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZcoabcd' $'Labecdhfgkijnlmqoptrswuvzxya01dbcgefjhimkl2n153426o534867b9adLcgefjhimklpnosqrIz0312cabfdeighljkomnrpqastdbcgefjhimklognrpqustxvwZyz645978CABFDEIGHLJKOMNRPQUSTBVAECDHFGKIJNLMQOPTRSZUVcabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTcVZboacd'
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 $'abbaddhjghgicuegtf1212313456bawqwemujmeuinaikjqskjpskqabedhacbcdc' $'babdadghjihgecufgt112123534a6bwwquemejmnuikaisjqpkjqskeabadhccbdc'
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 $'athisisaverylongstabcdringbutitshouldstillbeencabcdefghijklmnopqrstuvwxyabcdefabcdghijklmnabcdefghijkdlabccdnddecodeditshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdtjklmnoabcbd' $'hatiisvsayernlotgscabidrbngiuthtsloutdslilebeancdbcgefjhimklpnosqrvtuywxcabfdecabhdgkijnlmcabfdeighdjkbladccdndoecddesituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboatcdljkomncabbd'
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 $'abcdefghijklmnopqrstabcdefghijklmgnuvwxyzZ' $'cabfdeighljkomnrpqastdbcgefjhimklugnxvwZyz'
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 $'121231456ababcdefghijklmnabLcdefghijklmnopqrstuvwxyz0124%^&&*87r6tylfrmlskyooifnmw5dddffrrehfyj^%*^&yttcccbnjukfugabcbc3456789ABCDEFGHIJKLMNOPQRSTUVZ123456oDEFGHIJKLMNOPQRSTUVZodabcd' $'112123645aabdbcgefjhimklbnadLcgefjhimklpnosqrvtuywx1z0%24&^&7*8tr6fyllrmyskioomfndw5fddrfrfeh^yj^%*t&yctcncbkjugfucab3bc645978CABFDEIGHLJKOMNRPQUST1VZ423o56FDEIGHLJKOMNRPQUSToVZbdacd'
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 $'habcdefghijklmgnopqrstuvwxyzbsabdh' $'bhaecdhfgkijglmpnosqrvtuywxszbdabh'
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 $'abcdefghthisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectlyijklmnopqrstuvwxyzs012356789AkBCDEUVZ' $'cabfdetghshiaisrveoylsngitrbngiuthtscabfdeighajkcbcqdptrswuvzxyloutdslilebeoncddedancdeeododcerrlctjyimklpnosqrvtuywx0zs312756A89CkBUDEVZ'
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 $'athisiisaverylongstrinathisisaverylongstabcaddhjghgicuegtf1212313456bawqwemumeuinaikjqskjpskqabedhdrddefghijklmnoabcd' $'hatiisaisrveoylsngitrtnashiaisrveoylsngbtadcajdhgghuicteg2f1312413b56qawmweeumnuikaisjqpkjqskeabddhdrdgefjhimklanodbc'
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 $'4%^&*876tylrmlskyooifnmwdddffrrehfyjj^%*^&yttcccbnjukfug' $'^4%8&*t76rylsmlokyfoiwnmdddrffhrejfy%j^&*^tytcccjbnfukug'
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 $'H' $'H'
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 $'adabcdefghijabcdefghijklmnopqrstuvwxyz01OPQRSTUVZklmnoHbLld' $'aaddbcgefjhicabfdeighljkomnrpqustxvw0yzP1OSQRVTUlZkomnLHbld'
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 $'abcdefghijklmnopqrstabcdefgh4%^&&*87r6tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfugabcbcijklmgnuvwxyzZ' $'cabfdeighljkomnrpqastdbcgef%h4&^&7*8tr6fyllrmyskioomfndwdfdferryhf%j^&*^tytcccjbnfukaugbbcjcimklugnxvwZyz'
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 $'4%^&u*876t*ylfrmlskyooifnmwdadabcdefghijabcdefghijklmopqrstuvwxyz01OPQRSTUVZklmnoabcdcbnjukfug' $'^4%*&u687yt*rlfsmlokyfoiwnmddacabfdeighbjaecdhfgkijolmrpqustxvw0yzP1OSQRVTUlZkomncabbdcunjukfg'
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 $'abLcdefghijklmnopqrstuvwxyz0123456789ABCDAEFGHIJKLMNOPQRSTUVZ' $'Labecdhfgkijnlmqoptrswuvzxy201534867B9AACDGEFJHIMKLPNOSQRVTUZ'
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 $'4%ttcabLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNQOPQRSTUVZqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdccbnjukfugad' $'t4%atccbLfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKQMNQOPTRSZUVsqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUaZodbcbccunjukfdga'
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 $'5kyooifnmwddodffrrehfyj^%*^&yt3456' $'y5kioomfndwdfodrfrfeh^yj^%*t&y5346'
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 $'habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtf4%^&*876tylrmlskooifabcbdefghbijklmnopnmwdddffrrehfyj^%*^&yttcccbnjukfugbawqhabcdefghijklmgnopqrstuvwxyzbsawqwemumenaikjqskjpskabdhwabcdefatbcdghijklmnabcdefghijklmnopqrstuvwxyz0123456a789ABCDEFGHIJKLMNOPQRSTUVZoadwdhjghgicuegtfbawqwemumeuifsunaiiikjqskjpshjghgicuegtfbawqwemumeuifsunakjqskjpskabdhabedhabcdemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh' $'bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgt^4%8&*t76rylsmlokoaifbbcfdebghkijnlmnopdmwfddrfrfeh^yj^%*t&yctcncbkjugfuwbaaqhdbcgefjhimklognrpqustxvwbyzwsaeqwmmuaenjikkqssjpbkawdhcabfdebatgcdjhimklbnaecdhfgkijnlmqoptrswuvzxy20153476aA89DBCGEFJHIMKLPNOSQRVTUaZoddwghjihgecufgtwbaeqwmmuieuufsinakiisjqpkjjshgghuictegafbwwquemumesifaunqkjjskkpsdabbhahedcabmdeeumfuinsukaisjqpkjaskhbdqawmweeumfuinsukaisjqpkjaskhbd'
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 $'thisisaverylongstringbutitshabtcdefghijkabccdpqrstuvwxyzouldstilylbeeqncodedanddecodedcorrectlyabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz012m3456789ABCDEFGHIJKLMNOPQRSTUVZoabcd' $'ithssieavlrygonrstgintbusitbhadtcgefjhibkadccrpqustxvwoyzdulistllyebecqneodndaedddcocedrortecalydbcaefdbcighljkamndbcgefjhimklpnosqrvtuywx1z032m645978CABFDEIGHLJKOMNRPQUSToVZcabd'
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 $'4%^&*&ytttcccbnadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectl51212313456ybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcdjukfug' $'^4%&&*tytctcncbaaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645978CABFDEaGHithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortec1l5221331645cybfdeighljkomncabJdIMKLPNOSQRVTUlZkomncabudjukfg'
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 $'thisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldsathisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdtillbeeqncoabbacbcdbcddcorrectly' $'ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldhatiisvsayernlotgscabddrgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboatcdlilebecqnboacbadbcdbcodcerrlcty'
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 $'4%ttcccbnug' $'t4%ctcncbug'
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 $'adabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOcd' $'aaddbcgefjhicabfdeighljknkmqoptrswuvzxy201534867B9AECDHFGKIJNLMdOc'
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 $'abcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGwHIJKLMNOPQRSTUVZcoabcd' $'cabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEHGwKIJNLMQOPTRSZUVacodbc'
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 $'abLcdefghijklmnopqrshabcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdhKLMNOPQRSTUVZ' $'Labecdhfgkijnlmqophrscabfdeighljknmgqoptrswuvzxyabshddhjgcgiguebtfqawbwaecdbfagcdjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVboaecdmmuieuufsinaqkjjskkpsdabwhaeqwmmuieuufsinaqkjjskkpsdabLhKOMNRPQUSTVZ'
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 $'adabcdefghijabcdefghijkadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZklmnoabcdlkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZklmnoabcd' $'aaddbcgefjhicabfdeighajkbdaecdhfgaijdbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUlZkomncabkdlomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTkVZnlmboacd'
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 $'abcdefa3bcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZodabcd' $'cabfdeba3gcdjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVaoddbc'
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 $'121123456313233abLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUathisisaverylongstababcbdefghbijklmnopcdringbutitshoadabcdefghijabcdefghijklmnoprqrstuvwxyz0123456789ABCDEFGHathisisaverylonlgstringbutitshouldstillbeenicodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcduldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdVZ456456' $'112312645331323Labecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRStUashiaisrveoylsngbtacabebdhfgjbimklpnorcdgintbusitahobdaecdhfgaijdbcgefjhimklpnorrqustxvw0yz312645978CABFDEaGHithssieavlrylontgsnriugbttioshdulistbllneeoicddedancdeeododcerrlctcybfdeighljkomncabJdIMKLPNOSQRVTUlZkomncabldutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabZdV645645'
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 $'habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwabcdefatbcdghijklmnabcdefghijklmnopqrstjuvwxyz0123456789ABCthisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldsathisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdtillbeeqncoabbacbcdbcddcorrectlyDEFGHIJKLMNOPQRSTUVZoabcdemumeuifsunaikjqskdjpskabdhawqwemumeuifsunaikjqskjpskabdh' $'bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgtwbaaqwdbcaefctbhdgkijnlmcabfdeighljkomnrpqjstwuvzxy201534867B9AhCtiisvsayernlotgsnriugbttiashdbcgefjhibkadccrpqustxvwoyzdultsashiaisrveoylsngbtarcdndiugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcltielbneqacoabbccbcdbcddrortecDlyGEFJHIMKLPNOSQRVTUaZodbcuemumesifaunjikkqspdjaskhbdqawmweeumfuinsukaisjqpkjaskhbd'
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 $'4%ttcabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEiFGHIJKLMNOPQRSTUVZoabcdccbnjukfug' $'t4%atcdbcaefdbcighljkamndbcgefjhimklpnosqrvtuywx1z0423756A89DBCFEiIGHLJKOMNRPQUSToVZcabcdcjbnfukug'
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 $'abcdefghijklmnopqrstuvwxyzs0123456789ABCDEFGHIJKLMNOPQRSTUHbLlVZ' $'cabfdeighljkomnrpqustxvwsyz201534867B9AECDHFGKIJNLMQOPTRSbUHVLlZ'
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 $'dLK' $'KdL'
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 $'4u%^&*876tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfug' $'%4u*^&687ltymfrklsoyonifdmwfddrfrfeh^yj^%*t&yctcncbkjugfu'
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 $'abcdefghijklmnabLcdefghijklmnopqrstuvwxyzabLcdefghijklmnopqrstuavwxyz01abcdefghijklmn123456o23456789ABCDEFGHIJKLMNOPQRSTUVZabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIxJKLMNOPQRSTUVZcoabcd6o' $'cabfdeighljkamncbLfdeighljkomnrpqustxvwayzcbLfdeighljkomnrpqustwavzxya01dbcgefjhimkl2n153426o534867B9AECDHFGKIJNLMQOPTRSZUVcabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHKxJNLMQOPTRSZUVacodbc6o'
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 $'adabcdefghijabcdefgddabccdhijkadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZklmnoabcdlkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZklmnoabcd' $'aaddbcgefjhicabfdedgdcabhcdkijaaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTkVZnlmboalcdnkmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVmklanodbc'
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 $'adabcdefghijabcdefghwijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcd' $'aaddbcgefjhicabfdewghkijnlmqoptrswuvzxy201534867B9AECDHFGhatiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcKIJNLMQOPTRSZUVmklanodbc'
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 $'abLcdefghijklmnopqrstuvwxyz01abcdefghijklmn123456o23456789ABCDEFGHI51214%^&&*876tylfrmlskyooifnmwddodffrrehfyj^%*^&yt3456JKLMNOPQRSTUVZ' $'Labecdhfgkijnlmqoptrswuvzxya01dbcgefjhimkl2n153426o534867B9AECDHFG1I5421&%^8&*t76fyllrmyskioomfndwdfodrfrfeh^yj^%*t&y534K6JNLMQOPTRSZUV'
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 $'abcdefghijkabcabcdefghijklmnop4%^&*&ytttcccbnjukfugqrstuvwxyzcdpqkrstuvxyabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZodabcdz' $'cabfdeighajkabcdbcgefjhimklpno^4%&&*tytctcncbkjugfusqrvtuywxdzckpqtrsxuvbyaecdbfagcdjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVaoddbcz'
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 $'addhjghgicuegtfbawqwemumeuifs4%^&*876adabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRhjghgicuegtfbawqwemumeuifsunakjqskjpskabdhSTUVZklmnoabcdtylfrmlskyooifnmwdddffrrehfy^j^%*^&yttcccbnjukfugunaiiikjqskjpskabedh' $'dadghjihgecufgtwbaeqwmmuieu4fs&%^7*8d6acabfdeighbjaecdhfgkijmlkpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOhQRhjgcgiguebtfqawmweeumfuinsujakkqssjpbkaSdhVTUlZkomncabydtrlfsmlokyfoiwnmdddrffhre^fy%j^&*^tytcccjbnfukuuginakiisjqpkjaskdbeh'
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 $'abbacabLcdefUghijklmnopqrstuvwxabcdefghijklmnoyz0123456789ABCDEFGHIJKLMNOPQRSTUVZbcdcd' $'babaaccbLfdehUgkijnlmqoptrswuvbxaecdhfgkijnlmzoy201534867B9AECDHFGKIJNLMQOPTRSZUVdbccd'
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 $'abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVaddhjghgicuegtfbawqwemumeuinaikjqskjpskabedhZ' $'cabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTdVajdhgghuictegafbwwquemumeainjikkqssjpbkahedZ'
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 $'121231abbacbdcd4563456' $'112123babbacddc6455346'
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 $'athisislaveryabbaddhjghgicuegtf1212313456bawqwemujmeuinaikjqskjpskqabedhacbcdclongstabcdmnoabcdjklmnoabcbd' $'hatiisaslrvebyadbajdhgghuicteg2f1312413b56qawmwemujieuinaqkjjskkpsbqahedbacccdnlotgscabndmboajcdmklanobbcd'
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 $'abcdefghijklmgstuvwxyz' $'cabfdeighljksmgvtuywxz'
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 $'thisisaverythisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeeqncodedanddecodedcor4%^&*876tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfugrectlylongstringbutababbacbcdcdccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectly' $'ithssieavtryshiaisrveoylsngitrbngiuthtscabfdeighajkcbcqdptrswuvzxyloutdslilebecqneodndaedddcoced4or&%^7*8y6trlfsmlokyfoiwnmdddrffhrejfy*^%y^&cttbccunjukfegrlctoylsngitrbngautbbacbadbcccdpcdsqrvtuywxuzosldltielbceneodndaedddcocedrortecly'
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 $'123456thisisaverylongstringbutitshabtcdefghijkabccdpqrstuvwxyzouldstilylbeeqncodedanddecodedcorrectlyabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz012m3456789ABCDEFGHIJKLMNOPQRSTUVZoabcd' $'312645ithssieavlrygonrstgintbusitbhadtcgefjhibkadccrpqustxvwoyzdulistllyebecqneodndaedddcocedrortecalydbcaefdbcighljkamndbcgefjhimklpnosqrvtuywx1z032m645978CABFDEIGHLJKOMNRPQUSToVZcabd'
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 $'habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwabcdefatbcdghiwjklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh' $'bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgtwbaaqwdbcaefctbhdgjiwmklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVboaecdmmuieuufsinaqkjjskkpsdabwhaeqwmmuieuufsinaqkjjskkpsdabh'
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 $'hjghgicuegtfbawqwemumeuif4%ttcabLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNQOPQRSTUVZqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdccbnjukfugadabdh' $'ghjihgecufgtwbaeqwmmuieu%f4cttLabecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMPQOSQRVTUrZqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZcabcdcjbnfukaugbdadh'
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 $'abbacbcdhabcadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZkplmnoabcddefghijklmgnopqrstuvwxyzbathisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdsaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdhdcd' $'babbachcdcabaaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645978CABFDEaGHithssieavlrygonrstgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboaIcdLJKOMNRPQUSTkVZmplanodbcfdeighljknmgqoptrswuvzxytbashiaisrveoylsngbtarcdgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboascddadghjihgecufgtwbaeqwmmuieuufsinaqkjjskkpsdabwhaeqwmmuieuufsinaqkjjskkpsdabchdd'
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 $'habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtf4%^&*876tylrmlskooifabcbdefghbijklmnopnmwdddffrrehfyj^%*^&yttcccbnjukfugbawqhabcdefghijklmgnopqrstuvwxyzbsawqwemumenaikjqskjpskabdhwabcdefatbcdghijklmnabcdefghijklmnopqrstuvwxyz0123456a789ABCDEFGHIJKLMNOPQRSTUVZoadwdhjghgicuegtfbawqwemumeuifsunaiiikjqskjpshjghgicuegtfbawqwemumeuifsunakjqskjpskabdhabedhabcdemumeuifsunaikjqsabcdefghijklmnabLcdefghijklmnopqrstuvwxyz0124%^&&*87r6tylfrmlskyooifnmw5dddffrrehfyj^%*^&yttcccbnjukfugabcbc3456789ABCDEFGHIJKLMNOPQRSTUVZ123456odh' $'bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgt^4%8&*t76rylsmlokoaifbbcfdebghkijnlmnopdmwfddrfrfeh^yj^%*t&yctcncbkjugfuwbaaqhdbcgefjhimklognrpqustxvwbyzwsaeqwmmuaenjikkqssjpbkawdhcabfdebatgcdjhimklbnaecdhfgkijnlmqoptrswuvzxy20153476aA89DBCGEFJHIMKLPNOSQRVTUaZoddwghjihgecufgtwbaeqwmmuieuufsinakiisjqpkjjshgghuictegafbwwquemumesifaunqkjjskkpsdabbhahedcabmdeeumfuinsukaisjqcabfdeighljkamncbLfdeighljkomnrpqustxvw0yz412&%^8&*67rltymfrklsoyonif5mwdddrffhrejfy*^%y^&cttbccunjukfbgaccb534867B9AECDHFGKIJNLMQOPTRSZUV312645hod'
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 $'4%^&u*876t*ylfrmlskyooifnmwdadabdcdefghijabcdefghijklmnopqrstuvwxyz01OPQRSTUVZklmnoabcdcbnjukfug' $'^4%*&u687yt*rlfsmlokyfoiwnmddadabecdhfgaijdbcgefjhimklpnosqrvtuywx1z0QOPTRSZUVmklanodbcncbkjugfu'
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 $'adabzcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOcd' $'aadcbzfdeighbjaecdhfgkijmlkpnosqrvtuywx1z0423756A89DBCGEFJHIMKLcNOd'
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 $'thisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldsathisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdtillbeeqncoabbacbcdbcddcoradrectly' $'ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldhatiisvsayernlotgscabddrgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboatcdlilebecqnboacbadbcdbcodcdracreytl'
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 $'abLcdefghijklmnoMpsqrstuvwxyzA0123456789ABCDEFQGHIJKLMNOPQcRSTUVZ' $'LabecdhfgkijnlmpoMrsqustxvwAyz201534867B9AECDGFQJHIMKLPNORQcUSTVZ'
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 $'adabcdefghijabcdefgddabccdhijkadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZklmnoabcdlkmnopqrstuvwxyz0123456789Zklmnoabcd' $'aaddbcgefjhicabfdedgdcabhcdkijaaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSTkVZnlmboalcdnkmqoptrswuvzxy201534867k9Znlmboacd'
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 $'121231abba4%^&*876tylrmlskooifnmwdddffrrehfyj^%*^&yttcccbnjukfugcbcdcd4563456' $'112123bab%a4*^&687ltylrmoskfoiwnmdddrffhrejfy*^%y^&cttbccunjukfbgcccd5d446356'
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 $'4%ttcabLcdefghijklmacbcdhabcdefghijklmgnongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdsaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh56789ABCDEFGHIJKLMNQOPQRSTUVZqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdccbnjukfugad' $'t4%atccbLfdeighljkcmadbcbhaecdhfgkijglmnnotgscabidrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabadshddhjgcgiguebtfqawmweeumfuinsukaisjqpkjaskhbdqawmweeumfuinsukaisjqpkjaskhbd756A89DBCGEFJHIMKLONQRPQUSTqVZtrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVboaccdncbkjugfuad'
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 $'121123456313233abLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUathisisaverylongstababcbdefghbijklmnopcdringbutitshoadabcdefghijabcdefghijklmnoprqrstuvwxyz0123456789ABCDEFGHathisisaverylonlgstringbutitshouldstillhbeenicodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcduldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdVZ456456' $'112312645331323Labecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRStUashiaisrveoylsngbtacabebdhfgjbimklpnorcdgintbusitahobdaecdhfgaijdbcgefjhimklpnorrqustxvw0yz312645978CABFDEaGHithssieavlrylontgsnriugbttioshdulisthllebecnieodndaedddcocedrortecblyecdhfgkijnlmboaIcdLJKOMNRPQUSTkVZnlmboaucdsldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboaVcd5Z45646'
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 $'abbbacbcdcd' $'babcbadbccd'
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 $'abcdefghijklmnopqrstuvwxyzs012345678i9AkBCDEUVZ' $'cabfdeighljkomnrpqustxvwsyz201534867Ai9CkBUDEVZ'
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 $'abcdefabcdghijklmnabcdefghijklmnopqrstuvwxyzw0123456789ABCDEFGHIJKLMNOPQRSTUVZodabcd' $'cabfdecabhdgkijnlmcabfdeighljkomnrpqustxvwwyz201534867B9AECDHFGKIJNLMQOPTRSZUVaoddbc'
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 $'thisisaverythisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeeqnc4%^&&*876tylfrmlskyooifnmwddodffrrehfyj^%*^gbbacbcdcdccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectly' $'ithssieavtryshiaisrveoylsngitrbngiuthtscabfdeighajkcbcqdptrswuvzxyloutdslilebecqn^4%*&&687ltymfrklsoyonifdmwddorffhrejfy*^%b^gcbadbcccdpcdsqrvtuywxuzosldltielbceneodndaedddcocedrortecly'
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 $'abLcdefghijklmnopsqrstuvwxyz0123456789ABCDEFQGHIJKLMNOPQcRSTUVZabbacabLcdefUghijklmnopqrstuvwxabcdefghijklmnoyz0abcdefghijklmnoabcd123456789ABCDEFGHIJKLMNOPQRSTUVZbcdcd' $'Labecdhfgkijnlmsopsqrvtuywx1z0423756A89DBCQEFIGHLJKOMNcPQTRSZUVbabaaccbLfdehUgkijnlmqoptrswuvbxaecdhfgkijnlmzoyb0aecdhfgkijnlmboa1cd423756A89DBCGEFJHIMKLPNOSQRVTUcZbddc'
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 $'athiathisisaverylongstabcdringbutitshouldstillbeencodedanddecodeditshouldstillbeencodedeanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbdsisaverylongstabcdringbutitshouldstillbeencodedanddecodeditshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd' $'hattiashiaisrveoylsngbtarcdgintbusituhosldltielbceneodndaedddcoiedhtsloutdslilebeoncddeneaedddcocedrortecblyecdhfgkijnlmboajcdmklanobbcidsvsayernlotgscabidrbngiuthtsloutdslilebeoncddedancdeeodtdioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcljkomncabbd'
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 $'athisisaverylongstababcbdefghbijklmnopcdringbutitshoadabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylonlgstringbutitwshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcduldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd' $'hatiisvsayernlotgsaabbbcfdebghkijnlmcopidrbngiuthtsdoacabfdeighbjaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGhatiisvsayernloslgitrbngiutstwuhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboaIcdLJKOMNRPQUSTkVZnlmboaucdsldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboacd'
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 $'adabc' $'aadbc'
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 $'HHH' $'HHH'
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 $'abcdefghijklmnopqrstuvAwxyzs012345678i9AkBCDEUVZ' $'cabfdeighljkomnrpqustwvAzxy1s042375698iBAkECDZUV'
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 $'pa' $'pa'
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 $'abLcdefghijklmnopqrstuvwxyz01abcdefghijklmn123456o23456789abLcdefghijklmnopqrsz0I123abcdefghijklmnopqrstabcdefghijklmgnopqrstuvwxyzZ456789ABCDEFGHIJKLMNOPQRSTUVABCDEFGHIJKLMNOPQRSTUVZabtcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDjEFGHIJKLMNOPQRSTUVZcoabcd' $'Labecdhfgkijnlmqoptrswuvzxya01dbcgefjhimkl2n153426o534867b9adLcgefjhimklpnosqrIz0312cabfdeighljkomnrpqastdbcgefjhimklognrpqustxvwZyz645978CABFDEIGHLJKOMNRPQUSTBVAECDHFGKIJNLMQOPTRSZUVtabecdbfagcdjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AjCDGEFJHIMKLPNOSQRVTUoZccabd'
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 $'4abbacbcdcbcbdefghbijklmnopnmwdHbLlddffrrehfyj^%*^&yttcccbnjukfug' $'b4acbadbcccbebdhfgjbimklpnownmbdHdLlfdferryhf%j^&*^tytcccjbnfukug'
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 $'abbacbcdhabcadabcdefghijabrcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZkplmnoabcddefghijklmgnopqrstuvwxyzbathisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdsaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdhdcd' $'babbachcdcabaaddbcgefjhirabecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGhatiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcKIJNLMQOPTRSZUVlkpomncabeddhfgkijglmpnosqrvtuywxazbithssieavlrygonastdbcnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcdsajdhgghuictegafbwwquemumesifaunjikkqssjpbkaadhwwquemumesifaunjikkqssjpbkaddhcd'
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 $'thisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectlyabcdefabcdghijklmnabcdefghijklmnop7qrstuvwxyz0123456789ABCDEFGHIJathisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdKLMNOPQRSTUVZoabcd' $'ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldltielbceneodndaedddcocedrortecalydbcaefdbcighljkamndbcgefjhimklpnor7qustxvw0yz312645978CABFDEIGHtJashiaisrveoylsngbtarcdgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboaKcdNLMQOPTRSZUVboacd'
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 $'athisisaverylongstabcdringbutitshouldstillbexencabcdefghijklmnopqrstuvwxyabcdefabcdghijklmnabcdefghijkdlabccdnddecodeditshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdtjklmnoabcbd' $'hatiisvsayernlotgscabidrbngiuthtsloutdslilxbecencabfdeighljkomnrpqustxvwbyaecdbfagcdjhimklbnaecdhfgkijadlcbcddncdeeodtdioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcktjnlmboadcb'
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 $'4%ttcabLcdefghijklmacbcdhabcdefghijklmgnongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdsaddhjghgicuegtfbawqwemumeadabcdefghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcduifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh56789ABCDEFGHIJKLMNQOPQRSTUVZqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdccbnjukfugad' $'t4%atccbLfdeighljkcmadbcbhaecdhfgkijglmnnotgscabidrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabadshddhjgcgiguebtfqawmweeumaaddbcgefjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVboaucdsifaunjikkqssjpbkaadhwwquemumesifaunjikkqssjpbka5dh867B9AECDHFGKIJNLMPQOSQRVTUrZqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZcabcdcjbnfukaugd'
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 $'hjghgicuegtfbawqwemumeuif4%ttcabLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNQOPQRSTUVZqrstuvwxyz0123456789ABCDEFGIHIJKLMNOPQRSTUVZoabcdccbnjukfugadabdh' $'ghjihgecufgtwbaeqwmmuieu%f4cttLabecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMPQOSQRVTUrZqustxvw0yz312645978CABFDEHGIKIJNLMQOPTRSZUVboaccdncbkjugfuaadhbd'
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 $'abcdefghijklmn123a456o' $'cabfdeighljk1mna23645o'
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 $'1215kyooifnmwddodffrrehfyj^%*^&yt34562313456' $'112y5kioomfndwdfodrfrfeh^yj^%*t&y53436241356'
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 $'abcdefghijklmniopqrstabcdefghijklmgnuvwxyzZ' $'cabfdeighljkimnqoptrscabfdeighljknmgwuvzxyZ'
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 $'abcdefabcdghijklmnab7cdefBghijklmnopqrstuvwxyz012m3456789ABCFGHIJKLMNOPQRSTUVZoabcd' $'cabfdecabhdgkijnlm7abecdgfBjhimklpnosqrvtuywx1z032m645978CABHFGKIJNLMQOPTRSZUVboacd'
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 $'4%^&*876tylfrmlskyooifn13233456mwdddf4%ttcccbnuge3hfy^j^%*^&yttcccbnjukfug' $'^4%8&*t76fyllrmyskioo1fn332534w6mddd%f4cttbccgnuhe3^fy%j^&*^tytcccjbnfukug'
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 $'abcdefghijkllmnopqrstuvwxyzs012345678i9AkBCDEUVZ' $'cabfdeighljknlmqoptrswuvzxy1s042375698iBAkECDZUV'
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 $'addhjghgicuegtfbawqwemumeuifs4%^&*876adabcdefghijabcdefghijklkmnopqrabbbacbcdcdstuvwxyz0123456789ABCDEFGHIJKLMNOPQRhjghgicuegtfbawqwemumeuifsunakjqskjpskabdhSTUVZklmnoabcdtylfrmlskyooifnmwdddffrrehfy^j^%*^&yttcccbnjukfugunaiiikjqskjpskabedh' $'dadghjihgecufgtwbaeqwmmuieu4fs&%^7*8d6acabfdeighbjaecdhfgkijmlkpnoaqrbbbbacccdtdswuvzxy201534867B9AECDHFGKIJNLMQOPjRhgghuictegafbwwquemumesifaunqkjjskkpsdabThSZUVmklanodbcltymfrklsoyonifdmwfddrfrfehjy^*^%y^&cttbccunjukfnguiaijikkqssjpbkahed'
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 $'abcdefghijklmnopqrstuvwxyzs0123456789ABCoDEFGHIJKLMNOPQRSTUVZ' $'cabfdeighljkomnrpqustxvwsyz201534867B9ADCoGEFJHIMKLPNOSQRVTUZ'
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 $'412345' $'241534'
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 $'abLcdefghijklmnopqrstuvwxyz01abcdefghijklmn123456o23456789abLcdefghijklmnopqrsz0I123abcdefghijklmnopqrstabcdefghijklmgnopqrstuvwxyzZ456789ABCDEFGHIJKLMNOPQRSTUVABCDEFGHIJKLMNOPQRSTUVZabtcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDIjEFGHIJKLMNOPQRSTUVZcoabcd' $'Labecdhfgkijnlmqoptrswuvzxya01dbcgefjhimkl2n153426o534867b9adLcgefjhimklpnosqrIz0312cabfdeighljkomnrpqastdbcgefjhimklognrpqustxvwZyz645978CABFDEIGHLJKOMNRPQUSTBVAECDHFGKIJNLMQOPTRSZUVtabecdbfagcdjhimklbnaecdhfgkijnlmqoptrswuvzxy201534867B9AICDFjEIGHLJKOMNRPQUSTcVZboacd'
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
  check 1002 $'athisisaverylongstabcdringbutitshouldstillbexencabcdefghijklmnabcdefghijklmnopqrstabcdefgh4%^&&*87r6tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfugabcbcijklmgnuvwxyzZopqrstuvwxyabcdefabcdghijklmnabcdefghijkdlabccdnddecodeditshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdtjklmnoabcbd' $'hatiisvsayernlotgscabidrbngiuthtsloutdslilxbecencabfdeighljkamndbcgefjhimklpnosqrbtaecdhfg^4%*&&r87y6trlfsmlokyfoiwnmdddrffhrejfy*^%y^&cttbccunjukfbgaccbkijglmvnuywxozZrpqustxvwbyaecdbfagcdjhimklbnaecdhfgkijadlcbcddncdeeodtdioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcktjnlmboadcb'
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
  check 1003 $'adabcdefghijabcdefgh4%^&*876adabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRhjghgicuegtfbawqwemumeuifsunakjqskjpskabdhSTUVZklmnoabcdtylfrmlskyooifnmwdddffrrehfy^j^%*^&yttcccbnjukfugijklmnopqrstuvwx' $'aaddbcgefjhicabfde4gh&%^7*8d6acabfdeighbjaecdhfgkijmlkpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOhQRhjgcgiguebtfqawmweeumfuinsujakkqssjpbkaSdhVTUlZkomncabydtrlfsmlokyfoiwnmdddrffhre^fy%j^&*^tytcccjbnfukiugljkomnrpqustxvw'
  [ $? -eq 0 ] && echo "ok 1003 HEP_OK_TOKEN"
  check 1004 $'4%^&*876tylabcdefghijklmnop4%^&*&ytttcccbnjukfugqrstuvwxyzrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukftabcdefghijklmnabLcdefghijklmnopqrstuvwxyz0124%^&&*87r6tylfrmlskyooifnmw5dddffrrehfyj^%*^&yttcccbnjukfugabcbc3456789ABCDEFGHIJKLMNOPQRSTUVZ123456ohisisaverylongstringbutitsehabcdefghijkababbacbcdcdccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectlyug' $'^4%8&*t76ayldbcgefjhimklpno^4%&&*tytctcncbkjugfusqrvtuywxmzrklsoyonifdmwfddrfrfeh^yj^%*t&yctcncbkjuaftdbcgefjhimklbnadLcgefjhimklpnosqrvtuywx1z0%24&^&7*8tr6fyllrmyskioomfndw5fddrfrfeh^yj^%*t&yctcncbkjugfucab3bc645978CABFDEIGHLJKOMNRPQUST1VZ423o56shiaisrveoylsngitrbngiutetsbhaecdhfgkijaababbccbddcdccrpqustxvwoyzdulistbllneedcoaeddndoecddercocreytlug'
  [ $? -eq 0 ] && echo "ok 1004 HEP_OK_TOKEN"
  check 1005 $'admabcdefghijabcdefghwijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcd' $'madcabfdeighbjaecdhfgjwimklpnosqrvtuywx1z0423756A89DBCGEFtHashiaisrveoylsngitrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabJdIMKLPNOSQRVTUlZkomncabd'
  [ $? -eq 0 ] && echo "ok 1005 HEP_OK_TOKEN"
  check 1006 $'abcdefghthisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectlyijklmnopqrstDEUVZ' $'cabfdetghshiaisrveoylsngitrbngiuthtscabfdeighajkcbcqdptrswuvzxyloutdslilebeoncddedancdeeododcerrlctjyimklpnosqrEtDZUV'
  [ $? -eq 0 ] && echo "ok 1006 HEP_OK_TOKEN"
  check 1007 $'4%^&*876ehfyj^%*addhjghgicuegtabcdefghijkabcdefghijklmnopqrstuvwxyzs0123456789ABCDEFGHIJKLMNOPQRSTUVZlmnopqrstuvwxyzifsunaikjqskjpskabdh^&yttcccbnjukfug' $'^4%8&*e76yhf%j^d*ajdhgghuictegcabfdeighajkdbcgefjhimklpnosqrvtuywx0zs312645978CABFDEIGHLJKOMNRPQUSTlVZomnrpqustxvwiyzufsinaqkjjskkpsdab&h^tytcccjbnfukug'
  [ $? -eq 0 ] && echo "ok 1007 HEP_OK_TOKEN"
  check 1008 $'habcdefghijklmgnopqrstuvwx' $'bhaecdhfgkijglmpnosqrvtuwx'
  [ $? -eq 0 ] && echo "ok 1008 HEP_OK_TOKEN"
  check 1009 $'adabcdefghijabcdefghijklmnopqrstuvwxyaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabedhz01OPQRSTUVZklmnoabc1212314563456' $'aaddbcgefjhicabfdeighljkomnrpqustxvwdyajdhgghuictegafbwwquemumesifaunjikkqssjpbkahed1z0QOPTRSZUVmklano1bc221431356645'
  [ $? -eq 0 ] && echo "ok 1009 HEP_OK_TOKEN"
  check 1010 $'XuDTtLIY' $'DXuLTtIY'
  [ $? -eq 0 ] && echo "ok 1010 HEP_OK_TOKEN"
  check 1011 $'abcdefghijklmn12athisisaathisisaverylongstrinathisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdgbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdv112346356erylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghiathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd6o' $'cabfdeighljk1mnt2ashiaishatiisvsayernlotgsnrihatiisvsayernlotgscabddrgintbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboagcdtbusituhosldltielbceneodndaedddcocedrortecblyecdhfgkijnlmboavcd211634635yernlotgscabidrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighhatiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcljkomncab6bdo'
  [ $? -eq 0 ] && echo "ok 1011 HEP_OK_TOKEN"
  check 1012 $'hjghgicuegtfbawqwemumeuifsunadhabcdefghijklmnopqrstuvwxyabcdefabcdghijklmnabcdefghijklmnopqrstuvkwxyz0123456789AhBCDEFGHIJKLMNOPQRSTUVZoabcd' $'ghjihgecufgtwbaeqwmmuieuufsdnabhaecdhfgkijnlmqoptrswuvaxydbcaefdbcighljkamndbcgefjhimklpnosqrvtuxkw0yz312645978BAhECDHFGKIJNLMQOPTRSZUVboacd'
  [ $? -eq 0 ] && echo "ok 1012 HEP_OK_TOKEN"
  check 1013 $'athisisaverylongstabcdringbuteanddecodedcorrectlybcdefghijklmnoabcdjklmnoabcbd' $'hatiisvsayernlotgscabidrbngeutdancdeeododcerrlctcybfdeighljkomncabkdjnlmboadcb'
  [ $? -eq 0 ] && echo "ok 1013 HEP_OK_TOKEN"
  check 1014 $'habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwabcdefatbcdghijklmnabcdefghijklmnopqrstjuvwxyz0123456789ABCthisisaverylongstringbutitshabcdefghijkabccdpqrstuvwadabcdefghijabcdefgh4%^&*876adabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRhjghgicuegtfbawqwemumeuifsunakjqskjpskabdhSTUVZklmnoabcdtylfrmlskyooifnmwdddffrrehfy^j^%*^&yttcccbnjukfugijklmnopqrstuvwxxyzouldsathisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdtillbeeqncoabbacbcdbcddcorrectlyDEFGHIJKLMNOPQRSTUVZoabcdemumeuifsunaikjqskdjpskabdhawqwemumeuifsunaikjqskjpskabdh' $'bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgtwbaaqwdbcaefctbhdgkijnlmcabfdeighljkomnrpqjstwuvzxy201534867B9AhCtiisvsayernlotgsnriugbttiashdbcgefjhibkadccrpqustavwbdaecdhfgaijdbcgef%h4*^&687aaddbcgefjhicabfdeighljknkmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPjRhgghuictegafbwwquemumesifaunqkjjskkpsdabThSZUVmklanodbcltymfrklsoyonifdmwfddrfrfehjy^*^%y^&cttbccunjukfjgimklpnosqrvtuxwxoyzdultsashiaisrveoylsngbtarcdndiugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcltielbneqacoabbccbcdbcddrortecDlyGEFJHIMKLPNOSQRVTUaZodbcuemumesifaunjikkqspdjaskhbdqawmweeumfuinsukaisjqpkjaskhbd'
  [ $? -eq 0 ] && echo "ok 1014 HEP_OK_TOKEN"
  check 1015 $'15abLcdefadabcdefghijabcdefghijklmnopqrstuvwxyz012345678B9ABCDEFGHNOPQRSTUVZklmnoabcdghijklmnopqrstuvwxyz01abcdefghijklmn123456o23456789ABCDEFGHIJKLMNOPQRSTUVZ3233456' $'a15cbLfdeaaddbcgefjhicabfdeighljkomnrpqustxvw0yz312645B78B9AECDHFGPNOSQRVTUlZkomncabhdgkijnlmqoptrswuvzxya01dbcgefjhimkl2n153426o534867B9AECDHFGKIJNLMQOPTRSZUV3325346'
  [ $? -eq 0 ] && echo "ok 1015 HEP_OK_TOKEN"
  check 1016 $'thisisaverylongstringabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZodabcdedanddecodedcorrectly' $'ithssieavlrygonrstgincabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZbdaecdndaedddcocedrortecly'
  [ $? -eq 0 ] && echo "ok 1016 HEP_OK_TOKEN"
  check 1017 $'Ycabcdefg23456o' $'aYcdbcgef423o56'
  [ $? -eq 0 ] && echo "ok 1017 HEP_OK_TOKEN"
  check 1018 $'12124%^&u*876t*adabdcdefghijabcdefghijklmnopqrstuvwxyz01OPQRSTUVZklmnoabcdcbnjukfug34563456' $'112%24u^&7*8*6taadcbdfdeighbjaecdhfgkijnlmqoptrswuvzxyO01RPQUSTkVZnlmboaccdjbnfuk3ug6455346'
  [ $? -eq 0 ] && echo "ok 1018 HEP_OK_TOKEN"
  check 1019 $'abbacabLcdefUghijklmnopqrstuvwxabcdefghijklmnoyz0123456789ABCDEFGHIJKLMCNOPQRSTUVZbcdcd' $'babaaccbLfdehUgkijnlmqoptrswuvbxaecdhfgkijnlmzoy201534867B9AECDHFGKIJCLMPNOSQRVTUcZbddc'
  [ $? -eq 0 ] && echo "ok 1019 HEP_OK_TOKEN"
  check 1020 $'addhjghgicuegtfbawqwemumeuif12123145634sunaikjqskjpskabdh' $'dadghjihgecufgtwbaeqwmmuieu2f1312514463nsukaisjqpkjaskhbd'
  [ $? -eq 0 ] && echo "ok 1020 HEP_OK_TOKEN"
  check 1021 $'addhjghgicuegtfbawqwemumeuin4%^&*876tylrmlskyooifnmwdddffrrehfyjj^%*^&yttcccbnjukfugqskjpskabedh' $'dadghjihgecufgtwbaeqwmmuieu%n4*^&687ltylrmyskioomfndwdfdferryhf^jj^%*t&yctcncbkjugfukqssjpbkahed'
  [ $? -eq 0 ] && echo "ok 1021 HEP_OK_TOKEN"
  check 1022 $'habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoaVbcdemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh' $'bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgtwbaaqwdbcaefdbcighljkamndbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUaZocVbmdeeumfuinsukaisjqpkjaskhbdqawmweeumfuinsukaisjqpkjaskhbd'
  [ $? -eq 0 ] && echo "ok 1022 HEP_OK_TOKEN"
  check 1023 $'Mvee' $'eMve'
  [ $? -eq 0 ] && echo "ok 1023 HEP_OK_TOKEN"
  check 1024 $'abcdefghijklmnopqrstuvwxyz0123456789AB4%ttcccbnjabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdukfugCDEFGHIJKLMNOPQRSTUVaddhjghgicuegtfbawqwemumeuinaikjqskjpskabedhZ' $'cabfdeighljkomnrpqustxvw0yz3126459784ABt%tcccjbncabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZcabkdugfuECDHFGKIJNLMQOPTRSaUVhddhjgcgiguebtfqawmweeumnuikaisjqpkjaskdbehZ'
  [ $? -eq 0 ] && echo "ok 1024 HEP_OK_TOKEN"
  check 1025 $'adabcdefghijabcdefghijklkmnopqrstuvwxyz012345678adabcdefghijabcdefghijklmnopqrstuvwxVZkathisislaverylongstabcdmnoabcdjklmnoabcbdlmnoabcd' $'aaddbcgefjhicabfdeighljknkmqoptrswuvzxy201534867aaddbcgefjhicabfdeighljkomnrpqustxvwkVZhatiisaslrveoylsngbtamcdanodbcljkomncablbdomncabd'
  [ $? -eq 0 ] && echo "ok 1025 HEP_OK_TOKEN"
  check 1026 $'adabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZkathisislaverytlongstabcdmnoabcdjklmnoabcbdlmn' $'aaddbcgefjhicabfdeighljknkmqoptrswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVtkashiliseavtrynlotgscabndmboajcdmklanobbcmdln'
  [ $? -eq 0 ] && echo "ok 1026 HEP_OK_TOKEN"
  check 1027 $'abcdefabcdghijklmna6789ABCFGHIJKLMNOPQRSTUVZoabcd' $'cabfdecabhdgkijnlm7a6A89FBCIGHLJKOMNRPQUSToVZcabd'
  [ $? -eq 0 ] && echo "ok 1027 HEP_OK_TOKEN"
  check 1028 $'athisisaverylongstrinabbacbcdbcdathisisaverylongstabcdrddefghijklmnoabcd' $'hatiisvsayernlotgsnribabbacbcdacdithssieavlrygonastdbcdrdgefjhimklanodbc'
  [ $? -eq 0 ] && echo "ok 1028 HEP_OK_TOKEN"
  check 1029 $'9abLcd3efghijklmnopqrstuvwxyz0123456789ABMCDEFGHIJKLMNOPQRSTUVZ' $'b9adLcf3eighljkomnrpqustxvw0yz312645978MABECDHFGKIJNLMQOPTRSZUV'
  [ $? -eq 0 ] && echo "ok 1029 HEP_OK_TOKEN"
  check 1030 $'4%^&u*876t*ylfrmlskyoabcdefg23456ojklmopqrstuvwxyz01OPQRSTUVZklmnoabcdcbnjukfug' $'^4%*&u687yt*rlfsmlokycabfde3g2645kojolmrpqustxvw0yzP1OSQRVTUlZkomncabbdcunjukfg'
  [ $? -eq 0 ] && echo "ok 1030 HEP_OK_TOKEN"
  check 1031 $'adbbacbcdc' $'badcbadbcc'
  [ $? -eq 0 ] && echo "ok 1031 HEP_OK_TOKEN"
  check 1032 $'4%^&&*876tylfrmlskyooifnmwdabLcdefghijklmnopsqrstuvwxyz0123addhjghgicuegtf1212313456bawqwemumeuinaikjqskjpskqabedh456789ABCDEFQGHIJKLMNOPQcRSTUVZdodffrrehfyj^%*^&yttcccjbnjukfthisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectlyug' $'^4%*&&687ltymfrklsoyonifdmwLabecdhfgkijnlmsopsqrvtuywx1z0a23hddhjgcgigue1tf221331645wbaeqwmmuieuinaqkjjskkpsbqahed645978CABFDEHQGKIJNLMQOPScRVTUoZdfdferryhf%j^&*^tytcccnjbkjuhftiisvsayernlotgsnriugbttiashdbcgefjhibkadccrpqustxvwoyzdulistbllneedcoaeddndoecddercocreytlug'
  [ $? -eq 0 ] && echo "ok 1032 HEP_OK_TOKEN"
  check 1033 $'thisisaverylongstringbutitshabtcdefpqrstuvwxyzouldstilylbeeqncodedanddecodedcorrectlyabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz012m3456789ABCDEFGHIJKLMNOPQRSTUVZoabcd' $'ithssieavlrygonrstgintbusitbhadtcpefsqrvtuywxuzosldltibylqeeoncddedancdeeododcerrlctbyaecdbfagcdjhimklbnaecdhfgkijnlmqoptrswuvzxy2014m3756A89DBCGEFJHIMKLPNOSQRVTUaZodbc'
  [ $? -eq 0 ] && echo "ok 1033 HEP_OK_TOKEN"
  check 1034 $'HbLadabcdefghijabcdefghijklmnopqrstuvwxl' $'LHbaaddbcgefjhicabfdeighljkomnrpqustxvwl'
  [ $? -eq 0 ] && echo "ok 1034 HEP_OK_TOKEN"
  check 1035 $'habcdefghijklmgnopqrstuvwxyzbsawqwemumeathisisaverylongstabcdrdingbuabcdefghijklmn123a456otitsho13233abLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZ456uldstillbectlybcdefghijklmnoabcdskjpskabdh' $'bhaecdhfgkijglmpnosqrvtuywxszbqawmweeumhatiisvsayernlotgscabddrginabudbcgefjhimkl2n143ao56ttiosh213a33cbLfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUST4VZu56sldltielblctcybfdeighljkomncabkdssjpbkadh'
  [ $? -eq 0 ] && echo "ok 1035 HEP_OK_TOKEN"
  check 1036 $'habcdefghijklmgnopqrstuvwuxyzbawqwemumeuh' $'bhaecdhfgkijglmpnosqrvtuxwubyzqawmweeumuh'
  [ $? -eq 0 ] && echo "ok 1036 HEP_OK_TOKEN"
  check 1037 $'1212314563' $'1121236453'
  [ $? -eq 0 ] && echo "ok 1037 HEP_OK_TOKEN"
  check 1038 $'adabcdefj51214%^&&*876tylfrmlskyooifnmwddodffrrehfyj^%*^&yt3456ghijabc' $'aaddbcjef251%14&^&7*8y6trlfsmlokyfoiwnmoddfdferryhf%j^&*^3yt645ighbjac'
  [ $? -eq 0 ] && echo "ok 1038 HEP_OK_TOKEN"
  check 1039 $'athisisaverylongstababcbdefghbijkldcorrectlybcdefghijklmnoabcd' $'hatiisvsayernlotgsaabbbcfdebghkijcldrortecblyecdhfgkijnlmboacd'
  [ $? -eq 0 ] && echo "ok 1039 HEP_OK_TOKEN"
  check 1040 $'a4u%^&*876tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfugbcdefghijklmgnopqrstuvwxyz' $'ua4&%^7*8y6trlfsmlokyfoiwnmdddrffhrejfy*^%y^&cttbccunjukfcgbfdeighljknmgqoptrswuvzxy'
  [ $? -eq 0 ] && echo "ok 1040 HEP_OK_TOKEN"
  check 1041 $'ANHbWTTWvF' $'HANTbWvTWF'
  [ $? -eq 0 ] && echo "ok 1041 HEP_OK_TOKEN"
  check 1042 $'4%^&&*876tylfrmlskyooifnmwddodffrrelhfyj^%*^&yttcccbnjukfug' $'^4%*&&687ltymfrklsoyonifdmwddorfflreyhf%j^&*^tytcccjbnfukug'
  [ $? -eq 0 ] && echo "ok 1042 HEP_OK_TOKEN"
  check 1043 $'4%^&&*8y76tylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfug' $'^4%*&&78yy6trlfsmlokyfoiwnmdddrffhrejfy*^%y^&cttbccunjukfg'
  [ $? -eq 0 ] && echo "ok 1043 HEP_OK_TOKEN"
  check 1044 $'athisiisaverylongstrinathisisaverylongstabcaddhjghgibcuegtf1212313456bawqwemumeuinaikjqskjpskqabedhdrddefghijklmnoabcd' $'hatiisaisrveoylsngitrtnashiaisrveoylsngbtadcajdhgghcibgue1tf221331645wbaeqwmmuieuinaqkjjskkpsbqahedddrfdeighljkomncabd'
  [ $? -eq 0 ] && echo "ok 1044 HEP_OK_TOKEN"
  check 1045 $'abcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789thisisaverylongstringbutitshabcdefghijkabccdpqrstuvwxyzouldstillbeencod1212314563edanddecodedcorrectlyabcdefabcdghijklmnabcdefghijklmnop7qrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdABCDEFGHIJKLMNOPQRSTUVZodabcd' $'cabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdsqrvtuywxuzosldltielbcen1od221431356aeddndoecddercocreytlcabfdecabhdgkijnlmcabfdeighljkomnqp7trswuvzxy201534867B9AECDHFGKIJNLMQOPTRSZUVboaAcdDBCGEFJHIMKLPNOSQRVTUdZocabd'
  [ $? -eq 0 ] && echo "ok 1045 HEP_OK_TOKEN"
  check 1046 $'athisisaverylongstabcdringbutitshouldstillbeencabcdefghijklmnopqrstuvwxyabcdefabcdghijklmnabcdefghijkdlabccdnddecodeditshouldstillbeencodedanddecodedcorrectlybcdefgabcdefghijklmnopqrstabcdefghijklmgnuvwxyzZhijklmnoabcdtjklmnoabcbd' $'hatiisvsayernlotgscabidrbngiuthtsloutdslilebeancdbcgefjhimklpnosqrvtuywxcabfdecabhdgkijnlmcabfdeighdjkbladccdndoecddesituhosldltielbceneodndaedddcocedrortecblyecdafgdbcgefjhimklpnosqrbtaecdhfgkijglmvnuywxhzZkijnlmboatcdljkomncabbd'
  [ $? -eq 0 ] && echo "ok 1046 HEP_OK_TOKEN"
  check 1047 $'4%^&&*876t8ylfrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfug' $'^4%*&&687yt8rlfsmlokyfoiwnmdddrffhrejfy*^%y^&cttbccunjukfg'
  [ $? -eq 0 ] && echo "ok 1047 HEP_OK_TOKEN"
  check 1048 $'12512314563' $'51231251463'
  [ $? -eq 0 ] && echo "ok 1048 HEP_OK_TOKEN"
  check 1049 $'habcdefgaddhjghgicuegtf1212313456bawqwemumeu12123145634inaikjqskjpskqabedhhijklmgnopqrstuvwpxyzbsawqwemumenaikjqskjpskabdh' $'bhaecdafghddhjgcgigue1tf221331645wbaeqwmmu1eu221431356n4ikaisjqpkjqskeabhdhkijglmpnosqrvtuxwpbyzwsaeqwmmuaenjikkqssjpbkadh'
  [ $? -eq 0 ] && echo "ok 1049 HEP_OK_TOKEN"
}

hep_chunk_0021() {
  check 1050 $'abLcdefghijklmnopqrstuvABCDEFGHIJKLMNOPQRSTUV' $'LabecdhfgkijnlmqoptrsAuvDBCGEFJHIMKLPNOSQRVTU'
  [ $? -eq 0 ] && echo "ok 1050 HEP_OK_TOKEN"
  check 1051 $'abbacbcdhabcadabcdefghijabrcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZkplmnoabcddefghijklmgnopqrstuvwxyzbathisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdsaddhjghgicuegtfbawqwemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdhdcd1212314563' $'babbachcdcabaaddbcgefjhirabecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGhatiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcKIJNLMQOPTRSZUVlkpomncabeddhfgkijglmpnosqrvtuywxazbithssieavlrygonastdbcnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcdsajdhgghuictegafbwwquemumesifaunjikkqssjpbkaadhwwquemumesifaunjikkqssjpbkaddh1cd221431356'
  [ $? -eq 0 ] && echo "ok 1051 HEP_OK_TOKEN"
  check 1052 $'YGsOGZacb' $'sYGZOGbac'
  [ $? -eq 0 ] && echo "ok 1052 HEP_OK_TOKEN"
  check 1053 $'thisisaverylongstringbutitshabcdefghijkabccdpqitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdtillbeeqncodedanddecodedcorrectly' $'ithssieavlrygonrstgintbusitbhaecdhfgkijcabpcdtqioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcltielbneqdcoaeddndoecddercocreytl'
  [ $? -eq 0 ] && echo "ok 1053 HEP_OK_TOKEN"
  check 1054 $'thisisaverylongstringbutitsehabcjkababbacbcdcdccdpqrstuvwxyzouldstillbeencodedanddecodedcorrectly' $'ithssieavlrygonrstgintbusitaehjbcbkababbacccdcdcqdptrswuvzxyloutdslilebeoncddedancdeeododcerrlcty'
  [ $? -eq 0 ] && echo "ok 1054 HEP_OK_TOKEN"
  check 1055 $'4%^&*876tyrlrmlskooitcccbnjukfug' $'^4%8&*t76lyrlrmosktoicccjbnfukug'
  [ $? -eq 0 ] && echo "ok 1055 HEP_OK_TOKEN"
  check 1056 $'addhjghgicuegtf1212313456bawq1wemumeuinaikjqsk4%^&*876tylrmlskyooifnmwdddffrrehfyj^%*^&yttcccbnjukfthisisaverylongstringbutitsehabcdefghijkababbacbcdcdccdpqrstuvwxyzouldstillbeencodedanddecodedcororectlyugjpskqabedh' $'dadghjihgecufgt112123534a6b1wqmweeumnuikaisjq%k4*^&687ltylrmyskioomfndwdfdferryhf%j^&*^tytcccjbnfukithssieavlrygonrstgintbusitaehdbcgefjhibkababbacccdcdcqdptrswuvzxyloutdslilebeoncddedancdeeododcrroteculypgjqskeabdh'
  [ $? -eq 0 ] && echo "ok 1056 HEP_OK_TOKEN"
  check 1057 $'123athisisaverylongstrinathisisaverabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZcoabcdylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdgefghiijklmnoabcdgbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd456' $'312hatiisvsayernlotgsnrihatiisvsaaerdbcaefdbcighljkamndbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTUoZccabldygonastdbcirdbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybedghfgjiimklanodbcugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbc645'
  [ $? -eq 0 ] && echo "ok 1057 HEP_OK_TOKEN"
  check 1058 $'4u%^&*876tylfrmlsky^ooifnmwdddffrrehfyj^%*^&yttcccbnjukfug' $'%4u*^&687ltymfrklsoy^foiwnmdddrffhrejfy*^%y^&cttbccunjukfg'
  [ $? -eq 0 ] && echo "ok 1058 HEP_OK_TOKEN"
  check 1059 $'14%^&u*876t*ylfrmlskyoabcdefg23456ojklmopqrstuvwxyz01OPQRSTUVZklmnoabcdcbnjukfug211234563456' $'%14u^&7*8*6tfyllrmyskboaecd2fg534j6omklqoptrswuvzxyO01RPQUSTkVZnlmboaccdjbnfuk2ug21153446356'
  [ $? -eq 0 ] && echo "ok 1059 HEP_OK_TOKEN"
  check 1060 $'habcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwabcdefatbcdghijklmnabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskHbLadabcdefghijabcdefghijklmnopqrstuvwxldh' $'bhaecdhfgkijglmpnosqrvtuywxszbdadghjihgecufgtwbaaqwdbcaefctbhdgkijnlmcabfdeighljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZcabmdeeumfuinsukaisjqpkjaskhbdqawmweeumfuinsukaisjqpkjHskabLbdaecdhfgaijdbcgefjhimklpnosqrvtulwxdh'
  [ $? -eq 0 ] && echo "ok 1060 HEP_OK_TOKEN"
  check 1061 $'thisisaverylongstringbutitshabtcdefpqrxyzouldstilylbeeqncodedanddecodedcorrectlyabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz012m3456789ABCDEFGHIJKLMNOPQRSTUVZoabcd' $'ithssieavlrygonrstgintbusitbhadtcpefxqroyzdulistllyebecqneodndaedddcocedrortecalydbcaefdbcighljkamndbcgefjhimklpnosqrvtuywx1z032m645978CABFDEIGHLJKOMNRPQUSToVZcabd'
  [ $? -eq 0 ] && echo "ok 1061 HEP_OK_TOKEN"
  check 1062 $'abLcdefghijklmnopqr4%ttcabLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNQOPQRSTUVZqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdccbnjukfugadstuvwxabcdefghijklmnoyz0123456789ABCDEFGHIJKLMNOPQRSTUVZ' $'Labecdhfgkijnlmqop%r4cttLabecdhfgkijnlmqoptrswuvzxy201534867B9AECDHFGKIJNLMPQOSQRVTUrZqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZcabcdcjbnfukaugtdswuvbxaecdhfgkijnlmzoy201534867B9AECDHFGKIJNLMQOPTRSZUV'
  [ $? -eq 0 ] && echo "ok 1062 HEP_OK_TOKEN"
  check 1063 $'abcdehabcdefghijklmgnopqrstuvwxyzbawqwemumeuhhijklmn123456o' $'cabhdecabfdeighljknmgqoptrswuvzxywbaeqwmmuheujhimkl2n15346o'
  [ $? -eq 0 ] && echo "ok 1063 HEP_OK_TOKEN"
  check 1064 $'athisiisaveryladabcdefghijabcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectl51212313456ybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcdongstrinathisisaverylongstabcdrddefghijklmnoabcd' $'hatiisaisrveaylbdaecdhfgaijdbcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFtHashiaisrveoylsngitrbngiuthtsloutdslilebeoncddedancdeeododcerrlct251312413y56dbcgefjhimklanodbcKIJNLMQOPTRSZUVmklanodbcgonrstainithssieavlrygonastdbcdrdgefjhimklanodbc'
  [ $? -eq 0 ] && echo "ok 1064 HEP_OK_TOKEN"
  check 1065 $'abLcdefghiHjklmnopqrstuvwxyz0123456789ABCDEFadabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRhjghgicuegtfbawqwemumeuifsunakjqskjpskabdhSTUVZklmnotabcdGHIJKLMNOPQcRSTUVZ' $'LabecdhfgjiHmklpnosqrvtuywx1z0423756A89DBCaEFbdaecdhfgaijdbcgefjhikklomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQghjihgecufgtwbaeqwmmuieuufsknasjqpkjaskhbdUSTkVZnlmaotdbcIGHLJKOMNcPQTRSZUV'
  [ $? -eq 0 ] && echo "ok 1065 HEP_OK_TOKEN"
  check 1066 $'abLcdefghijklmnopqrstuvwxyz01abcdefghijklmn123456o23456789ABCDEFGHI51214%^&&123456thisisaverylongstringbutitshabtcdefghijkabccdpqrstuvwxyzouldstilylbeeqncodedanddecodedcorrectlyabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz012m3456789ABCDEFGHIJKLMNOPQRSTUVZoabcd*876tylfrmlskyooifnmwddodffrrehfyj^%*^&yt3456JKLMNOPQRSTUVZ' $'Labecdhfgkijnlmqoptrswuvzxya01dbcgefjhimkl2n153426o534867B9AECDHFG1I5421&%^2&1534h6tiisvsayernlotgsnriugbttiashcbtfdeighajkcbcqdptrswuvzxyloutdsyilelbneqdcoaeddndoecddercocreytlcabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yzm12534867B9AECDHFGKIJNLMQOPTRSZUVboa*cd687ltymfrklsoyonifdmwddorffhrejfy*^%y^&4t3J56MKLPNOSQRVTUZ'
  [ $? -eq 0 ] && echo "ok 1066 HEP_OK_TOKEN"
  check 1067 $'4%^&*876adabcdefghijabcdefghijklkmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRhjghgicuegtfbawqwemumeuifsunakjqskjpskabdhSTUVZklmnoabcdtylfthisisaverylongstringbutitshabtcdefpqrxyzouldstilylbeeqncodedanddecodedcorrectlyabcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz012m3456789ABCDEFGHIJKLMNOPQRSTUVZoabcdrmlskyooifnmwdddffrrehfy^j^%*^&yttcccbnjukfug' $'^4%8&*a76bdaecdhfgaijdbcgefjhikklomnrpqustxvw0yz312645978CABFDEIGHLJKOMNRPQghjihgecufgtwbaeqwmmuieuufsknasjqpkjaskhbdUSTkVZnlmboatcdfylithssieavlrygonrstgintbusitbhadtcpefxqroyzdulistllyebecqneodndaedddcocedrortecalydbcaefdbcighljkamndbcgefjhimklpnosqrvtuywx1z032m645978CABFDEIGHLJKOMNRPQUSToVZcabmdrklsoyonifdmwfddrfrfehjy^*^%y^&cttbccunjukfg'
  [ $? -eq 0 ] && echo "ok 1067 HEP_OK_TOKEN"
  check 1068 $'abcdhabcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwabcdefatbcdghijklmnabcdefghijklmnopqrstuvwxyz0123456a789ABCDEFGHIJKLMNOPQRSTUVZoabcdemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdhefghijYcYXklmno' $'cabadhdbcgefjhimklognrpqustxvwbyzdsajdhgghuictegafbwwqcabfdebatgcdjhimklbnaecdhfgkijnlmqoptrswuvzxy20153476aA89DBCGEFJHIMKLPNOSQRVTUaZodbcuemumesifaunjikkqssjpbkaadhwwquemumesifaunjikkqssjpbkaedhhfgYijXcYmklno'
  [ $? -eq 0 ] && echo "ok 1068 HEP_OK_TOKEN"
  check 1069 $'habcdefghijklmgnopqrstuvwxyzbsawqwemumeath4abbacbcdcbcbdefghbijklmnopnmwdHbLlddffrrehfyj^%*^&yttcccbnjukfugisisaverylongstabcdrdingbutitshouldstillbectlybcdefghijklmnoabcdskjpskabdh' $'bhaecdhfgkijglmpnosqrvtuywxszbqawmweeumhatb4acbadbcccbebdhfgjbimklpnownmbdHdLlfdferryhf%j^&*^tytcccjbnfukiugssieavlrygonastdbcirdbngiuthtsloutdslilcbeytldbcgefjhimklanodbcjskkpsdabh'
  [ $? -eq 0 ] && echo "ok 1069 HEP_OK_TOKEN"
  check 1070 $'abLcdefghiaddhjghgicuegtf1212313456bawqwemumeuinaikjqskjpskqabedhjkl' $'Labecdhfgdiajdhgghuicteg2f1312413b56qawmweeumnuikaisjqpkjqskeabjdhkl'
  [ $? -eq 0 ] && echo "ok 1070 HEP_OK_TOKEN"
  check 1071 $'addhjqghgicuegtfbawqwemumeuifsunaiakjqskjpskabedh' $'dadqhjgghuictegafbwwquemumesifaunkiasjqpkjaskdbeh'
  [ $? -eq 0 ] && echo "ok 1071 HEP_OK_TOKEN"
  check 1072 $'abcdefghijklmgnpopqrstuvwx4%^&*876tylrmlskooifabcbdefghbijklmnopnmwdddffrrehfyj^%*^&yttcccbnjukfugyz' $'cabfdeighljknmgpposqrvtu4wx&%^7*8y6tmlrklsioobfadcbgefihbljkomnmpndwdfdferryhf%j^&*^tytcccjbnfukyugz'
  [ $? -eq 0 ] && echo "ok 1072 HEP_OK_TOKEN"
  check 1073 $'abcdefghi4%^&u*876t*ylfrmlskyoabcdefg23456ojklmopqrstuvwxyz01OPQRSTUVZklmnoabcdcbnjukfugj' $'cabfdeigh^4%*&u687yt*rlfsmlokycabfde3g2645kojolmrpqustxvw0yzP1OSQRVTUlZkomncabbdcunjukfgj'
  [ $? -eq 0 ] && echo "ok 1073 HEP_OK_TOKEN"
  check 1074 $'abLcdefghijklmvnopsqrstuvwxyz0123456789ABCDEFQGHIJKLMNOPQcRSTUVZ' $'Labecdhfgkijvlmpnorsqustxvw0yz312645978CABFDEHQGKIJNLMQOPScRVTUZ'
  [ $? -eq 0 ] && echo "ok 1074 HEP_OK_TOKEN"
  check 1075 $'abLcdefghijklmnopqrstuvwxyz012b3456789ABCDEFGHIJKLMNOP3QRSTUVZ' $'Labecdhfgkijnlmqoptrswuvzxy2014b3756A89DBCGEFJHIMKLPNOR3QUSTVZ'
  [ $? -eq 0 ] && echo "ok 1075 HEP_OK_TOKEN"
  check 1076 $'abcdhabcdefghijklmgnopqrstuvwxyzbsaddhjghgicuegtfbawqwabcdefatbcdghijklmnabcdefghijklmnopqrstuvwxyz0123456a789ABCDEFGHIJKLMNOPQRSTUVZoabcdemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdhefghijYcYXklgmno' $'cabadhdbcgefjhimklognrpqustxvwbyzdsajdhgghuictegafbwwqcabfdebatgcdjhimklbnaecdhfgkijnlmqoptrswuvzxy20153476aA89DBCGEFJHIMKLPNOSQRVTUaZodbcuemumesifaunjikkqssjpbkaadhwwquemumesifaunjikkqssjpbkaedhhfgYijXcYgklomn'
  [ $? -eq 0 ] && echo "ok 1076 HEP_OK_TOKEN"
  check 1077 $'athisisaverylongstabcdringbutitshouldstillbeencodedanddecodedcorrectlybcdefghiathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrecabLcdefghijklmnopqrstuvwxyz012b3456789ABVZtlybcdefghijklmnoabcdjklmnoabcbd' $'hatiisvsayernlotgscabidrbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighhatiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreLabecdhfgkijnlmqoptrswuvzxy2014b3756A89ZBVytldbcgefjhimklanodbcljkomncabbd'
  [ $? -eq 0 ] && echo "ok 1077 HEP_OK_TOKEN"
  check 1078 $'sO' $'sO'
  [ $? -eq 0 ] && echo "ok 1078 HEP_OK_TOKEN"
  check 1079 $'habcdefghijdklmgnopqrstu' $'bhaecdhfgdijmklognrpqust'
  [ $? -eq 0 ] && echo "ok 1079 HEP_OK_TOKEN"
  check 1080 $'4%^lmnopqrstuvwxyz01OPQRSTUVZklmnoabcdcbnjukfug' $'^4%nlmqoptrswuvzxyO01RPQUSTkVZnlmboaccdjbnfukug'
  [ $? -eq 0 ] && echo "ok 1080 HEP_OK_TOKEN"
  check 1081 $'athisisaverylongstabcdringbutitshoulpdstillbeencodedanddecodedcorrectlybabcdefghijklmnabcdefghijklmnopqrstuvwxyz0123456789Aoabcdjklmnoabcbd' $'hatiisvsayernlotgscabidrbngiuthtslouspdltielbceneodndaedddcocedrortecblycabfdeighljkamndbcgefjhimklpnosqrvtuywx1z0423756A89boajcdmklanobbcd'
  [ $? -eq 0 ] && echo "ok 1081 HEP_OK_TOKEN"
  check 1082 $'athisisaverylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlabcdefabcdghijklmnabcdefghijklmhjghgicuegtfbawqweabccdmumeuifsunakjqskjpskabdhdabcdoabcd' $'hatiisvsayernlotgscabddrgintbusituhosldltielbceneodndaedddcocedrortecblaecdbfagcdjhimklbnaecdhfgkijhlmhjgcgiguebtfqawawecbcudmumesifaunqkjjskkpsdabahddbcboacd'
  [ $? -eq 0 ] && echo "ok 1082 HEP_OK_TOKEN"
  check 1083 $'abcgdefghijklimnop' $'cabegdhfgkijmlipno'
  [ $? -eq 0 ] && echo "ok 1083 HEP_OK_TOKEN"
  check 1084 $'abLcdefghijklmnoTUVZ' $'LabecdhfgkijnlmUoTVZ'
  [ $? -eq 0 ] && echo "ok 1084 HEP_OK_TOKEN"
  check 1085 $'habathisislaverylongstabcdmnoabcdjklmnoabcbdcdefghijklmgnopqnrstuvwxyzabcdefghijklmnojghgicuegtfbawqwemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpsikabdh' $'bhahatiisaslrveoylsngbtamcdanodbcljkomncabcbdfdeighljknmgqopsnrvtuywxbzaecdhfgkijnlmgojihgecufgtwbaeqwmmuieuufsinaqkjjskkpsdabwhaeqwmmuieuufsinaqkjjskipsbkadh'
  [ $? -eq 0 ] && echo "ok 1085 HEP_OK_TOKEN"
  check 1086 $'1231456' $'3125146'
  [ $? -eq 0 ] && echo "ok 1086 HEP_OK_TOKEN"
  check 1087 $'123athisisaverylongstrinathisisa13233456verylongstabcdrdingbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdgbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcd456' $'312hatiisvsayernlotgsnrihatiis1sa332534e6vlrygonastdbcirdbngiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncabbdgiuthtsloutdslilebeoncddedancdeeododcerrlctcybfdeighljkomncab5d46'
  [ $? -eq 0 ] && echo "ok 1087 HEP_OK_TOKEN"
  check 1088 $'1HbLadabcdefghijabcdefghijklmnopqrstuvwxl2512314563' $'b1HdLacabfdeighbjaecdhfgkijnlmqoptrswuv2xl251431356'
  [ $? -eq 0 ] && echo "ok 1088 HEP_OK_TOKEN"
  check 1089 $'abLcdefabLcdefghiHjklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQcRSTUVZyz0123456789ABCDEFQGHIJKLMNOPQcRSTUVZ' $'LabecdbfadLcgefHhiljkomnrpqustxvw0yz312645978CABFDEIGHLJKOMNcPQTRSZUV0yz312645978CABFDEHQGKIJNLMQOPScRVTUZ'
  [ $? -eq 0 ] && echo "ok 1089 HEP_OK_TOKEN"
  check 1090 $'thisisaverylongstringbutitshouldadmabcdefghijabcdefghwijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcdddecodedcorrectly' $'ithssieavlrygonrstgintbusituhoaldadmdbcgefjhicabfdewghkijnlmqoptrswuvzxy201534867B9AECDHFGhatiisvsayernlotgsnriugbttioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcKIJNLMQOPTRSZUVmklanodbcedddcocedrortecly'
  [ $? -eq 0 ] && echo "ok 1090 HEP_OK_TOKEN"
  check 1091 $'athisisaverylongstabcdringbabbacabLcdefUghijklmnopqrstuvwxabcdefghijklmnoyz0123456789ABCDEFGHIJKLMCNOPQRSTUVZbcdcdodeditshouldstillbeencodedanddecodedcorrectlybcdefghijklmnoabcdtjklmnoabcbd' $'hatiisvsayernlotgscabidrbngbabaaccbLfdehUgkijnlmqoptrswuvbxaecdhfgkijnlmzoy201534867B9AECDHFGKIJCLMPNOSQRVTUcZbddceodtdioshdulistbllneedcoaeddndoecddercocreytldbcgefjhimklanodbcktjnlmboadcb'
  [ $? -eq 0 ] && echo "ok 1091 HEP_OK_TOKEN"
  check 1092 $'abcdhabcdefghijklmgnopqrstuvwxyzbsaddhjghgicyuegtfbawqwabcdefatbcdghijklmnabcdefghijklmnopqrstuvwxyz0123456a789ABCDEFGHIJKLMNOPQRSTUVZoabcdemumeuifsunaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdhefghijYcYXklmno' $'cabadhdbcgefjhimklognrpqustxvwbyzdsajdhgghyicguebtfqawbwaecdtfadbcighljkamndbcgefjhimklpnosqrvtuywx1z0423a56978CABFDEIGHLJKOMNRPQUSToVZcabmdeeumfuinsukaisjqpkjaskhbdqawmweeumfuinsukaisjqpkjaskhbdgefjhiYYclXkomn'
  [ $? -eq 0 ] && echo "ok 1092 HEP_OK_TOKEN"
  check 1093 $'4%4%^&&*876tylfrmlskyooifnmwddodffrrehfyj^%*^g^&*&ytttcccbnjukfug' $'44%&%^8&*t76fyllrmyskioomfndwdfodrfrfeh^yj^%*&g^y*&tttcccjbnfukug'
  [ $? -eq 0 ] && echo "ok 1093 HEP_OK_TOKEN"
  check 1094 $'athisisaverylongstabcdringbutitshouldstillbeencabcdefghijklmnopqrstuvwxyabcdefabcdghijklmnabcdefghijkdlabccdnddecodeditshouldstillbeencodedanddecodedcorrectlybcdefgabcdefghijklmnopqrstabcdefghijkllmgnuvwxyzZhijklmnoabcdtjklmnoabcbd' $'hatiisvsayernlotgscabidrbngiuthtsloutdslilebeancdbcgefjhimklpnosqrvtuywxcabfdecabhdgkijnlmcabfdeighdjkbladccdndoecddesituhosldltielbceneodndaedddcocedrortecblyecdafgdbcgefjhimklpnosqrbtaecdhfgkijmllugnxvwZyzjhimklanodbcktjnlmboadcb'
  [ $? -eq 0 ] && echo "ok 1094 HEP_OK_TOKEN"
  check 1095 $'abcdefabcdghijklmnabcdefghijklmnopqrstuvwxyz012m34567habcdefgaddhjghgicuegtf1212313456bawqwemumeuinaikjqskjpskqabedhhijklmgnopqrstuvwxyzbsawqwemumenaikjqskjpskabdh89ABCDEFGHIJKLMNOPQRSTUVZoabcd' $'cabfdecabhdgkijnlmcabfdeighljkomnrpqustxvw0yzm12534h67cabfdedgajdhgghuicteg2f1312413b56qawmweeumnuikaisjqpkjqskeabhdhkijglmpnosqrvtuywxszbqawmweeuminaqkjjskkpsdab9h8CABFDEIGHLJKOMNRPQUSToVZcabd'
  [ $? -eq 0 ] && echo "ok 1095 HEP_OK_TOKEN"
  check 1096 $'adabcdefghijabcdefghwijklmnopqrstuvwxyz0123456789ABCDEFGHathisisaverylongstringbutitshouldstillbeencodedaqnddecodedcorrectlybcdefghijklmnoabcdIJKLMNOPQRSTUVZklmnoabcd' $'aaddbcgefjhicabfdewghkijnlmqoptrswuvzxy201534867B9AECDHFGhatiisvsayernlotgsnriugbttioshdulistbllneedcoaeddqncdeeododcerrlctcybfdeighljkomncabJdIMKLPNOSQRVTUlZkomncabd'
  [ $? -eq 0 ] && echo "ok 1096 HEP_OK_TOKEN"
  check 1097 $'4%ttcabLcdefghijklmacbcdhabcdefghijklmgnongstabcdringaikjqskjpskabdhawqwemumeuifsunaikjqskjpskabdh56789ABCDEFGHIJKLMNQOPQRSTUVZqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZoabcdccbnjukfugad' $'t4%atccbLfdeighljkcmadbcbhaecdhfgkijglmnnotgscabidrangjikkqssjpbkaadhwwquemumesifaunjikkqssjpbka5dh867B9AECDHFGKIJNLMPQOSQRVTUrZqustxvw0yz312645978CABFDEIGHLJKOMNRPQUSToVZcabcdcjbnfukaugd'
  [ $? -eq 0 ] && echo "ok 1097 HEP_OK_TOKEN"
  check 1098 $'addhjghgicuegtfbawqwemumeuifsunaikjqskjpskabhabcdefghijklmgnopqrstuvwxyzbsawqwemumeathisisaverylongstabcdrdingbuabcdefghijklmn123a456otitsho13233abLcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMNOPQRSTUVZ456uldstillbectlybcdefghijklmnoabcdskjpskabdhdh' $'dadghjihgecufgtwbaeqwmmuieuufsinaqkjjskkpshabcabfdeighljknmgqoptrswuvzxyabswwquemameithssieavlrygonastdbcirdbngbuaecdhfgkijnlm3125a4t6osit1ho332b3adLcgefjhimklpnosqrvtuywx1z0423756A89DBCGEFJHIMKLPNOSQRVTU5Z4l6utdslilcbeytldbcgefjhimklanodbcjskkpsdabhhd'
  [ $? -eq 0 ] && echo "ok 1098 HEP_OK_TOKEN"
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
hep_chunk_0021
echo OK
