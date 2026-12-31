source ./solution.sh

# check CASE TEXT EXPECTED
check() {
  local c=$1; shift
  local text=$1 expected=$2 result
  result=$(is_bored "$text")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$result" "$expected"
    exit 1
  fi
}

hep_chunk_0000() {
  check 0 $'Hello world' 0
  [ $? -eq 0 ] && echo "ok 0 HEP_OK_TOKEN"
  check 1 $'Is the sky blue?' 0
  [ $? -eq 0 ] && echo "ok 1 HEP_OK_TOKEN"
  check 2 $'I love It !' 1
  [ $? -eq 0 ] && echo "ok 2 HEP_OK_TOKEN"
  check 3 $'bIt' 0
  [ $? -eq 0 ] && echo "ok 3 HEP_OK_TOKEN"
  check 4 $'I feel good today. I will be productive. will kill It' 2
  [ $? -eq 0 ] && echo "ok 4 HEP_OK_TOKEN"
  check 5 $'You and I are going for a walk' 0
  [ $? -eq 0 ] && echo "ok 5 HEP_OK_TOKEN"
  check 6 $'I am very happy today. I love spending time with my friends.' 2
  [ $? -eq 0 ] && echo "ok 6 HEP_OK_TOKEN"
  check 7 $'I want to eat pizza for dinner. What do you think, should we order pizza?' 1
  [ $? -eq 0 ] && echo "ok 7 HEP_OK_TOKEN"
  check 8 $'I enjoy reading books. They help me learn new things.' 1
  [ $? -eq 0 ] && echo "ok 8 HEP_OK_TOKEN"
  check 9 $'I forgot my phone in the car. Oh no, now I have to go back and get it.' 1
  [ $? -eq 0 ] && echo "ok 9 HEP_OK_TOKEN"
  check 10 $'In the morning, I like to have a cup of coffee to start my day off right. How about you?' 0
  [ $? -eq 0 ] && echo "ok 10 HEP_OK_TOKEN"
  check 11 $'Have you ever gone skydiving before? I did it once and it was amazing.' 1
  [ $? -eq 0 ] && echo "ok 11 HEP_OK_TOKEN"
  check 12 $'I think I want to try cooking something new for dinner tonight. Do you have any favorite recipes?' 1
  [ $? -eq 0 ] && echo "ok 12 HEP_OK_TOKEN"
  check 13 $'The movie we saw last night was really good, but I think I would have enjoyed it more if I had some popcorn. Do you like popcorn?' 0
  [ $? -eq 0 ] && echo "ok 13 HEP_OK_TOKEN"
  check 14 $'I love to read books. What about you?' 1
  [ $? -eq 0 ] && echo "ok 14 HEP_OK_TOKEN"
  check 15 $'I have a lot of work to do today. I wish I could take a nap instead.' 2
  [ $? -eq 0 ] && echo "ok 15 HEP_OK_TOKEN"
  check 16 $'The movie we saw last night was really good, but I think I would have enjoyed it more if I had some popicorn. Do you like popcorn?' 0
  [ $? -eq 0 ] && echo "ok 16 HEP_OK_TOKEN"
  check 17 $'I am very happy today. I love s' 2
  [ $? -eq 0 ] && echo "ok 17 HEP_OK_TOKEN"
  check 18 $'The movie we saw last night was really good, but I think I would have enjoyed it more if I had some popicorn. oDo you like popcorn?' 0
  [ $? -eq 0 ] && echo "ok 18 HEP_OK_TOKEN"
  check 19 $'I forgot my phone in the car. Oh no, now I have to The movie we saw last night was really good, but I think I would have enjoyed it more if Ip had some popcorn. Do you like popcorn?and get it.' 1
  [ $? -eq 0 ] && echo "ok 19 HEP_OK_TOKEN"
  check 20 $'I forgot my phone in the car. Oh no, now I have to The movie we saw last night was really good, but I think I would have enjoyed it more if Ip had some popcorn. Do you like popcorn?and get rit.' 1
  [ $? -eq 0 ] && echo "ok 20 HEP_OK_TOKEN"
  check 21 $'I am very happy today. I love spending time with my friiends.' 2
  [ $? -eq 0 ] && echo "ok 21 HEP_OK_TOKEN"
  check 22 $'The movie we saw last night was really good, but I think I would have enjoI am very happy today. I love spending time with my friiends.yed it more if I had some popicorn. Do you like popcorn?' 1
  [ $? -eq 0 ] && echo "ok 22 HEP_OK_TOKEN"
  check 23 $'In the morning, I lI forgot my phone in the car. Oh no, now I have to go back and get it.ike to have a cup of coffee to start my day off right. How about you?' 0
  [ $? -eq 0 ] && echo "ok 23 HEP_OK_TOKEN"
  check 24 $'The movie we saw last night was really good, but?' 0
  [ $? -eq 0 ] && echo "ok 24 HEP_OK_TOKEN"
  check 25 $'I want to eat pizza for dinn. What do you think, s' 1
  [ $? -eq 0 ] && echo "ok 25 HEP_OK_TOKEN"
  check 26 $'I have a lot of work to do today. I wish I could take a nap iI enjoy reading bo oks. They help me learn new things.nstead.' 2
  [ $? -eq 0 ] && echo "ok 26 HEP_OK_TOKEN"
  check 27 $'I am very happy today. I love spending time with my friienI forgot my phone in the car. Oh no, now I have to The movie we saw last night was really good, but I think I would have enjoyed it more if Ip had some popcorn. Do you like popcorn?and get it.ds.' 2
  [ $? -eq 0 ] && echo "ok 27 HEP_OK_TOKEN"
  check 28 $'I think I want to try cooking something new for dinner tonight. Do you have anoy favorite recipes?' 1
  [ $? -eq 0 ] && echo "ok 28 HEP_OK_TOKEN"
  check 29 $'I forgot my phone in the car. Oh no, now I haI have a lot of work to do today. I wish I could take a nap iI enjoy reading bo oks. They help me learn new things.nstead.ve to go back and get it.' 2
  [ $? -eq 0 ] && echo "ok 29 HEP_OK_TOKEN"
  check 30 $'I have today. I wish I could take a nap instead.' 2
  [ $? -eq 0 ] && echo "ok 30 HEP_OK_TOKEN"
  check 31 $'I am very happy toroday. I love s' 2
  [ $? -eq 0 ] && echo "ok 31 HEP_OK_TOKEN"
  check 32 $'I enjoy reading books. They help me learn newthings.' 1
  [ $? -eq 0 ] && echo "ok 32 HEP_OK_TOKEN"
  check 33 $'I enjoy reading boorks. They help me learn newthings.' 1
  [ $? -eq 0 ] && echo "ok 33 HEP_OK_TOKEN"
  check 34 $'The movie we saw last night was really goodThe movie we staw last night was really good, but I think I would have enjoI am very happy today. I love spending time with my friiends.yed it more if I had some popicorn. Do you like popcorn?, but?' 1
  [ $? -eq 0 ] && echo "ok 34 HEP_OK_TOKEN"
  check 35 $'I enjoy reading books. TheyI think I want to try cooking something new for dinner tonight. Do you have any favorite recipes? help me learn new things.' 1
  [ $? -eq 0 ] && echo "ok 35 HEP_OK_TOKEN"
  check 36 $'I have a lot of work to do today. I wish I could take a naI forgot my phone in the car. Oh no, now I have to go back and get it.p iI enjoy reading bo oks. They help me learn new things.nstead.' 2
  [ $? -eq 0 ] && echo "ok 36 HEP_OK_TOKEN"
  check 37 $'I think I want to try cooking something new for dinner tonight. Do you have anoy favorite rI forgot my phone in the car. Oh no, now I have to The movie we saw last night was really good, but I think I would have enjoyed it more if Ip had some popcorn. Do you like popcorn?and get it.ecipes?' 1
  [ $? -eq 0 ] && echo "ok 37 HEP_OK_TOKEN"
  check 38 $'I am very happy today. I ltoveThe movie we saw last night was really gooThe movie we saw last night was really goodThe movie we staw last night was really good, but I think I would have enjoI am very happy today. I love spending time with my friiends.yed it more if I had some popicorn. Do you like popcorn?, but?d, but I think I would have enjoyed it more if I had some popicorn. oDo you like popcorn? s' 3
  [ $? -eq 0 ] && echo "ok 38 HEP_OK_TOKEN"
  check 39 $'I have a lot of work to do today. I wish I could take a nap iI enjoy reading bo oks. They help me learn new things' 2
  [ $? -eq 0 ] && echo "ok 39 HEP_OK_TOKEN"
  check 40 $'The movie we saw last night was really good, but I think I would have enjoyed it more if I had some popcornI think I want to try cooking something new for dinner tonight. Do you have anoy favorite rhone in the car. Oh no, now I have to The movie we saw last night was really good, but I think I would have enjoyed it more if Ip had some popcorn. Do you like popcorn?and get it.ecipes?. Do you like popcorn?' 0
  [ $? -eq 0 ] && echo "ok 40 HEP_OK_TOKEN"
  check 41 $'mThe movie we saw last night was really good, but I think I would have enjoyed it more if I had some popicorn. oDo you like popcosrn?' 0
  [ $? -eq 0 ] && echo "ok 41 HEP_OK_TOKEN"
  check 42 $'I forgot my phone in the car. Oh no, now I have to The movie we saw last night was really good, but I think I would have enjoyed it more if Ip had some popcorn. Do you likeIn the morning, I like to have a cup of coffee to start my day off right. How about you? popcorn?and get rit.' 1
  [ $? -eq 0 ] && echo "ok 42 HEP_OK_TOKEN"
  check 43 $'I am very happy today. I ltoveThe movieh we saw last night was really gooThe movie we saw last night was really goodThe movie we staw last night was really good, but I think I would have enjoI am very happy today. I love spending time with my friiends.yed it more if I had some popicorn. Do you like popcorn?, but?d, but I think I would have enjoyed it more if I had some popicorn. oDo you like popcorn? s' 3
  [ $? -eq 0 ] && echo "ok 43 HEP_OK_TOKEN"
  check 44 $'I want tyo eat pizza for dinner. What do you think, should we orderu pizza?' 1
  [ $? -eq 0 ] && echo "ok 44 HEP_OK_TOKEN"
  check 45 $'I enjoy reading books. They hhelp me learn newthings.' 1
  [ $? -eq 0 ] && echo "ok 45 HEP_OK_TOKEN"
  check 46 $'I think I want to try cooking something new for dinner tonight. Do you have anoy favorite rI forgot my phone in the car. Oh no, now I have to The movie we saw last night was really good, but I think I would have enjoyed it more if Ip had some popcorn. Do you like popcorn?and get ilt.ecipes?' 1
  [ $? -eq 0 ] && echo "ok 46 HEP_OK_TOKEN"
  check 47 $'I have a lot of work to do tloday. I wish I could take a nap instead.' 2
  [ $? -eq 0 ] && echo "ok 47 HEP_OK_TOKEN"
  check 48 $'I forgot my phone in the car. Oh no, now I have to The movie we saw last niI want to eat pizza for dinner. What do you think, should we order pizza?ght was really good, but I think I would have enjoyed it more if Ip had some popcorn. Do you like popcorn?and get rit.' 1
  [ $? -eq 0 ] && echo "ok 48 HEP_OK_TOKEN"
  check 49 $'I forgot my phone in the car. Oh no, now I have to The movie we saw last night was really good, but I think I would have enjooyed it more if Ip had some popcorn. Do you like popcorn?and get rit.' 1
  [ $? -eq 0 ] && echo "ok 49 HEP_OK_TOKEN"
}

hep_chunk_0001() {
  check 50 $'The movie we saw last night was really good, but I think I would have enjoyed it more if I had some popcorn. Do you like popcThe movie we saw last night was really good, but?orn?' 0
  [ $? -eq 0 ] && echo "ok 50 HEP_OK_TOKEN"
  check 51 $'The movie we saw last night was really good, but I think I would have enjoyed it more if I had some popcornI think I want to try cooking something new for dinner tonight. Do you have anoy favorite rhone in the car. Oh no, now I have to The movie we saw last night was really good, but I think I woultd have enjoyed it more if Ip had some popcorn. Do you like popcorn?and get it.ecipes?. Do you like popcorn?' 0
  [ $? -eq 0 ] && echo "ok 51 HEP_OK_TOKEN"
  check 52 $'The movie we saw last night was really good, but I think oI would have enjoyed it  popcorn?' 0
  [ $? -eq 0 ] && echo "ok 52 HEP_OK_TOKEN"
  check 53 $'The movie we saw last night was really good,  but I think oI would have enjoyed it  popcorn?' 0
  [ $? -eq 0 ] && echo "ok 53 HEP_OK_TOKEN"
  check 54 $'I enjoy reading books. They help me learn new thing s.' 1
  [ $? -eq 0 ] && echo "ok 54 HEP_OK_TOKEN"
  check 55 $'I enjoy reading boorks. They help me lThe movie we saw last night was really good, but I think I would have enjoyed it more if I had some popcornI think I want to try cooking something new for dinner tonight. Do you have anoy favorite rhone in the car. Oh no, now I have to The movie we saw last night was really good, but I think I would have enjoyed it more if Ip had some popcorn. Do you like popcorn?and get it.ecipes?. Do you like popcorn?eI have a lot of work to do today. I wish I could take a naI forgot my phone in the car. Oh no, now I have to go back and get it.p iI enjoy reading bo oks. They help me learn new things.nstead.arn newthings.' 2
  [ $? -eq 0 ] && echo "ok 55 HEP_OK_TOKEN"
  check 56 $'I enjoy reading bjooks. They help me learn new thing s.' 1
  [ $? -eq 0 ] && echo "ok 56 HEP_OK_TOKEN"
  check 57 $'The movie we saw last night was really good,  but I think oI would ghave enjoyed it  popcorn?' 0
  [ $? -eq 0 ] && echo "ok 57 HEP_OK_TOKEN"
  check 58 $'The movie we saw last night was really good, but I think I would have enjoyed it more if I had some popcornI think I want to try cookinwe saw last night was really good, but I think I woultd have enjoyed it more if Ip had some popcorn. Do you like popcorn?and get it.ecipes?. Do you like popcorn?' 0
  [ $? -eq 0 ] && echo "ok 58 HEP_OK_TOKEN"
  check 59 $'I think I want to try cooking something new for dinner tonighThe movie we saw last night was really good, but I think oI would have enjoyed it  popcorn?t. Do you have anoy favorite recipes?' 1
  [ $? -eq 0 ] && echo "ok 59 HEP_OK_TOKEN"
  check 60 $'I forgot my phone in the car. Oh no, now I have to ThI forgot my phone in the car. Oh no, now I haI have a lot of work to do today. I wish I could take a nap iI enjoy reading bo oks. They help me learn new things.nstead.ve to go back and get it.e movie we saw last night was really good, but I think I would have enjoyed it more if Ip had some popcorn. Do you like popcorn?and get rit.' 2
  [ $? -eq 0 ] && echo "ok 60 HEP_OK_TOKEN"
  check 61 $'I am very happy today. I love spending time with my friienI forgot my phone in the car. Oh no, now I have to The movie we saw last night was really good, but I think I would have enjoyed it mI want tyo eat pizza for dinner. What do you think, should we orderu pizza?ore if Ip had some popcorn. Do you like popcorn?and get it.ds.' 2
  [ $? -eq 0 ] && echo "ok 61 HEP_OK_TOKEN"
  check 62 $'I think I wanI am very happy today. I love spending time with my friends.t to try cooking something new for dinner tonighThe movie we saw last night was really good, but I think oI would have enjo yed it  popcorn?t. Do you have anoy favorite recipes?' 2
  [ $? -eq 0 ] && echo "ok 62 HEP_OK_TOKEN"
  check 63 $'The movie we saw last night was really good, but I think I would have enjoyed it more if I had some popicorn. oDo you like popco' 0
  [ $? -eq 0 ] && echo "ok 63 HEP_OK_TOKEN"
  check 64 $'I have a lot of work to do tlodaya. I wish I could take aI think I want to try cooking something new for dinner tonighThe movie we saw last night was really good, but I think oI would have enjoyed it  popcorn?t. Do you have anoy favorite recipes? nap instead.' 2
  [ $? -eq 0 ] && echo "ok 64 HEP_OK_TOKEN"
  check 65 $'I think I want to try cooking something new for dinner tonight. Do you have anoy favorite rI forgot my phone in the car. Oh no, now I have to The movie we saw last night was really good, but I think I would have enjoyed it more if Ip had some popcoron. Do you like popcorn?and get it.ecipes?' 1
  [ $? -eq 0 ] && echo "ok 65 HEP_OK_TOKEN"
  check 66 $'I forgot my phone in the car. Oh no, now I have to The movie we saw last night was really good, but I think I would have enjooyed it more if Ip had some popcorn. Do you like popcorn?and I think I want to try cooking something new for dinner tonighThe movie we saw last night was really good, but I think oI would have enjoyed it  popcorn?t. Do you have anoy favorite recipes?get rit.' 1
  [ $? -eq 0 ] && echo "ok 66 HEP_OK_TOKEN"
  check 67 $'I think I want to try cooking somethinnew for dinner tonight. Do you have any favorite recipes?' 1
  [ $? -eq 0 ] && echo "ok 67 HEP_OK_TOKEN"
  check 68 $'I have a lot of work to do tlodaya. I wish I could take aI think I want to try cooking somtething new for dinner tonighThe movie we saw last night was really good, but I think oI would have enjoyed it  popcorn?t. Do you have anoy favorite recipes? nap instead.' 2
  [ $? -eq 0 ] && echo "ok 68 HEP_OK_TOKEN"
  check 69 $'The movie we saw last night was really good, but I think I would have enjoy I had some popcorn. Do you like popcorn?' 0
  [ $? -eq 0 ] && echo "ok 69 HEP_OK_TOKEN"
  check 70 $'I am very happy today. I love spending time with my friendsI love to read books. What about you?.' 2
  [ $? -eq 0 ] && echo "ok 70 HEP_OK_TOKEN"
  check 71 $'I forgot my phone in the car. Oh no, now I have to ThI forgotHave you ever gone skydiving before? I did it once and it was amazing. my phone in the car. Oh no, now I haI have a lot of work to do today. I wish I could take a nap iI enjoy reading bo oks. They help me learn new things.nstead.ve to go back and get it.e movie we saw last night was really good, but I think I would have enjoyed it more if Ip had some popcorn. Do you like popcorn?and get rit.' 3
  [ $? -eq 0 ] && echo "ok 71 HEP_OK_TOKEN"
  check 72 $'I love to read bookus. What about you?' 1
  [ $? -eq 0 ] && echo "ok 72 HEP_OK_TOKEN"
  check 73 $'The movie we saw last night was really good, but I think I would have enjoyed it more if I had some popThe movie we saw last night was really good,  but I think oI would have enjoyed it  popcorn?corn. Do you like popcorn?' 0
  [ $? -eq 0 ] && echo "ok 73 HEP_OK_TOKEN"
  check 74 $'The movie we saw last night was really goo?' 0
  [ $? -eq 0 ] && echo "ok 74 HEP_OK_TOKEN"
  check 75 $'The movie we saw last night was really good, butI enjoy reading boorks. They help me learn newthings. I think I would have enjoy I had some popcorn. Do you like popcorn?' 1
  [ $? -eq 0 ] && echo "ok 75 HEP_OK_TOKEN"
  check 76 $'I am very happy today. I love spending time with my friitends.' 2
  [ $? -eq 0 ] && echo "ok 76 HEP_OK_TOKEN"
  check 77 $'I think I want to try cooking something new for dinner tonight. Do you have anoy favorite rI forgot my phone in the car. Oh no, now I have to The movie we saw last night was really good, but I think I would have enjoyed it more if Ip had some popcoron. Do you like propcorn?and get it.ecipes?' 1
  [ $? -eq 0 ] && echo "ok 77 HEP_OK_TOKEN"
  check 78 $'The movie we saw last night was really good, but I think I would have enjoyed it more if I had some popcornI think I waont to try cookinwe saw last night was really good, but I think I woultd have enjoyed it more if Ip had some popcorn. Do you like popcorn?and get it.ecipes?. Do you like popcorn?' 0
  [ $? -eq 0 ] && echo "ok 78 HEP_OK_TOKEN"
  check 79 $'The movie we saw last night was really good,  but I think oI would ghave I forgot my phone in the car. Oh no, now I have to The movie we saw last night was really good, but I think I would have enjoyed it more if Ip had some popcorn. Do you likeIn the morning, I like to have a cup of coffee to start my day off right. How about you? popcorn?and get rit.enjoyed it  popcorn?' 0
  [ $? -eq 0 ] && echo "ok 79 HEP_OK_TOKEN"
  check 80 $'I enjoy reading bjooks. They helThe movie we saw last night was really good, but I think I would have enjoyed it more if I had some popicorn. Do you like popcorn?p me learn new thing s.' 1
  [ $? -eq 0 ] && echo "ok 80 HEP_OK_TOKEN"
  check 81 $'I forgot my phone in the car. Oh no, now I have to The movie we saw last night was really good, but I think I would have enjoyed it more if Ip had some popcorn. Do you likeIn the morning, I like to have a cup of coffee to start my day off right. How about you? popcorn?and g' 1
  [ $? -eq 0 ] && echo "ok 81 HEP_OK_TOKEN"
  check 82 $'I think I want to try cooking somethinnew for dinner tonight. Do you have any avorite recipes?' 1
  [ $? -eq 0 ] && echo "ok 82 HEP_OK_TOKEN"
  check 83 $'The movie we saw last night was really good, but I think I would have enjoyed it more if I had some popThe movie we saw last night was really good,  but I think oI would have enjoyeI love to read books. What about you?d it  popcorn?corn. Do you like popcorn?' 0
  [ $? -eq 0 ] && echo "ok 83 HEP_OK_TOKEN"
  check 84 $'I think I want to try cooking soI forgot my phone in the car. Oh no, now I haI have a lot of work to do today. I wish I could take a nap iI enjoy reading bo oks. They help me learn new things.nstead.ve to go back and get it.mething new for dinner tonight. Do you have anoy favorite recipes?' 2
  [ $? -eq 0 ] && echo "ok 84 HEP_OK_TOKEN"
  check 85 $'I have a lot of work to do tlodaya. I wish I could take aI think I want to try cooking somtething new for dinner tonighThe movie we saw good, but I think oI would have enjoyed it  popcorn?t. Do you have anoy favorite recipes? nap instead.' 2
  [ $? -eq 0 ] && echo "ok 85 HEP_OK_TOKEN"
  check 86 $'I think I want to try cooking something new for I forgot my phone in the car. Oh no, now I have to The movie we saw last night was really good, but I think I would have enjoyed it more if Ip had some popcorn. Do you like popcorn?and get rit.dinner tonight. Do you have anoy favorite recipes?' 1
  [ $? -eq 0 ] && echo "ok 86 HEP_OK_TOKEN"
  check 87 $'I enjoy reading boorks. They help me leI have a lot of work to do today. I wish I could take a nap iI enjoy reading bo oks. They help me learn new thingsngs.' 2
  [ $? -eq 0 ] && echo "ok 87 HEP_OK_TOKEN"
  check 88 $'I think I want to tryou have any favorite recipes?' 1
  [ $? -eq 0 ] && echo "ok 88 HEP_OK_TOKEN"
  check 89 $'I think I wThe movie we saw last night was really good, but I think oI would have enjoyed it  popcorn?ant to try cooking somethinnew for dinner tonight. Do you have any favorite recipes?' 1
  [ $? -eq 0 ] && echo "ok 89 HEP_OK_TOKEN"
  check 90 $'T he movie we saw last night was really good, but I think I would have enjoyed it more if I had some popThe movie we saw last night was really good,  but I think oI would have enjoyeI love to read books. What about you?d it  popcorn?corn. Do you like popcorn?' 0
  [ $? -eq 0 ] && echo "ok 90 HEP_OK_TOKEN"
  check 91 $'I forgot my phone in the car. Oh no, now I have to The movie we saw last night was really good, but I think I would have enjooyed it morhe if Ip had some popcorn. Do you like popcorn?and get rit.' 1
  [ $? -eq 0 ] && echo "ok 91 HEP_OK_TOKEN"
  check 92 $'I enjoy reading books. TheyI think I want to try cooking something new for dinner tonight. Do yI am very happy today. I ltoveThe movieh we saw last night was really gooThe movie we saw last night was really goodThe movie we staw last night was really good, but I think I would have enjoI am very happy today. I love spending time with my friiends.yed it more if I had some popicorn. Do you like popcorn?, but?d, but I think I would have enjoyed it more if I had some popicorn. oDo you like popcorn? sou have any favorite recipes? help me learn new things.' 3
  [ $? -eq 0 ] && echo "ok 92 HEP_OK_TOKEN"
  check 93 $'I forgot my pho think, should we order pizza?ght was really good, but I think I would have enjoyed it more if Ip had some popcorn. Do you like popcorn?and get rit.' 1
  [ $? -eq 0 ] && echo "ok 93 HEP_OK_TOKEN"
  check 94 $'I thfavorite recipesI enjoy reading books. TheyI think I want to try cooking something new for dinner tonight. Do yI am very happy today. I ltoveThe movieh we saw last night was really gooThe movie we saw last night was really goodThe movie we staw last night was really good, but I think I would have enjoI am very happy today. I love spending time with my friiends.yed it more if I had some popicorn. Do you like popcorn?, but?d, but I think I would have enjoyed it more if I had some popicorn. oDo you like popcorn? sou have any favorite recipes? help me learn new things.?' 3
  [ $? -eq 0 ] && echo "ok 94 HEP_OK_TOKEN"
  check 95 $'The movie we saw last night was really good, ed it more if I had some popcorn. Do you like popcorn?' 0
  [ $? -eq 0 ] && echo "ok 95 HEP_OK_TOKEN"
  check 96 $'I think I want to try cooking somethinnew for dinner tThe movie we saw last night was really good, but I think I would have enjoyed it more if I had some popicorn. oDo you like popcorn?onight. Do you have any favorite recipes?' 1
  [ $? -eq 0 ] && echo "ok 96 HEP_OK_TOKEN"
  check 97 $'The mgoo?' 0
  [ $? -eq 0 ] && echo "ok 97 HEP_OK_TOKEN"
  check 98 $'I forgot my phone in the car. Oh no, now I have to The movie we saw last niI want to eat pizza for dinner. What do you think, should we order pizza?ght was really good, but I think I woul d have enjoyed it more if Ip had some popcorn. Do you like popcorn?and get rit.' 1
  [ $? -eq 0 ] && echo "ok 98 HEP_OK_TOKEN"
  check 99 $'I enjoy reading books. They help me learn nI think I want to try cooking soI forgot my phone in the car. Oh no, now I haI have a lot of work to do today. I wish I could take a nap iI enjoy reading bo oks. They help me learn new things.nstead.ve to go back and get it.mething new for dinner tonight. Do you have anoy favorite recipes?ewthings.' 2
  [ $? -eq 0 ] && echo "ok 99 HEP_OK_TOKEN"
}

