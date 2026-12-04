import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair04x17

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [-8,7],
   [-10,9],
   [2],
   [10],
   [-12,11],
   [-14,13],
   [-16,15],
   [-18,17],
   [-20,19],
   [-22,21],
   [-24,23],
   [-26,25],
   [-28,27],
   [-30,29],
   [-32,31],
   [-34,33],
   [-36,35],
   [-38,37],
   [-40,39],
   [-42,41],
   [-44,43]]

private def chunk1 : List (List Int) :=
  [[-46,45],
   [12],
   [46],
   [-47,1],
   [-47,-2],
   [47,-1,2],
   [-48,3],
   [-48,-4],
   [48,-3,4],
   [-49,5],
   [-49,-6],
   [49,-5,6],
   [-50,7],
   [-50,-8],
   [50,-7,8],
   [-51,9],
   [-51,-10],
   [51,-9,10],
   [47,48,49,50,51],
   [-52,1],
   [-52,11],
   [52,-1,-11],
   [-52,2],
   [-52,12]]

private def chunk2 : List (List Int) :=
  [[-53,1],
   [-53,13],
   [53,-1,-13],
   [-54,3],
   [-54,11],
   [54,-3,-11],
   [-53,2,54],
   [-53,14,54],
   [-2,-14,-54],
   [-54,4,53],
   [-54,12,53],
   [-4,-12,-53],
   [-55,1],
   [-55,15],
   [55,-1,-15],
   [-56,3],
   [-56,13],
   [56,-3,-13],
   [-57,5],
   [-57,11],
   [57,-5,-11],
   [-55,2,56,57],
   [-55,16,56,57],
   [-2,-16,-56]]

private def chunk3 : List (List Int) :=
  [[-2,-16,-57],
   [-56,4,55,57],
   [-56,14,55,57],
   [-4,-14,-55],
   [-4,-14,-57],
   [-57,6,55,56],
   [-57,12,55,56],
   [-6,-12,-55],
   [-6,-12,-56],
   [-58,1],
   [-58,17],
   [58,-1,-17],
   [-59,3],
   [-59,15],
   [59,-3,-15],
   [-60,5],
   [-60,13],
   [60,-5,-13],
   [-61,7],
   [-61,11],
   [61,-7,-11],
   [-58,2,59,60,61],
   [-58,18,59,60,61],
   [-2,-18,-59]]

private def chunk4 : List (List Int) :=
  [[-2,-18,-60],
   [-2,-18,-61],
   [-59,4,58,60,61],
   [-59,16,58,60,61],
   [-4,-16,-58],
   [-4,-16,-60],
   [-4,-16,-61],
   [-60,6,58,59,61],
   [-60,14,58,59,61],
   [-6,-14,-58],
   [-6,-14,-59],
   [-6,-14,-61],
   [-61,8,58,59,60],
   [-61,12,58,59,60],
   [-8,-12,-58],
   [-8,-12,-59],
   [-8,-12,-60],
   [-62,1],
   [-62,19],
   [62,-1,-19],
   [-63,3],
   [-63,17],
   [63,-3,-17],
   [-64,5]]

private def chunk5 : List (List Int) :=
  [[-64,15],
   [64,-5,-15],
   [-65,7],
   [-65,13],
   [65,-7,-13],
   [-66,9],
   [-66,11],
   [66,-9,-11],
   [-62,2,63,64,65,66],
   [-62,20,63,64,65,66],
   [-2,-20,-63],
   [-2,-20,-64],
   [-2,-20,-65],
   [-2,-20,-66],
   [-63,4,62,64,65,66],
   [-63,18,62,64,65,66],
   [-4,-18,-62],
   [-4,-18,-64],
   [-4,-18,-65],
   [-4,-18,-66],
   [-64,6,62,63,65,66],
   [-64,16,62,63,65,66],
   [-6,-16,-62],
   [-6,-16,-63]]

private def chunk6 : List (List Int) :=
  [[-6,-16,-65],
   [-6,-16,-66],
   [-65,8,62,63,64,66],
   [-65,14,62,63,64,66],
   [-8,-14,-62],
   [-8,-14,-63],
   [-8,-14,-64],
   [-8,-14,-66],
   [-66,10,62,63,64,65],
   [-66,12,62,63,64,65],
   [-10,-12,-62],
   [-10,-12,-63],
   [-10,-12,-64],
   [-10,-12,-65],
   [-67,1],
   [-67,21],
   [67,-1,-21],
   [-68,3],
   [-68,19],
   [68,-3,-19],
   [-69,5],
   [-69,17],
   [69,-5,-17],
   [-70,7]]

private def chunk7 : List (List Int) :=
  [[-70,15],
   [70,-7,-15],
   [-71,9],
   [-71,13],
   [71,-9,-13],
   [-67,2,68,69,70,71],
   [-67,22,68,69,70,71],
   [-2,-22,-68],
   [-2,-22,-69],
   [-2,-22,-70],
   [-2,-22,-71],
   [-68,4,67,69,70,71],
   [-68,20,67,69,70,71],
   [-4,-20,-67],
   [-4,-20,-69],
   [-4,-20,-70],
   [-4,-20,-71],
   [-69,6,67,68,70,71],
   [-69,18,67,68,70,71],
   [-6,-18,-67],
   [-6,-18,-68],
   [-6,-18,-70],
   [-6,-18,-71],
   [-70,8,67,68,69,71]]

private def chunk8 : List (List Int) :=
  [[-70,16,67,68,69,71],
   [-8,-16,-67],
   [-8,-16,-68],
   [-8,-16,-69],
   [-8,-16,-71],
   [-71,10,67,68,69,70],
   [-71,14,67,68,69,70],
   [-10,-14,-67],
   [-10,-14,-68],
   [-10,-14,-69],
   [-10,-14,-70],
   [-72,1],
   [-72,23],
   [72,-1,-23],
   [-73,3],
   [-73,21],
   [73,-3,-21],
   [-74,5],
   [-74,19],
   [74,-5,-19],
   [-75,7],
   [-75,17],
   [75,-7,-17],
   [-76,9]]

private def chunk9 : List (List Int) :=
  [[-76,15],
   [76,-9,-15],
   [-72,2,73,74,75,76],
   [-72,24,73,74,75,76],
   [-2,-24,-73],
   [-2,-24,-74],
   [-2,-24,-75],
   [-2,-24,-76],
   [-73,4,72,74,75,76],
   [-73,22,72,74,75,76],
   [-4,-22,-72],
   [-4,-22,-74],
   [-4,-22,-75],
   [-4,-22,-76],
   [-74,6,72,73,75,76],
   [-74,20,72,73,75,76],
   [-6,-20,-72],
   [-6,-20,-73],
   [-6,-20,-75],
   [-6,-20,-76],
   [-75,8,72,73,74,76],
   [-75,18,72,73,74,76],
   [-8,-18,-72],
   [-8,-18,-73]]

private def chunk10 : List (List Int) :=
  [[-8,-18,-74],
   [-8,-18,-76],
   [-76,10,72,73,74,75],
   [-76,16,72,73,74,75],
   [-10,-16,-72],
   [-10,-16,-73],
   [-10,-16,-74],
   [-10,-16,-75],
   [-77,1],
   [-77,25],
   [77,-1,-25],
   [-78,3],
   [-78,23],
   [78,-3,-23],
   [-79,5],
   [-79,21],
   [79,-5,-21],
   [-80,7],
   [-80,19],
   [80,-7,-19],
   [-81,9],
   [-81,17],
   [81,-9,-17],
   [-77,2,78,79,80,81]]

private def chunk11 : List (List Int) :=
  [[-77,26,78,79,80,81],
   [-2,-26,-78],
   [-2,-26,-79],
   [-2,-26,-80],
   [-2,-26,-81],
   [-78,4,77,79,80,81],
   [-78,24,77,79,80,81],
   [-4,-24,-77],
   [-4,-24,-79],
   [-4,-24,-80],
   [-4,-24,-81],
   [-79,6,77,78,80,81],
   [-79,22,77,78,80,81],
   [-6,-22,-77],
   [-6,-22,-78],
   [-6,-22,-80],
   [-6,-22,-81],
   [-80,8,77,78,79,81],
   [-80,20,77,78,79,81],
   [-8,-20,-77],
   [-8,-20,-78],
   [-8,-20,-79],
   [-8,-20,-81],
   [-81,10,77,78,79,80]]

