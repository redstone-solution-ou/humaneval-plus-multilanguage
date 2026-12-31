module Main (main) where

import Solution
import Control.Monad (unless, when)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

check :: Int -> String -> String -> [String] -> IO ()
check c planet1 planet2 expected = do
  let result = bf planet1 planet2
  unless (result == expected) $ do
    hPutStrLn stderr ("case " ++ show c ++ ": got " ++ show result ++ ", expected " ++ show expected)
    exitFailure

chunk0000 :: IO ()
chunk0000 = do
  check 0 "Jupiter" "Neptune" ["Saturn", "Uranus"]
  putStrLn "ok 0 HEP_OK_TOKEN"
  check 1 "Earth" "Mercury" ["Venus"]
  putStrLn "ok 1 HEP_OK_TOKEN"
  check 2 "Mercury" "Uranus" ["Venus", "Earth", "Mars", "Jupiter", "Saturn"]
  putStrLn "ok 2 HEP_OK_TOKEN"
  check 3 "Neptune" "Venus" ["Earth", "Mars", "Jupiter", "Saturn", "Uranus"]
  putStrLn "ok 3 HEP_OK_TOKEN"
  check 4 "Earth" "Earth" []
  putStrLn "ok 4 HEP_OK_TOKEN"
  check 5 "Mars" "Earth" []
  putStrLn "ok 5 HEP_OK_TOKEN"
  check 6 "Jupiter" "Makemake" []
  putStrLn "ok 6 HEP_OK_TOKEN"
  check 7 "Neptune" "Mercury" ["Venus", "Earth", "Mars", "Jupiter", "Saturn", "Uranus"]
  putStrLn "ok 7 HEP_OK_TOKEN"
  check 8 "Jupiter" "Mars" []
  putStrLn "ok 8 HEP_OK_TOKEN"
  check 9 "Mercury" "Saturn" ["Venus", "Earth", "Mars", "Jupiter"]
  putStrLn "ok 9 HEP_OK_TOKEN"
  check 10 "Pluto" "Mars" []
  putStrLn "ok 10 HEP_OK_TOKEN"
  check 11 "Mercury" "Venus" []
  putStrLn "ok 11 HEP_OK_TOKEN"
  check 12 "Neptune" "Saturn" ["Uranus"]
  putStrLn "ok 12 HEP_OK_TOKEN"
  check 13 "Earth" "Neptune" ["Mars", "Jupiter", "Saturn", "Uranus"]
  putStrLn "ok 13 HEP_OK_TOKEN"
  check 14 "Uranus" "Jupiter" ["Saturn"]
  putStrLn "ok 14 HEP_OK_TOKEN"
  check 15 "Mercury" "Neptune" ["Venus", "Earth", "Mars", "Jupiter", "Saturn", "Uranus"]
  putStrLn "ok 15 HEP_OK_TOKEN"
  check 16 "Venus" "Mars" ["Earth"]
  putStrLn "ok 16 HEP_OK_TOKEN"
  check 17 "NeptunMarse" "MeurJupitery" []
  putStrLn "ok 17 HEP_OK_TOKEN"
  check 18 "MercuNeptunMarsery" "Neptune" []
  putStrLn "ok 18 HEP_OK_TOKEN"
  check 19 "Mercury" "Mercury" []
  putStrLn "ok 19 HEP_OK_TOKEN"
  check 20 "MercuNeptunMarsery" "Mars" []
  putStrLn "ok 20 HEP_OK_TOKEN"
  check 21 "" "NeptuMarsn" []
  putStrLn "ok 21 HEP_OK_TOKEN"
  check 22 "Pluto" "Earth" []
  putStrLn "ok 22 HEP_OK_TOKEN"
  check 23 "rn" "Sturn" []
  putStrLn "ok 23 HEP_OK_TOKEN"
  check 24 "ury" "Mercrury" []
  putStrLn "ok 24 HEP_OK_TOKEN"
  check 25 "Mar" "Mar" []
  putStrLn "ok 25 HEP_OK_TOKEN"
  check 26 "Earth" "MerVenuscury" []
  putStrLn "ok 26 HEP_OK_TOKEN"
  check 27 "rnth" "Earath" []
  putStrLn "ok 27 HEP_OK_TOKEN"
  check 28 "Pluto" "Earath" []
  putStrLn "ok 28 HEP_OK_TOKEN"
  check 29 "" "NepntuMarsn" []
  putStrLn "ok 29 HEP_OK_TOKEN"
  check 30 "Pluto" "UranusEarth" []
  putStrLn "ok 30 HEP_OK_TOKEN"
  check 31 "Pluto" "Pluto" []
  putStrLn "ok 31 HEP_OK_TOKEN"
  check 32 "Sturn" "Sturn" []
  putStrLn "ok 32 HEP_OK_TOKEN"
  check 33 "UranusEarth" "Pluto" []
  putStrLn "ok 33 HEP_OK_TOKEN"
  check 34 "UranusEarth" "Mars" []
  putStrLn "ok 34 HEP_OK_TOKEN"
  check 35 "xrON" "Mars" []
  putStrLn "ok 35 HEP_OK_TOKEN"
  check 36 "Puluto" "Pluto" []
  putStrLn "ok 36 HEP_OK_TOKEN"
  check 37 "NeptunePluto" "UrntVenushranusEarth" []
  putStrLn "ok 37 HEP_OK_TOKEN"
  check 38 "rnth" "MeurJupitery" []
  putStrLn "ok 38 HEP_OK_TOKEN"
  check 39 "Mars" "s" []
  putStrLn "ok 39 HEP_OK_TOKEN"
  check 40 "tJupiter" "Mars" []
  putStrLn "ok 40 HEP_OK_TOKEN"
  check 41 "rnth" "rntPlutoh" []
  putStrLn "ok 41 HEP_OK_TOKEN"
  check 42 "rnthh" "UrntVenushraMercurynusEarth" []
  putStrLn "ok 42 HEP_OK_TOKEN"
  check 43 "Plo" "Pluto" []
  putStrLn "ok 43 HEP_OK_TOKEN"
  check 44 "Puluto" "Earath" []
  putStrLn "ok 44 HEP_OK_TOKEN"
  check 45 "Venus" "MaNepntuMarsnrs" []
  putStrLn "ok 45 HEP_OK_TOKEN"
  check 46 "Plsuto" "Pluto" []
  putStrLn "ok 46 HEP_OK_TOKEN"
  check 47 "Venus" "UranusEarth" []
  putStrLn "ok 47 HEP_OK_TOKEN"
  check 48 "Saturn" "Saturn" []
  putStrLn "ok 48 HEP_OK_TOKEN"
  check 49 "uSturnPuluto" "rntPlutohuSturn" []
  putStrLn "ok 49 HEP_OK_TOKEN"

chunk0001 :: IO ()
chunk0001 = do
  check 50 "sMaNepntuMarsnrs" "s" []
  putStrLn "ok 50 HEP_OK_TOKEN"
  check 51 "Neptune" "Neptune" []
  putStrLn "ok 51 HEP_OK_TOKEN"
  check 52 "Mercrury" "MarstJupiter" []
  putStrLn "ok 52 HEP_OK_TOKEN"
  check 53 "Sturn" "MarstJupiterSturn" []
  putStrLn "ok 53 HEP_OK_TOKEN"
  check 54 "" "NepntueMarsn" []
  putStrLn "ok 54 HEP_OK_TOKEN"
  check 55 "aMars" "s" []
  putStrLn "ok 55 HEP_OK_TOKEN"
  check 56 "NeptunMarse" "s" []
  putStrLn "ok 56 HEP_OK_TOKEN"
  check 57 "Earath" "Puluto" []
  putStrLn "ok 57 HEP_OK_TOKEN"
  check 58 "NepPlutontueMarsn" "NepntueMarsn" []
  putStrLn "ok 58 HEP_OK_TOKEN"
  check 59 "NeptunMarse" "NepntuMarsn" []
  putStrLn "ok 59 HEP_OK_TOKEN"
  check 60 "ss" "s" []
  putStrLn "ok 60 HEP_OK_TOKEN"
  check 61 "MarMr" "Mar" []
  putStrLn "ok 61 HEP_OK_TOKEN"
  check 62 "PuluMercruryo" "Earath" []
  putStrLn "ok 62 HEP_OK_TOKEN"
  check 63 "NepntueMarsn" "NepntueMarsn" []
  putStrLn "ok 63 HEP_OK_TOKEN"
  check 64 "Pluto" "Plutuo" []
  putStrLn "ok 64 HEP_OK_TOKEN"
  check 65 "NepPlutontueMarsn" "NepPlutontueMarsn" []
  putStrLn "ok 65 HEP_OK_TOKEN"
  check 66 "Neptuneuto" "NeptunePluto" []
  putStrLn "ok 66 HEP_OK_TOKEN"
  check 67 "Pluto" "PMars" []
  putStrLn "ok 67 HEP_OK_TOKEN"
  check 68 "Pluto" "PMPPNepntuMarsnars" []
  putStrLn "ok 68 HEP_OK_TOKEN"
  check 69 "MPlutuoercury" "Mercury" []
  putStrLn "ok 69 HEP_OK_TOKEN"
  check 70 "JupUranuser" "Mars" []
  putStrLn "ok 70 HEP_OK_TOKEN"
  check 71 "EartMeurJupiteryh" "Mercury" []
  putStrLn "ok 71 HEP_OK_TOKEN"
  check 72 "Pluto" "tEarth" []
  putStrLn "ok 72 HEP_OK_TOKEN"
  check 73 "Sturn" "MarstJupiterSturnxrON" []
  putStrLn "ok 73 HEP_OK_TOKEN"
  check 74 "lPluto" "lPluto" []
  putStrLn "ok 74 HEP_OK_TOKEN"
  check 75 "MPlutuoercury" "MPlutuoPulutoury" []
  putStrLn "ok 75 HEP_OK_TOKEN"
  check 76 "Pululto" "Pululto" []
  putStrLn "ok 76 HEP_OK_TOKEN"
  check 77 "tJupiter" "PlsutoMars" []
  putStrLn "ok 77 HEP_OK_TOKEN"
  check 78 "Earth" "NeptuPulultone" []
  putStrLn "ok 78 HEP_OK_TOKEN"
  check 79 "tJupiterMercurPMPPNepntuMarsnars" "tJupiterMercury" []
  putStrLn "ok 79 HEP_OK_TOKEN"
  check 80 "UrntVenushraMercurynusEarth" "UrntVenushraMercurynusEarth" []
  putStrLn "ok 80 HEP_OK_TOKEN"
  check 81 "" "EarthPuluMercruryo" []
  putStrLn "ok 81 HEP_OK_TOKEN"
  check 82 "PlutoaMars" "Pluto" []
  putStrLn "ok 82 HEP_OK_TOKEN"
  check 83 "rntPlutohuSturn" "uSturnPuluto" []
  putStrLn "ok 83 HEP_OK_TOKEN"
  check 84 "JupUranuser" "ars" []
  putStrLn "ok 84 HEP_OK_TOKEN"
  check 85 "aMarMMarMrr" "aMar" []
  putStrLn "ok 85 HEP_OK_TOKEN"
  check 86 "Pluto" "MarMr" []
  putStrLn "ok 86 HEP_OK_TOKEN"
  check 87 "Mar" "Neptune" []
  putStrLn "ok 87 HEP_OK_TOKEN"
  check 88 "PxrONlutto" "tEarth" []
  putStrLn "ok 88 HEP_OK_TOKEN"
  check 89 "urMarstJupiterSturnxrONy" "Mercrury" []
  putStrLn "ok 89 HEP_OK_TOKEN"
  check 90 "Earrth" "MerVVenusenuscuruy" []
  putStrLn "ok 90 HEP_OK_TOKEN"
  check 91 "cMerc" "cMerc" []
  putStrLn "ok 91 HEP_OK_TOKEN"
  check 92 "rn" "SaturnStur" []
  putStrLn "ok 92 HEP_OK_TOKEN"
  check 93 "Mercruy" "MarsteJupiter" []
  putStrLn "ok 93 HEP_OK_TOKEN"
  check 94 "Mrnercury" "Mrnercury" []
  putStrLn "ok 94 HEP_OK_TOKEN"
  check 95 "MarsteJuer" "MarsteJupite" []
  putStrLn "ok 95 HEP_OK_TOKEN"
  check 96 "Earth" "NeptuPulultonne" []
  putStrLn "ok 96 HEP_OK_TOKEN"
  check 97 "Earth" "Sturn" []
  putStrLn "ok 97 HEP_OK_TOKEN"
  check 98 "Earth" "Mercy" []
  putStrLn "ok 98 HEP_OK_TOKEN"
  check 99 "MeruVVenusnuscuruy" "MeruVVen" []
  putStrLn "ok 99 HEP_OK_TOKEN"

chunk0002 :: IO ()
chunk0002 = do
  check 100 "Mars" "Neptune" ["Jupiter", "Saturn", "Uranus"]
  putStrLn "ok 100 HEP_OK_TOKEN"
  check 101 "Saturn" "Mercury" ["Venus", "Earth", "Mars", "Jupiter"]
  putStrLn "ok 101 HEP_OK_TOKEN"
  check 102 "Jupiter" "Venus" ["Earth", "Mars"]
  putStrLn "ok 102 HEP_OK_TOKEN"
  check 103 "Jupiter" "Jupiter" []
  putStrLn "ok 103 HEP_OK_TOKEN"
  check 104 "Jupi" "Jupiter" []
  putStrLn "ok 104 HEP_OK_TOKEN"
  check 105 "Meurcury" "Jupiter" []
  putStrLn "ok 105 HEP_OK_TOKEN"
  check 106 "PUranuslMeurcuryuto" "PUranusluto" []
  putStrLn "ok 106 HEP_OK_TOKEN"
  check 107 "Jupiter" "Veneus" []
  putStrLn "ok 107 HEP_OK_TOKEN"
  check 108 "Jupi" "Jiter" []
  putStrLn "ok 108 HEP_OK_TOKEN"
  check 109 "Pluto" "uto" []
  putStrLn "ok 109 HEP_OK_TOKEN"
  check 110 "EaMercuryh" "Pluto" []
  putStrLn "ok 110 HEP_OK_TOKEN"
  check 111 "PUranuslMeurcuryuto" "PUranuJiterury" []
  putStrLn "ok 111 HEP_OK_TOKEN"
  check 112 "uto" "JupitJupiterer" []
  putStrLn "ok 112 HEP_OK_TOKEN"
  check 113 "MeVenusrcury" "PUranusluto" []
  putStrLn "ok 113 HEP_OK_TOKEN"
  check 114 "Jupi" "J" []
  putStrLn "ok 114 HEP_OK_TOKEN"
  check 115 "MeVenusrcurNeptuney" "MeVenusrcurNeptuney" []
  putStrLn "ok 115 HEP_OK_TOKEN"
  check 116 "PUranuslMeurcuryuto" "PUranu" []
  putStrLn "ok 116 HEP_OK_TOKEN"
  check 117 "Jupi" "Uranus" []
  putStrLn "ok 117 HEP_OK_TOKEN"
  check 118 "MeVenusrcurNeptuney" "s" []
  putStrLn "ok 118 HEP_OK_TOKEN"
  check 119 "PUranusluto" "Mars" []
  putStrLn "ok 119 HEP_OK_TOKEN"
  check 120 "uto" "uto" []
  putStrLn "ok 120 HEP_OK_TOKEN"
  check 121 "Venues" "Venus" []
  putStrLn "ok 121 HEP_OK_TOKEN"
  check 122 "Merry" "Mercury" []
  putStrLn "ok 122 HEP_OK_TOKEN"
  check 123 "VeMeurcurynues" "Venus" []
  putStrLn "ok 123 HEP_OK_TOKEN"
  check 124 "JJupiterupiter" "Vensus" []
  putStrLn "ok 124 HEP_OK_TOKEN"
  check 125 "PUranu" "Jupi" []
  putStrLn "ok 125 HEP_OK_TOKEN"
  check 126 "Venus" "Venues" []
  putStrLn "ok 126 HEP_OK_TOKEN"
  check 127 "UrasnUus" "Jupiter" []
  putStrLn "ok 127 HEP_OK_TOKEN"
  check 128 "Venus" "MeVenusrcurNeptuneyMercury" []
  putStrLn "ok 128 HEP_OK_TOKEN"
  check 129 "UUranus" "Jiter" []
  putStrLn "ok 129 HEP_OK_TOKEN"
  check 130 "Mercury" "MMercury" []
  putStrLn "ok 130 HEP_OK_TOKEN"
  check 131 "VeMeurcurynues" "Plut" []
  putStrLn "ok 131 HEP_OK_TOKEN"
  check 132 "MMercur" "MMercur" []
  putStrLn "ok 132 HEP_OK_TOKEN"
  check 133 "Neptne" "Neptune" []
  putStrLn "ok 133 HEP_OK_TOKEN"
  check 134 "Venues" "MeurcuryVensus" []
  putStrLn "ok 134 HEP_OK_TOKEN"
  check 135 "Veneu" "Jiter" []
  putStrLn "ok 135 HEP_OK_TOKEN"
  check 136 "MeVenusrcury" "Vensus" []
  putStrLn "ok 136 HEP_OK_TOKEN"
  check 137 "Venus" "MeVenusrcury" []
  putStrLn "ok 137 HEP_OK_TOKEN"
  check 138 "uotoPlut" "utoPlut" []
  putStrLn "ok 138 HEP_OK_TOKEN"
  check 139 "JuVeMeurcurynuespi" "J" []
  putStrLn "ok 139 HEP_OK_TOKEN"
  check 140 "JuVeMeurcurynuespi" "MMercury" []
  putStrLn "ok 140 HEP_OK_TOKEN"
  check 141 "Mercury" "MrerMcury" []
  putStrLn "ok 141 HEP_OK_TOKEN"
  check 142 "Uranus" "Pluto" []
  putStrLn "ok 142 HEP_OK_TOKEN"
  check 143 "JupiutJupiterer" "JupiutJupiterer" []
  putStrLn "ok 143 HEP_OK_TOKEN"
  check 144 "Meuyrccury" "Meurcury" []
  putStrLn "ok 144 HEP_OK_TOKEN"
  check 145 "Mercury" "MJiterercury" []
  putStrLn "ok 145 HEP_OK_TOKEN"
  check 146 "JupitJupiterer" "Jupupiterer" []
  putStrLn "ok 146 HEP_OK_TOKEN"
  check 147 "s" "Jupi" []
  putStrLn "ok 147 HEP_OK_TOKEN"
  check 148 "Merry" "MeVenusrcurNeptuney" []
  putStrLn "ok 148 HEP_OK_TOKEN"
  check 149 "PlMeuyrccuryu" "Pluto" []
  putStrLn "ok 149 HEP_OK_TOKEN"