hep_chunk_0002() {
  check 100 $'In the morning, I lI forgot my phone in the car. Oh n o, now I have to go back and get it.ike to have a cup of coffee to start my day off right. How about you?' 0
  [ $? -eq 0 ] && echo "ok 100 HEP_OK_TOKEN"
  check 101 $'mThe movie we saw last nightld have enjoyed it more if I had some popicorn. oDo you like popcosrn?' 0
  [ $? -eq 0 ] && echo "ok 101 HEP_OK_TOKEN"
  check 102 $'I think I want to try cooking something new for dinner tonight. Do e enjoyed it more if Ip hhad some popcorn. Do you like popcorn?and get it.ecipes?' 1
  [ $? -eq 0 ] && echo "ok 102 HEP_OK_TOKEN"
  check 103 $'I have a lot of work to do tlodaya. I wish kI could take aI think I want to try cooking somtething new for dinner tonighThe movie we saw goodI forgot my phone in the car. Oh no, now I have to The movie we saw last night was really good, but I think I would have enjoyed it more if Ip had some popcorn. Do you like popcorn?and get rit., but I think oI would have enjoyed i t  popcorn?t. Do you have anoy favorite recipes? nap instead.' 2
  [ $? -eq 0 ] && echo "ok 103 HEP_OK_TOKEN"
  check 104 $'I enjoy reading books. TheyI think I want to try coonking something new for dinner tonight. Do you have any favorite recipes? help me learn new things.' 1
  [ $? -eq 0 ] && echo "ok 104 HEP_OK_TOKEN"
  check 105 $'The movie we saw last night wasI enjoy reading bjooks. They helThe movie we saw last night was really good, but I think I would have enjoyed it more if I had some popicorn. Do you like popcorn?p me learn new thing s. really good, but?' 0
  [ $? -eq 0 ] && echo "ok 105 HEP_OK_TOKEN"
  check 106 $'Hello world. I am feeling good today. Are the plants green? Who knows! I bet It is hot outside.' 2
  [ $? -eq 0 ] && echo "ok 106 HEP_OK_TOKEN"
  check 107 $'I really need to finish this project. It is due tomorrow. I hope I can get it done in time. If not, I will have to ask for an extension. I hate having to do that.' 3
  [ $? -eq 0 ] && echo "ok 107 HEP_OK_TOKEN"
  check 108 $'The train is always crowded during rush hour. I have to stand the whole way to work. I wish I could just drive, but parking is too expensive. It is a real pain.' 2
  [ $? -eq 0 ] && echo "ok 108 HEP_OK_TOKEN"
  check 109 $'I saw her on the street. I smiled at her. She smiled back. I wanted to talk to her but I was too shy. She walked away. I was sad. She turned around and came back to me. We talked for hours. We went to get some food. We laughed and had a great time. We exchanged numbers. I hope I see her again soon!' 5
  [ $? -eq 0 ] && echo "ok 109 HEP_OK_TOKEN"
  check 110 $'When I visited Paris, I spent a lot of time exploring the museums and art galleries. It was a great opportunity to learn about history and culture.' 0
  [ $? -eq 0 ] && echo "ok 110 HEP_OK_TOKEN"
  check 111 $'Although I live in the suburbs, I enjoy visiting the city. There are so many things to do and see. I especially like visiting the parks and gardens.' 1
  [ $? -eq 0 ] && echo "ok 111 HEP_OK_TOKEN"
  check 112 $'I went to the store and bought some milk. I also saw a movie last night. Why are you still in bed?' 2
  [ $? -eq 0 ] && echo "ok 112 HEP_OK_TOKEN"
  check 113 $'Are you feeling good? I hope so. I really want to go to the beach today. It is such a beautiful day outside.' 2
  [ $? -eq 0 ] && echo "ok 113 HEP_OK_TOKEN"
  check 114 $'It is so hot outside today. I hate this weather. I wish I could just stay inside all day. Ugh!' 2
  [ $? -eq 0 ] && echo "ok 114 HEP_OK_TOKEN"
  check 115 $'Yesterday was really busy for me. I had to attend three meetings and complete a report. However, I still managed to go for a run. I love being active!' 2
  [ $? -eq 0 ] && echo "ok 115 HEP_OK_TOKEN"
  check 116 $'I went to the store and bought some milk. I also saw a movie last night. Why are you stgill in bed?' 2
  [ $? -eq 0 ] && echo "ok 116 HEP_OK_TOKEN"
  check 117 $'wish' 0
  [ $? -eq 0 ] && echo "ok 117 HEP_OK_TOKEN"
  check 118 $'DtiHeMkfeY' 0
  [ $? -eq 0 ] && echo "ok 118 HEP_OK_TOKEN"
  check 119 $'Yesterday was re ally busy for me. I had to attend three meetings and complete a report. However, I still managed to go for a run. I love being active!' 2
  [ $? -eq 0 ] && echo "ok 119 HEP_OK_TOKEN"
  check 120 $'stgill' 0
  [ $? -eq 0 ] && echo "ok 120 HEP_OK_TOKEN"
  check 121 $'Yesterday was re ally busy for me. I had to attend three meetings and complete a report. Howcever, I still managed to go for a run. I love being active!' 2
  [ $? -eq 0 ] && echo "ok 121 HEP_OK_TOKEN"
  check 122 $'Hello world. I am feeling good today. Are the plants green? Who knows! I bet It isday. hot outside.' 2
  [ $? -eq 0 ] && echo "ok 122 HEP_OK_TOKEN"
  check 123 $'will' 0
  [ $? -eq 0 ] && echo "ok 123 HEP_OK_TOKEN"
  check 124 $'Yesterday was really busy for me. I had to attend three meetings and ctalkgo for a run. I love being active!' 2
  [ $? -eq 0 ] && echo "ok 124 HEP_OK_TOKEN"
  check 125 $'Hello world. I adm feeling good today. Are the plants green? Who knows! I bet It is hot outside.' 2
  [ $? -eq 0 ] && echo "ok 125 HEP_OK_TOKEN"
  check 126 $'time.' 0
  [ $? -eq 0 ] && echo "ok 126 HEP_OK_TOKEN"
  check 127 $'Yesterday was really busy for me. I had to attend three meetings and complete a report. However, I still managed to back.go for a run. I love being active!' 2
  [ $? -eq 0 ] && echo "ok 127 HEP_OK_TOKEN"
  check 128 $'lxzoTZlWQp' 0
  [ $? -eq 0 ] && echo "ok 128 HEP_OK_TOKEN"
  check 129 $'museums' 0
  [ $? -eq 0 ] && echo "ok 129 HEP_OK_TOKEN"
  check 130 $'I' 0
  [ $? -eq 0 ] && echo "ok 130 HEP_OK_TOKEN"
  check 131 $'Yesterday was really busy for me. nI had to attend three meetings and complete a Ugh!report.i However, I still manyaged to back.go for a run. I love being active!' 1
  [ $? -eq 0 ] && echo "ok 131 HEP_OK_TOKEN"
  check 132 $'Yesterday was really busy for me. I had to attend three meetinkgo for a run. I love being active!' 2
  [ $? -eq 0 ] && echo "ok 132 HEP_OK_TOKEN"
  check 133 $'Ugh!report.i' 0
  [ $? -eq 0 ] && echo "ok 133 HEP_OK_TOKEN"
  check 134 $'I saw her on the street. I smiled at her. She smiled back. I wanted to talk to her but I was too shy. She od. We laughed and had a great time. We exchanged numbers. I hope I see her again soon!' 4
  [ $? -eq 0 ] && echo "ok 134 HEP_OK_TOKEN"
  check 135 $'have' 0
  [ $? -eq 0 ] && echo "ok 135 HEP_OK_TOKEN"
  check 136 $'I went to the store and bought some milk. I also saw a movie last night. Why are you sti in bed?' 2
  [ $? -eq 0 ] && echo "ok 136 HEP_OK_TOKEN"
  check 137 $'I really need to finish this project. It is due tomorrow. I hope I can get it done in time. Ifwanted not, I will have to ask for an extension. I hate having to do that.' 3
  [ $? -eq 0 ] && echo "ok 137 HEP_OK_TOKEN"
  check 138 $'you' 0
  [ $? -eq 0 ] && echo "ok 138 HEP_OK_TOKEN"
  check 139 $'Yesterday was really busy for me. nI had to attend three meetings and complete a Ugh!report.i However, Howcever,yaged to back.go for a run. I love being active!' 1
  [ $? -eq 0 ] && echo "ok 139 HEP_OK_TOKEN"
  check 140 $'When I visited Paris, I spent a lot of time exploring the museums and art galleries. It was a grat opportunity to learn about history and culture.' 0
  [ $? -eq 0 ] && echo "ok 140 HEP_OK_TOKEN"
  check 141 $'opportunity' 0
  [ $? -eq 0 ] && echo "ok 141 HEP_OK_TOKEN"
  check 142 $'I went to the store and bought some milk. I also laughedsaw a movie last night. Why are you still in bed?' 2
  [ $? -eq 0 ] && echo "ok 142 HEP_OK_TOKEN"
  check 143 $'It is so hot outside today. I hate this weaUgh!' 1
  [ $? -eq 0 ] && echo "ok 143 HEP_OK_TOKEN"
  check 144 $'hoYesterday was really busy for me. I had to attend three meetinkgo for a forrun. I love being active!pe' 2
  [ $? -eq 0 ] && echo "ok 144 HEP_OK_TOKEN"
  check 145 $'Yesterday was really busstistill manyaged to back.go for a run. I love being active!' 1
  [ $? -eq 0 ] && echo "ok 145 HEP_OK_TOKEN"
  check 146 $'hoYesterday was really busy foar me. I had to attend three meetinkgo for a forrun. I love being active!pe' 2
  [ $? -eq 0 ] && echo "ok 146 HEP_OK_TOKEN"
  check 147 $'around' 0
  [ $? -eq 0 ] && echo "ok 147 HEP_OK_TOKEN"
  check 148 $'expensive.' 0
  [ $? -eq 0 ] && echo "ok 148 HEP_OK_TOKEN"
  check 149 $'hate' 0
  [ $? -eq 0 ] && echo "ok 149 HEP_OK_TOKEN"
}

hep_chunk_0003() {
  check 150 $'The train is always crowded during rush hour. I have to stand the whole way to work. I wish I could just drive, but parking is too expensive. It is a real pain.her' 2
  [ $? -eq 0 ] && echo "ok 150 HEP_OK_TOKEN"
  check 151 $'duue' 0
  [ $? -eq 0 ] && echo "ok 151 HEP_OK_TOKEN"
  check 152 $'Hello world. I am feeling goohd today. Are the plants green? Who knows! I bet It is hot outside.' 2
  [ $? -eq 0 ] && echo "ok 152 HEP_OK_TOKEN"
  check 153 $'inside' 0
  [ $? -eq 0 ] && echo "ok 153 HEP_OK_TOKEN"
  check 154 $'Although I live in the suburbs, I enjoy visiting the city. There ahoYesterday was really busy for me. I had to attend three meetinkgo for a forrun. I love being active!pere so many things to do and see. I especially like visiting the parks and gardens.' 3
  [ $? -eq 0 ] && echo "ok 154 HEP_OK_TOKEN"
  check 155 $'hod.ave' 0
  [ $? -eq 0 ] && echo "ok 155 HEP_OK_TOKEN"
  check 156 $'Yesterday was really busy for me. I had to attend three meetinkgo for a run. mI love being active!' 1
  [ $? -eq 0 ] && echo "ok 156 HEP_OK_TOKEN"
  check 157 $'DtiHeMYkfeY' 0
  [ $? -eq 0 ] && echo "ok 157 HEP_OK_TOKEN"
  check 158 $'gooAlthough I live in the suburbs, I enjoy visiting the city. There ahoYesterday was really busy for me. I had to attend three meetinkgo for a forrun. I love being active!pere so many things to do and see. I especially like visiting the parks and gardens.hd' 3
  [ $? -eq 0 ] && echo "ok 158 HEP_OK_TOKEN"
  check 159 $'DtiHeMeYkfeY' 0
  [ $? -eq 0 ] && echo "ok 159 HEP_OK_TOKEN"
  check 160 $'w' 0
  [ $? -eq 0 ] && echo "ok 160 HEP_OK_TOKEN"
  check 161 $'When I visited Paris, I spent a lot of tihme exploring the museums and art galleries. It was a great opportunity to learn about history and culture.' 0
  [ $? -eq 0 ] && echo "ok 161 HEP_OK_TOKEN"
  check 162 $'Yesterday was really busy for me. nI had to attend three meetings and complete a Ugh!report.i However, Howcever,yaged to back.go for a run.c I love being active!' 0
  [ $? -eq 0 ] && echo "ok 162 HEP_OK_TOKEN"
  check 163 $'Hello world. I am feeling goohd today. Are the plants greent? Who knows! I bet It is hot outside.' 2
  [ $? -eq 0 ] && echo "ok 163 HEP_OK_TOKEN"
  check 164 $'this' 0
  [ $? -eq 0 ] && echo "ok 164 HEP_OK_TOKEN"
  check 165 $'just' 0
  [ $? -eq 0 ] && echo "ok 165 HEP_OK_TOKEN"
  check 166 $'DtiHeMkYkfeY' 0
  [ $? -eq 0 ] && echo "ok 166 HEP_OK_TOKEN"
  check 167 $'I saw her on the street. I smiled at her. She smiled back. I wanted to talk to her but I was too shy. She od. We laughed and had a great time. We exchanged numbders. I hope I see her again soon!' 4
  [ $? -eq 0 ] && echo "ok 167 HEP_OK_TOKEN"
  check 168 $'Yesterday was really busstistill manyaged to back.go for a run.l I love being active!' 0
  [ $? -eq 0 ] && echo "ok 168 HEP_OK_TOKEN"
  check 169 $'talked' 0
  [ $? -eq 0 ] && echo "ok 169 HEP_OK_TOKEN"
  check 170 $'wanted' 0
  [ $? -eq 0 ] && echo "ok 170 HEP_OK_TOKEN"
  check 171 $'thigngs' 0
  [ $? -eq 0 ] && echo "ok 171 HEP_OK_TOKEN"
  check 172 $'spedrive,nt' 0
  [ $? -eq 0 ] && echo "ok 172 HEP_OK_TOKEN"
  check 173 $'movie' 0
  [ $? -eq 0 ] && echo "ok 173 HEP_OK_TOKEN"
  check 174 $'Yesterday was really busy for mehope. nI had to attend three meetings and complete a Ugh!report.i However, Howcever,yaged to back.go for a run. I love being active!' 1
  [ $? -eq 0 ] && echo "ok 174 HEP_OK_TOKEN"
  check 175 $'some' 0
  [ $? -eq 0 ] && echo "ok 175 HEP_OK_TOKEN"
  check 176 $'report.' 0
  [ $? -eq 0 ] && echo "ok 176 HEP_OK_TOKEN"
  check 177 $'stggill' 0
  [ $? -eq 0 ] && echo "ok 177 HEP_OK_TOKEN"
  check 178 $'wishbought' 0
  [ $? -eq 0 ] && echo "ok 178 HEP_OK_TOKEN"
  check 179 $'stand' 0
  [ $? -eq 0 ] && echo "ok 179 HEP_OK_TOKEN"
  check 180 $'Yesterday was really busy for me. I had to attend three mieetings and complete a report. However, I still managed to go for a run. I love being active!' 2
  [ $? -eq 0 ] && echo "ok 180 HEP_OK_TOKEN"
  check 181 $'always' 0
  [ $? -eq 0 ] && echo "ok 181 HEP_OK_TOKEN"
  check 182 $'abackround' 0
  [ $? -eq 0 ] && echo "ok 182 HEP_OK_TOKEN"
  check 183 $'She' 0
  [ $? -eq 0 ] && echo "ok 183 HEP_OK_TOKEN"
  check 184 $'exchanged' 0
  [ $? -eq 0 ] && echo "ok 184 HEP_OK_TOKEN"
  check 185 $'I went to the store and bought some milk. I also saw a movie last getnight. Why are you sti in bed?' 2
  [ $? -eq 0 ] && echo "ok 185 HEP_OK_TOKEN"
  check 186 $'her.' 0
  [ $? -eq 0 ] && echo "ok 186 HEP_OK_TOKEN"
  check 187 $'The train isactive!pere. It is a real pain.her' 0
  [ $? -eq 0 ] && echo "ok 187 HEP_OK_TOKEN"
  check 188 $'som' 0
  [ $? -eq 0 ] && echo "ok 188 HEP_OK_TOKEN"
  check 189 $'nI' 0
  [ $? -eq 0 ] && echo "ok 189 HEP_OK_TOKEN"
  check 190 $'Hello world. I am feeling good today. Are the plants green? Who gknows! I bet It is hot outside.' 2
  [ $? -eq 0 ] && echo "ok 190 HEP_OK_TOKEN"
  check 191 $'extension.' 0
  [ $? -eq 0 ] && echo "ok 191 HEP_OK_TOKEN"
  check 192 $'DtiHeknows!MYkfeY' 0
  [ $? -eq 0 ] && echo "ok 192 HEP_OK_TOKEN"
  check 193 $'go' 0
  [ $? -eq 0 ] && echo "ok 193 HEP_OK_TOKEN"
  check 194 $'DtiHeMYDtiHeMkfeYYkfeY' 0
  [ $? -eq 0 ] && echo "ok 194 HEP_OK_TOKEN"
  check 195 $'not,' 0
  [ $? -eq 0 ] && echo "ok 195 HEP_OK_TOKEN"
  check 196 $'urun.l' 0
  [ $? -eq 0 ] && echo "ok 196 HEP_OK_TOKEN"
  check 197 $'gooAlthough' 0
  [ $? -eq 0 ] && echo "ok 197 HEP_OK_TOKEN"
  check 198 $'Yesterday was really busy for me. I had to attend threeYesterday was re ally busy for me. I had to attend three meetings and complete a report. Howcever, I still managed to go for a run. I love being active! meetinkgo for a run. I love being active!' 4
  [ $? -eq 0 ] && echo "ok 198 HEP_OK_TOKEN"
  check 199 $'parks' 0
  [ $? -eq 0 ] && echo "ok 199 HEP_OK_TOKEN"
}