private def chunk12 : List (List Int) :=
  [[-81,18,77,78,79,80],
   [-10,-18,-77],
   [-10,-18,-78],
   [-10,-18,-79],
   [-10,-18,-80],
   [-82,1],
   [-82,27],
   [82,-1,-27],
   [-83,3],
   [-83,25],
   [83,-3,-25],
   [-84,5],
   [-84,23],
   [84,-5,-23],
   [-85,7],
   [-85,21],
   [85,-7,-21],
   [-86,9],
   [-86,19],
   [86,-9,-19],
   [-82,2,83,84,85,86],
   [-82,28,83,84,85,86],
   [-2,-28,-83],
   [-2,-28,-84]]

private def chunk13 : List (List Int) :=
  [[-2,-28,-85],
   [-2,-28,-86],
   [-83,4,82,84,85,86],
   [-83,26,82,84,85,86],
   [-4,-26,-82],
   [-4,-26,-84],
   [-4,-26,-85],
   [-4,-26,-86],
   [-84,6,82,83,85,86],
   [-84,24,82,83,85,86],
   [-6,-24,-82],
   [-6,-24,-83],
   [-6,-24,-85],
   [-6,-24,-86],
   [-85,8,82,83,84,86],
   [-85,22,82,83,84,86],
   [-8,-22,-82],
   [-8,-22,-83],
   [-8,-22,-84],
   [-8,-22,-86],
   [-86,10,82,83,84,85],
   [-86,20,82,83,84,85],
   [-10,-20,-82],
   [-10,-20,-83]]

private def chunk14 : List (List Int) :=
  [[-10,-20,-84],
   [-10,-20,-85],
   [-87,1],
   [-87,29],
   [87,-1,-29],
   [-88,3],
   [-88,27],
   [88,-3,-27],
   [-89,5],
   [-89,25],
   [89,-5,-25],
   [-90,7],
   [-90,23],
   [90,-7,-23],
   [-91,9],
   [-91,21],
   [91,-9,-21],
   [-87,2,88,89,90,91],
   [-87,30,88,89,90,91],
   [-2,-30,-88],
   [-2,-30,-89],
   [-2,-30,-90],
   [-2,-30,-91],
   [-88,4,87,89,90,91]]

private def chunk15 : List (List Int) :=
  [[-88,28,87,89,90,91],
   [-4,-28,-87],
   [-4,-28,-89],
   [-4,-28,-90],
   [-4,-28,-91],
   [-89,6,87,88,90,91],
   [-89,26,87,88,90,91],
   [-6,-26,-87],
   [-6,-26,-88],
   [-6,-26,-90],
   [-6,-26,-91],
   [-90,8,87,88,89,91],
   [-90,24,87,88,89,91],
   [-8,-24,-87],
   [-8,-24,-88],
   [-8,-24,-89],
   [-8,-24,-91],
   [-91,10,87,88,89,90],
   [-91,22,87,88,89,90],
   [-10,-22,-87],
   [-10,-22,-88],
   [-10,-22,-89],
   [-10,-22,-90],
   [-92,1]]

private def chunk16 : List (List Int) :=
  [[-92,31],
   [92,-1,-31],
   [-93,3],
   [-93,29],
   [93,-3,-29],
   [-94,5],
   [-94,27],
   [94,-5,-27],
   [-95,7],
   [-95,25],
   [95,-7,-25],
   [-96,9],
   [-96,23],
   [96,-9,-23],
   [-92,2,93,94,95,96],
   [-92,32,93,94,95,96],
   [-2,-32,-93],
   [-2,-32,-94],
   [-2,-32,-95],
   [-2,-32,-96],
   [-93,4,92,94,95,96],
   [-93,30,92,94,95,96],
   [-4,-30,-92],
   [-4,-30,-94]]

private def chunk17 : List (List Int) :=
  [[-4,-30,-95],
   [-4,-30,-96],
   [-94,6,92,93,95,96],
   [-94,28,92,93,95,96],
   [-6,-28,-92],
   [-6,-28,-93],
   [-6,-28,-95],
   [-6,-28,-96],
   [-95,8,92,93,94,96],
   [-95,26,92,93,94,96],
   [-8,-26,-92],
   [-8,-26,-93],
   [-8,-26,-94],
   [-8,-26,-96],
   [-96,10,92,93,94,95],
   [-96,24,92,93,94,95],
   [-10,-24,-92],
   [-10,-24,-93],
   [-10,-24,-94],
   [-10,-24,-95],
   [-97,1],
   [-97,33],
   [97,-1,-33],
   [-98,3]]

private def chunk18 : List (List Int) :=
  [[-98,31],
   [98,-3,-31],
   [-99,5],
   [-99,29],
   [99,-5,-29],
   [-100,7],
   [-100,27],
   [100,-7,-27],
   [-101,9],
   [-101,25],
   [101,-9,-25],
   [-97,2,98,99,100,101],
   [-97,34,98,99,100,101],
   [-2,-34,-98],
   [-2,-34,-99],
   [-2,-34,-100],
   [-2,-34,-101],
   [-98,4,97,99,100,101],
   [-98,32,97,99,100,101],
   [-4,-32,-97],
   [-4,-32,-99],
   [-4,-32,-100],
   [-4,-32,-101],
   [-99,6,97,98,100,101]]

private def chunk19 : List (List Int) :=
  [[-99,30,97,98,100,101],
   [-6,-30,-97],
   [-6,-30,-98],
   [-6,-30,-100],
   [-6,-30,-101],
   [-100,8,97,98,99,101],
   [-100,28,97,98,99,101],
   [-8,-28,-97],
   [-8,-28,-98],
   [-8,-28,-99],
   [-8,-28,-101],
   [-101,10,97,98,99,100],
   [-101,26,97,98,99,100],
   [-10,-26,-97],
   [-10,-26,-98],
   [-10,-26,-99],
   [-10,-26,-100],
   [-102,1],
   [-102,35],
   [102,-1,-35],
   [-103,3],
   [-103,33],
   [103,-3,-33],
   [-104,5]]

private def chunk20 : List (List Int) :=
  [[-104,31],
   [104,-5,-31],
   [-105,7],
   [-105,29],
   [105,-7,-29],
   [-106,9],
   [-106,27],
   [106,-9,-27],
   [-102,2,103,104,105,106],
   [-102,36,103,104,105,106],
   [-2,-36,-103],
   [-2,-36,-104],
   [-2,-36,-105],
   [-2,-36,-106],
   [-103,4,102,104,105,106],
   [-103,34,102,104,105,106],
   [-4,-34,-102],
   [-4,-34,-104],
   [-4,-34,-105],
   [-4,-34,-106],
   [-104,6,102,103,105,106],
   [-104,32,102,103,105,106],
   [-6,-32,-102],
   [-6,-32,-103]]

private def chunk21 : List (List Int) :=
  [[-6,-32,-105],
   [-6,-32,-106],
   [-105,8,102,103,104,106],
   [-105,30,102,103,104,106],
   [-8,-30,-102],
   [-8,-30,-103],
   [-8,-30,-104],
   [-8,-30,-106],
   [-106,10,102,103,104,105],
   [-106,28,102,103,104,105],
   [-10,-28,-102],
   [-10,-28,-103],
   [-10,-28,-104],
   [-10,-28,-105],
   [-107,1],
   [-107,37],
   [107,-1,-37],
   [-108,3],
   [-108,35],
   [108,-3,-35],
   [-109,5],
   [-109,33],
   [109,-5,-33],
   [-110,7]]

private def chunk22 : List (List Int) :=
  [[-110,31],
   [110,-7,-31],
   [-111,9],
   [-111,29],
   [111,-9,-29],
   [-107,2,108,109,110,111],
   [-107,38,108,109,110,111],
   [-2,-38,-108],
   [-2,-38,-109],
   [-2,-38,-110],
   [-2,-38,-111],
   [-108,4,107,109,110,111],
   [-108,36,107,109,110,111],
   [-4,-36,-107],
   [-4,-36,-109],
   [-4,-36,-110],
   [-4,-36,-111],
   [-109,6,107,108,110,111],
   [-109,34,107,108,110,111],
   [-6,-34,-107],
   [-6,-34,-108],
   [-6,-34,-110],
   [-6,-34,-111],
   [-110,8,107,108,109,111]]