chunk0003 :: IO ()
chunk0003 = do
  check 150 "PUranuslMeurcurryuto" "PUranuJiterury" []
  putStrLn "ok 150 HEP_OK_TOKEN"
  check 151 "PlMeuyrcPUranucuryu" "uto" []
  putStrLn "ok 151 HEP_OK_TOKEN"
  check 152 "MMercury" "MMercury" []
  putStrLn "ok 152 HEP_OK_TOKEN"
  check 153 "MeVenusrcurNeptuney" "Pluto" []
  putStrLn "ok 153 HEP_OK_TOKEN"
  check 154 "MeVenusrcurNeptuneyMercury" "MeVenusrcurNeptuney" []
  putStrLn "ok 154 HEP_OK_TOKEN"
  check 155 "MeurcuryVensus" "MeurcuryVensus" []
  putStrLn "ok 155 HEP_OK_TOKEN"
  check 156 "Jiter" "Mercury" []
  putStrLn "ok 156 HEP_OK_TOKEN"
  check 157 "Plut" "J" []
  putStrLn "ok 157 HEP_OK_TOKEN"
  check 158 "Satuurn" "Saturn" []
  putStrLn "ok 158 HEP_OK_TOKEN"
  check 159 "MMercury" "JuVeMeurcurynuespi" []
  putStrLn "ok 159 HEP_OK_TOKEN"
  check 160 "MJSatuurniterercuryPUranuslMeurcuryuto" "MJSatuurniterercuryPUranuslMeurcuryuto" []
  putStrLn "ok 160 HEP_OK_TOKEN"
  check 161 "JupMercuryiutJupiterer" "JupiutJupiterer" []
  putStrLn "ok 161 HEP_OK_TOKEN"
  check 162 "s" "JupiMerry" []
  putStrLn "ok 162 HEP_OK_TOKEN"
  check 163 "JupiMerry" "JupiMerry" []
  putStrLn "ok 163 HEP_OK_TOKEN"
  check 164 "JMJSatuurniterercuryPUranuslMeurcuryuto" "Jupi" []
  putStrLn "ok 164 HEP_OK_TOKEN"
  check 165 "NpepteunVeneus" "J" []
  putStrLn "ok 165 HEP_OK_TOKEN"
  check 166 "MeVenusrcury" "PUranJMJSatuurniterercuryPUranuslMeurcuryrutousluto" []
  putStrLn "ok 166 HEP_OK_TOKEN"
  check 167 "uotoPlPut" "utoPlut" []
  putStrLn "ok 167 HEP_OK_TOKEN"
  check 168 "Jiter" "Jiter" []
  putStrLn "ok 168 HEP_OK_TOKEN"
  check 169 "ss" "J" []
  putStrLn "ok 169 HEP_OK_TOKEN"
  check 170 "Uranus" "Uranus" []
  putStrLn "ok 170 HEP_OK_TOKEN"
  check 171 "Veneu" "Veneu" []
  putStrLn "ok 171 HEP_OK_TOKEN"
  check 172 "PUranu" "MercuryJupi" []
  putStrLn "ok 172 HEP_OK_TOKEN"
  check 173 "utSatuurno" "utoo" []
  putStrLn "ok 173 HEP_OK_TOKEN"
  check 174 "Venues" "MeMMercMury" []
  putStrLn "ok 174 HEP_OK_TOKEN"
  check 175 "Veneu" "PUranusluto" []
  putStrLn "ok 175 HEP_OK_TOKEN"
  check 176 "Plut" "Pluto" []
  putStrLn "ok 176 HEP_OK_TOKEN"
  check 177 "Vensus" "MeVenusrcury" []
  putStrLn "ok 177 HEP_OK_TOKEN"
  check 178 "JMJSatuurniterercuryMeurcuryVensusPUranuslMeurcuryuto" "s" []
  putStrLn "ok 178 HEP_OK_TOKEN"
  check 179 "PUranusluto" "PtUranusluto" []
  putStrLn "ok 179 HEP_OK_TOKEN"
  check 180 "UUranus" "s" []
  putStrLn "ok 180 HEP_OK_TOKEN"
  check 181 "MeMMercMury" "VenuJupMercuryiutJupiterers" []
  putStrLn "ok 181 HEP_OK_TOKEN"
  check 182 "Jite" "Jiter" []
  putStrLn "ok 182 HEP_OK_TOKEN"
  check 183 "NppepteunVeneus" "NpepteunVeneus" []
  putStrLn "ok 183 HEP_OK_TOKEN"
  check 184 "Plut" "JJupiter" []
  putStrLn "ok 184 HEP_OK_TOKEN"
  check 185 "Meuyrccury" "s" []
  putStrLn "ok 185 HEP_OK_TOKEN"
  check 186 "Jupiter" "Venuus" []
  putStrLn "ok 186 HEP_OK_TOKEN"
  check 187 "JupJupiteriter" "Jupiter" []
  putStrLn "ok 187 HEP_OK_TOKEN"
  check 188 "Earth" "MercSaturnury" []
  putStrLn "ok 188 HEP_OK_TOKEN"
  check 189 "Neptne" "MMercur" []
  putStrLn "ok 189 HEP_OK_TOKEN"
  check 190 "Jiter" "Venuus" []
  putStrLn "ok 190 HEP_OK_TOKEN"
  check 191 "JupJupiteriter" "MMercury" []
  putStrLn "ok 191 HEP_OK_TOKEN"
  check 192 "Pluto" "Earrth" []
  putStrLn "ok 192 HEP_OK_TOKEN"
  check 193 "JupJupiteriter" "UrasnUus" []
  putStrLn "ok 193 HEP_OK_TOKEN"
  check 194 "pNeptne" "MMercur" []
  putStrLn "ok 194 HEP_OK_TOKEN"
  check 195 "eVenues" "Venus" []
  putStrLn "ok 195 HEP_OK_TOKEN"
  check 196 "s" "s" []
  putStrLn "ok 196 HEP_OK_TOKEN"
  check 197 "MrerMcury" "Venus" []
  putStrLn "ok 197 HEP_OK_TOKEN"
  check 198 "MJSatuurniterercuryPUranuslMeurcuryuto" "PUrJJupiterupiteranu" []
  putStrLn "ok 198 HEP_OK_TOKEN"
  check 199 "MeVenusrcMercuryJupiurNeptuney" "Pluto" []
  putStrLn "ok 199 HEP_OK_TOKEN"

chunk0004 :: IO ()
chunk0004 = do
  check 200 "PlMeuyrcPUranucuryu" "MeVenusrcurNeptuneyMercury" []
  putStrLn "ok 200 HEP_OK_TOKEN"
  check 201 "PUrJJupiterupiteranu" "ss" []
  putStrLn "ok 201 HEP_OK_TOKEN"
  check 202 "eVenues" "eVenues" []
  putStrLn "ok 202 HEP_OK_TOKEN"
  check 203 "rMerry" "MercuMeVenusrcurNeptuneyry" []
  putStrLn "ok 203 HEP_OK_TOKEN"
  check 204 "JupJiter" "MJiterercury" []
  putStrLn "ok 204 HEP_OK_TOKEN"
  check 205 "PUrannu" "PUranu" []
  putStrLn "ok 205 HEP_OK_TOKEN"
  check 206 "Mars" "uotoPlPut" []
  putStrLn "ok 206 HEP_OK_TOKEN"
  check 207 "utSatunurno" "utoo" []
  putStrLn "ok 207 HEP_OK_TOKEN"
  check 208 "VeneNpepteunVeneusu" "Veneu" []
  putStrLn "ok 208 HEP_OK_TOKEN"
  check 209 "Mas" "MarMs" []
  putStrLn "ok 209 HEP_OK_TOKEN"
  check 210 "rMerSaturnry" "P" []
  putStrLn "ok 210 HEP_OK_TOKEN"
  check 211 "SatPUranusVenuJupMercuryiutJupiterersJMJSatuurniterercuryPUranuslMeurcuryutolutourn" "Mercury" []
  putStrLn "ok 211 HEP_OK_TOKEN"
  check 212 "JupJiter" "JupJiter" []
  putStrLn "ok 212 HEP_OK_TOKEN"
  check 213 "PUrannu" "PUrPlutoanu" []
  putStrLn "ok 213 HEP_OK_TOKEN"
  check 214 "PUrVeneuJJupiterupiteranuotoPlutu" "MJSatuurniterercuryPUranuslMeurcuryuto" []
  putStrLn "ok 214 HEP_OK_TOKEN"
  check 215 "MarMs" "JupitJupiterer" []
  putStrLn "ok 215 HEP_OK_TOKEN"
  check 216 "NppeepteunVeneus" "NppepteunVeneus" []
  putStrLn "ok 216 HEP_OK_TOKEN"
  check 217 "Mars" "Mars" []
  putStrLn "ok 217 HEP_OK_TOKEN"
  check 218 "JupJtiter" "JupJiter" []
  putStrLn "ok 218 HEP_OK_TOKEN"
  check 219 "JuVeMeurcurynuespiVenuus" "JuVeMeurcurynuespiVenuus" []
  putStrLn "ok 219 HEP_OK_TOKEN"
  check 220 "VeMeurcurynues" "lut" []
  putStrLn "ok 220 HEP_OK_TOKEN"
  check 221 "MeVenusrcurNeptuneyMercury" "Mercury" []
  putStrLn "ok 221 HEP_OK_TOKEN"
  check 222 "MMercury" "JuVeMeurcurynruespi" []
  putStrLn "ok 222 HEP_OK_TOKEN"
  check 223 "Jiter" "JitPUranuslMeurcuryutoJer" []
  putStrLn "ok 223 HEP_OK_TOKEN"
  check 224 "Vensus" "MeVenuotoPlPutusrcury" []
  putStrLn "ok 224 HEP_OK_TOKEN"
  check 225 "UPUranuJiteruryMarMsranus" "UPUranuJiteruryMarMsranus" []
  putStrLn "ok 225 HEP_OK_TOKEN"
  check 226 "MUrasnUus" "JMJSatuurniterercuryMeurcuryVensusPUranuslMeurcuryuto" []
  putStrLn "ok 226 HEP_OK_TOKEN"
  check 227 "JJupiter" "Pluto" []
  putStrLn "ok 227 HEP_OK_TOKEN"
  check 228 "Meurcuury" "Meurcury" []
  putStrLn "ok 228 HEP_OK_TOKEN"
  check 229 "Saturn" "Venus" ["Earth", "Mars", "Jupiter"]
  putStrLn "ok 229 HEP_OK_TOKEN"
  check 230 "PUranuslMeurMMercuryryuto" "PUranuslMeurcuryuto" []
  putStrLn "ok 230 HEP_OK_TOKEN"
  check 231 "JitPUranuslMeurcuryutoJer" "uotoPlPut" []
  putStrLn "ok 231 HEP_OK_TOKEN"
  check 232 "PtUranursluto" "JMJSatuurniterercuryPUranuslMueurcuryuto" []
  putStrLn "ok 232 HEP_OK_TOKEN"
  check 233 "Satuurn" "Satuurn" []
  putStrLn "ok 233 HEP_OK_TOKEN"
  check 234 "Maas" "MMercur" []
  putStrLn "ok 234 HEP_OK_TOKEN"
  check 235 "eVenues" "eVen" []
  putStrLn "ok 235 HEP_OK_TOKEN"
  check 236 "PlMeuyrccuryPu" "Pluto" []
  putStrLn "ok 236 HEP_OK_TOKEN"
  check 237 "MercuMeVenusrurNeptuneyry" "MercuMeVenusrcurNeptuneyry" []
  putStrLn "ok 237 HEP_OK_TOKEN"
  check 238 "JitPUranuslMeurcuryutoJer" "Vensus" []
  putStrLn "ok 238 HEP_OK_TOKEN"
  check 239 "Venus" "MeMMercMury" []
  putStrLn "ok 239 HEP_OK_TOKEN"
  check 240 "NppepteunVeneus" "NppepteunVeneus" []
  putStrLn "ok 240 HEP_OK_TOKEN"
  check 241 "pNeptne" "Jiter" []
  putStrLn "ok 241 HEP_OK_TOKEN"
  check 242 "JupiMerry" "Vensus" []
  putStrLn "ok 242 HEP_OK_TOKEN"
  check 243 "Jupi" "JuPtUranurslutoi" []
  putStrLn "ok 243 HEP_OK_TOKEN"
  check 244 "JMJSatuurniterercuryPUranuslMeurcuryuto" "JMJSatuurniterercuryPUranuslMeurcuryuto" []
  putStrLn "ok 244 HEP_OK_TOKEN"
  check 245 "Venus" "rMerry" []
  putStrLn "ok 245 HEP_OK_TOKEN"
  check 246 "UPUranuJiteruryMarMsranus" "UPUranuJPUrannuiteruryMarMsranus" []
  putStrLn "ok 246 HEP_OK_TOKEN"
  check 247 "Venus" "Venus" []
  putStrLn "ok 247 HEP_OK_TOKEN"
  check 248 "Pluo" "Pluto" []
  putStrLn "ok 248 HEP_OK_TOKEN"
  check 249 "MMerMMercurcury" "VeMeurcEarthurynues" []
  putStrLn "ok 249 HEP_OK_TOKEN"