hep_chunk_0004() {
  check 200 $'milk.' 0
  [ $? -eq 0 ] && echo "ok 200 HEP_OK_TOKEN"
  check 201 $'We' 0
  [ $? -eq 0 ] && echo "ok 201 HEP_OK_TOKEN"
  check 202 $'me.' 0
  [ $? -eq 0 ] && echo "ok 202 HEP_OK_TOKEN"
  check 203 $'Hello world. I adm feeling good today. Are the plants green? Woknows! I  bet It is hot outside.' 2
  [ $? -eq 0 ] && echo "ok 203 HEP_OK_TOKEN"
  check 204 $'Hello world. I adm feeling good today. Are the plants green? Woknows! I  bet It is hot outide.' 2
  [ $? -eq 0 ] && echo "ok 204 HEP_OK_TOKEN"
  check 205 $'lahughedsaw' 0
  [ $? -eq 0 ] && echo "ok 205 HEP_OK_TOKEN"
  check 206 $'Yesterday was really busy for me. I had to attend three meetinkgo for Thetreove being active!' 1
  [ $? -eq 0 ] && echo "ok 206 HEP_OK_TOKEN"
  check 207 $'the' 0
  [ $? -eq 0 ] && echo "ok 207 HEP_OK_TOKEN"
  check 208 $'edxchanged' 0
  [ $? -eq 0 ] && echo "ok 208 HEP_OK_TOKEN"
  check 209 $'project.' 0
  [ $? -eq 0 ] && echo "ok 209 HEP_OK_TOKEN"
  check 210 $'talk' 0
  [ $? -eq 0 ] && echo "ok 210 HEP_OK_TOKEN"
  check 211 $'spent' 0
  [ $? -eq 0 ] && echo "ok 211 HEP_OK_TOKEN"
  check 212 $'behistoryt' 0
  [ $? -eq 0 ] && echo "ok 212 HEP_OK_TOKEN"
  check 213 $'When I visited Paris, I spent a lot of time exploring the museums and art galleries. Itt was a grat opportunity to learn about history and culture.' 0
  [ $? -eq 0 ] && echo "ok 213 HEP_OK_TOKEN"
  check 214 $'opportbeachunity' 0
  [ $? -eq 0 ] && echo "ok 214 HEP_OK_TOKEN"
  check 215 $'gggooAlthough' 0
  [ $? -eq 0 ] && echo "ok 215 HEP_OK_TOKEN"
  check 216 $'today.' 0
  [ $? -eq 0 ] && echo "ok 216 HEP_OK_TOKEN"
  check 217 $'I went to the store and bought some milk. I also saw a movie last getnight. Why are you sti inher bed?' 2
  [ $? -eq 0 ] && echo "ok 217 HEP_OK_TOKEN"
  check 218 $'hour.' 0
  [ $? -eq 0 ] && echo "ok 218 HEP_OK_TOKEN"
  check 219 $'Yesterday was really busy for me. nI had to attend three meetings and complete a Ugh!report.i However, Howcever,yaged to back.go for a run.c I love beiYesterday was really busy for me. I had to attend three meetings and ctalkgo for a run. I love being active!ng active!' 2
  [ $? -eq 0 ] && echo "ok 219 HEP_OK_TOKEN"
  check 220 $'The train isactive!pere.standpain.her' 0
  [ $? -eq 0 ] && echo "ok 220 HEP_OK_TOKEN"
  check 221 $'day' 0
  [ $? -eq 0 ] && echo "ok 221 HEP_OK_TOKEN"
  check 222 $'finish' 0
  [ $? -eq 0 ] && echo "ok 222 HEP_OK_TOKEN"
  check 223 $'The train isactive!per.her' 0
  [ $? -eq 0 ] && echo "ok 223 HEP_OK_TOKEN"
  check 224 $'Hello' 0
  [ $? -eq 0 ] && echo "ok 224 HEP_OK_TOKEN"
  check 225 $'jusst' 0
  [ $? -eq 0 ] && echo "ok 225 HEP_OK_TOKEN"
  check 226 $'gooAlthou' 0
  [ $? -eq 0 ] && echo "ok 226 HEP_OK_TOKEN"
  check 227 $'DtiHeMeYYkfeY' 0
  [ $? -eq 0 ] && echo "ok 227 HEP_OK_TOKEN"
  check 228 $'duuego' 0
  [ $? -eq 0 ] && echo "ok 228 HEP_OK_TOKEN"
  check 229 $'gooAlthough I live in theHello world. I adm feeling good today. Are the plants green? Who knows! I bet It is hot outside. suburbs, I enjoy visiting the city. There ahoYesterday was really busy for me. I had to attend three meetinkgo for a forrun. I love being active!pere so many things to do and see. I especially like visiting the parks and gardens.hd' 5
  [ $? -eq 0 ] && echo "ok 229 HEP_OK_TOKEN"
  check 230 $'Are you feeling good? I hope so. I really want to go tol the beach today. It is such a beautiful day outside.' 2
  [ $? -eq 0 ] && echo "ok 230 HEP_OK_TOKEN"
  check 231 $'The train isactive!pere. It is a real andain.her' 0
  [ $? -eq 0 ] && echo "ok 231 HEP_OK_TOKEN"
  check 232 $'The train is always crowded during rush hour. I have to stand the whole way to work. I wish I could just drive, but pain.parking is too expensive. It is a real pain.her' 2
  [ $? -eq 0 ] && echo "ok 232 HEP_OK_TOKEN"
  check 233 $'The traiculture.n is always crowded during rush hour. I have to stand the whole way to work. I wish I could just drive, but parking is too expensive. It is a real pain.her' 2
  [ $? -eq 0 ] && echo "ok 233 HEP_OK_TOKEN"
  check 234 $'timet.' 0
  [ $? -eq 0 ] && echo "ok 234 HEP_OK_TOKEN"
  check 235 $'Hello world. I am feeling good today. Are the plants green? Who knfood. I bet It is hot outside.' 2
  [ $? -eq 0 ] && echo "ok 235 HEP_OK_TOKEN"
  check 236 $'rert.' 0
  [ $? -eq 0 ] && echo "ok 236 HEP_OK_TOKEN"
  check 237 $'get' 0
  [ $? -eq 0 ] && echo "ok 237 HEP_OK_TOKEN"
  check 238 $'Are' 0
  [ $? -eq 0 ] && echo "ok 238 HEP_OK_TOKEN"
  check 239 $'vkcaRSvxRr' 0
  [ $? -eq 0 ] && echo "ok 239 HEP_OK_TOKEN"
  check 240 $'ggooAlthoughgoohd' 0
  [ $? -eq 0 ] && echo "ok 240 HEP_OK_TOKEN"
  check 241 $'was' 0
  [ $? -eq 0 ] && echo "ok 241 HEP_OK_TOKEN"
  check 242 $'Yesterday was really busy for me. I had to attend threeYesterday was re ally busy for me. I had to attend three meetings and complete a report. Howcevera, I still managed to go for a run. I love being active! meetinkgo for a run. I love being active!' 4
  [ $? -eq 0 ] && echo "ok 242 HEP_OK_TOKEN"
  check 243 $'YesterdayahoYesterday was really busy for me. I had to attend three meetinkgo for a run. I love being active!' 2
  [ $? -eq 0 ] && echo "ok 243 HEP_OK_TOKEN"
  check 244 $'exepnloring' 0
  [ $? -eq 0 ] && echo "ok 244 HEP_OK_TOKEN"
  check 245 $'The train is always crowded during rush hour. I have to stand the whole way to work. I wish I could just drive, but parking is too expensive. It is a real pYesterday was really busstistill manyaged to back.go for a run.l I love being active!ain.her' 2
  [ $? -eq 0 ] && echo "ok 245 HEP_OK_TOKEN"
  check 246 $'traiculture.n' 0
  [ $? -eq 0 ] && echo "ok 246 HEP_OK_TOKEN"
  check 247 $'gdot' 0
  [ $? -eq 0 ] && echo "ok 247 HEP_OK_TOKEN"
  check 248 $'spedtrit' 0
  [ $? -eq 0 ] && echo "ok 248 HEP_OK_TOKEN"
  check 249 $'It is so hoot outside today. I hate this weaUgh!' 1
  [ $? -eq 0 ] && echo "ok 249 HEP_OK_TOKEN"
}

hep_chunk_0005() {
  check 250 $'hoYesterday was really busy foar me. I had to attend three meetingknows!kgo for a forrun. I love being active!pe' 2
  [ $? -eq 0 ] && echo "ok 250 HEP_OK_TOKEN"
  check 251 $'Yesterday was really bu!sy for me. I had to attend three mieetings and complete a report. However, I still managed to go for a run. I love being active!' 2
  [ $? -eq 0 ] && echo "ok 251 HEP_OK_TOKEN"
  check 252 $'Arspentelive' 0
  [ $? -eq 0 ] && echo "ok 252 HEP_OK_TOKEN"
  check 253 $'spedrive,nctalkgot' 0
  [ $? -eq 0 ] && echo "ok 253 HEP_OK_TOKEN"
  check 254 $'Are you feeling good? I hop I really want to go to the beach today. It is such a beautiful day outside.' 1
  [ $? -eq 0 ] && echo "ok 254 HEP_OK_TOKEN"
  check 255 $'active!ng' 0
  [ $? -eq 0 ] && echo "ok 255 HEP_OK_TOKEN"
  check 256 $'beiYesteerday' 0
  [ $? -eq 0 ] && echo "ok 256 HEP_OK_TOKEN"
  check 257 $'DtiHfeMeYkfeY' 0
  [ $? -eq 0 ] && echo "ok 257 HEP_OK_TOKEN"
  check 258 $'Dt' 0
  [ $? -eq 0 ] && echo "ok 258 HEP_OK_TOKEN"
  check 259 $'beiYeteerday' 0
  [ $? -eq 0 ] && echo "ok 259 HEP_OK_TOKEN"
  check 260 $'haave' 0
  [ $? -eq 0 ] && echo "ok 260 HEP_OK_TOKEN"
  check 261 $'t' 0
  [ $? -eq 0 ] && echo "ok 261 HEP_OK_TOKEN"
  check 262 $'Hello world. I am feeling good today. Are the plants green? Who knows! I bet It isI went to the store and bought some milk. I also saw a movie last getnight. Why are you sti in bed?day. hot outside.' 3
  [ $? -eq 0 ] && echo "ok 262 HEP_OK_TOKEN"
  check 263 $'opbportbeachunity' 0
  [ $? -eq 0 ] && echo "ok 263 HEP_OK_TOKEN"
  check 264 $'want' 0
  [ $? -eq 0 ] && echo "ok 264 HEP_OK_TOKEN"
  check 265 $'meetings' 0
  [ $? -eq 0 ] && echo "ok 265 HEP_OK_TOKEN"
  check 266 $'hoYesterday was really busy foar me.too I Hello world. I am feeling goohd today. Are the plants green? Who knows! I bet It is hot outside.hanrrun. I love being active!pe' 3
  [ $? -eq 0 ] && echo "ok 266 HEP_OK_TOKEN"
  check 267 $'projectc.' 0
  [ $? -eq 0 ] && echo "ok 267 HEP_OK_TOKEN"
  check 268 $'Yesterday was really busy for  I love being active!' 0
  [ $? -eq 0 ] && echo "ok 268 HEP_OK_TOKEN"
  check 269 $'Hello world. I am feelihe plants greent? Who knows! I bet It is hot outside.' 2
  [ $? -eq 0 ] && echo "ok 269 HEP_OK_TOKEN"
  check 270 $'Yesterday was really busy for me. I had t three meetinkgo for a run. mI love being active!' 1
  [ $? -eq 0 ] && echo "ok 270 HEP_OK_TOKEN"
  check 271 $'hDptiHeMkfeYope' 0
  [ $? -eq 0 ] && echo "ok 271 HEP_OK_TOKEN"
  check 272 $'I saw her on the street. I smiled at her. She smiled back. I wanted to talk to her but I was too shy. She od . We laughed and had a great time. We exchanged numbders. I hope I see her again soon!' 4
  [ $? -eq 0 ] && echo "ok 272 HEP_OK_TOKEN"
  check 273 $'soo.' 0
  [ $? -eq 0 ] && echo "ok 273 HEP_OK_TOKEN"
  check 274 $'Itof' 0
  [ $? -eq 0 ] && echo "ok 274 HEP_OK_TOKEN"
  check 275 $'spedcrive,nctallkgot' 0
  [ $? -eq 0 ] && echo "ok 275 HEP_OK_TOKEN"
  check 276 $'opHowever,bportbeachunity' 0
  [ $? -eq 0 ] && echo "ok 276 HEP_OK_TOKEN"
  check 277 $'I saw her on the street. I smiled at her. She smiled back. I wanted to talk to her but I was too shy. She od . We laughed and had a great time. We exchanged numbders. I hope I see her again soon!me.' 4
  [ $? -eq 0 ] && echo "ok 277 HEP_OK_TOKEN"
  check 278 $'hoYesterday was really busy foar me.too I Hello world. I am feeling goohd today. Are the plants green? Who knreport.ows! I bet It is hot outside.hanrrun. I love being active!pe' 3
  [ $? -eq 0 ] && echo "ok 278 HEP_OK_TOKEN"
  check 279 $'DtareiHeMYkfeY' 0
  [ $? -eq 0 ] && echo "ok 279 HEP_OK_TOKEN"
  check 280 $'visited' 0
  [ $? -eq 0 ] && echo "ok 280 HEP_OK_TOKEN"
  check 281 $'art' 0
  [ $? -eq 0 ] && echo "ok 281 HEP_OK_TOKEN"
  check 282 $'ggooAlHello world. I am feelihe plants greent? Who knows! I bet It is hot outside.houghgoohd' 2
  [ $? -eq 0 ] && echo "ok 282 HEP_OK_TOKEN"
  check 283 $'back' 0
  [ $? -eq 0 ] && echo "ok 283 HEP_OK_TOKEN"
  check 284 $'parking' 0
  [ $? -eq 0 ] && echo "ok 284 HEP_OK_TOKEN"
  check 285 $'Dtspedcrive,nctallkgot' 0
  [ $? -eq 0 ] && echo "ok 285 HEP_OK_TOKEN"
  check 286 $'wgoohdishbought' 0
  [ $? -eq 0 ] && echo "ok 286 HEP_OK_TOKEN"
  check 287 $'Yesterday was re ally busy for me. I had to attened three knows!meetings and compleete a report. However, I still managed to go for a run. I love being active!' 2
  [ $? -eq 0 ] && echo "ok 287 HEP_OK_TOKEN"
  check 288 $'beautiful' 0
  [ $? -eq 0 ] && echo "ok 288 HEP_OK_TOKEN"
  check 289 $'The' 0
  [ $? -eq 0 ] && echo "ok 289 HEP_OK_TOKEN"
  check 290 $'Yesterday was really busy for me.ad to attend three meetinkgo for yThetreove being active!' 0
  [ $? -eq 0 ] && echo "ok 290 HEP_OK_TOKEN"
  check 291 $'Although I live in lahughedsawthe suburbs, I enjoy visiting the city. There are so many things to do and see. I especially like visiting the parks and gardens.' 1
  [ $? -eq 0 ] && echo "ok 291 HEP_OK_TOKEN"
  check 292 $'work.' 0
  [ $? -eq 0 ] && echo "ok 292 HEP_OK_TOKEN"
  check 293 $'many' 0
  [ $? -eq 0 ] && echo "ok 293 HEP_OK_TOKEN"
  check 294 $'also' 0
  [ $? -eq 0 ] && echo "ok 294 HEP_OK_TOKEN"
  check 295 $'vkcaRSvxR' 0
  [ $? -eq 0 ] && echo "ok 295 HEP_OK_TOKEN"
  check 296 $'learntalk' 0
  [ $? -eq 0 ] && echo "ok 296 HEP_OK_TOKEN"
  check 297 $'things' 0
  [ $? -eq 0 ] && echo "ok 297 HEP_OK_TOKEN"
  check 298 $'good?' 0
  [ $? -eq 0 ] && echo "ok 298 HEP_OK_TOKEN"
  check 299 $'manyaged' 0
  [ $? -eq 0 ] && echo "ok 299 HEP_OK_TOKEN"
}

hep_chunk_0006() {
  check 300 $'Hello world. I adm feeling good today. Are the plants green? Woknows! IH  bet It is hot outside.' 1
  [ $? -eq 0 ] && echo "ok 300 HEP_OK_TOKEN"
  check 301 $'ahod.ave' 0
  [ $? -eq 0 ] && echo "ok 301 HEP_OK_TOKEN"
  check 302 $'retoort.' 0
  [ $? -eq 0 ] && echo "ok 302 HEP_OK_TOKEN"
  check 303 $'Yesterday was really busy for me. I had to attend three meetings and complete a report. However, I still managed to go for a run. I love beinvg active!' 2
  [ $? -eq 0 ] && echo "ok 303 HEP_OK_TOKEN"
  check 304 $'Howeverr,' 0
  [ $? -eq 0 ] && echo "ok 304 HEP_OK_TOKEN"
  check 305 $'eo.n.' 0
  [ $? -eq 0 ] && echo "ok 305 HEP_OK_TOKEN"
  check 306 $'repwgoohdishboughtort.' 0
  [ $? -eq 0 ] && echo "ok 306 HEP_OK_TOKEN"
  check 307 $'Are you feeling good? I hop I really want to go to the beach today. It is such a beautiful day outsride.' 1
  [ $? -eq 0 ] && echo "ok 307 HEP_OK_TOKEN"
  check 308 $'beautifuenjoyl' 0
  [ $? -eq 0 ] && echo "ok 308 HEP_OK_TOKEN"
  check 309 $'I really need to finish this project. It is duen tomorrow. I hope I can get it done in time. If not, I will have to ask for an extension. I hate having to do that.' 3
  [ $? -eq 0 ] && echo "ok 309 HEP_OK_TOKEN"
  check 310 $'to' 0
  [ $? -eq 0 ] && echo "ok 310 HEP_OK_TOKEN"
  check 311 $'TIt is so hot outside today. I hate this weaUgh!he' 1
  [ $? -eq 0 ] && echo "ok 311 HEP_OK_TOKEN"
  check 312 $'pYesterday' 0
  [ $? -eq 0 ] && echo "ok 312 HEP_OK_TOKEN"
  check 313 $'Yesterday was really busstistill manyaged to back.go foer a run.l I love being active!' 0
  [ $? -eq 0 ] && echo "ok 313 HEP_OK_TOKEN"
  check 314 $'beiYesterday' 0
  [ $? -eq 0 ] && echo "ok 314 HEP_OK_TOKEN"
  check 315 $'ggooAlth' 0
  [ $? -eq 0 ] && echo "ok 315 HEP_OK_TOKEN"
  check 316 $'The train n.her' 0
  [ $? -eq 0 ] && echo "ok 316 HEP_OK_TOKEN"
  check 317 $'reopwgoohdigdotshboughtort.' 0
  [ $? -eq 0 ] && echo "ok 317 HEP_OK_TOKEN"
  check 318 $'spedrivve,nt' 0
  [ $? -eq 0 ] && echo "ok 318 HEP_OK_TOKEN"
  check 319 $'Hello world. I am feeling goohd today. Are the plants greent? Who knows! I beHello world. I am feelihe plants greent? Who knows! I bet It is hot outside. outside.' 4
  [ $? -eq 0 ] && echo "ok 319 HEP_OK_TOKEN"
  check 320 $'goo' 0
  [ $? -eq 0 ] && echo "ok 320 HEP_OK_TOKEN"
  check 321 $'traiculturecomplete.n' 0
  [ $? -eq 0 ] && echo "ok 321 HEP_OK_TOKEN"
  check 322 $'someleaopbportbeachunityrntalk' 0
  [ $? -eq 0 ] && echo "ok 322 HEP_OK_TOKEN"
  check 323 $'Hello world. dI adm feeling good today. Are the plants green? Woknows! I  bet It is hot outside.' 1
  [ $? -eq 0 ] && echo "ok 323 HEP_OK_TOKEN"
  check 324 $'too' 0
  [ $? -eq 0 ] && echo "ok 324 HEP_OK_TOKEN"
  check 325 $'Yesterday was really busy for me.ad to attend three meetinkgo for yThvetreove being active!' 0
  [ $? -eq 0 ] && echo "ok 325 HEP_OK_TOKEN"
  check 326 $'omeetingsever,bportbeachunity' 0
  [ $? -eq 0 ] && echo "ok 326 HEP_OK_TOKEN"
  check 327 $'honaave' 0
  [ $? -eq 0 ] && echo "ok 327 HEP_OK_TOKEN"
  check 328 $'Yesterday was really busy for  I love beingHello active!' 0
  [ $? -eq 0 ] && echo "ok 328 HEP_OK_TOKEN"
  check 329 $'Yesterday was really busy for me. nI had to attend three meetings and complete a Ugh!report.i However, Howcever,yaged to back.go for a run.c I love beiYesterday was really busy for me. I had to attend three meetings and bctalkgo for a run. I love being active!ng active!' 2
  [ $? -eq 0 ] && echo "ok 329 HEP_OK_TOKEN"
  check 330 $'hDptacYope' 0
  [ $? -eq 0 ] && echo "ok 330 HEP_OK_TOKEN"
  check 331 $'wantleearned' 0
  [ $? -eq 0 ] && echo "ok 331 HEP_OK_TOKEN"
  check 332 $'spedpcrive,nctallkgtrain' 0
  [ $? -eq 0 ] && echo "ok 332 HEP_OK_TOKEN"
  check 333 $'can' 0
  [ $? -eq 0 ] && echo "ok 333 HEP_OK_TOKEN"
  check 334 $'so' 0
  [ $? -eq 0 ] && echo "ok 334 HEP_OK_TOKEN"
  check 335 $'Ifwanted' 0
  [ $? -eq 0 ] && echo "ok 335 HEP_OK_TOKEN"
  check 336 $'grat' 0
  [ $? -eq 0 ] && echo "ok 336 HEP_OK_TOKEN"
  check 337 $'timefeeling' 0
  [ $? -eq 0 ] && echo "ok 337 HEP_OK_TOKEN"
  check 338 $'aart' 0
  [ $? -eq 0 ] && echo "ok 338 HEP_OK_TOKEN"
  check 339 $'Yesterday was really busy for me mI love being active!' 0
  [ $? -eq 0 ] && echo "ok 339 HEP_OK_TOKEN"
  check 340 $'Thetreove' 0
  [ $? -eq 0 ] && echo "ok 340 HEP_OK_TOKEN"
  check 341 $'tactivehoot' 0
  [ $? -eq 0 ] && echo "ok 341 HEP_OK_TOKEN"
  check 342 $'hoYesterday was really busy foar me.too I Hello world. I am feeling goohd today. Are the plants green? Who knows! I bet It is hot outside.hanrrun. I lovextension.e being active!pe' 3
  [ $? -eq 0 ] && echo "ok 342 HEP_OK_TOKEN"
  check 343 $'The traiculture.n is always crowded during rush horert.ur. I have to stand the whole way to work. I wish I could just drive, but parking is too expensive. It is a real pain.her' 2
  [ $? -eq 0 ] && echo "ok 343 HEP_OK_TOKEN"
  check 344 $'hDptacYoe' 0
  [ $? -eq 0 ] && echo "ok 344 HEP_OK_TOKEN"
  check 345 $'green?' 0
  [ $? -eq 0 ] && echo "ok 345 HEP_OK_TOKEN"
  check 346 $'beachggooAlHello' 0
  [ $? -eq 0 ] && echo "ok 346 HEP_OK_TOKEN"
  check 347 $'aYesterday was really busy for mehope. nI had to attend three meetings and complete a Ugh!report.i However, Howcever,yaged to back.go for a run. I love being active!lways' 1
  [ $? -eq 0 ] && echo "ok 347 HEP_OK_TOKEN"
  check 348 $'turned' 0
  [ $? -eq 0 ] && echo "ok 348 HEP_OK_TOKEN"
  check 349 $'The traiin is always crowded during rush hour. I have to stand the whole way to work. I wish I could just drive, but pain.parking is too expensive. It is a real pain.her' 2
  [ $? -eq 0 ] && echo "ok 349 HEP_OK_TOKEN"
}

