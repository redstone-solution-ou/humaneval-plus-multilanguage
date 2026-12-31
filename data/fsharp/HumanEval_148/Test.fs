module Test

open System
open Solution

let check (c: int) (planet1: string) (planet2: string) (expected: string list) : unit =
    let result = bf planet1 planet2
    if result <> expected then
        failwithf "case %d: bf %A %A returned %A, expected %A" c planet1 planet2 result expected

let chunk0000 () =
    check 0 "Jupiter" "Neptune" ["Saturn"; "Uranus"]
    printfn "ok 0 HEP_OK_TOKEN"
    check 1 "Earth" "Mercury" ["Venus"]
    printfn "ok 1 HEP_OK_TOKEN"
    check 2 "Mercury" "Uranus" ["Venus"; "Earth"; "Mars"; "Jupiter"; "Saturn"]
    printfn "ok 2 HEP_OK_TOKEN"
    check 3 "Neptune" "Venus" ["Earth"; "Mars"; "Jupiter"; "Saturn"; "Uranus"]
    printfn "ok 3 HEP_OK_TOKEN"
    check 4 "Earth" "Earth" []
    printfn "ok 4 HEP_OK_TOKEN"
    check 5 "Mars" "Earth" []
    printfn "ok 5 HEP_OK_TOKEN"
    check 6 "Jupiter" "Makemake" []
    printfn "ok 6 HEP_OK_TOKEN"
    check 7 "Neptune" "Mercury" ["Venus"; "Earth"; "Mars"; "Jupiter"; "Saturn"; "Uranus"]
    printfn "ok 7 HEP_OK_TOKEN"
    check 8 "Jupiter" "Mars" []
    printfn "ok 8 HEP_OK_TOKEN"
    check 9 "Mercury" "Saturn" ["Venus"; "Earth"; "Mars"; "Jupiter"]
    printfn "ok 9 HEP_OK_TOKEN"
    check 10 "Pluto" "Mars" []
    printfn "ok 10 HEP_OK_TOKEN"
    check 11 "Mercury" "Venus" []
    printfn "ok 11 HEP_OK_TOKEN"
    check 12 "Neptune" "Saturn" ["Uranus"]
    printfn "ok 12 HEP_OK_TOKEN"
    check 13 "Earth" "Neptune" ["Mars"; "Jupiter"; "Saturn"; "Uranus"]
    printfn "ok 13 HEP_OK_TOKEN"
    check 14 "Uranus" "Jupiter" ["Saturn"]
    printfn "ok 14 HEP_OK_TOKEN"
    check 15 "Mercury" "Neptune" ["Venus"; "Earth"; "Mars"; "Jupiter"; "Saturn"; "Uranus"]
    printfn "ok 15 HEP_OK_TOKEN"
    check 16 "Venus" "Mars" ["Earth"]
    printfn "ok 16 HEP_OK_TOKEN"
    check 17 "NeptunMarse" "MeurJupitery" []
    printfn "ok 17 HEP_OK_TOKEN"
    check 18 "MercuNeptunMarsery" "Neptune" []
    printfn "ok 18 HEP_OK_TOKEN"
    check 19 "Mercury" "Mercury" []
    printfn "ok 19 HEP_OK_TOKEN"
    check 20 "MercuNeptunMarsery" "Mars" []
    printfn "ok 20 HEP_OK_TOKEN"
    check 21 "" "NeptuMarsn" []
    printfn "ok 21 HEP_OK_TOKEN"
    check 22 "Pluto" "Earth" []
    printfn "ok 22 HEP_OK_TOKEN"
    check 23 "rn" "Sturn" []
    printfn "ok 23 HEP_OK_TOKEN"
    check 24 "ury" "Mercrury" []
    printfn "ok 24 HEP_OK_TOKEN"
    check 25 "Mar" "Mar" []
    printfn "ok 25 HEP_OK_TOKEN"
    check 26 "Earth" "MerVenuscury" []
    printfn "ok 26 HEP_OK_TOKEN"
    check 27 "rnth" "Earath" []
    printfn "ok 27 HEP_OK_TOKEN"
    check 28 "Pluto" "Earath" []
    printfn "ok 28 HEP_OK_TOKEN"
    check 29 "" "NepntuMarsn" []
    printfn "ok 29 HEP_OK_TOKEN"
    check 30 "Pluto" "UranusEarth" []
    printfn "ok 30 HEP_OK_TOKEN"
    check 31 "Pluto" "Pluto" []
    printfn "ok 31 HEP_OK_TOKEN"
    check 32 "Sturn" "Sturn" []
    printfn "ok 32 HEP_OK_TOKEN"
    check 33 "UranusEarth" "Pluto" []
    printfn "ok 33 HEP_OK_TOKEN"
    check 34 "UranusEarth" "Mars" []
    printfn "ok 34 HEP_OK_TOKEN"
    check 35 "xrON" "Mars" []
    printfn "ok 35 HEP_OK_TOKEN"
    check 36 "Puluto" "Pluto" []
    printfn "ok 36 HEP_OK_TOKEN"
    check 37 "NeptunePluto" "UrntVenushranusEarth" []
    printfn "ok 37 HEP_OK_TOKEN"
    check 38 "rnth" "MeurJupitery" []
    printfn "ok 38 HEP_OK_TOKEN"
    check 39 "Mars" "s" []
    printfn "ok 39 HEP_OK_TOKEN"
    check 40 "tJupiter" "Mars" []
    printfn "ok 40 HEP_OK_TOKEN"
    check 41 "rnth" "rntPlutoh" []
    printfn "ok 41 HEP_OK_TOKEN"
    check 42 "rnthh" "UrntVenushraMercurynusEarth" []
    printfn "ok 42 HEP_OK_TOKEN"
    check 43 "Plo" "Pluto" []
    printfn "ok 43 HEP_OK_TOKEN"
    check 44 "Puluto" "Earath" []
    printfn "ok 44 HEP_OK_TOKEN"
    check 45 "Venus" "MaNepntuMarsnrs" []
    printfn "ok 45 HEP_OK_TOKEN"
    check 46 "Plsuto" "Pluto" []
    printfn "ok 46 HEP_OK_TOKEN"
    check 47 "Venus" "UranusEarth" []
    printfn "ok 47 HEP_OK_TOKEN"
    check 48 "Saturn" "Saturn" []
    printfn "ok 48 HEP_OK_TOKEN"
    check 49 "uSturnPuluto" "rntPlutohuSturn" []
    printfn "ok 49 HEP_OK_TOKEN"
    ()

let chunk0001 () =
    check 50 "sMaNepntuMarsnrs" "s" []
    printfn "ok 50 HEP_OK_TOKEN"
    check 51 "Neptune" "Neptune" []
    printfn "ok 51 HEP_OK_TOKEN"
    check 52 "Mercrury" "MarstJupiter" []
    printfn "ok 52 HEP_OK_TOKEN"
    check 53 "Sturn" "MarstJupiterSturn" []
    printfn "ok 53 HEP_OK_TOKEN"
    check 54 "" "NepntueMarsn" []
    printfn "ok 54 HEP_OK_TOKEN"
    check 55 "aMars" "s" []
    printfn "ok 55 HEP_OK_TOKEN"
    check 56 "NeptunMarse" "s" []
    printfn "ok 56 HEP_OK_TOKEN"
    check 57 "Earath" "Puluto" []
    printfn "ok 57 HEP_OK_TOKEN"
    check 58 "NepPlutontueMarsn" "NepntueMarsn" []
    printfn "ok 58 HEP_OK_TOKEN"
    check 59 "NeptunMarse" "NepntuMarsn" []
    printfn "ok 59 HEP_OK_TOKEN"
    check 60 "ss" "s" []
    printfn "ok 60 HEP_OK_TOKEN"
    check 61 "MarMr" "Mar" []
    printfn "ok 61 HEP_OK_TOKEN"
    check 62 "PuluMercruryo" "Earath" []
    printfn "ok 62 HEP_OK_TOKEN"
    check 63 "NepntueMarsn" "NepntueMarsn" []
    printfn "ok 63 HEP_OK_TOKEN"
    check 64 "Pluto" "Plutuo" []
    printfn "ok 64 HEP_OK_TOKEN"
    check 65 "NepPlutontueMarsn" "NepPlutontueMarsn" []
    printfn "ok 65 HEP_OK_TOKEN"
    check 66 "Neptuneuto" "NeptunePluto" []
    printfn "ok 66 HEP_OK_TOKEN"
    check 67 "Pluto" "PMars" []
    printfn "ok 67 HEP_OK_TOKEN"
    check 68 "Pluto" "PMPPNepntuMarsnars" []
    printfn "ok 68 HEP_OK_TOKEN"
    check 69 "MPlutuoercury" "Mercury" []
    printfn "ok 69 HEP_OK_TOKEN"
    check 70 "JupUranuser" "Mars" []
    printfn "ok 70 HEP_OK_TOKEN"
    check 71 "EartMeurJupiteryh" "Mercury" []
    printfn "ok 71 HEP_OK_TOKEN"
    check 72 "Pluto" "tEarth" []
    printfn "ok 72 HEP_OK_TOKEN"
    check 73 "Sturn" "MarstJupiterSturnxrON" []
    printfn "ok 73 HEP_OK_TOKEN"
    check 74 "lPluto" "lPluto" []
    printfn "ok 74 HEP_OK_TOKEN"
    check 75 "MPlutuoercury" "MPlutuoPulutoury" []
    printfn "ok 75 HEP_OK_TOKEN"
    check 76 "Pululto" "Pululto" []
    printfn "ok 76 HEP_OK_TOKEN"
    check 77 "tJupiter" "PlsutoMars" []
    printfn "ok 77 HEP_OK_TOKEN"
    check 78 "Earth" "NeptuPulultone" []
    printfn "ok 78 HEP_OK_TOKEN"
    check 79 "tJupiterMercurPMPPNepntuMarsnars" "tJupiterMercury" []
    printfn "ok 79 HEP_OK_TOKEN"
    check 80 "UrntVenushraMercurynusEarth" "UrntVenushraMercurynusEarth" []
    printfn "ok 80 HEP_OK_TOKEN"
    check 81 "" "EarthPuluMercruryo" []
    printfn "ok 81 HEP_OK_TOKEN"
    check 82 "PlutoaMars" "Pluto" []
    printfn "ok 82 HEP_OK_TOKEN"
    check 83 "rntPlutohuSturn" "uSturnPuluto" []
    printfn "ok 83 HEP_OK_TOKEN"
    check 84 "JupUranuser" "ars" []
    printfn "ok 84 HEP_OK_TOKEN"
    check 85 "aMarMMarMrr" "aMar" []
    printfn "ok 85 HEP_OK_TOKEN"
    check 86 "Pluto" "MarMr" []
    printfn "ok 86 HEP_OK_TOKEN"
    check 87 "Mar" "Neptune" []
    printfn "ok 87 HEP_OK_TOKEN"
    check 88 "PxrONlutto" "tEarth" []
    printfn "ok 88 HEP_OK_TOKEN"
    check 89 "urMarstJupiterSturnxrONy" "Mercrury" []
    printfn "ok 89 HEP_OK_TOKEN"
    check 90 "Earrth" "MerVVenusenuscuruy" []
    printfn "ok 90 HEP_OK_TOKEN"
    check 91 "cMerc" "cMerc" []
    printfn "ok 91 HEP_OK_TOKEN"
    check 92 "rn" "SaturnStur" []
    printfn "ok 92 HEP_OK_TOKEN"
    check 93 "Mercruy" "MarsteJupiter" []
    printfn "ok 93 HEP_OK_TOKEN"
    check 94 "Mrnercury" "Mrnercury" []
    printfn "ok 94 HEP_OK_TOKEN"
    check 95 "MarsteJuer" "MarsteJupite" []
    printfn "ok 95 HEP_OK_TOKEN"
    check 96 "Earth" "NeptuPulultonne" []
    printfn "ok 96 HEP_OK_TOKEN"
    check 97 "Earth" "Sturn" []
    printfn "ok 97 HEP_OK_TOKEN"
    check 98 "Earth" "Mercy" []
    printfn "ok 98 HEP_OK_TOKEN"
    check 99 "MeruVVenusnuscuruy" "MeruVVen" []
    printfn "ok 99 HEP_OK_TOKEN"
    ()

let chunk0002 () =
    check 100 "Mars" "Neptune" ["Jupiter"; "Saturn"; "Uranus"]
    printfn "ok 100 HEP_OK_TOKEN"
    check 101 "Saturn" "Mercury" ["Venus"; "Earth"; "Mars"; "Jupiter"]
    printfn "ok 101 HEP_OK_TOKEN"
    check 102 "Jupiter" "Venus" ["Earth"; "Mars"]
    printfn "ok 102 HEP_OK_TOKEN"
    check 103 "Jupiter" "Jupiter" []
    printfn "ok 103 HEP_OK_TOKEN"
    check 104 "Jupi" "Jupiter" []
    printfn "ok 104 HEP_OK_TOKEN"
    check 105 "Meurcury" "Jupiter" []
    printfn "ok 105 HEP_OK_TOKEN"
    check 106 "PUranuslMeurcuryuto" "PUranusluto" []
    printfn "ok 106 HEP_OK_TOKEN"
    check 107 "Jupiter" "Veneus" []
    printfn "ok 107 HEP_OK_TOKEN"
    check 108 "Jupi" "Jiter" []
    printfn "ok 108 HEP_OK_TOKEN"
    check 109 "Pluto" "uto" []
    printfn "ok 109 HEP_OK_TOKEN"
    check 110 "EaMercuryh" "Pluto" []
    printfn "ok 110 HEP_OK_TOKEN"
    check 111 "PUranuslMeurcuryuto" "PUranuJiterury" []
    printfn "ok 111 HEP_OK_TOKEN"
    check 112 "uto" "JupitJupiterer" []
    printfn "ok 112 HEP_OK_TOKEN"
    check 113 "MeVenusrcury" "PUranusluto" []
    printfn "ok 113 HEP_OK_TOKEN"
    check 114 "Jupi" "J" []
    printfn "ok 114 HEP_OK_TOKEN"
    check 115 "MeVenusrcurNeptuney" "MeVenusrcurNeptuney" []
    printfn "ok 115 HEP_OK_TOKEN"
    check 116 "PUranuslMeurcuryuto" "PUranu" []
    printfn "ok 116 HEP_OK_TOKEN"
    check 117 "Jupi" "Uranus" []
    printfn "ok 117 HEP_OK_TOKEN"
    check 118 "MeVenusrcurNeptuney" "s" []
    printfn "ok 118 HEP_OK_TOKEN"
    check 119 "PUranusluto" "Mars" []
    printfn "ok 119 HEP_OK_TOKEN"
    check 120 "uto" "uto" []
    printfn "ok 120 HEP_OK_TOKEN"
    check 121 "Venues" "Venus" []
    printfn "ok 121 HEP_OK_TOKEN"
    check 122 "Merry" "Mercury" []
    printfn "ok 122 HEP_OK_TOKEN"
    check 123 "VeMeurcurynues" "Venus" []
    printfn "ok 123 HEP_OK_TOKEN"
    check 124 "JJupiterupiter" "Vensus" []
    printfn "ok 124 HEP_OK_TOKEN"
    check 125 "PUranu" "Jupi" []
    printfn "ok 125 HEP_OK_TOKEN"
    check 126 "Venus" "Venues" []
    printfn "ok 126 HEP_OK_TOKEN"
    check 127 "UrasnUus" "Jupiter" []
    printfn "ok 127 HEP_OK_TOKEN"
    check 128 "Venus" "MeVenusrcurNeptuneyMercury" []
    printfn "ok 128 HEP_OK_TOKEN"
    check 129 "UUranus" "Jiter" []
    printfn "ok 129 HEP_OK_TOKEN"
    check 130 "Mercury" "MMercury" []
    printfn "ok 130 HEP_OK_TOKEN"
    check 131 "VeMeurcurynues" "Plut" []
    printfn "ok 131 HEP_OK_TOKEN"
    check 132 "MMercur" "MMercur" []
    printfn "ok 132 HEP_OK_TOKEN"
    check 133 "Neptne" "Neptune" []
    printfn "ok 133 HEP_OK_TOKEN"
    check 134 "Venues" "MeurcuryVensus" []
    printfn "ok 134 HEP_OK_TOKEN"
    check 135 "Veneu" "Jiter" []
    printfn "ok 135 HEP_OK_TOKEN"
    check 136 "MeVenusrcury" "Vensus" []
    printfn "ok 136 HEP_OK_TOKEN"
    check 137 "Venus" "MeVenusrcury" []
    printfn "ok 137 HEP_OK_TOKEN"
    check 138 "uotoPlut" "utoPlut" []
    printfn "ok 138 HEP_OK_TOKEN"
    check 139 "JuVeMeurcurynuespi" "J" []
    printfn "ok 139 HEP_OK_TOKEN"
    check 140 "JuVeMeurcurynuespi" "MMercury" []
    printfn "ok 140 HEP_OK_TOKEN"
    check 141 "Mercury" "MrerMcury" []
    printfn "ok 141 HEP_OK_TOKEN"
    check 142 "Uranus" "Pluto" []
    printfn "ok 142 HEP_OK_TOKEN"
    check 143 "JupiutJupiterer" "JupiutJupiterer" []
    printfn "ok 143 HEP_OK_TOKEN"
    check 144 "Meuyrccury" "Meurcury" []
    printfn "ok 144 HEP_OK_TOKEN"
    check 145 "Mercury" "MJiterercury" []
    printfn "ok 145 HEP_OK_TOKEN"
    check 146 "JupitJupiterer" "Jupupiterer" []
    printfn "ok 146 HEP_OK_TOKEN"
    check 147 "s" "Jupi" []
    printfn "ok 147 HEP_OK_TOKEN"
    check 148 "Merry" "MeVenusrcurNeptuney" []
    printfn "ok 148 HEP_OK_TOKEN"
    check 149 "PlMeuyrccuryu" "Pluto" []
    printfn "ok 149 HEP_OK_TOKEN"
    ()