chunk0005 :: IO ()
chunk0005 = do
  check 250 "uto" "UPUranuJiteruryMarMsranus" []
  putStrLn "ok 250 HEP_OK_TOKEN"
  check 251 "Jupi" "PUrJJupitrupiteranu" []
  putStrLn "ok 251 HEP_OK_TOKEN"
  check 252 "JupJupiteriMrerMcuryter" "JupJupiteriter" []
  putStrLn "ok 252 HEP_OK_TOKEN"
  check 253 "utoo" "MeVenuotoPlPutusrcury" []
  putStrLn "ok 253 HEP_OK_TOKEN"
  check 254 "VenuPluts" "MeMMercMury" []
  putStrLn "ok 254 HEP_OK_TOKEN"
  check 255 "PlMeuyrcPUranucuryu" "uuto" []
  putStrLn "ok 255 HEP_OK_TOKEN"
  check 256 "JupJtiter" "Pluto" []
  putStrLn "ok 256 HEP_OK_TOKEN"
  check 257 "MeVenusrcury" "MeVenusJupiutJupitererrcury" []
  putStrLn "ok 257 HEP_OK_TOKEN"
  check 258 "VeJMJSatuurniterercuryMeurcuryVeneurcuryutous" "Plut" []
  putStrLn "ok 258 HEP_OK_TOKEN"
  check 259 "UUranus" "Vensus" []
  putStrLn "ok 259 HEP_OK_TOKEN"
  check 260 "JJupiteruMercuryJupipiter" "JJupiterupiter" []
  putStrLn "ok 260 HEP_OK_TOKEN"
  check 261 "VenuJupMercuryiutJupiterers" "MeVenJJupiterusrcMercuryJupiurNeptuney" []
  putStrLn "ok 261 HEP_OK_TOKEN"
  check 262 "utSatuurno" "utSatuurno" []
  putStrLn "ok 262 HEP_OK_TOKEN"
  check 263 "Jupi" "PtUranusluto" []
  putStrLn "ok 263 HEP_OK_TOKEN"
  check 264 "Jupiter" "Vs" []
  putStrLn "ok 264 HEP_OK_TOKEN"
  check 265 "utoo" "NppepteunVeneus" []
  putStrLn "ok 265 HEP_OK_TOKEN"
  check 266 "JuVeMeurcurynuespi" "UrasnUus" []
  putStrLn "ok 266 HEP_OK_TOKEN"
  check 267 "PlMeuyrccuryPu" "Pluo" []
  putStrLn "ok 267 HEP_OK_TOKEN"
  check 268 "Mercury" "MeVenuotoPlPutusrcury" []
  putStrLn "ok 268 HEP_OK_TOKEN"
  check 269 "uuto" "uotoPlPut" []
  putStrLn "ok 269 HEP_OK_TOKEN"
  check 270 "PlMeuycPUranucury" "PlMeuycPUranucuryu" []
  putStrLn "ok 270 HEP_OK_TOKEN"
  check 271 "utSatunurno" "Pluo" []
  putStrLn "ok 271 HEP_OK_TOKEN"
  check 272 "uuto" "MercSaturnury" []
  putStrLn "ok 272 HEP_OK_TOKEN"
  check 273 "MercSatucrnury" "MercSaturnury" []
  putStrLn "ok 273 HEP_OK_TOKEN"
  check 274 "JJupiteruMercuryJupipiter" "JJupiteruMercuryJupipiter" []
  putStrLn "ok 274 HEP_OK_TOKEN"
  check 275 "JJupiteruJMercuryJupipiter" "JJupiteruMercuryJupipiter" []
  putStrLn "ok 275 HEP_OK_TOKEN"
  check 276 "s" "JuJupiterpiter" []
  putStrLn "ok 276 HEP_OK_TOKEN"
  check 277 "Venuus" "Venuus" []
  putStrLn "ok 277 HEP_OK_TOKEN"
  check 278 "MeVenusrcurNeptuney" "MeVenusrcurNeptuMeVenuotoPlPutusrcuryney" []
  putStrLn "ok 278 HEP_OK_TOKEN"
  check 279 "Venuees" "MeMMercMury" []
  putStrLn "ok 279 HEP_OK_TOKEN"
  check 280 "uotoPlut" "Satuurn" []
  putStrLn "ok 280 HEP_OK_TOKEN"
  check 281 "Neptune" "NNeptune" []
  putStrLn "ok 281 HEP_OK_TOKEN"
  check 282 "PUranuUPUranuJiteruryMarMsranus" "PUranu" []
  putStrLn "ok 282 HEP_OK_TOKEN"
  check 283 "Venus" "rMery" []
  putStrLn "ok 283 HEP_OK_TOKEN"
  check 284 "Jupitreer" "Jupitrer" []
  putStrLn "ok 284 HEP_OK_TOKEN"
  check 285 "rMerSaturnry" "NpepteunVeneus" []
  putStrLn "ok 285 HEP_OK_TOKEN"
  check 286 "JuVeMeurcurynuespiVenuus" "utSatunurno" []
  putStrLn "ok 286 HEP_OK_TOKEN"
  check 287 "PMeurcuurytUrano" "PMeurcuurytUranursluto" []
  putStrLn "ok 287 HEP_OK_TOKEN"
  check 288 "s" "PUrJJupiterupiteranu" []
  putStrLn "ok 288 HEP_OK_TOKEN"
  check 289 "eVenues" "MercuMeVenusrcurNeptuneyry" []
  putStrLn "ok 289 HEP_OK_TOKEN"
  check 290 "MeVenusrncury" "MeVenusrcury" []
  putStrLn "ok 290 HEP_OK_TOKEN"
  check 291 "JupJiter" "JupJiterMeVenusrcury" []
  putStrLn "ok 291 HEP_OK_TOKEN"
  check 292 "Plutoo" "Earth" []
  putStrLn "ok 292 HEP_OK_TOKEN"
  check 293 "pNeptne" "Mercury" []
  putStrLn "ok 293 HEP_OK_TOKEN"
  check 294 "uotoPlut" "Vensus" []
  putStrLn "ok 294 HEP_OK_TOKEN"
  check 295 "VeMJSatuurniterercuryPUranuslMeurcuryutoMeurcurynues" "lut" []
  putStrLn "ok 295 HEP_OK_TOKEN"
  check 296 "ss" "Jupi" []
  putStrLn "ok 296 HEP_OK_TOKEN"
  check 297 "uuto" "uuto" []
  putStrLn "ok 297 HEP_OK_TOKEN"
  check 298 "PUMJSatuurniterernuuslMeurcuryutoranu" "PUMJSatuurniterercuryPUranuuslMeurcuryutoranu" []
  putStrLn "ok 298 HEP_OK_TOKEN"
  check 299 "rMetuneturnry" "rMerSaNeptuneturnry" []
  putStrLn "ok 299 HEP_OK_TOKEN"

chunk0006 :: IO ()
chunk0006 = do
  check 300 "MercuMeVenusrccurNeptuneyry" "MercuMeVenusrcurNeptuneyry" []
  putStrLn "ok 300 HEP_OK_TOKEN"
  check 301 "Maas" "VVeneu" []
  putStrLn "ok 301 HEP_OK_TOKEN"
  check 302 "MarMs" "Mars" []
  putStrLn "ok 302 HEP_OK_TOKEN"
  check 303 "MMeurcuryVensusPlMeuycPUranucuryu" "PlMeuyrccuryPu" []
  putStrLn "ok 303 HEP_OK_TOKEN"
  check 304 "Veneu" "JiterVenuus" []
  putStrLn "ok 304 HEP_OK_TOKEN"
  check 305 "MeVenuotoPloPutusrcury" "MeVenuotoPlPutusrcury" []
  putStrLn "ok 305 HEP_OK_TOKEN"
  check 306 "Mercury" "MyJiterercury" []
  putStrLn "ok 306 HEP_OK_TOKEN"
  check 307 "MeVenusrcury" "MMercury" []
  putStrLn "ok 307 HEP_OK_TOKEN"
  check 308 "oPlu" "uto" []
  putStrLn "ok 308 HEP_OK_TOKEN"
  check 309 "NppepteMMercuryunVeneus" "NppepteunVeneus" []
  putStrLn "ok 309 HEP_OK_TOKEN"
  check 310 "PUMJSatuurniterernuuslMeurcuryutoranu" "PUMJSatuurnuryPUranuuslMeurcuryutoranu" []
  putStrLn "ok 310 HEP_OK_TOKEN"
  check 311 "PUrJ" "ss" []
  putStrLn "ok 311 HEP_OK_TOKEN"
  check 312 "PUranusluto" "MeVenusrcury" []
  putStrLn "ok 312 HEP_OK_TOKEN"
  check 313 "MercuMeVenusrcurNeptuneyry" "JupeiMerry" []
  putStrLn "ok 313 HEP_OK_TOKEN"
  check 314 "VeJMJSatuurniterercuryMeurcuryVeneurcuryutous" "VeJMJSatuurniterercuryMeurcuryVeneurcuryutous" []
  putStrLn "ok 314 HEP_OK_TOKEN"
  check 315 "VeMeurcurynues" "Pllut" []
  putStrLn "ok 315 HEP_OK_TOKEN"
  check 316 "Mury" "JJupiteruMercuryJupipiter" []
  putStrLn "ok 316 HEP_OK_TOKEN"
  check 317 "Uranus" "M" []
  putStrLn "ok 317 HEP_OK_TOKEN"
  check 318 "Merry" "PUranJMJSatuurniterercuryPUranuslMeurcuryrutousluto" []
  putStrLn "ok 318 HEP_OK_TOKEN"
  check 319 "Mury" "JMJSatuurniterercuryPUranuslMeurcuryuto" []
  putStrLn "ok 319 HEP_OK_TOKEN"
  check 320 "Meuyrccury" "eurccury" []
  putStrLn "ok 320 HEP_OK_TOKEN"
  check 321 "VeMeurcusrynues" "VeMeurcurynues" []
  putStrLn "ok 321 HEP_OK_TOKEN"
  check 322 "rMerry" "PlutMury" []
  putStrLn "ok 322 HEP_OK_TOKEN"
  check 323 "Plutoo" "Pluto" []
  putStrLn "ok 323 HEP_OK_TOKEN"
  check 324 "MJiterercury" "MJiterercury" []
  putStrLn "ok 324 HEP_OK_TOKEN"
  check 325 "PluPto" "Pluto" []
  putStrLn "ok 325 HEP_OK_TOKEN"
  check 326 "JJupiteriuJMercuryJupipiter" "JJupiteriuJMercuryJupipiter" []
  putStrLn "ok 326 HEP_OK_TOKEN"
  check 327 "MuPlutoory" "JMJSatuurniterercuryPUranuslMeurcuryuto" []
  putStrLn "ok 327 HEP_OK_TOKEN"
  check 328 "VeMeurcEarthurynues" "MMerMMercurceury" []
  putStrLn "ok 328 HEP_OK_TOKEN"
  check 329 "PUrJJupitrupiteranu" "VenPUrVeneuJJupiterupiteranuotoPlutuus" []
  putStrLn "ok 329 HEP_OK_TOKEN"
  check 330 "JiterVenus" "Venues" []
  putStrLn "ok 330 HEP_OK_TOKEN"
  check 331 "VenuPluts" "Saturn" []
  putStrLn "ok 331 HEP_OK_TOKEN"
  check 332 "Pllut" "Earth" []
  putStrLn "ok 332 HEP_OK_TOKEN"
  check 333 "Mury" "Jiter" []
  putStrLn "ok 333 HEP_OK_TOKEN"
  check 334 "UPUranuJiteruryMarMsranMus" "UPUranuJiteruryMarMsranMus" []
  putStrLn "ok 334 HEP_OK_TOKEN"
  check 335 "MeVVenusrcury" "MeVenusrcury" []
  putStrLn "ok 335 HEP_OK_TOKEN"
  check 336 "utSatJiterunurno" "MercuMeVenusrcurNeptuneyry" []
  putStrLn "ok 336 HEP_OK_TOKEN"
  check 337 "Meuyrccury" "MeVenusrcurNeptuneyMercury" []
  putStrLn "ok 337 HEP_OK_TOKEN"
  check 338 "s" "PUrJJupitePUrVeneuJJupiterupiteranuotoPJluturupiteranu" []
  putStrLn "ok 338 HEP_OK_TOKEN"
  check 339 "PlMeuycPUranucury" "PMeurcuurytUranursluto" []
  putStrLn "ok 339 HEP_OK_TOKEN"
  check 340 "Neptuune" "Neptuune" []
  putStrLn "ok 340 HEP_OK_TOKEN"
  check 341 "PUranuslMeurcuerryutoJupiter" "PUranuslMeurcuerryutoJupiter" []
  putStrLn "ok 341 HEP_OK_TOKEN"
  check 342 "VenPUrVMerryeneuJJupiterupiteranuotoPlutuus" "VenPUrVMerryeneuJJupiterupiteranuotoPlutuus" []
  putStrLn "ok 342 HEP_OK_TOKEN"
  check 343 "JupiMerrry" "JupiMerry" []
  putStrLn "ok 343 HEP_OK_TOKEN"
  check 344 "PUrVeneuJJupiterupiteranuotoPlutu" "uuto" []
  putStrLn "ok 344 HEP_OK_TOKEN"
  check 345 "Mury" "JJupiteruMerer" []
  putStrLn "ok 345 HEP_OK_TOKEN"
  check 346 "PUranusluto" "JupitJupiJupiutJupitererterer" []
  putStrLn "ok 346 HEP_OK_TOKEN"
  check 347 "JupitePlutor" "JupitePlutor" []
  putStrLn "ok 347 HEP_OK_TOKEN"
  check 348 "Neptune" "" []
  putStrLn "ok 348 HEP_OK_TOKEN"
  check 349 "eVenues" "Jiter" []
  putStrLn "ok 349 HEP_OK_TOKEN"

chunk0007 :: IO ()
chunk0007 = do
  check 350 "rMetuneturnry" "PUrPlutoanu" []
  putStrLn "ok 350 HEP_OK_TOKEN"
  check 351 "JuVeMMeVenusrcurNeptuneyeu" "MMercury" []
  putStrLn "ok 351 HEP_OK_TOKEN"
  check 352 "UPUranrMsranMus" "UPUranuJiteruryMarMsranMus" []
  putStrLn "ok 352 HEP_OK_TOKEN"
  check 353 "MeurcuryMVensus" "MeuurcuryMVensus" []
  putStrLn "ok 353 HEP_OK_TOKEN"
  check 354 "PUMJSatuurnuryPUranuuslMeurcuryutoranu" "lut" []
  putStrLn "ok 354 HEP_OK_TOKEN"
  check 355 "PUranuslMeurcurryuto" "PUVeMJSatuurniterercuryPUranuslMeurcuryutoMeurcurynuesranuJiterury" []
  putStrLn "ok 355 HEP_OK_TOKEN"
  check 356 "Mrry" "Mry" []
  putStrLn "ok 356 HEP_OK_TOKEN"
  check 357 "MeVenusrcury" "MeVenusrcury" []
  putStrLn "ok 357 HEP_OK_TOKEN"
  check 358 "pNeptpne" "MMercur" []
  putStrLn "ok 358 HEP_OK_TOKEN"
  check 359 "MeVenusrcurNeptuney" "MeVeneVenuesuotoPlPutusrcury" []
  putStrLn "ok 359 HEP_OK_TOKEN"
  check 360 "PUranuslMeurcuerryutoJupiter" "PUranuslMeurcuerryutoJJJupiteruMererer" []
  putStrLn "ok 360 HEP_OK_TOKEN"
  check 361 "PtUranurNppeepteunVeneusto" "PtUranursluto" []
  putStrLn "ok 361 HEP_OK_TOKEN"
  check 362 "JupitEarrthJupiterer" "Jupupiterer" []
  putStrLn "ok 362 HEP_OK_TOKEN"
  check 363 "VenuPlJuVeMeMJSatuurniterercuryPUranuslMeurcuryutourcurynuespiuts" "VenuPlJuVeMeurcurynuespiuts" []
  putStrLn "ok 363 HEP_OK_TOKEN"
  check 364 "VenuJupJupiterers" "VenuJupMercuryiutJupiterers" []
  putStrLn "ok 364 HEP_OK_TOKEN"
  check 365 "PlMeuyrcPUranucuryulut" "lut" []
  putStrLn "ok 365 HEP_OK_TOKEN"
  check 366 "J" "J" []
  putStrLn "ok 366 HEP_OK_TOKEN"
  check 367 "uPUranuslMeurcurryutouto" "uotoPlPut" []
  putStrLn "ok 367 HEP_OK_TOKEN"
  check 368 "SaturUPUranuJPUrannuiteruryMarMsranusn" "Venus" []
  putStrLn "ok 368 HEP_OK_TOKEN"
  check 369 "UUranMuPlutooryus" "Vensus" []
  putStrLn "ok 369 HEP_OK_TOKEN"
  check 370 "PUrJJupitrupiteranu" "PUrJJupitrupiteranu" []
  putStrLn "ok 370 HEP_OK_TOKEN"
  check 371 "JMJSaVenuJupJupitererstuurnieurPUrannucuryuto" "JMJSatuurnieurPUrannucuryuto" []
  putStrLn "ok 371 HEP_OK_TOKEN"
  check 372 "MeurcuryMVensus" "Veneu" []
  putStrLn "ok 372 HEP_OK_TOKEN"
  check 373 "rMury" "JJupiteruMercuryJupipiter" []
  putStrLn "ok 373 HEP_OK_TOKEN"
  check 374 "utSatuuPUranuslMeurcuerryutoJJJupiteruMerererrno" "utSatuurno" []
  putStrLn "ok 374 HEP_OK_TOKEN"
  check 375 "Jiteir" "Jiter" []
  putStrLn "ok 375 HEP_OK_TOKEN"
  check 376 "JupJtiteer" "JupJiter" []
  putStrLn "ok 376 HEP_OK_TOKEN"
  check 377 "MercuMeVenusrurNeputuneyry" "MercuMeVenusrcurNeptuneyry" []
  putStrLn "ok 377 HEP_OK_TOKEN"
  check 378 "Jupitreer" "VeJMJSatuurniterercuryMeurcuryVeneurcuryutous" []
  putStrLn "ok 378 HEP_OK_TOKEN"
  check 379 "MMerMMercurcury" "VeMeurcEartluthurynues" []
  putStrLn "ok 379 HEP_OK_TOKEN"
  check 380 "JJJiteirupiteruJMercuryPUranuJupipiter" "JJJiteirupiteruJMercuryJupipiter" []
  putStrLn "ok 380 HEP_OK_TOKEN"
  check 381 "JMJSaVenuJupJupitererstuurnieurPUrannucuryuto" "Plutoo" []
  putStrLn "ok 381 HEP_OK_TOKEN"
  check 382 "PiUranuJiterury" "PUranuJiterury" []
  putStrLn "ok 382 HEP_OK_TOKEN"
  check 383 "rMerry" "PlutMurrMerSaNeptuneturnry" []
  putStrLn "ok 383 HEP_OK_TOKEN"
  check 384 "VePUranuJiterurysus" "Vensus" []
  putStrLn "ok 384 HEP_OK_TOKEN"
  check 385 "MeurcuryMVensus" "MeurcuryMVensus" []
  putStrLn "ok 385 HEP_OK_TOKEN"
  check 386 "JiterVenus" "JJupiteruMercuryJupipiter" []
  putStrLn "ok 386 HEP_OK_TOKEN"
  check 387 "MercuMeVenusruruNeptuneyry" "MercuMeVenusrurNeptuneyry" []
  putStrLn "ok 387 HEP_OK_TOKEN"
  check 388 "VenNppepteunVeneussus" "Vensus" []
  putStrLn "ok 388 HEP_OK_TOKEN"
  check 389 "Venues" "Jupi" []
  putStrLn "ok 389 HEP_OK_TOKEN"
  check 390 "eurccury" "euUUranMuPlutooryusrccury" []
  putStrLn "ok 390 HEP_OK_TOKEN"
  check 391 "JuVeMeurcurynuespi" "JuVeMeurcurynuespi" []
  putStrLn "ok 391 HEP_OK_TOKEN"
  check 392 "Jiter" "MMerMMercurcury" []
  putStrLn "ok 392 HEP_OK_TOKEN"
  check 393 "PlMeuyrcPUranucuryulut" "Pluto" []
  putStrLn "ok 393 HEP_OK_TOKEN"
  check 394 "JMJSaVenuJupJupitererstuurnieurPUrannucuryuto" "JMJSatuurniterercuryMeurcuryVensusPUranuslMeurcuryuto" []
  putStrLn "ok 394 HEP_OK_TOKEN"
  check 395 "Jupitrer" "Venuees" []
  putStrLn "ok 395 HEP_OK_TOKEN"
  check 396 "Veneu" "Meurcuury" []
  putStrLn "ok 396 HEP_OK_TOKEN"
  check 397 "MMercur" "Mercur" []
  putStrLn "ok 397 HEP_OK_TOKEN"
  check 398 "MercuMeVenusrcurNeptuneyry" "Venuees" []
  putStrLn "ok 398 HEP_OK_TOKEN"
  check 399 "VeMeeurMerryrcusrynues" "VVensuseMeurcurynues" []
  putStrLn "ok 399 HEP_OK_TOKEN"