hep_chunk_0007() {
  check 350 $'I went to the store and bought some milk. I also sabutw a movie last night. Why are you stgill in bed?' 2
  [ $? -eq 0 ] && echo "ok 350 HEP_OK_TOKEN"
  check 351 $'extensioen.' 0
  [ $? -eq 0 ] && echo "ok 351 HEP_OK_TOKEN"
  check 352 $'projjectc.' 0
  [ $? -eq 0 ] && echo "ok 352 HEP_OK_TOKEN"
  check 353 $'Yesterday was really busy for me.aYesterday was really busy for me. I had to attend three meetings and ctalkgo for a run. I love being  active!o for yThetreove being active!' 2
  [ $? -eq 0 ] && echo "ok 353 HEP_OK_TOKEN"
  check 354 $'eHUAgcb' 0
  [ $? -eq 0 ] && echo "ok 354 HEP_OK_TOKEN"
  check 355 $'The train is always crowded during rush hour. I have to stand the whole way to work. I wish I could just drive, but parkinIg is too expensive. It is a real pain.her' 2
  [ $? -eq 0 ] && echo "ok 355 HEP_OK_TOKEN"
  check 356 $'youThe train is always crowded during rush ho parkinIg is too expensive. It is a real pain.her' 0
  [ $? -eq 0 ] && echo "ok 356 HEP_OK_TOKEN"
  check 357 $'Ugh!' 0
  [ $? -eq 0 ] && echo "ok 357 HEP_OK_TOKEN"
  check 358 $'stgillgooAlthough' 0
  [ $? -eq 0 ] && echo "ok 358 HEP_OK_TOKEN"
  check 359 $'DtiH' 0
  [ $? -eq 0 ] && echo "ok 359 HEP_OK_TOKEN"
  check 360 $'me.too' 0
  [ $? -eq 0 ] && echo "ok 360 HEP_OK_TOKEN"
  check 361 $'parkinIg' 0
  [ $? -eq 0 ] && echo "ok 361 HEP_OK_TOKEN"
  check 362 $'beiYestetrday' 0
  [ $? -eq 0 ] && echo "ok 362 HEP_OK_TOKEN"
  check 363 $'eHUAgHoweverr,cb' 0
  [ $? -eq 0 ] && echo "ok 363 HEP_OK_TOKEN"
  check 364 $'Yest!erday was really busy for me. I had to attend three mieetings and complete a report. However, I still managed to go for a run. I love being ac!' 2
  [ $? -eq 0 ] && echo "ok 364 HEP_OK_TOKEN"
  check 365 $'er.I saw her on the street. I smiled at her. She smiled back. I wanted to talk to her but I was too shy. She walked away. I was sad. She turned around and came back to me. We talked for hours. We went to get some food. We laughed and had a great time. We exchanged numbers. I hope I see her again soon!' 5
  [ $? -eq 0 ] && echo "ok 365 HEP_OK_TOKEN"
  check 366 $'aPhAa' 0
  [ $? -eq 0 ] && echo "ok 366 HEP_OK_TOKEN"
  check 367 $'googardens.hd' 0
  [ $? -eq 0 ] && echo "ok 367 HEP_OK_TOKEN"
  check 368 $'partomorrow.kinisactive!per.herIg' 0
  [ $? -eq 0 ] && echo "ok 368 HEP_OK_TOKEN"
  check 369 $'I saw her on the street. I smiled at her. She smiled back. I wanted to talk to her but I was too shy. Shehope I see her again soon!me.' 3
  [ $? -eq 0 ] && echo "ok 369 HEP_OK_TOKEN"
  check 370 $'When I visitedyou Paris, I spent a lot of tihme exploring the museums and art galleries. It was a great opportunity to learn about history and culture.' 0
  [ $? -eq 0 ] && echo "ok 370 HEP_OK_TOKEN"
  check 371 $'Yesterday was really busstistill manyaged  to back.go foer a run.l I love being activeIt is so hot outside today. I hate this weaUgh!!' 1
  [ $? -eq 0 ] && echo "ok 371 HEP_OK_TOKEN"
  check 372 $'When I visitedyou Paris, I spent a lot of tiretoort.hme exploring the museums and art galleries. It was a great opportunity to learn about history and culture.' 0
  [ $? -eq 0 ] && echo "ok 372 HEP_OK_TOKEN"
  check 373 $'Hello world. I am feelihe plants greent? Who knowfs! I bet It is hot outside.' 2
  [ $? -eq 0 ] && echo "ok 373 HEP_OK_TOKEN"
  check 374 $'ally' 0
  [ $? -eq 0 ] && echo "ok 374 HEP_OK_TOKEN"
  check 375 $'lastDtiHeknows!MYkfeY' 0
  [ $? -eq 0 ] && echo "ok 375 HEP_OK_TOKEN"
  check 376 $'Are you fee ling good? I hope so. I really want to go tol the beach today. It is such a beautiful day outside.' 2
  [ $? -eq 0 ] && echo "ok 376 HEP_OK_TOKEN"
  check 377 $'TIt is soher. hot outside today. I hate this weaUgh!he' 1
  [ $? -eq 0 ] && echo "ok 377 HEP_OK_TOKEN"
  check 378 $'isactive!per.her' 0
  [ $? -eq 0 ] && echo "ok 378 HEP_OK_TOKEN"
  check 379 $'Are you feeling good? I hop I really want to go to the beach today. It is such a sride.' 1
  [ $? -eq 0 ] && echo "ok 379 HEP_OK_TOKEN"
  check 380 $'ac!' 0
  [ $? -eq 0 ] && echo "ok 380 HEP_OK_TOKEN"
  check 381 $'forrun.' 0
  [ $? -eq 0 ] && echo "ok 381 HEP_OK_TOKEN"
  check 382 $'musems' 0
  [ $? -eq 0 ] && echo "ok 382 HEP_OK_TOKEN"
  check 383 $'su' 0
  [ $? -eq 0 ] && echo "ok 383 HEP_OK_TOKEN"
  check 384 $'Are Yesterday was really busy for me. nI had to attend three meetings and complete a Ugh!report.i However, Howcever,yaged to back.go for a run.c I love being active!ul day outside.' 0
  [ $? -eq 0 ] && echo "ok 384 HEP_OK_TOKEN"
  check 385 $'hope' 0
  [ $? -eq 0 ] && echo "ok 385 HEP_OK_TOKEN"
  check 386 $'Yesterday was really busy for me. I had to attend three mbeing active!' 1
  [ $? -eq 0 ] && echo "ok 386 HEP_OK_TOKEN"
  check 387 $'When I visited Paris, I spent a lot of time exhoYesterday was really busy foar me. I had to attend three meetingknows!kgo for a forrun. I love being active!pees. Itt was a grat opportunity to learn about history and culture.' 2
  [ $? -eq 0 ] && echo "ok 387 HEP_OK_TOKEN"
  check 388 $'The train is always crowded during rush hour. I have to stand tduringhe whole way to work. I wish I could just drive, but parking is too expensive. It is a real pain.' 2
  [ $? -eq 0 ] && echo "ok 388 HEP_OK_TOKEN"
  check 389 $'Yesterday was really busy for mehope. nI chad to attend three meetings and complete a Ugh!report.i However, Howcever,yaged to back.go for a run. I love being active!' 1
  [ $? -eq 0 ] && echo "ok 389 HEP_OK_TOKEN"
  check 390 $'hoYesterday was really busy foar me.too I Hello world. I am feeling goohd today. Are the plants green? Who knrepomoviert.ows! I bet It is hot outside.hanrrun. I love being active!pe' 3
  [ $? -eq 0 ] && echo "ok 390 HEP_OK_TOKEN"
  check 391 $'Thetereove' 0
  [ $? -eq 0 ] && echo "ok 391 HEP_OK_TOKEN"
  check 392 $'I went to the store and bought some milk. I also laughen bed?' 2
  [ $? -eq 0 ] && echo "ok 392 HEP_OK_TOKEN"
  check 393 $'n' 0
  [ $? -eq 0 ] && echo "ok 393 HEP_OK_TOKEN"
  check 394 $'Shhe' 0
  [ $? -eq 0 ] && echo "ok 394 HEP_OK_TOKEN"
  check 395 $'somreleaopbportbeachunityboughttalk' 0
  [ $? -eq 0 ] && echo "ok 395 HEP_OK_TOKEN"
  check 396 $'isI' 0
  [ $? -eq 0 ] && echo "ok 396 HEP_OK_TOKEN"
  check 397 $'I saw her on the street. I smiled at her. She smiled back. I wanted to talk to her but I was too shy. She od. We laughed and had a great time. We exchanged numbderss. I hope I see her again soon!' 4
  [ $? -eq 0 ] && echo "ok 397 HEP_OK_TOKEN"
  check 398 $'I saw her on the street. I smiled at her. She smiled baYesterday was really busy for me.ad to attend three meetinkgo for yThetreove being active!ck. I wanted to talk to her but I was too shy. She od. We laughed and had a great time. We exchanged numbderss. I hope I see her again soon!' 4
  [ $? -eq 0 ] && echo "ok 398 HEP_OK_TOKEN"
  check 399 $'foer' 0
  [ $? -eq 0 ] && echo "ok 399 HEP_OK_TOKEN"
}

hep_chunk_0008() {
  check 400 $'DtiHfeMeYkfeHello world. I am feeling goohd today. Are the plants greent? Who knows! I beHello world. I am feelihe plants greent? Who knows! I bet It is hot outside. outside.' 4
  [ $? -eq 0 ] && echo "ok 400 HEP_OK_TOKEN"
  check 401 $'project.n.her' 0
  [ $? -eq 0 ] && echo "ok 401 HEP_OK_TOKEN"
  check 402 $'wafinishs' 0
  [ $? -eq 0 ] && echo "ok 402 HEP_OK_TOKEN"
  check 403 $'drive,' 0
  [ $? -eq 0 ] && echo "ok 403 HEP_OK_TOKEN"
  check 404 $'AreWhen I visited Paris, I spent a lot of tihme exploring the museums and art galleries. It was a great opportunity to learn about history and culture.' 0
  [ $? -eq 0 ] && echo "ok 404 HEP_OK_TOKEN"
  check 405 $'Yesterday was reabetlly busy for me. I had t three meetinkgo for a run. mI love being active!' 1
  [ $? -eq 0 ] && echo "ok 405 HEP_OK_TOKEN"
  check 406 $'wnishs' 0
  [ $? -eq 0 ] && echo "ok 406 HEP_OK_TOKEN"
  check 407 $'Hello world. I am feeling good today. Are the plants green? Who knfood. I bet It is huot outside.' 2
  [ $? -eq 0 ] && echo "ok 407 HEP_OK_TOKEN"
  check 408 $'The traiculture.n is always crowded during rush huour. I have to stand the whole way to work. I wish I could just drive, but parking is too expensive. It is a real pain.her' 2
  [ $? -eq 0 ] && echo "ok 408 HEP_OK_TOKEN"
  check 409 $'pars' 0
  [ $? -eq 0 ] && echo "ok 409 HEP_OK_TOKEN"
  check 410 $'nII' 0
  [ $? -eq 0 ] && echo "ok 410 HEP_OK_TOKEN"
  check 411 $'gggooAlthoughThe' 0
  [ $? -eq 0 ] && echo "ok 411 HEP_OK_TOKEN"
  check 412 $'sti' 0
  [ $? -eq 0 ] && echo "ok 412 HEP_OK_TOKEN"
  check 413 $'bet' 0
  [ $? -eq 0 ] && echo "ok 413 HEP_OK_TOKEN"
  check 414 $'I went to the store and bought some milk. I also saw a movie lasto night. Why are you sti in bed?' 2
  [ $? -eq 0 ] && echo "ok 414 HEP_OK_TOKEN"
  check 415 $'The train ier' 0
  [ $? -eq 0 ] && echo "ok 415 HEP_OK_TOKEN"
  check 416 $'movibute' 0
  [ $? -eq 0 ] && echo "ok 416 HEP_OK_TOKEN"
  check 417 $'Howcevera,' 0
  [ $? -eq 0 ] && echo "ok 417 HEP_OK_TOKEN"
  check 418 $'activve!ng' 0
  [ $? -eq 0 ] && echo "ok 418 HEP_OK_TOKEN"
  check 419 $'came' 0
  [ $? -eq 0 ] && echo "ok 419 HEP_OK_TOKEN"
  check 420 $'gggooAlthouYesterday was really busy for me.ad to attend three meetinkgo for yThvetreove being active!gh' 0
  [ $? -eq 0 ] && echo "ok 420 HEP_OK_TOKEN"
  check 421 $'good' 0
  [ $? -eq 0 ] && echo "ok 421 HEP_OK_TOKEN"
  check 422 $'outside.houghgoohd' 0
  [ $? -eq 0 ] && echo "ok 422 HEP_OK_TOKEN"
  check 423 $'bu!sy' 0
  [ $? -eq 0 ] && echo "ok 423 HEP_OK_TOKEN"
  check 424 $'AreWhen I visited Paris, I spent a lot of tihme exploring the museums and art galleries. It was a great opportunity to learn about hnistory and culture.' 0
  [ $? -eq 0 ] && echo "ok 424 HEP_OK_TOKEN"
  check 425 $'learnatalk' 0
  [ $? -eq 0 ] && echo "ok 425 HEP_OK_TOKEN"
  check 426 $'exchacnged' 0
  [ $? -eq 0 ] && echo "ok 426 HEP_OK_TOKEN"
  check 427 $'such' 0
  [ $? -eq 0 ] && echo "ok 427 HEP_OK_TOKEN"
  check 428 $'Yesterday was really bu!sy for me. I had to attend three mieetings and tcomplete a report. However, I still managed to go for a run. I love being active!' 2
  [ $? -eq 0 ] && echo "ok 428 HEP_OK_TOKEN"
  check 429 $'DtiHfeMeYkfeHello world. I am feeling goohd today. Are the plants gde.' 1
  [ $? -eq 0 ] && echo "ok 429 HEP_OK_TOKEN"
  check 430 $'hoYesterday was reduenally busy foar me. I had to attend three meetinkgo for a fWhenorrun. I love being active!pe' 2
  [ $? -eq 0 ] && echo "ok 430 HEP_OK_TOKEN"
  check 431 $'mfeelinganaged' 0
  [ $? -eq 0 ] && echo "ok 431 HEP_OK_TOKEN"
  check 432 $'cThetereovean' 0
  [ $? -eq 0 ] && echo "ok 432 HEP_OK_TOKEN"
  check 433 $'ItdI' 0
  [ $? -eq 0 ] && echo "ok 433 HEP_OK_TOKEN"
  check 434 $'back.go' 0
  [ $? -eq 0 ] && echo "ok 434 HEP_OK_TOKEN"
  check 435 $'aYesterday was really busry for mehope. nI had to attend three meetings and complete a Ugh!report.i However, Howcever,yaged to back.go for a run. I love being active!lways' 1
  [ $? -eq 0 ] && echo "ok 435 HEP_OK_TOKEN"
  check 436 $'reporpt.' 0
  [ $? -eq 0 ] && echo "ok 436 HEP_OK_TOKEN"
  check 437 $'beeiYeteerday' 0
  [ $? -eq 0 ] && echo "ok 437 HEP_OK_TOKEN"
  check 438 $'Yest!erday' 0
  [ $? -eq 0 ] && echo "ok 438 HEP_OK_TOKEN"
  check 439 $'weather.' 0
  [ $? -eq 0 ] && echo "ok 439 HEP_OK_TOKEN"
  check 440 $'beautifuenjoyjl' 0
  [ $? -eq 0 ] && echo "ok 440 HEP_OK_TOKEN"
  check 441 $'WWe' 0
  [ $? -eq 0 ] && echo "ok 441 HEP_OK_TOKEN"
  check 442 $'laughed' 0
  [ $? -eq 0 ] && echo "ok 442 HEP_OK_TOKEN"
  check 443 $'parsShe' 0
  [ $? -eq 0 ] && echo "ok 443 HEP_OK_TOKEN"
  check 444 $'fph' 0
  [ $? -eq 0 ] && echo "ok 444 HEP_OK_TOKEN"
  check 445 $'gde.work.' 0
  [ $? -eq 0 ] && echo "ok 445 HEP_OK_TOKEN"
  check 446 $'I went to the store and bought s ome milk. I also saw a movie last night. Why are you sti in bed?' 2
  [ $? -eq 0 ] && echo "ok 446 HEP_OK_TOKEN"
  check 447 $'isday.' 0
  [ $? -eq 0 ] && echo "ok 447 HEP_OK_TOKEN"
  check 448 $'I went to the store and bgoodght some milk. I also saw a movie last night. Why are you still in bed?' 2
  [ $? -eq 0 ] && echo "ok 448 HEP_OK_TOKEN"
  check 449 $'opportunitbeautifuly' 0
  [ $? -eq 0 ] && echo "ok 449 HEP_OK_TOKEN"
}