private def chunk23 : List (List Int) :=
  [[-110,32,107,108,109,111],
   [-8,-32,-107],
   [-8,-32,-108],
   [-8,-32,-109],
   [-8,-32,-111],
   [-111,10,107,108,109,110],
   [-111,30,107,108,109,110],
   [-10,-30,-107],
   [-10,-30,-108],
   [-10,-30,-109],
   [-10,-30,-110],
   [-112,1],
   [-112,39],
   [112,-1,-39],
   [-113,3],
   [-113,37],
   [113,-3,-37],
   [-114,5],
   [-114,35],
   [114,-5,-35],
   [-115,7],
   [-115,33],
   [115,-7,-33],
   [-116,9]]

private def chunk24 : List (List Int) :=
  [[-116,31],
   [116,-9,-31],
   [-112,2,113,114,115,116],
   [-112,40,113,114,115,116],
   [-2,-40,-113],
   [-2,-40,-114],
   [-2,-40,-115],
   [-2,-40,-116],
   [-113,4,112,114,115,116],
   [-113,38,112,114,115,116],
   [-4,-38,-112],
   [-4,-38,-114],
   [-4,-38,-115],
   [-4,-38,-116],
   [-114,6,112,113,115,116],
   [-114,36,112,113,115,116],
   [-6,-36,-112],
   [-6,-36,-113],
   [-6,-36,-115],
   [-6,-36,-116],
   [-115,8,112,113,114,116],
   [-115,34,112,113,114,116],
   [-8,-34,-112],
   [-8,-34,-113]]

private def chunk25 : List (List Int) :=
  [[-8,-34,-114],
   [-8,-34,-116],
   [-116,10,112,113,114,115],
   [-116,32,112,113,114,115],
   [-10,-32,-112],
   [-10,-32,-113],
   [-10,-32,-114],
   [-10,-32,-115],
   [-117,1],
   [-117,41],
   [117,-1,-41],
   [-118,3],
   [-118,39],
   [118,-3,-39],
   [-119,5],
   [-119,37],
   [119,-5,-37],
   [-120,7],
   [-120,35],
   [120,-7,-35],
   [-121,9],
   [-121,33],
   [121,-9,-33],
   [-117,2,118,119,120,121]]

private def chunk26 : List (List Int) :=
  [[-117,42,118,119,120,121],
   [-2,-42,-118],
   [-2,-42,-119],
   [-2,-42,-120],
   [-2,-42,-121],
   [-118,4,117,119,120,121],
   [-118,40,117,119,120,121],
   [-4,-40,-117],
   [-4,-40,-119],
   [-4,-40,-120],
   [-4,-40,-121],
   [-119,6,117,118,120,121],
   [-119,38,117,118,120,121],
   [-6,-38,-117],
   [-6,-38,-118],
   [-6,-38,-120],
   [-6,-38,-121],
   [-120,8,117,118,119,121],
   [-120,36,117,118,119,121],
   [-8,-36,-117],
   [-8,-36,-118],
   [-8,-36,-119],
   [-8,-36,-121],
   [-121,10,117,118,119,120]]

private def chunk27 : List (List Int) :=
  [[-121,34,117,118,119,120],
   [-10,-34,-117],
   [-10,-34,-118],
   [-10,-34,-119],
   [-10,-34,-120],
   [-122,1],
   [-122,43],
   [122,-1,-43],
   [-123,3],
   [-123,41],
   [123,-3,-41],
   [-124,5],
   [-124,39],
   [124,-5,-39],
   [-125,7],
   [-125,37],
   [125,-7,-37],
   [-126,9],
   [-126,35],
   [126,-9,-35],
   [-122,2,123,124,125,126],
   [-122,44,123,124,125,126],
   [-2,-44,-123],
   [-2,-44,-124]]

private def chunk28 : List (List Int) :=
  [[-2,-44,-125],
   [-2,-44,-126],
   [-123,4,122,124,125,126],
   [-123,42,122,124,125,126],
   [-4,-42,-122],
   [-4,-42,-124],
   [-4,-42,-125],
   [-4,-42,-126],
   [-124,6,122,123,125,126],
   [-124,40,122,123,125,126],
   [-6,-40,-122],
   [-6,-40,-123],
   [-6,-40,-125],
   [-6,-40,-126],
   [-125,8,122,123,124,126],
   [-125,38,122,123,124,126],
   [-8,-38,-122],
   [-8,-38,-123],
   [-8,-38,-124],
   [-8,-38,-126],
   [-126,10,122,123,124,125],
   [-126,36,122,123,124,125],
   [-10,-36,-122],
   [-10,-36,-123]]

private def chunk29 : List (List Int) :=
  [[-10,-36,-124],
   [-10,-36,-125],
   [-127,1],
   [-127,45],
   [127,-1,-45],
   [-128,3],
   [-128,43],
   [128,-3,-43],
   [-129,5],
   [-129,41],
   [129,-5,-41],
   [-130,7],
   [-130,39],
   [130,-7,-39],
   [-131,9],
   [-131,37],
   [131,-9,-37],
   [-127,2,128,129,130,131],
   [-127,46,128,129,130,131],
   [-2,-46,-128],
   [-2,-46,-129],
   [-2,-46,-130],
   [-2,-46,-131],
   [-128,4,127,129,130,131]]

private def chunk30 : List (List Int) :=
  [[-128,44,127,129,130,131],
   [-4,-44,-127],
   [-4,-44,-129],
   [-4,-44,-130],
   [-4,-44,-131],
   [-129,6,127,128,130,131],
   [-129,42,127,128,130,131],
   [-6,-42,-127],
   [-6,-42,-128],
   [-6,-42,-130],
   [-6,-42,-131],
   [-130,8,127,128,129,131],
   [-130,40,127,128,129,131],
   [-8,-40,-127],
   [-8,-40,-128],
   [-8,-40,-129],
   [-8,-40,-131],
   [-131,10,127,128,129,130],
   [-131,38,127,128,129,130],
   [-10,-38,-127],
   [-10,-38,-128],
   [-10,-38,-129],
   [-10,-38,-130],
   [-132,3]]

private def chunk31 : List (List Int) :=
  [[-132,45],
   [132,-3,-45],
   [-133,5],
   [-133,43],
   [133,-5,-43],
   [-134,7],
   [-134,41],
   [134,-7,-41],
   [-135,9],
   [-135,39],
   [135,-9,-39],
   [-132,4,133,134,135],
   [-132,46,133,134,135],
   [-4,-46,-133],
   [-4,-46,-134],
   [-4,-46,-135],
   [-133,6,132,134,135],
   [-133,44,132,134,135],
   [-6,-44,-132],
   [-6,-44,-134],
   [-6,-44,-135],
   [-134,8,132,133,135],
   [-134,42,132,133,135],
   [-8,-42,-132]]

private def chunk32 : List (List Int) :=
  [[-8,-42,-133],
   [-8,-42,-135],
   [-135,10,132,133,134],
   [-135,40,132,133,134],
   [-10,-40,-132],
   [-10,-40,-133],
   [-10,-40,-134],
   [-136,5],
   [-136,45],
   [136,-5,-45],
   [-137,7],
   [-137,43],
   [137,-7,-43],
   [-138,9],
   [-138,41],
   [138,-9,-41],
   [-136,6,137,138],
   [-136,46,137,138],
   [-6,-46,-137],
   [-6,-46,-138],
   [-137,8,136,138],
   [-137,44,136,138],
   [-8,-44,-136],
   [-8,-44,-138]]

private def chunk33 : List (List Int) :=
  [[-138,10,136,137],
   [-138,42,136,137],
   [-10,-42,-136],
   [-10,-42,-137],
   [-139,7],
   [-139,45],
   [139,-7,-45],
   [-140,9],
   [-140,43],
   [140,-9,-43],
   [-139,8,140],
   [-139,46,140],
   [-8,-46,-140],
   [-140,10,139],
   [-140,44,139],
   [-10,-44,-139],
   [-141,9],
   [-141,45],
   [141,-9,-45],
   [-141,10],
   [-141,46]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28,chunk29,chunk30,chunk31,chunk32,chunk33]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,37] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,39] := hm 0 21 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,43] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,45] := hm 1 0 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 1 1 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := hm 1 2 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,-2] := hm 1 4 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,3] := hm 1 6 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,-4] := hm 1 7 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,5] := hm 1 9 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,-6] := hm 1 10 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-5,6] := hm 1 11 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,7] := hm 1 12 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,-8] := hm 1 13 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,-10] := hm 1 16 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,48,49,50,51] := hm 1 18 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-1,-11] := hm 1 21 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,13] := hm 2 1 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-1,-13] := hm 2 2 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-3,-11] := hm 2 5 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-54] := hm 2 8 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,4,53] := hm 2 9 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-12,-53] := hm 2 11 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,15] := hm 2 13 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-1,-15] := hm 2 14 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,3] := hm 2 15 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,13] := hm 2 16 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-3,-13] := hm 2 17 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,5] := hm 2 18 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-5,-11] := hm 2 20 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-56] := hm 2 23 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-57] := hm 3 0 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,4,55,57] := hm 3 1 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,6,55,56] := hm 3 5 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-55] := hm 3 7 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-56] := hm 3 8 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,17] := hm 3 10 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-1,-17] := hm 3 11 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-3,-15] := hm 3 14 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,5] := hm 3 15 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,13] := hm 3 16 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,7] := hm 3 18 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-7,-11] := hm 3 20 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-59] := hm 3 23 _ rfl