let chunk0003 () =
    check 150 "PUranuslMeurcurryuto" "PUranuJiterury" []
    printfn "ok 150 HEP_OK_TOKEN"
    check 151 "PlMeuyrcPUranucuryu" "uto" []
    printfn "ok 151 HEP_OK_TOKEN"
    check 152 "MMercury" "MMercury" []
    printfn "ok 152 HEP_OK_TOKEN"
    check 153 "MeVenusrcurNeptuney" "Pluto" []
    printfn "ok 153 HEP_OK_TOKEN"
    check 154 "MeVenusrcurNeptuneyMercury" "MeVenusrcurNeptuney" []
    printfn "ok 154 HEP_OK_TOKEN"
    check 155 "MeurcuryVensus" "MeurcuryVensus" []
    printfn "ok 155 HEP_OK_TOKEN"
    check 156 "Jiter" "Mercury" []
    printfn "ok 156 HEP_OK_TOKEN"
    check 157 "Plut" "J" []
    printfn "ok 157 HEP_OK_TOKEN"
    check 158 "Satuurn" "Saturn" []
    printfn "ok 158 HEP_OK_TOKEN"
    check 159 "MMercury" "JuVeMeurcurynuespi" []
    printfn "ok 159 HEP_OK_TOKEN"
    check 160 "MJSatuurniterercuryPUranuslMeurcuryuto" "MJSatuurniterercuryPUranuslMeurcuryuto" []
    printfn "ok 160 HEP_OK_TOKEN"
    check 161 "JupMercuryiutJupiterer" "JupiutJupiterer" []
    printfn "ok 161 HEP_OK_TOKEN"
    check 162 "s" "JupiMerry" []
    printfn "ok 162 HEP_OK_TOKEN"
    check 163 "JupiMerry" "JupiMerry" []
    printfn "ok 163 HEP_OK_TOKEN"
    check 164 "JMJSatuurniterercuryPUranuslMeurcuryuto" "Jupi" []
    printfn "ok 164 HEP_OK_TOKEN"
    check 165 "NpepteunVeneus" "J" []
    printfn "ok 165 HEP_OK_TOKEN"
    check 166 "MeVenusrcury" "PUranJMJSatuurniterercuryPUranuslMeurcuryrutousluto" []
    printfn "ok 166 HEP_OK_TOKEN"
    check 167 "uotoPlPut" "utoPlut" []
    printfn "ok 167 HEP_OK_TOKEN"
    check 168 "Jiter" "Jiter" []
    printfn "ok 168 HEP_OK_TOKEN"
    check 169 "ss" "J" []
    printfn "ok 169 HEP_OK_TOKEN"
    check 170 "Uranus" "Uranus" []
    printfn "ok 170 HEP_OK_TOKEN"
    check 171 "Veneu" "Veneu" []
    printfn "ok 171 HEP_OK_TOKEN"
    check 172 "PUranu" "MercuryJupi" []
    printfn "ok 172 HEP_OK_TOKEN"
    check 173 "utSatuurno" "utoo" []
    printfn "ok 173 HEP_OK_TOKEN"
    check 174 "Venues" "MeMMercMury" []
    printfn "ok 174 HEP_OK_TOKEN"
    check 175 "Veneu" "PUranusluto" []
    printfn "ok 175 HEP_OK_TOKEN"
    check 176 "Plut" "Pluto" []
    printfn "ok 176 HEP_OK_TOKEN"
    check 177 "Vensus" "MeVenusrcury" []
    printfn "ok 177 HEP_OK_TOKEN"
    check 178 "JMJSatuurniterercuryMeurcuryVensusPUranuslMeurcuryuto" "s" []
    printfn "ok 178 HEP_OK_TOKEN"
    check 179 "PUranusluto" "PtUranusluto" []
    printfn "ok 179 HEP_OK_TOKEN"
    check 180 "UUranus" "s" []
    printfn "ok 180 HEP_OK_TOKEN"
    check 181 "MeMMercMury" "VenuJupMercuryiutJupiterers" []
    printfn "ok 181 HEP_OK_TOKEN"
    check 182 "Jite" "Jiter" []
    printfn "ok 182 HEP_OK_TOKEN"
    check 183 "NppepteunVeneus" "NpepteunVeneus" []
    printfn "ok 183 HEP_OK_TOKEN"
    check 184 "Plut" "JJupiter" []
    printfn "ok 184 HEP_OK_TOKEN"
    check 185 "Meuyrccury" "s" []
    printfn "ok 185 HEP_OK_TOKEN"
    check 186 "Jupiter" "Venuus" []
    printfn "ok 186 HEP_OK_TOKEN"
    check 187 "JupJupiteriter" "Jupiter" []
    printfn "ok 187 HEP_OK_TOKEN"
    check 188 "Earth" "MercSaturnury" []
    printfn "ok 188 HEP_OK_TOKEN"
    check 189 "Neptne" "MMercur" []
    printfn "ok 189 HEP_OK_TOKEN"
    check 190 "Jiter" "Venuus" []
    printfn "ok 190 HEP_OK_TOKEN"
    check 191 "JupJupiteriter" "MMercury" []
    printfn "ok 191 HEP_OK_TOKEN"
    check 192 "Pluto" "Earrth" []
    printfn "ok 192 HEP_OK_TOKEN"
    check 193 "JupJupiteriter" "UrasnUus" []
    printfn "ok 193 HEP_OK_TOKEN"
    check 194 "pNeptne" "MMercur" []
    printfn "ok 194 HEP_OK_TOKEN"
    check 195 "eVenues" "Venus" []
    printfn "ok 195 HEP_OK_TOKEN"
    check 196 "s" "s" []
    printfn "ok 196 HEP_OK_TOKEN"
    check 197 "MrerMcury" "Venus" []
    printfn "ok 197 HEP_OK_TOKEN"
    check 198 "MJSatuurniterercuryPUranuslMeurcuryuto" "PUrJJupiterupiteranu" []
    printfn "ok 198 HEP_OK_TOKEN"
    check 199 "MeVenusrcMercuryJupiurNeptuney" "Pluto" []
    printfn "ok 199 HEP_OK_TOKEN"
    ()

let chunk0004 () =
    check 200 "PlMeuyrcPUranucuryu" "MeVenusrcurNeptuneyMercury" []
    printfn "ok 200 HEP_OK_TOKEN"
    check 201 "PUrJJupiterupiteranu" "ss" []
    printfn "ok 201 HEP_OK_TOKEN"
    check 202 "eVenues" "eVenues" []
    printfn "ok 202 HEP_OK_TOKEN"
    check 203 "rMerry" "MercuMeVenusrcurNeptuneyry" []
    printfn "ok 203 HEP_OK_TOKEN"
    check 204 "JupJiter" "MJiterercury" []
    printfn "ok 204 HEP_OK_TOKEN"
    check 205 "PUrannu" "PUranu" []
    printfn "ok 205 HEP_OK_TOKEN"
    check 206 "Mars" "uotoPlPut" []
    printfn "ok 206 HEP_OK_TOKEN"
    check 207 "utSatunurno" "utoo" []
    printfn "ok 207 HEP_OK_TOKEN"
    check 208 "VeneNpepteunVeneusu" "Veneu" []
    printfn "ok 208 HEP_OK_TOKEN"
    check 209 "Mas" "MarMs" []
    printfn "ok 209 HEP_OK_TOKEN"
    check 210 "rMerSaturnry" "P" []
    printfn "ok 210 HEP_OK_TOKEN"
    check 211 "SatPUranusVenuJupMercuryiutJupiterersJMJSatuurniterercuryPUranuslMeurcuryutolutourn" "Mercury" []
    printfn "ok 211 HEP_OK_TOKEN"
    check 212 "JupJiter" "JupJiter" []
    printfn "ok 212 HEP_OK_TOKEN"
    check 213 "PUrannu" "PUrPlutoanu" []
    printfn "ok 213 HEP_OK_TOKEN"
    check 214 "PUrVeneuJJupiterupiteranuotoPlutu" "MJSatuurniterercuryPUranuslMeurcuryuto" []
    printfn "ok 214 HEP_OK_TOKEN"
    check 215 "MarMs" "JupitJupiterer" []
    printfn "ok 215 HEP_OK_TOKEN"
    check 216 "NppeepteunVeneus" "NppepteunVeneus" []
    printfn "ok 216 HEP_OK_TOKEN"
    check 217 "Mars" "Mars" []
    printfn "ok 217 HEP_OK_TOKEN"
    check 218 "JupJtiter" "JupJiter" []
    printfn "ok 218 HEP_OK_TOKEN"
    check 219 "JuVeMeurcurynuespiVenuus" "JuVeMeurcurynuespiVenuus" []
    printfn "ok 219 HEP_OK_TOKEN"
    check 220 "VeMeurcurynues" "lut" []
    printfn "ok 220 HEP_OK_TOKEN"
    check 221 "MeVenusrcurNeptuneyMercury" "Mercury" []
    printfn "ok 221 HEP_OK_TOKEN"
    check 222 "MMercury" "JuVeMeurcurynruespi" []
    printfn "ok 222 HEP_OK_TOKEN"
    check 223 "Jiter" "JitPUranuslMeurcuryutoJer" []
    printfn "ok 223 HEP_OK_TOKEN"
    check 224 "Vensus" "MeVenuotoPlPutusrcury" []
    printfn "ok 224 HEP_OK_TOKEN"
    check 225 "UPUranuJiteruryMarMsranus" "UPUranuJiteruryMarMsranus" []
    printfn "ok 225 HEP_OK_TOKEN"
    check 226 "MUrasnUus" "JMJSatuurniterercuryMeurcuryVensusPUranuslMeurcuryuto" []
    printfn "ok 226 HEP_OK_TOKEN"
    check 227 "JJupiter" "Pluto" []
    printfn "ok 227 HEP_OK_TOKEN"
    check 228 "Meurcuury" "Meurcury" []
    printfn "ok 228 HEP_OK_TOKEN"
    check 229 "Saturn" "Venus" ["Earth"; "Mars"; "Jupiter"]
    printfn "ok 229 HEP_OK_TOKEN"
    check 230 "PUranuslMeurMMercuryryuto" "PUranuslMeurcuryuto" []
    printfn "ok 230 HEP_OK_TOKEN"
    check 231 "JitPUranuslMeurcuryutoJer" "uotoPlPut" []
    printfn "ok 231 HEP_OK_TOKEN"
    check 232 "PtUranursluto" "JMJSatuurniterercuryPUranuslMueurcuryuto" []
    printfn "ok 232 HEP_OK_TOKEN"
    check 233 "Satuurn" "Satuurn" []
    printfn "ok 233 HEP_OK_TOKEN"
    check 234 "Maas" "MMercur" []
    printfn "ok 234 HEP_OK_TOKEN"
    check 235 "eVenues" "eVen" []
    printfn "ok 235 HEP_OK_TOKEN"
    check 236 "PlMeuyrccuryPu" "Pluto" []
    printfn "ok 236 HEP_OK_TOKEN"
    check 237 "MercuMeVenusrurNeptuneyry" "MercuMeVenusrcurNeptuneyry" []
    printfn "ok 237 HEP_OK_TOKEN"
    check 238 "JitPUranuslMeurcuryutoJer" "Vensus" []
    printfn "ok 238 HEP_OK_TOKEN"
    check 239 "Venus" "MeMMercMury" []
    printfn "ok 239 HEP_OK_TOKEN"
    check 240 "NppepteunVeneus" "NppepteunVeneus" []
    printfn "ok 240 HEP_OK_TOKEN"
    check 241 "pNeptne" "Jiter" []
    printfn "ok 241 HEP_OK_TOKEN"
    check 242 "JupiMerry" "Vensus" []
    printfn "ok 242 HEP_OK_TOKEN"
    check 243 "Jupi" "JuPtUranurslutoi" []
    printfn "ok 243 HEP_OK_TOKEN"
    check 244 "JMJSatuurniterercuryPUranuslMeurcuryuto" "JMJSatuurniterercuryPUranuslMeurcuryuto" []
    printfn "ok 244 HEP_OK_TOKEN"
    check 245 "Venus" "rMerry" []
    printfn "ok 245 HEP_OK_TOKEN"
    check 246 "UPUranuJiteruryMarMsranus" "UPUranuJPUrannuiteruryMarMsranus" []
    printfn "ok 246 HEP_OK_TOKEN"
    check 247 "Venus" "Venus" []
    printfn "ok 247 HEP_OK_TOKEN"
    check 248 "Pluo" "Pluto" []
    printfn "ok 248 HEP_OK_TOKEN"
    check 249 "MMerMMercurcury" "VeMeurcEarthurynues" []
    printfn "ok 249 HEP_OK_TOKEN"
    ()