hep_chunk_0009() {
  check 450 $'Hello world. I am feeling good today. Are the plants green? Who knows! I bet It isI went to the store and bought some milk. I also saw a movie last getnight. Why are you sti in bed?day.repwgoohdishboughtort. hot outside.' 3
  [ $? -eq 0 ] && echo "ok 450 HEP_OK_TOKEN"
  check 451 $'gggooAlthouYesterday was realley busy for me.ad to attend three meetinkgo for yThvetreove being active!gh' 0
  [ $? -eq 0 ] && echo "ok 451 HEP_OK_TOKEN"
  check 452 $'The train aAreWhen I visited Paris, I spent a lot of tihme exploring the museums and art galleries. It was a great opportunity to learn about history and culture.d.aveisactive!per.her' 0
  [ $? -eq 0 ] && echo "ok 452 HEP_OK_TOKEN"
  check 453 $'went' 0
  [ $? -eq 0 ] && echo "ok 453 HEP_OK_TOKEN"
  check 454 $'It is. so hot outside today. I hate this weaUgh!' 1
  [ $? -eq 0 ] && echo "ok 454 HEP_OK_TOKEN"
  check 455 $'I really need to finish this project. It is due tomorrow. I hope I can get it done in time. If not, I will have to ask for an extension. I hate halving to do that.' 3
  [ $? -eq 0 ] && echo "ok 455 HEP_OK_TOKEN"
  check 456 $'Dtspedlkgot' 0
  [ $? -eq 0 ] && echo "ok 456 HEP_OK_TOKEN"
  check 457 $'rert' 0
  [ $? -eq 0 ] && echo "ok 457 HEP_OK_TOKEN"
  check 458 $'opbportbeacbgoodghthunity' 0
  [ $? -eq 0 ] && echo "ok 458 HEP_OK_TOKEN"
  check 459 $'mums' 0
  [ $? -eq 0 ] && echo "ok 459 HEP_OK_TOKEN"
  check 460 $'duuduringe' 0
  [ $? -eq 0 ] && echo "ok 460 HEP_OK_TOKEN"
  check 461 $'It is so hoot ioutside today. I hate this weaUgh!' 1
  [ $? -eq 0 ] && echo "ok 461 HEP_OK_TOKEN"
  check 462 $'Yesat!erday' 0
  [ $? -eq 0 ] && echo "ok 462 HEP_OK_TOKEN"
  check 463 $'' 0
  [ $? -eq 0 ] && echo "ok 463 HEP_OK_TOKEN"
  check 464 $'fee' 0
  [ $? -eq 0 ] && echo "ok 464 HEP_OK_TOKEN"
  check 465 $'trai' 0
  [ $? -eq 0 ] && echo "ok 465 HEP_OK_TOKEN"
  check 466 $'hThe' 0
  [ $? -eq 0 ] && echo "ok 466 HEP_OK_TOKEN"
  check 467 $'getnight.' 0
  [ $? -eq 0 ] && echo "ok 467 HEP_OK_TOKEN"
  check 468 $'The train is always crowded during rush hour. I have to stag is too expensive. It is a real pain.her' 1
  [ $? -eq 0 ] && echo "ok 468 HEP_OK_TOKEN"
  check 469 $'suchmany' 0
  [ $? -eq 0 ] && echo "ok 469 HEP_OK_TOKEN"
  check 470 $'Yesterday was really busy for mel. I had to attend three meetings and complete a report. However, I still managed to back.go for a run. I love being active!' 2
  [ $? -eq 0 ] && echo "ok 470 HEP_OK_TOKEN"
  check 471 $'great' 0
  [ $? -eq 0 ] && echo "ok 471 HEP_OK_TOKEN"
  check 472 $'seppent' 0
  [ $? -eq 0 ] && echo "ok 472 HEP_OK_TOKEN"
  check 473 $'Yesterday was really busy for me. I had to attend thnreeYesterday was re ally busy for me. I had to attend three meetings and complete a report. Howcever, I still managed to go for a run. I love being active! meetinkgo for a run. I love being active!' 4
  [ $? -eq 0 ] && echo "ok 473 HEP_OK_TOKEN"
  check 474 $'gdeThe train is always crowdhoYesterday was really busy foar me.too I Hello world. I am feeling goohd today. Are the plants green? Who knrepomoviert.ows! I bet It is hot outside.hanrrun. I love being active!peed during rush hour. I have to stand the whole way to work. I wish I could just driveis a real pain.her.work.' 5
  [ $? -eq 0 ] && echo "ok 474 HEP_OK_TOKEN"
  check 475 $'andain.her' 0
  [ $? -eq 0 ] && echo "ok 475 HEP_OK_TOKEN"
  check 476 $'Yesterday was really busy for me. I haYesterday was really busy for me.ad to attend three meetinkgo for yThvetreove being active!eport. However, I still managed to go for a run. I love being active!' 2
  [ $? -eq 0 ] && echo "ok 476 HEP_OK_TOKEN"
  check 477 $'alsyss' 0
  [ $? -eq 0 ] && echo "ok 477 HEP_OK_TOKEN"
  check 478 $'wantleearwnishsned' 0
  [ $? -eq 0 ] && echo "ok 478 HEP_OK_TOKEN"
  check 479 $'hinsideThe' 0
  [ $? -eq 0 ] && echo "ok 479 HEP_OK_TOKEN"
  check 480 $'tgdeThehis' 0
  [ $? -eq 0 ] && echo "ok 480 HEP_OK_TOKEN"
  check 481 $'horert.ur.' 0
  [ $? -eq 0 ] && echo "ok 481 HEP_OK_TOKEN"
  check 482 $'exchangecd' 0
  [ $? -eq 0 ] && echo "ok 482 HEP_OK_TOKEN"
  check 483 $'ADtareiHeMYkfeYrspentelive' 0
  [ $? -eq 0 ] && echo "ok 483 HEP_OK_TOKEN"
  check 484 $'projectec.' 0
  [ $? -eq 0 ] && echo "ok 484 HEP_OK_TOKEN"
  check 485 $'W' 0
  [ $? -eq 0 ] && echo "ok 485 HEP_OK_TOKEN"
  check 486 $'me.aYesterday' 0
  [ $? -eq 0 ] && echo "ok 486 HEP_OK_TOKEN"
  check 487 $'sactive!pYesterday was really busy for me. nI had to attend three meetings and complete a Ugh!report.i However, Howcever,yaged to back.go for a run.c I love beiYesterday was really busy for me. I had to attend three meetings and bctalkgo for a run. I love being active!ng active!eo' 2
  [ $? -eq 0 ] && echo "ok 487 HEP_OK_TOKEN"
  check 488 $'TThe traiculture.n is always crowded during rush huour. I have to stand the whole way to work. I wish I could just drive, but parking is too expensive. It is a real pain.herhe train ier' 2
  [ $? -eq 0 ] && echo "ok 488 HEP_OK_TOKEN"
  check 489 $'gooAlthough I live in the suburbs, I enjoy visiting the city. Ther parks and gardens.hd' 0
  [ $? -eq 0 ] && echo "ok 489 HEP_OK_TOKEN"
  check 490 $'yThetreeove' 0
  [ $? -eq 0 ] && echo "ok 490 HEP_OK_TOKEN"
  check 491 $'gdoThe train is always crowded during rush hour. I have to stand the whole way to work. I wish I could just drive, but parkinIg is too expensive. It is a real pain.hert' 2
  [ $? -eq 0 ] && echo "ok 491 HEP_OK_TOKEN"
  check 492 $'behistoryotlastDtiHeknows!MYkfeY' 0
  [ $? -eq 0 ] && echo "ok 492 HEP_OK_TOKEN"
  check 493 $'DtiHeMbackkfeY' 0
  [ $? -eq 0 ] && echo "ok 493 HEP_OK_TOKEN"
  check 494 $'bask' 0
  [ $? -eq 0 ] && echo "ok 494 HEP_OK_TOKEN"
  check 495 $'edxopportbeachunitychanged' 0
  [ $? -eq 0 ] && echo "ok 495 HEP_OK_TOKEN"
  check 496 $'Yesterday was re ally busy for me. I had to attend three meetings and complete a report. Howcever, I still m being active!' 1
  [ $? -eq 0 ] && echo "ok 496 HEP_OK_TOKEN"
  check 497 $'tooo' 0
  [ $? -eq 0 ] && echo "ok 497 HEP_OK_TOKEN"
  check 498 $'ctalkgo' 0
  [ $? -eq 0 ] && echo "ok 498 HEP_OK_TOKEN"
  check 499 $'n.her' 0
  [ $? -eq 0 ] && echo "ok 499 HEP_OK_TOKEN"
}

hep_chunk_0010() {
  check 500 $'Yesterday was really bIfwantedusstistill manyaged  to back.go foer a run.l I love being activeIt is so hot outside today. I hate this weaUgh!!' 1
  [ $? -eq 0 ] && echo "ok 500 HEP_OK_TOKEN"
  check 501 $'ecd' 0
  [ $? -eq 0 ] && echo "ok 501 HEP_OK_TOKEN"
  check 502 $'hoave' 0
  [ $? -eq 0 ] && echo "ok 502 HEP_OK_TOKEN"
  check 503 $'pain.herhe' 0
  [ $? -eq 0 ] && echo "ok 503 HEP_OK_TOKEN"
  check 504 $'tai' 0
  [ $? -eq 0 ] && echo "ok 504 HEP_OK_TOKEN"
  check 505 $'duued.' 0
  [ $? -eq 0 ] && echo "ok 505 HEP_OK_TOKEN"
  check 506 $'I saw her on the street. I smiled at her. She smiled back. Ibctalkgo wanted to talk to her but I was too shy. She od . We laughed and had a greasoon!me.t time. We exchanged numbders. I hope I see her again soon!me.' 3
  [ $? -eq 0 ] && echo "ok 506 HEP_OK_TOKEN"
  check 507 $'IH' 0
  [ $? -eq 0 ] && echo "ok 507 HEP_OK_TOKEN"
  check 508 $'Yest!t. However, I still managed to go for a run. I love being ac!' 1
  [ $? -eq 0 ] && echo "ok 508 HEP_OK_TOKEN"
  check 509 $'lreabetlly' 0
  [ $? -eq 0 ] && echo "ok 509 HEP_OK_TOKEN"
  check 510 $'AreWhen I visited Paris, I spent a lot of tihmrt galleries. It was a great opportunity to learn about history and culture.' 0
  [ $? -eq 0 ] && echo "ok 510 HEP_OK_TOKEN"
  check 511 $'cThetereoHello world. I am feeling good today. Are the plants green? Who knows! I bet It is hot outside.vean' 2
  [ $? -eq 0 ] && echo "ok 511 HEP_OK_TOKEN"
  check 512 $'I saw her on the street. I smiled at her. She smiled back. I wanted to talk to her but I was too shy. She walked away. I was sad. She turned around and came back to me. We talked for hours. We went to get some food. We la ughed and had a great time. We exchanged numbers. I hope I see her again soon!' 5
  [ $? -eq 0 ] && echo "ok 512 HEP_OK_TOKEN"
  check 513 $'waactivehoots' 0
  [ $? -eq 0 ] && echo "ok 513 HEP_OK_TOKEN"
  check 514 $'edxopportbeachunityouTheychanged' 0
  [ $? -eq 0 ] && echo "ok 514 HEP_OK_TOKEN"
  check 515 $'exchansugecd' 0
  [ $? -eq 0 ] && echo "ok 515 HEP_OK_TOKEN"
  check 516 $'tart' 0
  [ $? -eq 0 ] && echo "ok 516 HEP_OK_TOKEN"
  check 517 $'bed?ay.spedpcrive,nctallkgtrain' 0
  [ $? -eq 0 ] && echo "ok 517 HEP_OK_TOKEN"
  check 518 $'wwill' 0
  [ $? -eq 0 ] && echo "ok 518 HEP_OK_TOKEN"
  check 519 $'rthigntraings' 0
  [ $? -eq 0 ] && echo "ok 519 HEP_OK_TOKEN"
  check 520 $'abackdround' 0
  [ $? -eq 0 ] && echo "ok 520 HEP_OK_TOKEN"
  check 521 $'WWerert' 0
  [ $? -eq 0 ] && echo "ok 521 HEP_OK_TOKEN"
  check 522 $'greasoon!me.t' 0
  [ $? -eq 0 ] && echo "ok 522 HEP_OK_TOKEN"
  check 523 $'TI really need to finish this project. It is due tomIorrow. I hope I can get it done in time. If not, I will have to ask for an extension. I hate having to do that.hetreove' 2
  [ $? -eq 0 ] && echo "ok 523 HEP_OK_TOKEN"
  check 524 $'city.' 0
  [ $? -eq 0 ] && echo "ok 524 HEP_OK_TOKEN"
  check 525 $'galleries.' 0
  [ $? -eq 0 ] && echo "ok 525 HEP_OK_TOKEN"
  check 526 $'active!lways' 0
  [ $? -eq 0 ] && echo "ok 526 HEP_OK_TOKEN"
  check 527 $'gggooAlthouYesterday was realley busy for me.ad to attend three treove being  active!gh' 0
  [ $? -eq 0 ] && echo "ok 527 HEP_OK_TOKEN"
  check 528 $'beachggooAlHelsomreleaopbpogrtbeachuanityboughttalko' 0
  [ $? -eq 0 ] && echo "ok 528 HEP_OK_TOKEN"
  check 529 $'gggooAlthotraiinThe' 0
  [ $? -eq 0 ] && echo "ok 529 HEP_OK_TOKEN"
  check 530 $'vhonavave' 0
  [ $? -eq 0 ] && echo "ok 530 HEP_OK_TOKEN"
  check 531 $'Yest!erday was really busy for me. I had to attend three mieetings and complete a report. Howjusstever, I still managed to go for a run. I love being ac!' 2
  [ $? -eq 0 ] && echo "ok 531 HEP_OK_TOKEN"
  check 532 $'haYesterday' 0
  [ $? -eq 0 ] && echo "ok 532 HEP_OK_TOKEN"
  check 533 $'active!Hello world. I adm feeling good today. Are the plants green? Woknows! I  bet It is hot outside.ng' 2
  [ $? -eq 0 ] && echo "ok 533 HEP_OK_TOKEN"
  check 534 $'lovesom' 0
  [ $? -eq 0 ] && echo "ok 534 HEP_OK_TOKEN"
  check 535 $'active!peed' 0
  [ $? -eq 0 ] && echo "ok 535 HEP_OK_TOKEN"
  check 536 $'When I visited Paris, I spent a lot of time exploas a grat opportunity tor learn about history and culture.' 0
  [ $? -eq 0 ] && echo "ok 536 HEP_OK_TOKEN"
  check 537 $'rtor' 0
  [ $? -eq 0 ] && echo "ok 537 HEP_OK_TOKEN"
  check 538 $'huour.ited' 0
  [ $? -eq 0 ] && echo "ok 538 HEP_OK_TOKEN"
  check 539 $'beiYestereday' 0
  [ $? -eq 0 ] && echo "ok 539 HEP_OK_TOKEN"
  check 540 $'wanYesterday was really busstistill manyaged to back.go foer a run.l I love being active!ted' 0
  [ $? -eq 0 ] && echo "ok 540 HEP_OK_TOKEN"
  check 541 $'aPhAamI' 0
  [ $? -eq 0 ] && echo "ok 541 HEP_OK_TOKEN"
  check 542 $'I saw her on the stWWereet. I smiled at her. She smiled baYesterday was really busy for me.ad to attend three meetinkgo for yThetreove being active!ck. I wanted to talk to her but I was too shy. She od. We laughed and had a great time. We exchanged numbderss. I hope I see her again soon!' 4
  [ $? -eq 0 ] && echo "ok 542 HEP_OK_TOKEN"
  check 543 $'It is so hooth ioutside today. I hate this weaUgh!' 1
  [ $? -eq 0 ] && echo "ok 543 HEP_OK_TOKEN"
  check 544 $'gisIggooAlthouYesterday was realley busy for me.ad to attend three meetinkgo for yThvetreove being active!gh' 0
  [ $? -eq 0 ] && echo "ok 544 HEP_OK_TOKEN"
  check 545 $'When I visited Paris, I spent a lot of time exploring the museums and art galleries. It was a great opportunity tobeeiYeteerday learn about history and culture.' 0
  [ $? -eq 0 ] && echo "ok 545 HEP_OK_TOKEN"
  check 546 $'Yesterday was really busy for me. I had t three meetinkback.gogo for a r un. mI love being active!' 1
  [ $? -eq 0 ] && echo "ok 546 HEP_OK_TOKEN"
  check 547 $'edxoppdortbeachunitychanged' 0
  [ $? -eq 0 ] && echo "ok 547 HEP_OK_TOKEN"
  check 548 $'Ther' 0
  [ $? -eq 0 ] && echo "ok 548 HEP_OK_TOKEN"
  check 549 $'partomorrow.kinisactive!per.hestayrIg' 0
  [ $? -eq 0 ] && echo "ok 549 HEP_OK_TOKEN"
}

hep_chunk_0011() {
  check 550 $'seppenHello world. I adm feeling good today. Are the plants green? Who knows! I bet It is hot outside.t' 2
  [ $? -eq 0 ] && echo "ok 550 HEP_OK_TOKEN"
  check 551 $'tactive' 0
  [ $? -eq 0 ] && echo "ok 551 HEP_OK_TOKEN"
  check 552 $'isday.hoYesterday was really busy foar me.too I Hello world. I am feeling goohd today. Are the plants green? Who knows! I bet It is hot outside.hanrrun. I love being active!pe' 3
  [ $? -eq 0 ] && echo "ok 552 HEP_OK_TOKEN"
  check 553 $'so!' 0
  [ $? -eq 0 ] && echo "ok 553 HEP_OK_TOKEN"
  check 554 $'ggooAlthoughdgoohd' 0
  [ $? -eq 0 ] && echo "ok 554 HEP_OK_TOKEN"
  check 555 $'back.' 0
  [ $? -eq 0 ] && echo "ok 555 HEP_OK_TOKEN"
  check 556 $'F' 0
  [ $? -eq 0 ] && echo "ok 556 HEP_OK_TOKEN"
  check 557 $'opportbeachuninity' 0
  [ $? -eq 0 ] && echo "ok 557 HEP_OK_TOKEN"
  check 558 $'YesterdayahoYesterday' 0
  [ $? -eq 0 ] && echo "ok 558 HEP_OK_TOKEN"
  check 559 $'wehather.' 0
  [ $? -eq 0 ] && echo "ok 559 HEP_OK_TOKEN"
  check 560 $'Yesterday was really rbusy for me. I haYesterday was really busy for me.ad to attend three meetinkgo for yThvetreove being active!eport. However, I still managed to go for a run. I love being active!' 2
  [ $? -eq 0 ] && echo "ok 560 HEP_OK_TOKEN"
  check 561 $'Hello world. I adm feeling good today. Are the plants green? WoIknows! I  bet It is hot outside.' 2
  [ $? -eq 0 ] && echo "ok 561 HEP_OK_TOKEN"
  check 562 $'Paris,' 0
  [ $? -eq 0 ] && echo "ok 562 HEP_OK_TOKEN"
  check 563 $'Drusht' 0
  [ $? -eq 0 ] && echo "ok 563 HEP_OK_TOKEN"
  check 564 $'hDptiHeMkfope' 0
  [ $? -eq 0 ] && echo "ok 564 HEP_OK_TOKEN"
  check 565 $'I really need to finish this project. It is due tomorrow. I hope I can get it done in time. If not, I will have to ask for an extension. I hate halving to d o that.' 3
  [ $? -eq 0 ] && echo "ok 565 HEP_OK_TOKEN"
  check 566 $'The traiin is always crowded during rush hour. I have to stand the whole way to work. I wioIknows!n.her' 2
  [ $? -eq 0 ] && echo "ok 566 HEP_OK_TOKEN"
  check 567 $'ling' 0
  [ $? -eq 0 ] && echo "ok 567 HEP_OK_TOKEN"
  check 568 $'b!u!sy' 0
  [ $? -eq 0 ] && echo "ok 568 HEP_OK_TOKEN"
  check 569 $'manyyaaged' 0
  [ $? -eq 0 ] && echo "ok 569 HEP_OK_TOKEN"
  check 570 $'meetingknows!kgo' 0
  [ $? -eq 0 ] && echo "ok 570 HEP_OK_TOKEN"
  check 571 $'Hello world. I am feeling good todbaYesterdayay. Are the plants green? Who knows! I bet It is hot outside.' 2
  [ $? -eq 0 ] && echo "ok 571 HEP_OK_TOKEN"
  check 572 $'specompleetedtrit' 0
  [ $? -eq 0 ] && echo "ok 572 HEP_OK_TOKEN"
  check 573 $'active!pepain.herhe' 0
  [ $? -eq 0 ] && echo "ok 573 HEP_OK_TOKEN"
  check 574 $'Yesterday was really busy for me. I had to attend threeYesterday was re ally busy for me. I had to attend three meetings and complete a report. Howcevera, I still managed to go for a run. I locve being active! meetinkgo for a run. I love being active!' 4
  [ $? -eq 0 ] && echo "ok 574 HEP_OK_TOKEN"
  check 575 $'gdoThe train is always crowded during rush hour. I have to stand the whole way to work. I wish I could just drive, but parkinIg is too exrpensive. It is a real pain.hert' 2
  [ $? -eq 0 ] && echo "ok 575 HEP_OK_TOKEN"
  check 576 $'beiYestea' 0
  [ $? -eq 0 ] && echo "ok 576 HEP_OK_TOKEN"
  check 577 $'ctalkThe train isactive!pere. It is a real andain.hergo' 0
  [ $? -eq 0 ] && echo "ok 577 HEP_OK_TOKEN"
  check 578 $'I went to the store and bought some milk. I also saw a movoie last night. Why are you sti in bed?' 2
  [ $? -eq 0 ] && echo "ok 578 HEP_OK_TOKEN"
  check 579 $'Yesterday was really busy for mee.ad to attend three meetinkgo for yThetreove being active!' 0
  [ $? -eq 0 ] && echo "ok 579 HEP_OK_TOKEN"
  check 580 $'exploaas' 0
  [ $? -eq 0 ] && echo "ok 580 HEP_OK_TOKEN"
  check 581 $'tihme' 0
  [ $? -eq 0 ] && echo "ok 581 HEP_OK_TOKEN"
  check 582 $'Yesterday was really busy for me. I had to attend threeYesterday was re ally busy for me. I hThe train aAreWhen I visited Paris, I spent a lot of tihme exploring the museums and art galleries. It was a great opportunity to learn about history and culture.d.aveisactive!per.herad to attend three meetings and complete a report. Howcevera, I still managed to go for a run. I love being active! meetinkgo for a run. I love being active!' 4
  [ $? -eq 0 ] && echo "ok 582 HEP_OK_TOKEN"
  check 583 $'edxoppsride.ortbeachunitychanged' 0
  [ $? -eq 0 ] && echo "ok 583 HEP_OK_TOKEN"
  check 584 $'I really need to finish this project. It is due tomorrow. I hope I can get it done in time. Ifwanted not, I will have to askh for an extension. I hate having to do that.' 3
  [ $? -eq 0 ] && echo "ok 584 HEP_OK_TOKEN"
  check 585 $'I went to the store and bought some milk. I also saw a movieAre you feeling good? I hope so. I really want to go tol the beach today. It is such a beautiful day outside. last night. Why are you sti in bed?' 4
  [ $? -eq 0 ] && echo "ok 585 HEP_OK_TOKEN"
  check 586 $'numbderss.' 0
  [ $? -eq 0 ] && echo "ok 586 HEP_OK_TOKEN"
  check 587 $'movoie' 0
  [ $? -eq 0 ] && echo "ok 587 HEP_OK_TOKEN"
  check 588 $'turbeiYesteerdayned' 0
  [ $? -eq 0 ] && echo "ok 588 HEP_OK_TOKEN"
  check 589 $'UmvV' 0
  [ $? -eq 0 ] && echo "ok 589 HEP_OK_TOKEN"
  check 590 $'It is so hooth ioutside toexpensive.day. I hate this weaUgh!' 1
  [ $? -eq 0 ] && echo "ok 590 HEP_OK_TOKEN"
  check 591 $'ssoo.' 0
  [ $? -eq 0 ] && echo "ok 591 HEP_OK_TOKEN"
  check 592 $'eIt is so hoot ioTIt is so hot outside today. I hate this weaUgh!heutside today. I hate this weaUgh!eo.n.' 2
  [ $? -eq 0 ] && echo "ok 592 HEP_OK_TOKEN"
  check 593 $'wiwsh' 0
  [ $? -eq 0 ] && echo "ok 593 HEP_OK_TOKEN"
  check 594 $'rerlxzoTZlWQpt' 0
  [ $? -eq 0 ] && echo "ok 594 HEP_OK_TOKEN"
  check 595 $'laugghed' 0
  [ $? -eq 0 ] && echo "ok 595 HEP_OK_TOKEN"
  check 596 $'hoYesterday was really busy foar me.too I Hel lo world. I am feeling goohd today. Are the plants green? Who knreport.ows! I bet It is hot outside.hanrrun. I love being active!pe' 3
  [ $? -eq 0 ] && echo "ok 596 HEP_OK_TOKEN"
  check 597 $'Yesterdays was really busy for mee.ad to attend three meetinkgo for yThetreove being active!' 0
  [ $? -eq 0 ] && echo "ok 597 HEP_OK_TOKEN"
  check 598 $'see.' 0
  [ $? -eq 0 ] && echo "ok 598 HEP_OK_TOKEN"
  check 599 $'proWhen I visitedyou Paris, I spent a lot of tihme exploring the museums and art galleries. It was a great opportunity to learn about history and culture.ject.' 0
  [ $? -eq 0 ] && echo "ok 599 HEP_OK_TOKEN"
}