private theorem h97 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-60] := hm 4 0 _ rfl

private theorem h98 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-61] := hm 4 1 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,4,58,60,61] := hm 4 2 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-58] := hm 4 14 _ rfl

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-59] := hm 4 15 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-60] := hm 4 16 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-1,-19] := hm 4 19 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-3,-17] := hm 4 22 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-5,-15] := hm 5 1 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-7,-13] := hm 5 4 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-9,-11] := hm 5 7 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-63] := hm 5 10 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-64] := hm 5 11 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-65] := hm 5 12 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-66] := hm 5 13 _ rfl

private theorem h140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18,-66] := hm 5 19 _ rfl

private theorem h146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-66] := hm 6 1 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-66] := hm 6 7 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-62] := hm 6 10 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-63] := hm 6 11 _ rfl

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-64] := hm 6 12 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-65] := hm 6 13 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-1,-21] := hm 6 16 _ rfl

private theorem h163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,19] := hm 6 18 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,17] := hm 6 21 _ rfl

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,13] := hm 7 3 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-9,-13] := hm 7 4 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,22,68,69,70,71] := hm 7 6 _ rfl

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-69] := hm 7 8 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-70] := hm 7 9 _ rfl

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-71] := hm 7 10 _ rfl

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,6,67,68,70,71] := hm 7 17 _ rfl

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,18,67,68,70,71] := hm 7 18 _ rfl

private theorem h192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,8,67,68,69,71] := hm 7 23 _ rfl

private theorem h193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,16,67,68,69,71] := hm 8 0 _ rfl

private theorem h199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,14,67,68,69,70] := hm 8 6 _ rfl

private theorem h200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-67] := hm 8 7 _ rfl

private theorem h202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-69] := hm 8 9 _ rfl

private theorem h203 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-70] := hm 8 10 _ rfl

private theorem h206 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-1,-23] := hm 8 13 _ rfl

private theorem h211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,19] := hm 8 18 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,17] := hm 8 21 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-9,-15] := hm 9 1 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,24,73,74,75,76] := hm 9 3 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-73] := hm 9 4 _ rfl

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-75] := hm 9 6 _ rfl

private theorem h224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-76] := hm 9 7 _ rfl

private theorem h225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,4,72,74,75,76] := hm 9 8 _ rfl

private theorem h226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,22,72,74,75,76] := hm 9 9 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,8,72,73,74,76] := hm 9 20 _ rfl

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,18,72,73,74,76] := hm 9 21 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,16,72,73,74,75] := hm 10 3 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-72] := hm 10 4 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-73] := hm 10 5 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-75] := hm 10 7 _ rfl

private theorem h251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-1,-25] := hm 10 10 _ rfl

private theorem h259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,19] := hm 10 18 _ rfl

private theorem h262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,17] := hm 10 21 _ rfl

private theorem h263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-9,-17] := hm 10 22 _ rfl

private theorem h265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,26,78,79,80,81] := hm 11 0 _ rfl

private theorem h266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-78] := hm 11 1 _ rfl

private theorem h267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-79] := hm 11 2 _ rfl

private theorem h269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-81] := hm 11 4 _ rfl

private theorem h270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,4,77,79,80,81] := hm 11 5 _ rfl

private theorem h271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,24,77,79,80,81] := hm 11 6 _ rfl

private theorem h276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,6,77,78,80,81] := hm 11 11 _ rfl

private theorem h277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,22,77,78,80,81] := hm 11 12 _ rfl

private theorem h289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,18,77,78,79,80] := hm 12 0 _ rfl

private theorem h290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-77] := hm 12 1 _ rfl

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-78] := hm 12 2 _ rfl

private theorem h292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-79] := hm 12 3 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-1,-27] := hm 12 7 _ rfl

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,19] := hm 12 18 _ rfl

private theorem h310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,28,83,84,85,86] := hm 12 21 _ rfl

private theorem h311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-83] := hm 12 22 _ rfl

private theorem h312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-84] := hm 12 23 _ rfl

private theorem h313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-85] := hm 13 0 _ rfl

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,4,82,84,85,86] := hm 13 2 _ rfl

private theorem h316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,26,82,84,85,86] := hm 13 3 _ rfl

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,6,82,83,85,86] := hm 13 8 _ rfl

private theorem h322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,24,82,83,85,86] := hm 13 9 _ rfl

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,8,82,83,84,86] := hm 13 14 _ rfl

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,22,82,83,84,86] := hm 13 15 _ rfl

private theorem h341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-1,-29] := hm 14 4 _ rfl

private theorem h353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-9,-21] := hm 14 16 _ rfl

private theorem h356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-88] := hm 14 19 _ rfl

private theorem h357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-89] := hm 14 20 _ rfl

private theorem h358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-90] := hm 14 21 _ rfl

private theorem h359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-91] := hm 14 22 _ rfl

private theorem h380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-87] := hm 15 19 _ rfl

private theorem h381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-88] := hm 15 20 _ rfl

private theorem h382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-89] := hm 15 21 _ rfl

private theorem h383 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-90] := hm 15 22 _ rfl

private theorem h386 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-1,-31] := hm 16 1 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-9,-23] := hm 16 13 _ rfl

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-93] := hm 16 16 _ rfl

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-94] := hm 16 17 _ rfl

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-95] := hm 16 18 _ rfl

private theorem h404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-96] := hm 16 19 _ rfl

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-92] := hm 17 16 _ rfl

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-93] := hm 17 17 _ rfl

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-94] := hm 17 18 _ rfl

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-95] := hm 17 19 _ rfl

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-1,-33] := hm 17 22 _ rfl

private theorem h443 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-9,-25] := hm 18 10 _ rfl

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-98] := hm 18 13 _ rfl

private theorem h447 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-99] := hm 18 14 _ rfl

private theorem h448 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-100] := hm 18 15 _ rfl

private theorem h449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-101] := hm 18 16 _ rfl

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-97] := hm 19 13 _ rfl

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-98] := hm 19 14 _ rfl

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-99] := hm 19 15 _ rfl

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-100] := hm 19 16 _ rfl

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-1,-35] := hm 19 19 _ rfl

private theorem h488 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-9,-27] := hm 20 7 _ rfl

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-103] := hm 20 10 _ rfl

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-104] := hm 20 11 _ rfl

private theorem h493 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-105] := hm 20 12 _ rfl

private theorem h494 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-106] := hm 20 13 _ rfl

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-102] := hm 21 10 _ rfl

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-103] := hm 21 11 _ rfl

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-104] := hm 21 12 _ rfl

private theorem h518 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-105] := hm 21 13 _ rfl

private theorem h520 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,37] := hm 21 15 _ rfl

private theorem h521 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-1,-37] := hm 21 16 _ rfl

private theorem h533 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-9,-29] := hm 22 4 _ rfl

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-108] := hm 22 7 _ rfl

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-109] := hm 22 8 _ rfl

private theorem h538 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-110] := hm 22 9 _ rfl

private theorem h539 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-111] := hm 22 10 _ rfl

private theorem h560 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-107] := hm 23 7 _ rfl

private theorem h561 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-108] := hm 23 8 _ rfl

private theorem h562 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-109] := hm 23 9 _ rfl

private theorem h563 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-110] := hm 23 10 _ rfl

private theorem h565 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,39] := hm 23 12 _ rfl

private theorem h566 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-1,-39] := hm 23 13 _ rfl

private theorem h568 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,37] := hm 23 15 _ rfl

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116,-9,-31] := hm 24 1 _ rfl

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-113] := hm 24 4 _ rfl

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-114] := hm 24 5 _ rfl

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-115] := hm 24 6 _ rfl

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-116] := hm 24 7 _ rfl

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-112] := hm 25 4 _ rfl

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-113] := hm 25 5 _ rfl