let chunk0005 () =
    check 250 "uto" "UPUranuJiteruryMarMsranus" []
    printfn "ok 250 HEP_OK_TOKEN"
    check 251 "Jupi" "PUrJJupitrupiteranu" []
    printfn "ok 251 HEP_OK_TOKEN"
    check 252 "JupJupiteriMrerMcuryter" "JupJupiteriter" []
    printfn "ok 252 HEP_OK_TOKEN"
    check 253 "utoo" "MeVenuotoPlPutusrcury" []
    printfn "ok 253 HEP_OK_TOKEN"
    check 254 "VenuPluts" "MeMMercMury" []
    printfn "ok 254 HEP_OK_TOKEN"
    check 255 "PlMeuyrcPUranucuryu" "uuto" []
    printfn "ok 255 HEP_OK_TOKEN"
    check 256 "JupJtiter" "Pluto" []
    printfn "ok 256 HEP_OK_TOKEN"
    check 257 "MeVenusrcury" "MeVenusJupiutJupitererrcury" []
    printfn "ok 257 HEP_OK_TOKEN"
    check 258 "VeJMJSatuurniterercuryMeurcuryVeneurcuryutous" "Plut" []
    printfn "ok 258 HEP_OK_TOKEN"
    check 259 "UUranus" "Vensus" []
    printfn "ok 259 HEP_OK_TOKEN"
    check 260 "JJupiteruMercuryJupipiter" "JJupiterupiter" []
    printfn "ok 260 HEP_OK_TOKEN"
    check 261 "VenuJupMercuryiutJupiterers" "MeVenJJupiterusrcMercuryJupiurNeptuney" []
    printfn "ok 261 HEP_OK_TOKEN"
    check 262 "utSatuurno" "utSatuurno" []
    printfn "ok 262 HEP_OK_TOKEN"
    check 263 "Jupi" "PtUranusluto" []
    printfn "ok 263 HEP_OK_TOKEN"
    check 264 "Jupiter" "Vs" []
    printfn "ok 264 HEP_OK_TOKEN"
    check 265 "utoo" "NppepteunVeneus" []
    printfn "ok 265 HEP_OK_TOKEN"
    check 266 "JuVeMeurcurynuespi" "UrasnUus" []
    printfn "ok 266 HEP_OK_TOKEN"
    check 267 "PlMeuyrccuryPu" "Pluo" []
    printfn "ok 267 HEP_OK_TOKEN"
    check 268 "Mercury" "MeVenuotoPlPutusrcury" []
    printfn "ok 268 HEP_OK_TOKEN"
    check 269 "uuto" "uotoPlPut" []
    printfn "ok 269 HEP_OK_TOKEN"
    check 270 "PlMeuycPUranucury" "PlMeuycPUranucuryu" []
    printfn "ok 270 HEP_OK_TOKEN"
    check 271 "utSatunurno" "Pluo" []
    printfn "ok 271 HEP_OK_TOKEN"
    check 272 "uuto" "MercSaturnury" []
    printfn "ok 272 HEP_OK_TOKEN"
    check 273 "MercSatucrnury" "MercSaturnury" []
    printfn "ok 273 HEP_OK_TOKEN"
    check 274 "JJupiteruMercuryJupipiter" "JJupiteruMercuryJupipiter" []
    printfn "ok 274 HEP_OK_TOKEN"
    check 275 "JJupiteruJMercuryJupipiter" "JJupiteruMercuryJupipiter" []
    printfn "ok 275 HEP_OK_TOKEN"
    check 276 "s" "JuJupiterpiter" []
    printfn "ok 276 HEP_OK_TOKEN"
    check 277 "Venuus" "Venuus" []
    printfn "ok 277 HEP_OK_TOKEN"
    check 278 "MeVenusrcurNeptuney" "MeVenusrcurNeptuMeVenuotoPlPutusrcuryney" []
    printfn "ok 278 HEP_OK_TOKEN"
    check 279 "Venuees" "MeMMercMury" []
    printfn "ok 279 HEP_OK_TOKEN"
    check 280 "uotoPlut" "Satuurn" []
    printfn "ok 280 HEP_OK_TOKEN"
    check 281 "Neptune" "NNeptune" []
    printfn "ok 281 HEP_OK_TOKEN"
    check 282 "PUranuUPUranuJiteruryMarMsranus" "PUranu" []
    printfn "ok 282 HEP_OK_TOKEN"
    check 283 "Venus" "rMery" []
    printfn "ok 283 HEP_OK_TOKEN"
    check 284 "Jupitreer" "Jupitrer" []
    printfn "ok 284 HEP_OK_TOKEN"
    check 285 "rMerSaturnry" "NpepteunVeneus" []
    printfn "ok 285 HEP_OK_TOKEN"
    check 286 "JuVeMeurcurynuespiVenuus" "utSatunurno" []
    printfn "ok 286 HEP_OK_TOKEN"
    check 287 "PMeurcuurytUrano" "PMeurcuurytUranursluto" []
    printfn "ok 287 HEP_OK_TOKEN"
    check 288 "s" "PUrJJupiterupiteranu" []
    printfn "ok 288 HEP_OK_TOKEN"
    check 289 "eVenues" "MercuMeVenusrcurNeptuneyry" []
    printfn "ok 289 HEP_OK_TOKEN"
    check 290 "MeVenusrncury" "MeVenusrcury" []
    printfn "ok 290 HEP_OK_TOKEN"
    check 291 "JupJiter" "JupJiterMeVenusrcury" []
    printfn "ok 291 HEP_OK_TOKEN"
    check 292 "Plutoo" "Earth" []
    printfn "ok 292 HEP_OK_TOKEN"
    check 293 "pNeptne" "Mercury" []
    printfn "ok 293 HEP_OK_TOKEN"
    check 294 "uotoPlut" "Vensus" []
    printfn "ok 294 HEP_OK_TOKEN"
    check 295 "VeMJSatuurniterercuryPUranuslMeurcuryutoMeurcurynues" "lut" []
    printfn "ok 295 HEP_OK_TOKEN"
    check 296 "ss" "Jupi" []
    printfn "ok 296 HEP_OK_TOKEN"
    check 297 "uuto" "uuto" []
    printfn "ok 297 HEP_OK_TOKEN"
    check 298 "PUMJSatuurniterernuuslMeurcuryutoranu" "PUMJSatuurniterercuryPUranuuslMeurcuryutoranu" []
    printfn "ok 298 HEP_OK_TOKEN"
    check 299 "rMetuneturnry" "rMerSaNeptuneturnry" []
    printfn "ok 299 HEP_OK_TOKEN"
    ()

let chunk0006 () =
    check 300 "MercuMeVenusrccurNeptuneyry" "MercuMeVenusrcurNeptuneyry" []
    printfn "ok 300 HEP_OK_TOKEN"
    check 301 "Maas" "VVeneu" []
    printfn "ok 301 HEP_OK_TOKEN"
    check 302 "MarMs" "Mars" []
    printfn "ok 302 HEP_OK_TOKEN"
    check 303 "MMeurcuryVensusPlMeuycPUranucuryu" "PlMeuyrccuryPu" []
    printfn "ok 303 HEP_OK_TOKEN"
    check 304 "Veneu" "JiterVenuus" []
    printfn "ok 304 HEP_OK_TOKEN"
    check 305 "MeVenuotoPloPutusrcury" "MeVenuotoPlPutusrcury" []
    printfn "ok 305 HEP_OK_TOKEN"
    check 306 "Mercury" "MyJiterercury" []
    printfn "ok 306 HEP_OK_TOKEN"
    check 307 "MeVenusrcury" "MMercury" []
    printfn "ok 307 HEP_OK_TOKEN"
    check 308 "oPlu" "uto" []
    printfn "ok 308 HEP_OK_TOKEN"
    check 309 "NppepteMMercuryunVeneus" "NppepteunVeneus" []
    printfn "ok 309 HEP_OK_TOKEN"
    check 310 "PUMJSatuurniterernuuslMeurcuryutoranu" "PUMJSatuurnuryPUranuuslMeurcuryutoranu" []
    printfn "ok 310 HEP_OK_TOKEN"
    check 311 "PUrJ" "ss" []
    printfn "ok 311 HEP_OK_TOKEN"
    check 312 "PUranusluto" "MeVenusrcury" []
    printfn "ok 312 HEP_OK_TOKEN"
    check 313 "MercuMeVenusrcurNeptuneyry" "JupeiMerry" []
    printfn "ok 313 HEP_OK_TOKEN"
    check 314 "VeJMJSatuurniterercuryMeurcuryVeneurcuryutous" "VeJMJSatuurniterercuryMeurcuryVeneurcuryutous" []
    printfn "ok 314 HEP_OK_TOKEN"
    check 315 "VeMeurcurynues" "Pllut" []
    printfn "ok 315 HEP_OK_TOKEN"
    check 316 "Mury" "JJupiteruMercuryJupipiter" []
    printfn "ok 316 HEP_OK_TOKEN"
    check 317 "Uranus" "M" []
    printfn "ok 317 HEP_OK_TOKEN"
    check 318 "Merry" "PUranJMJSatuurniterercuryPUranuslMeurcuryrutousluto" []
    printfn "ok 318 HEP_OK_TOKEN"
    check 319 "Mury" "JMJSatuurniterercuryPUranuslMeurcuryuto" []
    printfn "ok 319 HEP_OK_TOKEN"
    check 320 "Meuyrccury" "eurccury" []
    printfn "ok 320 HEP_OK_TOKEN"
    check 321 "VeMeurcusrynues" "VeMeurcurynues" []
    printfn "ok 321 HEP_OK_TOKEN"
    check 322 "rMerry" "PlutMury" []
    printfn "ok 322 HEP_OK_TOKEN"
    check 323 "Plutoo" "Pluto" []
    printfn "ok 323 HEP_OK_TOKEN"
    check 324 "MJiterercury" "MJiterercury" []
    printfn "ok 324 HEP_OK_TOKEN"
    check 325 "PluPto" "Pluto" []
    printfn "ok 325 HEP_OK_TOKEN"
    check 326 "JJupiteriuJMercuryJupipiter" "JJupiteriuJMercuryJupipiter" []
    printfn "ok 326 HEP_OK_TOKEN"
    check 327 "MuPlutoory" "JMJSatuurniterercuryPUranuslMeurcuryuto" []
    printfn "ok 327 HEP_OK_TOKEN"
    check 328 "VeMeurcEarthurynues" "MMerMMercurceury" []
    printfn "ok 328 HEP_OK_TOKEN"
    check 329 "PUrJJupitrupiteranu" "VenPUrVeneuJJupiterupiteranuotoPlutuus" []
    printfn "ok 329 HEP_OK_TOKEN"
    check 330 "JiterVenus" "Venues" []
    printfn "ok 330 HEP_OK_TOKEN"
    check 331 "VenuPluts" "Saturn" []
    printfn "ok 331 HEP_OK_TOKEN"
    check 332 "Pllut" "Earth" []
    printfn "ok 332 HEP_OK_TOKEN"
    check 333 "Mury" "Jiter" []
    printfn "ok 333 HEP_OK_TOKEN"
    check 334 "UPUranuJiteruryMarMsranMus" "UPUranuJiteruryMarMsranMus" []
    printfn "ok 334 HEP_OK_TOKEN"
    check 335 "MeVVenusrcury" "MeVenusrcury" []
    printfn "ok 335 HEP_OK_TOKEN"
    check 336 "utSatJiterunurno" "MercuMeVenusrcurNeptuneyry" []
    printfn "ok 336 HEP_OK_TOKEN"
    check 337 "Meuyrccury" "MeVenusrcurNeptuneyMercury" []
    printfn "ok 337 HEP_OK_TOKEN"
    check 338 "s" "PUrJJupitePUrVeneuJJupiterupiteranuotoPJluturupiteranu" []
    printfn "ok 338 HEP_OK_TOKEN"
    check 339 "PlMeuycPUranucury" "PMeurcuurytUranursluto" []
    printfn "ok 339 HEP_OK_TOKEN"
    check 340 "Neptuune" "Neptuune" []
    printfn "ok 340 HEP_OK_TOKEN"
    check 341 "PUranuslMeurcuerryutoJupiter" "PUranuslMeurcuerryutoJupiter" []
    printfn "ok 341 HEP_OK_TOKEN"
    check 342 "VenPUrVMerryeneuJJupiterupiteranuotoPlutuus" "VenPUrVMerryeneuJJupiterupiteranuotoPlutuus" []
    printfn "ok 342 HEP_OK_TOKEN"
    check 343 "JupiMerrry" "JupiMerry" []
    printfn "ok 343 HEP_OK_TOKEN"
    check 344 "PUrVeneuJJupiterupiteranuotoPlutu" "uuto" []
    printfn "ok 344 HEP_OK_TOKEN"
    check 345 "Mury" "JJupiteruMerer" []
    printfn "ok 345 HEP_OK_TOKEN"
    check 346 "PUranusluto" "JupitJupiJupiutJupitererterer" []
    printfn "ok 346 HEP_OK_TOKEN"
    check 347 "JupitePlutor" "JupitePlutor" []
    printfn "ok 347 HEP_OK_TOKEN"
    check 348 "Neptune" "" []
    printfn "ok 348 HEP_OK_TOKEN"
    check 349 "eVenues" "Jiter" []
    printfn "ok 349 HEP_OK_TOKEN"
    ()

let chunk0007 () =
    check 350 "rMetuneturnry" "PUrPlutoanu" []
    printfn "ok 350 HEP_OK_TOKEN"
    check 351 "JuVeMMeVenusrcurNeptuneyeu" "MMercury" []
    printfn "ok 351 HEP_OK_TOKEN"
    check 352 "UPUranrMsranMus" "UPUranuJiteruryMarMsranMus" []
    printfn "ok 352 HEP_OK_TOKEN"
    check 353 "MeurcuryMVensus" "MeuurcuryMVensus" []
    printfn "ok 353 HEP_OK_TOKEN"
    check 354 "PUMJSatuurnuryPUranuuslMeurcuryutoranu" "lut" []
    printfn "ok 354 HEP_OK_TOKEN"
    check 355 "PUranuslMeurcurryuto" "PUVeMJSatuurniterercuryPUranuslMeurcuryutoMeurcurynuesranuJiterury" []
    printfn "ok 355 HEP_OK_TOKEN"
    check 356 "Mrry" "Mry" []
    printfn "ok 356 HEP_OK_TOKEN"
    check 357 "MeVenusrcury" "MeVenusrcury" []
    printfn "ok 357 HEP_OK_TOKEN"
    check 358 "pNeptpne" "MMercur" []
    printfn "ok 358 HEP_OK_TOKEN"
    check 359 "MeVenusrcurNeptuney" "MeVeneVenuesuotoPlPutusrcury" []
    printfn "ok 359 HEP_OK_TOKEN"
    check 360 "PUranuslMeurcuerryutoJupiter" "PUranuslMeurcuerryutoJJJupiteruMererer" []
    printfn "ok 360 HEP_OK_TOKEN"
    check 361 "PtUranurNppeepteunVeneusto" "PtUranursluto" []
    printfn "ok 361 HEP_OK_TOKEN"
    check 362 "JupitEarrthJupiterer" "Jupupiterer" []
    printfn "ok 362 HEP_OK_TOKEN"
    check 363 "VenuPlJuVeMeMJSatuurniterercuryPUranuslMeurcuryutourcurynuespiuts" "VenuPlJuVeMeurcurynuespiuts" []
    printfn "ok 363 HEP_OK_TOKEN"
    check 364 "VenuJupJupiterers" "VenuJupMercuryiutJupiterers" []
    printfn "ok 364 HEP_OK_TOKEN"
    check 365 "PlMeuyrcPUranucuryulut" "lut" []
    printfn "ok 365 HEP_OK_TOKEN"
    check 366 "J" "J" []
    printfn "ok 366 HEP_OK_TOKEN"
    check 367 "uPUranuslMeurcurryutouto" "uotoPlPut" []
    printfn "ok 367 HEP_OK_TOKEN"
    check 368 "SaturUPUranuJPUrannuiteruryMarMsranusn" "Venus" []
    printfn "ok 368 HEP_OK_TOKEN"
    check 369 "UUranMuPlutooryus" "Vensus" []
    printfn "ok 369 HEP_OK_TOKEN"
    check 370 "PUrJJupitrupiteranu" "PUrJJupitrupiteranu" []
    printfn "ok 370 HEP_OK_TOKEN"
    check 371 "JMJSaVenuJupJupitererstuurnieurPUrannucuryuto" "JMJSatuurnieurPUrannucuryuto" []
    printfn "ok 371 HEP_OK_TOKEN"
    check 372 "MeurcuryMVensus" "Veneu" []
    printfn "ok 372 HEP_OK_TOKEN"
    check 373 "rMury" "JJupiteruMercuryJupipiter" []
    printfn "ok 373 HEP_OK_TOKEN"
    check 374 "utSatuuPUranuslMeurcuerryutoJJJupiteruMerererrno" "utSatuurno" []
    printfn "ok 374 HEP_OK_TOKEN"
    check 375 "Jiteir" "Jiter" []
    printfn "ok 375 HEP_OK_TOKEN"
    check 376 "JupJtiteer" "JupJiter" []
    printfn "ok 376 HEP_OK_TOKEN"
    check 377 "MercuMeVenusrurNeputuneyry" "MercuMeVenusrcurNeptuneyry" []
    printfn "ok 377 HEP_OK_TOKEN"
    check 378 "Jupitreer" "VeJMJSatuurniterercuryMeurcuryVeneurcuryutous" []
    printfn "ok 378 HEP_OK_TOKEN"
    check 379 "MMerMMercurcury" "VeMeurcEartluthurynues" []
    printfn "ok 379 HEP_OK_TOKEN"
    check 380 "JJJiteirupiteruJMercuryPUranuJupipiter" "JJJiteirupiteruJMercuryJupipiter" []
    printfn "ok 380 HEP_OK_TOKEN"
    check 381 "JMJSaVenuJupJupitererstuurnieurPUrannucuryuto" "Plutoo" []
    printfn "ok 381 HEP_OK_TOKEN"
    check 382 "PiUranuJiterury" "PUranuJiterury" []
    printfn "ok 382 HEP_OK_TOKEN"
    check 383 "rMerry" "PlutMurrMerSaNeptuneturnry" []
    printfn "ok 383 HEP_OK_TOKEN"
    check 384 "VePUranuJiterurysus" "Vensus" []
    printfn "ok 384 HEP_OK_TOKEN"
    check 385 "MeurcuryMVensus" "MeurcuryMVensus" []
    printfn "ok 385 HEP_OK_TOKEN"
    check 386 "JiterVenus" "JJupiteruMercuryJupipiter" []
    printfn "ok 386 HEP_OK_TOKEN"
    check 387 "MercuMeVenusruruNeptuneyry" "MercuMeVenusrurNeptuneyry" []
    printfn "ok 387 HEP_OK_TOKEN"
    check 388 "VenNppepteunVeneussus" "Vensus" []
    printfn "ok 388 HEP_OK_TOKEN"
    check 389 "Venues" "Jupi" []
    printfn "ok 389 HEP_OK_TOKEN"
    check 390 "eurccury" "euUUranMuPlutooryusrccury" []
    printfn "ok 390 HEP_OK_TOKEN"
    check 391 "JuVeMeurcurynuespi" "JuVeMeurcurynuespi" []
    printfn "ok 391 HEP_OK_TOKEN"
    check 392 "Jiter" "MMerMMercurcury" []
    printfn "ok 392 HEP_OK_TOKEN"
    check 393 "PlMeuyrcPUranucuryulut" "Pluto" []
    printfn "ok 393 HEP_OK_TOKEN"
    check 394 "JMJSaVenuJupJupitererstuurnieurPUrannucuryuto" "JMJSatuurniterercuryMeurcuryVensusPUranuslMeurcuryuto" []
    printfn "ok 394 HEP_OK_TOKEN"
    check 395 "Jupitrer" "Venuees" []
    printfn "ok 395 HEP_OK_TOKEN"
    check 396 "Veneu" "Meurcuury" []
    printfn "ok 396 HEP_OK_TOKEN"
    check 397 "MMercur" "Mercur" []
    printfn "ok 397 HEP_OK_TOKEN"
    check 398 "MercuMeVenusrcurNeptuneyry" "Venuees" []
    printfn "ok 398 HEP_OK_TOKEN"
    check 399 "VeMeeurMerryrcusrynues" "VVensuseMeurcurynues" []
    printfn "ok 399 HEP_OK_TOKEN"
    ()