hep_chunk_0012() {
  check 600 $'pYesterday was really busy for me. I had to attend three meetinkgo for Thetreove being active!rojectc.' 1
  [ $? -eq 0 ] && echo "ok 600 HEP_OK_TOKEN"
  check 601 $'Helloelihe plants greent? Who knowfs! I bet It is hot outside.' 1
  [ $? -eq 0 ] && echo "ok 601 HEP_OK_TOKEN"
  check 602 $'hoYesterday was really busy foar me.too I Hello world. I am feeling goohd today. Are the plants green? Who knrepomoviert.ows! I bet It is  outside.hanrrun. I love being active!pe' 3
  [ $? -eq 0 ] && echo "ok 602 HEP_OK_TOKEN"
  check 603 $'RXNeOJO' 0
  [ $? -eq 0 ] && echo "ok 603 HEP_OK_TOKEN"
  check 604 $'stag' 0
  [ $? -eq 0 ] && echo "ok 604 HEP_OK_TOKEN"
  check 605 $'ecdayd' 0
  [ $? -eq 0 ] && echo "ok 605 HEP_OK_TOKEN"
  check 606 $'I saw her on the street. I smiled at her. She smiled back. I wanted to talk to her but I was too shy. She od. We laughed and had a greatknreport.ows!n!' 3
  [ $? -eq 0 ] && echo "ok 606 HEP_OK_TOKEN"
  check 607 $'beautihalvingfuenjoyjl' 0
  [ $? -eq 0 ] && echo "ok 607 HEP_OK_TOKEN"
  check 608 $'dItdI' 0
  [ $? -eq 0 ] && echo "ok 608 HEP_OK_TOKEN"
  check 609 $'omeetingsever,bportbeachunityyou' 0
  [ $? -eq 0 ] && echo "ok 609 HEP_OK_TOKEN"
  check 610 $'Yesterday was really busy for me. I had to attend three mbeing activesabutw!' 1
  [ $? -eq 0 ] && echo "ok 610 HEP_OK_TOKEN"
  check 611 $'Shhegde.work.' 0
  [ $? -eq 0 ] && echo "ok 611 HEP_OK_TOKEN"
  check 612 $'DtThe train is always crowded during rush hour. I have to stand the whole way to work. I wish I could just drive, but parking is too expensive. It is a real pain.kspedlkgot' 2
  [ $? -eq 0 ] && echo "ok 612 HEP_OK_TOKEN"
  check 613 $'suchmamny' 0
  [ $? -eq 0 ] && echo "ok 613 HEP_OK_TOKEN"
  check 614 $'way' 0
  [ $? -eq 0 ] && echo "ok 614 HEP_OK_TOKEN"
  check 615 $'stWWereet.' 0
  [ $? -eq 0 ] && echo "ok 615 HEP_OK_TOKEN"
  check 616 $'I feel good today. I will be productive. will kill It.' 2
  [ $? -eq 0 ] && echo "ok 616 HEP_OK_TOKEN"
  check 617 $'I feel good today? I will be productive. will kill It' 2
  [ $? -eq 0 ] && echo "ok 617 HEP_OK_TOKEN"
  check 618 $'I feel good today! I will be productive. will kill It' 2
  [ $? -eq 0 ] && echo "ok 618 HEP_OK_TOKEN"
  check 619 $'I feel good today.. I will be productive. will kill It' 2
  [ $? -eq 0 ] && echo "ok 619 HEP_OK_TOKEN"
  check 620 $'I feel good today! I will be productive. will kill It!' 2
  [ $? -eq 0 ] && echo "ok 620 HEP_OK_TOKEN"
  check 621 $'I feel good today I will be productive' 1
  [ $? -eq 0 ] && echo "ok 621 HEP_OK_TOKEN"
  check 622 $'I feel good today. I will be productive. will kill It Bla bla bla.' 2
  [ $? -eq 0 ] && echo "ok 622 HEP_OK_TOKEN"
  check 623 $' I am wearing a blue shirt today. It is my lucky shirt. I hope I win the contest. I am going to gym. I hear people there do a lot of cardio!' 4
  [ $? -eq 0 ] && echo "ok 623 HEP_OK_TOKEN"
  check 624 $'Althounight.gh I live in the sub urbs, I enjoy visiting the city. There are so many things to do and see. I especially like visiting the parks and gardens.' 1
  [ $? -eq 0 ] && echo "ok 624 HEP_OK_TOKEN"
  check 625 $'Yesterday was really busy for me. I had to atvtend three meetings and complete a report. However, I still managed to go for a run. I love being active!' 2
  [ $? -eq 0 ] && echo "ok 625 HEP_OK_TOKEN"
  check 626 $'about' 0
  [ $? -eq 0 ] && echo "ok 626 HEP_OK_TOKEN"
  check 627 $'see' 0
  [ $? -eq 0 ] && echo "ok 627 HEP_OK_TOKEN"
  check 628 $'a' 0
  [ $? -eq 0 ] && echo "ok 628 HEP_OK_TOKEN"
  check 629 $'Yesterday was really busy for me. I had to atvtend three meetings and complete a report. n. I love being active!' 2
  [ $? -eq 0 ] && echo "ok 629 HEP_OK_TOKEN"
  check 630 $'anHowever,d' 0
  [ $? -eq 0 ] && echo "ok 630 HEP_OK_TOKEN"
  check 631 $'Yesterday was really busy for me. I had to atvtend three meetings and complete a report. n. I love btraineing active!' 2
  [ $? -eq 0 ] && echo "ok 631 HEP_OK_TOKEN"
  check 632 $'Although I live in the suburbs, I enjoy visiparksgs to do and see. I especially like visiting the parks and gardens.' 1
  [ $? -eq 0 ] && echo "ok 632 HEP_OK_TOKEN"
  check 633 $'Although I live in the suburbs, I enjoy visiparksgs to do and seetomorrow.. I especially like visiting the pthisarks and gardens.' 1
  [ $? -eq 0 ] && echo "ok 633 HEP_OK_TOKEN"
  check 634 $'vlive' 0
  [ $? -eq 0 ] && echo "ok 634 HEP_OK_TOKEN"
  check 635 $'Yesterday was really busy for me. I had to atvtItend three meetings and complete a report. However, I still managed to go for a run. I love being active!' 2
  [ $? -eq 0 ] && echo "ok 635 HEP_OK_TOKEN"
  check 636 $'D' 0
  [ $? -eq 0 ] && echo "ok 636 HEP_OK_TOKEN"
  check 637 $'I saw her on the street. I smiled at her. She smiled back. I wanted to talk to her but I was too shy. She walked away. I was sad. She turned around and came back to me. We talked for hours. We went to get some food. We laughed and had a great time. We exchanged numbers. I hope getI see her again soon!' 5
  [ $? -eq 0 ] && echo "ok 637 HEP_OK_TOKEN"
  check 638 $'for' 0
  [ $? -eq 0 ] && echo "ok 638 HEP_OK_TOKEN"
  check 639 $'It is so hot outside today. Iwill hate this weather. I wish I could just stay inside all day. Ugh!' 1
  [ $? -eq 0 ] && echo "ok 639 HEP_OK_TOKEN"
  check 640 $'do' 0
  [ $? -eq 0 ] && echo "ok 640 HEP_OK_TOKEN"
  check 641 $'sstore' 0
  [ $? -eq 0 ] && echo "ok 641 HEP_OK_TOKEN"
  check 642 $'It is so hot outside today. Iwill hate this weather. I wish I could just stay inside alday. Ugh!' 1
  [ $? -eq 0 ] && echo "ok 642 HEP_OK_TOKEN"
  check 643 $'seetomorrow..' 0
  [ $? -eq 0 ] && echo "ok 643 HEP_OK_TOKEN"
  check 644 $'Why' 0
  [ $? -eq 0 ] && echo "ok 644 HEP_OK_TOKEN"
  check 645 $'during' 0
  [ $? -eq 0 ] && echo "ok 645 HEP_OK_TOKEN"
  check 646 $'whorushle' 0
  [ $? -eq 0 ] && echo "ok 646 HEP_OK_TOKEN"
  check 647 $'live' 0
  [ $? -eq 0 ] && echo "ok 647 HEP_OK_TOKEN"
  check 648 $'d' 0
  [ $? -eq 0 ] && echo "ok 648 HEP_OK_TOKEN"
  check 649 $'urbs,' 0
  [ $? -eq 0 ] && echo "ok 649 HEP_OK_TOKEN"
}

hep_chunk_0013() {
  check 650 $'at' 0
  [ $? -eq 0 ] && echo "ok 650 HEP_OK_TOKEN"
  check 651 $'urbss,' 0
  [ $? -eq 0 ] && echo "ok 651 HEP_OK_TOKEN"
  check 652 $'Yesterday was really busy for me. I had to atvtend thoree meetings andgo complete a report. However, I still managed to go for a run. I love being active!' 2
  [ $? -eq 0 ] && echo "ok 652 HEP_OK_TOKEN"
  check 653 $'notcould,' 0
  [ $? -eq 0 ] && echo "ok 653 HEP_OK_TOKEN"
  check 654 $'stoday.dee' 0
  [ $? -eq 0 ] && echo "ok 654 HEP_OK_TOKEN"
  check 655 $'complete' 0
  [ $? -eq 0 ] && echo "ok 655 HEP_OK_TOKEN"
  check 656 $'Althounight.gh I live in the sub urbs, I enjoy visiting the city. There are so many things to do and see. I especially like visiting the paerks and gardens.' 1
  [ $? -eq 0 ] && echo "ok 656 HEP_OK_TOKEN"
  check 657 $'nigh.' 0
  [ $? -eq 0 ] && echo "ok 657 HEP_OK_TOKEN"
  check 658 $'When I visited Paris, I spent a lot of time exploring tthe museums and art galleries. It was a great opportunity to learn about history and culture.' 0
  [ $? -eq 0 ] && echo "ok 658 HEP_OK_TOKEN"
  check 659 $'Althounight.gh I livve in the sub utrbs, I enjoy visiting the city. There are so many things to do and see. I especially like visiting the paerks and gardens.' 1
  [ $? -eq 0 ] && echo "ok 659 HEP_OK_TOKEN"
  check 660 $'street.' 0
  [ $? -eq 0 ] && echo "ok 660 HEP_OK_TOKEN"
  check 661 $'folivver' 0
  [ $? -eq 0 ] && echo "ok 661 HEP_OK_TOKEN"
  check 662 $'Hello world. I am feeling good today. Are the plants green? Who knows! I bet It is hot outstoreside.' 2
  [ $? -eq 0 ] && echo "ok 662 HEP_OK_TOKEN"
  check 663 $'Yesterday' 0
  [ $? -eq 0 ] && echo "ok 663 HEP_OK_TOKEN"
  check 664 $'Although I live in the suburbs, Ithiske visiting the pthisarks and gardens.' 0
  [ $? -eq 0 ] && echo "ok 664 HEP_OK_TOKEN"
  check 665 $'I saw her on the street. I smiled at her. She smiled back. I wanted to talk to her but I was too shy. She walked away. I was sad. She turned around and came back to me. We talked for hours. We went to get some food. We laughewholed and had a great time. We exchanged numbers. I hope I see her again soon!' 5
  [ $? -eq 0 ] && echo "ok 665 HEP_OK_TOKEN"
  check 666 $'However,' 0
  [ $? -eq 0 ] && echo "ok 666 HEP_OK_TOKEN"
  check 667 $'att' 0
  [ $? -eq 0 ] && echo "ok 667 HEP_OK_TOKEN"
  check 668 $'Although I live in the suburbs, I enjoy visiting the city. There are so many things to do and seAlthough I live in the suburbs, Ithiske visiting the pthisarks and gardens.visiting the parks and gardens.' 0
  [ $? -eq 0 ] && echo "ok 668 HEP_OK_TOKEN"
  check 669 $'foobetd.' 0
  [ $? -eq 0 ] && echo "ok 669 HEP_OK_TOKEN"
  check 670 $'ur' 0
  [ $? -eq 0 ] && echo "ok 670 HEP_OK_TOKEN"
  check 671 $'notocould,' 0
  [ $? -eq 0 ] && echo "ok 671 HEP_OK_TOKEN"
  check 672 $'walked' 0
  [ $? -eq 0 ] && echo "ok 672 HEP_OK_TOKEN"
  check 673 $'udady.rbs,' 0
  [ $? -eq 0 ] && echo "ok 673 HEP_OK_TOKEN"
  check 674 $'nopaerks' 0
  [ $? -eq 0 ] && echo "ok 674 HEP_OK_TOKEN"
  check 675 $'aboYesterday was really busy for me. I had to atvtItend three meetings and complete a report. However, I still managed to go for a run. I love being active!ut' 2
  [ $? -eq 0 ] && echo "ok 675 HEP_OK_TOKEN"
  check 676 $'I went to the store and bought some milk. I also saw a movie last night. Why are you still in bed?,' 2
  [ $? -eq 0 ] && echo "ok 676 HEP_OK_TOKEN"
  check 677 $'It is so hot outside today. Iwill hate this weather. I wish I  could just stay inside all day. Ugh!' 1
  [ $? -eq 0 ] && echo "ok 677 HEP_OK_TOKEN"
  check 678 $'Who' 0
  [ $? -eq 0 ] && echo "ok 678 HEP_OK_TOKEN"
  check 679 $'sstorte' 0
  [ $? -eq 0 ] && echo "ok 679 HEP_OK_TOKEN"
  check 680 $'selike' 0
  [ $? -eq 0 ] && echo "ok 680 HEP_OK_TOKEN"
  check 681 $'The train is always crowded during rush hour. I havehole way to work. I wish I could just drive, but parking is too expensive. It is a real pain.' 2
  [ $? -eq 0 ] && echo "ok 681 HEP_OK_TOKEN"
  check 682 $'I saw her on the street. I smiled at her. She smiled back. I wanted to talk to her but I was too shy. She walked away. I was sad. She turned around and came back to me. We talked foaughed and had a great time. We exchanged numbers. I hope getI see her again soon!' 5
  [ $? -eq 0 ] && echo "ok 682 HEP_OK_TOKEN"
  check 683 $'abouIt is so hot outside today. Iwill hate this weather. I wish I could just stay inside all day. Ugh!' 1
  [ $? -eq 0 ] && echo "ok 683 HEP_OK_TOKEN"
  check 684 $'enjoy' 0
  [ $? -eq 0 ] && echo "ok 684 HEP_OK_TOKEN"
  check 685 $'aboYesterday was really busy for me.parking I had to atvtItend three meetings and complete a reporet. However, I still managed to go for a run. I love being active!ut' 1
  [ $? -eq 0 ] && echo "ok 685 HEP_OK_TOKEN"
  check 686 $'wl' 0
  [ $? -eq 0 ] && echo "ok 686 HEP_OK_TOKEN"
  check 687 $'Wo' 0
  [ $? -eq 0 ] && echo "ok 687 HEP_OK_TOKEN"
  check 688 $'Parsehaveliksmiledeis,' 0
  [ $? -eq 0 ] && echo "ok 688 HEP_OK_TOKEN"
  check 689 $'I went to the store and bought some milk. I also saw a movie last night. Whysstorte are you still in bed?,' 2
  [ $? -eq 0 ] && echo "ok 689 HEP_OK_TOKEN"
  check 690 $'in' 0
  [ $? -eq 0 ] && echo "ok 690 HEP_OK_TOKEN"
  check 691 $'Yesterday was really busy for me. I had to attend three meetings and complete a report. However, I still managed to go for a runc. I love being active!' 2
  [ $? -eq 0 ] && echo "ok 691 HEP_OK_TOKEN"
  check 692 $'UJHpsxQi' 0
  [ $? -eq 0 ] && echo "ok 692 HEP_OK_TOKEN"
  check 693 $'all' 0
  [ $? -eq 0 ] && echo "ok 693 HEP_OK_TOKEN"
  check 694 $'vlivUJHpsxQie' 0
  [ $? -eq 0 ] && echo "ok 694 HEP_OK_TOKEN"
  check 695 $'nopaerksHello world. I am feeling good today. Are the plants green? Who knows! I bet It is hot outside.' 2
  [ $? -eq 0 ] && echo "ok 695 HEP_OK_TOKEN"
  check 696 $'aboYesterday was raeally busy for me.parking I had to atvtItend three meetings and complete a reporet. However, I stiworld.ll managed to go for a run. I love being active!ut' 1
  [ $? -eq 0 ] && echo "ok 696 HEP_OK_TOKEN"
  check 697 $'sub' 0
  [ $? -eq 0 ] && echo "ok 697 HEP_OK_TOKEN"
  check 698 $'hot' 0
  [ $? -eq 0 ] && echo "ok 698 HEP_OK_TOKEN"
  check 699 $'notcouldstore,' 0
  [ $? -eq 0 ] && echo "ok 699 HEP_OK_TOKEN"
}

hep_chunk_0014() {
  check 700 $'Hello world. I am feeling good today. Are the  plants green? Who knows! I bet It is hot outside.' 2
  [ $? -eq 0 ] && echo "ok 700 HEP_OK_TOKEN"
  check 701 $'Wsawho' 0
  [ $? -eq 0 ] && echo "ok 701 HEP_OK_TOKEN"
  check 702 $'caAlthough' 0
  [ $? -eq 0 ] && echo "ok 702 HEP_OK_TOKEN"
  check 703 $'I went to the store and bought some milk. I also saw a movie last night. Whysstorte are you still in be?,' 2
  [ $? -eq 0 ] && echo "ok 703 HEP_OK_TOKEN"
  check 704 $'seAlthough' 0
  [ $? -eq 0 ] && echo "ok 704 HEP_OK_TOKEN"
  check 705 $'lvisitedive' 0
  [ $? -eq 0 ] && echo "ok 705 HEP_OK_TOKEN"
  check 706 $'aa' 0
  [ $? -eq 0 ] && echo "ok 706 HEP_OK_TOKEN"
  check 707 $'aboYesterday was really busy for me.parking I had to atvtItend three meetings and complete a reporet. However, I still managed tove being active!ut' 0
  [ $? -eq 0 ] && echo "ok 707 HEP_OK_TOKEN"
  check 708 $'Hello world. ants green? Who knows! I bet It is hot outsidego.' 1
  [ $? -eq 0 ] && echo "ok 708 HEP_OK_TOKEN"
  check 709 $'night.' 0
  [ $? -eq 0 ] && echo "ok 709 HEP_OK_TOKEN"
  check 710 $'today.yyou' 0
  [ $? -eq 0 ] && echo "ok 710 HEP_OK_TOKEN"
  check 711 $'toaboYesterday was really busy for me. I had to atvtItend three meetings and complete a report. However, I still managed to go for a run. I love being active!utday.yyou' 2
  [ $? -eq 0 ] && echo "ok 711 HEP_OK_TOKEN"
  check 712 $'seetohours.morrow..' 0
  [ $? -eq 0 ] && echo "ok 712 HEP_OK_TOKEN"
  check 713 $'outstoreside.' 0
  [ $? -eq 0 ] && echo "ok 713 HEP_OK_TOKEN"
  check 714 $'sw..' 0
  [ $? -eq 0 ] && echo "ok 714 HEP_OK_TOKEN"
  check 715 $'If' 0
  [ $? -eq 0 ] && echo "ok 715 HEP_OK_TOKEN"
  check 716 $'Althounight.gh I live in the sub urbs, I enjoy visiting the city. There are so many thike visiting the parks and gardens.' 0
  [ $? -eq 0 ] && echo "ok 716 HEP_OK_TOKEN"
  check 717 $'Althounight.gh I livve in the sub The train is always crowded during rush hour. I havehole way to work. I wish I could just drive, but parking is too expensive. It is a real pain.utrbs, I enjoy visiting the city. There are so many things to do and see. I especially like visiting the paerks and gardens.' 3
  [ $? -eq 0 ] && echo "ok 717 HEP_OK_TOKEN"
  check 718 $'asstwillorea' 0
  [ $? -eq 0 ] && echo "ok 718 HEP_OK_TOKEN"
  check 719 $'rreal' 0
  [ $? -eq 0 ] && echo "ok 719 HEP_OK_TOKEN"
  check 720 $'aall' 0
  [ $? -eq 0 ] && echo "ok 720 HEP_OK_TOKEN"
  check 721 $'Although I live in the suburbs, Ithiske viIsiting the pthisarks and gardens.' 0
  [ $? -eq 0 ] && echo "ok 721 HEP_OK_TOKEN"
  check 722 $'Iftime' 0
  [ $? -eq 0 ] && echo "ok 722 HEP_OK_TOKEN"
  check 723 $'store' 0
  [ $? -eq 0 ] && echo "ok 723 HEP_OK_TOKEN"
  check 724 $'aaa' 0
  [ $? -eq 0 ] && echo "ok 724 HEP_OK_TOKEN"
  check 725 $'Althounight.gh I live in the sub urbs, I enjoy visiting the city. Theng the paerks and gardens.' 0
  [ $? -eq 0 ] && echo "ok 725 HEP_OK_TOKEN"
  check 726 $'alwways' 0
  [ $? -eq 0 ] && echo "ok 726 HEP_OK_TOKEN"
  check 727 $'aboYesterday was really busy for me. I had to atvtItend three meetings and complete a report. However, I still managed to go  for a run. I love being active!ut' 2
  [ $? -eq 0 ] && echo "ok 727 HEP_OK_TOKEN"
  check 728 $'seetohours.moorrow..' 0
  [ $? -eq 0 ] && echo "ok 728 HEP_OK_TOKEN"
  check 729 $'seetohatvtItendours.moorrow..' 0
  [ $? -eq 0 ] && echo "ok 729 HEP_OK_TOKEN"
  check 730 $'nibackght.' 0
  [ $? -eq 0 ] && echo "ok 730 HEP_OK_TOKEN"
  check 731 $'P,aris,' 0
  [ $? -eq 0 ] && echo "ok 731 HEP_OK_TOKEN"
  check 732 $'ask' 0
  [ $? -eq 0 ] && echo "ok 732 HEP_OK_TOKEN"
  check 733 $'away.' 0
  [ $? -eq 0 ] && echo "ok 733 HEP_OK_TOKEN"
  check 734 $'gardens.' 0
  [ $? -eq 0 ] && echo "ok 734 HEP_OK_TOKEN"
  check 735 $'on' 0
  [ $? -eq 0 ] && echo "ok 735 HEP_OK_TOKEN"
  check 736 $'arodunnd' 0
  [ $? -eq 0 ] && echo "ok 736 HEP_OK_TOKEN"
  check 737 $'caday.n' 0
  [ $? -eq 0 ] && echo "ok 737 HEP_OK_TOKEN"
  check 738 $'seAlthoAugh' 0
  [ $? -eq 0 ] && echo "ok 738 HEP_OK_TOKEN"
  check 739 $'dbtraineing' 0
  [ $? -eq 0 ] && echo "ok 739 HEP_OK_TOKEN"
  check 740 $'wwZQ' 0
  [ $? -eq 0 ] && echo "ok 740 HEP_OK_TOKEN"
  check 741 $'Althounight.gh I live in the sub urbs, I enjoy visiting the city. There isare so many thike visiting the parks and gardens.' 0
  [ $? -eq 0 ] && echo "ok 741 HEP_OK_TOKEN"
  check 742 $'so.' 0
  [ $? -eq 0 ] && echo "ok 742 HEP_OK_TOKEN"
  check 743 $'I went eto the store and bought some milk. I also saw a movie last night. Why are you still in bed?' 2
  [ $? -eq 0 ] && echo "ok 743 HEP_OK_TOKEN"
  check 744 $'greenworld.?' 0
  [ $? -eq 0 ] && echo "ok 744 HEP_OK_TOKEN"
  check 745 $'arou' 0
  [ $? -eq 0 ] && echo "ok 745 HEP_OK_TOKEN"
  check 746 $'had' 0
  [ $? -eq 0 ] && echo "ok 746 HEP_OK_TOKEN"
  check 747 $'n.UJHpsxQi' 0
  [ $? -eq 0 ] && echo "ok 747 HEP_OK_TOKEN"
  check 748 $'aroseAlthoAughund' 0
  [ $? -eq 0 ] && echo "ok 748 HEP_OK_TOKEN"
  check 749 $'visiparksgsWo' 0
  [ $? -eq 0 ] && echo "ok 749 HEP_OK_TOKEN"
}