private theorem h607 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-114] := hm 25 6 _ rfl

private theorem h608 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-115] := hm 25 7 _ rfl

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117,-1,-41] := hm 25 10 _ rfl

private theorem h613 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,39] := hm 25 12 _ rfl

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,37] := hm 25 15 _ rfl

private theorem h623 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [121,-9,-33] := hm 25 22 _ rfl

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-118] := hm 26 1 _ rfl

private theorem h627 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-119] := hm 26 2 _ rfl

private theorem h628 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-120] := hm 26 3 _ rfl

private theorem h629 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-121] := hm 26 4 _ rfl

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34,-117] := hm 27 1 _ rfl

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34,-118] := hm 27 2 _ rfl

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34,-119] := hm 27 3 _ rfl

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34,-120] := hm 27 4 _ rfl

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,43] := hm 27 6 _ rfl

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-1,-43] := hm 27 7 _ rfl

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,39] := hm 27 12 _ rfl

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,37] := hm 27 15 _ rfl

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [126,-9,-35] := hm 27 19 _ rfl

private theorem h671 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-123] := hm 27 22 _ rfl

private theorem h672 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-124] := hm 27 23 _ rfl

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-125] := hm 28 0 _ rfl

private theorem h674 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-126] := hm 28 1 _ rfl

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-36,-122] := hm 28 22 _ rfl

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-36,-123] := hm 28 23 _ rfl

private theorem h697 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-36,-124] := hm 29 0 _ rfl

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-36,-125] := hm 29 1 _ rfl

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [127,-1,-45] := hm 29 4 _ rfl

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128,-3,-43] := hm 29 7 _ rfl

private theorem h707 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [129,-5,-41] := hm 29 10 _ rfl

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [130,-7,-39] := hm 29 13 _ rfl

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [131,-9,-37] := hm 29 16 _ rfl

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-46,-128] := hm 29 19 _ rfl

private theorem h717 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-46,-129] := hm 29 20 _ rfl

private theorem h718 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-46,-130] := hm 29 21 _ rfl

private theorem h719 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-46,-131] := hm 29 22 _ rfl

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44,-127] := hm 30 1 _ rfl

private theorem h728 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-42,-127] := hm 30 7 _ rfl

private theorem h734 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40,-127] := hm 30 13 _ rfl

private theorem h744 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,3] := hm 30 23 _ rfl

private theorem h746 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132,-3,-45] := hm 31 1 _ rfl

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,5] := hm 31 2 _ rfl

private theorem h748 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,43] := hm 31 3 _ rfl

private theorem h749 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [133,-5,-43] := hm 31 4 _ rfl

private theorem h751 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134,41] := hm 31 6 _ rfl

private theorem h752 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [134,-7,-41] := hm 31 7 _ rfl

private theorem h754 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135,39] := hm 31 9 _ rfl

private theorem h755 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [135,-9,-39] := hm 31 10 _ rfl

private theorem h758 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-46,-133] := hm 31 13 _ rfl

private theorem h759 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-46,-134] := hm 31 14 _ rfl

private theorem h760 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-46,-135] := hm 31 15 _ rfl

private theorem h762 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,44,132,134,135] := hm 31 17 _ rfl

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134,8,132,133,135] := hm 31 21 _ rfl

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-40,-132] := hm 32 4 _ rfl

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-40,-133] := hm 32 5 _ rfl

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-40,-134] := hm 32 6 _ rfl

private theorem h776 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-136,5] := hm 32 7 _ rfl

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [136,-5,-45] := hm 32 9 _ rfl

private theorem h780 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137,43] := hm 32 11 _ rfl

private theorem h781 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [137,-7,-43] := hm 32 12 _ rfl

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-138,41] := hm 32 14 _ rfl

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [138,-9,-41] := hm 32 15 _ rfl

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-136,6,137,138] := hm 32 16 _ rfl

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-46,-137] := hm 32 18 _ rfl

private theorem h788 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-46,-138] := hm 32 19 _ rfl

private theorem h789 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137,8,136,138] := hm 32 20 _ rfl

private theorem h795 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-42,-136] := hm 33 2 _ rfl

private theorem h796 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-42,-137] := hm 33 3 _ rfl

private theorem h797 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-139,7] := hm 33 4 _ rfl

private theorem h799 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [139,-7,-45] := hm 33 6 _ rfl

private theorem h801 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-140,43] := hm 33 8 _ rfl

private theorem h802 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [140,-9,-43] := hm 33 9 _ rfl

private theorem h803 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-139,8,140] := hm 33 10 _ rfl

private theorem h805 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-46,-140] := hm 33 12 _ rfl

private theorem h808 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-44,-139] := hm 33 15 _ rfl

private theorem h811 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [141,-9,-45] := hm 33 18 _ rfl

private theorem h814 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h1 hm _s0 v0

private theorem h815 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h5 hm _s0 v0

private theorem h816 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h8 hm _s0 v0

private theorem h817 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45] := by
  intro v0
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h25 hm _s0 v0

private theorem h818 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h29 hm v0 _s0

private theorem h819 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h41 hm v0 _s0

private theorem h820 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,49,50] := by
  intro v0 v1 v2
  have _s0 : ¬p 46 := fun arg => h818 hm arg
  have _s1 : ¬p 50 := fun arg => h819 hm arg
  exact h43 hm _s0 v0 v1 v2 _s1

private theorem h821 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h816 hm arg)
  exact h46 hm v0 _s0 _s1

private theorem h822 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h51 hm v0 _s0 v1

private theorem h823 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-3] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h816 hm arg)
  exact h54 hm v0 v1 _s0

private theorem h824 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h57 hm _s0 v0 v1

private theorem h825 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-53] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h60 hm v0 _s0 v1

private theorem h826 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h63 hm v0 _s0 v1

private theorem h827 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-5] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h816 hm arg)
  exact h69 hm v0 v1 _s0

private theorem h828 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h72 hm _s0 v0 v1

private theorem h829 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h73 hm _s0 v0 v1

private theorem h830 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-55] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h80 hm v0 _s0 v1

private theorem h831 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-56] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h81 hm v0 _s0 v1

private theorem h832 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h84 hm v0 _s0 v1

private theorem h833 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-7] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h816 hm arg)
  exact h93 hm v0 v1 _s0

private theorem h834 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h96 hm _s0 v0 v1

private theorem h835 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h97 hm _s0 v0 v1

private theorem h836 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h98 hm _s0 v0 v1

private theorem h837 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-58] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h111 hm v0 _s0 v1

private theorem h838 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-59] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h112 hm v0 _s0 v1

private theorem h839 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-60] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h113 hm v0 _s0 v1

private theorem h840 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h116 hm v0 _s0 v1

private theorem h841 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h815 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h816 hm arg)
  exact h128 hm v0 _s0 _s1

private theorem h842 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h131 hm _s0 v0 v1

private theorem h843 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h132 hm _s0 v0 v1

private theorem h844 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h133 hm _s0 v0 v1

private theorem h845 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 65 := Classical.byContradiction (fun arg => h841 hm arg)
  exact h134 hm _s0 v0 _s1

private theorem h846 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18] := by
  intro v0 v1
  have _s0 : p 65 := Classical.byContradiction (fun arg => h841 hm arg)
  exact h140 hm v0 v1 _s0

private theorem h847 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16] := by
  intro v0 v1
  have _s0 : p 65 := Classical.byContradiction (fun arg => h841 hm arg)
  exact h146 hm v0 v1 _s0

private theorem h848 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14] := by
  intro v0 v1
  have _s0 : p 65 := Classical.byContradiction (fun arg => h841 hm arg)
  exact h152 hm v0 v1 _s0

private theorem h849 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h155 hm _s0 _s1 v0

private theorem h850 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : ¬p 61 := fun arg => h849 hm arg
  exact h840 hm _s0 v0

private theorem h851 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h156 hm _s0 _s1 v0

private theorem h852 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h157 hm _s0 _s1 v0

private theorem h853 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h158 hm _s0 _s1 v0

private theorem h854 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h161 hm v0 _s0 v1

private theorem h855 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h850 hm arg
  exact h163 hm v0 _s0

private theorem h856 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-13] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h173 hm v0 _s0 v1

private theorem h857 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,22,69,70,71] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 67 := fun arg => h855 hm arg
  exact h175 hm v0 v1 _s0 v2 v3 v4