let chunk0008 () =
    check 400 "MercuMeptuneyry" "Venuees" []
    printfn "ok 400 HEP_OK_TOKEN"
    check 401 "rMerSaturnry" "rMerSaturnry" []
    printfn "ok 401 HEP_OK_TOKEN"
    check 402 "utSatJiterunurno" "utSatJiterunurno" []
    printfn "ok 402 HEP_OK_TOKEN"
    check 403 "utSatuurno" "uutSatuurno" []
    printfn "ok 403 HEP_OK_TOKEN"
    check 404 "JupJiterMeVJupitreerenusrcury" "JupJiterMeVenuotoPlPutusrcuryMeVenusrcury" []
    printfn "ok 404 HEP_OK_TOKEN"
    check 405 "VVeneu" "Jiupiter" []
    printfn "ok 405 HEP_OK_TOKEN"
    check 406 "MMerceury" "MMercury" []
    printfn "ok 406 HEP_OK_TOKEN"
    check 407 "Uranus" "JupJiter" []
    printfn "ok 407 HEP_OK_TOKEN"
    check 408 "JitPUMJSatuurniterercuryPUranuuslMeurcuryutoranur" "Jiter" []
    printfn "ok 408 HEP_OK_TOKEN"
    check 409 "JitPUMJSatuurnitNeptuneerercuryPUranuuslMeurcuryutoranur" "Jiter" []
    printfn "ok 409 HEP_OK_TOKEN"
    check 410 "JuPtUranurrsluatoi" "JuPtUranursluatoi" []
    printfn "ok 410 HEP_OK_TOKEN"
    check 411 "JupJupiteriMrer" "JupJupiteriter" []
    printfn "ok 411 HEP_OK_TOKEN"
    check 412 "PJMJSatuurniterercuryMeurcuryVensusPUranuslMeurcuryutoUranu" "MercuryJupi" []
    printfn "ok 412 HEP_OK_TOKEN"
    check 413 "JMJSatrannucuryuto" "JMJSatuurnieurPUrannucuryuto" []
    printfn "ok 413 HEP_OK_TOKEN"
    check 414 "SaturUPUranuJPUrannuiteruryMarMsranusn" "MercSaturnury" []
    printfn "ok 414 HEP_OK_TOKEN"
    check 415 "PUranruslMeurPlMeuyrccuryur" "PUranruslMeurcuerryutoJJJupiteruMererer" []
    printfn "ok 415 HEP_OK_TOKEN"
    check 416 "UPUranuJiteruryMaruMsranus" "UPUranuJiteruryMarMsranus" []
    printfn "ok 416 HEP_OK_TOKEN"
    check 417 "Venuus" "Pluto" []
    printfn "ok 417 HEP_OK_TOKEN"
    check 418 "MMury" "MMury" []
    printfn "ok 418 HEP_OK_TOKEN"
    check 419 "MeVenusrcury" "MeVenusrncury" []
    printfn "ok 419 HEP_OK_TOKEN"
    check 420 "VVeneu" "utSatMaruurno" []
    printfn "ok 420 HEP_OK_TOKEN"
    check 421 "Meurcury" "P" []
    printfn "ok 421 HEP_OK_TOKEN"
    check 422 "PiUranuJiterury" "JJupiteruMercuryJupipiter" []
    printfn "ok 422 HEP_OK_TOKEN"
    check 423 "Neptune" "NNepteune" []
    printfn "ok 423 HEP_OK_TOKEN"
    check 424 "MeVenuotoPloPutusrcury" "MeVenusJupiutJupitererrcury" []
    printfn "ok 424 HEP_OK_TOKEN"
    check 425 "Maas" "MeVenJJupiterusrcMercuryJupiurNeptuney" []
    printfn "ok 425 HEP_OK_TOKEN"
    check 426 "MMerMMercuy" "MMerMMercurcury" []
    printfn "ok 426 HEP_OK_TOKEN"
    check 427 "MMerMMercuy" "MMerMMercuy" []
    printfn "ok 427 HEP_OK_TOKEN"
    check 428 "PUrJJupiJitPUranuslMeurcuryutoJerterupiteranu" "VVeneu" []
    printfn "ok 428 HEP_OK_TOKEN"
    check 429 "JJupiMJSatuurniterercuryPUranuslMeurcuryutoer" "Plut" []
    printfn "ok 429 HEP_OK_TOKEN"
    check 430 "rMerry" "PUranuslMeurcuerryutoJupiter" []
    printfn "ok 430 HEP_OK_TOKEN"
    check 431 "JutSatuuPUranuslMeurcrMuryuerryutoJJJupiteruMerererrnoupi" "Jupiter" []
    printfn "ok 431 HEP_OK_TOKEN"
    check 432 "JupitEarrthJupitererVeneNpepteunVeneusu" "Veneu" []
    printfn "ok 432 HEP_OK_TOKEN"
    check 433 "PUMJSatuurnuryPUranuuslMeurcuryutoranu" "Jupiter" []
    printfn "ok 433 HEP_OK_TOKEN"
    check 434 "MeVenusrcurNeptuneyMercury" "MeVenusrcurNeptuneyMercury" []
    printfn "ok 434 HEP_OK_TOKEN"
    check 435 "MaEarrthrMs" "VenuJupJupiterers" []
    printfn "ok 435 HEP_OK_TOKEN"
    check 436 "Satuurn" "Saturun" []
    printfn "ok 436 HEP_OK_TOKEN"
    check 437 "Uranus" "JJJiteirupiteruJMercuryPUranuJupipiter" []
    printfn "ok 437 HEP_OK_TOKEN"
    check 438 "SatPUranusVenuJupMercuryiutJupitereorsJMJSatuurniterercurPUranuslMeurcuryutolutourn" "SatPUranusVenuJupMercuryiutJupitereorsJMJSatuurniterercurPUranuslMeurcuryutolutourn" []
    printfn "ok 438 HEP_OK_TOKEN"
    check 439 "PUranruslMeurPlMeuyrccuryur" "PUranruslMeurPlMeuyrccuryur" []
    printfn "ok 439 HEP_OK_TOKEN"
    check 440 "SatPUranusVenuJupMercuryiutJupitereorsJMJSatuurniterercurPUranuslMeurcuryutolutourn" "MeVenuotoPlPutusrcury" []
    printfn "ok 440 HEP_OK_TOKEN"
    check 441 "MrerMcuryJitPUMJSatuurniterercuryPUranuuslMeurcuryutoranur" "JitPUMJSatuurniterercuryPUranuuslMeurcuryutoranur" []
    printfn "ok 441 HEP_OK_TOKEN"
    check 442 "VePUranuJiterurysus" "VePUranuJiteruryrMeryus" []
    printfn "ok 442 HEP_OK_TOKEN"
    check 443 "PlMeuyrcPUranucuryu" "PlMeuyrcPUranucuryu" []
    printfn "ok 443 HEP_OK_TOKEN"
    check 444 "Neptune" "PtUranursluto" []
    printfn "ok 444 HEP_OK_TOKEN"
    check 445 "Plutoo" "oPlutoo" []
    printfn "ok 445 HEP_OK_TOKEN"
    check 446 "JJupiteruMercuuryJupipiter" "JJupiteruMercuryJupipiter" []
    printfn "ok 446 HEP_OK_TOKEN"
    check 447 "Satuurn" "SatPrun" []
    printfn "ok 447 HEP_OK_TOKEN"
    check 448 "uuuto" "uuto" []
    printfn "ok 448 HEP_OK_TOKEN"
    check 449 "SatPrun" "MeuurcuryMVensus" []
    printfn "ok 449 HEP_OK_TOKEN"
    ()

let chunk0009 () =
    check 450 "PUVeMJSatuurniterercuryPUranuslMeurcuryutoMeurcurynuesranuJiterury" "PUVeMJSatuurniterercuryPUranuslMeurcuryutoMeurcurynuesranuJiterury" []
    printfn "ok 450 HEP_OK_TOKEN"
    check 451 "VeJMJSatuurniterercuryMeurcuryVeneurcuryutous" "Mars" []
    printfn "ok 451 HEP_OK_TOKEN"
    check 452 "VeMJSatuurniterercuryPUranuslMeurcuryutoMeurcurynues" "JuVeMeurcurynruespi" []
    printfn "ok 452 HEP_OK_TOKEN"
    check 453 "Jiitier" "JitPUMJSatuurniterercuryPUranuuslMeurcuryutoranur" []
    printfn "ok 453 HEP_OK_TOKEN"
    check 454 "Saturn" "PtUranusluto" []
    printfn "ok 454 HEP_OK_TOKEN"
    check 455 "uto" "JupitJupitVenPUrVeneuJJupiterupiteranuotoPlutuuserer" []
    printfn "ok 455 HEP_OK_TOKEN"
    check 456 "JupJupiteriter" "MyJiterercury" []
    printfn "ok 456 HEP_OK_TOKEN"
    check 457 "VenuPluts" "Jitupiter" []
    printfn "ok 457 HEP_OK_TOKEN"
    check 458 "PUranu" "Mercury" []
    printfn "ok 458 HEP_OK_TOKEN"
    check 459 "PtUranurNppeepteunVeneusto" "PtUranurNppeepteunVeneusto" []
    printfn "ok 459 HEP_OK_TOKEN"
    check 460 "JupitEarrthJupitererVeneNpepteunVeneusu" "JupitEarrthJupitererVeneNpepteunVeneusu" []
    printfn "ok 460 HEP_OK_TOKEN"
    check 461 "utoPJuPtUranurrsluratoilut" "utoPJuPtUranurrsluatoilut" []
    printfn "ok 461 HEP_OK_TOKEN"
    check 462 "PUrJJJupitEarrthJupitererVeneNpepteunVeneusuupitrupiteranu" "PUrJJupitrupiteranu" []
    printfn "ok 462 HEP_OK_TOKEN"
    check 463 "Plut" "MyJiterercury" []
    printfn "ok 463 HEP_OK_TOKEN"
    check 464 "MJSatuurniterercuryPUranuslMeurcuryuPlutto" "MJSatuurniterercuryPUranuslMeurcuryuto" []
    printfn "ok 464 HEP_OK_TOKEN"
    check 465 "Jiter" "VenuJupJupiterersluto" []
    printfn "ok 465 HEP_OK_TOKEN"
    check 466 "oPlutoo" "MeVenusrcurNeptuney" []
    printfn "ok 466 HEP_OK_TOKEN"
    check 467 "pJupiJupJiterMeVJupitreerenusrcury" "Jupiter" []
    printfn "ok 467 HEP_OK_TOKEN"
    check 468 "JupiMerry" "VeJMJSatuurniterercuryMeurcuryVeneurcuryutous" []
    printfn "ok 468 HEP_OK_TOKEN"
    check 469 "MMMercury" "MMercury" []
    printfn "ok 469 HEP_OK_TOKEN"
    check 470 "NNepteune" "NNepteune" []
    printfn "ok 470 HEP_OK_TOKEN"
    check 471 "JuVeMMeVenusrcurNeptuneyeu" "PlMeuyrccuryPu" []
    printfn "ok 471 HEP_OK_TOKEN"
    check 472 "MercuryJupi" "MercuryJupi" []
    printfn "ok 472 HEP_OK_TOKEN"
    check 473 "UPUranuJiteruryMarMsranus" "rMerSaturnryJupitEarrthJupiterer" []
    printfn "ok 473 HEP_OK_TOKEN"
    check 474 "MarMMs" "MarMs" []
    printfn "ok 474 HEP_OK_TOKEN"
    check 475 "Jite" "MMerMMerrcuy" []
    printfn "ok 475 HEP_OK_TOKEN"
    check 476 "PUranruslMeurPlMeuyrccuryurM" "Meuyrccury" []
    printfn "ok 476 HEP_OK_TOKEN"
    check 477 "MeMMercMury" "Veneus" []
    printfn "ok 477 HEP_OK_TOKEN"
    check 478 "SatPUranusVeanuJupMercuryiutJupiterersJMJSatuurniterercuryPUranuslMeurcuryutolutourn" "SatPUranusVenuJupMercuryiutJupiterersJMJSatuurniterercuryPUranuslMeurcuryutolutourn" []
    printfn "ok 478 HEP_OK_TOKEN"
    check 479 "VeJMJSatuurniterercuryMeurcuryVeneurcuryutous" "VeJMJSatuurnryVeneurcuryutous" []
    printfn "ok 479 HEP_OK_TOKEN"
    check 480 "JupJtiteer" "JupJter" []
    printfn "ok 480 HEP_OK_TOKEN"
    check 481 "PUranu" "VeJMJSatuurnryVeneurcuryutous" []
    printfn "ok 481 HEP_OK_TOKEN"
    check 482 "PUranruslMeurcuerryutoJJJupiteruMererer" "PUranruslMeurcuerryutoJJJupiteruMererer" []
    printfn "ok 482 HEP_OK_TOKEN"
    check 483 "PUranusluto" "JupitJitererterer" []
    printfn "ok 483 HEP_OK_TOKEN"
    check 484 "JupJiterMeVenusrcury" "Jiter" []
    printfn "ok 484 HEP_OK_TOKEN"
    check 485 "VeMeurcusrynues" "Pluto" []
    printfn "ok 485 HEP_OK_TOKEN"
    check 486 "PUranruslMeurPlMeuyrccuryurM" "Mrry" []
    printfn "ok 486 HEP_OK_TOKEN"
    check 487 "pNeptne" "PllutJiter" []
    printfn "ok 487 HEP_OK_TOKEN"
    check 488 "eJiter" "eJiter" []
    printfn "ok 488 HEP_OK_TOKEN"
    check 489 "MeuurcuryMeVensusury" "MMerMMercuy" []
    printfn "ok 489 HEP_OK_TOKEN"
    check 490 "PUranussluto" "Mars" []
    printfn "ok 490 HEP_OK_TOKEN"
    check 491 "MeMMerMMercurceuryurcuMry" "Meurucuury" []
    printfn "ok 491 HEP_OK_TOKEN"
    check 492 "JMJSatuurniterercuryPUranuslMeurcuryuto" "oPlu" []
    printfn "ok 492 HEP_OK_TOKEN"
    check 493 "utSatunuorno" "Pluo" []
    printfn "ok 493 HEP_OK_TOKEN"
    check 494 "PlMeuyrcPUranucuryu" "PlMeuyrcPUranucuJitPUranuslMeurcuryutoJerryu" []
    printfn "ok 494 HEP_OK_TOKEN"
    check 495 "uotoPluMeVenuotoPloPutusrcuryt" "uotoPlut" []
    printfn "ok 495 HEP_OK_TOKEN"
    check 496 "NppepteMMercuryunVeneus" "MeVenusrcurNeptuney" []
    printfn "ok 496 HEP_OK_TOKEN"
    check 497 "JitVenueser" "Jiter" []
    printfn "ok 497 HEP_OK_TOKEN"
    check 498 "Jiter" "JitPiUranuJiteruryr" []
    printfn "ok 498 HEP_OK_TOKEN"
    check 499 "JuVeMeurcurynuespi" "PUranruslMeurPlMeuyrccuryur" []
    printfn "ok 499 HEP_OK_TOKEN"
    ()