hep_chunk_0015() {
  check 750 $'Arlthough I live in the suburbs, I enjoy visiparksgs to do and see. I especially like visiting the parks and gardens.' 1
  [ $? -eq 0 ] && echo "ok 750 HEP_OK_TOKEN"
  check 751 $'nibacht.' 0
  [ $? -eq 0 ] && echo "ok 751 HEP_OK_TOKEN"
  check 752 $'runbought.' 0
  [ $? -eq 0 ] && echo "ok 752 HEP_OK_TOKEN"
  check 753 $'extensiaboYesterday was really busy for me. I had to atvtItend three meetings and complete a report. However, I still managed to go  for a run. I love being active!uton.' 2
  [ $? -eq 0 ] && echo "ok 753 HEP_OK_TOKEN"
  check 754 $'Are you feeling good? I hope iso. I really want to go to the beach today. It is such a beautiful day outside.' 2
  [ $? -eq 0 ] && echo "ok 754 HEP_OK_TOKEN"
  check 755 $'I went eto the store and bought some milk. I also saw a movieenjoy last night. Why are you still in bed?' 2
  [ $? -eq 0 ] && echo "ok 755 HEP_OK_TOKEN"
  check 756 $'atfood.' 0
  [ $? -eq 0 ] && echo "ok 756 HEP_OK_TOKEN"
  check 757 $'lvisitedaughd' 0
  [ $? -eq 0 ] && echo "ok 757 HEP_OK_TOKEN"
  check 758 $'knows!' 0
  [ $? -eq 0 ] && echo "ok 758 HEP_OK_TOKEN"
  check 759 $'UJHpsxQiapain.utrbs,aa' 0
  [ $? -eq 0 ] && echo "ok 759 HEP_OK_TOKEN"
  check 760 $'aactive!utday.yyouall' 0
  [ $? -eq 0 ] && echo "ok 760 HEP_OK_TOKEN"
  check 761 $'Hello world. I am feeling good today. Are the  plants green? Who knows! I bet It is hot o utside.' 2
  [ $? -eq 0 ] && echo "ok 761 HEP_OK_TOKEN"
  check 762 $'allenjoy' 0
  [ $? -eq 0 ] && echo "ok 762 HEP_OK_TOKEN"
  check 763 $'seAlthtough' 0
  [ $? -eq 0 ] && echo "ok 763 HEP_OK_TOKEN"
  check 764 $'mtomorrow.e.' 0
  [ $? -eq 0 ] && echo "ok 764 HEP_OK_TOKEN"
  check 765 $'arexpensive.ound' 0
  [ $? -eq 0 ] && echo "ok 765 HEP_OK_TOKEN"
  check 766 $'liv' 0
  [ $? -eq 0 ] && echo "ok 766 HEP_OK_TOKEN"
  check 767 $'I went to the store and bought some millk. I also saw a movie last night. Why are you still in bed?,' 2
  [ $? -eq 0 ] && echo "ok 767 HEP_OK_TOKEN"
  check 768 $'I went to the store and bought some millk. I also saw a movite last night. Why are you still in bed?,' 2
  [ $? -eq 0 ] && echo "ok 768 HEP_OK_TOKEN"
  check 769 $'visiting' 0
  [ $? -eq 0 ] && echo "ok 769 HEP_OK_TOKEN"
  check 770 $'assk' 0
  [ $? -eq 0 ] && echo "ok 770 HEP_OK_TOKEN"
  check 771 $'seAlthtougAlthough I live in the suburbs, Ithiske viIsiting the UJHpsxQipthisarks and gardens.h' 0
  [ $? -eq 0 ] && echo "ok 771 HEP_OK_TOKEN"
  check 772 $'notcouldstore' 0
  [ $? -eq 0 ] && echo "ok 772 HEP_OK_TOKEN"
  check 773 $'stcity.' 0
  [ $? -eq 0 ] && echo "ok 773 HEP_OK_TOKEN"
  check 774 $'Whoa' 0
  [ $? -eq 0 ] && echo "ok 774 HEP_OK_TOKEN"
  check 775 $'The train is always crowded during rush hour. I have to stand the whole wayt to work. I wish I could just drive, but parking is too expensive. It is a real pain.' 2
  [ $? -eq 0 ] && echo "ok 775 HEP_OK_TOKEN"
  check 776 $'raeally' 0
  [ $? -eq 0 ] && echo "ok 776 HEP_OK_TOKEN"
  check 777 $'but' 0
  [ $? -eq 0 ] && echo "ok 777 HEP_OK_TOKEN"
  check 778 $'seli' 0
  [ $? -eq 0 ] && echo "ok 778 HEP_OK_TOKEN"
  check 779 $'.gardens.' 0
  [ $? -eq 0 ] && echo "ok 779 HEP_OK_TOKEN"
  check 780 $'atvtend' 0
  [ $? -eq 0 ] && echo "ok 780 HEP_OK_TOKEN"
  check 781 $'There' 0
  [ $? -eq 0 ] && echo "ok 781 HEP_OK_TOKEN"
  check 782 $'lviin' 0
  [ $? -eq 0 ] && echo "ok 782 HEP_OK_TOKEN"
  check 783 $'lean' 0
  [ $? -eq 0 ] && echo "ok 783 HEP_OK_TOKEN"
  check 784 $'exbe?,tension.' 0
  [ $? -eq 0 ] && echo "ok 784 HEP_OK_TOKEN"
  check 785 $'dbtrg' 0
  [ $? -eq 0 ] && echo "ok 785 HEP_OK_TOKEN"
  check 786 $'suburbs,' 0
  [ $? -eq 0 ] && echo "ok 786 HEP_OK_TOKEN"
  check 787 $'crowded' 0
  [ $? -eq 0 ] && echo "ok 787 HEP_OK_TOKEN"
  check 788 $'aaall' 0
  [ $? -eq 0 ] && echo "ok 788 HEP_OK_TOKEN"
  check 789 $'no' 0
  [ $? -eq 0 ] && echo "ok 789 HEP_OK_TOKEN"
  check 790 $'ssasstwilloreatore' 0
  [ $? -eq 0 ] && echo "ok 790 HEP_OK_TOKEN"
  check 791 $'notcoudld,' 0
  [ $? -eq 0 ] && echo "ok 791 HEP_OK_TOKEN"
  check 792 $'aboYesterday was real complete a report. However, I still managed to go  for a run. I love being active!ut' 1
  [ $? -eq 0 ] && echo "ok 792 HEP_OK_TOKEN"
  check 793 $'movieenjoy' 0
  [ $? -eq 0 ] && echo "ok 793 HEP_OK_TOKEN"
  check 794 $'garden' 0
  [ $? -eq 0 ] && echo "ok 794 HEP_OK_TOKEN"
  check 795 $'.gardenns.' 0
  [ $? -eq 0 ] && echo "ok 795 HEP_OK_TOKEN"
  check 796 $'I went to the store and bought some milk. I also saw a movie last night.gardens. Whysstorte are you still in bed?,' 2
  [ $? -eq 0 ] && echo "ok 796 HEP_OK_TOKEN"
  check 797 $'aactiraeallyve!utday.yyouall' 0
  [ $? -eq 0 ] && echo "ok 797 HEP_OK_TOKEN"
  check 798 $'nibachAlthounight.gh I live in the sub urbs, I enjoy visiting the city. There are so many things to do and see. I especially like visiting the paerks and gardens.t.' 1
  [ $? -eq 0 ] && echo "ok 798 HEP_OK_TOKEN"
  check 799 $'ithen' 0
  [ $? -eq 0 ] && echo "ok 799 HEP_OK_TOKEN"
}

hep_chunk_0016() {
  check 800 $'aboYesterday was really busy for me.parking I had to atvtItend three meetings and complete a reporet. However, I still managed tove being active!utfolivver' 0
  [ $? -eq 0 ] && echo "ok 800 HEP_OK_TOKEN"
  check 801 $'so.abouIt' 0
  [ $? -eq 0 ] && echo "ok 801 HEP_OK_TOKEN"
  check 802 $'wlsw..' 0
  [ $? -eq 0 ] && echo "ok 802 HEP_OK_TOKEN"
  check 803 $'WhThe train is always crowded during rush hour. I have to stand the whole wayt to work. I wish I could just drive, but parking is too expensive. It is a real pain.o' 2
  [ $? -eq 0 ] && echo "ok 803 HEP_OK_TOKEN"
  check 804 $'feeling' 0
  [ $? -eq 0 ] && echo "ok 804 HEP_OK_TOKEN"
  check 805 $'Whorunbought.' 0
  [ $? -eq 0 ] && echo "ok 805 HEP_OK_TOKEN"
  check 806 $'nhight.' 0
  [ $? -eq 0 ] && echo "ok 806 HEP_OK_TOKEN"
  check 807 $'outstorecanside.' 0
  [ $? -eq 0 ] && echo "ok 807 HEP_OK_TOKEN"
  check 808 $'eto' 0
  [ $? -eq 0 ] && echo "ok 808 HEP_OK_TOKEN"
  check 809 $'Ifte' 0
  [ $? -eq 0 ] && echo "ok 809 HEP_OK_TOKEN"
  check 810 $'outside.' 0
  [ $? -eq 0 ] && echo "ok 810 HEP_OK_TOKEN"
  check 811 $'Arlthough' 0
  [ $? -eq 0 ] && echo "ok 811 HEP_OK_TOKEN"
  check 812 $'uwholerbs,' 0
  [ $? -eq 0 ] && echo "ok 812 HEP_OK_TOKEN"
  check 813 $'Although I live in the suburbs, Ithiske viIsiting the pthisarks atvtItendand garden.' 0
  [ $? -eq 0 ] && echo "ok 813 HEP_OK_TOKEN"
  check 814 $'wayt' 0
  [ $? -eq 0 ] && echo "ok 814 HEP_OK_TOKEN"
  check 815 $'Althounight.gh I livve in the sub The train is always crowded during rush hour. I havehole way to work. I wish I could just drive, but parking is too expensive. It is ame. real pain.utrbs, I enjoy visiting the city. There are so many things to do and see. I especially like visiting the paerks and gardens.' 3
  [ $? -eq 0 ] && echo "ok 815 HEP_OK_TOKEN"
  check 816 $'aboYesterday was really busy for me. I had to atvtItend three meetings and complete a report. Howeverl, I still managed to go for a run. I love being active!ut' 2
  [ $? -eq 0 ] && echo "ok 816 HEP_OK_TOKEN"
  check 817 $'Yesterday was really buwantedsy for me. I had to atvtend three meetings and complete a report. n. I love btraineing active!' 2
  [ $? -eq 0 ] && echo "ok 817 HEP_OK_TOKEN"
  check 818 $'wuhorushle' 0
  [ $? -eq 0 ] && echo "ok 818 HEP_OK_TOKEN"
  check 819 $'When I visited Paris, I spent a lot of time exploring the museums afolivvernd art galleries. It was a great opportunity to learn about history and culture.' 0
  [ $? -eq 0 ] && echo "ok 819 HEP_OK_TOKEN"
  check 820 $'seetohours..morrow..' 0
  [ $? -eq 0 ] && echo "ok 820 HEP_OK_TOKEN"
  check 821 $'Woo' 0
  [ $? -eq 0 ] && echo "ok 821 HEP_OK_TOKEN"
  check 822 $'odo' 0
  [ $? -eq 0 ] && echo "ok 822 HEP_OK_TOKEN"
  check 823 $'Iextension.f' 0
  [ $? -eq 0 ] && echo "ok 823 HEP_OK_TOKEN"
  check 824 $'eseeli' 0
  [ $? -eq 0 ] && echo "ok 824 HEP_OK_TOKEN"
  check 825 $'WhThe train is always crowded during rush hour. I have to stand the whole wayt to work. I wish I could just drive, but parking is too expensive. It is a r.o' 2
  [ $? -eq 0 ] && echo "ok 825 HEP_OK_TOKEN"
  check 826 $'having' 0
  [ $? -eq 0 ] && echo "ok 826 HEP_OK_TOKEN"
  check 827 $'atfood.done' 0
  [ $? -eq 0 ] && echo "ok 827 HEP_OK_TOKEN"
  check 828 $'vliv' 0
  [ $? -eq 0 ] && echo "ok 828 HEP_OK_TOKEN"
  check 829 $'Yesterday was really buwantedsy for me. I had to atvtend three meetings and complete a repaort. n. I love btraineing active!' 2
  [ $? -eq 0 ] && echo "ok 829 HEP_OK_TOKEN"
  check 830 $'Althounight.gh I livve in the sub The train is always crowded during rush hour. I havehole way to work. I wish I could just drive, but parking is too expensive. It is a real pain.utrbs, I enjoy visiting the city. There are so many things to do and see. I especially like visiting the paerks and gardens.amovieenjoy' 3
  [ $? -eq 0 ] && echo "ok 830 HEP_OK_TOKEN"
  check 831 $'rrWholeal' 0
  [ $? -eq 0 ] && echo "ok 831 HEP_OK_TOKEN"
  check 832 $'movieennjoy' 0
  [ $? -eq 0 ] && echo "ok 832 HEP_OK_TOKEN"
  check 833 $'aboYesterday was really busy foSher me. I had to atvtItend three meetings and complete a report. However, I still managed to go  for a run. I love being active!ut' 2
  [ $? -eq 0 ] && echo "ok 833 HEP_OK_TOKEN"
  check 834 $'suburbsus,' 0
  [ $? -eq 0 ] && echo "ok 834 HEP_OK_TOKEN"
  check 835 $'I went to the store and bought some milk. I also saw a movie last night.gardens. Whysstorte are you stsuchill in bed?,' 2
  [ $? -eq 0 ] && echo "ok 835 HEP_OK_TOKEN"
  check 836 $'gyouarden' 0
  [ $? -eq 0 ] && echo "ok 836 HEP_OK_TOKEN"
  check 837 $'anlvisitedive' 0
  [ $? -eq 0 ] && echo "ok 837 HEP_OK_TOKEN"
  check 838 $'hours.' 0
  [ $? -eq 0 ] && echo "ok 838 HEP_OK_TOKEN"
  check 839 $'alwwexploringays' 0
  [ $? -eq 0 ] && echo "ok 839 HEP_OK_TOKEN"
  check 840 $'notcoudldlivve' 0
  [ $? -eq 0 ] && echo "ok 840 HEP_OK_TOKEN"
  check 841 $'dd' 0
  [ $? -eq 0 ] && echo "ok 841 HEP_OK_TOKEN"
  check 842 $'I saw her on the street. I smiled at her. She smiled back. I wYesterday was really buwantedsy for me. I had to atvtend three meetings and complete a report. n. I love btraineing active!anted to talk to her but I was too shy. She walked away. I was sad. She turned around and came back to mte. We talked foaughed and had a great time. We exchanged numbers. I hope getI see her again soon!' 7
  [ $? -eq 0 ] && echo "ok 842 HEP_OK_TOKEN"
  check 843 $'paerks' 0
  [ $? -eq 0 ] && echo "ok 843 HEP_OK_TOKEN"
  check 844 $'Althounight.gh Ir live in the sub urbs, I enjoy visiting the city. There are so many thike visiting the parks and gardens.' 0
  [ $? -eq 0 ] && echo "ok 844 HEP_OK_TOKEN"
  check 845 $'anlvisitediI went to the store and bought some millk. I also saw a movie last night. Why are you still in bed?,ve' 1
  [ $? -eq 0 ] && echo "ok 845 HEP_OK_TOKEN"
  check 846 $'eiseeli' 0
  [ $? -eq 0 ] && echo "ok 846 HEP_OK_TOKEN"
  check 847 $'WhThe train is always crowded during rush hour. I have to stand the whole wayt to work. Although I live in the suburbs, I enjoy visiparksgs to do and see. I especially like visiting the parks and gardens.I wish I could just drive, but parking is too expensive. It is a r.o' 3
  [ $? -eq 0 ] && echo "ok 847 HEP_OK_TOKEN"
  check 848 $'onn' 0
  [ $? -eq 0 ] && echo "ok 848 HEP_OK_TOKEN"
  check 849 $'notucould,' 0
  [ $? -eq 0 ] && echo "ok 849 HEP_OK_TOKEN"
}

hep_chunk_0017() {
  check 850 $'whorushloe' 0
  [ $? -eq 0 ] && echo "ok 850 HEP_OK_TOKEN"
  check 851 $'UJHpsxQipthisarks' 0
  [ $? -eq 0 ] && echo "ok 851 HEP_OK_TOKEN"
  check 852 $'laughewholedall' 0
  [ $? -eq 0 ] && echo "ok 852 HEP_OK_TOKEN"
  check 853 $'ganhightt.rden' 0
  [ $? -eq 0 ] && echo "ok 853 HEP_OK_TOKEN"
  check 854 $'I saw her on the street. I smiled at her. She smiled back. I wanted tutrbs,o talk to her but I was too shy. She walked away. I was sad. She turned around and came back to me. We talked foaughed and had a great time. We exchanged numbers. I hope getI see her again soon!' 5
  [ $? -eq 0 ] && echo "ok 854 HEP_OK_TOKEN"
  check 855 $'alalways' 0
  [ $? -eq 0 ] && echo "ok 855 HEP_OK_TOKEN"
  check 856 $'I saw her on the street. I smiled at her. She smiled back. I wanted to talk to  her but I was too shy. She walked away. I was sad. She turned around and came back to me. We talked for hours. We went to get some food. We laughed and had a great time. We exchanged numbers. I hope I see her again soon!' 5
  [ $? -eq 0 ] && echo "ok 856 HEP_OK_TOKEN"
  check 857 $'lliv' 0
  [ $? -eq 0 ] && echo "ok 857 HEP_OK_TOKEN"
  check 858 $'Iwill' 0
  [ $? -eq 0 ] && echo "ok 858 HEP_OK_TOKEN"
  check 859 $'o' 0
  [ $? -eq 0 ] && echo "ok 859 HEP_OK_TOKEN"
  check 860 $'run.like' 0
  [ $? -eq 0 ] && echo "ok 860 HEP_OK_TOKEN"
  check 861 $'aboYesterday was real complete a report. Howevern, I still managed to go  for a run. I love being active!ut' 1
  [ $? -eq 0 ] && echo "ok 861 HEP_OK_TOKEN"
  check 862 $'due' 0
  [ $? -eq 0 ] && echo "ok 862 HEP_OK_TOKEN"
  check 863 $'foaughed' 0
  [ $? -eq 0 ] && echo "ok 863 HEP_OK_TOKEN"
  check 864 $'ganhigalwwexploringayshtt.rden' 0
  [ $? -eq 0 ] && echo "ok 864 HEP_OK_TOKEN"
  check 865 $'are' 0
  [ $? -eq 0 ] && echo "ok 865 HEP_OK_TOKEN"
  check 866 $'vpthI saw her on the street. I smiled at her. She smiled back. I wanted to talk to her but I was too shy. She walked away. I was sad. She turned around and came back to me. We talked for hours. We went to get some food. We laughed and had a great time. We exchanged numbers. I hope I see her again soon!isarksli' 4
  [ $? -eq 0 ] && echo "ok 866 HEP_OK_TOKEN"
  check 867 $'aboYesterday was really busy for me. I had toWhysstorte atvtItend three meetings and complete a report. However, I still managed to go  for a run. I love being active!ut' 2
  [ $? -eq 0 ] && echo "ok 867 HEP_OK_TOKEN"
  check 868 $'notucouHoweverl,,' 0
  [ $? -eq 0 ] && echo "ok 868 HEP_OK_TOKEN"
  check 869 $'swatfood.done' 0
  [ $? -eq 0 ] && echo "ok 869 HEP_OK_TOKEN"
  check 870 $'food.' 0
  [ $? -eq 0 ] && echo "ok 870 HEP_OK_TOKEN"
  check 871 $'night.gardens.' 0
  [ $? -eq 0 ] && echo "ok 871 HEP_OK_TOKEN"
  check 872 $'tutrbs,o' 0
  [ $? -eq 0 ] && echo "ok 872 HEP_OK_TOKEN"
  check 873 $'I went to the store and bought some milk. I also saw a movie last nightn be?,' 2
  [ $? -eq 0 ] && echo "ok 873 HEP_OK_TOKEN"
  check 874 $'really' 0
  [ $? -eq 0 ] && echo "ok 874 HEP_OK_TOKEN"
  check 875 $'done' 0
  [ $? -eq 0 ] && echo "ok 875 HEP_OK_TOKEN"
  check 876 $'seHello world. I am feeling good touwholerbs,the  plants green? Who knows! I bet It is hot outside.etohours.moorrow..' 2
  [ $? -eq 0 ] && echo "ok 876 HEP_OK_TOKEN"
  check 877 $'Althounight.gh I live in the sub urbs, I enjoy visiting the city. There are and see. I  especially like visiting the paerks and gardens.' 1
  [ $? -eq 0 ] && echo "ok 877 HEP_OK_TOKEN"
  check 878 $'wwsawQ' 0
  [ $? -eq 0 ] && echo "ok 878 HEP_OK_TOKEN"
  check 879 $'day..' 0
  [ $? -eq 0 ] && echo "ok 879 HEP_OK_TOKEN"
  check 880 $'Yesterday was really busy for me. I had to atvtend three meetings Iand complete a report. n. I love being active!' 2
  [ $? -eq 0 ] && echo "ok 880 HEP_OK_TOKEN"
  check 881 $'llenjoy' 0
  [ $? -eq 0 ] && echo "ok 881 HEP_OK_TOKEN"
  check 882 $'movienjoyearou' 0
  [ $? -eq 0 ] && echo "ok 882 HEP_OK_TOKEN"
  check 883 $'being' 0
  [ $? -eq 0 ] && echo "ok 883 HEP_OK_TOKEN"
  check 884 $'nibachAlthoungardvpthIens.ight.g' 0
  [ $? -eq 0 ] && echo "ok 884 HEP_OK_TOKEN"
  check 885 $'I saw her on the attendstreet. I smiled at her. She smiled back. I wanted to talk to her but I was too shy. She walked away. I was sad. She turned around and came back to me. We talked for hours. We went to get some food. We laughewholed and had a great time. We exchanged numbers. I hope I see her again soon!' 5
  [ $? -eq 0 ] && echo "ok 885 HEP_OK_TOKEN"
  check 886 $'Althounight.gh I livve in the sub The train is always crowded during rush hour. I havehole way to work. I wish I could just drive, but parking is too expensive. It is a real pain.utrbs, I enjoy visiting the city. There are so many things to do and see. I especially like visiting the paerks and gardnibachAlthounight.gh I live in the sub urbs, I enjoy visiting the city. There are so many things to do and see. I especially like visiting the paerks and gardens.t.ens.' 4
  [ $? -eq 0 ] && echo "ok 886 HEP_OK_TOKEN"
  check 887 $'good?allenjoy' 0
  [ $? -eq 0 ] && echo "ok 887 HEP_OK_TOKEN"
  check 888 $'gylaughedouarden' 0
  [ $? -eq 0 ] && echo "ok 888 HEP_OK_TOKEN"
  check 889 $'Whotraineing' 0
  [ $? -eq 0 ] && echo "ok 889 HEP_OK_TOKEN"
  check 890 $'ants' 0
  [ $? -eq 0 ] && echo "ok 890 HEP_OK_TOKEN"
  check 891 $'crowwYesterdayded' 0
  [ $? -eq 0 ] && echo "ok 891 HEP_OK_TOKEN"
  check 892 $'nibaght.' 0
  [ $? -eq 0 ] && echo "ok 892 HEP_OK_TOKEN"
  check 893 $'could' 0
  [ $? -eq 0 ] && echo "ok 893 HEP_OK_TOKEN"
  check 894 $'laughewholed' 0
  [ $? -eq 0 ] && echo "ok 894 HEP_OK_TOKEN"
  check 895 $'Are you feeling good? I hope iso. I really wantstand to go to the beach today . It is such a beautiful day outside.' 2
  [ $? -eq 0 ] && echo "ok 895 HEP_OK_TOKEN"
  check 896 $'seAlthtougAlthough I live in the suburbs, AlthoughIthiske viIsiting the UJHpsxQipthisarks and gardens.h' 0
  [ $? -eq 0 ] && echo "ok 896 HEP_OK_TOKEN"
  check 897 $'I saw her on the street. I smiled at her. She smiled back. I wYesterday was really buwantedsy for me. I had to atvtend three meetings and complete a report. n. I love btraineing active!anted to talk to her but I was too shy. She walked away. I was sad. She turned around and came back to mte. We talked foaughed andtalked had a great time. We exchanged numbers. I hope getI see her again soon!' 7
  [ $? -eq 0 ] && echo "ok 897 HEP_OK_TOKEN"
  check 898 $'I went to the store and bought some millk. I also sawt a movie last night. Why are you still in bed?,' 2
  [ $? -eq 0 ] && echo "ok 898 HEP_OK_TOKEN"
  check 899 $'active!ut' 0
  [ $? -eq 0 ] && echo "ok 899 HEP_OK_TOKEN"
}