chunk0008 :: IO ()
chunk0008 = do
  check 400 "MercuMeptuneyry" "Venuees" []
  putStrLn "ok 400 HEP_OK_TOKEN"
  check 401 "rMerSaturnry" "rMerSaturnry" []
  putStrLn "ok 401 HEP_OK_TOKEN"
  check 402 "utSatJiterunurno" "utSatJiterunurno" []
  putStrLn "ok 402 HEP_OK_TOKEN"
  check 403 "utSatuurno" "uutSatuurno" []
  putStrLn "ok 403 HEP_OK_TOKEN"
  check 404 "JupJiterMeVJupitreerenusrcury" "JupJiterMeVenuotoPlPutusrcuryMeVenusrcury" []
  putStrLn "ok 404 HEP_OK_TOKEN"
  check 405 "VVeneu" "Jiupiter" []
  putStrLn "ok 405 HEP_OK_TOKEN"
  check 406 "MMerceury" "MMercury" []
  putStrLn "ok 406 HEP_OK_TOKEN"
  check 407 "Uranus" "JupJiter" []
  putStrLn "ok 407 HEP_OK_TOKEN"
  check 408 "JitPUMJSatuurniterercuryPUranuuslMeurcuryutoranur" "Jiter" []
  putStrLn "ok 408 HEP_OK_TOKEN"
  check 409 "JitPUMJSatuurnitNeptuneerercuryPUranuuslMeurcuryutoranur" "Jiter" []
  putStrLn "ok 409 HEP_OK_TOKEN"
  check 410 "JuPtUranurrsluatoi" "JuPtUranursluatoi" []
  putStrLn "ok 410 HEP_OK_TOKEN"
  check 411 "JupJupiteriMrer" "JupJupiteriter" []
  putStrLn "ok 411 HEP_OK_TOKEN"
  check 412 "PJMJSatuurniterercuryMeurcuryVensusPUranuslMeurcuryutoUranu" "MercuryJupi" []
  putStrLn "ok 412 HEP_OK_TOKEN"
  check 413 "JMJSatrannucuryuto" "JMJSatuurnieurPUrannucuryuto" []
  putStrLn "ok 413 HEP_OK_TOKEN"
  check 414 "SaturUPUranuJPUrannuiteruryMarMsranusn" "MercSaturnury" []
  putStrLn "ok 414 HEP_OK_TOKEN"
  check 415 "PUranruslMeurPlMeuyrccuryur" "PUranruslMeurcuerryutoJJJupiteruMererer" []
  putStrLn "ok 415 HEP_OK_TOKEN"
  check 416 "UPUranuJiteruryMaruMsranus" "UPUranuJiteruryMarMsranus" []
  putStrLn "ok 416 HEP_OK_TOKEN"
  check 417 "Venuus" "Pluto" []
  putStrLn "ok 417 HEP_OK_TOKEN"
  check 418 "MMury" "MMury" []
  putStrLn "ok 418 HEP_OK_TOKEN"
  check 419 "MeVenusrcury" "MeVenusrncury" []
  putStrLn "ok 419 HEP_OK_TOKEN"
  check 420 "VVeneu" "utSatMaruurno" []
  putStrLn "ok 420 HEP_OK_TOKEN"
  check 421 "Meurcury" "P" []
  putStrLn "ok 421 HEP_OK_TOKEN"
  check 422 "PiUranuJiterury" "JJupiteruMercuryJupipiter" []
  putStrLn "ok 422 HEP_OK_TOKEN"
  check 423 "Neptune" "NNepteune" []
  putStrLn "ok 423 HEP_OK_TOKEN"
  check 424 "MeVenuotoPloPutusrcury" "MeVenusJupiutJupitererrcury" []
  putStrLn "ok 424 HEP_OK_TOKEN"
  check 425 "Maas" "MeVenJJupiterusrcMercuryJupiurNeptuney" []
  putStrLn "ok 425 HEP_OK_TOKEN"
  check 426 "MMerMMercuy" "MMerMMercurcury" []
  putStrLn "ok 426 HEP_OK_TOKEN"
  check 427 "MMerMMercuy" "MMerMMercuy" []
  putStrLn "ok 427 HEP_OK_TOKEN"
  check 428 "PUrJJupiJitPUranuslMeurcuryutoJerterupiteranu" "VVeneu" []
  putStrLn "ok 428 HEP_OK_TOKEN"
  check 429 "JJupiMJSatuurniterercuryPUranuslMeurcuryutoer" "Plut" []
  putStrLn "ok 429 HEP_OK_TOKEN"
  check 430 "rMerry" "PUranuslMeurcuerryutoJupiter" []
  putStrLn "ok 430 HEP_OK_TOKEN"
  check 431 "JutSatuuPUranuslMeurcrMuryuerryutoJJJupiteruMerererrnoupi" "Jupiter" []
  putStrLn "ok 431 HEP_OK_TOKEN"
  check 432 "JupitEarrthJupitererVeneNpepteunVeneusu" "Veneu" []
  putStrLn "ok 432 HEP_OK_TOKEN"
  check 433 "PUMJSatuurnuryPUranuuslMeurcuryutoranu" "Jupiter" []
  putStrLn "ok 433 HEP_OK_TOKEN"
  check 434 "MeVenusrcurNeptuneyMercury" "MeVenusrcurNeptuneyMercury" []
  putStrLn "ok 434 HEP_OK_TOKEN"
  check 435 "MaEarrthrMs" "VenuJupJupiterers" []
  putStrLn "ok 435 HEP_OK_TOKEN"
  check 436 "Satuurn" "Saturun" []
  putStrLn "ok 436 HEP_OK_TOKEN"
  check 437 "Uranus" "JJJiteirupiteruJMercuryPUranuJupipiter" []
  putStrLn "ok 437 HEP_OK_TOKEN"
  check 438 "SatPUranusVenuJupMercuryiutJupitereorsJMJSatuurniterercurPUranuslMeurcuryutolutourn" "SatPUranusVenuJupMercuryiutJupitereorsJMJSatuurniterercurPUranuslMeurcuryutolutourn" []
  putStrLn "ok 438 HEP_OK_TOKEN"
  check 439 "PUranruslMeurPlMeuyrccuryur" "PUranruslMeurPlMeuyrccuryur" []
  putStrLn "ok 439 HEP_OK_TOKEN"
  check 440 "SatPUranusVenuJupMercuryiutJupitereorsJMJSatuurniterercurPUranuslMeurcuryutolutourn" "MeVenuotoPlPutusrcury" []
  putStrLn "ok 440 HEP_OK_TOKEN"
  check 441 "MrerMcuryJitPUMJSatuurniterercuryPUranuuslMeurcuryutoranur" "JitPUMJSatuurniterercuryPUranuuslMeurcuryutoranur" []
  putStrLn "ok 441 HEP_OK_TOKEN"
  check 442 "VePUranuJiterurysus" "VePUranuJiteruryrMeryus" []
  putStrLn "ok 442 HEP_OK_TOKEN"
  check 443 "PlMeuyrcPUranucuryu" "PlMeuyrcPUranucuryu" []
  putStrLn "ok 443 HEP_OK_TOKEN"
  check 444 "Neptune" "PtUranursluto" []
  putStrLn "ok 444 HEP_OK_TOKEN"
  check 445 "Plutoo" "oPlutoo" []
  putStrLn "ok 445 HEP_OK_TOKEN"
  check 446 "JJupiteruMercuuryJupipiter" "JJupiteruMercuryJupipiter" []
  putStrLn "ok 446 HEP_OK_TOKEN"
  check 447 "Satuurn" "SatPrun" []
  putStrLn "ok 447 HEP_OK_TOKEN"
  check 448 "uuuto" "uuto" []
  putStrLn "ok 448 HEP_OK_TOKEN"
  check 449 "SatPrun" "MeuurcuryMVensus" []
  putStrLn "ok 449 HEP_OK_TOKEN"

chunk0009 :: IO ()
chunk0009 = do
  check 450 "PUVeMJSatuurniterercuryPUranuslMeurcuryutoMeurcurynuesranuJiterury" "PUVeMJSatuurniterercuryPUranuslMeurcuryutoMeurcurynuesranuJiterury" []
  putStrLn "ok 450 HEP_OK_TOKEN"
  check 451 "VeJMJSatuurniterercuryMeurcuryVeneurcuryutous" "Mars" []
  putStrLn "ok 451 HEP_OK_TOKEN"
  check 452 "VeMJSatuurniterercuryPUranuslMeurcuryutoMeurcurynues" "JuVeMeurcurynruespi" []
  putStrLn "ok 452 HEP_OK_TOKEN"
  check 453 "Jiitier" "JitPUMJSatuurniterercuryPUranuuslMeurcuryutoranur" []
  putStrLn "ok 453 HEP_OK_TOKEN"
  check 454 "Saturn" "PtUranusluto" []
  putStrLn "ok 454 HEP_OK_TOKEN"
  check 455 "uto" "JupitJupitVenPUrVeneuJJupiterupiteranuotoPlutuuserer" []
  putStrLn "ok 455 HEP_OK_TOKEN"
  check 456 "JupJupiteriter" "MyJiterercury" []
  putStrLn "ok 456 HEP_OK_TOKEN"
  check 457 "VenuPluts" "Jitupiter" []
  putStrLn "ok 457 HEP_OK_TOKEN"
  check 458 "PUranu" "Mercury" []
  putStrLn "ok 458 HEP_OK_TOKEN"
  check 459 "PtUranurNppeepteunVeneusto" "PtUranurNppeepteunVeneusto" []
  putStrLn "ok 459 HEP_OK_TOKEN"
  check 460 "JupitEarrthJupitererVeneNpepteunVeneusu" "JupitEarrthJupitererVeneNpepteunVeneusu" []
  putStrLn "ok 460 HEP_OK_TOKEN"
  check 461 "utoPJuPtUranurrsluratoilut" "utoPJuPtUranurrsluatoilut" []
  putStrLn "ok 461 HEP_OK_TOKEN"
  check 462 "PUrJJJupitEarrthJupitererVeneNpepteunVeneusuupitrupiteranu" "PUrJJupitrupiteranu" []
  putStrLn "ok 462 HEP_OK_TOKEN"
  check 463 "Plut" "MyJiterercury" []
  putStrLn "ok 463 HEP_OK_TOKEN"
  check 464 "MJSatuurniterercuryPUranuslMeurcuryuPlutto" "MJSatuurniterercuryPUranuslMeurcuryuto" []
  putStrLn "ok 464 HEP_OK_TOKEN"
  check 465 "Jiter" "VenuJupJupiterersluto" []
  putStrLn "ok 465 HEP_OK_TOKEN"
  check 466 "oPlutoo" "MeVenusrcurNeptuney" []
  putStrLn "ok 466 HEP_OK_TOKEN"
  check 467 "pJupiJupJiterMeVJupitreerenusrcury" "Jupiter" []
  putStrLn "ok 467 HEP_OK_TOKEN"
  check 468 "JupiMerry" "VeJMJSatuurniterercuryMeurcuryVeneurcuryutous" []
  putStrLn "ok 468 HEP_OK_TOKEN"
  check 469 "MMMercury" "MMercury" []
  putStrLn "ok 469 HEP_OK_TOKEN"
  check 470 "NNepteune" "NNepteune" []
  putStrLn "ok 470 HEP_OK_TOKEN"
  check 471 "JuVeMMeVenusrcurNeptuneyeu" "PlMeuyrccuryPu" []
  putStrLn "ok 471 HEP_OK_TOKEN"
  check 472 "MercuryJupi" "MercuryJupi" []
  putStrLn "ok 472 HEP_OK_TOKEN"
  check 473 "UPUranuJiteruryMarMsranus" "rMerSaturnryJupitEarrthJupiterer" []
  putStrLn "ok 473 HEP_OK_TOKEN"
  check 474 "MarMMs" "MarMs" []
  putStrLn "ok 474 HEP_OK_TOKEN"
  check 475 "Jite" "MMerMMerrcuy" []
  putStrLn "ok 475 HEP_OK_TOKEN"
  check 476 "PUranruslMeurPlMeuyrccuryurM" "Meuyrccury" []
  putStrLn "ok 476 HEP_OK_TOKEN"
  check 477 "MeMMercMury" "Veneus" []
  putStrLn "ok 477 HEP_OK_TOKEN"
  check 478 "SatPUranusVeanuJupMercuryiutJupiterersJMJSatuurniterercuryPUranuslMeurcuryutolutourn" "SatPUranusVenuJupMercuryiutJupiterersJMJSatuurniterercuryPUranuslMeurcuryutolutourn" []
  putStrLn "ok 478 HEP_OK_TOKEN"
  check 479 "VeJMJSatuurniterercuryMeurcuryVeneurcuryutous" "VeJMJSatuurnryVeneurcuryutous" []
  putStrLn "ok 479 HEP_OK_TOKEN"
  check 480 "JupJtiteer" "JupJter" []
  putStrLn "ok 480 HEP_OK_TOKEN"
  check 481 "PUranu" "VeJMJSatuurnryVeneurcuryutous" []
  putStrLn "ok 481 HEP_OK_TOKEN"
  check 482 "PUranruslMeurcuerryutoJJJupiteruMererer" "PUranruslMeurcuerryutoJJJupiteruMererer" []
  putStrLn "ok 482 HEP_OK_TOKEN"
  check 483 "PUranusluto" "JupitJitererterer" []
  putStrLn "ok 483 HEP_OK_TOKEN"
  check 484 "JupJiterMeVenusrcury" "Jiter" []
  putStrLn "ok 484 HEP_OK_TOKEN"
  check 485 "VeMeurcusrynues" "Pluto" []
  putStrLn "ok 485 HEP_OK_TOKEN"
  check 486 "PUranruslMeurPlMeuyrccuryurM" "Mrry" []
  putStrLn "ok 486 HEP_OK_TOKEN"
  check 487 "pNeptne" "PllutJiter" []
  putStrLn "ok 487 HEP_OK_TOKEN"
  check 488 "eJiter" "eJiter" []
  putStrLn "ok 488 HEP_OK_TOKEN"
  check 489 "MeuurcuryMeVensusury" "MMerMMercuy" []
  putStrLn "ok 489 HEP_OK_TOKEN"
  check 490 "PUranussluto" "Mars" []
  putStrLn "ok 490 HEP_OK_TOKEN"
  check 491 "MeMMerMMercurceuryurcuMry" "Meurucuury" []
  putStrLn "ok 491 HEP_OK_TOKEN"
  check 492 "JMJSatuurniterercuryPUranuslMeurcuryuto" "oPlu" []
  putStrLn "ok 492 HEP_OK_TOKEN"
  check 493 "utSatunuorno" "Pluo" []
  putStrLn "ok 493 HEP_OK_TOKEN"
  check 494 "PlMeuyrcPUranucuryu" "PlMeuyrcPUranucuJitPUranuslMeurcuryutoJerryu" []
  putStrLn "ok 494 HEP_OK_TOKEN"
  check 495 "uotoPluMeVenuotoPloPutusrcuryt" "uotoPlut" []
  putStrLn "ok 495 HEP_OK_TOKEN"
  check 496 "NppepteMMercuryunVeneus" "MeVenusrcurNeptuney" []
  putStrLn "ok 496 HEP_OK_TOKEN"
  check 497 "JitVenueser" "Jiter" []
  putStrLn "ok 497 HEP_OK_TOKEN"
  check 498 "Jiter" "JitPiUranuJiteruryr" []
  putStrLn "ok 498 HEP_OK_TOKEN"
  check 499 "JuVeMeurcurynuespi" "PUranruslMeurPlMeuyrccuryur" []
  putStrLn "ok 499 HEP_OK_TOKEN"