let chunk0010 () =
    check 500 "JupJupiteriter" "uuto" []
    printfn "ok 500 HEP_OK_TOKEN"
    check 501 "Venues" "rMurSatPUranusVeanuJMMury" []
    printfn "ok 501 HEP_OK_TOKEN"
    check 502 "MMerMMercurcurPy" "VeMeurcEartluthurynues" []
    printfn "ok 502 HEP_OK_TOKEN"
    check 503 "MercuMeVenusrurNeputuneyry" "MercuMeVenusrurNeputuneyry" []
    printfn "ok 503 HEP_OK_TOKEN"
    check 504 "PUranusslutto" "NNeptune" []
    printfn "ok 504 HEP_OK_TOKEN"
    check 505 "JMJSatuurniterercuryPUranuslMeurcuryuto" "JMJeurcuryutoUPUranuJiteruryMarMsranus" []
    printfn "ok 505 HEP_OK_TOKEN"
    check 506 "PtUranurNppeepteunVeeneusto" "PtUranurNppeepteunVeneusto" []
    printfn "ok 506 HEP_OK_TOKEN"
    check 507 "JupitJitererterer" "" []
    printfn "ok 507 HEP_OK_TOKEN"
    check 508 "s" "Plutoo" []
    printfn "ok 508 HEP_OK_TOKEN"
    check 509 "JiterVenuus" "Jiter" []
    printfn "ok 509 HEP_OK_TOKEN"
    check 510 "UrasnUus" "arrMurSatPUranusVeanuJMMury" []
    printfn "ok 510 HEP_OK_TOKEN"
    check 511 "PlMeryu" "Pluto" []
    printfn "ok 511 HEP_OK_TOKEN"
    check 512 "uotoPlut" "Satuuurn" []
    printfn "ok 512 HEP_OK_TOKEN"
    check 513 "Jiteir" "JiMuPlutooryter" []
    printfn "ok 513 HEP_OK_TOKEN"
    check 514 "uotoPlPut" "utPJitPUranuslMeurcuryutoJerlut" []
    printfn "ok 514 HEP_OK_TOKEN"
    check 515 "PUrJJupitrupiteranu" "MuPlutoory" []
    printfn "ok 515 HEP_OK_TOKEN"
    check 516 "" "uto" []
    printfn "ok 516 HEP_OK_TOKEN"
    check 517 "Mars" "NeptunePUranuslMeurMMercuryryuto" []
    printfn "ok 517 HEP_OK_TOKEN"
    check 518 "Jupitrer" "Veenuees" []
    printfn "ok 518 HEP_OK_TOKEN"
    check 519 "MMerMMerrcuy" "Pluo" []
    printfn "ok 519 HEP_OK_TOKEN"
    check 520 "MMeurucuryVensusPlMeuycPUranucuryu" "PlMeuyrccuryPu" []
    printfn "ok 520 HEP_OK_TOKEN"
    check 521 "uotoPlPut" "Venus" []
    printfn "ok 521 HEP_OK_TOKEN"
    check 522 "MMercury" "MMercur" []
    printfn "ok 522 HEP_OK_TOKEN"
    check 523 "Veunus" "MeVenusrcurNeptuneyMercury" []
    printfn "ok 523 HEP_OK_TOKEN"
    check 524 "PUMJSatuurniterercuryPUranuuslMerMerSaturnryJupitEarrthJupitererurcuryutoranu" "PUMJSatuurniterercuryPUranuuslMerMerSaturnryJupitEarrthJupitererurcuryutoranu" []
    printfn "ok 524 HEP_OK_TOKEN"
    check 525 "VeJMJSatuurniterercuryMeurcuryPlMeuyrcPUranucuryulutVeneurcuryutous" "Marslut" []
    printfn "ok 525 HEP_OK_TOKEN"
    check 526 "anus" "Uranus" []
    printfn "ok 526 HEP_OK_TOKEN"
    check 527 "eVenues" "MercuMeVenusrcurNeptuJitupiterry" []
    printfn "ok 527 HEP_OK_TOKEN"
    check 528 "NppeepnteunVeneus" "NppepteunVeneus" []
    printfn "ok 528 HEP_OK_TOKEN"
    check 529 "s" "" []
    printfn "ok 529 HEP_OK_TOKEN"
    check 530 "Jiupiter" "VVeneu" []
    printfn "ok 530 HEP_OK_TOKEN"
    check 531 "MeVenuotoPloPutMMerMMercurceuryusrcury" "MeVenuotoPloPutusrcury" []
    printfn "ok 531 HEP_OK_TOKEN"
    check 532 "JupJiter" "Jupiter" []
    printfn "ok 532 HEP_OK_TOKEN"
    check 533 "Plutlu" "Plutlut" []
    printfn "ok 533 HEP_OK_TOKEN"
    check 534 "NeptunePUranuslMeurMMercu" "NeptunePUranuslMeurMMercuryryuto" []
    printfn "ok 534 HEP_OK_TOKEN"
    check 535 "Venues" "Saturn" []
    printfn "ok 535 HEP_OK_TOKEN"
    check 536 "MeuurcuryMVensus" "MeVenusrcurNeptuneyMercury" []
    printfn "ok 536 HEP_OK_TOKEN"
    check 537 "VerJMJSatuurniterercuryMeurcuryPlMeuyrcPUranucuryulutVeneurcuryutous" "Venus" []
    printfn "ok 537 HEP_OK_TOKEN"
    check 538 "VePUranuJiterurysus" "VePUranuJiteruruuutoyrMeryus" []
    printfn "ok 538 HEP_OK_TOKEN"
    check 539 "PUranruslMeurPlMeuyrccuryurM" "MJSatuurniterercuryPUranuslMeurcuryuto" []
    printfn "ok 539 HEP_OK_TOKEN"
    check 540 "JupiMerry" "PUVeMJSatuurniterercuryPUranuslMeurcuryutoMeurcurynuesranuJiterury" []
    printfn "ok 540 HEP_OK_TOKEN"
    check 541 "Maas" "MeVenJJupiterey" []
    printfn "ok 541 HEP_OK_TOKEN"
    check 542 "Pl" "JJupiter" []
    printfn "ok 542 HEP_OK_TOKEN"
    check 543 "MercuMeVenusrurNeptuneyry" "Plut" []
    printfn "ok 543 HEP_OK_TOKEN"
    check 544 "MMerMMerccuy" "MMerMMercuy" []
    printfn "ok 544 HEP_OK_TOKEN"
    check 545 "Mar" "VeMeurcEarthurynJitPUMJSatuurniterercuryPUranuuslMeurcuryutoranurues" []
    printfn "ok 545 HEP_OK_TOKEN"
    check 546 "Jitupitter" "Jitupiter" []
    printfn "ok 546 HEP_OK_TOKEN"
    check 547 "MeVenuotoPlPutusrcury" "MeVenuotoPlPutusrcury" []
    printfn "ok 547 HEP_OK_TOKEN"
    check 548 "MMerMMerrcuy" "oPlVVensuseMeurcurynuesutoo" []
    printfn "ok 548 HEP_OK_TOKEN"
    check 549 "UUrarnus" "s" []
    printfn "ok 549 HEP_OK_TOKEN"
    ()

let chunk0011 () =
    check 550 "ss" "" []
    printfn "ok 550 HEP_OK_TOKEN"
    check 551 "MMercur" "Mercr" []
    printfn "ok 551 HEP_OK_TOKEN"
    check 552 "Jiupiter" "PUranruslMeurcuerryutoJJJupiteruMerererJiterury" []
    printfn "ok 552 HEP_OK_TOKEN"
    check 553 "Mars" "rMury" []
    printfn "ok 553 HEP_OK_TOKEN"
    check 554 "VenuPlJuVeMeMJSatuurniterercuryPUranuslMeurcuryutourcurynuespiuts" "VenuPlJuVeMeMJSatuurniterercuryPUranuslMeurcuryutourcurynuespiuts" []
    printfn "ok 554 HEP_OK_TOKEN"
    check 555 "MeVenusrcurNeptunJJupiteruMercuryJupipiterey" "MeVenusrcurNeptuney" []
    printfn "ok 555 HEP_OK_TOKEN"
    check 556 "NNePUranJMJSatuurniterercuryPUranuslMeurcuryrutouslutopteune" "NNepteune" []
    printfn "ok 556 HEP_OK_TOKEN"
    check 557 "PlMeuyrcPUranNNepteuneucuryu" "PJupitJupiJupiutJupiterertererlMeuyrcPUranucuJitPUranuslMeurcuryutoJerryu" []
    printfn "ok 557 HEP_OK_TOKEN"
    check 558 "MMerMMercurcurPy" "PtUranurNppeeptenunVeneusto" []
    printfn "ok 558 HEP_OK_TOKEN"
    check 559 "Pluto" "Plouto" []
    printfn "ok 559 HEP_OK_TOKEN"
    check 560 "SatPUuranusVenuJupMercuryiutJupitereorsJMJSatuurniterercurPUranuslMeurcuryutolutourn" "SatPUranusVenuJupMercuryiutJupitereorsJMJSatuurniterercurPUranuslMeurcuryutolutourn" []
    printfn "ok 560 HEP_OK_TOKEN"
    check 561 "Venuuus" "Veenuus" []
    printfn "ok 561 HEP_OK_TOKEN"
    check 562 "JupJiterMeVJupitreerenusrcury" "JupJiPlMeuyrccuryuenuotoPlPutusrcuryMeVenusrcury" []
    printfn "ok 562 HEP_OK_TOKEN"
    check 563 "Venus" "JuPtUranursluatoi" []
    printfn "ok 563 HEP_OK_TOKEN"
    check 564 "JJupiteruJMercuryJupipiter" "PlMeuyrcPUranNNepteuneucuryu" []
    printfn "ok 564 HEP_OK_TOKEN"
    check 565 "UUranustupitter" "Jitupitter" []
    printfn "ok 565 HEP_OK_TOKEN"
    check 566 "VeJMJSatuurniterercuryMeurcuryVeneurcuryutous" "MercuryJupi" []
    printfn "ok 566 HEP_OK_TOKEN"
    check 567 "JVenuuusupiter" "Veneus" []
    printfn "ok 567 HEP_OK_TOKEN"
    check 568 "MercuMeVenusrurNeptuneyry" "Jitup" []
    printfn "ok 568 HEP_OK_TOKEN"
    check 569 "rMetuneturnry" "Saturun" []
    printfn "ok 569 HEP_OK_TOKEN"
    check 570 "JJupiter" "pNeptne" []
    printfn "ok 570 HEP_OK_TOKEN"
    check 571 "Venuuus" "MeurcuryMVensus" []
    printfn "ok 571 HEP_OK_TOKEN"
    check 572 "PlMeuyMMerMMerrcuyrccuryPu" "PlMeuyrccuryPu" []
    printfn "ok 572 HEP_OK_TOKEN"
    check 573 "VenuPlJuVeMeurcurynuespiuts" "VeMeurcEarthurynJitPUMJSatuurniterercuryPUranuuslMeurcuryutoranurues" []
    printfn "ok 573 HEP_OK_TOKEN"
    check 574 "Uranuus" "Uranus" []
    printfn "ok 574 HEP_OK_TOKEN"
    check 575 "NNePUranJMJSatuurniterercuryPUranuslMeurcuryrutouslutopteune" "JupitJupiJupiutJupiterertetrer" []
    printfn "ok 575 HEP_OK_TOKEN"
    check 576 "" "" []
    printfn "ok 576 HEP_OK_TOKEN"
    check 577 "Mercury" "" []
    printfn "ok 577 HEP_OK_TOKEN"
    check 578 "" "Saturn" []
    printfn "ok 578 HEP_OK_TOKEN"
    check 579 "S" "MSaturnercury" []
    printfn "ok 579 HEP_OK_TOKEN"
    check 580 "Venus" "Uranus" ["Earth"; "Mars"; "Jupiter"; "Saturn"]
    printfn "ok 580 HEP_OK_TOKEN"
    check 581 "Jupirter" "Pluto" []
    printfn "ok 581 HEP_OK_TOKEN"
    check 582 "Saturn" "MaNeptune" []
    printfn "ok 582 HEP_OK_TOKEN"
    check 583 "MSaturnercury" "Venus" []
    printfn "ok 583 HEP_OK_TOKEN"
    check 584 "Neptu" "Neptu" []
    printfn "ok 584 HEP_OK_TOKEN"
    check 585 "SaturEarthn" "MaNeptune" []
    printfn "ok 585 HEP_OK_TOKEN"
    check 586 "MaNeptune" "Neptune" []
    printfn "ok 586 HEP_OK_TOKEN"
    check 587 "Neptu" "Mercury" []
    printfn "ok 587 HEP_OK_TOKEN"
    check 588 "MSaturnercury" "Vs" []
    printfn "ok 588 HEP_OK_TOKEN"
    check 589 "cMercry" "Mercry" []
    printfn "ok 589 HEP_OK_TOKEN"
    check 590 "Neptu" "Earth" []
    printfn "ok 590 HEP_OK_TOKEN"
    check 591 "Jupiter" "Veunus" []
    printfn "ok 591 HEP_OK_TOKEN"
    check 592 "Jupiter" "Vnus" []
    printfn "ok 592 HEP_OK_TOKEN"
    check 593 "MarsMSaturneMercuryrcury" "MarsMSaturneMercuryrcury" []
    printfn "ok 593 HEP_OK_TOKEN"
    check 594 "uVnus" "Jupiter" []
    printfn "ok 594 HEP_OK_TOKEN"
    check 595 "MarsMSaturneMercuryrcurypiter" "VenuscMercry" []
    printfn "ok 595 HEP_OK_TOKEN"
    check 596 "Neptu" "Pluto" []
    printfn "ok 596 HEP_OK_TOKEN"
    check 597 "MVenuscMercryarsMSaturneMercuryrcury" "MarsMSaturneMercuryrcury" []
    printfn "ok 597 HEP_OK_TOKEN"
    check 598 "Jupiter" "MSaturnercury" []
    printfn "ok 598 HEP_OK_TOKEN"
    check 599 "eJupirter" "Pluto" []
    printfn "ok 599 HEP_OK_TOKEN"
    ()

let chunk0012 () =
    check 600 "SaturEarthhtn" "VeunMVenuscMercryarsMSaturneMercuryrcuryus" []
    printfn "ok 600 HEP_OK_TOKEN"
    check 601 "MarsMSaturneMercuryrcurypiter" "MSaturnercury" []
    printfn "ok 601 HEP_OK_TOKEN"
    check 602 "Venus" "Ms" []
    printfn "ok 602 HEP_OK_TOKEN"
    check 603 "SaturEarthhtn" "SaturEarthn" []
    printfn "ok 603 HEP_OK_TOKEN"
    check 604 "MSaturnercury" "Neptu" []
    printfn "ok 604 HEP_OK_TOKEN"
    check 605 "Jupiter" "MSatuy" []
    printfn "ok 605 HEP_OK_TOKEN"
    check 606 "MaNeptune" "SaturEarthn" []
    printfn "ok 606 HEP_OK_TOKEN"
    check 607 "Jupirter" "Jupiter" []
    printfn "ok 607 HEP_OK_TOKEN"
    check 608 "Mercrry" "Mercry" []
    printfn "ok 608 HEP_OK_TOKEN"
    check 609 "Vnuss" "Vs" []
    printfn "ok 609 HEP_OK_TOKEN"
    check 610 "Jupiter" "MaNeptune" []
    printfn "ok 610 HEP_OK_TOKEN"
    check 611 "Vnuss" "MSatuy" []
    printfn "ok 611 HEP_OK_TOKEN"
    check 612 "MSMaturnercury" "MSaturnercury" []
    printfn "ok 612 HEP_OK_TOKEN"
    check 613 "MVenusMercurycMercryarsMSaturneMercuryrcury" "Neptu" []
    printfn "ok 613 HEP_OK_TOKEN"
    check 614 "JupiUranuster" "MSaturnercury" []
    printfn "ok 614 HEP_OK_TOKEN"
    check 615 "MSaturnercury" "Vnuss" []
    printfn "ok 615 HEP_OK_TOKEN"
    check 616 "MarsMSaturneMercuryrcurypiter" "MarsMSaturneMercuryrcurypiter" []
    printfn "ok 616 HEP_OK_TOKEN"
    check 617 "Neptu" "Vnus" []
    printfn "ok 617 HEP_OK_TOKEN"
    check 618 "Jupirt" "JuMercurypiter" []
    printfn "ok 618 HEP_OK_TOKEN"
    check 619 "SaturEarthhtn" "Mercrry" []
    printfn "ok 619 HEP_OK_TOKEN"
    check 620 "Jupirter" "Neptune" []
    printfn "ok 620 HEP_OK_TOKEN"
    check 621 "Jupiter" "JuepiMSatuyter" []
    printfn "ok 621 HEP_OK_TOKEN"
    check 622 "MaNeptuMVenuscMercryarsMSaturneMercuryrcuryune" "MaNeptuune" []
    printfn "ok 622 HEP_OK_TOKEN"
    check 623 "MSaturnercury" "MSMaturnercury" []
    printfn "ok 623 HEP_OK_TOKEN"
    check 624 "uVnMSaturnercury" "MarsMSaturneMercuryrcury" []
    printfn "ok 624 HEP_OK_TOKEN"
    check 625 "Pluto" "Neptune" []
    printfn "ok 625 HEP_OK_TOKEN"
    check 626 "Pluto" "Neptu" []
    printfn "ok 626 HEP_OK_TOKEN"
    check 627 "MSaturnercurMarsy" "Vs" []
    printfn "ok 627 HEP_OK_TOKEN"
    check 628 "Vnuss" "Vnuss" []
    printfn "ok 628 HEP_OK_TOKEN"
    check 629 "VenusUranuscMercry" "VenusUranuscMercry" []
    printfn "ok 629 HEP_OK_TOKEN"
    check 630 "SatuMercuryrEarthhtn" "SatuMercuryrEarthhtn" []
    printfn "ok 630 HEP_OK_TOKEN"
    check 631 "Ms" "Mercury" []
    printfn "ok 631 HEP_OK_TOKEN"
    check 632 "Jupiter" "NeptuneVnus" []
    printfn "ok 632 HEP_OK_TOKEN"
    check 633 "eJupirter" "MarsMSaturneMercuryrcurypiter" []
    printfn "ok 633 HEP_OK_TOKEN"
    check 634 "MSaturnercury" "MSaturnercury" []
    printfn "ok 634 HEP_OK_TOKEN"
    check 635 "MaNeptune" "MSaturnercury" []
    printfn "ok 635 HEP_OK_TOKEN"
    check 636 "MaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusune" "MSaturnercury" []
    printfn "ok 636 HEP_OK_TOKEN"
    check 637 "Jupitter" "Jupitter" []
    printfn "ok 637 HEP_OK_TOKEN"
    check 638 "MarsMSaturrneMercuryrcurypiter" "MarsMSaturneMercuryrcurypiter" []
    printfn "ok 638 HEP_OK_TOKEN"
    check 639 "Ea" "Earth" []
    printfn "ok 639 HEP_OK_TOKEN"
    check 640 "Vs" "Vs" []
    printfn "ok 640 HEP_OK_TOKEN"
    check 641 "JuMerJuMercurypitercurypiter" "JuMercurypiter" []
    printfn "ok 641 HEP_OK_TOKEN"
    check 642 "VsSatuMercuryrEarthhtn" "Vs" []
    printfn "ok 642 HEP_OK_TOKEN"
    check 643 "Ms" "MarsMSaturneMercuryrcury" []
    printfn "ok 643 HEP_OK_TOKEN"
    check 644 "MSaturnercury" "MEarthSaturnercury" []
    printfn "ok 644 HEP_OK_TOKEN"
    check 645 "upiUranuster" "MSaturnercuryVenusUranuscMercry" []
    printfn "ok 645 HEP_OK_TOKEN"
    check 646 "VenuscMercry" "MarsMSaturneMercuryrcurypiteMaNeptuuner" []
    printfn "ok 646 HEP_OK_TOKEN"
    check 647 "uss" "MarsMSaturrneMercuryrcurypiter" []
    printfn "ok 647 HEP_OK_TOKEN"
    check 648 "Mss" "MarsMSaturneuMercuryrcury" []
    printfn "ok 648 HEP_OK_TOKEN"
    check 649 "Pluto" "Mercury" []
    printfn "ok 649 HEP_OK_TOKEN"
    ()