private theorem h858 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h177 hm _s0 v0 v1

private theorem h859 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h178 hm _s0 v0 v1

private theorem h860 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h179 hm _s0 v0 v1

private theorem h861 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,6,67,70,71] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 67 := fun arg => h855 hm arg
  exact h186 hm v0 v1 v2 _s0 v3 v4

private theorem h862 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,18,67,70,71] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 67 := fun arg => h855 hm arg
  exact h187 hm v0 v1 v2 _s0 v3 v4

private theorem h863 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,8,67,69,71] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 67 := fun arg => h855 hm arg
  exact h192 hm v0 v1 v2 _s0 v3 v4

private theorem h864 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,16,67,69,71] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 67 := fun arg => h855 hm arg
  exact h193 hm v0 v1 v2 _s0 v3 v4

private theorem h865 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,14,67,69,70] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 67 := fun arg => h855 hm arg
  exact h199 hm v0 v1 v2 _s0 v3 v4

private theorem h866 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-67] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h200 hm _s0 v0 v1

private theorem h867 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-69] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h202 hm _s0 v0 v1

private theorem h868 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-70] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h203 hm _s0 v0 v1

private theorem h869 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h206 hm v0 _s0 v1

private theorem h870 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h850 hm arg
  exact h211 hm v0 _s0

private theorem h871 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-15] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h218 hm v0 _s0 v1

private theorem h872 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,24,73,75,76] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 73 := fun arg => h870 hm arg
  exact h220 hm v0 v1 v2 _s0 v3 v4

private theorem h873 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h221 hm _s0 v0 v1

private theorem h874 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h223 hm _s0 v0 v1

private theorem h875 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h224 hm _s0 v0 v1

private theorem h876 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,4,72,75,76] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 73 := fun arg => h870 hm arg
  exact h225 hm v0 v1 v2 _s0 v3 v4

private theorem h877 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,22,72,75,76] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 73 := fun arg => h870 hm arg
  exact h226 hm v0 v1 v2 _s0 v3 v4

private theorem h878 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,8,72,73,76] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 73 := fun arg => h870 hm arg
  exact h237 hm v0 v1 v2 v3 _s0 v4

private theorem h879 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,18,72,73,76] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 73 := fun arg => h870 hm arg
  exact h238 hm v0 v1 v2 v3 _s0 v4

private theorem h880 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,16,72,73,75] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 73 := fun arg => h870 hm arg
  exact h244 hm v0 v1 v2 v3 _s0 v4

private theorem h881 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-72] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h245 hm _s0 v0 v1

private theorem h882 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-73] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h246 hm _s0 v0 v1

private theorem h883 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-75] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h248 hm _s0 v0 v1

private theorem h884 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h251 hm v0 _s0 v1

private theorem h885 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h850 hm arg
  exact h259 hm v0 _s0

private theorem h886 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-17] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h263 hm v0 _s0 v1

private theorem h887 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,26,78,79,81] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 79 := fun arg => h885 hm arg
  exact h265 hm v0 v1 v2 v3 _s0 v4

private theorem h888 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h266 hm _s0 v0 v1

private theorem h889 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h267 hm _s0 v0 v1

private theorem h890 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h269 hm _s0 v0 v1

private theorem h891 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,4,77,79,81] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 79 := fun arg => h885 hm arg
  exact h270 hm v0 v1 v2 v3 _s0 v4

private theorem h892 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,24,77,79,81] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 79 := fun arg => h885 hm arg
  exact h271 hm v0 v1 v2 v3 _s0 v4

private theorem h893 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,6,77,78,81] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 79 := fun arg => h885 hm arg
  exact h276 hm v0 v1 v2 v3 _s0 v4

private theorem h894 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,22,77,78,81] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 79 := fun arg => h885 hm arg
  exact h277 hm v0 v1 v2 v3 _s0 v4

private theorem h895 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,18,77,78,79] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 79 := fun arg => h885 hm arg
  exact h289 hm v0 v1 v2 v3 v4 _s0

private theorem h896 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-77] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h290 hm _s0 v0 v1

private theorem h897 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-78] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h291 hm _s0 v0 v1

private theorem h898 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-79] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h292 hm _s0 v0 v1

private theorem h899 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h296 hm v0 _s0 v1

private theorem h900 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h850 hm arg
  exact h307 hm v0 _s0

private theorem h901 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,28,83,84,85] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 85 := fun arg => h900 hm arg
  exact h310 hm v0 v1 v2 v3 v4 _s0

private theorem h902 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h311 hm _s0 v0 v1

private theorem h903 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-84] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h312 hm _s0 v0 v1

private theorem h904 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-85] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h313 hm _s0 v0 v1

private theorem h905 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,4,82,84,85] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 85 := fun arg => h900 hm arg
  exact h315 hm v0 v1 v2 v3 v4 _s0

private theorem h906 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,26,82,84,85] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 85 := fun arg => h900 hm arg
  exact h316 hm v0 v1 v2 v3 v4 _s0

private theorem h907 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,6,82,83,85] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 85 := fun arg => h900 hm arg
  exact h321 hm v0 v1 v2 v3 v4 _s0

private theorem h908 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,24,82,83,85] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 85 := fun arg => h900 hm arg
  exact h322 hm v0 v1 v2 v3 v4 _s0

private theorem h909 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,8,82,83,84] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 85 := fun arg => h900 hm arg
  exact h327 hm v0 v1 v2 v3 v4 _s0

private theorem h910 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,22,82,83,84] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 85 := fun arg => h900 hm arg
  exact h328 hm v0 v1 v2 v3 v4 _s0

private theorem h911 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h341 hm v0 _s0 v1

private theorem h912 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-21] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h353 hm v0 _s0 v1

private theorem h913 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h356 hm _s0 v0 v1

private theorem h914 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-89] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h357 hm _s0 v0 v1

private theorem h915 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-90] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h358 hm _s0 v0 v1

private theorem h916 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-91] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h359 hm _s0 v0 v1

private theorem h917 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-87] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h380 hm _s0 v0 v1

private theorem h918 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-88] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h381 hm _s0 v0 v1

private theorem h919 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-89] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h382 hm _s0 v0 v1

private theorem h920 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-90] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h383 hm _s0 v0 v1

private theorem h921 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h386 hm v0 _s0 v1

private theorem h922 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-23] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h398 hm v0 _s0 v1

private theorem h923 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-93] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h401 hm _s0 v0 v1

private theorem h924 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-94] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h402 hm _s0 v0 v1

private theorem h925 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-95] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h403 hm _s0 v0 v1

private theorem h926 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-96] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h404 hm _s0 v0 v1

private theorem h927 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-92] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h425 hm _s0 v0 v1

private theorem h928 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-93] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h426 hm _s0 v0 v1

private theorem h929 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-94] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h427 hm _s0 v0 v1

private theorem h930 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-95] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h428 hm _s0 v0 v1

private theorem h931 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h431 hm v0 _s0 v1

private theorem h932 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-25] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h443 hm v0 _s0 v1

private theorem h933 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-98] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h446 hm _s0 v0 v1

private theorem h934 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-99] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h447 hm _s0 v0 v1

private theorem h935 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-100] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h448 hm _s0 v0 v1

private theorem h936 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-101] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h449 hm _s0 v0 v1

private theorem h937 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-97] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h470 hm _s0 v0 v1

private theorem h938 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-98] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h471 hm _s0 v0 v1

private theorem h939 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-99] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h472 hm _s0 v0 v1

private theorem h940 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-100] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h473 hm _s0 v0 v1

private theorem h941 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h476 hm v0 _s0 v1

private theorem h942 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-27] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h488 hm v0 _s0 v1

private theorem h943 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-103] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h491 hm _s0 v0 v1

private theorem h944 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-104] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h492 hm _s0 v0 v1

private theorem h945 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-105] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h493 hm _s0 v0 v1

private theorem h946 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-106] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h494 hm _s0 v0 v1

private theorem h947 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-102] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h515 hm _s0 v0 v1

private theorem h948 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-103] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h516 hm _s0 v0 v1

private theorem h949 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-104] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h517 hm _s0 v0 v1

private theorem h950 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-105] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h518 hm _s0 v0 v1

private theorem h951 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-37] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h521 hm v0 _s0 v1

private theorem h952 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-29] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h533 hm v0 _s0 v1

private theorem h953 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-108] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h536 hm _s0 v0 v1

private theorem h954 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-109] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h537 hm _s0 v0 v1

private theorem h955 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-110] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h538 hm _s0 v0 v1

