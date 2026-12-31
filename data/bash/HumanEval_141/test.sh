source ./solution.sh

check() {
  local c=$1; shift
  local file_name=$1 expected=$2 result
  result=$(file_name_check "$file_name")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$result" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'example.txt' $'Yes'
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'1example.dll' $'No'
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'s1sdf3.asd' $'No'
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'K.dll' $'Yes'
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'MY16FILE3.exe' $'Yes'
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'His12FILE94.exe' $'No'
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'_Y.txt' $'No'
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'?aREYA.exe' $'No'
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'/this_is_valid.dll' $'No'
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'this_is_valid.wow' $'No'
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'this_is_valid.txt' $'Yes'
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'this_is_valid.txtexe' $'No'
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'#this2_i4s_5valid.ten' $'No'
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'@this1_is6_valid.exe' $'No'
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'this_is_12valid.6exe4.txt' $'No'
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'all.exe.txt' $'No'
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'I563_No.exe' $'Yes'
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'Is3youfault.txt' $'Yes'
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'no_one#knows.dll' $'Yes'
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'1I563_Yes3.exe' $'No'
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'I563_Yes3.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'final..txt' $'No'
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'final132' $'No'
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'_f4indsartal132.' $'No'
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'.txt' $'No'
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'s.' $'No'
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'example.py' $'No'
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'my.docx' $'No'
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'hello world.exe' $'Yes'
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'alice.123.txt' $'No'
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'abc123def.exe' $'Yes'
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'1script.bat' $'No'
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'validfile.txt' $'Yes'
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'.exe' $'No'
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'123.txt' $'No'
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'file.doc' $'No'
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'.ex' $'No'
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'heello world.exe' $'Yes'
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'ffile.docile.doc' $'No'
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'.exalice.12123.txt3.xtxte' $'No'
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'.exalice.123.txt' $'No'
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'.exmy.docx' $'No'
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'fle.doc' $'No'
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'1script.batt' $'No'
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'.exalic1script.bate.123.txt' $'No'
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'.exalice.123..exalice.123.tx.t' $'No'
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'my.dcx' $'No'
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'.exmy.docx.exe' $'No'
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'..ex' $'No'
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'abc123defexe' $'No'
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'hello world.exe.exmy.docx.exe' $'No'
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'alice.123.taxt.i.ex' $'No'
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'abcheello world.exe123defexe' $'No'
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'heell.exalice.12123.txt3.xtxteo world.exe' $'No'
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'.exalice.12123.ex.txt3.xtxt.e' $'No'
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'filc' $'No'
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'.eex' $'No'
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'alice.123.i.ex' $'No'
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'.e.ex' $'No'
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'.exal.123.txt' $'No'
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'123.ttxt' $'No'
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'.efile.doc.ex' $'No'
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'1script.ba.exet' $'No'
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'alice.123.i.1script.batex' $'No'
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'.exali123.ttxtc1script.bate.123.txt' $'No'
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'alice.123.i.exalice.123.txt' $'No'
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'hello world1script.bat.exe.exmy.docx.exe' $'No'
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'alice.exali123.ttxtc1script.bate.123.txt.123.i.ex' $'No'
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'.efile.dex' $'No'
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'alice.l12l3.i.exalice.123.txt' $'No'
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'.efil.exal.123.txte.dex' $'No'
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'validftile.txt' $'Yes'
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'1script.ba.eexert' $'No'
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'hello world1script.bat.exe.exmy.docx.exealice.12i.ex' $'No'
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'.exmy.docx.efil.exal.123.txte.dex.exe' $'No'
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'hehello world.exe.exmy.docx.exello world.exe' $'No'
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'1script.ba.xet' $'No'
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'.exali123.ttxtc1script.bate.123.tx.efil.exal.123.txte.dext' $'No'
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'.exali123.ttxtc1script.bate.123.tx.efil.exal.123.txte.defile.docxt' $'No'
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'FX' $'No'
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'.heello world.exeexalice.123..exalice.123.tx.t' $'No'
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'alice.123.i.exalice..123.txt' $'No'
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'file.dolc' $'No'
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'hehello world.exe.exmy.docx.exelwlo world.exe' $'No'
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'.exalict1script.bate.123.txt' $'No'
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'....ex' $'No'
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'validfilve.txtFX' $'No'
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'.exali123.ttxtc1script.bate.123.tx.efil.exal.123.txte.dex.exm1y.docxt' $'No'
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'....e.eexx' $'No'
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'mhello world.exe.exmy.docx.exey.dcx' $'No'
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'valfile.txit' $'No'
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'alicealice.exali123.ttxtc1script.bate.123.txt.123.i.ex.l12l3.i.exalice.123.txt' $'No'
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'.eex1script.ba.exet' $'No'
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'alice.l12validfile.txtl3.i.exalice.123.txt' $'No'
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'1.txt' $'No'
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'...ex' $'No'
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'.eeex' $'No'
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'.exmy.docx.FXexe' $'No'
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'.exali123.ttxtc1sc..exript.bate.123.tx.efil.exal.123.txte.dext' $'No'
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'hello worl.d.exe' $'No'
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'....e.eeheell.exalice.12123.txt3.xtxteo world.exe' $'No'
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'abcheelrld.exe123defexe' $'No'
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'alice.l12validfile.txtlalice.exali123.ttxtc1script.bate.123.txt.123.i.ex3.i.exalice.123.txt' $'No'
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'.exali123.ttxtc1scriptt.bate.123.txt' $'No'
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'.heello world.exheell.exalice.12123.txt3.xtxteo world.exeeexalice.123..exalice.123.tx.t' $'No'
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'.exalice.12121232d.efexexte' $'No'
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'.exalice.l12validfile.txtl3.i.exalice.123.txtal.123.txt' $'No'
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'.exalice.l12validfile.txtl3.i.my.docx' $'No'
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'.exhello worl.d.exealic1script.batFXe.12.txt' $'No'
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'.exmya.docx.efil.emy.docxxal.123.txte.dex.exe' $'No'
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'.exali123c.ttxtc1script.bate.123.txt' $'No'
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'.exali123alice.exali123.ttxtc1script.bate.123.txt.123.i.exc.ttxabc123defexetc1script.bate.123.txt' $'No'
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'alice.l12validflile.txtl3.i.exalice.123.ttxt' $'No'
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'1script.batt.exalic1script.bate.123.t' $'No'
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'.e.exali123.ttxtc1script.bate.123.tx.efil.exal.123.txte.dextfile.doc.ex' $'No'
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'.exalice.12123.txxtxte' $'No'
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'1script.bai.exet' $'No'
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'.exa.exalice.12123.txt3.xtxteli123.ttxtc1scriptt.bate.123.txt' $'No'
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'ffile.d.efile.doc.exocile.doc' $'No'
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'validfilalice.l12validflile.txtl3.i.exalice.123.ttxte.txt' $'No'
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'.efil.exal.validftile.txt123.txte.dex' $'No'
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'.eee' $'No'
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'.exalice.123.txt.exalice.123..exalice.123.tx.t' $'No'
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'.exal.123my.docx.txt' $'No'
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'.efile.dxoc.ex' $'No'
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'.exmy.docx.FX1script.ba.exetexe' $'No'
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'therearemorethan3digits1234567890inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'example.' $'No'
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'.example' $'No'
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'alreadyexists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'\xc3\xa9xample.exe' $'No'
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'.tx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'example' $'No'
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'123.exe' $'No'
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'I_have_no_digits_or_dots' $'No'
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'abcd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'Qflg' $'No'
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'abctxtt' $'No'
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'examQflgple' $'No'
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'abcd.x.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'.exam123.exeple' $'No'
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'I_have_n_dots' $'No'
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'abcd.x.txtt.tx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'abctxatt' $'No'
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'e.example' $'No'
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'I_have_no_digits_or_dotsalreadyexists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'alreadyexists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'e' $'No'
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'1.exam123.exeple23.exe' $'No'
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'abcd.x.txtt.tx.to.I_have_no_digits_or_dots' $'No'
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'I_have_no_de.exampleigits_or_do_ts' $'No'
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'Qalreadyexists.txzflg' $'No'
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'abctxI_have_no_de.exampleigits_or_do_tsatt' $'No'
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'I_have_no_de.exampltherearemorethan3digits1234567890inthisnamae.exeeigits_or_do_ts' $'No'
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts' $'No'
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'alralreadyexists.txzeadyexists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'e.exampleabctxtt' $'No'
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'I_have_no_digits_Qalreadyexists.txzflgor_dotsalreQflgists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'abctxI_have_no_de.exampleigits_or_do_I_have_no_de.exampltherearemorethaen3digits1234567890inthisnamae.exeeigits_or_tstsatt' $'No'
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'l\xc3\xa9xample.exe' $'Yes'
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'T' $'No'
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'ab1.exam123.exeple23.exetxtt' $'No'
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'abcd.ctxxtt' $'No'
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'alreadI_have_n_dotsyexists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'I_have_no_de.exaampltherearemorethan3digits1234567890inthisnamae.exeeigits_or_do_ts' $'No'
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'abct' $'No'
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'abctx\xc3\xa9xample.exett' $'No'
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'therearemorethan3digits1.tx.to.234567890inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'I_have_n_dos' $'No'
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'examlplI_have_n_dose.' $'No'
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'lQflg' $'No'
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'123.I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_tsexe' $'No'
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'I_have_mno_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts' $'No'
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'therearemorethan3digits1.tx.to.23456123.exe7890inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'I_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tes' $'No'
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'\xc3\xa9xample.exae' $'No'
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'Q' $'No'
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'ee.example' $'No'
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'.exam123.exeplee' $'No'
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'aabcd.x.txtt.tx.to.I_have_no_digits_or_dotsbct' $'No'
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'I_have_\xc3\xa9xample.exaeno_digits_or_dotsalreadyexists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'examlplexample._have_n_dose.' $'No'
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'.3.exeeplee' $'No'
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'.3.exeeplabcd.ctxxtt' $'No'
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'1.exaem123.exeple23.exe' $'No'
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'1.exexamQflgpleam123.exeple23.exe' $'No'
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'I_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tes' $'No'
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'CFP' $'No'
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'e.examplctxtt' $'No'
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'examlplexample._have_n_dose.I_have_no_digits_Qalreadyexists.txzflgor_dotsalreQflgists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_teslg' $'No'
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattempleigits_or_do_teslg' $'No'
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'therearemorethan3digits1.tx.toabct.23456123.exe7890inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'example.T' $'No'
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'I_have_\xc3\xa9xample.exaeno_digits_or_dotsalreadyexists.txzQ' $'No'
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'p.3.exeeplee' $'No'
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'abcd.ctxxtherearemorethan3digits1.tx.to.234567890inthisname.exett' $'No'
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'I_have_no_digits_or_dotsaltreadyexists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxtt' $'No'
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'\xc3\xa9xtherearemorethan3digits12345123.exe67890inthiisname.exeample.exae' $'No'
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'abt' $'No'
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'I_have_no_de.Qalreadyexists.txzf1.exam123.exmpleigits_or_do_ts' $'No'
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'exam123.exeple' $'No'
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'1.exe.examplctxttaem123.exeple23.exe' $'No'
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'.exam123.exepleeexample' $'No'
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'ee' $'No'
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'therearemoreI_have_n_dotsthan3digits1234567890inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'aabcd.xI_have_no_digits_or_dotsbct' $'No'
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'p.3.exeepleeabcd.xt.txtt.tx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'p.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_teslg3.exeepleeabcd.xt.txtt.tx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'\xc3\xa9xampl1.exaem123.exeple23.exee.exae' $'No'
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'oI_have_no_digits_or_dots' $'No'
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'p.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'I_have_\xc3\xa9xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQ' $'No'
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'alreadI_have_ists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'I_have_no_digits_Qalreadyexists.txzflgor_dotsalreQzflgists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'alreadI_have_ists.example.txzee' $'No'
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'CF' $'No'
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'ealreadI_hlave_ists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tesflgpleam123.exeple23.exe' $'No'
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'alralreadyexists.txzeadyexiI_have_n_dotssts.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'1.exexamQflgpleam123.exeple23.exeabctxatt' $'No'
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'therearemorethan3digits1.tx.to.23456i7890inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'p.3.exeepleealralreadyexists.txzeadyexiI_have_n_dotssts.example.txzabcd.xt.txtt.tx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'p.lQflg3.exeeplee' $'No'
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'eealreadI_hlave_ists.example.txzxample' $'No'
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'.3.exeeplabcd.ctp.lQflg3.exeepleexxtt' $'No'
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'therearemexample.Torethan3digits1.tx.to.23456i7890inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'abI_have_\xc3\xa9xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct' $'No'
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'examlplexample._have_n_dose.I_have_no_digits_Qalreadyexists.txzflgor_dotsalreQflgists.txnz' $'No'
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'e.examplleabctxtee.examplet' $'No'
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'I_have_no_de.exampleigits_or_I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxttdo_ts' $'No'
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'1.exexamQflgpleam123.exepltherearemorethan3digits1.tx.to.23456i7890inthisname.exee23.exeabctxatt' $'No'
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'exmple' $'No'
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'abctx\xc3\xa9xeealreadI_hlave_ists.example.txzxampleample.exett' $'No'
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'ab1.exam123.exeple23.exetxett' $'No'
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'.exam12.tx.to.xepl' $'No'
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'p.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.123.exe' $'No'
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'exmmple' $'No'
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'abctI_have_n_dotsxI_have_no_de.exampleigits_or_do_tsatt' $'No'
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'I_have_no_dde.exampleigits_or_I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxttdo_ts' $'No'
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'alreadI_have_n_dotsyexists.example.txvz' $'No'
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'I_have_no_de.QalreadyabctxI_havex_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tes' $'No'
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'alreadI_have_n_dotsyexists.exam1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tesflgpleam123.exeple23.exeple.txvz' $'No'
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'thaabcd.x.txtt.tx.to.I_have_no_digits_or_dotsbcterearemorethan3digits1234567890inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'therearemorethan3digits123456890inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'examplee.exampleabctxtt' $'No'
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'alralreadyexists.txzeadyexiexample.sts.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'therearemorethan3digits1.tx.to.23456789r0inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'1.exaem123.exeple23.exee' $'No'
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'atbcd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'I_have_mno_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigitsalreadI_have_ists.example.txz_or_do_ts' $'No'
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeplee23.exempleigits_or_do_tesflgpleam123.exeple23.exe' $'No'
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'ealreadI_hlavtherearemorethan3digits123456890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_ists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'I_haabctxI_have_no_de.exampleigits_or_do_tsattve_no_digits_Qalreadyexists.txzflgor_dotsalreQzflgists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'.exampleealreadI_hlave_ists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'\xc3\xa9xa1mpl1.exaem123.exeple23.exee.exae' $'No'
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'ealrep.3.exeepleeabcd.xt.txtt.tx.to.adI_hlave_ists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'1.exaem123.exeple2ee' $'No'
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'.exam' $'No'
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'mple.' $'No'
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'ealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txz' $'No'
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'NVPsZuOM' $'No'
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'.3.exeeplabcd.ctp.lQflp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.g3.exeepleexxtt' $'No'
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'alralreadyexists.txzeadyexistabctxI_have_no_de.exampleigits_or_do_tsatts.example.p.3.exeepleez' $'No'
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'alreadI_have_n_dotsyexists.example.txI_have_no_de.exampleigits_or_do_tsvz' $'No'
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'.3.exeeplabcd.ctp.lQflp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txQalreadyexists.txzflgzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.g3.exeepleexxtt' $'No'
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'' $'No'
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'Qflgexmple' $'No'
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'alreadI_have_n_dotsyexistsI_have_\xc3\xa9xample.exaeno_digits_or_dotsalreadyexists.txz.example.txvz' $'No'
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'therearemorethan3digits1.tx.toabct.234alralreadyexists.txzeadyexiexample.sts.example.txz56123.exe7890inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'\xc3\xa9xampl1.exaem123abI_have_\xc3\xa9xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.exeple23.exee.exae' $'No'
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'alreadI_have_n_dotsyeCFxists.example.txvz' $'No'
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'I_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exa123.exeple23.exempleigits_or_do_tes' $'No'
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'1.exexamQflgpl123.exeeam123.exepltherearemorethan3digits1.tx.to.23456i7890inthisname.exee23.exeabctxatt' $'No'
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'I_have_no_digits_Qalreadyexixsts.txzflgor_dotsalreQflgists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'abctx\xc3\xa9xaoI_have_no_digits_or_dotsmple.exett' $'No'
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'I_have_no_de.exampleigits_or_I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctabctx\xc3\xa9xample.exettxxttdo_ts' $'No'
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'1.exexamQI_have_nao_de.Qalream123.exeplee23.exempleigits_or_do_tesflgpleam123.exeple23.exe' $'No'
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'therearemorethan3digealreadI_hlave_ists.example.txzits1234567890inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'.exam123.e2xeple' $'No'
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'therearemorethan3digits1.tx.to.23456123.exe7890inthisnameabcd.ctxxttexe' $'No'
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'\xc3\xa9xample.e.3.exeeplabcd.ctp.lQflg3.exeepleexxttxae' $'No'
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'ealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalrieadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txz' $'No'
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'\xc3\xa9xample.e.3.exeeplI_have_\xc3\xa9xample.exaeno_digits_or_dotsalreadyexists.txzQabcd.ctp.lQflg3.exeepleexxttxae' $'No'
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'alreadI_have.tx.to._ists.ep.3.exeepleexample.txzee' $'No'
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'.exam112.tx.to.xepl' $'No'
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'I_have_no__or_dotsaltreadyexistsexample..txz' $'No'
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'alreadyexists.exampp.3.exeepleetxz' $'No'
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'p.3.exeepleeabcd.xto.' $'No'
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'therearemorethant3digits1.tx.to.234567890inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'therearemoreethan3digits123456890inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'alralereadyexists.txzeadyexistabctxI_have_no_de.exampleigits_or_do_tsatts.example.p.3.exeepleez' $'No'
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'I_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexp.lQflg3.exeepleeis1ts.txzf1.exam123.exeple23.exempleigits_or_dos' $'No'
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'\xc3\xa9xample.pexaae' $'No'
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'I_have_no_de.QalreadyabctxI_havex_no_de.exampleigits__or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tes' $'No'
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'1.exe.examplctxttaem123.exeple23xe' $'No'
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'1.exaem123..exeple2ee' $'No'
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'abcQalreadyexists.ttxzflxgt' $'No'
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'e.examplleabctxtee.extherearemorethan3digits1.tx.to.23456i7890inthisname.exeamplet' $'No'
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'eealreadI_hlave_iststxzxample' $'No'
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'.tabctx\xc3\xa9xample.exettxexamlplexample._have_n_dose..to.' $'No'
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'p.3.exeepleealralreadyexists.txzeadyexiI_have_n_dotssts.example.txzabcde.exampleabctxtt.xt.txtt.tx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'alreadI_havab1.exam123.exeple23.exetxette_ists.example.txzee' $'No'
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'\xc3\xa9xample.e.3.exeeplabcd.ctp.lQflg3.exeepleexxttxaeF' $'No'
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'alreadI_have_n_dotsyexists.exoample.txvz' $'No'
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tesflgplea1.exaem123.exeple2eem123.exeple23.exe' $'No'
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'.examplempmle.' $'No'
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'examplee.' $'No'
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'I_have_mno_de.Qalreadyexists.txzf1.exam123.exeple23.exemplehigitsalr_do_ts' $'No'
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'p.3.eI_have_mno_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigitsalreadI_have_ists.example.txz_or_do_tsxeeplee' $'No'
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'abcttx\xc3\xa9xample.exett' $'No'
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'ealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigitsexamplee._or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exz' $'No'
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'therearemorethan3digits1.tx.to.234561eabcd.ctxxttexe' $'No'
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'at' $'No'
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'ealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.etherearemorethan3digits1.tx.toabct.23456123.exe7890inthisname.exexampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txz' $'No'
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'examxm123.exeple' $'No'
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'ealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.ethefrearemorethan3digits1.tx.toabct.23456123.exe7890inthisname.exexampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txz' $'No'
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'I_have_no_de.exampleigits_or_I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxdttdo_ts' $'No'
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'therearemrorethan3digits1.tx.to.234561eabcd.ctxxttexe' $'No'
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'ealreadI_hlavthe.tabctx\xc3\xa9xample.exettxexamlplexample._have_n_dose..to.rearemorethan3digits123456890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_ists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'exap.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to..T' $'No'
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'atat' $'No'
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'examlplexa.3.exeeplabcd.ctp.lQflg3.exeepleexxttle._have_n_dose.' $'No'
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'.3.e123.exexeeplabcd.ctp.eexxtt' $'No'
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'alQfllgtbcd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'alreadI_have_ists.example.txe.examplez' $'No'
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'e.examplleabctxtee.exthere.aremorethan3diabctxttname.exeamplet' $'No'
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'e.exampl' $'No'
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'1.exe.examplctxttaem123.etherearemorethan3digits1234567890inthisname.exexeple23.exe' $'No'
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'NVZuOMM.3.exeeplee' $'No'
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'I_have_no_de.exampltherearemoretha\xc3\xa9xampl1.exaem123abI_have_\xc3\xa9xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.exeple23.exee.exaen3digits1234567890inthisnamae.exeeigits_or_do_ts' $'No'
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'examexamxm123.exeple.' $'No'
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'\xc3\xa9xampl1.exaem123abI_hCFave_\xc3\xa9xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.exeple23.exee.exae' $'No'
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'I_have_no_de.QalreadyabctxI_havex_no_de.exampleigits__or_do_tsattexis1ts.txzf1.exam123.exeple23.exemplei1.exe.examplctxttaem123.exeple23.exegits_or_do_tes' $'No'
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'oI__have_no_digits_or_dots' $'No'
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'I_have_no_dtigits_Qalreadyexists.txzflgor_dotsalreQzflgists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'I_have_no_de.exampleigits_or_I_have_no_de.Qalreadyexists.txzf1.exam123example..exeple23.exempleigits_or_do_ts.3.exI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_teseeplabcd.ctxxttdo_ts' $'No'
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'e.exa' $'No'
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'ab' $'No'
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'alreadyyexists.exampp.3.exeepleetxz' $'No'
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'1.examlplexample._have_n_dose.I_have_no_digits_Qalreadyexists.txzflgor_dotsalreQflgists.txzexexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeplee23.exempleigits_or_do_tesflgpleam123.exeple23.exe' $'No'
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'I_have_no_de.exaaTmpltherearemorethan3digits1234567890inthisnamae.exeeigits_or_do_ts' $'No'
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'ealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.eexample.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txz' $'No'
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'eaalreadI_hlave_ists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'alreadI_have_atatn_dotsyexists.exoample.txvz' $'No'
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'p.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exedple23.exempleigits_or_do_teslg3.exeepleeabcd.xt.txtt.tx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'\xc3\xa9xample.e.3.exeepltherearemorethan3digits1.tx.to.23456789r0inthisname.exe_digitI_have_no_de.QalreadyabctxI_havex_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tess_or_dotsalreadyexists.txzQabcd.ctp.lQflg3.exeepleexxttxae' $'No'
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'ab1.exam123.exeple23.exeett' $'No'
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'alreadI_have_iists.example.txzee' $'No'
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'ots' $'No'
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $'bab' $'No'
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'therearemoreI_have_n_dotsthan3digits1234567890inthisnamabctxI_have_no_de.exampleigits_or_do_I_have_no_de.exampltherearemorethaen3digits1234567890inthisnamae.exeeigits_or_tstsatte' $'No'
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'I_hQave_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts' $'No'
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'\xc3\xa9xampl1.exaeam123abI_hCFave_\xc3\xa9xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.exeple23.exee.exae' $'No'
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'I_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzfe1.I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxttpexam123.exeple23.exempleigits_ores' $'No'
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'.examalreadI_have_n_dotsyexists.example.txz123.e2xeple' $'No'
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'alrea.exam123.e2xeples.txz' $'No'
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeplee23.exempleigits_or_d.3.exeeplabcd.ctp.lQflp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeplQe23.exempleigits_or_do_txtt.tx.to.g3.exeepleexxtto_tesflgpleam123.exeple23.exe' $'No'
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tesflgplea1.exaem123.exeple2eem123.exI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_teseple23.exe' $'No'
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $'abcd.x.txtt.txe.to.I_have_no_digits_or_dots' $'No'
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'aabcd.x.txtt.tx.to.I_alreadyyexists.exampp.3.exeepleetxzhav_doct' $'No'
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'I_have_no_de.exampltherearemoretha\xc3\xa9xampl1.exaem123abI_have_\xc3\xa9xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexistealrep.3.exeepleeabcd.xt.txtt.tx.to.adI_hlave_ists.example.txzs.txzQct.exeple23.exee.exaen3digits1234567890inthisnamae.exeeigits_or_do_ts' $'No'
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'I_have_mno_de.Qalreab1.exam123.exeple23.exetxttadyexists.txzf1.exam123.exeple23.exemplehigitsalr_do_ts' $'No'
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'\xc3\xa9xampl1.exaeam123abI_hCFave_\xc3\xa9xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.exeple2' $'No'
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'.exxaem' $'No'
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'e.examplcttxtt' $'No'
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'examxem123.exeplabctx\xc3\xa9xeealreadI_hlave_ists.example.txzxampleample.exette' $'No'
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'1.exxaem123.exeple2ee' $'No'
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'there.aremorethan3digits1.tx.to.234567890inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'ealreadI_hlavthe.tabctx\xc3\xa9xam.exam12.tx.to.xeplple.exettxexamlplexample._abthave_n_dose..to.rearemorethan3digits123456890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_ists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'I_haveI_n_dots' $'No'
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'\xc3\xa9xa1mplx1.exaem123.exeple23.exee.exae' $'No'
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'NPsZuOM' $'No'
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'eaalreadI_hlave_ists.examtherearemorethan3digits1.tx.to.234567890inthisname.exeple.txI_have_mno_de.Qalreab1.exam123.exeple23.exetxttadyexists.txzf1.exam123.exeple23.exemplehigitsalr_do_tsz' $'No'
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'I_have_no_de.exampleigits_or_I_have_no_de.Qalreadyexistsalralreadyexists.txzeadyexiI_have_n_dotssts.example.txzm.txzf1.exam123.exeple23.exempleigitthaabcd.x.txtt.tx.to.I_have_no_digits_or_dotsbcterearemorethan3digits1234567890inthisname.exes_or_do_ts.3.exeeplabcd.ctxxdttdo_ts' $'No'
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'ealreadI_hlavthe.tabctx\xc3\xa9xam.exam12.tx.to.xeplple.exettxexamlplexample._abthave_n_dose..to.rearemorethan3digits123456890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_rists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'therearemorethan3digits1.tx.toabct.2abcd.ctxxtherearemorethan3digits1.tx.to.234567890inthisname.exettexample.txz56123.exe7890inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'I_hQave_no_de.Qalreadyexists.ts' $'No'
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $'abctaxatt' $'No'
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'p.lQQfI_have_no_de.Qdo_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'ealreadI_hlavthe.tabctx\xc3\xa9xam.exam12.tx.to.xeplple.exemple.ttxexamlplexample._abthave_n_dose..to.rearemorethan3digits123456890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_rists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'ealreadI_hlavthe.tabctx\xc3\xa9xam.exam12.tx.to.xeplple.exettxexamlplexample._abthave_n_dose..to.rearemorethan3digits12345abctaxatt6890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_ists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'there.aremorethan3digitms1.tx.to.234567890inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'alreadI_have.tx.to._ists.ep.3.exeepleexample.txzeebab' $'No'
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'e.examplmeabctxtt' $'No'
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'12I_have_no_digits_or_dots3.ex_\xc3\xa9xampl1.exaeam123abI_hCFave_\xc3\xa9xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.exeple23.exee.exaee' $'No'
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'alreadI_have_n_dotsyexists.example.txI_have_no_de.exampleigits_.exam112.tx.to.xeplor_do_tsvz' $'No'
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'I_haabctxI_have_no_de.exampleigzflgists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'I_haxempleigits_or_dxo_ts.3.exeeplabcd.ctxxttdo_ts' $'No'
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'I_haxempleigits_or_dxo_ts.3.exeeplabcd.ctxxtabttdo_ts' $'No'
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'1.exaem123..exepealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.eexample.txzttexies1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txzle2ee' $'No'
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'exaQmple.T' $'No'
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'1.exexamQI_have_no_de.Qalrenadyexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tesflgpleam123.exeple23.exe' $'No'
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'abcd.x.txtt.txe.to.I_have_no_digits_aobr_dots' $'No'
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'1.exexamQI_have_nao_de.Qalream123ts_or_do_tesflgpleam123.exeple23.exe' $'No'
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'\xc3\xa9xampl1.etherearemoreethan3digits123456890inthisname.exexaem123abI_have_\xc3\xa9xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.exeple23.exee.exae' $'No'
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'1.exe.examp.3.exeeplabcd.ctp.lQflp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.g3.exeepleexxttlctxtt\xc3\xa9xample.exaeaem123.exeple23xe' $'No'
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'I_have_no_dtigits_Qalreadyexists.txzflgor_dotasalreQzflgists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'I_have_mno_de.Qalreab1.exam123.exeple23.exetxttadyexists.txzf1.exam123.exeple23.exemplehigitsalr_do_ts\xc3\xa9xample.pexaae' $'No'
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $'I_haxempleigits_or_dxo_ts.3.exeeplabcd.cexamlplI_have_n_dose.txxttdo_ts' $'No'
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'therearemor' $'No'
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'NVPsZM' $'No'
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'I_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzfe1.I_have_no_de.QalreadyexistsI_have_no_de.QalreadyabctxI_havex_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tesam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxttpexam123.exeple23.exempleigits_ores' $'No'
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'I_haabctxI_have_no_de.exampleigzflgiaabcd.x.txtt.tx.to.I_have_no_digits_or_dotsbctsts.txz' $'No'
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'.eam' $'No'
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'p.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txztteabctI_have_n_dotsxI_have_noleigits_or_do_txtt.tx.to.123.exe' $'No'
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $'alreadye1.exe.examp.3.exeeplabcd.ctp.lQflp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.g3.exeepleexxttlctxtt\xc3\xa9xample.exaeaem123.exeple23xe.txz' $'No'
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'abctx\xc3\xa9xe.exett' $'No'
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'I_have_no_dae.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tes' $'No'
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'\xc3\xa9xample.e.3.exeeplabcd.ctp.lQflg3.exe' $'No'
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $'\xc3\xa9xampl1.exaem123abI_have_\xc3\xa9xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQc\xc3\xa9xample.e.3.exeeplabcd.ctp.lQflg3.exeepleexxttxaet.exeple23.exee.exae' $'No'
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'alralreadyexists.txzeadyexistabctxI_have_no_de.example_tsatts.example.p.3.exeepleez' $'No'
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'alreadI_have_n_dotsyexists.exam1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tesflgpleam123.exeple23.exeple.txvzb' $'No'
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'alreadI_havab1.exam123Qalreadyexists.txzflg.exeple23.exetxette_ists.example.txzee' $'No'
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'therearemorethan3digits1.tx.to.9r0inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'F' $'No'
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'exampleec.exampleabctxtt' $'No'
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'therearemorethan3digits1.tx.toabct.2abcd.ctxxtherearemorethan3digits1.tx.to.234567890inthisname.exettexample.txz56123.exe7890insthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'e.examplcttxtet' $'No'
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'alreadI_have.tx.to._ists.ep.3.exeepleeI_have_no_de.exampleigits_or_I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxdttdo_tsxample.txzee' $'No'
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'cd.x.NVPsZMtxtt' $'No'
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $'I_have_no_de.QalreadyabctxI_have_no_de.examipleigits_or_do_tsattexp.lQflg3.exeepleeis1ts.txzf1.exam123.exeple23.exempleigits_or_dos' $'No'
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'p.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exdam123.exedple23.exempleigits_or_do_teslg3.exeepleeabcd.xt.txtt.tx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'oI_have_no_digits_o' $'No'
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'ealreadI_hlavthe.tabctx\xc3\xa9xam.exam12.tx.to.xeplple.exettxexamlplexample._abcttx\xc3\xa9xample.exettabthave_n_dose..to.rearemorethan3digits12345abctaxatt6890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_ists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'alreadI_have_n_dotsyexists.exa1.exe.examplctxttaem123.exeple23xemple.txvz' $'No'
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'exam\xc3\xa9xample.e.3.exeeplabcd.ctp.lQflg3.exexm123.exeple' $'No'
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'alreadI_have_n_dotsyI_have_no_de.exaaTmpltherearemorethan3digits1234567890inthisnamae.exeeigits_or_do_tseCFxists.example.txvz' $'No'
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'I_have_no_dtigits_Qalreadyexists.txztxz' $'No'
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'therearemor1.exe.examplctxttaem123.exeple23xeethan3digits1.tx.to.23456123.exe7890inthisnameabcd.ctxxttexe' $'No'
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'abctx\xc3\xa9xeexaQmple.Ttt' $'No'
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'eealreadI_hlave_istI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exa123.exeple23.exempleigits_or_do_tess.example.txzxample' $'No'
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'I_have_mno_de.Qalreab1.exam123.exeple23.exetxttadyexists.txzf1.exam123.exeple23.exemplehigitsalr_do_ts\xc3\xa9xatherearemrorethan3digits1.tx.to.234561eabcd.ctxxttexemple.pexaae' $'No'
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'1.exexamQflgpleealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.etherearemorethan3digits1.tx.toabct.23456123.exe7890inthisname.exexampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txzam123.exple23.exe' $'No'
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $'p.lQQfI.eameple23.exempleigits_or_do_txtt.tx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'oI__have_no_digits_or_dotrs' $'No'
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'abctabcd.x.txtt.txe.to.I_have_no_digits_or_dots' $'No'
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'alreadyextists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'examlplexample._have_n_dose.I_hp.3.exeepleeabcd.xto.salreQflgists.txnz' $'No'
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'ex\xc3\xa9xampl1.etherearemoreethan3digits123456890inthisname.exexaem123abI_have_\xc3\xa9xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.exeple23.exee.exaeple' $'No'
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'12I_have_no_digits_or_dots3.ex_\xc3\xa9xampl1.exaeam123abI_hCFave_\xc3\xa9xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.ep.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txztteabctI_have_n_dotsxI_have_noleigits_or_do_txtt.tx.to.123.exexeple23.exee.exaee' $'No'
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'I_have_mno_de.Qalreab1.exam123.exeplem23.exetxttadyexists.txzf1.exam123.exeple23.exemplehigitsalr_do_ts' $'No'
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'therearemexample.T.to.23456i7890inthisname.e' $'No'
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'.31.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeplee23.exempleigits_or_do_tesflgpleam123.exeple23.exe.e123.exexeeplabcd.ctp.eexxtt' $'No'
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'alreadI_have_n_dotsyeCFxists.nexample.txvz' $'No'
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'p.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexiNVZuOMM.3.exeeplees1ts.txzf1.exam123.exedple23.exempleigits_or_do_teslg3.exeepleeabcd.xt.txtt.tx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam12its_or_do_teslg' $'No'
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'ealhreadI_hlave_ists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'therearemoreI_have_n_dotabcQalreadyexists.ttxzflxgtsthan3digits1234567890inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'\xc3\xa9xample.e.3.exeeplaexaQmple.Tbcd.ctp.lQflg3.exeepleexxttxae' $'No'
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'1.exe.examplctxttaem3123.exeple23xe' $'No'
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'therearemor1.exe.examplctxttaem123.exeple23xeethan3digits1.tx.to.23456123.exe7890inthisnameabcd.ctxxttI_have_mno_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigitsalreadI_have_ists.example.txz_or_do_tse' $'No'
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'examlplexample._have_n_I_have_no_digits_or_dotsaltreadyexists.txzdose.I_have_no_digits_Qalreadyexists.txzflgor_dotsalreQflgists.txnz' $'No'
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'\xc3\xa9xa1mpl1.exaem123.exoI__have_no_digits_or_dotrseple23.exee.exae' $'No'
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'therearemor1.exe.examplctxttaem123x.exeple23xeethan3digits1.tx.to.23456123.exe7890inthisnameabcd.ctxxttexe' $'No'
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'NPsZ1.exexamQI_have_nao_de.Qalream123.exeplee23.exempleigits_or_do_tesflgpleam123.exeple23.exeuOM' $'No'
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'exam1ple' $'No'
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'p.3.exeepleealralreadyexists.txzeadyexiI_have_n_dottssts.example.txzabcde.exampleabctxtt.xt.txtt.tx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'I_have_no_dtigits_Qalreadyexists.txzflgor_dotsalreQzflgistI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exa123.exeple23.exempleigits_or_do_tess.txz' $'No'
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeplee23.exempleigits_or_do_tesflgpleam123.exeple23e.exe' $'No'
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'.ep.3.exeepleealralreadyexists.txzeadyexiI_have_n_dotssts.example.txzabcde.exampleabctxtt.xt.txtt.tx.to.am' $'No'
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'I_have_no_de.exampleigits_or_I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleirtdo_ts' $'No'
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'I_have_mno_de.Qalreab1.examlplexample._have_n_I_have_no_digits_or_dotsaltreadyexists.txzdose.I_have_no_digits_Qalreadyexists.txzflgor_dotsalreQflgists.txnzs\xc3\xa9xample.pexaae' $'No'
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'\xc3\xa9xampl1.exaI_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_tseam123abI_hCFave_\xc3\xa9xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.exeple23.exee.exae' $'No'
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'.exam112.tx.toI_have_no_digits_oepl' $'No'
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'ealreadI_hlavthe.tabctx\xc3\xa9xam.exam12.tx.to.xeplple.texettxexamlplexample._abcttx\xc3\xa9xample.exettabthave_n_dose..to.rearemorethan3digits12345abctaxatt6890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_ists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'Otherearemor1.exe.examplctxttaem123.exeple23xeethan3digits1.tx.to.23456123.exe7890inthisnameabcd.ctxxettI_have_mno_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigitsalreadI_have_ists.example.txz_or_do_tseKI' $'No'
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'I_have_mno_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigitsalreadI_have_istss.example.txz_or_do_ts' $'No'
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'I_have_no_de.exampleigits_or_I_have_no_de.Qalreadyexistsalralreadyexists.txzeadyexiI_have_n_dotssts.example.txzm.txzf1.exam123.exeple23.exempleigitthaabcd.x.txtt.tx.to.I_have_no_digits_or_dotsbcterearemorethan3digits1234567890inthisalralreadyexists.txzeadyexistabctxI_have_no_de.exampleigits_or_do_tsatts.example.p.3.exeepleezname.exes_or_do_ts.3.exeeplabcd.ctxxdttdo_ts' $'No'
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'\xc3\xa9x' $'No'
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'tI_hQave_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_tsherearemorethan3digits1.tx.to.23456123.exe7890inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'examlplexample._have_n_dose.I_have_no_digits_Qalreadyexists.txzflgor_dotsalrexamplee.exampleabctxtteQflgists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'\xc3\xa9xample.e.3.exeeplabcd.ctp.lQflg3.exeepleexxttexaeF' $'No'
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'exaexamplee.exampleabctxttmlplI_have_n_dose.' $'No'
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeplee23.exempleigits_or_d.3.exeeplabcd.ctp.lQflp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeplQe2e3.exempleigits_or_do_txtt.tx.to.g3.exeepleexxtto_tesflgpleam123.exeple23.exe' $'No'
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'1.exam123.exeple23\xc3\xa9xampl1.exaeam123abI_hCFave_\xc3\xa9xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.t.exeple23.exee.exaee' $'No'
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeplee23.exempleigits_or_do_tesflgpleam123.exeple.23e.exe' $'No'
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'I_have_no_de.exampleigits_or_I_have_no_de.Qtalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctabctx\xc3\xa9xample.exettxxttdo_ts' $'No'
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'examI_hQave_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_tslplI_have_n_dose.' $'No'
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'examlplexample._have_n_I_have_no_digits_or_dotsaltreadyexists.txzdose.I_have_no_digitsi_Qalreadyexists.txzflgor_dotsalreQflgists.txnz' $'No'
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $'aalreadI_have_n_dotsyexists.exa1.exe.examplctxttaem123.exeple23xemple.txvzbcd.ctxxtt' $'No'
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'gudadVYH' $'No'
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'therearemor1.exe.examplctxttaem123x.ep.3.exeepleealralreadyexists.txzeadyexiI_have_n_dotssts.example.txzabcd.xt.txtt.tx.to.xeple23xeethan3digits1.tx.to.23456123.exe7890inthisnameabcd.ctxxttexe' $'No'
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'p.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_t_xtt.tx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'1.exexamQI_have_nao_de.Qalream1alreadI_have_atatn_dotsyexists.exoample.txvz23ts_or_do_tesflgpleam123.exeple23.exe' $'No'
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'abI_haveI_n_dots1.elxam123.exeple23.exetxett' $'No'
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'ab1.examplpe23.exeett' $'No'
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'ealreadI_hlavthe.tabctx\xc3\xa9xam.exam12.tx.to.xeplple.exettxexamlplexample._abcttx\xc3\xa9xampI_haxempleigits_or_dxo_ts.3.exeeplabcd.ctxxtabttdo_tsle.exettabthave_n_dose..to.rearemorethan3digits12345abctaxatt6890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_ists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'exp.lQQfI.eameple23.exempleigits_or_do_txtt.tx.to.amplee.' $'No'
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'abcd.ct567890inthisname.exett' $'No'
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'NOVPsZuOM' $'No'
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'1.exexamQI_have_no_deealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.ethefrearemorethan3digits1.tx.toabct.23456123.exe7890inthisname.exexampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txz.Qalreadyexis1ts.txzf1.exam123.exeplee23.exempleigits_or_do_tesflgpleam123.exeple23.exe' $'No'
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'CCF' $'No'
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'exam123.etherearemoreethan3digits123456890inthisname.exexeple' $'No'
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'I_hQave_n_de.Qalreadyexistse.ts' $'No'
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'alralreadyexists.txzeadyexiexample.ss.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'therearemoreI_have_n_dotsthan3digits1234567890inthisname.exealreadI_have_n_dotsyexists.example.txvz' $'No'
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'ealreadI_hlavthe.tabctx\xc3\xa9xam.exam12.tx.to.xeplple.exettxexamlplexample._abthave_n_dose..to.rearemorethan3digits123456890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_istsabcttx\xc3\xa9xample.exett.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'eexaQmple.T' $'No'
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'p.3.exeepleealralreadyexists.txzeadyerxiI_have_n_dotssts.example.txzabcd.xt.txtt.tx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'alreadI_have_atatn_dotsyexists.exmple.txvz' $'No'
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'abeealreadI_hlave_iststxzxamplectx\xc3\xa9xeexaQmple.Ttt' $'No'
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'abcdI.x.txtt.txe.to.I_have_no_digits_or_dots' $'No'
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'.exampleealreadI_hlave_ists.example.examplempmle..txz' $'No'
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'I_have_no_de.QalreadyabctxI_atathave_no_de.examipleigits_or_do_tsattexp.lQflg3.exeepleeis1ts.txzf1.exam123.exeple23.exempleigits_or_dos' $'No'
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'ex\xc3\xa9xampl1.etherearemoreethan3digits123456890inthisname.exexaem123abI_have_\xc3\xa9xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.exeple23.exoee.exaeple' $'No'
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'e.exampltleabctxtee.examplet' $'No'
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'ab1.exam123.exeplep.3.exeepleealralreadyexists.txzeadyexiI_have_n_dotssts.example.txzabcd.xt.txtt.tx.to.23.exeett' $'No'
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'therearemorethan3digits123456890inththere.aremorethan3digitms1.tx.to.234567890inthisname.exeisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'.3.exeeplabcd.ctp.lQflg3.exeepleexxttp.3.exeeplee' $'No'
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'alreadI_have.tx.to._ists.ep.3.exeepleexample.txzeebababctx\xc3\xa9xepealreadI_hlave_ists.example.txzxampleample.exett' $'No'
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'\xc3\xa9xample.e.3.xexeeplaexaQmple.Tbcd.ctp.lQflg3.exeepleexxttxae' $'No'
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'I_have_no_de.Qalre1.exam123.exeple23\xc3\xa9xampl1.exaeam123abI_hCFave_\xc3\xa9xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.t.exeple23.exee.exaeeadyabctxI_havex_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tes' $'No'
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'I_have_no_de.Qalreadyexists.ttherearemorethan3digits1234567890inthisname.exexzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxtt' $'No'
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'tI_hQave_no_de.Qalreadyexists.txzf1.e.examplctxttexam123.exeple23.exempleigits_or_do_tsherearemorethan3digits1.tx.to.23456123.exe7890inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'I_haeve_no_de.exampleigits_or_I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do' $'No'
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam1233.exempleigits_or_do_tesflgpleam123.exeple23e.exe' $'No'
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'.3.exeeplabcd.ctp.lQflg3.exeeplee' $'No'
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'examQflgpltherearemorethan3digits1.tx.to.23456i7890inthisname.exee' $'No'
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $'1.exe.exI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tesamplctxttaem123.exeple23xe' $'No'
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'eealrxeadI_have_n_dotsyeCFxists.nexample.txvz' $'No'
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'alreaadI_have_n_dotsyexists.exoample.txvz' $'No'
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $'I_haabctxI_have_no_de.exampleigits_or_do_tsattve_no_digits_alreadyexists.txzflgor_dotsalreQzflgists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'ab1.exam123.exeple23.exetxettherearemorethant3digits1.tx.to.234567890inthisname.exet' $'No'
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $'I_haxempleigits_or_dxo_alreadI_have.tx.to._ists.ep.3.exeepleeI_have_no_de.exampleigits_or_I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxdttdo_tsxample.txzeets.3.exeeplabcd.ctxxttdo_ts' $'No'
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $'1.exe.exI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempNVZuOMM.3.exeepleeleigits_or_do_tesamplctxttaem123.exeple23xe' $'No'
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'thaabcd.x.txtt.tx.to.I_have_no_digits_or_dotsbcterearemorethan.exe' $'No'
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'I_have_nalreaadI_have_n_dotsyexists.exoample.txvzos' $'No'
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'alreadyyexists.' $'No'
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'there.aremorethan3digitms1.tx.to.234567890ointhisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $'eealreadI_hlave_eistse.exaImpale.txzxample' $'No'
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $'gudadVtherearemexample.T.to.23456i7890inthisname.eH' $'No'
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'abctx\xc3\xa9xeexTaQmple.Ttt' $'No'
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'1.exaem2123.exeple2ee' $'No'
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'alrea_have_n_dotsyeCFxists.example.txvz' $'No'
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'I_hQave_no_de.Qalreadyexists.txzf1.exam123.exeple23.ex.empleigits_or_do_ts' $'No'
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $'ba.exampleealreadI_hlave_ists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'.exam123.e2xepl1xe' $'No'
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'tI_hQave_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_tsherearemorethan3digits1.tx.to.23456123..exe7890inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'p.3.exeepleealralreadyexists.txzeadyerxiI_have_n_dotssts.example.txxzabcd.xt.txtt.tx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'\xc3\xa9xamI_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxttple.exae' $'No'
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'1.exaem2123.exeple1.exexamQI_have_no_de.Qalreadyexis1ts.tpxzf1.exam1233.exempleigits_or_do_tesflgpleam123.exeple23e.exe2ee' $'No'
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'p.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_t_xtt.tx.toalralreadyexists.txzeadyexistabctxI_have_no_de.exampleigits_or_do_tsatts.example.p.3.exeepleez.' $'No'
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'therearemorethan3digi9ts1.tx.to.9r0inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'ealreadI_hlavthe.tabctx\xc3\xa9xam.exam12.tx.to.xeplple.exettxexamlplexample._abthave_n_dose..to.rearemorethan3digits123456890inthisnamtep.3.exeepleeabcd.xt.txtt.tx.to..exee_ists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'I_have_no_de.QalreadyabctxI_have_no_de.example1.exe.examplctxttaem123.exeple23xeigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tes' $'No'
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'ealCCFtxexamlplecttx\xc3\xa9xampI_haxempleigits_or_dxo_ts.3.exeeplabcd.ctxxtabttdo_tsle.exettabthave_n_dose..to.rearemorethan3digits12345abctaxatt6890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_ists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'alreadI_have_atatn_therearemoreI_have_n_dotsthan3digits1234567890intdhisnamabctxI_have_no_de.exampleigits_or_do_I_have_no_examplee.de.exampltherearemorethaen3digits1234567890inthisnamae.exeeigits_or_tstsattedotsyexists.exmple.txvz' $'No'
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'exmmleealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.etherearemorethan3digits1.tx.toabct.23456123.exe7890inthisname.exexampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.atxz' $'No'
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'I_haxempleigits_or_dxo_ts.3.exeeplabcdc.ctxxtabttdo_ts' $'No'
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'1.exexamQI_have_no_de.Qalrenadyexis1ts.txzf1.exam123.exeple23.exempleigitstherearemorethan3digits1.tx.toabct.2abcd.ctxxtherearemorethan3digits1.tx.to.234567890inthisname.exettexample.txz56123.exe7890inthisname.exe_or_do_tesflgpleam123.exeple23.exe' $'No'
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'I_have_no_de.QalreadyabctxI_have_no_de.examipleigits_or_do_tsattexp.lQflg3.exeepleeis1ts.txzf1.exam123.exeple23.exemealreadI_hlavthe.tabctx\xc3\xa9xam.exam12.tx.to.xeplple.exettxexamlplexample._abthave_n_dose..to.rearemorethan3digits123456890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_istsabcttx\xc3\xa9xample.exett.example.txzpleigits_or_dos' $'No'
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'therearemoexamlplexample._have_n_dose.I_have_no_digits_Qalreadyexists.txzflgor_dotsalreQflgists.txnzrethan3digits1.tx.toabct.2abcd.ctxxtherearemorethan3digits1.tx.to.234567890inthisname.exettexample.txz56123.exe7isname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'abctxI_have_no_de.extherearemorethan3digits1.tx.toabct.2abcd.ctxxtherearemorethan3digits1.tx.to.234567890inthisname.exettexample.txz56123.exe7890insthisname.exeampleigits_or_do_tsatt' $'No'
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'ex1ple' $'No'
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'I_ahave_no_digits_Qalreadyexixsts.txzflgor_dotsalreQflgists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'ealreadI_hlave_ists.exp.lQQfI_have_no_de.xQalreadyabctxI_have_no_de.etherearemorethan3digits1.tx.toabct.23456123.exe7890inthisname.exexampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txz' $'No'
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'aabcd.xI_have_noNVZuOMM.3.exeeplee_digits_or_dotsbct' $'No'
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'\xc3\xa9xa1mpl1.exaem123.exoI__have.exae' $'No'
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $'1.exexamQflgpleam123p.exeple23.exeabctxatt' $'No'
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'abctxat1.exexamQI_have_no_de.Qalrenadyexis1ts.txzf1.exam123.exeple23.exempleigitstherearemorethan3digits1.tx.toabct.2abcd.ctxxtherearemorethan3digits1.tx.to.234567890inthisname.exettexample.txz56123.exe7890inthisname.exe_or_do_tesflgpleam123.exeple23.exet' $'No'
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'therearemorethant3digits1.tx.to.234567890inthiI_have_mno_de.Qalreab1.examlplexample._have_n_I_have_no_digits_or_dotsaltreadyexists.txzdose.I_have_no_digits_Qalreadyexists.txzflgor_dotsalreQflgists.txnzs\xc3\xa9xample.pexaaesname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'ab.exxaemctx\xc3\xa9xe.exett' $'No'
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'I_e.examplctxttalreadyexistse.ts' $'No'
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'e.examplleabctxtebe.examlet' $'No'
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'p.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexiNVZuOMM.3.exeeplees1lts.txzf1.exam123.exedple23.exempleigits_or_do_teslg3.exeepleeabcd.xt.txtt.tx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'alreadI_have_n_dotsyeC\xc3\xa9xampl1.exaem123.exeple23.exee.exaeFxists.nexample.txvz' $'No'
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'e.examplleabctxtee.exthere.aremorexamlplexample._have_n_I_have_no_digits_or_dotsaltreadyexists.txzdose.I_have_no_digitsi_Qalreadyexists.txzflgor_dotsalreQflgists.txnzethan3diabctxttname.exeamplet' $'No'
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'p.3.exeepleeabcd.xt.txtt.txp.to.' $'No'
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'I_hQave_n_de.yexeistse.tsexett' $'No'
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'ealreadI_hlavthe.tabctx\xc3\xa9xam.exam12.tx.to.xeplple.texettxexamlplexample._abcttx\xc3\xa9xample.exettts.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'1.exexamQflgpleealreadI_hlave_is\xc3\xa9xamI_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxttple.exaets.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.etherearemorethan3digits1.tx.toabct.23456123.exe7890inthisname.exexampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txzam123.exple23.exe' $'No'
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'NZPsZ1.exexamQI_have_nao_de.Qalream123.exeplee23.exempleigits_or_do_tesflgpleam123.exeple23.exeuOM' $'No'
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $'.3.exctp.lQflg3.exeepleexxtt' $'No'
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'aldyexists.txzeadyexiI_have_tn_dotssts.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'1.exe.examp.3.exeeplabcd.ctp.lQflp.lQQfI_eadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.g3.exeepleeeaem123.exeple23xe' $'No'
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'therearemor1.e\xc3\xa9xampl1.exaI_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_tseam123abI_hCFave_\xc3\xa9xample.exaen1.exam123.exeple23.exeo_digits_or_dotsalreadyexists.txzQct.exeple23.exee.exaexe.examplctxttaem123.exeple23xeethan3digits1.tx.to.23456123.exe7890inthisnameabcd.ctxxttexe' $'No'
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'ealreadI_hlavthe.tabctx\xc3\xa9xam.exam12.tx.to.xeplple.exettxexamlplexample._abcttx\xc3\xa9xampI_haxempleigitxs_or_dxo_ts.3.exeeplabcd.ctxxtabttdo_tsle.exettabthave_n_dose..to.rearemorethan3digits12345abctaxatt6890inthisnamep.3.exeepleeabcd.xt.txtt.tx.to..exee_ists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'NPsZ1.exexamQI_have_nao_de.Qalream123.exeplee23.exempleigiQts_or_do_te3.exeuOM' $'No'
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'alreadI_have_atatn_.txvz' $'No'
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'abat' $'No'
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'tI_hQave_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_tsherearemorethan3digits1.xe7890inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'\xc3\xa9xa.mpl1.exaem123.exeple23.exee.exae' $'No'
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'.exampleealreadtherearemorethan3digits1234567890inthisname.exeI_hlave_ists.example.txz' $'No'
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'\xc3\xa9xa1mplx1.exaem123.exeple23.exee.exalQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam12its_or_do_teslge' $'No'
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'I_have_no_de.exampleigits_or_I_have_no_deI_have_no_digits_or_dotsalreadyexists.txz.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctabctx\xc3\xa9xample.exettxxttdo_ts' $'No'
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'NOVPsI_haabctxI_have_no_de.exampleigits_or_do_tsattve_no_digits_alreadyexists.txzflgor_dotsalreQzflgists.txzZuOM' $'No'
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 $'\xc3\xa9xa1.exee.exae' $'No'
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 $'ee.exam.example' $'No'
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'ealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigitsexamplee._or_do_tsaalreadyexists.I_have_mno_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_tsexample.txzttexis1ts.txzf1.exam123.exeple23.exz' $'No'
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'\xc3\xa9xample.e.3.xexeeplaeQxaQmple.Tbcd.ctp.lQflg3.exeepleexxttxa' $'No'
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 $'\xc3\xa9xtherearemorethan3digits12345123.exe67890inthiisnample.exae' $'No'
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 $'ab1.exam123.exeple23.exetxettherabearemorethant3digits1.tx.to.234567890inthisname.exet' $'No'
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'1.exe.exI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempNVZuOMM.3.exeepleeleigits_or_do_tI_have_no_de.QalreadyabctxI_atathave_no_de.examipleigits_or_do_tsattexp.lQflg3.exeepleeis1ts.txzf1.exam123.exeple23.exempleigits_or_dosesamplctxttaem123.exeple23xe' $'No'
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 $'examI_hQave_no_de.Qalreadyexists.txzgits_or_do_tslplI_have_n_dose.' $'No'
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'l\xc3\xa9xaxmple.exe' $'Yes'
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 $'ealreadI_hlave_ists.exp.lQQfI_have_no_de.xQalreadyabctxI_have_no_de.etherearemorethan3digits1.tx.toabct.23456123.exe7890inthisname.exexampleigits_or_do_tsaalreadyexists.example.txzttexI_haxempleigits_or_dxo_alreadI_have.tx.to._ists.ep.3.exeepleeI_have_no_de.exampleigits_or_I_have_no_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_ts.3.exeeplabcd.ctxxdttdo_tsxample.txzeets.3.exeeplabcd.ctxxttdo_tsis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txz' $'No'
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 $'exampexampleec.exampleabctxttle.T' $'No'
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'\xc3\xa9xtherearemorethan3digits12e345123.exe67890inthiisnample.exae' $'No'
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'\xc3\xa9xa1mplxe1.exaem123.exeple23.exee.exae' $'No'
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $'alreadyyexists.aexampp.3.exeepleetxz' $'No'
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 $'1.exe.examp.3.exeeplabcd.ctp.lQflp.lQQfI_eadyexists.example.txzttherearemorethan3digits1234567890inthisname.exetexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.g3.exeepleeeaem123.exeple23xe' $'No'
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'p.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txztteabctI_have_n_dotsxI_have_noleigits_or_do_123.exe' $'No'
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'\xc3\xa9xa1mpl1.exaem123.exoI__have_no_digiseple23.exee.exae' $'No'
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'therearemorethan3digits123456890inththere.aremorethan3digitms1.tx.to.r234567890inthisname.exeisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'I_have_no_de.exampleigits_or_I_have_no_de.QalreadyeI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tests.txzf1.exam123.exeple23.exempleirtdo_ts' $'No'
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'1.exe.exI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_tesamplctxttaem123.exeple23alreadI_have.tx.to._ists.ep.3.exeepleexample.txzeee' $'No'
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'examlplexample._have_n_I_have_no_digits_or_dotsaltresadyexistseQflgists.txnz' $'No'
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'abctxxtt' $'No'
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $'1.exexamQflegpleam123.exeple23.exe' $'No'
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'oI_have_I_have_no_de.exampltherearemorethan3digits1234567890inthisnamae.exeeigits_or_do_tsno_digits_o' $'No'
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 $'ab1.exampt' $'No'
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 $'abctxat1.exexamQI_have_no_de.Qalrenadyexis1ts.txzf1.exam123.exepl.e23.exempleigitstherearemorethan3digits1.tx.toabct.2abcd.ctxxtherearemorethan3digits1.tx.to.234567890inthisname.exettexample.txz56123.exe7890inthisname.exe_or_do_tesflgpleam123.exeple23.exet' $'No'
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $'NO_VPsI_haabctxI_have_no_de.exampleigits_or_do_tsattve_no_digits_alreadyexists.txzflgor_dotsalreQzflgists.txzZuOM' $'No'
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $'\xc3\xa9xaI_have_\xc3\xa9xample.exaeno_digits_or_dotsalreadyexists.txzQmple.e.3.xexeeplaexaQmple.Tbcd.ctp.lQflg3.exeepleexxttxae' $'No'
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 $'.alreadI_have_n_dotsyexists.example.txI_have_no_de.exampleigits_or_do_tsvz' $'No'
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'.exam112e.tx.to.xepl' $'No'
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $'l\xc3\xa9xaxmple.e.xe' $'No'
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 $'I_have_\xc3\xa9xample.exaen1.exam12ealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigitsexamplee._or_do_tsaalreadyexists.I_have_mno_de.Qalreadyexists.txzf1.exam123.exeple23.exempleigits_or_do_tsexample.txzttexis1ts.txzf1.exam123.exeple23.exz3.exeple23.exeo_digits_or_dotsalreadyexists.txzQ' $'No'
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'alreadyyexisealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigitsexamplee._or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exzts.aexampp.3.exeepleetxz' $'No'
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 $'.3.exeep' $'No'
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'.3.exeeplabcd.ctp.lQflg3.exeepleexxtalreadI_have_n_dotsyexists.example.txI_have_no_de.exampleigits_.exam112.tx.to.xeplor_do_tsvzt' $'No'
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $'altherearemoreI_have_n_dotabcQalreadyexists.ttxzflxgtsthan3digits1234567890inthisname.exereadyexists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'p.lQQfI_havI_have_no_de.QalreadyabctxI_have_no_de.examipleigits_or_do_tsattexp.lQflg3.exeepleeis1ts.txzf1.exam123.exeple23.exempleigits_or_dose_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsattexiNVZuOMM.3.exeeplees1lts.txzf1.exam123.exedple23.exempleigits_or_do_teslg3.exeepleeabcd.xt.txtt.tx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 $'\xc3\xa9xampl1.exaem123abI_have_\xc3\xa9xample.exaen1.exam1NOVPsZuOM.txzQct.exeple23.exee.exae' $'No'
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'1.exexamQI_have_no_de.Qalreadyexis1ts.txzf1.exam123.exeplee23.exempleigits_or_d.3.exeeplabcd.ctp.lQflp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.exampleigits_or_do_tsaalreadyexists.example.txztgudadVYHtexis1ts.txzf1.exam123.exeplQe23.exempleigits_or_do_txtt.tx.to.g3.exeepleexxtto_tesflgpleam123.exeple23.exe' $'No'
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'alreadI_have_n_hdotsyexists.example.txvz' $'No'
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 $'e.examplleabctxtee.eextherearemorethan3digits1.tx.to.23456i7890inthisname.exeamplet' $'No'
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 $'therearemor1.exe.examplctxttaem123x.exeple23xeethan3digits1.tx.to.23456123.exe7890inthisnameabe.examplexxttexe' $'No'
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 $'NPsZu\xc3\xa9xa1mpl1.exaem123.exoI__ha1.exexamQflgpleealreadI_hlave_ists.exp.lQQfI_have_no_de.QalreadyabctxI_have_no_de.etherearemorethan3digits1.tx.toabct.23456123.exe7890inthisname.exexampleigits_or_do_tsaalreadyexists.example.txzttexis1ts.txzf1.exam123.exeple23.exempleigits_or_do_txtt.tx.to.ample.txzam123.exple23.exeve.exaeM' $'No'
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $'a23.e2xeples.txz' $'No'
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'.exam12.3.exeple' $'No'
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'FWYVZodEW' $'No'
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $'therearemexample.Torethan3digits1.tx.to.e23456i789inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 $'alreadI_have_atatn_therearemoreI_have_n_dotsthan3digits12345r67890intdhisnamabctxI_have_no_de.exampleigits_or_do_I_have_no_examplee.de.exampltherearemorethaen3digits1234567890inthisnamae.exeeigits_or_tstsattedotsyexists.exmple.txvz' $'No'
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 $'..txt' $'No'
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 $'exam_ple.com' $'No'
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $'example.xlsx' $'No'
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'invalid_name' $'No'
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 $'example.1234.txt' $'No'
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'example.TXt' $'No'
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 $'example.txt.' $'No'
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 $'.exetxt' $'No'
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'abcalreadyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $'o.tx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 $'.t.x.to.' $'No'
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 $'\xc3\xa9xample.e' $'No'
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 $'\xc3\xa9xamabcd.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'.t.123.exeo.' $'No'
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'\xc3\xa9xaemple.exe' $'No'
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $'aebcalreadyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'labcalreadyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'exameple' $'No'
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 $'aebcalrea\xc3\xa9xamabcd.txttple.edyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'.exampo.tx.to.le' $'No'
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 $'.t.t.123.exeo..to.' $'No'
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 $'.exxaample' $'No'
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'eemxample.' $'No'
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 $'o.tx..to.' $'No'
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 $'o.tx...t.t.123.exeo..to.to.' $'No'
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 $'.exxaamplabcalreadyexisttxzd.txttle' $'No'
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 $'aebca\xc3\xa9xaemple.exelreadyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 $'o.tx.to.example' $'No'
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 $'.ttherearemorethan3digits1234567890inthisname.exe.x.to.' $'No'
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 $'\xc3\xa9axamabcd.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 $'abcd.txtt.ttherearemorethan3digits1234567890inthisname.exe.x.to.' $'No'
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 $'aabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisname.exe.x.to.' $'No'
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 $'.ttherearemorethan3digits123456789.example0inthisname.exe.x.to.' $'No'
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 $'aabcalreadyexisttxzd.txttbced.txtt.ttherearemorethan3digits1234567890inthisname.exe.x.to.exampple.' $'No'
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 $'o.tx...t.t.123example..exeo..to.to.' $'No'
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 $'aebca\xc3\xa9sxaemple.exelreadyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 $'.exampmle' $'No'
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 $'aebcalrea\xc3\xa9xamabcd.txttple.tt' $'No'
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 $'.\xc3\xa9xo.tx...t.t.123example..exeo..to.to.ample.e' $'No'
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 $'abo.tx...t.t.123.exeo..to.to.cd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 $'\xc3\xa9x.tx.to.aaebcalreadyexisttxzd.txttmabcd.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 $'o.tx...t.t.123example..exeo..taebcalreadyexisttxzd.txtto.' $'No'
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 $'\xc3\xa9xamabxcd.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 $'o.tx.tto.' $'No'
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 $'aebaebcalrea\xc3\xa9xamabcd.txttple.ttca\xc3\xa9sxaemple.exelreadyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 $'.ttherearemeorethan3digits1234567890inthisname.exe.hx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 $'o.t.to.example' $'No'
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 $'aabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3\xc3\xa9xamabcd.txttple.edi' $'No'
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 $'12.exxaamplabcalreadyexisttxzd.txttle3.exe' $'No'
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 $'\xc3\xa9xa\xc3\xa9xample.emabxcd.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 $'\xc3\xa9xa.\xc3\xa9xample.emabxcd.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 $'.eaabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisname.exe.x.to.xample' $'No'
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 $'Hle' $'No'
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 $'.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.e' $'No'
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 $'alre\xc3\xa9xample.exe' $'Yes'
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 $'\xc3\xa9xa\xc3\xa9xample.emabxcd.txttple.eabo.tx...t.t.123.exeo..to.to.cd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 $'therearemorethan3digits12345i67890inthisnhame.exe' $'No'
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 $'\xc3\xa9xa\xc3\xa9xample.emabxcd.txttplme.e' $'No'
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 $'o.t.to.exam\xc3\xa9xample.eple' $'No'
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 $'aebca\xc3\xa9dsxaemple.exelreadyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 $'CDLe.t.t.123.exeo..to.Q' $'No'
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 $'\xc3\xa9xa\xc3\xa9xample.emabxcd.txttple.eabo.tx...t.t.12\xc3\xa9xamabcd.txttple.e.e.xeo..to.to.cd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 $'\xc3\xa9xal\xc3\xa9xample.emabxcd.txttplme.e' $'No'
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 $'\xc3\xa9xal\xc3\xa9xample.aemabxcd.txttplme.e' $'No'
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 $'alre\xc3\xa9xample.exee' $'No'
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 $'.eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemorethan3digits1234567890inthisname.exe.x.to.xample' $'No'
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 $'\xc3\xa9xam\xc3\xa9xample.exeple.e' $'No'
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 $'aebca\xc3\xa9dsxaemple.exelreadytexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 $'therearemoHlerethan3digits12o.tx...t.t.123example..exeo..taebcalreadyexisttxzd.txtto.345i67890inthisnhame.exe' $'No'
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 $'.eo.tx..to.xxa.ttherearemorethan3digits1234567890inthisname.exe.x.to.ample' $'No'
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 $'CDLe.t.t.123.exeo..toQ' $'No'
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 $'.eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3digits1234567890inthisname.exe.x.to.xample' $'No'
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 $'.' $'No'
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 $'.eaabcalreadyexisttxzd.t\xc3\xa9x.tx.to.aaebcalreadyexisttxzd.txttmabcd.txttple.exttbcd.txtt.ttherearemorethan3digits1234567890inthisname.exe.x.to.xample' $'No'
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 $'QVam' $'No'
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 $'al.tx.to.re\xc3\xa9xample.exee' $'No'
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 $'.eo.tx..tlabcalreadyexisttxzd.txtto.xxa.ttherearemorethan3digits1234567890inthisname.exe.x.to.ample' $'No'
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 $'.eo.tx..tlabcalreadyexisttxzd.txtto.xxa.ttherearemoorethan3digits1234567890inthisnam.ttherearemeorethan3digits1234567890inthisname.exe.hx.to.e.exe.x.to.ample' $'No'
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 $'\xc3\xa9xa\xc3\xa9xample.emabxcd.txlttplme.e' $'No'
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 $'eemxaeemple.' $'No'
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 $'\xc3\xa9xamab\xc3\xa9x.tx.to.aaebcalreadyexisttxzd.txttmabcd.txttple.ecd.txtttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 $'\xc3\xa9xa\xc3\xa9xample.emabxcd.txttple.eabo.tx...t.tt.12\xc3\xa9xamabcd.txttple.e.e.xeo..to.to.cd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 $'Hleo.tx.tto.' $'No'
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 $'\xc3\xa9axamabc.d.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 $'.eaabcalreadyexisttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890inthisname.e.xe.x.to.xample' $'No'
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 $'\xc3\xa9xa\xc3\xa9xample.emabxcd.txttple\xc3\xa9xamabcd.txttple.e.e.xeo..to.to.cd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 $'aebcalrea\xc3\xa9xamaabcalreadyexisttxzd.txttexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 $'aebcaclreadyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 $'.t.t.123.e.xeo..to.' $'No'
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 $'aeaebca\xc3\xa9dsxaemple.exelreadyexisttxzd.txttbcalreadyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 $'aebaebcalrea\xc3\xa9xamabcad.txttple.ttca\xc3\xa9sxaemple.exelreadyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 $'ample' $'No'
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 $'.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890inthisname.e.to.xample' $'No'
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 $'ampal.tx.to..re\xc3\xa9xample.exeele' $'No'
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 $'QV.exxaamplabcalreadyexisttxzd.txttleam' $'No'
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 $'QQVam' $'No'
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 $'aebcalrea\xc3\xa9xamabcd.txxttple.tt' $'No'
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 $'abcal\xc3\xa9xaemple.exereadyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 $'alr.t.t.123.e.xeo..to.e\xc3\xa9xample.exee' $'No'
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 $'aabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisna1me.exe7.x.to.' $'No'
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 $'\xc3\xa9xa.\xc3\xa9xample.emabe' $'No'
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 $'.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890intaabcalreadyexisttxzd.txttbcd.txtt.ttherearalreadyexists.txzemorethan3digits1234567890inthisna1me.exe7.x.to.hisname.e.to.xample' $'No'
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 $'\xc3\xa9xa.\xc3\xa9xample.bemabxcd.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 $'abcal\xc3\xa9xa123.exeemple.exereadyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 $'o.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890inthisname.e.to.xample.t.to.example' $'No'
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 $'o.tx.aebca\xc3\xa9dsxaemple.exelreadyexisttxzd.txtt.to.' $'No'
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 $'aaebcalreadyexisttxzd.txtto.tx.aebca\xc3\xa9dsxaemple.exelreadyexisttxzd.txtt.to.abcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisna1me.exe7.x.to.' $'No'
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 $'ulUJxJw' $'No'
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 $'.lexxaample.exampmle' $'No'
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 $'aabcalreadyexisttxzd.txttbced.txtt.ttherearemorethan3digits1234567890inthisnax.to.exampple.' $'No'
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 $'\xc3\xa9xa\xc3\xa9xampl.e.emabxcd.txlttplme.e' $'No'
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 $'\xc3\xa9xxample.exe' $'No'
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 $'\xc3\xa9xa\xc3\xa9xample.emabxcd.txttple.eabo.tx...t.t..123.exeo..to.to.cd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 $'aebcalrea\xc3\xa9xamabcd.txttplet.edyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 $'\xc3\xa9a\xc3\xa9xa\xc3\xa9xample.emabxcd.txttple.eabo.tx...t.t.12\xc3\xa9xamabcd.txttple.e.e.xeo..to.to.cd.txttxamabcd.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 $'aebca\xc3\xa9xaemple.exelreadyexisttxzd..eo.tx..to.xxa.ttherearemts1234567890inthisname.exe.x.to.ampletxtt' $'No'
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 $'lHHl' $'No'
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 $'ampal.tx.to..re\xc3\xa9xam.ple.exeele' $'No'
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 $'aabcalreadyexistttxzd.txttbcd.txtt.ttherearemorethan3\xc3\xa9xamabcd.txttple.edi' $'No'
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 $'HlHe' $'No'
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 $'o.tx...t.t.123example..exeo..to.teo.' $'No'
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 $'\xc3\xa9xal\xc3\xa9xample.aemabxcd.txt.e' $'No'
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 $'.eaabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisname.exe.x.xample' $'No'
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 $'.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ampl.t.123.exeo3.e.e' $'No'
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 $'\xc3\xa9xa\xc3\xa9xample.emabxcd.txlttplme..exampmlee' $'No'
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 $'ulUJxJwo.tx..to.' $'No'
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 $'o.tx...t.t.12aebcalrea\xc3\xa9xamabcd.txttplet.edyexisttxzd.txtt3example..exeo..to.to.' $'No'
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 $'aabcalreadyexisttxzd.txttbcd.txtt3.ttherearemorethHlean3digits1234567890inthisname.exe.x.to.' $'No'
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 $'o.tx...t.t.123examptle..exeo..to.to.' $'No'
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 $'.ttherearemorethan3di\xc3\xa9xa\xc3\xa9xample.emabxcd.txttple.egits1234567890inthisname.exe.x.to.' $'No'
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 $'x\xc3\xa9axamabc.d.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 $'ampleabcal\xc3\xa9xa123.exeemple.exereadyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 $'\xc3\xa9axamabecd.txttpl\xc3\xa9x.tx.to.aaebcalreadyexisttxzd.txttmabcd.txttple.ee.e' $'No'
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 $'.eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.x.to.xample' $'No'
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 $'aebca\xc3\xa9dsxaemple.exelreadytexisttxzd.tabcal\xc3\xa9xa123.exeemple.exereadyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 $'.tt.to.' $'No'
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 $'ex.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890inthisnamoe.e.to.xampleameple' $'No'
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 $'.eaabcalreadyexisttxzd.t\xc3\xa9x.tx.to.aaebcalreadyexisttxzdhan3digits1234567890inthisname.exe.x.to.xample' $'No'
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 $'o.tx...t.t.12ax\xc3\xa9axamabc.d.txttple.eebcalrea\xc3\xa9xamabcd.txttplet.edyexisttxzd.txtt3example..exeo..to..to.' $'No'
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 $'\xc3\xa9axamabecd.txttpl\xc3\xa9x.tx.to.aaebcalreadyexisttxztxttmabcd.txttple.ee.e' $'No'
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 $'..ttx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 $'abcal\xc3\xa9xa123.exeemple.exereadyexisttxbzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 $'Hleo.txt.tto.' $'No'
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 $'o.tx.to.\xc3\xa9xa\xc3\xa9xampl.e.emabxcd.txlttplme.e' $'No'
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 $'.t.t.123.e.xeo.tx.aebca\xc3\xa9dsxaemple.exelreadyexisttxzd.txtt.to.o..to.' $'No'
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 $'alreaebcalrea\xc3\xa9xamabcd.txttplet.edyexisttxzd.txttadyexists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 $'\xc3\xa9xamabCDLe.t.t.123.exeo..to.Qxcd.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 $'o.tx...t.t.123examplex.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890inthisnamoe.e.to.xampleameplee..exeo..to.teo.' $'No'
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 $'.t.t.123.e.xeo.tx.aebca\xc3\xa9dsxaemple.eHlHexelreadyexisttxzd.txtt.to.o..to.' $'No'
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 $'.exampml' $'No'
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 $'MmaD' $'No'
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 $'OkzLhkzAu' $'No'
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 $'ex.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.t\xc3\xa9xample.exetherearemorethan3digits1234567890inthisnamoe.e.to.xampleameple' $'No'
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 $'HlCDLe.t.t.123.exeo..to.eQ' $'No'
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 $'\xc3\xa9xa\xc3\xa9xample.emabxcd.txttple.eabo.tx...t.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 $'\xc3\xa9axamabecd.txttpl\xc3\xa9x.tx.to.aaebcalreadyexisttxzd.txtetmabcd.txttple.ee.e' $'No'
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 $'\xc3\xa9xamab\xc3\xa9x.tx.to.aaebcalreadyexistQQVamtxzd.txttmabcd.txttple.ecd.txtttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 $'therearemoHlerethan3digits12o.tx...t.t.123example...exxaampleexeo..taebcalreadyexisttxzd.txtto.345i67890inthisnhame.exe' $'No'
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 $'\xc3\xa9xa.\xc3\xa9xample.bemabxcd.xttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 $'.eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemorae.x.to.xample' $'No'
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 $'.tthereaeremorethan3di\xc3\xa9xa\xc3\xa9xample.emabxcd.txttple.egits1234567890inthisname.exe.x.to.' $'No'
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 $'aebcalrea\xc3\xa9xamabcd.txttple.\xc3\xa9edyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 $'.tt.t.eo.tx..tlabcalreadyexisttxzd.txtto.xxa.ttherearemorethan3digits1234567890inthisname.exe.x.to.ampleo.' $'No'
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 $'.eo.tx..tlabcalreadyexisttxzd.txtto.xxa.ttherearemoorethan3digits1234567890inthCDLe.t.t.123.exeo..toQisnam.ttherearemeorethan3digits1234567890inthisname.exe.hx.to.e.exe.x.to.ample\xc3\xa9xal\xc3\xa9xample.aemabxcd.txt.e' $'No'
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 $'\xc3\xa9.xa.\xc3\xa9xample.emabe' $'No'
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 $'.\xc3\xa9xo.tx...t.t.123exam.t.x.to.ple..exeo..to.to.ample.e' $'No'
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 $'\xc3\xa9xam\xc3\xa9xam.t.t.123.exeo..to.ple.exeple.e' $'No'
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 $'\xc3\xa9axamabecd.txttpl\xc3\xa9x.tx.to.aaebcalreadyexisttxzd.txtetmabcd.txttple.ee.ce' $'No'
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 $'o.tx.aebca\xc3\xa9dsxaemple.exeelreadyexisttxzd.txtt.to.' $'No'
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 $'.exxaamplabcalreadyexisttxzd.txttlo.tx.aebca\xc3\xa9dsxaemple.exelreadyexisttxzd.txtt.to.e' $'No'
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 $'therearemorethan3digits12345690inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 $'aabcalready\xc3\xa9xample.exeexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisname.exe.x.to.' $'No'
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 $'.eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemorethan3digitas1234567890inthisname.exe.x.to.xample' $'No'
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 $'.eo.tx..to.xxa.ttherearemorethan3digits12364567890inthisname.exe.x.to.ample' $'No'
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 $'\xc3\xa9xa\xc3\xa9xample.emabxcd.tx.ttherearemorethan3digits1234567890inthisname.exe.x.to.lttplme.e' $'No'
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 $'alreaebcalrea\xc3\xa9xamabcd.txttplet.edyexisdttxzd.txttadyexists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 $'CDLe.t.t.123.exeaabcalreadyexisttxzd.txttbced.txtt.ttherearemorethan3digits1234567890inthisnax.to.exampple.o..to.Q' $'No'
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 $'aabcalrneadyexisttxzd.txttbcd.txtt3.ttherearemorethHlean3digits1234567890inthisname.exe.x.to.' $'No'
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 $'alr.t.t.o.tx.tto..t.x.to.ee' $'No'
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 $'o..tx...t.t.123example..exe\xc3\xa9x.tx.to.aaebcalreadyexisttxzd.txttmabcd.txttple.eo..to.to.' $'No'
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 $'.eaabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisname.edxe.x.xample' $'No'
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 $'abcd.txtt.ttherearemorettthan3digits1234567890inthisname.exe.x.to.' $'No'
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 $'alreaebcalrea\xc3\xa9xamabcd..eaabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisname.edxe.x.xampletxttplet.edyexisdttxzd.txttadyexists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 $'aabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisn.' $'No'
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 $'\xc3\xa9xal\xc3\xa9xample.aemabxcd.txttplmeo.tx.tto.' $'No'
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 $'.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890intaabcalreadyexisttxzd.txttbcd.txtt.ttherearalreadyexists.txzemorethan3digits1234567890inthisna1me.exe7.x.to.hisname.e.toxample' $'No'
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 $'\xc3\xa9xamabcd.txttpo.tx.tto.le.e' $'No'
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 $'aebca\xc3\xa9dalre\xc3\xa9xample.exesxaemple.exelreadytexisttxzd.tabcal\xc3\xa9xa123.exeemple.exereadyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 $'axe\xc3\xa9xample.exee' $'No'
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 $'.ttherearemeorethan3digits1234567890inthisname.e.xe.hx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 $'aabcalready\xc3\xa9xample.exeexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisdname.exe.x.to.' $'No'
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 $'\xc3\xa9.xa.\xc3\xa9xample.o.t.to.exam\xc3\xa9xample.epleemabe' $'No'
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 $'\xc3\xa9x.tx.to.aaebcalreaebca\xc3\xa9dsxaemple.exelreadytexisttxzd.tabcal\xc3\xa9xa123.exeemple.exereadyexisttxzd.txtttmabcd.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 $'\xc3\xa9xamabxcd.txtHletple.e' $'No'
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 $'o.t.to.eple' $'No'
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 $'aabcalreadyexistttxzd.txttbcd.txtt.ttherearemorethan3\xc3\xa9xamabcd.txttpl.e.edi' $'No'
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 $'Hleo.txt.o.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemxorethan3digits1234567890inthisname.e.to.xample.t.to.exampletto.' $'No'
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 $'aabcalreadyexisttxzd.txttbcd.txtt.ttherearemHlHeorethan3digits1234567890inthisn.' $'No'
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 $'ex.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcdgits1234567890inthisnamoe.e.to.xampleameple' $'No'
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 $'\xc3\xa9xao.tx.to.\xc3\xa9xa\xc3\xa9xampl.e.emabxcd.txlttplme.ele.ee' $'No'
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 $'alreaebcalrea\xc3\xa9xamabcd..tbcd.txtt.ttherearemorethan3digits1234567890inthisname.edxe.x.xampletxttplet.edyexisdttxzd.txttadyexists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 $'\xc3\xa9xamab\xc3\xa9x.tx.to.aaebcalreadyexisttxzd.txttmabcdc.txttple.ecd.txtttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 $'.eo.tx..tlabcalreadyexisttxzd.txtto.xxa.ttherearemoorethan3digits1234567890inthCDLe.t.t.123.exeo..toQisnam.ttherearemeorethan3digits1234567890inthisname.exe.hx.to.e.exe.x.to.ample\xc3\xa9xal\xc3\xa9xample.aemabxcd5.txt.e' $'No'
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 $'o.tx..o.tx.aebca\xc3\xa9dsxaemple.exeelreadyexisttxzd.txtt.to.to.' $'No'
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 $'alre\xc3\xa9xample.ex\xc3\xa9e' $'No'
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 $'\xc3\xa9xamabCDLe.t.t.123.exeo..to.Qxcd.tttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 $'ampleabcal\xc3\xa9xa123.exeemple.exeready.eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemorethan3digitas1234567890inthisname.exe.x.to.xampleexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 $'.eo.tx..to.xxa.ttherearemoretho.tx...t.t.123examplex.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890inthisnamoe.e.to.xampleameplee..exeo..to.teo.an3dio.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890inthisname.e.to.xample.t.to.examplegits12364567890inthisname.exe.x.to.ample' $'No'
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 $'\xc3\xa9xamabCDLe.t.t.123.exeo..to.Qxcd.taabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisn.ttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 $'.eaabcalreadyexisttxztd.toxttbcd.txtt.ttherearemorethan3digitcs1234567890inthisname.e.xe.x.to.xample' $'No'
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 $'.exampleeaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.x.to.xample' $'No'
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 $'..ttx.to.o.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890inthisname.e.to.xample.t.to.example' $'No'
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 $'o.tx.aebca\xc3\xa9dsxaempale.exeelreadyexisttxzd.txtt\xc3\xa9.to.' $'No'
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 $'aebca\xc3\xa9xaemple.eexelreadyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 $'Yo.t.to.exampleUG' $'No'
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 $'\xc3\xa9xamab\xc3\xa9x.tx.to.a.exampleaebcalreadyexisttxzd.txttmabcd.txttple.ecd.txtttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 $'\xc3\xa9xa\xc3\xa9xample.emabxcd.txttple.eabo.tx...t.txt\xc3\xa9xamabcd.txttple.et' $'No'
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 $'\xc3\xa9xao.tx.to.\xc3\xa9xa\xc3\xa9xamalre\xc3\xa9xample.exeepl.e.emabxcd.txlttplme.ele.ee' $'No'
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 $'.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemoretaebcalrea\xc3\xa9xamabcd.txttplet.edyexisttxzd.txtthan3digits1234567890inthisname.e.to.xample.d.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 $'alreaebcttherearemorethan3digits1234567890inthisname.edxe.x.xampletxttplet.edyexisdttxzd.txttadyexists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 $'o.tx...t.t.123.exe.t.x.to...to.to.' $'No'
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 $'.ttherearemeorethan3digits1234567890inthisame.e.xe.hx.to.' $'No'
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 $'aabcalreadyexisttHleo.tx.tto.xzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisn.' $'No'
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 $'.\xc3\xa9xo.tx...t.t.123examp12.exxaamplabcalreadyexisttxzd.txttle3.exele..exeo..to.to.ample.e' $'No'
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 $'\xc3\xa9xa.\xc3\xa9xample.bemaabxcd.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 $'\xc3\xa9axamabo.tx..o.tx.aebca\xc3\xa9dsxaemple.exeelreadyexisttxzd.txtt.to.to.ecd.txttpl\xc3\xa9x.tx.to.aaebcalreadyexisttxzd.txtetmabcd.txttple.ee.e' $'No'
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 $'\xc3\xa9mxa\xc3\xa9xample.emabxcd.txlttplme..exampmlee' $'No'
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 $'o.tx.to.examp' $'No'
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 $'\xc3\xa9xaemplee.exe' $'No'
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 $'.eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.xo.xample' $'No'
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 $'.eaabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits123abcd.txtt.ttherearemorethan3digits1234567890inthisname.exe.x.to.67890inthisname.exe.x.to.xample' $'No'
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 $'\xc3\xa9xa\xc3\xa9xample.emabxcd.txlttplmme..exampm.exampmllee' $'No'
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 $'exaample' $'No'
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 $'oYo.t.to.exampleU' $'No'
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 $'o.tx...txisttxzd.txtt.to.to...to.to.' $'No'
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 $'abcd.txtt.ttherearemorettthan3digits1234567890inthisname.exe..exampmleo.' $'No'
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 $'alex.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcdgits1234567890inthisnamoe.e.to.xampleameplere\xc3\xa9xample.exee' $'No'
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 $'\xc3\xa9.exxaamplabcalreadyexisttxzd.txttlo.tx.aebca\xc3\xa9dsxaemple.exelreadyexisttxzd.txtt.to.ex.tx.to.aaebcalreaebca\xc3\xa9dsxaemple.exelreadytexitsttxzd.teabcal\xc3\xa9xa123.exeemple.exereadyexisttxzd.txtttmabcd.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 $'o.tx...t.t.12ax\xc3\xa9axamabc.d.txttple.eebcalrea\xc3\xa9xamabcd.txttplet.edyexisttxzd.txtt3\xc3\xa9example..exeo..to..to.' $'No'
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 $'aebca\xc3\xa9dsxaemplei.exelreadytexisttxzd.tabcal\xc3\xa9xa123.exeemple.exereadyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 $'\xc3\xa9xamab\xc3\xa9x.tx.to.aaebcalreadyexisttxzd.txttmabcd.dtxttple.ecd.txtttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 $'djCJo.eo.tx..tlabcalreadyexisttxzd.txtto.xxa.ttherearemoorethan3digits1234567890inthisnam.ttherearemeorethan3digits1234567890inthisname.exe.hx.to.e.exe.x.to.amplesWi' $'No'
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 $'CDLe.t.t.123.exeaabcalreadyexisttxzd.txttbced.txtt.ttherearemorethan3digitsn1234567890inthisnax.to.exampple.o..to.Q' $'No'
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 $'.ttherearemorethan3digits1234567890inthisnam.eo.tx..to.xxa.ttherearemorethan3digits12364567890inthisname.exe.x.to.amplee.exe.x.to.' $'No'
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 $'aebcalrea\xc3\xa9xamao.tx.to.\xc3\xa9xa\xc3\xa9xampl.e.emabxcd.txlttplme.ebcd.txttple.edyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 $'abcd.txtt.t.eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.xo.xampletherearemorethan3digits1234567890inthisname.exe.x.to.' $'No'
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 $'o..tx...t.t.123example..exe\xc3\xa9x.tx.to.aaebcalreadyexisttxzd.txttdmabcd.txttple.eo..to.to.' $'No'
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 $'aelre\xc3\xa9xample.exee' $'No'
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 $'therearemoHlerethan3digits12to.tx...t.t.123example...exxaampleexeo..taebcalreadyexisttxzd.txtto.345i67890inthisnhame.exe' $'No'
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 $'o.tx..eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.xo.xampleaebca\xc3\xa9dsxaemple.exeelreadyexisttxzd.txtt.to.' $'No'
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 $'o.tx.aebca\xc3\xa9dsxaemple.exeelreadiyexisttxzd.txtt.to.' $'No'
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 $'examplabo.tx...t.t.123.exeo..to.to.cd.t' $'No'
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 $'aebcalrea\xc3\xa9xamabcd.txttpo..tx...t.t.123example..exe\xc3\xa9x.tx.to.aaebcalreadyexisttxzd.txttdmabcd.txttple.eo..to.to.le.tt' $'No'
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 $'\xc3\xa9xa\xc3\xa9xampl.e.ebaebcalrea\xc3\xa9xamabcd.txttple.ttmacdplme.e' $'No'
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 $'therearaebcalrea\xc3\xa9xamabcd.txttpo..tx...t.t.123example..exe\xc3\xa9x.tx.to.aaebcalreadyexisttxzd.txttdmabcd.txttple.eo..to.to.le.ttemorethan3digits12345690inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 $'CDLe.to.tx..eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.xo.xampleaebca\xc3\xa9dsxaemple.exeelreadyexisttxzd.txtt.to..t.123.exeaabcalreadyexisttxzd.txttbced.txtt.ttherearemorethan3digitsn1234567890inthisnax.to.exampple.o..to.Q' $'No'
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 $'.ttt.to.' $'No'
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 $'alreaebcttherearemorethan3digits1234567890inthisname.edxe.x.xampletxttplet.edyexisdttxzd.t\xc3\xa9xamabxcd.txttple.eidyexists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 $'.exampleeaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits12345678o.tx...t.t.123example..exeo..taebcalreadyexisttxzd.txtto.90inthisname.exe.x.to.xample' $'No'
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 $'.exampo.tx.aaebcalreadyexisttxzd.txtto.tx.aebca\xc3\xa9dsxaemple.exelreadyexisttxzd.txtt.to.abcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisna1me.exe7.x.to.to.le' $'No'
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 $'.eo.tx..to.xxa.ttherearem3orethan3digits1234567890inthisname.exe.x.to.ample' $'No'
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 $'aeaebca\xc3\xa9dsxaemple.exelreadyexisttxzd.txttherearemorethan3digits12345eemxample.i67890inthisnhame.exetbcalreadyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 $'.ttt.talr.t.t.o.tx.tto.o.eeo.' $'No'
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 $'\xc3\xa9xam\xc3\xa9xample.exeple.le' $'No'
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 $'.ttt.talr.t.t.o.tx.tto.o.e' $'No'
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 $'aebaebcalre.eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.x.to.xamplea\xc3\xa9xamabcd.txtple.ttca\xc3\xa9sxaemple.exelreadyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 $'exaebca\xc3\xa9dsxaemple.exelreadyexisttxzd.txttaample' $'No'
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 $'.eo.aebca\xc3\xa9dsxaemple.exelreadytexisttxzd.txtttx..to.xxa.ttherearemorethan3digits1234567890inthisname.exe.x.to.ample' $'No'
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 $'CDLe.to.tx..eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.xo.xampleaebca\xc3\xa9dsxaemple.exeelreadyexisttxzd.txtt.to..t.123.exeaabcalreadyexisttxzd.txttbced.txtt.ttherearem\xc3\xa9xa\xc3\xa9xample.emabxcd.txlttplme.eorethan3digitsn1234567890inthisnax.to.exampple.o..to.Q' $'No'
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 $'therearemoHlerethan3digits12to.tx...t.t.123example...exxaampleexeo..taebcal.eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemorethan3digitas1234567890inthisname.exe.x.to.xamplereadyexisttxzd.txtto.345i67890inthisnhame.exe' $'No'
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 $'ulUJxJwo.tx..toYo.t.to.exampleUG.' $'No'
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 $'aelere\xc3\xa9example.exee' $'No'
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 $'RKYe' $'No'
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 $'.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890intaabcalreadyexisttxzd.\xc3\xa9xa.\xc3\xa9xample.emabetxttbcd.txtt.ttherearalreadyexists.txzemorethan3digits1234567890inthisna1me.exe7.x.to.hisname.e.toxample' $'No'
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 $'C\xc3\xa9xam\xc3\xa9xample.exeple.leDLe.t.t.123.exeaabcalreadyexisttxzd.txttbced\xc3\xa9xal\xc3\xa9xample.aemabxcd.txt.ettherearemorethan3digitsn1234567890inthisnax.to.exampple.o..to.Q' $'No'
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 $'.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890intaabcalreadyexisttxzd.\xc3\xa9xa.\xc3\xa9xample.emabetxttbcd.txtt.CDLe.to.tx..eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.xo.xampleaebca\xc3\xa9dsxaemple.exeelreadyexisttxzd.txtt.to..t.123.exeaabcalreadyexisttxzd.txttbced.txtt.ttherearem\xc3\xa9xa\xc3\xa9xample.emabxcd.txlttplme.eorethan3digitsn1234567890inthisnax.to.exampple.o..to.Qttherearalreadyexists.txzemorethan3digits1234567890inthisna1me.exe7.x.to.hisname.e.toxample' $'No'
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 $'aebca\xc3\xa9xaempredadyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 $'aabcalreadyexistttxzd.txttbcd.txtt.ttherearemorethaxn3\xc3\xa9xamabcd.txttpl.e.edi' $'No'
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 $'.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemore.than3digits1234567890inthisname.e.to.xample' $'No'
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 $'.eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemorethan3digitas1234567890inthisname.exe.x.to.xampleo.tx.tto.' $'No'
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 $'.exampleeaabcalreadyexistthan3drigits12345678o.tx...t.t.123example..exeo..taebcalreadyexisttxzd.txtto.90inthisname.exe.x.to.xample' $'No'
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 $'\xc3\xa9xa\xc3\xa9xample.emabxcd.txlttplme..examptmlee' $'No'
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 $'.exaebcalrea\xc3\xa9xamabcd.txttple.\xc3\xa9edyexisttxzd.txttampml' $'No'
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 $'\xc3\xa9xamabCDLe.t.t.123.exeo..to.Qxcpd.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 $'C\xc3\xa9xam\xc3\xa9xample.exeple.leDLe.t.t.123.exeaabcalreadyexisttxzd.txttbced\xc3\xa9xal\xc3\xa9xample.aemabxcd.txt.etthereaeremorethan3digitsn1234567890inthisnax.to.exampple.o..to.Q' $'No'
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 $'e.t.t.123.exeo..to.Q' $'No'
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 $'eemxaeemmple.' $'No'
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 $'.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123exaxmple..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemore.than3digits1234567890inthisname.e.to.xample' $'No'
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 $'alreaebcalrea\xc3\xa9xamabcd..tbcd.txtt.ttherearemorethan3digits1234e567890inthisname.edxe.x.xampletxttplet.edyexisdttxzd.txttadyexists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 $'\xc3\xa9xaempC\xc3\xa9xam\xc3\xa9xample.exeple.leDLe.t.t.123.exeaabcalreadyexisttxzd.txttbced\xc3\xa9xal\xc3\xa9xample.aemabxcd.txt.ettherearemorethan3digitsn1234567890inthisnax.to.exampple.o..to.Qlee.exe' $'No'
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 $'\xc3\xa9xao.tx.to.\xc3\xa9xa\xc3\xa9xampl.e.emabxcd.txlttplme.eele.eee' $'No'
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 $'aebcalrea\xc3\xa9xamab.t.t.123.exeo..to.cd.txttple.\xc3\xa9edyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 $'aelre\xc3\xa9xam\xc3\xa9axamabecd.txttpl\xc3\xa9x.tx.to.aaebcalreadyexisttxzd.txttmabcd.txttpeemxaeemmple.le.ee.eple.exee' $'No'
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 $'\xc3\xa9xamabCDLe.t.t.123.exeo..to.abcd.txtt.t.eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.xo.xampletherearemorethan3digits1234567890inthisname.exe.x.to.Qxcd.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 $'alreaebcttherearemorethan3digits12345678xampletxttplet.edyexisdttxzd.txttadyexists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 $'QfZGFbPFj' $'No'
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 $'o.tx...txisttxzd.txtt.to.eto...to.to..txttple.e.e.xeo..to.to.cd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 $'\xc3\xa9xa.\xc3\xa9xaaebcalrea\xc3\xa9xamabcd.txttple.ttmple.emabxcd.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 $'.ttherearemorethan3di\xc3\xa9xa\xc3\xa9xample.emabxcd.txttple.egits1234567890inthisnabcal\xc3\xa9xa123.exeemple.exereadyexisttxzd.txtt.to.' $'No'
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 $'.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemoretaebcalrea\xc3\xa9xamabcd.txttplet.edyexisttxzd.txtthan3digits1234567890inthisname.e' $'No'
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 $'labcalreadyexisttxz\xc3\xa9xamabCDLe.t.t.123.exeo..to.Qxcd.txttple.ed.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 $'ex.eaabcalreadyexi.\xc3\xa9xo.tx...tp.3t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890inthisnamoe.e.to.xampleameple' $'No'
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 $'\xc3\xa9axamabecd.txttpl\xc3\xa9x.tx.to.aeaebcalreadyexisttxzd.txttmabcd.txttple.ee.e' $'No'
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 $'bKdJbDq' $'No'
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 $'lHaabcalreadyexisttxzd.txttbced.txtt.ttherearemorethan3digits1234567890inthisnax.to.exampple.l' $'No'
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 $'.eo.tx..to.xxa.tthereCDLe.t.t.123.exeo..toQarem3orethan3digits1234567890inthisname.exe.x.to.ample' $'No'
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 $'\xc3\xa9xao.taebaebcalrea\xc3\xa9xamabcad.txttple.ttca\xc3\xa9sxaemple\xc3\xa9xa\xc3\xa9xample.emabxcd.txttple.eabo.tx...t.txtt.exelreadyexisttxzd.txttx.to.\xc3\xa9xa\xc3\xa9xampl.e.emabxcd.txlttplme.eele.eee' $'No'
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 $'aebca\xc3\xa9xaemple.eexelreadyexist\xc3\xa9xa\xc3\xa9xample.emabxcd.tx.ttherearemorethan3digits1234567890inthisname.exe.x.to.lttplme.etxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 $'aebca\xc3\xa9xaebmple.exelreadyexisttxzd..eo.tx..to.xxa.ttherearemts1234567890inthisname.exe.x.to.ampletxtt' $'No'
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 $'fAefFQan.ttherearemorethan3digits1234567890inthisname.exe.x.to.ZV' $'No'
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 $'.eo.tx..to.xxa.tthereCDLe.t.t.123.exeo..toQarem3orethan3digits1234567890inthisname.exe.x.to.ampl\xc3\xa9x.tx.to.aaebcalreadyexisttxzd.txttmabcd.txttple.ee' $'No'
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 $'.eo.tx..to.xxa.ttherearem3orethan3digits1234567890inthisname.exe.x.taabcalrneadyexisttxzd.txttbcd.txtt3.ttherearemorethHlean3digits1234567890inthisname.exe.x.to.o.ample' $'No'
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 $'\xc3\xa9xamabCDLe.t.t.123.exeo..to.Qxcd.txttpleaebcalrea\xc3\xa9xamaabcalreadyexisttxzd.txttexisttxzd.txtt.e' $'No'
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 $'o.ttx.tto.' $'No'
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 $'\xc3\xa9x.tx.to.aaebcalreaebca\xc3\xa9dsxaemple.exelreadytexisttxzd.tabcal\xc3\xa9xa123.exeemp.le.exereadyexisttxzd.txtttmabcd.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 $'.eo.tx..to.xxa.ttherearemoretha3digits12364567890inthisname.exe.x.tao.ample' $'No'
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 $'ulUJxJwo.taebaebcalrea\xc3\xa9xamabcad.txttple.ttca\xc3\xa9sxaemple.exelreadyexisttxzd.txttx..toYo.t.to.exampleUG.' $'No'
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 $'\xc3\xa9xa\xc3\xa9xample.emabxcd.txttRKYe' $'No'
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 $'ulUJxJwo.tx..toYo.t.to.empl.' $'No'
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 $'CDLe.to.tx..eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3dr4567890inthisn9ame.exe.xo.xampleaebca\xc3\xa9dsxaemple.exeelreadyexisttxzd.txtt.to..t.123.exeaabcalreadyexisttxzd.txttbced.txtt.ttherearem\xc3\xa9xa\xc3\xa9xample.emabxcd.txlttplme.eorethan3digitsn1234567890inthisnax.to.exampple.o..to.Q' $'No'
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 $'.ttherearemorethan3di\xc3\xa9xa\xc3\xa9xample.emabxcd.txttple.egits1230inthisname.exe.x.to.' $'No'
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 $'alre\xc3\xa9xamo.tx...t.t.123example..exeo..taebcalreadyexisttxzd.txtto.ple.ex\xc3\xa9e' $'No'
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 $'\xc3\xa9axamabc.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 $'o.tx.to.ex.eo.tx..tlabcalreadyexisttxzd.txtto.xxa.ttherearemoorethan3digits1234567890inthCDLe.t.t.123.exeo..toQisnam.ttherearemeorethan3digits1234567890inthisname.exe.hx.to.e.exe.x.to.ample\xc3\xa9xal\xc3\xa9xample.aemabxcd.txt.eample' $'No'
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 $'CDLe.t.t.123.exeo..\xc3\xa9xa.\xc3\xa9xample.emabxcd.txttple.etoQ' $'No'
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 $'o.tx..eaabcalreadyexo.tx...txisttxzd.txtt.to.eto...to.to..txttple.e.e.xeo..to.to.cd.txttisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.xo.xampleaebca\xc3\xa9dsxaemple.exeelreadyexisttxzd.txtt.to.' $'No'
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 $'\xc3\xa9xal\xc3\xa9xample.emabxcd.etxttplme.e' $'No'
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 $'o.tx...t.t.123examptle..exeo..to.oto.' $'No'
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 $'\xc3\xa9xa\xc3\xa9xampl.e.emabxcd.txlttplmaeaebca\xc3\xa9dsxaemple.exelreadyexisttxzd.txttherearemorethan3digits12345eemxample.i67890inthisnhame.exetbcalreadyexisttxzd.txtte' $'No'
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 $'.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemoretaebcalprea\xc3\xa9xamabcd.txttplet.edyexisttxzd.txtthan3digits1234567890inthisname.e.to.xample.d.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 $'\xc3\xa9xa\xc3\xa9xample.emabxcd.txttRKYo.tx...t.t.123.exe.t.x.to...to.to.e' $'No'
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 $'\xc3\xa9x.tx.to.aaebcalreadyexisttxzd.txttmtabcd.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 $'aabcalreadyexistttxzd.txttbcd.txtt.tt\xc3\xa9xa.\xc3\xa9xample.bemabxcd.txttple.eherearemorethan3\xc3\xa9xamabcd.txttpl.e.edi' $'No'
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 $'\xc3\xa9xamab\xc3\xa9xa\xc3\xa9xampl.e.emabxcd.txlttplmaeaebca\xc3\xa9dsxaemple.exelreadyexisttxzd.txttherearemorethan3digits12345eemxample.i67890inthisnhame.exetbcalreadyexisttxzd.txtte\xc3\xa9x.tx.to.aaebcalreadyexisttxzd.txttmabcdc.txttple.ecd.txtttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 $'o.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890int\xc3\xa9xamabCDLe.t.t.123.exeo..to.Qxcpd.txttple.ehisname.e.to.xample.t.to.example' $'No'
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 $'aebca\xc3\xa9xaebmple.exelreadyexisttxzd..e.t.t.123.exeo..to.Qrearemts1234567890inthisname.exe.x.to.ampletxtt' $'No'
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 $'o.aabcalreadyexisttxzd.txttbced.txtt.ttherearemorethan3digits1234567890inthisnax.to.exampple..tx...t..t.123example..exe\xc3\xa9x.tx.to.aaebcalreadyexisttxzd.txttmabcd.txttple.eo..to.to.' $'No'
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 $'\xc3\xa9x.eo.aebca\xc3\xa9dsxaemple.exelreadytexisttxzd.txtttx..to.xxa.ttherearemorethan3digits1234567890inthisname.exe.x.to.ampleal\xc3\xa9xample.emabxcd.etxttplme.e' $'No'
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 $'alre\xc3\xa9xamo.tx...t.t.123example..exeo..taebcalraebcalrea\xc3\xa9xamabcd.txttple.\xc3\xa9edyexisttxzd.txtteadyexisttxzd.txtto.ple.ex\xc3\xa9e' $'No'
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 $'.\xc3\xa9xo.tx...t.t.123examp1a2.exxaamplabcalreadyexisttxzd.txttle3.exele..exeo..to.to.ample.e' $'No'
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 $'\xc3\xa9xtherearemorethan3digits1234567890inthisname.exeample.e' $'No'
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 $'.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890intaabcalreadyexisttxzd.\xc3\xa9xa.\xc3\xa9xample.emabetxttbcd.txtt.CDLe.to.tx..eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3drigits1234567890inthisname.exe.xo.xampleaebca\xc3\xa9dsxaemple.exeelreadyexisttxzd.txtt.to..t.123.exeaabcalreadyexisttxzd.txttbced.txtt.ttherearem\xc3\xa9xa\xc3\xa9xample.emabxcd.txlttplme.eorethan3digitsn1234567890inthisnax.to.exampple.o..to.Qttherearalreadyexina1me.exe7.x.to.hisname.e.toxample' $'No'
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 $'\xc3\xa9xamab\xc3\xa9x.tx.to.aaebcalreadyexisttxzd.txttmabcd.dtxttple.ecd.txt\xc3\xa9ttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 $'ex.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd.txtt.ttherearemor12.exxaamplabcalreadyexisttxzd.txttle3.exeethan3digits1234567890inthisnamoe.e.to.xampleameple' $'No'
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 $'ulUJxJwo.tux..to.' $'No'
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 $'\xc3\xa9mxa\xc3\xa9xample.emabxcd..txlttplmxe..exampmlee' $'No'
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 $'.ttherearemorethan3di\xc3\xa9xa\xc3\xa9xample.emabxcd.txttple.egits1234567aebca\xc3\xa9xaemple.exelreadyexisttxzd.txtt890inthisname.exe.x.to.' $'No'
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 $'.ttherearemorethan3di\xc3\xa9xa\xc3\xa9xample.emabxcd.txttple.egits1234567890inthi.eo.tx..tlabcalreadyexisttxzd.txtto.xxa.ttherearemorethan3digits1234567890inthisname.exe.x.to.amplexzd.txtt.to.' $'No'
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 $'.eaabc.alreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3digits1234567890inthisname.exe.x.to.xample' $'No'
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 $'o..tx...t.t.123example..exe\xc3\xa9x.tx.to.aaxebcalreadyexisttxzd.txttmabcd.txttple.eo..to.to.' $'No'
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 $'\xc3\xa9mxa\xc3\xa9xample.emabxcd..txlttplmxe..exampxmlee' $'No'
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 $'o..tx.o..t.t.123example..exe\xc3\xa9x.tx.to.aaebcalroeadyexisttxzd.txttdmabcd.txttple.eo..to.to.' $'No'
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 $'.eaabcalreadyexi.\xc3\xa9xo.tx...tp.t.123example..exeo..to.to.ample.esttxztd.toxttbcd...ttx.to.txtt.ttherearemorethan3digits1234567890inthisname.e.to.xample' $'No'
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 $'aebca\xc3\xa9xaemple.exelreadyexisttxzd..eo.tx..to.xxa.ttherearemts1234567890inthisnam.ttherearemorethan3di\xc3\xa9xa\xc3\xa9xample.emabxcd.txttple.egits1234567890inthi.eo.tx..tlabcalreadyexisttxzd.txtto.xxa.ttherearemorethan3digits1234567890inthisname.exe.x.to.amplexzd.txtt.to.e.exe.x.to.ampletxtt' $'No'
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 $'o..tx.o..t.t.123example..exe\xc3\xa9x.tx.to.aaebcalroeadye\xc3\xa9xal\xc3\xa9xample.aemabxcd.txttplme.exidsttxzd.txttdmabcd.txttple.eo..to.to.' $'No'
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 $'alreaebcalrea\xc3\xa9xamabcd..tbcd.txtt.ttherearemorethan3digits1234567890inthisname.edxe.x.xampletxtherearemorethan3digits1234567890inthisname.exettplet.edyexisdttxzd.txttadyexists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 $'\xc3\xa9axama..ttx.to.becd.txttpl\xc3\xa9x.tx.to.aaebcalreadyexisttxzd.txtetmabcd.txttple.ee.ce' $'No'
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 $'aeaebca\xc3\xa9dsxaemple.exelreadyexisttxzd.txttherearemorethan3digits12345eemxample.i67890inthisnhame.exeadyexisttxzd.txtt' $'No'
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 $'therearemorethan3digit.exe' $'Yes'
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 $'ulUJxJwo.taebaebcalrea\xc3\xa9xamabcad.txttple.ttca\xc3\xa9sxaemple.abcal\xc3\xa9xaemple.exereadyexisttxzd.txttexelreadyexisttxzd.txttx..toYo.t.to.exampleUG.' $'No'
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 $'CDLe.Lt.t.123.exeo..to.Q' $'No'
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 $'aeaebca\xc3\xa9dsxaemple.exelreadyexisttxzd.txttherearemorethan3digits12345eemxample.i67890intt' $'No'
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 $'therearemorethan3dampal.tx.to..re\xc3\xa9xample.exeeleigits1234567890inthisname.exe' $'No'
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 $'\xc3\xa9axamabecd.txttpl\xc3\xa9x.tx.to.aaebcalreadyexisttxztxttmabcd.txttple.exe.e' $'No'
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 $'alreaebcttherearemorethan3digits1234567890inthisname.edxe.x.xampletxttplet.edyexisdttxzd.eaabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisname.edxe.x.xample.txttadyexists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 $'\xc3\xa9xa.\xc3\xa9xample.emabxcd.txttpl.e.e' $'No'
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
  check 1002 $'aabcalreadyexisttxzd.txttbcd.txtt.ttherearemHlHeoaebca\xc3\xa9xaempredadyexisttxzd.txttrethan3digits1234567890inthisn.' $'No'
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
  check 1003 $'fAefFQan.ttoherearemorethan3digi.ZV' $'No'
  [ $? -eq 0 ] && echo "ok 1003 HEP_OK_TOKEN"
  check 1004 $'.eaabcalreadyexisttxzd.txttbcd.txtt.tth12.exxaamplabcalreadyexisttxzd.txttle3.exeerearemorethan3digits123abcd.txtt.ttherearemorethan3digits1234567890inthisname.exe.x.to.67890inthisname.exe.x.to.xample' $'No'
  [ $? -eq 0 ] && echo "ok 1004 HEP_OK_TOKEN"
  check 1005 $'\xc3\xa9xa\xc3\xa9xample.emabxcd.txlttplemme..exampm.exampmllee' $'No'
  [ $? -eq 0 ] && echo "ok 1005 HEP_OK_TOKEN"
  check 1006 $'.ttt.to' $'No'
  [ $? -eq 0 ] && echo "ok 1006 HEP_OK_TOKEN"
  check 1007 $'o.ttxt.tto.' $'No'
  [ $? -eq 0 ] && echo "ok 1007 HEP_OK_TOKEN"
  check 1008 $'aebca\xc3\xa9xaemple.exelreadyexisttxzd..eo.tx..to.xxa.ttherearemts1234567890inthisnam.ttherearemorethan3di\xc3\xa9xa\xc3\xa9xample.emabxcd.txttple.egits12345HlHe67890inthi.eo.tx..tlabcalreadyexisttxzd.txtto.xxa.ttherearemorethan3digits1234567890inthisname.exe.x.to.amplexzd.txtt.to.e.exe.x.to.ampletxtt' $'No'
  [ $? -eq 0 ] && echo "ok 1008 HEP_OK_TOKEN"
  check 1009 $'.\xc3\xa9xo.tx...tp.t.1223example..exeo..to.to.ample.e' $'No'
  [ $? -eq 0 ] && echo "ok 1009 HEP_OK_TOKEN"
  check 1010 $'aabulUJxJwo.taebaebcalrea\xc3\xa9xamabcad.txttple.ttca\xc3\xa9sxaemple.abcal\xc3\xa9xaemple.exereadyexisttxzd.txttexelreadyexisttxzd.txttx..toYo.t.to.exampleUG.calreadyexisttHleoerearemorethan3digits1234567890inthisn.' $'No'
  [ $? -eq 0 ] && echo "ok 1010 HEP_OK_TOKEN"
  check 1011 $'.eaabcalreadyexistttxztd.toxttbcd.txtt.ttherearemorethan3digits1234567890inthisname.e.xe.x.to.xample' $'No'
  [ $? -eq 0 ] && echo "ok 1011 HEP_OK_TOKEN"
  check 1012 $'\xc3\xa9xamabxcd.txtHleetple.e' $'No'
  [ $? -eq 0 ] && echo "ok 1012 HEP_OK_TOKEN"
  check 1013 $'\xc3\xa9axamabecd.txttpl\xc3\xa9x.tx.to.aaebcalreadyexis.eo.tx\xc3\xa9xamabCDLe.t.t.123.exeo..to.Qxcd.taabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisn.ttple.e..to.xxa.tthereCDLe.t.t.123.exeo..toQarem3orethan3digits1234567890inthisname.exe.x.to.ampl\xc3\xa9x.tx.to.aaebcalreadyexisttxzd.txttmabcd.txttple.eettxzd.txtetmabcd.txttple.ee.e' $'No'
  [ $? -eq 0 ] && echo "ok 1013 HEP_OK_TOKEN"
  check 1014 $'C' $'No'
  [ $? -eq 0 ] && echo "ok 1014 HEP_OK_TOKEN"
  check 1015 $'aebca\xc3\xa9xaemple.exelreadyexisttxzd..eo.tx..to.xxa.ttherearemts1234567890inthisname.exex.x.to.ampletxtt' $'No'
  [ $? -eq 0 ] && echo "ok 1015 HEP_OK_TOKEN"
  check 1016 $'C\xc3\xa9xam\xc3\xa9xample.exeple.leDLe.t.t.123.exeaabcalreadyexisttxzd.txttbced\xc3\xa9xal\xc3\xa9xample.aemabxcd.txt.ettherearemorethan3digitsn1234567890inthisnax.to.e\xc3\xa9axamabc.txttple.exampple.o..to.Q' $'No'
  [ $? -eq 0 ] && echo "ok 1016 HEP_OK_TOKEN"
  check 1017 $'LyPW' $'No'
  [ $? -eq 0 ] && echo "ok 1017 HEP_OK_TOKEN"
  check 1018 $'alreaebcalrea\xc3\xa9xamabcd..tbcd.txtt.ttherearemorethan3digits1234e567890inthisname.edxe.x.xampletxttplet.edyexisdttxmzd.txttadyexists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 1018 HEP_OK_TOKEN"
  check 1019 $'\xc3\xa9x.tx.to.aaebcalreaebca\xc3\xa9dsxaemple.exelreadytexisttxzd.tabcal\xc3\xa9xa123.exee.mple.exereadyexisttxzd.txtttmabcd.txttple.e' $'No'
  [ $? -eq 0 ] && echo "ok 1019 HEP_OK_TOKEN"
  check 1020 $'alre\xc3\xa9xamo.tx...t.t.123example..e.xeo..taebcalereadyexisttxzd.txtto.ple.ex\xc3\xa9e' $'No'
  [ $? -eq 0 ] && echo "ok 1020 HEP_OK_TOKEN"
  check 1021 $'\xc3\xa9xaempC\xc3\xa9xam\xc3\xa9xample.exeple.leDLe.t.t.123.exeaabcalreadyexisttxzd.txttbced\xc3\xa9xal\xc3\xa9xal\xc3\xa9xample.emabxcd.txttplme.e\xc3\xa9xample.aemabxcd.txt.ettherearemorethan3digitsn1234567890inthisnax.to.exampple.o..to.Qlee.exe' $'No'
  [ $? -eq 0 ] && echo "ok 1021 HEP_OK_TOKEN"
  check 1022 $'aabcabcd.txttalrneadyexisttxzd.txttbcd.txtt3.ttherearemorethHlean3digits1234567890inthisname.exe.x.to.' $'No'
  [ $? -eq 0 ] && echo "ok 1022 HEP_OK_TOKEN"
  check 1023 $'.eaabcalreadyexisttxzd.toxttbcd.txtt.ttherearemoraethan3digits1234567890xample' $'No'
  [ $? -eq 0 ] && echo "ok 1023 HEP_OK_TOKEN"
  check 1024 $'\xc3\xa9xa\xc3\xa9xlample.emabxcd.txlttplemme..exampm.exampmllee' $'No'
  [ $? -eq 0 ] && echo "ok 1024 HEP_OK_TOKEN"
  check 1025 $'alreaebcalrxamabcd..eaabcalreadyexisttxzd.txttbcd.txtt.ttherearemorethan3digits1234567890inthisname.edxe.x.xampletxttplet.edyexisdttxzd.txttadyexists.txz' $'No'
  [ $? -eq 0 ] && echo "ok 1025 HEP_OK_TOKEN"
  check 1026 $'\xc3\x89xample.txt' $'No'
  [ $? -eq 0 ] && echo "ok 1026 HEP_OK_TOKEN"
  check 1027 $'\xce\xa9mega.exe' $'No'
  [ $? -eq 0 ] && echo "ok 1027 HEP_OK_TOKEN"
  check 1028 $'\xef\xbc\xa1pple.dll' $'No'
  [ $? -eq 0 ] && echo "ok 1028 HEP_OK_TOKEN"
  check 1029 $'a\xd9\xa1\xd9\xa2\xd9\xa3\xd9\xa4.txt' $'Yes'
  [ $? -eq 0 ] && echo "ok 1029 HEP_OK_TOKEN"
  check 1030 $'file\xe0\xa5\xa7\xe0\xa5\xa8\xe0\xa5\xa9\xe0\xa5\xaa.dll' $'Yes'
  [ $? -eq 0 ] && echo "ok 1030 HEP_OK_TOKEN"
  check 1031 $'b\xef\xbc\x91\xef\xbc\x92\xef\xbc\x93\xef\xbc\x94.exe' $'Yes'
  [ $? -eq 0 ] && echo "ok 1031 HEP_OK_TOKEN"
  check 1032 $'x123\xd9\xa4.txt' $'Yes'
  [ $? -eq 0 ] && echo "ok 1032 HEP_OK_TOKEN"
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