let chunk0013 () =
    check 650 "uVnMSaturnercuVenusry" "uVnyMSaturnercury" []
    printfn "ok 650 HEP_OK_TOKEN"
    check 651 "SaturEarthhtn" "Jupiter" []
    printfn "ok 651 HEP_OK_TOKEN"
    check 652 "NeptuneVnus" "MarsMSaturneMercuryrcury" []
    printfn "ok 652 HEP_OK_TOKEN"
    check 653 "Neptu" "Neptuu" []
    printfn "ok 653 HEP_OK_TOKEN"
    check 654 "uss" "ss" []
    printfn "ok 654 HEP_OK_TOKEN"
    check 655 "Mercrry" "Mercrry" []
    printfn "ok 655 HEP_OK_TOKEN"
    check 656 "JuMercurypiter" "Mercrry" []
    printfn "ok 656 HEP_OK_TOKEN"
    check 657 "JuJuepiMSatuyterpirter" "JuJuepiMSatuyterpirter" []
    printfn "ok 657 HEP_OK_TOKEN"
    check 658 "uVnMSaturnercuVenusry" "Mercury" []
    printfn "ok 658 HEP_OK_TOKEN"
    check 659 "MaNeptune" "MSMaturnercury" []
    printfn "ok 659 HEP_OK_TOKEN"
    check 660 "Mrcrry" "Mercrry" []
    printfn "ok 660 HEP_OK_TOKEN"
    check 661 "JuMerJuMercurypitercurypiter" "Neptu" []
    printfn "ok 661 HEP_OK_TOKEN"
    check 662 "Mercrry" "VenuscMercry" []
    printfn "ok 662 HEP_OK_TOKEN"
    check 663 "MaMarsMSaturneuMercuryrcurys" "Neptu" []
    printfn "ok 663 HEP_OK_TOKEN"
    check 664 "MarsMSaturneMercuryrcuryPluto" "Mercury" []
    printfn "ok 664 HEP_OK_TOKEN"
    check 665 "MarsMSaturneMercuryrcuryrpiter" "MarsMSaturneMercuryrcurypiter" []
    printfn "ok 665 HEP_OK_TOKEN"
    check 666 "sVeunusVnus" "sVnus" []
    printfn "ok 666 HEP_OK_TOKEN"
    check 667 "MaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusune" "MarsMSaturneMercuryrcurypiter" []
    printfn "ok 667 HEP_OK_TOKEN"
    check 668 "MarsMSaturneMercuryrcurypiter" "JuJuepiMSatuyterpirter" []
    printfn "ok 668 HEP_OK_TOKEN"
    check 669 "uJuMerJuMercurypitercurypiterVnMSaturnercury" "uVnMSaturnercury" []
    printfn "ok 669 HEP_OK_TOKEN"
    check 670 "JupirsVnusr" "JupiVsSatuMercuryrEarthhtnrtuer" []
    printfn "ok 670 HEP_OK_TOKEN"
    check 671 "PlutEa" "Jupirt" []
    printfn "ok 671 HEP_OK_TOKEN"
    check 672 "Jupiter" "VeunMVenuscMercryarsMSaturneMercuryrcuryus" []
    printfn "ok 672 HEP_OK_TOKEN"
    check 673 "Neptune" "Pluto" []
    printfn "ok 673 HEP_OK_TOKEN"
    check 674 "Ms" "VeunusMs" []
    printfn "ok 674 HEP_OK_TOKEN"
    check 675 "Jupiiter" "MaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusune" []
    printfn "ok 675 HEP_OK_TOKEN"
    check 676 "SS" "MSaturnercury" []
    printfn "ok 676 HEP_OK_TOKEN"
    check 677 "MSatuy" "Pluto" []
    printfn "ok 677 HEP_OK_TOKEN"
    check 678 "JupiVsSatuMercuryrEarthhtnrtuer" "Mercry" []
    printfn "ok 678 HEP_OK_TOKEN"
    check 679 "Jeupirter" "Jupiter" []
    printfn "ok 679 HEP_OK_TOKEN"
    check 680 "SaturEarthn" "MVsSatuMercuryrEarthhtnaNeptunUranuse" []
    printfn "ok 680 HEP_OK_TOKEN"
    check 681 "MaMarsMSaturneuMercuryrcurys" "Neptune" []
    printfn "ok 681 HEP_OK_TOKEN"
    check 682 "VenusUranuscMercryMarsMSaturneMercuryrcury" "VenusUranuscMercryMarsMSaturneMercuryrcury" []
    printfn "ok 682 HEP_OK_TOKEN"
    check 683 "uVnus" "MarsMSaturneMercuryrcurypiter" []
    printfn "ok 683 HEP_OK_TOKEN"
    check 684 "sVnuss" "Vnuss" []
    printfn "ok 684 HEP_OK_TOKEN"
    check 685 "VeuNeptuneVnusnus" "Veunus" []
    printfn "ok 685 HEP_OK_TOKEN"
    check 686 "VenusUranuscMercryMarsMSaturneMercuryrcury" "uVnus" []
    printfn "ok 686 HEP_OK_TOKEN"
    check 687 "SaturEarthn" "SaturEarthn" []
    printfn "ok 687 HEP_OK_TOKEN"
    check 688 "Nepttu" "Neptuu" []
    printfn "ok 688 HEP_OK_TOKEN"
    check 689 "VsSatuMercuryrEarthhtn" "MaNepMtune" []
    printfn "ok 689 HEP_OK_TOKEN"
    check 690 "MarsMSaturneMercuryrcurypiter" "Neptuu" []
    printfn "ok 690 HEP_OK_TOKEN"
    check 691 "MSatuy" "Vs" []
    printfn "ok 691 HEP_OK_TOKEN"
    check 692 "MSatuy" "PlutoV" []
    printfn "ok 692 HEP_OK_TOKEN"
    check 693 "VVenus" "Mars" []
    printfn "ok 693 HEP_OK_TOKEN"
    check 694 "uVnryMSaturnercury" "Mercrry" []
    printfn "ok 694 HEP_OK_TOKEN"
    check 695 "VsSatuMercuryrEarthhtnJupiter" "VsSatuMercuryrEarthhhtnJupiter" []
    printfn "ok 695 HEP_OK_TOKEN"
    check 696 "Jupiitier" "Jupiter" []
    printfn "ok 696 HEP_OK_TOKEN"
    check 697 "PtlutE" "PtlutE" []
    printfn "ok 697 HEP_OK_TOKEN"
    check 698 "Jupiitier" "Jupiiter" []
    printfn "ok 698 HEP_OK_TOKEN"
    check 699 "JupNeptuneVnusirter" "JupNeptuneVnurter" []
    printfn "ok 699 HEP_OK_TOKEN"
    ()

let chunk0014 () =
    check 700 "VenuscMercry" "VenuscMercry" []
    printfn "ok 700 HEP_OK_TOKEN"
    check 701 "Neptu" "MarsMSaturneMercuryrcuryPluto" []
    printfn "ok 701 HEP_OK_TOKEN"
    check 702 "JuJpiter" "Jupiter" []
    printfn "ok 702 HEP_OK_TOKEN"
    check 703 "VVenus" "Ms" []
    printfn "ok 703 HEP_OK_TOKEN"
    check 704 "Mercyry" "Mercry" []
    printfn "ok 704 HEP_OK_TOKEN"
    check 705 "MSaturnerScury" "MEarthSaturnercury" []
    printfn "ok 705 HEP_OK_TOKEN"
    check 706 "SaturEarthn" "sMVsSatuMercuryrEarthhtnaNeptunUranuseVeunusVnus" []
    printfn "ok 706 HEP_OK_TOKEN"
    check 707 "Vnuss" "cMercry" []
    printfn "ok 707 HEP_OK_TOKEN"
    check 708 "MSaturneVeunMVenuscMercryarsMSaturneMercuryrcuryusrScury" "MSaturneVeunMVenuscMercryarsMSaturneMercuryrcuryusrScury" []
    printfn "ok 708 HEP_OK_TOKEN"
    check 709 "Vnsus" "Jupiter" []
    printfn "ok 709 HEP_OK_TOKEN"
    check 710 "JupMaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusuneiter" "Jupiter" []
    printfn "ok 710 HEP_OK_TOKEN"
    check 711 "uVnMSaturnercuVenusry" "JupirsVnusr" []
    printfn "ok 711 HEP_OK_TOKEN"
    check 712 "Venus" "sMMars" []
    printfn "ok 712 HEP_OK_TOKEN"
    check 713 "MaNeptunePlutEa" "MaNeptune" []
    printfn "ok 713 HEP_OK_TOKEN"
    check 714 "MarsMSaturneMercuryrScurypitePlutEar" "JuJuepiMSatuyterpirter" []
    printfn "ok 714 HEP_OK_TOKEN"
    check 715 "VsSatuMercuryrEanJupiter" "VsSatuMercuryrEarthhhtnJupiter" []
    printfn "ok 715 HEP_OK_TOKEN"
    check 716 "Mercyry" "MSaturneVeunMVenuscMercryarsMSaturneMercuryrcuryusrScury" []
    printfn "ok 716 HEP_OK_TOKEN"
    check 717 "VeuNeptunMarsMSaturneMercuryrcurypitereVnusnus" "VeuNeptuneVnusnus" []
    printfn "ok 717 HEP_OK_TOKEN"
    check 718 "VVenus" "VVenus" []
    printfn "ok 718 HEP_OK_TOKEN"
    check 719 "uVnyMSaturnercury" "MarsMSaturrneMercuryrcurypiter" []
    printfn "ok 719 HEP_OK_TOKEN"
    check 720 "SaturEarthn" "uss" []
    printfn "ok 720 HEP_OK_TOKEN"
    check 721 "VsSatuMercuryrEarrthhtn" "VsSatuMercuryrEarthhtn" []
    printfn "ok 721 HEP_OK_TOKEN"
    check 722 "VenusUranuscMercryMarsMSaturneMercuryrcury" "Vs" []
    printfn "ok 722 HEP_OK_TOKEN"
    check 723 "VenuscMMarsMSaturneMercuryrcuryercrPlutEa" "VenuscMMarsMSaturneMercuryrcuryercrPlutEa" []
    printfn "ok 723 HEP_OK_TOKEN"
    check 724 "uVnryMSaturnercury" "uVnryMSaturnercury" []
    printfn "ok 724 HEP_OK_TOKEN"
    check 725 "Mrcrry" "Mrcrry" []
    printfn "ok 725 HEP_OK_TOKEN"
    check 726 "Vs" "uVnuss" []
    printfn "ok 726 HEP_OK_TOKEN"
    check 727 "MarsMSaturrneMercuryrcurypiter" "MarsMSaturneMercuryrcuryPluto" []
    printfn "ok 727 HEP_OK_TOKEN"
    check 728 "SS" "SS" []
    printfn "ok 728 HEP_OK_TOKEN"
    check 729 "MarsMtSaturneMercuryrcurypiteMaNeptuuner" "Neptu" []
    printfn "ok 729 HEP_OK_TOKEN"
    check 730 "MSaturnercury" "sMVsSatuMercuryrEarthhtnaNeptunUranuseVeunusVnus" []
    printfn "ok 730 HEP_OK_TOKEN"
    check 731 "MSaturnercurMarsy" "MSaturnercurMarsy" []
    printfn "ok 731 HEP_OK_TOKEN"
    check 732 "Jupiitier" "Saturn" []
    printfn "ok 732 HEP_OK_TOKEN"
    check 733 "MercurrMSaturnercuryy" "MercurMSaturnercuryy" []
    printfn "ok 733 HEP_OK_TOKEN"
    check 734 "sMVsSatuMercuryrEarthhtnaNeptunUranuseVcMercryeunusVnus" "sMVsSatuMercuryrEarthhtnaNeptunUranuseVeunusVnus" []
    printfn "ok 734 HEP_OK_TOKEN"
    check 735 "JupitSaturEarthhtner" "VensVeunusVnuss" []
    printfn "ok 735 HEP_OK_TOKEN"
    check 736 "Uranus" "MarsMSaturneuMercuryrcury" []
    printfn "ok 736 HEP_OK_TOKEN"
    check 737 "MaNeptune" "SaturEahn" []
    printfn "ok 737 HEP_OK_TOKEN"
    check 738 "MSaturnerrcury" "MSaturnercucry" []
    printfn "ok 738 HEP_OK_TOKEN"
    check 739 "SaturEarthhtn" "MarsMSaturrneMercuryrcurypiter" []
    printfn "ok 739 HEP_OK_TOKEN"
    check 740 "sVnJuMercuirypiteruss" "sVnJuMercurypiteruss" []
    printfn "ok 740 HEP_OK_TOKEN"
    check 741 "Neptuu" "Jupiiter" []
    printfn "ok 741 HEP_OK_TOKEN"
    check 742 "Uranurs" "Uranus" []
    printfn "ok 742 HEP_OK_TOKEN"
    check 743 "VVenus" "MarsMSaturrneMercuryrcurypiter" []
    printfn "ok 743 HEP_OK_TOKEN"
    check 744 "JuJuepiMSatuyterpirter" "MaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusune" []
    printfn "ok 744 HEP_OK_TOKEN"
    check 745 "MaNepMtune" "MSaturnercucry" []
    printfn "ok 745 HEP_OK_TOKEN"
    check 746 "uVnMSaturnercuVenusry" "Mercurssy" []
    printfn "ok 746 HEP_OK_TOKEN"
    check 747 "MSMaturnercury" "MSMaturnercury" []
    printfn "ok 747 HEP_OK_TOKEN"
    check 748 "VVs" "VVenus" []
    printfn "ok 748 HEP_OK_TOKEN"
    check 749 "VsSatuMercuryrEarrthhtn" "Vs" []
    printfn "ok 749 HEP_OK_TOKEN"
    ()