private theorem h956 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-111] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h539 hm _s0 v0 v1

private theorem h957 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-107] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h560 hm _s0 v0 v1

private theorem h958 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-108] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h561 hm _s0 v0 v1

private theorem h959 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-109] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h562 hm _s0 v0 v1

private theorem h960 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-110] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h563 hm _s0 v0 v1

private theorem h961 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-39] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h566 hm v0 _s0 v1

private theorem h962 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116,-31] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h578 hm v0 _s0 v1

private theorem h963 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-113] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h581 hm _s0 v0 v1

private theorem h964 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-114] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h582 hm _s0 v0 v1

private theorem h965 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-115] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h583 hm _s0 v0 v1

private theorem h966 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-116] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h584 hm _s0 v0 v1

private theorem h967 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-112] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h605 hm _s0 v0 v1

private theorem h968 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-113] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h606 hm _s0 v0 v1

private theorem h969 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-114] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h607 hm _s0 v0 v1

private theorem h970 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-115] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h608 hm _s0 v0 v1

private theorem h971 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117,-41] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h611 hm v0 _s0 v1

private theorem h972 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [121,-33] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h623 hm v0 _s0 v1

private theorem h973 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-118] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h626 hm _s0 v0 v1

private theorem h974 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-119] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h627 hm _s0 v0 v1

private theorem h975 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-120] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h628 hm _s0 v0 v1

private theorem h976 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-121] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h629 hm _s0 v0 v1

private theorem h977 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-117] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h650 hm _s0 v0 v1

private theorem h978 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-118] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h651 hm _s0 v0 v1

private theorem h979 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-119] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h652 hm _s0 v0 v1

private theorem h980 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-120] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h653 hm _s0 v0 v1

private theorem h981 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-43] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h656 hm v0 _s0 v1

private theorem h982 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [126,-35] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h668 hm v0 _s0 v1

private theorem h983 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-123] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h671 hm _s0 v0 v1

private theorem h984 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-124] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h672 hm _s0 v0 v1

private theorem h985 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-125] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h673 hm _s0 v0 v1

private theorem h986 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-126] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h674 hm _s0 v0 v1

private theorem h987 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-122] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h695 hm _s0 v0 v1

private theorem h988 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-123] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h696 hm _s0 v0 v1

private theorem h989 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-124] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h697 hm _s0 v0 v1

private theorem h990 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-125] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h698 hm _s0 v0 v1

private theorem h991 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [127] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  have _s1 : p 44 := Classical.byContradiction (fun arg => h817 hm arg)
  exact h701 hm v0 _s0 _s1

private theorem h992 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [131,-37] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h713 hm v0 _s0 v1

private theorem h993 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h716 hm _s0 _s1 v0

private theorem h994 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h717 hm _s0 _s1 v0

private theorem h995 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h718 hm _s0 _s1 v0

private theorem h996 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h719 hm _s0 _s1 v0

private theorem h997 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : ¬p 130 := fun arg => h996 hm arg
  exact h992 hm _s0 v0

private theorem h998 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h997 hm arg
  exact h21 hm v0 _s0

private theorem h999 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h997 hm arg
  exact h520 hm v0 _s0

private theorem h1000 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h997 hm arg
  exact h568 hm v0 _s0

private theorem h1001 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h997 hm arg
  exact h616 hm v0 _s0

private theorem h1002 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h997 hm arg
  exact h664 hm v0 _s0

private theorem h1003 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44] := by
  intro v0 v1
  have _s0 : p 126 := Classical.byContradiction (fun arg => h991 hm arg)
  exact h722 hm v0 v1 _s0

private theorem h1004 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-42] := by
  intro v0 v1
  have _s0 : p 126 := Classical.byContradiction (fun arg => h991 hm arg)
  exact h728 hm v0 v1 _s0

private theorem h1005 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40] := by
  intro v0 v1
  have _s0 : p 126 := Classical.byContradiction (fun arg => h991 hm arg)
  exact h734 hm v0 v1 _s0

private theorem h1006 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132,-3] := by
  intro v0 v1
  have _s0 : p 44 := Classical.byContradiction (fun arg => h817 hm arg)
  exact h746 hm v0 v1 _s0

private theorem h1007 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [135,-39] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h755 hm v0 _s0 v1

private theorem h1008 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-133] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h758 hm v0 _s0 v1

private theorem h1009 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-134] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h759 hm v0 _s0 v1

private theorem h1010 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-135] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h760 hm v0 _s0 v1

private theorem h1011 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-132] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h773 hm _s0 v0 v1

private theorem h1012 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-133] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h774 hm _s0 v0 v1

private theorem h1013 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-134] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h775 hm _s0 v0 v1

private theorem h1014 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [136,-5] := by
  intro v0 v1
  have _s0 : p 44 := Classical.byContradiction (fun arg => h817 hm arg)
  exact h778 hm v0 v1 _s0

private theorem h1015 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [138,-41] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h784 hm v0 _s0 v1

private theorem h1016 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-137] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h787 hm v0 _s0 v1

private theorem h1017 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-138] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h788 hm v0 _s0 v1

private theorem h1018 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-136] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h795 hm _s0 v0 v1

private theorem h1019 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-137] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h796 hm _s0 v0 v1

private theorem h1020 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [139,-7] := by
  intro v0 v1
  have _s0 : p 44 := Classical.byContradiction (fun arg => h817 hm arg)
  exact h799 hm v0 v1 _s0

private theorem h1021 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [140,-43] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h802 hm v0 _s0 v1

private theorem h1022 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-140] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h805 hm v0 _s0 v1

private theorem h1023 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-139] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h808 hm _s0 v0 v1

private theorem h1024 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [141] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h815 hm arg)
  have _s1 : p 44 := Classical.byContradiction (fun arg => h817 hm arg)
  exact h811 hm v0 _s0 _s1

private theorem h1025 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,-7,-140] := by
  intro v0 v1 v2
  have _s0 : ¬p 127 := fun arg => h993 hm arg
  have _s1 : ¬p 129 := fun arg => h995 hm arg
  have _s2 : ¬p 128 := fun arg => h994 hm arg
  have _s3 : ¬p 38 := fun arg => h710 hm _s1 v1 arg
  have _s4 : ¬p 134 := fun arg => h754 hm arg _s3
  have _s5 : p 42 := Classical.byContradiction (fun arg => h801 hm v2 arg)
  have _s6 : ¬p 2 := fun arg => h704 hm _s0 arg _s5
  have _s7 : ¬p 131 := fun arg => h744 hm arg _s6
  have _s8 : ¬p 7 := fun arg => h1022 hm arg v2
  have _s9 : ¬p 4 := fun arg => h707 hm _s2 arg v0
  have _s10 : p 133 := Classical.byContradiction (fun arg => h752 hm arg v1 v0)
  have _s11 : ¬p 132 := fun arg => h747 hm arg _s9
  exact h766 hm _s10 _s8 _s7 _s11 _s4

private theorem h1026 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-139,-140] := by
  intro v0 v1
  have _s0 : ¬p 127 := fun arg => h993 hm arg
  have _s1 : ¬p 129 := fun arg => h995 hm arg
  have _s2 : p 42 := Classical.byContradiction (fun arg => h801 hm v1 arg)
  have _s3 : ¬p 2 := fun arg => h704 hm _s0 arg _s2
  have _s4 : ¬p 131 := fun arg => h744 hm arg _s3
  have _s5 : ¬p 7 := fun arg => h1022 hm arg v1
  have _s6 : p 6 := Classical.byContradiction (fun arg => h797 hm v0 arg)
  have _s7 : ¬p 43 := fun arg => h1023 hm arg v0
  have _s8 : ¬p 38 := fun arg => h710 hm _s1 _s6 arg
  have _s9 : p 136 := Classical.byContradiction (fun arg => h781 hm arg _s6 _s2)
  have _s10 : ¬p 134 := fun arg => h754 hm arg _s8
  have _s11 : ¬p 40 := fun arg => h1025 hm arg _s6 v1
  have _s12 : ¬p 133 := fun arg => h751 hm arg _s11
  have _s13 : ¬p 137 := fun arg => h783 hm arg _s11
  have _s14 : ¬p 132 := fun arg => h762 hm arg _s7 _s4 _s12 _s10
  have _s15 : p 135 := Classical.byContradiction (fun arg => h789 hm _s9 _s5 arg _s13)
  have _s16 : ¬p 4 := fun arg => h749 hm _s14 arg _s2
  exact h776 hm _s15 _s16