chunk0010 :: IO ()
chunk0010 = do
  check 500 "JupJupiteriter" "uuto" []
  putStrLn "ok 500 HEP_OK_TOKEN"
  check 501 "Venues" "rMurSatPUranusVeanuJMMury" []
  putStrLn "ok 501 HEP_OK_TOKEN"
  check 502 "MMerMMercurcurPy" "VeMeurcEartluthurynues" []
  putStrLn "ok 502 HEP_OK_TOKEN"
  check 503 "MercuMeVenusrurNeputuneyry" "MercuMeVenusrurNeputuneyry" []
  putStrLn "ok 503 HEP_OK_TOKEN"
  check 504 "PUranusslutto" "NNeptune" []
  putStrLn "ok 504 HEP_OK_TOKEN"
  check 505 "JMJSatuurniterercuryPUranuslMeurcuryuto" "JMJeurcuryutoUPUranuJiteruryMarMsranus" []
  putStrLn "ok 505 HEP_OK_TOKEN"
  check 506 "PtUranurNppeepteunVeeneusto" "PtUranurNppeepteunVeneusto" []
  putStrLn "ok 506 HEP_OK_TOKEN"
  check 507 "JupitJitererterer" "" []
  putStrLn "ok 507 HEP_OK_TOKEN"
  check 508 "s" "Plutoo" []
  putStrLn "ok 508 HEP_OK_TOKEN"
  check 509 "JiterVenuus" "Jiter" []
  putStrLn "ok 509 HEP_OK_TOKEN"
  check 510 "UrasnUus" "arrMurSatPUranusVeanuJMMury" []
  putStrLn "ok 510 HEP_OK_TOKEN"
  check 511 "PlMeryu" "Pluto" []
  putStrLn "ok 511 HEP_OK_TOKEN"
  check 512 "uotoPlut" "Satuuurn" []
  putStrLn "ok 512 HEP_OK_TOKEN"
  check 513 "Jiteir" "JiMuPlutooryter" []
  putStrLn "ok 513 HEP_OK_TOKEN"
  check 514 "uotoPlPut" "utPJitPUranuslMeurcuryutoJerlut" []
  putStrLn "ok 514 HEP_OK_TOKEN"
  check 515 "PUrJJupitrupiteranu" "MuPlutoory" []
  putStrLn "ok 515 HEP_OK_TOKEN"
  check 516 "" "uto" []
  putStrLn "ok 516 HEP_OK_TOKEN"
  check 517 "Mars" "NeptunePUranuslMeurMMercuryryuto" []
  putStrLn "ok 517 HEP_OK_TOKEN"
  check 518 "Jupitrer" "Veenuees" []
  putStrLn "ok 518 HEP_OK_TOKEN"
  check 519 "MMerMMerrcuy" "Pluo" []
  putStrLn "ok 519 HEP_OK_TOKEN"
  check 520 "MMeurucuryVensusPlMeuycPUranucuryu" "PlMeuyrccuryPu" []
  putStrLn "ok 520 HEP_OK_TOKEN"
  check 521 "uotoPlPut" "Venus" []
  putStrLn "ok 521 HEP_OK_TOKEN"
  check 522 "MMercury" "MMercur" []
  putStrLn "ok 522 HEP_OK_TOKEN"
  check 523 "Veunus" "MeVenusrcurNeptuneyMercury" []
  putStrLn "ok 523 HEP_OK_TOKEN"
  check 524 "PUMJSatuurniterercuryPUranuuslMerMerSaturnryJupitEarrthJupitererurcuryutoranu" "PUMJSatuurniterercuryPUranuuslMerMerSaturnryJupitEarrthJupitererurcuryutoranu" []
  putStrLn "ok 524 HEP_OK_TOKEN"
  check 525 "VeJMJSatuurniterercuryMeurcuryPlMeuyrcPUranucuryulutVeneurcuryutous" "Marslut" []
  putStrLn "ok 525 HEP_OK_TOKEN"
  check 526 "anus" "Uranus" []
  putStrLn "ok 526 HEP_OK_TOKEN"
  check 527 "eVenues" "MercuMeVenusrcurNeptuJitupiterry" []
  putStrLn "ok 527 HEP_OK_TOKEN"
  check 528 "NppeepnteunVeneus" "NppepteunVeneus" []
  putStrLn "ok 528 HEP_OK_TOKEN"
  check 529 "s" "" []
  putStrLn "ok 529 HEP_OK_TOKEN"
  check 530 "Jiupiter" "VVeneu" []
  putStrLn "ok 530 HEP_OK_TOKEN"
  check 531 "MeVenuotoPloPutMMerMMercurceuryusrcury" "MeVenuotoPloPutusrcury" []
  putStrLn "ok 531 HEP_OK_TOKEN"
  check 532 "JupJiter" "Jupiter" []
  putStrLn "ok 532 HEP_OK_TOKEN"
  check 533 "Plutlu" "Plutlut" []
  putStrLn "ok 533 HEP_OK_TOKEN"
  check 534 "NeptunePUranuslMeurMMercu" "NeptunePUranuslMeurMMercuryryuto" []
  putStrLn "ok 534 HEP_OK_TOKEN"
  check 535 "Venues" "Saturn" []
  putStrLn "ok 535 HEP_OK_TOKEN"
  check 536 "MeuurcuryMVensus" "MeVenusrcurNeptuneyMercury" []
  putStrLn "ok 536 HEP_OK_TOKEN"
  check 537 "VerJMJSatuurniterercuryMeurcuryPlMeuyrcPUranucuryulutVeneurcuryutous" "Venus" []
  putStrLn "ok 537 HEP_OK_TOKEN"
  check 538 "VePUranuJiterurysus" "VePUranuJiteruruuutoyrMeryus" []
  putStrLn "ok 538 HEP_OK_TOKEN"
  check 539 "PUranruslMeurPlMeuyrccuryurM" "MJSatuurniterercuryPUranuslMeurcuryuto" []
  putStrLn "ok 539 HEP_OK_TOKEN"
  check 540 "JupiMerry" "PUVeMJSatuurniterercuryPUranuslMeurcuryutoMeurcurynuesranuJiterury" []
  putStrLn "ok 540 HEP_OK_TOKEN"
  check 541 "Maas" "MeVenJJupiterey" []
  putStrLn "ok 541 HEP_OK_TOKEN"
  check 542 "Pl" "JJupiter" []
  putStrLn "ok 542 HEP_OK_TOKEN"
  check 543 "MercuMeVenusrurNeptuneyry" "Plut" []
  putStrLn "ok 543 HEP_OK_TOKEN"
  check 544 "MMerMMerccuy" "MMerMMercuy" []
  putStrLn "ok 544 HEP_OK_TOKEN"
  check 545 "Mar" "VeMeurcEarthurynJitPUMJSatuurniterercuryPUranuuslMeurcuryutoranurues" []
  putStrLn "ok 545 HEP_OK_TOKEN"
  check 546 "Jitupitter" "Jitupiter" []
  putStrLn "ok 546 HEP_OK_TOKEN"
  check 547 "MeVenuotoPlPutusrcury" "MeVenuotoPlPutusrcury" []
  putStrLn "ok 547 HEP_OK_TOKEN"
  check 548 "MMerMMerrcuy" "oPlVVensuseMeurcurynuesutoo" []
  putStrLn "ok 548 HEP_OK_TOKEN"
  check 549 "UUrarnus" "s" []
  putStrLn "ok 549 HEP_OK_TOKEN"

chunk0011 :: IO ()
chunk0011 = do
  check 550 "ss" "" []
  putStrLn "ok 550 HEP_OK_TOKEN"
  check 551 "MMercur" "Mercr" []
  putStrLn "ok 551 HEP_OK_TOKEN"
  check 552 "Jiupiter" "PUranruslMeurcuerryutoJJJupiteruMerererJiterury" []
  putStrLn "ok 552 HEP_OK_TOKEN"
  check 553 "Mars" "rMury" []
  putStrLn "ok 553 HEP_OK_TOKEN"
  check 554 "VenuPlJuVeMeMJSatuurniterercuryPUranuslMeurcuryutourcurynuespiuts" "VenuPlJuVeMeMJSatuurniterercuryPUranuslMeurcuryutourcurynuespiuts" []
  putStrLn "ok 554 HEP_OK_TOKEN"
  check 555 "MeVenusrcurNeptunJJupiteruMercuryJupipiterey" "MeVenusrcurNeptuney" []
  putStrLn "ok 555 HEP_OK_TOKEN"
  check 556 "NNePUranJMJSatuurniterercuryPUranuslMeurcuryrutouslutopteune" "NNepteune" []
  putStrLn "ok 556 HEP_OK_TOKEN"
  check 557 "PlMeuyrcPUranNNepteuneucuryu" "PJupitJupiJupiutJupiterertererlMeuyrcPUranucuJitPUranuslMeurcuryutoJerryu" []
  putStrLn "ok 557 HEP_OK_TOKEN"
  check 558 "MMerMMercurcurPy" "PtUranurNppeeptenunVeneusto" []
  putStrLn "ok 558 HEP_OK_TOKEN"
  check 559 "Pluto" "Plouto" []
  putStrLn "ok 559 HEP_OK_TOKEN"
  check 560 "SatPUuranusVenuJupMercuryiutJupitereorsJMJSatuurniterercurPUranuslMeurcuryutolutourn" "SatPUranusVenuJupMercuryiutJupitereorsJMJSatuurniterercurPUranuslMeurcuryutolutourn" []
  putStrLn "ok 560 HEP_OK_TOKEN"
  check 561 "Venuuus" "Veenuus" []
  putStrLn "ok 561 HEP_OK_TOKEN"
  check 562 "JupJiterMeVJupitreerenusrcury" "JupJiPlMeuyrccuryuenuotoPlPutusrcuryMeVenusrcury" []
  putStrLn "ok 562 HEP_OK_TOKEN"
  check 563 "Venus" "JuPtUranursluatoi" []
  putStrLn "ok 563 HEP_OK_TOKEN"
  check 564 "JJupiteruJMercuryJupipiter" "PlMeuyrcPUranNNepteuneucuryu" []
  putStrLn "ok 564 HEP_OK_TOKEN"
  check 565 "UUranustupitter" "Jitupitter" []
  putStrLn "ok 565 HEP_OK_TOKEN"
  check 566 "VeJMJSatuurniterercuryMeurcuryVeneurcuryutous" "MercuryJupi" []
  putStrLn "ok 566 HEP_OK_TOKEN"
  check 567 "JVenuuusupiter" "Veneus" []
  putStrLn "ok 567 HEP_OK_TOKEN"
  check 568 "MercuMeVenusrurNeptuneyry" "Jitup" []
  putStrLn "ok 568 HEP_OK_TOKEN"
  check 569 "rMetuneturnry" "Saturun" []
  putStrLn "ok 569 HEP_OK_TOKEN"
  check 570 "JJupiter" "pNeptne" []
  putStrLn "ok 570 HEP_OK_TOKEN"
  check 571 "Venuuus" "MeurcuryMVensus" []
  putStrLn "ok 571 HEP_OK_TOKEN"
  check 572 "PlMeuyMMerMMerrcuyrccuryPu" "PlMeuyrccuryPu" []
  putStrLn "ok 572 HEP_OK_TOKEN"
  check 573 "VenuPlJuVeMeurcurynuespiuts" "VeMeurcEarthurynJitPUMJSatuurniterercuryPUranuuslMeurcuryutoranurues" []
  putStrLn "ok 573 HEP_OK_TOKEN"
  check 574 "Uranuus" "Uranus" []
  putStrLn "ok 574 HEP_OK_TOKEN"
  check 575 "NNePUranJMJSatuurniterercuryPUranuslMeurcuryrutouslutopteune" "JupitJupiJupiutJupiterertetrer" []
  putStrLn "ok 575 HEP_OK_TOKEN"
  check 576 "" "" []
  putStrLn "ok 576 HEP_OK_TOKEN"
  check 577 "Mercury" "" []
  putStrLn "ok 577 HEP_OK_TOKEN"
  check 578 "" "Saturn" []
  putStrLn "ok 578 HEP_OK_TOKEN"
  check 579 "S" "MSaturnercury" []
  putStrLn "ok 579 HEP_OK_TOKEN"
  check 580 "Venus" "Uranus" ["Earth", "Mars", "Jupiter", "Saturn"]
  putStrLn "ok 580 HEP_OK_TOKEN"
  check 581 "Jupirter" "Pluto" []
  putStrLn "ok 581 HEP_OK_TOKEN"
  check 582 "Saturn" "MaNeptune" []
  putStrLn "ok 582 HEP_OK_TOKEN"
  check 583 "MSaturnercury" "Venus" []
  putStrLn "ok 583 HEP_OK_TOKEN"
  check 584 "Neptu" "Neptu" []
  putStrLn "ok 584 HEP_OK_TOKEN"
  check 585 "SaturEarthn" "MaNeptune" []
  putStrLn "ok 585 HEP_OK_TOKEN"
  check 586 "MaNeptune" "Neptune" []
  putStrLn "ok 586 HEP_OK_TOKEN"
  check 587 "Neptu" "Mercury" []
  putStrLn "ok 587 HEP_OK_TOKEN"
  check 588 "MSaturnercury" "Vs" []
  putStrLn "ok 588 HEP_OK_TOKEN"
  check 589 "cMercry" "Mercry" []
  putStrLn "ok 589 HEP_OK_TOKEN"
  check 590 "Neptu" "Earth" []
  putStrLn "ok 590 HEP_OK_TOKEN"
  check 591 "Jupiter" "Veunus" []
  putStrLn "ok 591 HEP_OK_TOKEN"
  check 592 "Jupiter" "Vnus" []
  putStrLn "ok 592 HEP_OK_TOKEN"
  check 593 "MarsMSaturneMercuryrcury" "MarsMSaturneMercuryrcury" []
  putStrLn "ok 593 HEP_OK_TOKEN"
  check 594 "uVnus" "Jupiter" []
  putStrLn "ok 594 HEP_OK_TOKEN"
  check 595 "MarsMSaturneMercuryrcurypiter" "VenuscMercry" []
  putStrLn "ok 595 HEP_OK_TOKEN"
  check 596 "Neptu" "Pluto" []
  putStrLn "ok 596 HEP_OK_TOKEN"
  check 597 "MVenuscMercryarsMSaturneMercuryrcury" "MarsMSaturneMercuryrcury" []
  putStrLn "ok 597 HEP_OK_TOKEN"
  check 598 "Jupiter" "MSaturnercury" []
  putStrLn "ok 598 HEP_OK_TOKEN"
  check 599 "eJupirter" "Pluto" []
  putStrLn "ok 599 HEP_OK_TOKEN"

chunk0012 :: IO ()
chunk0012 = do
  check 600 "SaturEarthhtn" "VeunMVenuscMercryarsMSaturneMercuryrcuryus" []
  putStrLn "ok 600 HEP_OK_TOKEN"
  check 601 "MarsMSaturneMercuryrcurypiter" "MSaturnercury" []
  putStrLn "ok 601 HEP_OK_TOKEN"
  check 602 "Venus" "Ms" []
  putStrLn "ok 602 HEP_OK_TOKEN"
  check 603 "SaturEarthhtn" "SaturEarthn" []
  putStrLn "ok 603 HEP_OK_TOKEN"
  check 604 "MSaturnercury" "Neptu" []
  putStrLn "ok 604 HEP_OK_TOKEN"
  check 605 "Jupiter" "MSatuy" []
  putStrLn "ok 605 HEP_OK_TOKEN"
  check 606 "MaNeptune" "SaturEarthn" []
  putStrLn "ok 606 HEP_OK_TOKEN"
  check 607 "Jupirter" "Jupiter" []
  putStrLn "ok 607 HEP_OK_TOKEN"
  check 608 "Mercrry" "Mercry" []
  putStrLn "ok 608 HEP_OK_TOKEN"
  check 609 "Vnuss" "Vs" []
  putStrLn "ok 609 HEP_OK_TOKEN"
  check 610 "Jupiter" "MaNeptune" []
  putStrLn "ok 610 HEP_OK_TOKEN"
  check 611 "Vnuss" "MSatuy" []
  putStrLn "ok 611 HEP_OK_TOKEN"
  check 612 "MSMaturnercury" "MSaturnercury" []
  putStrLn "ok 612 HEP_OK_TOKEN"
  check 613 "MVenusMercurycMercryarsMSaturneMercuryrcury" "Neptu" []
  putStrLn "ok 613 HEP_OK_TOKEN"
  check 614 "JupiUranuster" "MSaturnercury" []
  putStrLn "ok 614 HEP_OK_TOKEN"
  check 615 "MSaturnercury" "Vnuss" []
  putStrLn "ok 615 HEP_OK_TOKEN"
  check 616 "MarsMSaturneMercuryrcurypiter" "MarsMSaturneMercuryrcurypiter" []
  putStrLn "ok 616 HEP_OK_TOKEN"
  check 617 "Neptu" "Vnus" []
  putStrLn "ok 617 HEP_OK_TOKEN"
  check 618 "Jupirt" "JuMercurypiter" []
  putStrLn "ok 618 HEP_OK_TOKEN"
  check 619 "SaturEarthhtn" "Mercrry" []
  putStrLn "ok 619 HEP_OK_TOKEN"
  check 620 "Jupirter" "Neptune" []
  putStrLn "ok 620 HEP_OK_TOKEN"
  check 621 "Jupiter" "JuepiMSatuyter" []
  putStrLn "ok 621 HEP_OK_TOKEN"
  check 622 "MaNeptuMVenuscMercryarsMSaturneMercuryrcuryune" "MaNeptuune" []
  putStrLn "ok 622 HEP_OK_TOKEN"
  check 623 "MSaturnercury" "MSMaturnercury" []
  putStrLn "ok 623 HEP_OK_TOKEN"
  check 624 "uVnMSaturnercury" "MarsMSaturneMercuryrcury" []
  putStrLn "ok 624 HEP_OK_TOKEN"
  check 625 "Pluto" "Neptune" []
  putStrLn "ok 625 HEP_OK_TOKEN"
  check 626 "Pluto" "Neptu" []
  putStrLn "ok 626 HEP_OK_TOKEN"
  check 627 "MSaturnercurMarsy" "Vs" []
  putStrLn "ok 627 HEP_OK_TOKEN"
  check 628 "Vnuss" "Vnuss" []
  putStrLn "ok 628 HEP_OK_TOKEN"
  check 629 "VenusUranuscMercry" "VenusUranuscMercry" []
  putStrLn "ok 629 HEP_OK_TOKEN"
  check 630 "SatuMercuryrEarthhtn" "SatuMercuryrEarthhtn" []
  putStrLn "ok 630 HEP_OK_TOKEN"
  check 631 "Ms" "Mercury" []
  putStrLn "ok 631 HEP_OK_TOKEN"
  check 632 "Jupiter" "NeptuneVnus" []
  putStrLn "ok 632 HEP_OK_TOKEN"
  check 633 "eJupirter" "MarsMSaturneMercuryrcurypiter" []
  putStrLn "ok 633 HEP_OK_TOKEN"
  check 634 "MSaturnercury" "MSaturnercury" []
  putStrLn "ok 634 HEP_OK_TOKEN"
  check 635 "MaNeptune" "MSaturnercury" []
  putStrLn "ok 635 HEP_OK_TOKEN"
  check 636 "MaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusune" "MSaturnercury" []
  putStrLn "ok 636 HEP_OK_TOKEN"
  check 637 "Jupitter" "Jupitter" []
  putStrLn "ok 637 HEP_OK_TOKEN"
  check 638 "MarsMSaturrneMercuryrcurypiter" "MarsMSaturneMercuryrcurypiter" []
  putStrLn "ok 638 HEP_OK_TOKEN"
  check 639 "Ea" "Earth" []
  putStrLn "ok 639 HEP_OK_TOKEN"
  check 640 "Vs" "Vs" []
  putStrLn "ok 640 HEP_OK_TOKEN"
  check 641 "JuMerJuMercurypitercurypiter" "JuMercurypiter" []
  putStrLn "ok 641 HEP_OK_TOKEN"
  check 642 "VsSatuMercuryrEarthhtn" "Vs" []
  putStrLn "ok 642 HEP_OK_TOKEN"
  check 643 "Ms" "MarsMSaturneMercuryrcury" []
  putStrLn "ok 643 HEP_OK_TOKEN"
  check 644 "MSaturnercury" "MEarthSaturnercury" []
  putStrLn "ok 644 HEP_OK_TOKEN"
  check 645 "upiUranuster" "MSaturnercuryVenusUranuscMercry" []
  putStrLn "ok 645 HEP_OK_TOKEN"
  check 646 "VenuscMercry" "MarsMSaturneMercuryrcurypiteMaNeptuuner" []
  putStrLn "ok 646 HEP_OK_TOKEN"
  check 647 "uss" "MarsMSaturrneMercuryrcurypiter" []
  putStrLn "ok 647 HEP_OK_TOKEN"
  check 648 "Mss" "MarsMSaturneuMercuryrcury" []
  putStrLn "ok 648 HEP_OK_TOKEN"
  check 649 "Pluto" "Mercury" []
  putStrLn "ok 649 HEP_OK_TOKEN"