let chunk0015 () =
    check 750 "VeuNeptunMarsMSaturneMercuryrcurypitereVnusnus" "MSatuy" []
    printfn "ok 750 HEP_OK_TOKEN"
    check 751 "SaturEarthn" "MuSaturnercurMarsy" []
    printfn "ok 751 HEP_OK_TOKEN"
    check 752 "VenuscMMarsMSaturneMercuryrcuryercrPlutEa" "cMercry" []
    printfn "ok 752 HEP_OK_TOKEN"
    check 753 "JuMerJuMercurypitercypiteJupiiterr" "JuMerJuMercurypitercypiter" []
    printfn "ok 753 HEP_OK_TOKEN"
    check 754 "VsSatuMercuryrEarthhtn" "VsSatuMercuryrEarrthhtn" []
    printfn "ok 754 HEP_OK_TOKEN"
    check 755 "uVnryMSaturnnercury" "uVnryMSaturnercury" []
    printfn "ok 755 HEP_OK_TOKEN"
    check 756 "MarsMSaturneMercuryrcurypiter" "MarsMSaturneMercuryrcuryrpiter" []
    printfn "ok 756 HEP_OK_TOKEN"
    check 757 "MuSatursy" "Mercury" []
    printfn "ok 757 HEP_OK_TOKEN"
    check 758 "sMVsSatuMercuryrEarthhMaNeptuunetnaNeptunUranuseVeunusVnus" "sMVsSatuMercuryrEarthhtnaNeptunUranuseVeunusVnus" []
    printfn "ok 758 HEP_OK_TOKEN"
    check 759 "PlutEa" "MarsMSaturneMercuryrcuryPluto" []
    printfn "ok 759 HEP_OK_TOKEN"
    check 760 "VVs" "upiUranuster" []
    printfn "ok 760 HEP_OK_TOKEN"
    check 761 "Neptu" "SatuMercuryrEarthhtn" []
    printfn "ok 761 HEP_OK_TOKEN"
    check 762 "Jupiitter" "MaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusune" []
    printfn "ok 762 HEP_OK_TOKEN"
    check 763 "MarrsMSaturneMercuryrcurJupirtery" "MarrsMSaturneMercuryrcury" []
    printfn "ok 763 HEP_OK_TOKEN"
    check 764 "Uranurs" "MarsMSaturneMercuryrcurypiter" []
    printfn "ok 764 HEP_OK_TOKEN"
    check 765 "MaMarsMSaturneuMercueryrcurys" "Vs" []
    printfn "ok 765 HEP_OK_TOKEN"
    check 766 "pitter" "rJupiter" []
    printfn "ok 766 HEP_OK_TOKEN"
    check 767 "Mercurssy" "Neptu" []
    printfn "ok 767 HEP_OK_TOKEN"
    check 768 "Mercyry" "JupiVsSatuMercuryrEarthhtnrtuer" []
    printfn "ok 768 HEP_OK_TOKEN"
    check 769 "VenusUranuscMercryMarturnnercuryrcury" "VenusUranuscMercryMarsMSaturneMercuryrcury" []
    printfn "ok 769 HEP_OK_TOKEN"
    check 770 "MSaturnercury" "MarsMSaturrneMercuryrcurypiter" []
    printfn "ok 770 HEP_OK_TOKEN"
    check 771 "uVnryMSaturnercury" "VsSatuMercuryrEarthhtn" []
    printfn "ok 771 HEP_OK_TOKEN"
    check 772 "MarrsMSaturneMercuryrcury" "S" []
    printfn "ok 772 HEP_OK_TOKEN"
    check 773 "pitter" "sVnJuMercurypiteruss" []
    printfn "ok 773 HEP_OK_TOKEN"
    check 774 "Neptune" "MEarthSaturnercury" []
    printfn "ok 774 HEP_OK_TOKEN"
    check 775 "SatuMercuryrEarthhtn" "NJuJpitereptune" []
    printfn "ok 775 HEP_OK_TOKEN"
    check 776 "JupMaNeptVeunMVenuscMercryarsMSaturneMercuryrcMVenusMercurycMercryarsMSaturneMercuryrcuryuryusuneiter" "Jupiter" []
    printfn "ok 776 HEP_OK_TOKEN"
    check 777 "SaturEarthn" "SaturEarthhtn" []
    printfn "ok 777 HEP_OK_TOKEN"
    check 778 "Mars" "Neptu" []
    printfn "ok 778 HEP_OK_TOKEN"
    check 779 "Venus" "ars" []
    printfn "ok 779 HEP_OK_TOKEN"
    check 780 "MVenuscMercryarsMSaturneMercuryrcury" "sVnJuMercurypiteruss" []
    printfn "ok 780 HEP_OK_TOKEN"
    check 781 "Mercuryuss" "Mercury" []
    printfn "ok 781 HEP_OK_TOKEN"
    check 782 "SaturEarthn" "SaturEaMSaturnercuryrthn" []
    printfn "ok 782 HEP_OK_TOKEN"
    check 783 "SaturuaEarthn" "SaturMSaturnerScuryaEarthn" []
    printfn "ok 783 HEP_OK_TOKEN"
    check 784 "VVMSaturnerScuryenus" "MarsMSaturrneMercuryrcurypiter" []
    printfn "ok 784 HEP_OK_TOKEN"
    check 785 "VenuMarssUranuscMercryMarturnnercuryrcury" "VenusUranuscMercryMarsMSaturneMercuryrcury" []
    printfn "ok 785 HEP_OK_TOKEN"
    check 786 "NJuJpitereptJupirsVnusrune" "NJuJpitereptJupirsVnusrune" []
    printfn "ok 786 HEP_OK_TOKEN"
    check 787 "Plluto" "Mercury" []
    printfn "ok 787 HEP_OK_TOKEN"
    check 788 "MuSaturnercurMarsy" "MSaturnercury" []
    printfn "ok 788 HEP_OK_TOKEN"
    check 789 "SaturEarthn" "rJupiter" []
    printfn "ok 789 HEP_OK_TOKEN"
    check 790 "nVnuss" "Vnuss" []
    printfn "ok 790 HEP_OK_TOKEN"
    check 791 "pitter" "pitter" []
    printfn "ok 791 HEP_OK_TOKEN"
    check 792 "Venus" "MJupirsVnusrs" []
    printfn "ok 792 HEP_OK_TOKEN"
    check 793 "lPlutEa" "eJupirter" []
    printfn "ok 793 HEP_OK_TOKEN"
    check 794 "MarsMSaturneMercuryrcuryrSaturn" "MarsMSaturneMercuryrcuryrSaturn" []
    printfn "ok 794 HEP_OK_TOKEN"
    check 795 "Uranus" "S" []
    printfn "ok 795 HEP_OK_TOKEN"
    check 796 "VMaNeptunePlutEas" "VVenus" []
    printfn "ok 796 HEP_OK_TOKEN"
    check 797 "MSaturnerScury" "MuSaturnercurMarsy" []
    printfn "ok 797 HEP_OK_TOKEN"
    check 798 "VsSatuMercuryrEarthhtn" "VsSatuMercuryrEarthhtn" []
    printfn "ok 798 HEP_OK_TOKEN"
    check 799 "JuMerJuMercurypitercypiter" "JuepiMSatuyter" []
    printfn "ok 799 HEP_OK_TOKEN"
    ()

let chunk0016 () =
    check 800 "JuMerJuMercurypitercurypiter" "VsSatuMercuryrEarthhtn" []
    printfn "ok 800 HEP_OK_TOKEN"
    check 801 "aSatturEarthn" "aSaturEarthn" []
    printfn "ok 801 HEP_OK_TOKEN"
    check 802 "MSMaturnercury" "MarsMSaturrneMercuryrcurypiter" []
    printfn "ok 802 HEP_OK_TOKEN"
    check 803 "NJuJpitereptJupirsVnusrune" "SatuMercuryrEarthhtn" []
    printfn "ok 803 HEP_OK_TOKEN"
    check 804 "MarsMSaturrneMercuryrcurypiter" "Mercury" []
    printfn "ok 804 HEP_OK_TOKEN"
    check 805 "PllutVenuscMercry" "Plluto" []
    printfn "ok 805 HEP_OK_TOKEN"
    check 806 "sMVsSatuMercuryrEarthhtnaNeptunUranuseVeunusVnus" "sMVsSatuMercuryrEarthhtnaNeptunUranuseVeunusVnus" []
    printfn "ok 806 HEP_OK_TOKEN"
    check 807 "MaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusune" "JuJuepiMSatuyterpirter" []
    printfn "ok 807 HEP_OK_TOKEN"
    check 808 "Vnssus" "Jupiter" []
    printfn "ok 808 HEP_OK_TOKEN"
    check 809 "Jupirter" "r" []
    printfn "ok 809 HEP_OK_TOKEN"
    check 810 "VsSatuMercuryrEarthhhtnJupiter" "Neptu" []
    printfn "ok 810 HEP_OK_TOKEN"
    check 811 "PlutEa" "PlutEa" []
    printfn "ok 811 HEP_OK_TOKEN"
    check 812 "MarsMSaturneeMercuryrcuryrpSiter" "MarsMSaturneMercuryrcurypiter" []
    printfn "ok 812 HEP_OK_TOKEN"
    check 813 "Juipirter" "uVnus" []
    printfn "ok 813 HEP_OK_TOKEN"
    check 814 "VenuscMercry" "Mercrry" []
    printfn "ok 814 HEP_OK_TOKEN"
    check 815 "uVnryMSaturnercury" "VsSatuMercuryrEanJupiter" []
    printfn "ok 815 HEP_OK_TOKEN"
    check 816 "MaNeptune" "MaNeptune" []
    printfn "ok 816 HEP_OK_TOKEN"
    check 817 "MSaturnercursy" "MSaturJupiitaernercurMarsy" []
    printfn "ok 817 HEP_OK_TOKEN"
    check 818 "JupMaNeptVeunMVenuscMercryarsMSaturneMercuryrcMVenusMercurycMercryarsMSaturneMercuryrcuryuryusuneiter" "VsSatuMercuryrEarthhhtnJupiter" []
    printfn "ok 818 HEP_OK_TOKEN"
    check 819 "uss" "uss" []
    printfn "ok 819 HEP_OK_TOKEN"
    check 820 "MaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusune" "lPlutEa" []
    printfn "ok 820 HEP_OK_TOKEN"
    check 821 "tu" "tu" []
    printfn "ok 821 HEP_OK_TOKEN"
    check 822 "MarsMSaturneMercuryrcurypiter" "MarsMSaturneMercuryuVnyMSaturnercuryrcurypiter" []
    printfn "ok 822 HEP_OK_TOKEN"
    check 823 "uVnus" "VeuNeptunMarsMSaturneMercuryrcurypitereVnusnus" []
    printfn "ok 823 HEP_OK_TOKEN"
    check 824 "MaMarsMSaturneuMercueryrcurys" "VMVsSatuMercuryrEarthhtnaNeptunUranuses" []
    printfn "ok 824 HEP_OK_TOKEN"
    check 825 "uVnMSaturnercury" "MarsMSaeMercuryrcury" []
    printfn "ok 825 HEP_OK_TOKEN"
    check 826 "Juipirter" "MarsMSaturneuMercuryrcury" []
    printfn "ok 826 HEP_OK_TOKEN"
    check 827 "SaturEarnttn" "SaturEarnthhtn" []
    printfn "ok 827 HEP_OK_TOKEN"
    check 828 "MSaturnercury" "MarsMSaturrneMercuryrcuMSaturnercursyrypiter" []
    printfn "ok 828 HEP_OK_TOKEN"
    check 829 "MSaturnercury" "MSatuy" []
    printfn "ok 829 HEP_OK_TOKEN"
    check 830 "Mercyry" "JupNeptuneVnurter" []
    printfn "ok 830 HEP_OK_TOKEN"
    check 831 "MeVMVsSatuMercuryrEarthhtnaNeptunUranusesrcury" "Mercury" []
    printfn "ok 831 HEP_OK_TOKEN"
    check 832 "SaturEarJupirtthhtn" "VeunMVenuscMercryarsMSaturneMercuryrcuryus" []
    printfn "ok 832 HEP_OK_TOKEN"
    check 833 "Jupiiter" "Pluto" []
    printfn "ok 833 HEP_OK_TOKEN"
    check 834 "JupirsVnusr" "Neptu" []
    printfn "ok 834 HEP_OK_TOKEN"
    check 835 "Neputune" "MEarthSaturnercury" []
    printfn "ok 835 HEP_OK_TOKEN"
    check 836 "MaNeptunJuMerJuMercurypitercypiteJupiiterre" "SaturEa" []
    printfn "ok 836 HEP_OK_TOKEN"
    check 837 "VenusUranuscMercryMarsMSaturneMercuryrcury" "uVunus" []
    printfn "ok 837 HEP_OK_TOKEN"
    check 838 "MVenusMercurycMercryarsMSaturneMercuryrcury" "Mercyry" []
    printfn "ok 838 HEP_OK_TOKEN"
    check 839 "NepMercurrMSaturnercuryyttu" "Neptuu" []
    printfn "ok 839 HEP_OK_TOKEN"
    check 840 "Neptuu" "Neptuu" []
    printfn "ok 840 HEP_OK_TOKEN"
    check 841 "SaturuaEarthn" "MSaturnercury" []
    printfn "ok 841 HEP_OK_TOKEN"
    check 842 "SaturEaMSaturnercuryrthn" "SaturEaMSaturnercuryrthn" []
    printfn "ok 842 HEP_OK_TOKEN"
    check 843 "NeptuSatuMercuryrEarthhtn" "Neptu" []
    printfn "ok 843 HEP_OK_TOKEN"
    check 844 "Uranurs" "UranuMercurMSaturnercuryys" []
    printfn "ok 844 HEP_OK_TOKEN"
    check 845 "uVnryMSaturnercury" "VhsSatuMercuryrEarthhtn" []
    printfn "ok 845 HEP_OK_TOKEN"
    check 846 "Pllutlo" "Mercury" []
    printfn "ok 846 HEP_OK_TOKEN"
    check 847 "Neptu" "MuSaturnercurMarsy" []
    printfn "ok 847 HEP_OK_TOKEN"
    check 848 "Mercuryuss" "Venus" []
    printfn "ok 848 HEP_OK_TOKEN"
    check 849 "SaturEarthhcMercrytn" "SaturEarthhtn" []
    printfn "ok 849 HEP_OK_TOKEN"
    ()