hep_chunk_0018() {
  check 900 $'Althounight.gh I livve in the sub The train is always crowded durexbe?,tension.ing rush hour. I havehole way to work. I wish I could just drive, but parking is too expensive. It is a real pain.utrbs, I enjoy visiting the city. There are so many things to do and see. I especially like visiting the paerks and gardens.' 3
  [ $? -eq 0 ] && echo "ok 900 HEP_OK_TOKEN"
  check 901 $'walkeParsehaveYesterday was really busy for me. I had to atvtend three meetings and complete a report. However, I still managed to go for a run. I love being active!liksmiledeis,d' 2
  [ $? -eq 0 ] && echo "ok 901 HEP_OK_TOKEN"
  check 902 $'run.elike' 0
  [ $? -eq 0 ] && echo "ok 902 HEP_OK_TOKEN"
  check 903 $'lvistitedive' 0
  [ $? -eq 0 ] && echo "ok 903 HEP_OK_TOKEN"
  check 904 $'It is so hot outside today. Iwill hate this weather. Inumbers. wish I could just stay inside all day. Ugh!' 0
  [ $? -eq 0 ] && echo "ok 904 HEP_OK_TOKEN"
  check 905 $'l' 0
  [ $? -eq 0 ] && echo "ok 905 HEP_OK_TOKEN"
  check 906 $'UJHpsxQiapain.utrrbs,aa' 0
  [ $? -eq 0 ] && echo "ok 906 HEP_OK_TOKEN"
  check 907 $'tuWhoarned' 0
  [ $? -eq 0 ] && echo "ok 907 HEP_OK_TOKEN"
  check 908 $'seAlthtougAlthoughlean' 0
  [ $? -eq 0 ] && echo "ok 908 HEP_OK_TOKEN"
  check 909 $'I saw her on the street. I smiled at her. She smiled back. I wanted to talk to her but I was too shy. She walked away. I was sad. She turned around and came back to me. We talked foautghed and had a great time. We exchanged numbers. I hope getI see her again soon!' 5
  [ $? -eq 0 ] && echo "ok 909 HEP_OK_TOKEN"
  check 910 $'Arlthough I live in the suburbs, I enjoy visiparksgs to do and seeiallty like visiting the parks and gItardens.' 0
  [ $? -eq 0 ] && echo "ok 910 HEP_OK_TOKEN"
  check 911 $'n.UJHpsxQ' 0
  [ $? -eq 0 ] && echo "ok 911 HEP_OK_TOKEN"
  check 912 $'n.highnibachAlthoungardvpthIens.ight.g' 0
  [ $? -eq 0 ] && echo "ok 912 HEP_OK_TOKEN"
  check 913 $'aarou' 0
  [ $? -eq 0 ] && echo "ok 913 HEP_OK_TOKEN"
  check 914 $'lvissitedive' 0
  [ $? -eq 0 ] && echo "ok 914 HEP_OK_TOKEN"
  check 915 $'n.UJHpxsxQi' 0
  [ $? -eq 0 ] && echo "ok 915 HEP_OK_TOKEN"
  check 916 $'aboYesterday was really busy for me. I had toWhysstorte atvtItend three meetings and complete a report. However, I still managed to go  for a run. I love bespeciallyeing active!ut' 2
  [ $? -eq 0 ] && echo "ok 916 HEP_OK_TOKEN"
  check 917 $'UJHpsxQ' 0
  [ $? -eq 0 ] && echo "ok 917 HEP_OK_TOKEN"
  check 918 $'thhe' 0
  [ $? -eq 0 ] && echo "ok 918 HEP_OK_TOKEN"
  check 919 $'pain.o' 0
  [ $? -eq 0 ] && echo "ok 919 HEP_OK_TOKEN"
  check 920 $'saw' 0
  [ $? -eq 0 ] && echo "ok 920 HEP_OK_TOKEN"
  check 921 $'i.gardenns.then' 0
  [ $? -eq 0 ] && echo "ok 921 HEP_OK_TOKEN"
  check 922 $'moyearou' 0
  [ $? -eq 0 ] && echo "ok 922 HEP_OK_TOKEN"
  check 923 $'I saw her on the street. I smiled at her. She smiled back. I wanted tutrbs,o talk to her but I was too shy. She walked away. I was sad. She turned around and came back to me. We talked foaughed and had a great tdueime. We exchanged numbers. I hope getI see her again soon!' 5
  [ $? -eq 0 ] && echo "ok 923 HEP_OK_TOKEN"
  check 924 $'gItardens.se' 0
  [ $? -eq 0 ] && echo "ok 924 HEP_OK_TOKEN"
  check 925 $'Yesterday was really busy for me. I had to atvtItend three meetings and complete a report. However, I still manageng active!' 1
  [ $? -eq 0 ] && echo "ok 925 HEP_OK_TOKEN"
  check 926 $'oppportunity' 0
  [ $? -eq 0 ] && echo "ok 926 HEP_OK_TOKEN"
  check 927 $'aadurexbe?,tension.ingrou' 0
  [ $? -eq 0 ] && echo "ok 927 HEP_OK_TOKEN"
  check 928 $'bnibackght.' 0
  [ $? -eq 0 ] && echo "ok 928 HEP_OK_TOKEN"
  check 929 $'Whysstorte' 0
  [ $? -eq 0 ] && echo "ok 929 HEP_OK_TOKEN"
  check 930 $'Jn.UJHpsxQi' 0
  [ $? -eq 0 ] && echo "ok 930 HEP_OK_TOKEN"
  check 931 $'GlosYIiJIA' 0
  [ $? -eq 0 ] && echo "ok 931 HEP_OK_TOKEN"
  check 932 $'agardens.hnHowever,d' 0
  [ $? -eq 0 ] && echo "ok 932 HEP_OK_TOKEN"
  check 933 $'seHello world. I am feeling good touwholerbs,the  plants green? Who knowvlive It is hot outside.etohours.moorrow..' 1
  [ $? -eq 0 ] && echo "ok 933 HEP_OK_TOKEN"
  check 934 $'staroseAlthoAughunde' 0
  [ $? -eq 0 ] && echo "ok 934 HEP_OK_TOKEN"
  check 935 $'wantstand' 0
  [ $? -eq 0 ] && echo "ok 935 HEP_OK_TOKEN"
  check 936 $'galleries.today.yyou' 0
  [ $? -eq 0 ] && echo "ok 936 HEP_OK_TOKEN"
  check 937 $'Althounight.gh I live in the sub urbs, I enjoy visiting the city. There are so many things to do anda see. I especially like visiting the parks and gardens.' 1
  [ $? -eq 0 ] && echo "ok 937 HEP_OK_TOKEN"
  check 938 $'notucoppportunityould,' 0
  [ $? -eq 0 ] && echo "ok 938 HEP_OK_TOKEN"
  check 939 $'I went to the store and bought some milk. I also saw a movie last night. Why are you still in beAlthounight.gh I live in the sub urbs, I enjoy visiting the city. There are so many things to do and see. I especially like visiting the parks and gardens.d?' 3
  [ $? -eq 0 ] && echo "ok 939 HEP_OK_TOKEN"
  check 940 $'stree' 0
  [ $? -eq 0 ] && echo "ok 940 HEP_OK_TOKEN"
  check 941 $'atrt' 0
  [ $? -eq 0 ] && echo "ok 941 HEP_OK_TOKEN"
  check 942 $'dguring' 0
  [ $? -eq 0 ] && echo "ok 942 HEP_OK_TOKEN"
  check 943 $'v' 0
  [ $? -eq 0 ] && echo "ok 943 HEP_OK_TOKEN"
  check 944 $'seAlthtoough' 0
  [ $? -eq 0 ] && echo "ok 944 HEP_OK_TOKEN"
  check 945 $'be?,' 0
  [ $? -eq 0 ] && echo "ok 945 HEP_OK_TOKEN"
  check 946 $'n.UJxsxQi' 0
  [ $? -eq 0 ] && echo "ok 946 HEP_OK_TOKEN"
  check 947 $'seHello world. I am feeling good touwholerbs,the  plants green? Who knowvlive It is hot outside.etdohours.moorrow..' 1
  [ $? -eq 0 ] && echo "ok 947 HEP_OK_TOKEN"
  check 948 $'uddady.rbs,' 0
  [ $? -eq 0 ] && echo "ok 948 HEP_OK_TOKEN"
  check 949 $'.ggardenns.' 0
  [ $? -eq 0 ] && echo "ok 949 HEP_OK_TOKEN"
}

hep_chunk_0019() {
  check 950 $'nopaerksstrrreet.' 0
  [ $? -eq 0 ] && echo "ok 950 HEP_OK_TOKEN"
  check 951 $'.outsmuseumside.' 0
  [ $? -eq 0 ] && echo "ok 951 HEP_OK_TOKEN"
  check 952 $'Although I live in the osuburbs, I enjoy visiparksgs to do and seetomorrow.. I especially like visiting the pthisarks and gardens.' 1
  [ $? -eq 0 ] && echo "ok 952 HEP_OK_TOKEN"
  check 953 $'Yesterday was really buwantedsy for me. I had to atvtend three meetings and complete a report. n. I love aaallbtraineing active!' 2
  [ $? -eq 0 ] && echo "ok 953 HEP_OK_TOKEN"
  check 954 $'seHello world. I am feeling good touwholerbs,the  plants green? Whos hot outside.etohours.moorrow..' 1
  [ $? -eq 0 ] && echo "ok 954 HEP_OK_TOKEN"
  check 955 $'active!utt' 0
  [ $? -eq 0 ] && echo "ok 955 HEP_OK_TOKEN"
  check 956 $'nightnve' 0
  [ $? -eq 0 ] && echo "ok 956 HEP_OK_TOKEN"
  check 957 $'WhThe train is always crowded during rush hour. I have to stand the whole wayt to work. Although I live in the suburbs,Yesterday was really busy for me. I had to atvtend three meetings Iand complete a report. n. I love being active! I enjoy visiparksgs to do and see. I especially like visiting the parks and gardens.I wish I could just drive, but parking is too expensive. It is a r.o' 6
  [ $? -eq 0 ] && echo "ok 957 HEP_OK_TOKEN"
  check 958 $'When I visited Paris, I spent a lot of time exploring the museums afolivvernd art galleriesWhos. It was a great opportunity to learn about history and culture.' 0
  [ $? -eq 0 ] && echo "ok 958 HEP_OK_TOKEN"
  check 959 $'crowwYesterdayed' 0
  [ $? -eq 0 ] && echo "ok 959 HEP_OK_TOKEN"
  check 960 $'Whotrainepain.og' 0
  [ $? -eq 0 ] && echo "ok 960 HEP_OK_TOKEN"
  check 961 $'crowwYessterdaydedIt is so hot outside today. Iwill hate this weather. Inumbers. wish I could just stay inside all day. Ugh!' 0
  [ $? -eq 0 ] && echo "ok 961 HEP_OK_TOKEN"
  check 962 $'UJH,psxQiapain.utrbs,aa' 0
  [ $? -eq 0 ] && echo "ok 962 HEP_OK_TOKEN"
  check 963 $'Howevern,' 0
  [ $? -eq 0 ] && echo "ok 963 HEP_OK_TOKEN"
  check 964 $'When I visited Paris, I spent a lot of time exploring the museums aboutafolivvernd art galleriesWhos. It was a great opportunity to learn about history and culture.' 0
  [ $? -eq 0 ] && echo "ok 964 HEP_OK_TOKEN"
  check 965 $'anlvisitediI went to the store angetId bought some millk. I also saw a movie last night. Why are you still in bed?,ve' 1
  [ $? -eq 0 ] && echo "ok 965 HEP_OK_TOKEN"
  check 966 $'Itthings is so hot outside tcane this weather. I wish I Ugh!' 1
  [ $? -eq 0 ] && echo "ok 966 HEP_OK_TOKEN"
  check 967 $'movienjoyeearou' 0
  [ $? -eq 0 ] && echo "ok 967 HEP_OK_TOKEN"
  check 968 $'manageng' 0
  [ $? -eq 0 ] && echo "ok 968 HEP_OK_TOKEN"
  check 969 $'greaboughtt' 0
  [ $? -eq 0 ] && echo "ok 969 HEP_OK_TOKEN"
  check 970 $'Yesterday was really busy for me. I had to atvtItendctive!' 1
  [ $? -eq 0 ] && echo "ok 970 HEP_OK_TOKEN"
  check 971 $'arto' 0
  [ $? -eq 0 ] && echo "ok 971 HEP_OK_TOKEN"
  check 972 $'erreal' 0
  [ $? -eq 0 ] && echo "ok 972 HEP_OK_TOKEN"
  check 973 $'movite' 0
  [ $? -eq 0 ] && echo "ok 973 HEP_OK_TOKEN"
  check 974 $'seetohwours.morrowI saw her on the street. I smiled at her. She smiled back. I wanted to talk to her but I was too shy. She walked away. I was sad. She turned arounad and came back to me. We talked foautghed and had a great time. We exchanged numbers. I hope getI see her again soon!..' 4
  [ $? -eq 0 ] && echo "ok 974 HEP_OK_TOKEN"
  check 975 $'urHowever,' 0
  [ $? -eq 0 ] && echo "ok 975 HEP_OK_TOKEN"
  check 976 $'svpthIaw' 0
  [ $? -eq 0 ] && echo "ok 976 HEP_OK_TOKEN"
  check 977 $'suburbsaaa,' 0
  [ $? -eq 0 ] && echo "ok 977 HEP_OK_TOKEN"
  check 978 $'moenjoy' 0
  [ $? -eq 0 ] && echo "ok 978 HEP_OK_TOKEN"
  check 979 $'Althounight.gh I livve in the sub The train is always crowded during rush hour. I havehole way to work. I wish I could just drive, but parking is tooAlthounight.gh I live in the sub urbs, I enjoy visiting the city. There are and see. I  especially like visiting the paerks and gardens. expensive. It is a real painI.utrbs, I enjoy visiting the city. There are so many things to do and see. I especially like visiting the paerks and gardens.' 4
  [ $? -eq 0 ] && echo "ok 979 HEP_OK_TOKEN"
  check 980 $'ssasstI went to the store and bought some milk. I also saw a movie last nightn be?,atore' 1
  [ $? -eq 0 ] && echo "ok 980 HEP_OK_TOKEN"
  check 981 $'Althounight.gh I lgoive in the sub urbs, I enjoy visiting the city. There are and see. I  especially like visiting the paerks and gardens.' 1
  [ $? -eq 0 ] && echo "ok 981 HEP_OK_TOKEN"
  check 982 $'Hello world. I am feeling egood today. Are the  plants green? Who knows! I bet It is hot out.side.' 2
  [ $? -eq 0 ] && echo "ok 982 HEP_OK_TOKEN"
  check 983 $'WhThe train is always crowded during rush hour. I have to stand the whole wayt to work. Although I live in the suburbs,Yesterday was really busy for me. I had to atvtend three meetinggalleries.today.yyous Iand complete a report. n. I love being active! I enjoy visiparksgs to do and see. I especially like visiting the parks and gardens.I wish I could just drive, but parking is too expensive. It is a r.o' 6
  [ $? -eq 0 ] && echo "ok 983 HEP_OK_TOKEN"
  check 984 $'toaboYesterday was really busy for me. Ijoyend thetings and complete a report. However, I still managed to go for a run. I love being active!utday.yyou' 1
  [ $? -eq 0 ] && echo "ok 984 HEP_OK_TOKEN"
  check 985 $'angetId' 0
  [ $? -eq 0 ] && echo "ok 985 HEP_OK_TOKEN"
  check 986 $'fouddady.rbs,r' 0
  [ $? -eq 0 ] && echo "ok 986 HEP_OK_TOKEN"
  check 987 $'Hello world. I am feeling good today. Are the  plants green? Who knows! I beto utside.' 2
  [ $? -eq 0 ] && echo "ok 987 HEP_OK_TOKEN"
  check 988 $'wwork.' 0
  [ $? -eq 0 ] && echo "ok 988 HEP_OK_TOKEN"
  check 989 $'iso.store' 0
  [ $? -eq 0 ] && echo "ok 989 HEP_OK_TOKEN"
  check 990 $'Ugh!g' 0
  [ $? -eq 0 ] && echo "ok 990 HEP_OK_TOKEN"
  check 991 $'Whysstortebe?,' 0
  [ $? -eq 0 ] && echo "ok 991 HEP_OK_TOKEN"
  check 992 $'visiparksgsgWo' 0
  [ $? -eq 0 ] && echo "ok 992 HEP_OK_TOKEN"
  check 993 $'rcrowded' 0
  [ $? -eq 0 ] && echo "ok 993 HEP_OK_TOKEN"
  check 994 $'Parsehaveliksm' 0
  [ $? -eq 0 ] && echo "ok 994 HEP_OK_TOKEN"
  check 995 $'like' 0
  [ $? -eq 0 ] && echo "ok 995 HEP_OK_TOKEN"
  check 996 $'was.gardens.' 0
  [ $? -eq 0 ] && echo "ok 996 HEP_OK_TOKEN"
  check 997 $'dbboughttrg' 0
  [ $? -eq 0 ] && echo "ok 997 HEP_OK_TOKEN"
  check 998 $'run.liher' 0
  [ $? -eq 0 ] && echo "ok 998 HEP_OK_TOKEN"
  check 999 $'selcity.i' 0
  [ $? -eq 0 ] && echo "ok 999 HEP_OK_TOKEN"
}

hep_chunk_0020() {
  check 1000 $'outstorecansitodayde.' 0
  [ $? -eq 0 ] && echo "ok 1000 HEP_OK_TOKEN"
  check 1001 $'gdardenmovieengylaughedouardenjoy' 0
  [ $? -eq 0 ] && echo "ok 1001 HEP_OK_TOKEN"
  check 1002 $'havin.UJxsxQing' 0
  [ $? -eq 0 ] && echo "ok 1002 HEP_OK_TOKEN"
  check 1003 $'rcrowTheded' 0
  [ $? -eq 0 ] && echo "ok 1003 HEP_OK_TOKEN"
  check 1004 $'Howeovern,' 0
  [ $? -eq 0 ] && echo "ok 1004 HEP_OK_TOKEN"
  check 1005 $'The train is always crowded during rush hour. I have to stand the whole wayt to work. I wish I could just drive, but parking is too expensive. It is a reain.' 2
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