chunk0013 :: IO ()
chunk0013 = do
  check 650 "uVnMSaturnercuVenusry" "uVnyMSaturnercury" []
  putStrLn "ok 650 HEP_OK_TOKEN"
  check 651 "SaturEarthhtn" "Jupiter" []
  putStrLn "ok 651 HEP_OK_TOKEN"
  check 652 "NeptuneVnus" "MarsMSaturneMercuryrcury" []
  putStrLn "ok 652 HEP_OK_TOKEN"
  check 653 "Neptu" "Neptuu" []
  putStrLn "ok 653 HEP_OK_TOKEN"
  check 654 "uss" "ss" []
  putStrLn "ok 654 HEP_OK_TOKEN"
  check 655 "Mercrry" "Mercrry" []
  putStrLn "ok 655 HEP_OK_TOKEN"
  check 656 "JuMercurypiter" "Mercrry" []
  putStrLn "ok 656 HEP_OK_TOKEN"
  check 657 "JuJuepiMSatuyterpirter" "JuJuepiMSatuyterpirter" []
  putStrLn "ok 657 HEP_OK_TOKEN"
  check 658 "uVnMSaturnercuVenusry" "Mercury" []
  putStrLn "ok 658 HEP_OK_TOKEN"
  check 659 "MaNeptune" "MSMaturnercury" []
  putStrLn "ok 659 HEP_OK_TOKEN"
  check 660 "Mrcrry" "Mercrry" []
  putStrLn "ok 660 HEP_OK_TOKEN"
  check 661 "JuMerJuMercurypitercurypiter" "Neptu" []
  putStrLn "ok 661 HEP_OK_TOKEN"
  check 662 "Mercrry" "VenuscMercry" []
  putStrLn "ok 662 HEP_OK_TOKEN"
  check 663 "MaMarsMSaturneuMercuryrcurys" "Neptu" []
  putStrLn "ok 663 HEP_OK_TOKEN"
  check 664 "MarsMSaturneMercuryrcuryPluto" "Mercury" []
  putStrLn "ok 664 HEP_OK_TOKEN"
  check 665 "MarsMSaturneMercuryrcuryrpiter" "MarsMSaturneMercuryrcurypiter" []
  putStrLn "ok 665 HEP_OK_TOKEN"
  check 666 "sVeunusVnus" "sVnus" []
  putStrLn "ok 666 HEP_OK_TOKEN"
  check 667 "MaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusune" "MarsMSaturneMercuryrcurypiter" []
  putStrLn "ok 667 HEP_OK_TOKEN"
  check 668 "MarsMSaturneMercuryrcurypiter" "JuJuepiMSatuyterpirter" []
  putStrLn "ok 668 HEP_OK_TOKEN"
  check 669 "uJuMerJuMercurypitercurypiterVnMSaturnercury" "uVnMSaturnercury" []
  putStrLn "ok 669 HEP_OK_TOKEN"
  check 670 "JupirsVnusr" "JupiVsSatuMercuryrEarthhtnrtuer" []
  putStrLn "ok 670 HEP_OK_TOKEN"
  check 671 "PlutEa" "Jupirt" []
  putStrLn "ok 671 HEP_OK_TOKEN"
  check 672 "Jupiter" "VeunMVenuscMercryarsMSaturneMercuryrcuryus" []
  putStrLn "ok 672 HEP_OK_TOKEN"
  check 673 "Neptune" "Pluto" []
  putStrLn "ok 673 HEP_OK_TOKEN"
  check 674 "Ms" "VeunusMs" []
  putStrLn "ok 674 HEP_OK_TOKEN"
  check 675 "Jupiiter" "MaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusune" []
  putStrLn "ok 675 HEP_OK_TOKEN"
  check 676 "SS" "MSaturnercury" []
  putStrLn "ok 676 HEP_OK_TOKEN"
  check 677 "MSatuy" "Pluto" []
  putStrLn "ok 677 HEP_OK_TOKEN"
  check 678 "JupiVsSatuMercuryrEarthhtnrtuer" "Mercry" []
  putStrLn "ok 678 HEP_OK_TOKEN"
  check 679 "Jeupirter" "Jupiter" []
  putStrLn "ok 679 HEP_OK_TOKEN"
  check 680 "SaturEarthn" "MVsSatuMercuryrEarthhtnaNeptunUranuse" []
  putStrLn "ok 680 HEP_OK_TOKEN"
  check 681 "MaMarsMSaturneuMercuryrcurys" "Neptune" []
  putStrLn "ok 681 HEP_OK_TOKEN"
  check 682 "VenusUranuscMercryMarsMSaturneMercuryrcury" "VenusUranuscMercryMarsMSaturneMercuryrcury" []
  putStrLn "ok 682 HEP_OK_TOKEN"
  check 683 "uVnus" "MarsMSaturneMercuryrcurypiter" []
  putStrLn "ok 683 HEP_OK_TOKEN"
  check 684 "sVnuss" "Vnuss" []
  putStrLn "ok 684 HEP_OK_TOKEN"
  check 685 "VeuNeptuneVnusnus" "Veunus" []
  putStrLn "ok 685 HEP_OK_TOKEN"
  check 686 "VenusUranuscMercryMarsMSaturneMercuryrcury" "uVnus" []
  putStrLn "ok 686 HEP_OK_TOKEN"
  check 687 "SaturEarthn" "SaturEarthn" []
  putStrLn "ok 687 HEP_OK_TOKEN"
  check 688 "Nepttu" "Neptuu" []
  putStrLn "ok 688 HEP_OK_TOKEN"
  check 689 "VsSatuMercuryrEarthhtn" "MaNepMtune" []
  putStrLn "ok 689 HEP_OK_TOKEN"
  check 690 "MarsMSaturneMercuryrcurypiter" "Neptuu" []
  putStrLn "ok 690 HEP_OK_TOKEN"
  check 691 "MSatuy" "Vs" []
  putStrLn "ok 691 HEP_OK_TOKEN"
  check 692 "MSatuy" "PlutoV" []
  putStrLn "ok 692 HEP_OK_TOKEN"
  check 693 "VVenus" "Mars" []
  putStrLn "ok 693 HEP_OK_TOKEN"
  check 694 "uVnryMSaturnercury" "Mercrry" []
  putStrLn "ok 694 HEP_OK_TOKEN"
  check 695 "VsSatuMercuryrEarthhtnJupiter" "VsSatuMercuryrEarthhhtnJupiter" []
  putStrLn "ok 695 HEP_OK_TOKEN"
  check 696 "Jupiitier" "Jupiter" []
  putStrLn "ok 696 HEP_OK_TOKEN"
  check 697 "PtlutE" "PtlutE" []
  putStrLn "ok 697 HEP_OK_TOKEN"
  check 698 "Jupiitier" "Jupiiter" []
  putStrLn "ok 698 HEP_OK_TOKEN"
  check 699 "JupNeptuneVnusirter" "JupNeptuneVnurter" []
  putStrLn "ok 699 HEP_OK_TOKEN"

chunk0014 :: IO ()
chunk0014 = do
  check 700 "VenuscMercry" "VenuscMercry" []
  putStrLn "ok 700 HEP_OK_TOKEN"
  check 701 "Neptu" "MarsMSaturneMercuryrcuryPluto" []
  putStrLn "ok 701 HEP_OK_TOKEN"
  check 702 "JuJpiter" "Jupiter" []
  putStrLn "ok 702 HEP_OK_TOKEN"
  check 703 "VVenus" "Ms" []
  putStrLn "ok 703 HEP_OK_TOKEN"
  check 704 "Mercyry" "Mercry" []
  putStrLn "ok 704 HEP_OK_TOKEN"
  check 705 "MSaturnerScury" "MEarthSaturnercury" []
  putStrLn "ok 705 HEP_OK_TOKEN"
  check 706 "SaturEarthn" "sMVsSatuMercuryrEarthhtnaNeptunUranuseVeunusVnus" []
  putStrLn "ok 706 HEP_OK_TOKEN"
  check 707 "Vnuss" "cMercry" []
  putStrLn "ok 707 HEP_OK_TOKEN"
  check 708 "MSaturneVeunMVenuscMercryarsMSaturneMercuryrcuryusrScury" "MSaturneVeunMVenuscMercryarsMSaturneMercuryrcuryusrScury" []
  putStrLn "ok 708 HEP_OK_TOKEN"
  check 709 "Vnsus" "Jupiter" []
  putStrLn "ok 709 HEP_OK_TOKEN"
  check 710 "JupMaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusuneiter" "Jupiter" []
  putStrLn "ok 710 HEP_OK_TOKEN"
  check 711 "uVnMSaturnercuVenusry" "JupirsVnusr" []
  putStrLn "ok 711 HEP_OK_TOKEN"
  check 712 "Venus" "sMMars" []
  putStrLn "ok 712 HEP_OK_TOKEN"
  check 713 "MaNeptunePlutEa" "MaNeptune" []
  putStrLn "ok 713 HEP_OK_TOKEN"
  check 714 "MarsMSaturneMercuryrScurypitePlutEar" "JuJuepiMSatuyterpirter" []
  putStrLn "ok 714 HEP_OK_TOKEN"
  check 715 "VsSatuMercuryrEanJupiter" "VsSatuMercuryrEarthhhtnJupiter" []
  putStrLn "ok 715 HEP_OK_TOKEN"
  check 716 "Mercyry" "MSaturneVeunMVenuscMercryarsMSaturneMercuryrcuryusrScury" []
  putStrLn "ok 716 HEP_OK_TOKEN"
  check 717 "VeuNeptunMarsMSaturneMercuryrcurypitereVnusnus" "VeuNeptuneVnusnus" []
  putStrLn "ok 717 HEP_OK_TOKEN"
  check 718 "VVenus" "VVenus" []
  putStrLn "ok 718 HEP_OK_TOKEN"
  check 719 "uVnyMSaturnercury" "MarsMSaturrneMercuryrcurypiter" []
  putStrLn "ok 719 HEP_OK_TOKEN"
  check 720 "SaturEarthn" "uss" []
  putStrLn "ok 720 HEP_OK_TOKEN"
  check 721 "VsSatuMercuryrEarrthhtn" "VsSatuMercuryrEarthhtn" []
  putStrLn "ok 721 HEP_OK_TOKEN"
  check 722 "VenusUranuscMercryMarsMSaturneMercuryrcury" "Vs" []
  putStrLn "ok 722 HEP_OK_TOKEN"
  check 723 "VenuscMMarsMSaturneMercuryrcuryercrPlutEa" "VenuscMMarsMSaturneMercuryrcuryercrPlutEa" []
  putStrLn "ok 723 HEP_OK_TOKEN"
  check 724 "uVnryMSaturnercury" "uVnryMSaturnercury" []
  putStrLn "ok 724 HEP_OK_TOKEN"
  check 725 "Mrcrry" "Mrcrry" []
  putStrLn "ok 725 HEP_OK_TOKEN"
  check 726 "Vs" "uVnuss" []
  putStrLn "ok 726 HEP_OK_TOKEN"
  check 727 "MarsMSaturrneMercuryrcurypiter" "MarsMSaturneMercuryrcuryPluto" []
  putStrLn "ok 727 HEP_OK_TOKEN"
  check 728 "SS" "SS" []
  putStrLn "ok 728 HEP_OK_TOKEN"
  check 729 "MarsMtSaturneMercuryrcurypiteMaNeptuuner" "Neptu" []
  putStrLn "ok 729 HEP_OK_TOKEN"
  check 730 "MSaturnercury" "sMVsSatuMercuryrEarthhtnaNeptunUranuseVeunusVnus" []
  putStrLn "ok 730 HEP_OK_TOKEN"
  check 731 "MSaturnercurMarsy" "MSaturnercurMarsy" []
  putStrLn "ok 731 HEP_OK_TOKEN"
  check 732 "Jupiitier" "Saturn" []
  putStrLn "ok 732 HEP_OK_TOKEN"
  check 733 "MercurrMSaturnercuryy" "MercurMSaturnercuryy" []
  putStrLn "ok 733 HEP_OK_TOKEN"
  check 734 "sMVsSatuMercuryrEarthhtnaNeptunUranuseVcMercryeunusVnus" "sMVsSatuMercuryrEarthhtnaNeptunUranuseVeunusVnus" []
  putStrLn "ok 734 HEP_OK_TOKEN"
  check 735 "JupitSaturEarthhtner" "VensVeunusVnuss" []
  putStrLn "ok 735 HEP_OK_TOKEN"
  check 736 "Uranus" "MarsMSaturneuMercuryrcury" []
  putStrLn "ok 736 HEP_OK_TOKEN"
  check 737 "MaNeptune" "SaturEahn" []
  putStrLn "ok 737 HEP_OK_TOKEN"
  check 738 "MSaturnerrcury" "MSaturnercucry" []
  putStrLn "ok 738 HEP_OK_TOKEN"
  check 739 "SaturEarthhtn" "MarsMSaturrneMercuryrcurypiter" []
  putStrLn "ok 739 HEP_OK_TOKEN"
  check 740 "sVnJuMercuirypiteruss" "sVnJuMercurypiteruss" []
  putStrLn "ok 740 HEP_OK_TOKEN"
  check 741 "Neptuu" "Jupiiter" []
  putStrLn "ok 741 HEP_OK_TOKEN"
  check 742 "Uranurs" "Uranus" []
  putStrLn "ok 742 HEP_OK_TOKEN"
  check 743 "VVenus" "MarsMSaturrneMercuryrcurypiter" []
  putStrLn "ok 743 HEP_OK_TOKEN"
  check 744 "JuJuepiMSatuyterpirter" "MaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusune" []
  putStrLn "ok 744 HEP_OK_TOKEN"
  check 745 "MaNepMtune" "MSaturnercucry" []
  putStrLn "ok 745 HEP_OK_TOKEN"
  check 746 "uVnMSaturnercuVenusry" "Mercurssy" []
  putStrLn "ok 746 HEP_OK_TOKEN"
  check 747 "MSMaturnercury" "MSMaturnercury" []
  putStrLn "ok 747 HEP_OK_TOKEN"
  check 748 "VVs" "VVenus" []
  putStrLn "ok 748 HEP_OK_TOKEN"
  check 749 "VsSatuMercuryrEarrthhtn" "Vs" []
  putStrLn "ok 749 HEP_OK_TOKEN"