let chunk0017 () =
    check 850 "SaturEa" "MercurMSaturnercuryy" []
    printfn "ok 850 HEP_OK_TOKEN"
    check 851 "ssVnuss" "ssVnuss" []
    printfn "ok 851 HEP_OK_TOKEN"
    check 852 "sMVsSatuMercuryrEarthhMaNeptuunetnaNeptunUranuseVeunusVnus" "Venus" []
    printfn "ok 852 HEP_OK_TOKEN"
    check 853 "pitter" "rpJupiter" []
    printfn "ok 853 HEP_OK_TOKEN"
    check 854 "Pllluto" "Mercury" []
    printfn "ok 854 HEP_OK_TOKEN"
    check 855 "aaSaturEarthn" "MVenuscMercryarsMSaturneMercuryrcury" []
    printfn "ok 855 HEP_OK_TOKEN"
    check 856 "JuMcurypiter" "JuMercurypiter" []
    printfn "ok 856 HEP_OK_TOKEN"
    check 857 "uVnMSaturnercuVenusry" "ars" []
    printfn "ok 857 HEP_OK_TOKEN"
    check 858 "MarsMSaturrneMercuryrcuMSaturnercursyrypiter" "MarsMSaturrneMerycuryrcuMSaturnercursyrypiter" []
    printfn "ok 858 HEP_OK_TOKEN"
    check 859 "Neptu" "VenusUranuscMercryMarturnnercuryrcury" []
    printfn "ok 859 HEP_OK_TOKEN"
    check 860 "SaturEarthhttn" "SaturEarthn" []
    printfn "ok 860 HEP_OK_TOKEN"
    check 861 "SatuMercuryrEarthhtn" "SatuMercMJupirsVnusrsrthhtn" []
    printfn "ok 861 HEP_OK_TOKEN"
    check 862 "JupirsVnusr" "uVnMSaturnercuVenusry" []
    printfn "ok 862 HEP_OK_TOKEN"
    check 863 "MaNeptunePlutEa" "MarsMSaturrneMercuryrcurypiter" []
    printfn "ok 863 HEP_OK_TOKEN"
    check 864 "JupNeptuneVMVenusMercurycMercryarsMSaturneMercuryrcurynusirter" "JupNeptuneVnusirter" []
    printfn "ok 864 HEP_OK_TOKEN"
    check 865 "MarsMSaturneMercuryrcurypiteMaNeptuuner" "Mercury" []
    printfn "ok 865 HEP_OK_TOKEN"
    check 866 "SaturEarrthhttn" "SaturEarrthhttn" []
    printfn "ok 866 HEP_OK_TOKEN"
    check 867 "SatturEarthn" "MaNeptune" []
    printfn "ok 867 HEP_OK_TOKEN"
    check 868 "Mercury" "Neptu" []
    printfn "ok 868 HEP_OK_TOKEN"
    check 869 "SatuVsrEarthn" "Jupiitier" []
    printfn "ok 869 HEP_OK_TOKEN"
    check 870 "MrcrrysVeunusVnus" "MrcrrysVeunusVnus" []
    printfn "ok 870 HEP_OK_TOKEN"
    check 871 "MarsMtSaturneMercuryrcurypiteMaNeptuuner" "yuVnyMSaturnercury" []
    printfn "ok 871 HEP_OK_TOKEN"
    check 872 "Usranus" "Jupiter" []
    printfn "ok 872 HEP_OK_TOKEN"
    check 873 "MarsMSaturneuMercuryrcury" "MarsMSaturneuMercuryrcury" []
    printfn "ok 873 HEP_OK_TOKEN"
    check 874 "VsSatuMerrcuryrEarthhtn" "VsSatuMercuryrEarthhtn" []
    printfn "ok 874 HEP_OK_TOKEN"
    check 875 "uVnMSaturnercuVenusry" "Plluto" []
    printfn "ok 875 HEP_OK_TOKEN"
    check 876 "Jupititer" "Jupititer" []
    printfn "ok 876 HEP_OK_TOKEN"
    check 877 "MSatuy" "yuVnyMSaturnercury" []
    printfn "ok 877 HEP_OK_TOKEN"
    check 878 "sMMars" "VVs" []
    printfn "ok 878 HEP_OK_TOKEN"
    check 879 "uJuMerJuMercurypitercurypiterVnMSaturnMaMarsMSaturneuMercueryrcurysercury" "uVnMSaurnercury" []
    printfn "ok 879 HEP_OK_TOKEN"
    check 880 "sVnJuMercuuirypiteruss" "sVnJuMercurypiteruss" []
    printfn "ok 880 HEP_OK_TOKEN"
    check 881 "MarsMSaturneMerMcuryrcuryPluto" "Mercury" []
    printfn "ok 881 HEP_OK_TOKEN"
    check 882 "MarsMSaturneMerMcauryrcuryPluto" "Mercury" []
    printfn "ok 882 HEP_OK_TOKEN"
    check 883 "Neptu" "Vnssus" []
    printfn "ok 883 HEP_OK_TOKEN"
    check 884 "sVnJuMercurypiteruss" "aSaturEarthn" []
    printfn "ok 884 HEP_OK_TOKEN"
    check 885 "VsSatuMercury" "VsSatuMercuryrEarthEahtn" []
    printfn "ok 885 HEP_OK_TOKEN"
    check 886 "SaturEarthhhtn" "SaturEarthhtn" []
    printfn "ok 886 HEP_OK_TOKEN"
    check 887 "MarrsMSaturneMercuryrcurJupirter" "MarrsMSaturneMercuryrcurJupirtery" []
    printfn "ok 887 HEP_OK_TOKEN"
    check 888 "cMercPllutVenuscMercryy" "cMercMry" []
    printfn "ok 888 HEP_OK_TOKEN"
    check 889 "Mercrcrry" "Merrcrry" []
    printfn "ok 889 HEP_OK_TOKEN"
    check 890 "cMercry" "SaturEaMSaturnercuryrthn" []
    printfn "ok 890 HEP_OK_TOKEN"
    check 891 "PlutVenuscMMarsMSaturneMercuryrcuryercrPlutEao" "Pluto" []
    printfn "ok 891 HEP_OK_TOKEN"
    check 892 "VenusUranuscMercryMaMaNeptunJuMerJuMeVnusteJupiiterrercury" "VenusUranuscMercryMaMaNeptunJuMerJuMeVnusteJupiiterrercury" []
    printfn "ok 892 HEP_OK_TOKEN"
    check 893 "Neptu" "JuMcurypiter" []
    printfn "ok 893 HEP_OK_TOKEN"
    check 894 "SS" "r" []
    printfn "ok 894 HEP_OK_TOKEN"
    check 895 "JupirsVnusr" "uVnMSaturnMaNeptuuneercuVenusry" []
    printfn "ok 895 HEP_OK_TOKEN"
    check 896 "NVVMSaturnerScuryenuseptu" "Vnssus" []
    printfn "ok 896 HEP_OK_TOKEN"
    check 897 "pittper" "pittper" []
    printfn "ok 897 HEP_OK_TOKEN"
    check 898 "JupiVsSatuMercuryrEarthhtnrtuer" "MEarthSaturnercury" []
    printfn "ok 898 HEP_OK_TOKEN"
    check 899 "PlutEa" "SaturMSaturnerScuryaEarthn" []
    printfn "ok 899 HEP_OK_TOKEN"
    ()

let chunk0018 () =
    check 900 "NVVuMSaturnerScuryenuseptu" "NVVMSaturnerScuryenuseptu" []
    printfn "ok 900 HEP_OK_TOKEN"
    check 901 "MuStatuy" "MSatuy" []
    printfn "ok 901 HEP_OK_TOKEN"
    check 902 "MSaturnerccury" "MEarthSaturnercury" []
    printfn "ok 902 HEP_OK_TOKEN"
    check 903 "cMercPllutVenEarcryy" "cMercPllutVenuscMercryy" []
    printfn "ok 903 HEP_OK_TOKEN"
    check 904 "Jupiitier" "Juppiter" []
    printfn "ok 904 HEP_OK_TOKEN"
    check 905 "VsSatuMerrcuryrEaarthhtn" "VsSatuMercuryrEarthhtn" []
    printfn "ok 905 HEP_OK_TOKEN"
    check 906 "SaturEarrathn" "Earth" []
    printfn "ok 906 HEP_OK_TOKEN"
    check 907 "Uranurs" "MarsMSaturneMerMcuryrcuryPluto" []
    printfn "ok 907 HEP_OK_TOKEN"
    check 908 "MSaturnerScury" "NeptMarsMSaturneeMercuryrcuryrpSiteruu" []
    printfn "ok 908 HEP_OK_TOKEN"
    check 909 "auaSaturEarthn" "MVenuscMercryarsMSaturneMercuryrcury" []
    printfn "ok 909 HEP_OK_TOKEN"
    check 910 "sVnJuMercurypiteruss" "sVnJuMercurypiteruss" []
    printfn "ok 910 HEP_OK_TOKEN"
    check 911 "MarsMSaturneMpercuryrScurypitePlutEar" "MaNeptunJuMerJuMercurypitercypiteJupiiterre" []
    printfn "ok 911 HEP_OK_TOKEN"
    check 912 "Mss" "MarsMSatMurneuMercuryrcury" []
    printfn "ok 912 HEP_OK_TOKEN"
    check 913 "MSaturnercucry" "MSMaturnercury" []
    printfn "ok 913 HEP_OK_TOKEN"
    check 914 "SatulPlurtEaruaEarthn" "SaturuaEarthn" []
    printfn "ok 914 HEP_OK_TOKEN"
    check 915 "MSaturJupiitaernercurMarsy" "MuSaturnercurMarsy" []
    printfn "ok 915 HEP_OK_TOKEN"
    check 916 "MarsMSMSaturnercurMarsyaturneMercuryrcuryPluto" "Mercury" []
    printfn "ok 916 HEP_OK_TOKEN"
    check 917 "Jupititer" "JupiUranusterupititer" []
    printfn "ok 917 HEP_OK_TOKEN"
    check 918 "MercurrMSaturnercuryy" "Jupiter" []
    printfn "ok 918 HEP_OK_TOKEN"
    check 919 "VsSatuMerrcuryrEarthhtn" "uVnMSaturnMaNeptuuneercuVenusry" []
    printfn "ok 919 HEP_OK_TOKEN"
    check 920 "VsSaSaturEarrathnMerrcuryrEarthhtn" "uVnMSaturnMaNeptuuneercuVenusry" []
    printfn "ok 920 HEP_OK_TOKEN"
    check 921 "MarsMSaturneMpercuryrScurypitePrlutEar" "MaNeptunJuMerJuMercurypitercypiteJupiiterre" []
    printfn "ok 921 HEP_OK_TOKEN"
    check 922 "SaturEarrathn" "V" []
    printfn "ok 922 HEP_OK_TOKEN"
    check 923 "MaNepMtune" "JuJuepiMSatuyterpirterpitter" []
    printfn "ok 923 HEP_OK_TOKEN"
    check 924 "VenuscMMarsMSaturneMercuryrcuryercrPlutEa" "PlutVenuscMMarsMSaturneMercuryrcuryercrPlutEao" []
    printfn "ok 924 HEP_OK_TOKEN"
    check 925 "VsSatuMerrcuryrEaarthMuSatursyhtn" "VsSatuMercuryrEarthhtn" []
    printfn "ok 925 HEP_OK_TOKEN"
    check 926 "MarsMSaturneMVsSatuMercuryrEarthhhtnJupiterercuryrcurypiter" "MarsMSaturneMercuryrcurypiter" []
    printfn "ok 926 HEP_OK_TOKEN"
    check 927 "SatuMhercuryrEarthhtn" "SatuMhercuryrEthhtn" []
    printfn "ok 927 HEP_OK_TOKEN"
    check 928 "JupiitierSatulPlurtEaruaEarthn" "Santurn" []
    printfn "ok 928 HEP_OK_TOKEN"
    check 929 "MJuMcurypiterSaturnercucry" "MSMaturnercury" []
    printfn "ok 929 HEP_OK_TOKEN"
    check 930 "JuepiMSatuyter" "JuepiMSatuyter" []
    printfn "ok 930 HEP_OK_TOKEN"
    check 931 "MSatuy" "uVnus" []
    printfn "ok 931 HEP_OK_TOKEN"
    check 932 "auaSaturEarthn" "JupiitierSatulPlurtEaruaEarthn" []
    printfn "ok 932 HEP_OK_TOKEN"
    check 933 "MaNeptVeunMVenusccMercryarsMSaturneMercuryrcuryusune" "MaNeptVeunMVenusccMercryarsMSaturneMercuryrcuryusune" []
    printfn "ok 933 HEP_OK_TOKEN"
    check 934 "Jupiter" "VeunMVenuscMercryarsMSaturyus" []
    printfn "ok 934 HEP_OK_TOKEN"
    check 935 "JupirsVnusr" "uVnMSJuMerJuMercurypitercypiteJupiiterraturnMaNeptuuneercuVenusry" []
    printfn "ok 935 HEP_OK_TOKEN"
    check 936 "MarsMSaturneMercuryrcurypiter" "MarsMSaturneMercuryrcurypaSaturEarthnitMercrryer" []
    printfn "ok 936 HEP_OK_TOKEN"
    check 937 "VnssMarrsMSaturneMercuryrcuryus" "Vnssus" []
    printfn "ok 937 HEP_OK_TOKEN"
    check 938 "tpitMarsMSaturneMpercuryrScurypitePlutEarter" "sVnJuMercurypiteruss" []
    printfn "ok 938 HEP_OK_TOKEN"
    check 939 "MaNeMarsMSMSaturnercurMarsyaturneMercuryrcuryPlutoptune" "MaNeptunePlutEa" []
    printfn "ok 939 HEP_OK_TOKEN"
    check 940 "MaaNepMtune" "sMVsSatuMercuryrEarthhtnaNeptunUranuseVeunusVnus" []
    printfn "ok 940 HEP_OK_TOKEN"
    check 941 "pittper" "pitrtper" []
    printfn "ok 941 HEP_OK_TOKEN"
    check 942 "Nepttu" "uVunus" []
    printfn "ok 942 HEP_OK_TOKEN"
    check 943 "NeptuSaEarthhtn" "NeplPlutEaPlllutou" []
    printfn "ok 943 HEP_OK_TOKEN"
    check 944 "uVnrySaturEaMSaturnercuryrthncury" "uVnryMSaturnercury" []
    printfn "ok 944 HEP_OK_TOKEN"
    check 945 "SaturEarnttn" "Jupiitier" []
    printfn "ok 945 HEP_OK_TOKEN"
    check 946 "MarsMSaturneeMercuryrcuryrpSiter" "MarsMSaturneMercuryrcurSypiter" []
    printfn "ok 946 HEP_OK_TOKEN"
    check 947 "Ea" "cMercPllutVenEarcryy" []
    printfn "ok 947 HEP_OK_TOKEN"
    check 948 "MarsMSMSaturnercurMarsyaturneMercuryrcury" "MarsMSMSaturnercurMarsyaturneMercuryrcuryPluto" []
    printfn "ok 948 HEP_OK_TOKEN"
    check 949 "SaturEarthn" "SaturEaJupiUranusterMSaturnercuryrthn" []
    printfn "ok 949 HEP_OK_TOKEN"
    ()

let chunk0019 () =
    check 950 "MuSatursy" "MarsMSaturneuMercuryrcury" []
    printfn "ok 950 HEP_OK_TOKEN"
    check 951 "VsSatuMercuryrEarrthhtnJuepiMSatuyter" "JuepiMSatuyter" []
    printfn "ok 951 HEP_OK_TOKEN"
    check 952 "MSatuy" "yuVnyMrSaturnercury" []
    printfn "ok 952 HEP_OK_TOKEN"
    check 953 "MarsMSaturneMercuryrcurypiteMaNeptuuner" "MercMury" []
    printfn "ok 953 HEP_OK_TOKEN"
    check 954 "Jupirter" "MaNeptuune" []
    printfn "ok 954 HEP_OK_TOKEN"
    check 955 "Mercyry" "MaNeptunJuMerJuMercurypitercypiteJupiiterre" []
    printfn "ok 955 HEP_OK_TOKEN"
    check 956 "VsSatuMercuryrEarthhtn" "VsSatuMercuryrEarrthhNeputunetn" []
    printfn "ok 956 HEP_OK_TOKEN"
    check 957 "MarsMSMSaturnercurMarsyaturMarsMSaturneMercuryrcurypiteMaNeptuunerneMercuryrcuryPluto" "MarsMSMSaturnercurMarsyaturneMercuryrcury" []
    printfn "ok 957 HEP_OK_TOKEN"
    check 958 "NepMercurrMSaturnercuryyttu" "rpJupiter" []
    printfn "ok 958 HEP_OK_TOKEN"
    check 959 "VsSatuMercuryrEarrthhtn" "MarrsMSaturneMercuryrcury" []
    printfn "ok 959 HEP_OK_TOKEN"
    check 960 "Jupirter" "uss" []
    printfn "ok 960 HEP_OK_TOKEN"
    check 961 "VnssusNeptuu" "pitterNeptuMSaturneVeunMVenuscMercryarsMSaturneMercuryrcuryusrScuryu" []
    printfn "ok 961 HEP_OK_TOKEN"
    check 962 "MarsMSaturneMpercuryrScurypitePlutEar" "VenuMarssUranuscMerccryMarturnnercuryrcury" []
    printfn "ok 962 HEP_OK_TOKEN"
    check 963 "JupNeptuneVnusirter" "MarrsMSaturneMercuryrcury" []
    printfn "ok 963 HEP_OK_TOKEN"
    check 964 "sMVsSatuMercuryrEarthhMaNeptuunMaNeptVeunMVenusccMercryarsMSaturneMercuryrcuryusuneetnaNeptunUranuseVeunusVnus" "MarsMSaturneMercuryrcurypaSaturEarthnitMercrryer" []
    printfn "ok 964 HEP_OK_TOKEN"
    check 965 "JuJuepiMSatuyterpirterpitter" "Jupiter" []
    printfn "ok 965 HEP_OK_TOKEN"
    check 966 "MarsMSaturrneMercuryrcurypiter" "VsSatuMercuryrEarthhhtnJupiter" []
    printfn "ok 966 HEP_OK_TOKEN"
    check 967 "JuMercurypiter" "JVsSatuMercuryrEarthEahtnuMercurypiter" []
    printfn "ok 967 HEP_OK_TOKEN"
    check 968 "NeptuSaEarthhtn" "MarsMSaturneMercuryrcuryPluto" []
    printfn "ok 968 HEP_OK_TOKEN"
    check 969 "JuepiMSatuyteVenuMarssUranuscMerccryMarturnnercuryrcury" "JuepiMSatuyter" []
    printfn "ok 969 HEP_OK_TOKEN"
    check 970 "NVVuMSaturnerScuryenuseptu" "NVVuMSaturnerScuryenuseptu" []
    printfn "ok 970 HEP_OK_TOKEN"
    check 971 "uss" "ssVnJuVeuNeptuneVnusnusMercuuirypiterusss" []
    printfn "ok 971 HEP_OK_TOKEN"
    check 972 "Jupr" "NeptuneVnus" []
    printfn "ok 972 HEP_OK_TOKEN"
    check 973 "Venus" "NepMercurrMSaturnercuryyttu" []
    printfn "ok 973 HEP_OK_TOKEN"
    check 974 "McMercrySatuy" "PlutuVnMSaturnercuryoV" []
    printfn "ok 974 HEP_OK_TOKEN"
    ()

[<EntryPoint>]
let main _ =
    chunk0000 ()
    chunk0001 ()
    chunk0002 ()
    chunk0003 ()
    chunk0004 ()
    chunk0005 ()
    chunk0006 ()
    chunk0007 ()
    chunk0008 ()
    chunk0009 ()
    chunk0010 ()
    chunk0011 ()
    chunk0012 ()
    chunk0013 ()
    chunk0014 ()
    chunk0015 ()
    chunk0016 ()
    chunk0017 ()
    chunk0018 ()
    chunk0019 ()
    printfn "OK"
    0