private theorem h1027 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-140] := by
  intro v0
  have _s0 : ¬p 127 := fun arg => h993 hm arg
  have _s1 : ¬p 63 := fun arg => h852 hm arg
  have _s2 : p 42 := Classical.byContradiction (fun arg => h801 hm v0 arg)
  have _s3 : ¬p 2 := fun arg => h704 hm _s0 arg _s2
  have _s4 : ¬p 47 := fun arg => h31 hm arg _s3
  have _s5 : ¬p 55 := fun arg => h64 hm arg _s3
  have _s6 : ¬p 138 := fun arg => h1026 hm arg v0
  have _s7 : ¬p 6 := fun arg => h1020 hm _s6 arg
  have _s8 : ¬p 49 := fun arg => h37 hm arg _s7
  have _s9 : p 48 := Classical.byContradiction (fun arg => h820 hm _s4 arg _s8)
  have _s10 : p 4 := Classical.byContradiction (fun arg => h34 hm _s9 arg)
  have _s11 : ¬p 5 := fun arg => h35 hm _s9 arg
  have _s12 : p 56 := Classical.byContradiction (fun arg => h827 hm arg _s10)
  have _s13 : ¬p 14 := fun arg => h122 hm _s1 _s10 arg
  have _s14 : p 54 := Classical.byContradiction (fun arg => h78 hm _s12 _s11 arg _s5)
  exact h62 hm _s14 _s13

private theorem h1028 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : ¬p 139 := fun arg => h1027 hm arg
  exact h1021 hm _s0 v0

private theorem h1029 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : ¬p 42 := fun arg => h1028 hm arg
  exact h24 hm v0 _s0

private theorem h1030 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122] := by
  intro v0
  have _s0 : ¬p 42 := fun arg => h1028 hm arg
  exact h655 hm v0 _s0

private theorem h1031 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133] := by
  intro v0
  have _s0 : ¬p 42 := fun arg => h1028 hm arg
  exact h748 hm v0 _s0

private theorem h1032 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137] := by
  intro v0
  have _s0 : ¬p 42 := fun arg => h1028 hm arg
  exact h780 hm v0 _s0

private theorem h1033 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,138] := by
  intro v0 v1
  have _s0 : ¬p 136 := fun arg => h1032 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h34 hm v0 arg)
  have _s2 : ¬p 5 := fun arg => h35 hm v0 arg
  have _s3 : p 135 := Classical.byContradiction (fun arg => h1014 hm arg _s1)
  exact h785 hm _s3 _s2 _s0 v1

private theorem h1034 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,7] := by
  intro v0 v1
  have _s0 : ¬p 62 := fun arg => h851 hm arg
  have _s1 : ¬p 60 := fun arg => h91 hm arg v1
  have _s2 : ¬p 49 := fun arg => h37 hm arg v1
  have _s3 : p 47 := Classical.byContradiction (fun arg => h820 hm arg v0 _s2)
  have _s4 : p 2 := Classical.byContradiction (fun arg => h31 hm _s3 arg)
  have _s5 : ¬p 3 := fun arg => h32 hm _s3 arg
  have _s6 : p 53 := Classical.byContradiction (fun arg => h823 hm arg _s4)
  have _s7 : ¬p 16 := fun arg => h119 hm _s0 _s4 arg
  have _s8 : p 52 := Classical.byContradiction (fun arg => h58 hm _s6 _s5 arg)
  have _s9 : ¬p 57 := fun arg => h83 hm arg _s7
  have _s10 : p 12 := Classical.byContradiction (fun arg => h50 hm _s8 arg)
  have _s11 : p 55 := Classical.byContradiction (fun arg => h66 hm arg _s4 _s10)
  have _s12 : ¬p 5 := fun arg => h831 hm arg _s11
  have _s13 : ¬p 4 := fun arg => h36 hm v0 arg _s12
  have _s14 : ¬p 56 := fun arg => h67 hm arg _s13
  have _s15 : ¬p 59 := fun arg => h88 hm arg _s13
  have _s16 : p 54 := Classical.byContradiction (fun arg => h74 hm _s11 _s5 arg _s14)
  have _s17 : ¬p 58 := fun arg => h99 hm arg _s5 _s9 _s15 _s1
  have _s18 : p 14 := Classical.byContradiction (fun arg => h62 hm _s16 arg)
  exact h87 hm _s17 _s4 _s18

private theorem h1035 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : ¬p 128 := fun arg => h994 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h34 hm v0 arg)
  have _s2 : p 137 := Classical.byContradiction (fun arg => h1033 hm v0 arg)
  have _s3 : ¬p 40 := fun arg => h707 hm _s0 _s1 arg
  exact h783 hm _s2 _s3

private theorem h1036 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : ¬p 48 := fun arg => h1035 hm arg
  exact h1034 hm _s0 v0

private theorem h1037 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h1036 hm arg)
  exact h833 hm v0 _s0

private theorem h1038 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h1036 hm arg)
  have _s1 : ¬p 64 := fun arg => h853 hm arg
  exact h125 hm _s1 _s0 v0

private theorem h1039 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h1036 hm arg)
  have _s1 : ¬p 129 := fun arg => h995 hm arg
  exact h710 hm _s1 _s0 v0

private theorem h1040 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [139] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h1036 hm arg)
  exact h1020 hm v0 _s0

private theorem h1041 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : p 60 := Classical.byContradiction (fun arg => h1037 hm arg)
  exact h836 hm v0 _s0

private theorem h1042 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h1038 hm arg
  exact h9 hm v0 _s0

private theorem h1043 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h1038 hm arg
  exact h50 hm v0 _s0

private theorem h1044 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h1038 hm arg
  exact h65 hm v0 _s0

private theorem h1045 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h1038 hm arg
  exact h89 hm v0 _s0

private theorem h1046 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h1038 hm arg
  exact h172 hm v0 _s0

private theorem h1047 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1039 hm arg
  exact h22 hm v0 _s0

private theorem h1048 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1039 hm arg
  exact h565 hm v0 _s0

private theorem h1049 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1039 hm arg
  exact h613 hm v0 _s0

private theorem h1050 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1039 hm arg
  exact h661 hm v0 _s0

private theorem h1051 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1039 hm arg
  exact h754 hm v0 _s0

private theorem h1052 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := by
  intro v0
  have _s0 : p 138 := Classical.byContradiction (fun arg => h1040 hm arg)
  have _s1 : ¬p 139 := fun arg => h1027 hm arg
  exact h803 hm _s0 v0 _s1

private theorem h1053 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h1052 hm arg)
  exact h38 hm v0 _s0

private theorem h1054 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h1052 hm arg)
  exact h837 hm _s0 v0

private theorem h1055 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h1052 hm arg)
  exact h838 hm _s0 v0

private theorem h1056 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48] := by
  intro v0
  have _s0 : ¬p 49 := fun arg => h1053 hm arg
  have _s1 : ¬p 48 := fun arg => h1035 hm arg
  exact h820 hm v0 _s1 _s0

private theorem h1057 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : ¬p 57 := fun arg => h1054 hm arg
  exact h832 hm _s0 v0

private theorem h1058 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 47 := Classical.byContradiction (fun arg => h1056 hm arg)
  exact h31 hm _s0 v0

private theorem h1059 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 47 := Classical.byContradiction (fun arg => h1056 hm arg)
  exact h32 hm _s0 v0

private theorem h1060 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h1057 hm arg
  exact h166 hm v0 _s0

private theorem h1061 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h1057 hm arg
  exact h214 hm v0 _s0

private theorem h1062 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h1057 hm arg
  exact h262 hm v0 _s0

private theorem h1063 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1058 hm arg)
  exact h823 hm v0 _s0

private theorem h1064 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1058 hm arg)
  exact h1006 hm v0 _s0

private theorem h1065 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1058 hm arg)
  have _s1 : ¬p 58 := fun arg => h1055 hm arg
  exact h87 hm _s1 _s0 v0

private theorem h1066 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 53 := Classical.byContradiction (fun arg => h1063 hm arg)
  have _s1 : ¬p 3 := fun arg => h1059 hm arg
  have _s2 : ¬p 52 := fun arg => h1043 hm arg
  exact h58 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h1066 hm)

theorem decoded : (numeric data).relabel (decode 4 17) = specification 4 17 [] := by rfl

theorem covered : (specification 4 17 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 4 17) unsat

#print axioms covered

end Green28R06.Pair04x17