chunk0015 :: IO ()
chunk0015 = do
  check 750 "VeuNeptunMarsMSaturneMercuryrcurypitereVnusnus" "MSatuy" []
  putStrLn "ok 750 HEP_OK_TOKEN"
  check 751 "SaturEarthn" "MuSaturnercurMarsy" []
  putStrLn "ok 751 HEP_OK_TOKEN"
  check 752 "VenuscMMarsMSaturneMercuryrcuryercrPlutEa" "cMercry" []
  putStrLn "ok 752 HEP_OK_TOKEN"
  check 753 "JuMerJuMercurypitercypiteJupiiterr" "JuMerJuMercurypitercypiter" []
  putStrLn "ok 753 HEP_OK_TOKEN"
  check 754 "VsSatuMercuryrEarthhtn" "VsSatuMercuryrEarrthhtn" []
  putStrLn "ok 754 HEP_OK_TOKEN"
  check 755 "uVnryMSaturnnercury" "uVnryMSaturnercury" []
  putStrLn "ok 755 HEP_OK_TOKEN"
  check 756 "MarsMSaturneMercuryrcurypiter" "MarsMSaturneMercuryrcuryrpiter" []
  putStrLn "ok 756 HEP_OK_TOKEN"
  check 757 "MuSatursy" "Mercury" []
  putStrLn "ok 757 HEP_OK_TOKEN"
  check 758 "sMVsSatuMercuryrEarthhMaNeptuunetnaNeptunUranuseVeunusVnus" "sMVsSatuMercuryrEarthhtnaNeptunUranuseVeunusVnus" []
  putStrLn "ok 758 HEP_OK_TOKEN"
  check 759 "PlutEa" "MarsMSaturneMercuryrcuryPluto" []
  putStrLn "ok 759 HEP_OK_TOKEN"
  check 760 "VVs" "upiUranuster" []
  putStrLn "ok 760 HEP_OK_TOKEN"
  check 761 "Neptu" "SatuMercuryrEarthhtn" []
  putStrLn "ok 761 HEP_OK_TOKEN"
  check 762 "Jupiitter" "MaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusune" []
  putStrLn "ok 762 HEP_OK_TOKEN"
  check 763 "MarrsMSaturneMercuryrcurJupirtery" "MarrsMSaturneMercuryrcury" []
  putStrLn "ok 763 HEP_OK_TOKEN"
  check 764 "Uranurs" "MarsMSaturneMercuryrcurypiter" []
  putStrLn "ok 764 HEP_OK_TOKEN"
  check 765 "MaMarsMSaturneuMercueryrcurys" "Vs" []
  putStrLn "ok 765 HEP_OK_TOKEN"
  check 766 "pitter" "rJupiter" []
  putStrLn "ok 766 HEP_OK_TOKEN"
  check 767 "Mercurssy" "Neptu" []
  putStrLn "ok 767 HEP_OK_TOKEN"
  check 768 "Mercyry" "JupiVsSatuMercuryrEarthhtnrtuer" []
  putStrLn "ok 768 HEP_OK_TOKEN"
  check 769 "VenusUranuscMercryMarturnnercuryrcury" "VenusUranuscMercryMarsMSaturneMercuryrcury" []
  putStrLn "ok 769 HEP_OK_TOKEN"
  check 770 "MSaturnercury" "MarsMSaturrneMercuryrcurypiter" []
  putStrLn "ok 770 HEP_OK_TOKEN"
  check 771 "uVnryMSaturnercury" "VsSatuMercuryrEarthhtn" []
  putStrLn "ok 771 HEP_OK_TOKEN"
  check 772 "MarrsMSaturneMercuryrcury" "S" []
  putStrLn "ok 772 HEP_OK_TOKEN"
  check 773 "pitter" "sVnJuMercurypiteruss" []
  putStrLn "ok 773 HEP_OK_TOKEN"
  check 774 "Neptune" "MEarthSaturnercury" []
  putStrLn "ok 774 HEP_OK_TOKEN"
  check 775 "SatuMercuryrEarthhtn" "NJuJpitereptune" []
  putStrLn "ok 775 HEP_OK_TOKEN"
  check 776 "JupMaNeptVeunMVenuscMercryarsMSaturneMercuryrcMVenusMercurycMercryarsMSaturneMercuryrcuryuryusuneiter" "Jupiter" []
  putStrLn "ok 776 HEP_OK_TOKEN"
  check 777 "SaturEarthn" "SaturEarthhtn" []
  putStrLn "ok 777 HEP_OK_TOKEN"
  check 778 "Mars" "Neptu" []
  putStrLn "ok 778 HEP_OK_TOKEN"
  check 779 "Venus" "ars" []
  putStrLn "ok 779 HEP_OK_TOKEN"
  check 780 "MVenuscMercryarsMSaturneMercuryrcury" "sVnJuMercurypiteruss" []
  putStrLn "ok 780 HEP_OK_TOKEN"
  check 781 "Mercuryuss" "Mercury" []
  putStrLn "ok 781 HEP_OK_TOKEN"
  check 782 "SaturEarthn" "SaturEaMSaturnercuryrthn" []
  putStrLn "ok 782 HEP_OK_TOKEN"
  check 783 "SaturuaEarthn" "SaturMSaturnerScuryaEarthn" []
  putStrLn "ok 783 HEP_OK_TOKEN"
  check 784 "VVMSaturnerScuryenus" "MarsMSaturrneMercuryrcurypiter" []
  putStrLn "ok 784 HEP_OK_TOKEN"
  check 785 "VenuMarssUranuscMercryMarturnnercuryrcury" "VenusUranuscMercryMarsMSaturneMercuryrcury" []
  putStrLn "ok 785 HEP_OK_TOKEN"
  check 786 "NJuJpitereptJupirsVnusrune" "NJuJpitereptJupirsVnusrune" []
  putStrLn "ok 786 HEP_OK_TOKEN"
  check 787 "Plluto" "Mercury" []
  putStrLn "ok 787 HEP_OK_TOKEN"
  check 788 "MuSaturnercurMarsy" "MSaturnercury" []
  putStrLn "ok 788 HEP_OK_TOKEN"
  check 789 "SaturEarthn" "rJupiter" []
  putStrLn "ok 789 HEP_OK_TOKEN"
  check 790 "nVnuss" "Vnuss" []
  putStrLn "ok 790 HEP_OK_TOKEN"
  check 791 "pitter" "pitter" []
  putStrLn "ok 791 HEP_OK_TOKEN"
  check 792 "Venus" "MJupirsVnusrs" []
  putStrLn "ok 792 HEP_OK_TOKEN"
  check 793 "lPlutEa" "eJupirter" []
  putStrLn "ok 793 HEP_OK_TOKEN"
  check 794 "MarsMSaturneMercuryrcuryrSaturn" "MarsMSaturneMercuryrcuryrSaturn" []
  putStrLn "ok 794 HEP_OK_TOKEN"
  check 795 "Uranus" "S" []
  putStrLn "ok 795 HEP_OK_TOKEN"
  check 796 "VMaNeptunePlutEas" "VVenus" []
  putStrLn "ok 796 HEP_OK_TOKEN"
  check 797 "MSaturnerScury" "MuSaturnercurMarsy" []
  putStrLn "ok 797 HEP_OK_TOKEN"
  check 798 "VsSatuMercuryrEarthhtn" "VsSatuMercuryrEarthhtn" []
  putStrLn "ok 798 HEP_OK_TOKEN"
  check 799 "JuMerJuMercurypitercypiter" "JuepiMSatuyter" []
  putStrLn "ok 799 HEP_OK_TOKEN"

chunk0016 :: IO ()
chunk0016 = do
  check 800 "JuMerJuMercurypitercurypiter" "VsSatuMercuryrEarthhtn" []
  putStrLn "ok 800 HEP_OK_TOKEN"
  check 801 "aSatturEarthn" "aSaturEarthn" []
  putStrLn "ok 801 HEP_OK_TOKEN"
  check 802 "MSMaturnercury" "MarsMSaturrneMercuryrcurypiter" []
  putStrLn "ok 802 HEP_OK_TOKEN"
  check 803 "NJuJpitereptJupirsVnusrune" "SatuMercuryrEarthhtn" []
  putStrLn "ok 803 HEP_OK_TOKEN"
  check 804 "MarsMSaturrneMercuryrcurypiter" "Mercury" []
  putStrLn "ok 804 HEP_OK_TOKEN"
  check 805 "PllutVenuscMercry" "Plluto" []
  putStrLn "ok 805 HEP_OK_TOKEN"
  check 806 "sMVsSatuMercuryrEarthhtnaNeptunUranuseVeunusVnus" "sMVsSatuMercuryrEarthhtnaNeptunUranuseVeunusVnus" []
  putStrLn "ok 806 HEP_OK_TOKEN"
  check 807 "MaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusune" "JuJuepiMSatuyterpirter" []
  putStrLn "ok 807 HEP_OK_TOKEN"
  check 808 "Vnssus" "Jupiter" []
  putStrLn "ok 808 HEP_OK_TOKEN"
  check 809 "Jupirter" "r" []
  putStrLn "ok 809 HEP_OK_TOKEN"
  check 810 "VsSatuMercuryrEarthhhtnJupiter" "Neptu" []
  putStrLn "ok 810 HEP_OK_TOKEN"
  check 811 "PlutEa" "PlutEa" []
  putStrLn "ok 811 HEP_OK_TOKEN"
  check 812 "MarsMSaturneeMercuryrcuryrpSiter" "MarsMSaturneMercuryrcurypiter" []
  putStrLn "ok 812 HEP_OK_TOKEN"
  check 813 "Juipirter" "uVnus" []
  putStrLn "ok 813 HEP_OK_TOKEN"
  check 814 "VenuscMercry" "Mercrry" []
  putStrLn "ok 814 HEP_OK_TOKEN"
  check 815 "uVnryMSaturnercury" "VsSatuMercuryrEanJupiter" []
  putStrLn "ok 815 HEP_OK_TOKEN"
  check 816 "MaNeptune" "MaNeptune" []
  putStrLn "ok 816 HEP_OK_TOKEN"
  check 817 "MSaturnercursy" "MSaturJupiitaernercurMarsy" []
  putStrLn "ok 817 HEP_OK_TOKEN"
  check 818 "JupMaNeptVeunMVenuscMercryarsMSaturneMercuryrcMVenusMercurycMercryarsMSaturneMercuryrcuryuryusuneiter" "VsSatuMercuryrEarthhhtnJupiter" []
  putStrLn "ok 818 HEP_OK_TOKEN"
  check 819 "uss" "uss" []
  putStrLn "ok 819 HEP_OK_TOKEN"
  check 820 "MaNeptVeunMVenuscMercryarsMSaturneMercuryrcuryusune" "lPlutEa" []
  putStrLn "ok 820 HEP_OK_TOKEN"
  check 821 "tu" "tu" []
  putStrLn "ok 821 HEP_OK_TOKEN"
  check 822 "MarsMSaturneMercuryrcurypiter" "MarsMSaturneMercuryuVnyMSaturnercuryrcurypiter" []
  putStrLn "ok 822 HEP_OK_TOKEN"
  check 823 "uVnus" "VeuNeptunMarsMSaturneMercuryrcurypitereVnusnus" []
  putStrLn "ok 823 HEP_OK_TOKEN"
  check 824 "MaMarsMSaturneuMercueryrcurys" "VMVsSatuMercuryrEarthhtnaNeptunUranuses" []
  putStrLn "ok 824 HEP_OK_TOKEN"
  check 825 "uVnMSaturnercury" "MarsMSaeMercuryrcury" []
  putStrLn "ok 825 HEP_OK_TOKEN"
  check 826 "Juipirter" "MarsMSaturneuMercuryrcury" []
  putStrLn "ok 826 HEP_OK_TOKEN"
  check 827 "SaturEarnttn" "SaturEarnthhtn" []
  putStrLn "ok 827 HEP_OK_TOKEN"
  check 828 "MSaturnercury" "MarsMSaturrneMercuryrcuMSaturnercursyrypiter" []
  putStrLn "ok 828 HEP_OK_TOKEN"
  check 829 "MSaturnercury" "MSatuy" []
  putStrLn "ok 829 HEP_OK_TOKEN"
  check 830 "Mercyry" "JupNeptuneVnurter" []
  putStrLn "ok 830 HEP_OK_TOKEN"
  check 831 "MeVMVsSatuMercuryrEarthhtnaNeptunUranusesrcury" "Mercury" []
  putStrLn "ok 831 HEP_OK_TOKEN"
  check 832 "SaturEarJupirtthhtn" "VeunMVenuscMercryarsMSaturneMercuryrcuryus" []
  putStrLn "ok 832 HEP_OK_TOKEN"
  check 833 "Jupiiter" "Pluto" []
  putStrLn "ok 833 HEP_OK_TOKEN"
  check 834 "JupirsVnusr" "Neptu" []
  putStrLn "ok 834 HEP_OK_TOKEN"
  check 835 "Neputune" "MEarthSaturnercury" []
  putStrLn "ok 835 HEP_OK_TOKEN"
  check 836 "MaNeptunJuMerJuMercurypitercypiteJupiiterre" "SaturEa" []
  putStrLn "ok 836 HEP_OK_TOKEN"
  check 837 "VenusUranuscMercryMarsMSaturneMercuryrcury" "uVunus" []
  putStrLn "ok 837 HEP_OK_TOKEN"
  check 838 "MVenusMercurycMercryarsMSaturneMercuryrcury" "Mercyry" []
  putStrLn "ok 838 HEP_OK_TOKEN"
  check 839 "NepMercurrMSaturnercuryyttu" "Neptuu" []
  putStrLn "ok 839 HEP_OK_TOKEN"
  check 840 "Neptuu" "Neptuu" []
  putStrLn "ok 840 HEP_OK_TOKEN"
  check 841 "SaturuaEarthn" "MSaturnercury" []
  putStrLn "ok 841 HEP_OK_TOKEN"
  check 842 "SaturEaMSaturnercuryrthn" "SaturEaMSaturnercuryrthn" []
  putStrLn "ok 842 HEP_OK_TOKEN"
  check 843 "NeptuSatuMercuryrEarthhtn" "Neptu" []
  putStrLn "ok 843 HEP_OK_TOKEN"
  check 844 "Uranurs" "UranuMercurMSaturnercuryys" []
  putStrLn "ok 844 HEP_OK_TOKEN"
  check 845 "uVnryMSaturnercury" "VhsSatuMercuryrEarthhtn" []
  putStrLn "ok 845 HEP_OK_TOKEN"
  check 846 "Pllutlo" "Mercury" []
  putStrLn "ok 846 HEP_OK_TOKEN"
  check 847 "Neptu" "MuSaturnercurMarsy" []
  putStrLn "ok 847 HEP_OK_TOKEN"
  check 848 "Mercuryuss" "Venus" []
  putStrLn "ok 848 HEP_OK_TOKEN"
  check 849 "SaturEarthhcMercrytn" "SaturEarthhtn" []
  putStrLn "ok 849 HEP_OK_TOKEN"

chunk0017 :: IO ()
chunk0017 = do
  check 850 "SaturEa" "MercurMSaturnercuryy" []
  putStrLn "ok 850 HEP_OK_TOKEN"
  check 851 "ssVnuss" "ssVnuss" []
  putStrLn "ok 851 HEP_OK_TOKEN"
  check 852 "sMVsSatuMercuryrEarthhMaNeptuunetnaNeptunUranuseVeunusVnus" "Venus" []
  putStrLn "ok 852 HEP_OK_TOKEN"
  check 853 "pitter" "rpJupiter" []
  putStrLn "ok 853 HEP_OK_TOKEN"
  check 854 "Pllluto" "Mercury" []
  putStrLn "ok 854 HEP_OK_TOKEN"
  check 855 "aaSaturEarthn" "MVenuscMercryarsMSaturneMercuryrcury" []
  putStrLn "ok 855 HEP_OK_TOKEN"
  check 856 "JuMcurypiter" "JuMercurypiter" []
  putStrLn "ok 856 HEP_OK_TOKEN"
  check 857 "uVnMSaturnercuVenusry" "ars" []
  putStrLn "ok 857 HEP_OK_TOKEN"
  check 858 "MarsMSaturrneMercuryrcuMSaturnercursyrypiter" "MarsMSaturrneMerycuryrcuMSaturnercursyrypiter" []
  putStrLn "ok 858 HEP_OK_TOKEN"
  check 859 "Neptu" "VenusUranuscMercryMarturnnercuryrcury" []
  putStrLn "ok 859 HEP_OK_TOKEN"
  check 860 "SaturEarthhttn" "SaturEarthn" []
  putStrLn "ok 860 HEP_OK_TOKEN"
  check 861 "SatuMercuryrEarthhtn" "SatuMercMJupirsVnusrsrthhtn" []
  putStrLn "ok 861 HEP_OK_TOKEN"
  check 862 "JupirsVnusr" "uVnMSaturnercuVenusry" []
  putStrLn "ok 862 HEP_OK_TOKEN"
  check 863 "MaNeptunePlutEa" "MarsMSaturrneMercuryrcurypiter" []
  putStrLn "ok 863 HEP_OK_TOKEN"
  check 864 "JupNeptuneVMVenusMercurycMercryarsMSaturneMercuryrcurynusirter" "JupNeptuneVnusirter" []
  putStrLn "ok 864 HEP_OK_TOKEN"
  check 865 "MarsMSaturneMercuryrcurypiteMaNeptuuner" "Mercury" []
  putStrLn "ok 865 HEP_OK_TOKEN"
  check 866 "SaturEarrthhttn" "SaturEarrthhttn" []
  putStrLn "ok 866 HEP_OK_TOKEN"
  check 867 "SatturEarthn" "MaNeptune" []
  putStrLn "ok 867 HEP_OK_TOKEN"
  check 868 "Mercury" "Neptu" []
  putStrLn "ok 868 HEP_OK_TOKEN"
  check 869 "SatuVsrEarthn" "Jupiitier" []
  putStrLn "ok 869 HEP_OK_TOKEN"
  check 870 "MrcrrysVeunusVnus" "MrcrrysVeunusVnus" []
  putStrLn "ok 870 HEP_OK_TOKEN"
  check 871 "MarsMtSaturneMercuryrcurypiteMaNeptuuner" "yuVnyMSaturnercury" []
  putStrLn "ok 871 HEP_OK_TOKEN"
  check 872 "Usranus" "Jupiter" []
  putStrLn "ok 872 HEP_OK_TOKEN"
  check 873 "MarsMSaturneuMercuryrcury" "MarsMSaturneuMercuryrcury" []
  putStrLn "ok 873 HEP_OK_TOKEN"
  check 874 "VsSatuMerrcuryrEarthhtn" "VsSatuMercuryrEarthhtn" []
  putStrLn "ok 874 HEP_OK_TOKEN"
  check 875 "uVnMSaturnercuVenusry" "Plluto" []
  putStrLn "ok 875 HEP_OK_TOKEN"
  check 876 "Jupititer" "Jupititer" []
  putStrLn "ok 876 HEP_OK_TOKEN"
  check 877 "MSatuy" "yuVnyMSaturnercury" []
  putStrLn "ok 877 HEP_OK_TOKEN"
  check 878 "sMMars" "VVs" []
  putStrLn "ok 878 HEP_OK_TOKEN"
  check 879 "uJuMerJuMercurypitercurypiterVnMSaturnMaMarsMSaturneuMercueryrcurysercury" "uVnMSaurnercury" []
  putStrLn "ok 879 HEP_OK_TOKEN"
  check 880 "sVnJuMercuuirypiteruss" "sVnJuMercurypiteruss" []
  putStrLn "ok 880 HEP_OK_TOKEN"
  check 881 "MarsMSaturneMerMcuryrcuryPluto" "Mercury" []
  putStrLn "ok 881 HEP_OK_TOKEN"
  check 882 "MarsMSaturneMerMcauryrcuryPluto" "Mercury" []
  putStrLn "ok 882 HEP_OK_TOKEN"
  check 883 "Neptu" "Vnssus" []
  putStrLn "ok 883 HEP_OK_TOKEN"
  check 884 "sVnJuMercurypiteruss" "aSaturEarthn" []
  putStrLn "ok 884 HEP_OK_TOKEN"
  check 885 "VsSatuMercury" "VsSatuMercuryrEarthEahtn" []
  putStrLn "ok 885 HEP_OK_TOKEN"
  check 886 "SaturEarthhhtn" "SaturEarthhtn" []
  putStrLn "ok 886 HEP_OK_TOKEN"
  check 887 "MarrsMSaturneMercuryrcurJupirter" "MarrsMSaturneMercuryrcurJupirtery" []
  putStrLn "ok 887 HEP_OK_TOKEN"
  check 888 "cMercPllutVenuscMercryy" "cMercMry" []
  putStrLn "ok 888 HEP_OK_TOKEN"
  check 889 "Mercrcrry" "Merrcrry" []
  putStrLn "ok 889 HEP_OK_TOKEN"
  check 890 "cMercry" "SaturEaMSaturnercuryrthn" []
  putStrLn "ok 890 HEP_OK_TOKEN"
  check 891 "PlutVenuscMMarsMSaturneMercuryrcuryercrPlutEao" "Pluto" []
  putStrLn "ok 891 HEP_OK_TOKEN"
  check 892 "VenusUranuscMercryMaMaNeptunJuMerJuMeVnusteJupiiterrercury" "VenusUranuscMercryMaMaNeptunJuMerJuMeVnusteJupiiterrercury" []
  putStrLn "ok 892 HEP_OK_TOKEN"
  check 893 "Neptu" "JuMcurypiter" []
  putStrLn "ok 893 HEP_OK_TOKEN"
  check 894 "SS" "r" []
  putStrLn "ok 894 HEP_OK_TOKEN"
  check 895 "JupirsVnusr" "uVnMSaturnMaNeptuuneercuVenusry" []
  putStrLn "ok 895 HEP_OK_TOKEN"
  check 896 "NVVMSaturnerScuryenuseptu" "Vnssus" []
  putStrLn "ok 896 HEP_OK_TOKEN"
  check 897 "pittper" "pittper" []
  putStrLn "ok 897 HEP_OK_TOKEN"
  check 898 "JupiVsSatuMercuryrEarthhtnrtuer" "MEarthSaturnercury" []
  putStrLn "ok 898 HEP_OK_TOKEN"
  check 899 "PlutEa" "SaturMSaturnerScuryaEarthn" []
  putStrLn "ok 899 HEP_OK_TOKEN"

chunk0018 :: IO ()
chunk0018 = do
  check 900 "NVVuMSaturnerScuryenuseptu" "NVVMSaturnerScuryenuseptu" []
  putStrLn "ok 900 HEP_OK_TOKEN"
  check 901 "MuStatuy" "MSatuy" []
  putStrLn "ok 901 HEP_OK_TOKEN"
  check 902 "MSaturnerccury" "MEarthSaturnercury" []
  putStrLn "ok 902 HEP_OK_TOKEN"
  check 903 "cMercPllutVenEarcryy" "cMercPllutVenuscMercryy" []
  putStrLn "ok 903 HEP_OK_TOKEN"
  check 904 "Jupiitier" "Juppiter" []
  putStrLn "ok 904 HEP_OK_TOKEN"
  check 905 "VsSatuMerrcuryrEaarthhtn" "VsSatuMercuryrEarthhtn" []
  putStrLn "ok 905 HEP_OK_TOKEN"
  check 906 "SaturEarrathn" "Earth" []
  putStrLn "ok 906 HEP_OK_TOKEN"
  check 907 "Uranurs" "MarsMSaturneMerMcuryrcuryPluto" []
  putStrLn "ok 907 HEP_OK_TOKEN"
  check 908 "MSaturnerScury" "NeptMarsMSaturneeMercuryrcuryrpSiteruu" []
  putStrLn "ok 908 HEP_OK_TOKEN"
  check 909 "auaSaturEarthn" "MVenuscMercryarsMSaturneMercuryrcury" []
  putStrLn "ok 909 HEP_OK_TOKEN"
  check 910 "sVnJuMercurypiteruss" "sVnJuMercurypiteruss" []
  putStrLn "ok 910 HEP_OK_TOKEN"
  check 911 "MarsMSaturneMpercuryrScurypitePlutEar" "MaNeptunJuMerJuMercurypitercypiteJupiiterre" []
  putStrLn "ok 911 HEP_OK_TOKEN"
  check 912 "Mss" "MarsMSatMurneuMercuryrcury" []
  putStrLn "ok 912 HEP_OK_TOKEN"
  check 913 "MSaturnercucry" "MSMaturnercury" []
  putStrLn "ok 913 HEP_OK_TOKEN"
  check 914 "SatulPlurtEaruaEarthn" "SaturuaEarthn" []
  putStrLn "ok 914 HEP_OK_TOKEN"
  check 915 "MSaturJupiitaernercurMarsy" "MuSaturnercurMarsy" []
  putStrLn "ok 915 HEP_OK_TOKEN"
  check 916 "MarsMSMSaturnercurMarsyaturneMercuryrcuryPluto" "Mercury" []
  putStrLn "ok 916 HEP_OK_TOKEN"
  check 917 "Jupititer" "JupiUranusterupititer" []
  putStrLn "ok 917 HEP_OK_TOKEN"
  check 918 "MercurrMSaturnercuryy" "Jupiter" []
  putStrLn "ok 918 HEP_OK_TOKEN"
  check 919 "VsSatuMerrcuryrEarthhtn" "uVnMSaturnMaNeptuuneercuVenusry" []
  putStrLn "ok 919 HEP_OK_TOKEN"
  check 920 "VsSaSaturEarrathnMerrcuryrEarthhtn" "uVnMSaturnMaNeptuuneercuVenusry" []
  putStrLn "ok 920 HEP_OK_TOKEN"
  check 921 "MarsMSaturneMpercuryrScurypitePrlutEar" "MaNeptunJuMerJuMercurypitercypiteJupiiterre" []
  putStrLn "ok 921 HEP_OK_TOKEN"
  check 922 "SaturEarrathn" "V" []
  putStrLn "ok 922 HEP_OK_TOKEN"
  check 923 "MaNepMtune" "JuJuepiMSatuyterpirterpitter" []
  putStrLn "ok 923 HEP_OK_TOKEN"
  check 924 "VenuscMMarsMSaturneMercuryrcuryercrPlutEa" "PlutVenuscMMarsMSaturneMercuryrcuryercrPlutEao" []
  putStrLn "ok 924 HEP_OK_TOKEN"
  check 925 "VsSatuMerrcuryrEaarthMuSatursyhtn" "VsSatuMercuryrEarthhtn" []
  putStrLn "ok 925 HEP_OK_TOKEN"
  check 926 "MarsMSaturneMVsSatuMercuryrEarthhhtnJupiterercuryrcurypiter" "MarsMSaturneMercuryrcurypiter" []
  putStrLn "ok 926 HEP_OK_TOKEN"
  check 927 "SatuMhercuryrEarthhtn" "SatuMhercuryrEthhtn" []
  putStrLn "ok 927 HEP_OK_TOKEN"
  check 928 "JupiitierSatulPlurtEaruaEarthn" "Santurn" []
  putStrLn "ok 928 HEP_OK_TOKEN"
  check 929 "MJuMcurypiterSaturnercucry" "MSMaturnercury" []
  putStrLn "ok 929 HEP_OK_TOKEN"
  check 930 "JuepiMSatuyter" "JuepiMSatuyter" []
  putStrLn "ok 930 HEP_OK_TOKEN"
  check 931 "MSatuy" "uVnus" []
  putStrLn "ok 931 HEP_OK_TOKEN"
  check 932 "auaSaturEarthn" "JupiitierSatulPlurtEaruaEarthn" []
  putStrLn "ok 932 HEP_OK_TOKEN"
  check 933 "MaNeptVeunMVenusccMercryarsMSaturneMercuryrcuryusune" "MaNeptVeunMVenusccMercryarsMSaturneMercuryrcuryusune" []
  putStrLn "ok 933 HEP_OK_TOKEN"
  check 934 "Jupiter" "VeunMVenuscMercryarsMSaturyus" []
  putStrLn "ok 934 HEP_OK_TOKEN"
  check 935 "JupirsVnusr" "uVnMSJuMerJuMercurypitercypiteJupiiterraturnMaNeptuuneercuVenusry" []
  putStrLn "ok 935 HEP_OK_TOKEN"
  check 936 "MarsMSaturneMercuryrcurypiter" "MarsMSaturneMercuryrcurypaSaturEarthnitMercrryer" []
  putStrLn "ok 936 HEP_OK_TOKEN"
  check 937 "VnssMarrsMSaturneMercuryrcuryus" "Vnssus" []
  putStrLn "ok 937 HEP_OK_TOKEN"
  check 938 "tpitMarsMSaturneMpercuryrScurypitePlutEarter" "sVnJuMercurypiteruss" []
  putStrLn "ok 938 HEP_OK_TOKEN"
  check 939 "MaNeMarsMSMSaturnercurMarsyaturneMercuryrcuryPlutoptune" "MaNeptunePlutEa" []
  putStrLn "ok 939 HEP_OK_TOKEN"
  check 940 "MaaNepMtune" "sMVsSatuMercuryrEarthhtnaNeptunUranuseVeunusVnus" []
  putStrLn "ok 940 HEP_OK_TOKEN"
  check 941 "pittper" "pitrtper" []
  putStrLn "ok 941 HEP_OK_TOKEN"
  check 942 "Nepttu" "uVunus" []
  putStrLn "ok 942 HEP_OK_TOKEN"
  check 943 "NeptuSaEarthhtn" "NeplPlutEaPlllutou" []
  putStrLn "ok 943 HEP_OK_TOKEN"
  check 944 "uVnrySaturEaMSaturnercuryrthncury" "uVnryMSaturnercury" []
  putStrLn "ok 944 HEP_OK_TOKEN"
  check 945 "SaturEarnttn" "Jupiitier" []
  putStrLn "ok 945 HEP_OK_TOKEN"
  check 946 "MarsMSaturneeMercuryrcuryrpSiter" "MarsMSaturneMercuryrcurSypiter" []
  putStrLn "ok 946 HEP_OK_TOKEN"
  check 947 "Ea" "cMercPllutVenEarcryy" []
  putStrLn "ok 947 HEP_OK_TOKEN"
  check 948 "MarsMSMSaturnercurMarsyaturneMercuryrcury" "MarsMSMSaturnercurMarsyaturneMercuryrcuryPluto" []
  putStrLn "ok 948 HEP_OK_TOKEN"
  check 949 "SaturEarthn" "SaturEaJupiUranusterMSaturnercuryrthn" []
  putStrLn "ok 949 HEP_OK_TOKEN"

chunk0019 :: IO ()
chunk0019 = do
  check 950 "MuSatursy" "MarsMSaturneuMercuryrcury" []
  putStrLn "ok 950 HEP_OK_TOKEN"
  check 951 "VsSatuMercuryrEarrthhtnJuepiMSatuyter" "JuepiMSatuyter" []
  putStrLn "ok 951 HEP_OK_TOKEN"
  check 952 "MSatuy" "yuVnyMrSaturnercury" []
  putStrLn "ok 952 HEP_OK_TOKEN"
  check 953 "MarsMSaturneMercuryrcurypiteMaNeptuuner" "MercMury" []
  putStrLn "ok 953 HEP_OK_TOKEN"
  check 954 "Jupirter" "MaNeptuune" []
  putStrLn "ok 954 HEP_OK_TOKEN"
  check 955 "Mercyry" "MaNeptunJuMerJuMercurypitercypiteJupiiterre" []
  putStrLn "ok 955 HEP_OK_TOKEN"
  check 956 "VsSatuMercuryrEarthhtn" "VsSatuMercuryrEarrthhNeputunetn" []
  putStrLn "ok 956 HEP_OK_TOKEN"
  check 957 "MarsMSMSaturnercurMarsyaturMarsMSaturneMercuryrcurypiteMaNeptuunerneMercuryrcuryPluto" "MarsMSMSaturnercurMarsyaturneMercuryrcury" []
  putStrLn "ok 957 HEP_OK_TOKEN"
  check 958 "NepMercurrMSaturnercuryyttu" "rpJupiter" []
  putStrLn "ok 958 HEP_OK_TOKEN"
  check 959 "VsSatuMercuryrEarrthhtn" "MarrsMSaturneMercuryrcury" []
  putStrLn "ok 959 HEP_OK_TOKEN"
  check 960 "Jupirter" "uss" []
  putStrLn "ok 960 HEP_OK_TOKEN"
  check 961 "VnssusNeptuu" "pitterNeptuMSaturneVeunMVenuscMercryarsMSaturneMercuryrcuryusrScuryu" []
  putStrLn "ok 961 HEP_OK_TOKEN"
  check 962 "MarsMSaturneMpercuryrScurypitePlutEar" "VenuMarssUranuscMerccryMarturnnercuryrcury" []
  putStrLn "ok 962 HEP_OK_TOKEN"
  check 963 "JupNeptuneVnusirter" "MarrsMSaturneMercuryrcury" []
  putStrLn "ok 963 HEP_OK_TOKEN"
  check 964 "sMVsSatuMercuryrEarthhMaNeptuunMaNeptVeunMVenusccMercryarsMSaturneMercuryrcuryusuneetnaNeptunUranuseVeunusVnus" "MarsMSaturneMercuryrcurypaSaturEarthnitMercrryer" []
  putStrLn "ok 964 HEP_OK_TOKEN"
  check 965 "JuJuepiMSatuyterpirterpitter" "Jupiter" []
  putStrLn "ok 965 HEP_OK_TOKEN"
  check 966 "MarsMSaturrneMercuryrcurypiter" "VsSatuMercuryrEarthhhtnJupiter" []
  putStrLn "ok 966 HEP_OK_TOKEN"
  check 967 "JuMercurypiter" "JVsSatuMercuryrEarthEahtnuMercurypiter" []
  putStrLn "ok 967 HEP_OK_TOKEN"
  check 968 "NeptuSaEarthhtn" "MarsMSaturneMercuryrcuryPluto" []
  putStrLn "ok 968 HEP_OK_TOKEN"
  check 969 "JuepiMSatuyteVenuMarssUranuscMerccryMarturnnercuryrcury" "JuepiMSatuyter" []
  putStrLn "ok 969 HEP_OK_TOKEN"
  check 970 "NVVuMSaturnerScuryenuseptu" "NVVuMSaturnerScuryenuseptu" []
  putStrLn "ok 970 HEP_OK_TOKEN"
  check 971 "uss" "ssVnJuVeuNeptuneVnusnusMercuuirypiterusss" []
  putStrLn "ok 971 HEP_OK_TOKEN"
  check 972 "Jupr" "NeptuneVnus" []
  putStrLn "ok 972 HEP_OK_TOKEN"
  check 973 "Venus" "NepMercurrMSaturnercuryyttu" []
  putStrLn "ok 973 HEP_OK_TOKEN"
  check 974 "McMercrySatuy" "PlutuVnMSaturnercuryoV" []
  putStrLn "ok 974 HEP_OK_TOKEN"

main :: IO ()
main = do
  hSetBuffering stdout LineBuffering
  chunk0000
  chunk0001
  chunk0002
  chunk0003
  chunk0004
  chunk0005
  chunk0006
  chunk0007
  chunk0008
  chunk0009
  chunk0010
  chunk0011
  chunk0012
  chunk0013
  chunk0014
  chunk0015
  chunk0016
  chunk0017
  chunk0018
  chunk0019
  putStrLn "OK"
