import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair05x15

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [-8,7],
   [-10,9],
   [-12,11],
   [2],
   [12],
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
  [[14],
   [44],
   [-45,1],
   [-45,-2],
   [45,-1,2],
   [-46,3],
   [-46,-4],
   [46,-3,4],
   [-47,5],
   [-47,-6],
   [47,-5,6],
   [-48,7],
   [-48,-8],
   [48,-7,8],
   [-49,9],
   [-49,-10],
   [49,-9,10],
   [-50,11],
   [-50,-12],
   [50,-11,12],
   [45,46,47,48,49,50],
   [-51,1],
   [-51,13],
   [51,-1,-13]]

private def chunk2 : List (List Int) :=
  [[-51,2],
   [-51,14],
   [-52,1],
   [-52,15],
   [52,-1,-15],
   [-53,3],
   [-53,13],
   [53,-3,-13],
   [-52,2,53],
   [-52,16,53],
   [-2,-16,-53],
   [-53,4,52],
   [-53,14,52],
   [-4,-14,-52],
   [-54,1],
   [-54,17],
   [54,-1,-17],
   [-55,3],
   [-55,15],
   [55,-3,-15],
   [-56,5],
   [-56,13],
   [56,-5,-13],
   [-54,2,55,56]]

private def chunk3 : List (List Int) :=
  [[-54,18,55,56],
   [-2,-18,-55],
   [-2,-18,-56],
   [-55,4,54,56],
   [-55,16,54,56],
   [-4,-16,-54],
   [-4,-16,-56],
   [-56,6,54,55],
   [-56,14,54,55],
   [-6,-14,-54],
   [-6,-14,-55],
   [-57,1],
   [-57,19],
   [57,-1,-19],
   [-58,3],
   [-58,17],
   [58,-3,-17],
   [-59,5],
   [-59,15],
   [59,-5,-15],
   [-60,7],
   [-60,13],
   [60,-7,-13],
   [-57,2,58,59,60]]

private def chunk4 : List (List Int) :=
  [[-57,20,58,59,60],
   [-2,-20,-58],
   [-2,-20,-59],
   [-2,-20,-60],
   [-58,4,57,59,60],
   [-58,18,57,59,60],
   [-4,-18,-57],
   [-4,-18,-59],
   [-4,-18,-60],
   [-59,6,57,58,60],
   [-59,16,57,58,60],
   [-6,-16,-57],
   [-6,-16,-58],
   [-6,-16,-60],
   [-60,8,57,58,59],
   [-60,14,57,58,59],
   [-8,-14,-57],
   [-8,-14,-58],
   [-8,-14,-59],
   [-61,1],
   [-61,21],
   [61,-1,-21],
   [-62,3],
   [-62,19]]

private def chunk5 : List (List Int) :=
  [[62,-3,-19],
   [-63,5],
   [-63,17],
   [63,-5,-17],
   [-64,7],
   [-64,15],
   [64,-7,-15],
   [-65,9],
   [-65,13],
   [65,-9,-13],
   [-61,2,62,63,64,65],
   [-61,22,62,63,64,65],
   [-2,-22,-62],
   [-2,-22,-63],
   [-2,-22,-64],
   [-2,-22,-65],
   [-62,4,61,63,64,65],
   [-62,20,61,63,64,65],
   [-4,-20,-61],
   [-4,-20,-63],
   [-4,-20,-64],
   [-4,-20,-65],
   [-63,6,61,62,64,65],
   [-63,18,61,62,64,65]]

private def chunk6 : List (List Int) :=
  [[-6,-18,-61],
   [-6,-18,-62],
   [-6,-18,-64],
   [-6,-18,-65],
   [-64,8,61,62,63,65],
   [-64,16,61,62,63,65],
   [-8,-16,-61],
   [-8,-16,-62],
   [-8,-16,-63],
   [-8,-16,-65],
   [-65,10,61,62,63,64],
   [-65,14,61,62,63,64],
   [-10,-14,-61],
   [-10,-14,-62],
   [-10,-14,-63],
   [-10,-14,-64],
   [-66,1],
   [-66,23],
   [66,-1,-23],
   [-67,3],
   [-67,21],
   [67,-3,-21],
   [-68,5],
   [-68,19]]

private def chunk7 : List (List Int) :=
  [[68,-5,-19],
   [-69,7],
   [-69,17],
   [69,-7,-17],
   [-70,9],
   [-70,15],
   [70,-9,-15],
   [-71,11],
   [-71,13],
   [71,-11,-13],
   [-66,2,67,68,69,70,71],
   [-66,24,67,68,69,70,71],
   [-2,-24,-67],
   [-2,-24,-68],
   [-2,-24,-69],
   [-2,-24,-70],
   [-2,-24,-71],
   [-67,4,66,68,69,70,71],
   [-67,22,66,68,69,70,71],
   [-4,-22,-66],
   [-4,-22,-68],
   [-4,-22,-69],
   [-4,-22,-70],
   [-4,-22,-71]]

private def chunk8 : List (List Int) :=
  [[-68,6,66,67,69,70,71],
   [-68,20,66,67,69,70,71],
   [-6,-20,-66],
   [-6,-20,-67],
   [-6,-20,-69],
   [-6,-20,-70],
   [-6,-20,-71],
   [-69,8,66,67,68,70,71],
   [-69,18,66,67,68,70,71],
   [-8,-18,-66],
   [-8,-18,-67],
   [-8,-18,-68],
   [-8,-18,-70],
   [-8,-18,-71],
   [-70,10,66,67,68,69,71],
   [-70,16,66,67,68,69,71],
   [-10,-16,-66],
   [-10,-16,-67],
   [-10,-16,-68],
   [-10,-16,-69],
   [-10,-16,-71],
   [-71,12,66,67,68,69,70],
   [-71,14,66,67,68,69,70],
   [-12,-14,-66]]

private def chunk9 : List (List Int) :=
  [[-12,-14,-67],
   [-12,-14,-68],
   [-12,-14,-69],
   [-12,-14,-70],
   [-72,1],
   [-72,25],
   [72,-1,-25],
   [-73,3],
   [-73,23],
   [73,-3,-23],
   [-74,5],
   [-74,21],
   [74,-5,-21],
   [-75,7],
   [-75,19],
   [75,-7,-19],
   [-76,9],
   [-76,17],
   [76,-9,-17],
   [-77,11],
   [-77,15],
   [77,-11,-15],
   [-72,2,73,74,75,76,77],
   [-72,26,73,74,75,76,77]]

private def chunk10 : List (List Int) :=
  [[-2,-26,-73],
   [-2,-26,-74],
   [-2,-26,-75],
   [-2,-26,-76],
   [-2,-26,-77],
   [-73,4,72,74,75,76,77],
   [-73,24,72,74,75,76,77],
   [-4,-24,-72],
   [-4,-24,-74],
   [-4,-24,-75],
   [-4,-24,-76],
   [-4,-24,-77],
   [-74,6,72,73,75,76,77],
   [-74,22,72,73,75,76,77],
   [-6,-22,-72],
   [-6,-22,-73],
   [-6,-22,-75],
   [-6,-22,-76],
   [-6,-22,-77],
   [-75,8,72,73,74,76,77],
   [-75,20,72,73,74,76,77],
   [-8,-20,-72],
   [-8,-20,-73],
   [-8,-20,-74]]

private def chunk11 : List (List Int) :=
  [[-8,-20,-76],
   [-8,-20,-77],
   [-76,10,72,73,74,75,77],
   [-76,18,72,73,74,75,77],
   [-10,-18,-72],
   [-10,-18,-73],
   [-10,-18,-74],
   [-10,-18,-75],
   [-10,-18,-77],
   [-77,12,72,73,74,75,76],
   [-77,16,72,73,74,75,76],
   [-12,-16,-72],
   [-12,-16,-73],
   [-12,-16,-74],
   [-12,-16,-75],
   [-12,-16,-76],
   [-78,1],
   [-78,27],
   [78,-1,-27],
   [-79,3],
   [-79,25],
   [79,-3,-25],
   [-80,5],
   [-80,23]]

private def chunk12 : List (List Int) :=
  [[80,-5,-23],
   [-81,7],
   [-81,21],
   [81,-7,-21],
   [-82,9],
   [-82,19],
   [82,-9,-19],
   [-83,11],
   [-83,17],
   [83,-11,-17],
   [-78,2,79,80,81,82,83],
   [-78,28,79,80,81,82,83],
   [-2,-28,-79],
   [-2,-28,-80],
   [-2,-28,-81],
   [-2,-28,-82],
   [-2,-28,-83],
   [-79,4,78,80,81,82,83],
   [-79,26,78,80,81,82,83],
   [-4,-26,-78],
   [-4,-26,-80],
   [-4,-26,-81],
   [-4,-26,-82],
   [-4,-26,-83]]

private def chunk13 : List (List Int) :=
  [[-80,6,78,79,81,82,83],
   [-80,24,78,79,81,82,83],
   [-6,-24,-78],
   [-6,-24,-79],
   [-6,-24,-81],
   [-6,-24,-82],
   [-6,-24,-83],
   [-81,8,78,79,80,82,83],
   [-81,22,78,79,80,82,83],
   [-8,-22,-78],
   [-8,-22,-79],
   [-8,-22,-80],
   [-8,-22,-82],
   [-8,-22,-83],
   [-82,10,78,79,80,81,83],
   [-82,20,78,79,80,81,83],
   [-10,-20,-78],
   [-10,-20,-79],
   [-10,-20,-80],
   [-10,-20,-81],
   [-10,-20,-83],
   [-83,12,78,79,80,81,82],
   [-83,18,78,79,80,81,82],
   [-12,-18,-78]]

private def chunk14 : List (List Int) :=
  [[-12,-18,-79],
   [-12,-18,-80],
   [-12,-18,-81],
   [-12,-18,-82],
   [-84,1],
   [-84,29],
   [84,-1,-29],
   [-85,3],
   [-85,27],
   [85,-3,-27],
   [-86,5],
   [-86,25],
   [86,-5,-25],
   [-87,7],
   [-87,23],
   [87,-7,-23],
   [-88,9],
   [-88,21],
   [88,-9,-21],
   [-89,11],
   [-89,19],
   [89,-11,-19],
   [-84,2,85,86,87,88,89],
   [-84,30,85,86,87,88,89]]

private def chunk15 : List (List Int) :=
  [[-2,-30,-85],
   [-2,-30,-86],
   [-2,-30,-87],
   [-2,-30,-88],
   [-2,-30,-89],
   [-85,4,84,86,87,88,89],
   [-85,28,84,86,87,88,89],
   [-4,-28,-84],
   [-4,-28,-86],
   [-4,-28,-87],
   [-4,-28,-88],
   [-4,-28,-89],
   [-86,6,84,85,87,88,89],
   [-86,26,84,85,87,88,89],
   [-6,-26,-84],
   [-6,-26,-85],
   [-6,-26,-87],
   [-6,-26,-88],
   [-6,-26,-89],
   [-87,8,84,85,86,88,89],
   [-87,24,84,85,86,88,89],
   [-8,-24,-84],
   [-8,-24,-85],
   [-8,-24,-86]]

private def chunk16 : List (List Int) :=
  [[-8,-24,-88],
   [-8,-24,-89],
   [-88,10,84,85,86,87,89],
   [-88,22,84,85,86,87,89],
   [-10,-22,-84],
   [-10,-22,-85],
   [-10,-22,-86],
   [-10,-22,-87],
   [-10,-22,-89],
   [-89,12,84,85,86,87,88],
   [-89,20,84,85,86,87,88],
   [-12,-20,-84],
   [-12,-20,-85],
   [-12,-20,-86],
   [-12,-20,-87],
   [-12,-20,-88],
   [-90,1],
   [-90,31],
   [90,-1,-31],
   [-91,3],
   [-91,29],
   [91,-3,-29],
   [-92,5],
   [-92,27]]

private def chunk17 : List (List Int) :=
  [[92,-5,-27],
   [-93,7],
   [-93,25],
   [93,-7,-25],
   [-94,9],
   [-94,23],
   [94,-9,-23],
   [-95,11],
   [-95,21],
   [95,-11,-21],
   [-90,2,91,92,93,94,95],
   [-90,32,91,92,93,94,95],
   [-2,-32,-91],
   [-2,-32,-92],
   [-2,-32,-93],
   [-2,-32,-94],
   [-2,-32,-95],
   [-91,4,90,92,93,94,95],
   [-91,30,90,92,93,94,95],
   [-4,-30,-90],
   [-4,-30,-92],
   [-4,-30,-93],
   [-4,-30,-94],
   [-4,-30,-95]]

private def chunk18 : List (List Int) :=
  [[-92,6,90,91,93,94,95],
   [-92,28,90,91,93,94,95],
   [-6,-28,-90],
   [-6,-28,-91],
   [-6,-28,-93],
   [-6,-28,-94],
   [-6,-28,-95],
   [-93,8,90,91,92,94,95],
   [-93,26,90,91,92,94,95],
   [-8,-26,-90],
   [-8,-26,-91],
   [-8,-26,-92],
   [-8,-26,-94],
   [-8,-26,-95],
   [-94,10,90,91,92,93,95],
   [-94,24,90,91,92,93,95],
   [-10,-24,-90],
   [-10,-24,-91],
   [-10,-24,-92],
   [-10,-24,-93],
   [-10,-24,-95],
   [-95,12,90,91,92,93,94],
   [-95,22,90,91,92,93,94],
   [-12,-22,-90]]

private def chunk19 : List (List Int) :=
  [[-12,-22,-91],
   [-12,-22,-92],
   [-12,-22,-93],
   [-12,-22,-94],
   [-96,1],
   [-96,33],
   [96,-1,-33],
   [-97,3],
   [-97,31],
   [97,-3,-31],
   [-98,5],
   [-98,29],
   [98,-5,-29],
   [-99,7],
   [-99,27],
   [99,-7,-27],
   [-100,9],
   [-100,25],
   [100,-9,-25],
   [-101,11],
   [-101,23],
   [101,-11,-23],
   [-96,2,97,98,99,100,101],
   [-96,34,97,98,99,100,101]]

private def chunk20 : List (List Int) :=
  [[-2,-34,-97],
   [-2,-34,-98],
   [-2,-34,-99],
   [-2,-34,-100],
   [-2,-34,-101],
   [-97,4,96,98,99,100,101],
   [-97,32,96,98,99,100,101],
   [-4,-32,-96],
   [-4,-32,-98],
   [-4,-32,-99],
   [-4,-32,-100],
   [-4,-32,-101],
   [-98,6,96,97,99,100,101],
   [-98,30,96,97,99,100,101],
   [-6,-30,-96],
   [-6,-30,-97],
   [-6,-30,-99],
   [-6,-30,-100],
   [-6,-30,-101],
   [-99,8,96,97,98,100,101],
   [-99,28,96,97,98,100,101],
   [-8,-28,-96],
   [-8,-28,-97],
   [-8,-28,-98]]

private def chunk21 : List (List Int) :=
  [[-8,-28,-100],
   [-8,-28,-101],
   [-100,10,96,97,98,99,101],
   [-100,26,96,97,98,99,101],
   [-10,-26,-96],
   [-10,-26,-97],
   [-10,-26,-98],
   [-10,-26,-99],
   [-10,-26,-101],
   [-101,12,96,97,98,99,100],
   [-101,24,96,97,98,99,100],
   [-12,-24,-96],
   [-12,-24,-97],
   [-12,-24,-98],
   [-12,-24,-99],
   [-12,-24,-100],
   [-102,1],
   [-102,35],
   [102,-1,-35],
   [-103,3],
   [-103,33],
   [103,-3,-33],
   [-104,5],
   [-104,31]]

private def chunk22 : List (List Int) :=
  [[104,-5,-31],
   [-105,7],
   [-105,29],
   [105,-7,-29],
   [-106,9],
   [-106,27],
   [106,-9,-27],
   [-107,11],
   [-107,25],
   [107,-11,-25],
   [-102,2,103,104,105,106,107],
   [-102,36,103,104,105,106,107],
   [-2,-36,-103],
   [-2,-36,-104],
   [-2,-36,-105],
   [-2,-36,-106],
   [-2,-36,-107],
   [-103,4,102,104,105,106,107],
   [-103,34,102,104,105,106,107],
   [-4,-34,-102],
   [-4,-34,-104],
   [-4,-34,-105],
   [-4,-34,-106],
   [-4,-34,-107]]

private def chunk23 : List (List Int) :=
  [[-104,6,102,103,105,106,107],
   [-104,32,102,103,105,106,107],
   [-6,-32,-102],
   [-6,-32,-103],
   [-6,-32,-105],
   [-6,-32,-106],
   [-6,-32,-107],
   [-105,8,102,103,104,106,107],
   [-105,30,102,103,104,106,107],
   [-8,-30,-102],
   [-8,-30,-103],
   [-8,-30,-104],
   [-8,-30,-106],
   [-8,-30,-107],
   [-106,10,102,103,104,105,107],
   [-106,28,102,103,104,105,107],
   [-10,-28,-102],
   [-10,-28,-103],
   [-10,-28,-104],
   [-10,-28,-105],
   [-10,-28,-107],
   [-107,12,102,103,104,105,106],
   [-107,26,102,103,104,105,106],
   [-12,-26,-102]]

private def chunk24 : List (List Int) :=
  [[-12,-26,-103],
   [-12,-26,-104],
   [-12,-26,-105],
   [-12,-26,-106],
   [-108,1],
   [-108,37],
   [108,-1,-37],
   [-109,3],
   [-109,35],
   [109,-3,-35],
   [-110,5],
   [-110,33],
   [110,-5,-33],
   [-111,7],
   [-111,31],
   [111,-7,-31],
   [-112,9],
   [-112,29],
   [112,-9,-29],
   [-113,11],
   [-113,27],
   [113,-11,-27],
   [-108,2,109,110,111,112,113],
   [-108,38,109,110,111,112,113]]

private def chunk25 : List (List Int) :=
  [[-2,-38,-109],
   [-2,-38,-110],
   [-2,-38,-111],
   [-2,-38,-112],
   [-2,-38,-113],
   [-109,4,108,110,111,112,113],
   [-109,36,108,110,111,112,113],
   [-4,-36,-108],
   [-4,-36,-110],
   [-4,-36,-111],
   [-4,-36,-112],
   [-4,-36,-113],
   [-110,6,108,109,111,112,113],
   [-110,34,108,109,111,112,113],
   [-6,-34,-108],
   [-6,-34,-109],
   [-6,-34,-111],
   [-6,-34,-112],
   [-6,-34,-113],
   [-111,8,108,109,110,112,113],
   [-111,32,108,109,110,112,113],
   [-8,-32,-108],
   [-8,-32,-109],
   [-8,-32,-110]]

private def chunk26 : List (List Int) :=
  [[-8,-32,-112],
   [-8,-32,-113],
   [-112,10,108,109,110,111,113],
   [-112,30,108,109,110,111,113],
   [-10,-30,-108],
   [-10,-30,-109],
   [-10,-30,-110],
   [-10,-30,-111],
   [-10,-30,-113],
   [-113,12,108,109,110,111,112],
   [-113,28,108,109,110,111,112],
   [-12,-28,-108],
   [-12,-28,-109],
   [-12,-28,-110],
   [-12,-28,-111],
   [-12,-28,-112],
   [-114,1],
   [-114,39],
   [114,-1,-39],
   [-115,3],
   [-115,37],
   [115,-3,-37],
   [-116,5],
   [-116,35]]

private def chunk27 : List (List Int) :=
  [[116,-5,-35],
   [-117,7],
   [-117,33],
   [117,-7,-33],
   [-118,9],
   [-118,31],
   [118,-9,-31],
   [-119,11],
   [-119,29],
   [119,-11,-29],
   [-114,2,115,116,117,118,119],
   [-114,40,115,116,117,118,119],
   [-2,-40,-115],
   [-2,-40,-116],
   [-2,-40,-117],
   [-2,-40,-118],
   [-2,-40,-119],
   [-115,4,114,116,117,118,119],
   [-115,38,114,116,117,118,119],
   [-4,-38,-114],
   [-4,-38,-116],
   [-4,-38,-117],
   [-4,-38,-118],
   [-4,-38,-119]]

private def chunk28 : List (List Int) :=
  [[-116,6,114,115,117,118,119],
   [-116,36,114,115,117,118,119],
   [-6,-36,-114],
   [-6,-36,-115],
   [-6,-36,-117],
   [-6,-36,-118],
   [-6,-36,-119],
   [-117,8,114,115,116,118,119],
   [-117,34,114,115,116,118,119],
   [-8,-34,-114],
   [-8,-34,-115],
   [-8,-34,-116],
   [-8,-34,-118],
   [-8,-34,-119],
   [-118,10,114,115,116,117,119],
   [-118,32,114,115,116,117,119],
   [-10,-32,-114],
   [-10,-32,-115],
   [-10,-32,-116],
   [-10,-32,-117],
   [-10,-32,-119],
   [-119,12,114,115,116,117,118],
   [-119,30,114,115,116,117,118],
   [-12,-30,-114]]

private def chunk29 : List (List Int) :=
  [[-12,-30,-115],
   [-12,-30,-116],
   [-12,-30,-117],
   [-12,-30,-118],
   [-120,1],
   [-120,41],
   [120,-1,-41],
   [-121,3],
   [-121,39],
   [121,-3,-39],
   [-122,5],
   [-122,37],
   [122,-5,-37],
   [-123,7],
   [-123,35],
   [123,-7,-35],
   [-124,9],
   [-124,33],
   [124,-9,-33],
   [-125,11],
   [-125,31],
   [125,-11,-31],
   [-120,2,121,122,123,124,125],
   [-120,42,121,122,123,124,125]]

private def chunk30 : List (List Int) :=
  [[-2,-42,-121],
   [-2,-42,-122],
   [-2,-42,-123],
   [-2,-42,-124],
   [-2,-42,-125],
   [-121,4,120,122,123,124,125],
   [-121,40,120,122,123,124,125],
   [-4,-40,-120],
   [-4,-40,-122],
   [-4,-40,-123],
   [-4,-40,-124],
   [-4,-40,-125],
   [-122,6,120,121,123,124,125],
   [-122,38,120,121,123,124,125],
   [-6,-38,-120],
   [-6,-38,-121],
   [-6,-38,-123],
   [-6,-38,-124],
   [-6,-38,-125],
   [-123,8,120,121,122,124,125],
   [-123,36,120,121,122,124,125],
   [-8,-36,-120],
   [-8,-36,-121],
   [-8,-36,-122]]

private def chunk31 : List (List Int) :=
  [[-8,-36,-124],
   [-8,-36,-125],
   [-124,10,120,121,122,123,125],
   [-124,34,120,121,122,123,125],
   [-10,-34,-120],
   [-10,-34,-121],
   [-10,-34,-122],
   [-10,-34,-123],
   [-10,-34,-125],
   [-125,12,120,121,122,123,124],
   [-125,32,120,121,122,123,124],
   [-12,-32,-120],
   [-12,-32,-121],
   [-12,-32,-122],
   [-12,-32,-123],
   [-12,-32,-124],
   [-126,1],
   [-126,43],
   [126,-1,-43],
   [-127,3],
   [-127,41],
   [127,-3,-41],
   [-128,5],
   [-128,39]]

private def chunk32 : List (List Int) :=
  [[128,-5,-39],
   [-129,7],
   [-129,37],
   [129,-7,-37],
   [-130,9],
   [-130,35],
   [130,-9,-35],
   [-131,11],
   [-131,33],
   [131,-11,-33],
   [-126,2,127,128,129,130,131],
   [-126,44,127,128,129,130,131],
   [-2,-44,-127],
   [-2,-44,-128],
   [-2,-44,-129],
   [-2,-44,-130],
   [-2,-44,-131],
   [-127,4,126,128,129,130,131],
   [-127,42,126,128,129,130,131],
   [-4,-42,-126],
   [-4,-42,-128],
   [-4,-42,-129],
   [-4,-42,-130],
   [-4,-42,-131]]

private def chunk33 : List (List Int) :=
  [[-128,6,126,127,129,130,131],
   [-128,40,126,127,129,130,131],
   [-6,-40,-126],
   [-6,-40,-127],
   [-6,-40,-129],
   [-6,-40,-130],
   [-6,-40,-131],
   [-129,8,126,127,128,130,131],
   [-129,38,126,127,128,130,131],
   [-8,-38,-126],
   [-8,-38,-127],
   [-8,-38,-128],
   [-8,-38,-130],
   [-8,-38,-131],
   [-130,10,126,127,128,129,131],
   [-130,36,126,127,128,129,131],
   [-10,-36,-126],
   [-10,-36,-127],
   [-10,-36,-128],
   [-10,-36,-129],
   [-10,-36,-131],
   [-131,12,126,127,128,129,130],
   [-131,34,126,127,128,129,130],
   [-12,-34,-126]]

private def chunk34 : List (List Int) :=
  [[-12,-34,-127],
   [-12,-34,-128],
   [-12,-34,-129],
   [-12,-34,-130],
   [-132,3],
   [-132,43],
   [132,-3,-43],
   [-133,5],
   [-133,41],
   [133,-5,-41],
   [-134,7],
   [-134,39],
   [134,-7,-39],
   [-135,9],
   [-135,37],
   [135,-9,-37],
   [-136,11],
   [-136,35],
   [136,-11,-35],
   [-132,4,133,134,135,136],
   [-132,44,133,134,135,136],
   [-4,-44,-133],
   [-4,-44,-134],
   [-4,-44,-135]]

private def chunk35 : List (List Int) :=
  [[-4,-44,-136],
   [-133,6,132,134,135,136],
   [-133,42,132,134,135,136],
   [-6,-42,-132],
   [-6,-42,-134],
   [-6,-42,-135],
   [-6,-42,-136],
   [-134,8,132,133,135,136],
   [-134,40,132,133,135,136],
   [-8,-40,-132],
   [-8,-40,-133],
   [-8,-40,-135],
   [-8,-40,-136],
   [-135,10,132,133,134,136],
   [-135,38,132,133,134,136],
   [-10,-38,-132],
   [-10,-38,-133],
   [-10,-38,-134],
   [-10,-38,-136],
   [-136,12,132,133,134,135],
   [-136,36,132,133,134,135],
   [-12,-36,-132],
   [-12,-36,-133],
   [-12,-36,-134]]

private def chunk36 : List (List Int) :=
  [[-12,-36,-135],
   [-137,5],
   [-137,43],
   [137,-5,-43],
   [-138,7],
   [-138,41],
   [138,-7,-41],
   [-139,9],
   [-139,39],
   [139,-9,-39],
   [-140,11],
   [-140,37],
   [140,-11,-37],
   [-137,6,138,139,140],
   [-137,44,138,139,140],
   [-6,-44,-138],
   [-6,-44,-139],
   [-6,-44,-140],
   [-138,8,137,139,140],
   [-138,42,137,139,140],
   [-8,-42,-137],
   [-8,-42,-139],
   [-8,-42,-140],
   [-139,10,137,138,140]]

private def chunk37 : List (List Int) :=
  [[-139,40,137,138,140],
   [-10,-40,-137],
   [-10,-40,-138],
   [-10,-40,-140],
   [-140,12,137,138,139],
   [-140,38,137,138,139],
   [-12,-38,-137],
   [-12,-38,-138],
   [-12,-38,-139],
   [-141,7],
   [-141,43],
   [141,-7,-43],
   [-142,9],
   [-142,41],
   [142,-9,-41],
   [-143,11],
   [-143,39],
   [143,-11,-39],
   [-141,8,142,143],
   [-141,44,142,143],
   [-8,-44,-142],
   [-8,-44,-143],
   [-142,10,141,143],
   [-142,42,141,143]]

private def chunk38 : List (List Int) :=
  [[-10,-42,-141],
   [-10,-42,-143],
   [-143,12,141,142],
   [-143,40,141,142],
   [-12,-40,-141],
   [-12,-40,-142],
   [-144,9],
   [-144,43],
   [144,-9,-43],
   [-145,11],
   [-145,41],
   [145,-11,-41],
   [-144,10,145],
   [-144,44,145],
   [-10,-44,-145],
   [-145,12,144],
   [-145,42,144],
   [-12,-42,-144],
   [-146,11],
   [-146,43],
   [146,-11,-43],
   [-146,12],
   [-146,44]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28,chunk29,chunk30,chunk31,chunk32,chunk33,chunk34,chunk35,chunk36,chunk37,chunk38]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,21] := hm 0 12 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,33] := hm 0 18 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,41] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,43] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 1 0 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := hm 1 1 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,-2] := hm 1 3 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,3] := hm 1 5 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-4] := hm 1 6 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-3,4] := hm 1 7 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,5] := hm 1 8 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,-6] := hm 1 9 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,7] := hm 1 11 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,-8] := hm 1 12 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,9] := hm 1 14 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,-10] := hm 1 15 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-9,10] := hm 1 16 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,-12] := hm 1 18 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,46,47,48,49,50] := hm 1 20 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-1,-13] := hm 1 23 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,15] := hm 2 3 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-1,-15] := hm 2 4 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-3,-13] := hm 2 7 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-53] := hm 2 10 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,4,52] := hm 2 11 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-52] := hm 2 13 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,17] := hm 2 15 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-1,-17] := hm 2 16 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,3] := hm 2 17 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,15] := hm 2 18 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-3,-15] := hm 2 19 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,5] := hm 2 20 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-5,-13] := hm 2 22 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-55] := hm 3 1 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-56] := hm 3 2 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,4,54,56] := hm 3 3 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,6,54,55] := hm 3 7 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-54] := hm 3 9 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-55] := hm 3 10 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,19] := hm 3 12 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-1,-19] := hm 3 13 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,3] := hm 3 14 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,17] := hm 3 15 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-3,-17] := hm 3 16 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,5] := hm 3 17 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,15] := hm 3 18 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-5,-15] := hm 3 19 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,7] := hm 3 20 _ rfl

private theorem h95 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-7,-13] := hm 3 22 _ rfl

private theorem h98 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-58] := hm 4 1 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-59] := hm 4 2 _ rfl

private theorem h100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-60] := hm 4 3 _ rfl

private theorem h101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,4,57,59,60] := hm 4 4 _ rfl

private theorem h102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,18,57,59,60] := hm 4 5 _ rfl

private theorem h106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,6,57,58,60] := hm 4 9 _ rfl

private theorem h107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,16,57,58,60] := hm 4 10 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,8,57,58,59] := hm 4 14 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-57] := hm 4 16 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-58] := hm 4 17 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-59] := hm 4 18 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,21] := hm 4 20 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-1,-21] := hm 4 21 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,19] := hm 4 23 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-3,-19] := hm 5 0 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,5] := hm 5 1 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-5,-17] := hm 5 3 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,7] := hm 5 4 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,9] := hm 5 7 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-9,-13] := hm 5 9 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-62] := hm 5 12 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-63] := hm 5 13 _ rfl

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-64] := hm 5 14 _ rfl

private theorem h136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-65] := hm 5 15 _ rfl

private theorem h137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,4,61,63,64,65] := hm 5 16 _ rfl

private theorem h144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,18,61,62,64,65] := hm 5 23 _ rfl

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-61] := hm 6 12 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-62] := hm 6 13 _ rfl

private theorem h159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-63] := hm 6 14 _ rfl

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-64] := hm 6 15 _ rfl

private theorem h163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-1,-23] := hm 6 18 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-3,-21] := hm 6 21 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-5,-19] := hm 7 0 _ rfl

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-7,-17] := hm 7 3 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-9,-15] := hm 7 6 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-11,-13] := hm 7 9 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-67] := hm 7 12 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-68] := hm 7 13 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-69] := hm 7 14 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-70] := hm 7 15 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-71] := hm 7 16 _ rfl

private theorem h192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22,-71] := hm 7 23 _ rfl

private theorem h199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20,-71] := hm 8 6 _ rfl

private theorem h206 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-71] := hm 8 13 _ rfl

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-71] := hm 8 20 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-66] := hm 8 23 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-67] := hm 9 0 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-68] := hm 9 1 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-69] := hm 9 2 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-70] := hm 9 3 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,25] := hm 9 5 _ rfl

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-1,-25] := hm 9 6 _ rfl

private theorem h225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,23] := hm 9 8 _ rfl

private theorem h227 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,5] := hm 9 10 _ rfl

private theorem h229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-5,-21] := hm 9 12 _ rfl

private theorem h230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,7] := hm 9 13 _ rfl

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,9] := hm 9 16 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,15] := hm 9 20 _ rfl

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-11,-15] := hm 9 21 _ rfl

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,26,73,74,75,76,77] := hm 9 23 _ rfl

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-74] := hm 10 1 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-75] := hm 10 2 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-76] := hm 10 3 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-77] := hm 10 4 _ rfl

private theorem h253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,6,72,73,75,76,77] := hm 10 12 _ rfl

private theorem h254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,22,72,73,75,76,77] := hm 10 13 _ rfl

private theorem h260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,8,72,73,74,76,77] := hm 10 19 _ rfl

private theorem h261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,20,72,73,74,76,77] := hm 10 20 _ rfl

private theorem h267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,10,72,73,74,75,77] := hm 11 2 _ rfl

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,18,72,73,74,75,77] := hm 11 3 _ rfl

private theorem h275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,16,72,73,74,75,76] := hm 11 10 _ rfl

private theorem h276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-72] := hm 11 11 _ rfl

private theorem h278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-74] := hm 11 13 _ rfl

private theorem h279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-75] := hm 11 14 _ rfl

private theorem h280 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-76] := hm 11 15 _ rfl

private theorem h283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-1,-27] := hm 11 18 _ rfl

private theorem h288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,23] := hm 11 23 _ rfl

private theorem h290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,7] := hm 12 1 _ rfl

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,9] := hm 12 4 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-11,-17] := hm 12 9 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,28,79,80,81,82,83] := hm 12 11 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-79] := hm 12 12 _ rfl

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-81] := hm 12 14 _ rfl

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-82] := hm 12 15 _ rfl

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-83] := hm 12 16 _ rfl

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,4,78,80,81,82,83] := hm 12 17 _ rfl

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,26,78,80,81,82,83] := hm 12 18 _ rfl

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,8,78,79,80,82,83] := hm 13 7 _ rfl

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,22,78,79,80,82,83] := hm 13 8 _ rfl

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,10,78,79,80,81,83] := hm 13 14 _ rfl

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,20,78,79,80,81,83] := hm 13 15 _ rfl

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,18,78,79,80,81,82] := hm 13 22 _ rfl

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-78] := hm 13 23 _ rfl

private theorem h337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-79] := hm 14 0 _ rfl

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-81] := hm 14 2 _ rfl

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-82] := hm 14 3 _ rfl

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,29] := hm 14 5 _ rfl

private theorem h343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-1,-29] := hm 14 6 _ rfl

private theorem h344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,3] := hm 14 7 _ rfl

private theorem h347 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,5] := hm 14 10 _ rfl

private theorem h349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-5,-25] := hm 14 12 _ rfl

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,23] := hm 14 14 _ rfl

private theorem h353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,9] := hm 14 16 _ rfl

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,21] := hm 14 17 _ rfl

private theorem h357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,19] := hm 14 20 _ rfl

private theorem h358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-11,-19] := hm 14 21 _ rfl

private theorem h360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,30,85,86,87,88,89] := hm 14 23 _ rfl

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-85] := hm 15 0 _ rfl

private theorem h362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-86] := hm 15 1 _ rfl

private theorem h364 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-88] := hm 15 3 _ rfl

private theorem h365 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-89] := hm 15 4 _ rfl

private theorem h366 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,4,84,86,87,88,89] := hm 15 5 _ rfl

private theorem h367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,28,84,86,87,88,89] := hm 15 6 _ rfl

private theorem h373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,6,84,85,87,88,89] := hm 15 12 _ rfl

private theorem h374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,26,84,85,87,88,89] := hm 15 13 _ rfl

private theorem h387 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,10,84,85,86,87,89] := hm 16 2 _ rfl

private theorem h388 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,22,84,85,86,87,89] := hm 16 3 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,20,84,85,86,87,88] := hm 16 10 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-84] := hm 16 11 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-85] := hm 16 12 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-86] := hm 16 13 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-88] := hm 16 15 _ rfl

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-1,-31] := hm 16 18 _ rfl

private theorem h407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,5] := hm 16 22 _ rfl

private theorem h410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,7] := hm 17 1 _ rfl

private theorem h414 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,23] := hm 17 5 _ rfl

private theorem h417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,21] := hm 17 8 _ rfl

private theorem h418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-11,-21] := hm 17 9 _ rfl

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,32,91,92,93,94,95] := hm 17 11 _ rfl

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-91] := hm 17 12 _ rfl

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-92] := hm 17 13 _ rfl

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-93] := hm 17 14 _ rfl

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-95] := hm 17 16 _ rfl

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,4,90,92,93,94,95] := hm 17 17 _ rfl

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,30,90,92,93,94,95] := hm 17 18 _ rfl

private theorem h433 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,6,90,91,93,94,95] := hm 18 0 _ rfl

private theorem h434 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,28,90,91,93,94,95] := hm 18 1 _ rfl

private theorem h440 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,8,90,91,92,94,95] := hm 18 7 _ rfl

private theorem h441 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,26,90,91,92,94,95] := hm 18 8 _ rfl

private theorem h455 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,22,90,91,92,93,94] := hm 18 22 _ rfl

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-90] := hm 18 23 _ rfl

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-91] := hm 19 0 _ rfl

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-92] := hm 19 1 _ rfl

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-93] := hm 19 2 _ rfl

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,33] := hm 19 5 _ rfl

private theorem h463 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-1,-33] := hm 19 6 _ rfl

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,3] := hm 19 7 _ rfl

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,5] := hm 19 10 _ rfl

private theorem h469 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-5,-29] := hm 19 12 _ rfl

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,7] := hm 19 13 _ rfl

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-7,-27] := hm 19 15 _ rfl

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,9] := hm 19 16 _ rfl

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,23] := hm 19 20 _ rfl

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,34,97,98,99,100,101] := hm 19 23 _ rfl

private theorem h481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-97] := hm 20 0 _ rfl

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-98] := hm 20 1 _ rfl

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-99] := hm 20 2 _ rfl

private theorem h484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-100] := hm 20 3 _ rfl

private theorem h486 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,4,96,98,99,100,101] := hm 20 5 _ rfl

private theorem h487 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,32,96,98,99,100,101] := hm 20 6 _ rfl

private theorem h493 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,6,96,97,99,100,101] := hm 20 12 _ rfl

private theorem h494 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,30,96,97,99,100,101] := hm 20 13 _ rfl

private theorem h500 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,8,96,97,98,100,101] := hm 20 19 _ rfl

private theorem h501 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,28,96,97,98,100,101] := hm 20 20 _ rfl

private theorem h507 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,10,96,97,98,99,101] := hm 21 2 _ rfl

private theorem h508 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,26,96,97,98,99,101] := hm 21 3 _ rfl

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-1,-35] := hm 21 18 _ rfl

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,33] := hm 21 20 _ rfl

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,5] := hm 21 22 _ rfl

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,7] := hm 22 1 _ rfl

private theorem h533 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,9] := hm 22 4 _ rfl

private theorem h538 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-11,-25] := hm 22 9 _ rfl

private theorem h541 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-103] := hm 22 12 _ rfl

private theorem h542 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-104] := hm 22 13 _ rfl

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-105] := hm 22 14 _ rfl

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-106] := hm 22 15 _ rfl

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-107] := hm 22 16 _ rfl

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-102] := hm 23 23 _ rfl

private theorem h577 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-103] := hm 24 0 _ rfl

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-104] := hm 24 1 _ rfl

private theorem h579 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-105] := hm 24 2 _ rfl

private theorem h580 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-106] := hm 24 3 _ rfl

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,37] := hm 24 5 _ rfl

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-1,-37] := hm 24 6 _ rfl

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,3] := hm 24 7 _ rfl

private theorem h588 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,33] := hm 24 11 _ rfl

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,7] := hm 24 13 _ rfl

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-7,-31] := hm 24 15 _ rfl

private theorem h593 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,9] := hm 24 16 _ rfl

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,27] := hm 24 20 _ rfl

private theorem h598 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-11,-27] := hm 24 21 _ rfl

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-109] := hm 25 0 _ rfl

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-110] := hm 25 1 _ rfl

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-111] := hm 25 2 _ rfl

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-112] := hm 25 3 _ rfl

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-113] := hm 25 4 _ rfl

private theorem h620 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,8,108,109,110,112,113] := hm 25 19 _ rfl

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-108] := hm 26 11 _ rfl

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-109] := hm 26 12 _ rfl

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-110] := hm 26 13 _ rfl

private theorem h639 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-111] := hm 26 14 _ rfl

private theorem h640 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-112] := hm 26 15 _ rfl

private theorem h643 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-1,-39] := hm 26 18 _ rfl

private theorem h647 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,5] := hm 26 22 _ rfl

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,33] := hm 27 2 _ rfl

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,9] := hm 27 4 _ rfl

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-11,-29] := hm 27 9 _ rfl

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-115] := hm 27 12 _ rfl

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-116] := hm 27 13 _ rfl

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-117] := hm 27 14 _ rfl

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-118] := hm 27 15 _ rfl

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-119] := hm 27 16 _ rfl

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-114] := hm 28 23 _ rfl

private theorem h697 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-115] := hm 29 0 _ rfl

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-116] := hm 29 1 _ rfl

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-117] := hm 29 2 _ rfl

private theorem h700 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-118] := hm 29 3 _ rfl

private theorem h702 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,41] := hm 29 5 _ rfl

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-1,-41] := hm 29 6 _ rfl

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,3] := hm 29 7 _ rfl

private theorem h707 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,5] := hm 29 10 _ rfl

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,37] := hm 29 11 _ rfl

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-5,-37] := hm 29 12 _ rfl

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,7] := hm 29 13 _ rfl

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [123,-7,-35] := hm 29 15 _ rfl

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,33] := hm 29 17 _ rfl

private theorem h717 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,31] := hm 29 20 _ rfl

private theorem h718 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [125,-11,-31] := hm 29 21 _ rfl

private theorem h721 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-121] := hm 30 0 _ rfl

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-122] := hm 30 1 _ rfl

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-123] := hm 30 2 _ rfl

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-124] := hm 30 3 _ rfl

private theorem h725 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-125] := hm 30 4 _ rfl

private theorem h740 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,8,120,121,122,124,125] := hm 30 19 _ rfl

private theorem h756 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-120] := hm 31 11 _ rfl

private theorem h757 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-121] := hm 31 12 _ rfl

private theorem h758 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-122] := hm 31 13 _ rfl

private theorem h759 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-123] := hm 31 14 _ rfl

private theorem h760 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-124] := hm 31 15 _ rfl

private theorem h763 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [126,-1,-43] := hm 31 18 _ rfl

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [127,-3,-41] := hm 31 21 _ rfl

private theorem h769 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128,-5,-39] := hm 32 0 _ rfl

private theorem h772 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [129,-7,-37] := hm 32 3 _ rfl

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [130,-9,-35] := hm 32 6 _ rfl

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [131,-11,-33] := hm 32 9 _ rfl

private theorem h781 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-127] := hm 32 12 _ rfl

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-128] := hm 32 13 _ rfl

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-129] := hm 32 14 _ rfl

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-130] := hm 32 15 _ rfl

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-131] := hm 32 16 _ rfl

private theorem h788 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42,-126] := hm 32 19 _ rfl

private theorem h795 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-126] := hm 33 2 _ rfl

private theorem h802 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-126] := hm 33 9 _ rfl

private theorem h809 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-36,-126] := hm 33 16 _ rfl

private theorem h821 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,3] := hm 34 4 _ rfl

private theorem h823 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132,-3,-43] := hm 34 6 _ rfl

private theorem h824 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,5] := hm 34 7 _ rfl

private theorem h825 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,41] := hm 34 8 _ rfl

private theorem h827 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134,7] := hm 34 10 _ rfl

private theorem h829 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [134,-7,-39] := hm 34 12 _ rfl

private theorem h830 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135,9] := hm 34 13 _ rfl

private theorem h831 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135,37] := hm 34 14 _ rfl

private theorem h832 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [135,-9,-37] := hm 34 15 _ rfl

private theorem h834 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-136,35] := hm 34 17 _ rfl

private theorem h835 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [136,-11,-35] := hm 34 18 _ rfl

private theorem h838 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44,-133] := hm 34 21 _ rfl

private theorem h839 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44,-134] := hm 34 22 _ rfl

private theorem h840 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44,-135] := hm 34 23 _ rfl

private theorem h841 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44,-136] := hm 35 0 _ rfl

private theorem h848 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134,8,132,133,135,136] := hm 35 7 _ rfl

private theorem h855 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135,38,132,133,134,136] := hm 35 14 _ rfl

private theorem h862 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-36,-132] := hm 35 21 _ rfl

private theorem h863 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-36,-133] := hm 35 22 _ rfl

private theorem h864 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-36,-134] := hm 35 23 _ rfl

private theorem h865 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-36,-135] := hm 36 0 _ rfl

private theorem h866 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137,5] := hm 36 1 _ rfl

private theorem h868 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [137,-5,-43] := hm 36 3 _ rfl

private theorem h869 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-138,7] := hm 36 4 _ rfl

private theorem h870 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-138,41] := hm 36 5 _ rfl

private theorem h871 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [138,-7,-41] := hm 36 6 _ rfl

private theorem h872 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-139,9] := hm 36 7 _ rfl

private theorem h873 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-139,39] := hm 36 8 _ rfl

private theorem h874 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [139,-9,-39] := hm 36 9 _ rfl

private theorem h876 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-140,37] := hm 36 11 _ rfl

private theorem h877 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [140,-11,-37] := hm 36 12 _ rfl

private theorem h878 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137,6,138,139,140] := hm 36 13 _ rfl

private theorem h880 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-44,-138] := hm 36 15 _ rfl

private theorem h881 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-44,-139] := hm 36 16 _ rfl

private theorem h882 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-44,-140] := hm 36 17 _ rfl

private theorem h883 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-138,8,137,139,140] := hm 36 18 _ rfl

private theorem h888 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-139,10,137,138,140] := hm 36 23 _ rfl

private theorem h889 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-139,40,137,138,140] := hm 37 0 _ rfl

private theorem h895 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-137] := hm 37 6 _ rfl

private theorem h896 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-138] := hm 37 7 _ rfl

private theorem h897 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-139] := hm 37 8 _ rfl

private theorem h898 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-141,7] := hm 37 9 _ rfl

private theorem h900 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [141,-7,-43] := hm 37 11 _ rfl

private theorem h901 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-142,9] := hm 37 12 _ rfl

private theorem h902 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-142,41] := hm 37 13 _ rfl

private theorem h903 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [142,-9,-41] := hm 37 14 _ rfl

private theorem h905 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-143,39] := hm 37 16 _ rfl

private theorem h906 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [143,-11,-39] := hm 37 17 _ rfl

private theorem h907 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-141,8,142,143] := hm 37 18 _ rfl

private theorem h909 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-44,-142] := hm 37 20 _ rfl

private theorem h910 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-44,-143] := hm 37 21 _ rfl

private theorem h911 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-142,10,141,143] := hm 37 22 _ rfl

private theorem h917 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-40,-141] := hm 38 4 _ rfl

private theorem h918 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-40,-142] := hm 38 5 _ rfl

private theorem h919 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-144,9] := hm 38 6 _ rfl

private theorem h921 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [144,-9,-43] := hm 38 8 _ rfl

private theorem h923 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-145,41] := hm 38 10 _ rfl

private theorem h924 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [145,-11,-41] := hm 38 11 _ rfl

private theorem h925 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-144,10,145] := hm 38 12 _ rfl

private theorem h927 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-44,-145] := hm 38 14 _ rfl

private theorem h929 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-145,42,144] := hm 38 16 _ rfl

private theorem h930 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-42,-144] := hm 38 17 _ rfl

private theorem h933 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [146,-11,-43] := hm 38 20 _ rfl

private theorem h936 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h1 hm _s0 v0

private theorem h937 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h6 hm _s0 v0

private theorem h938 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h9 hm _s0 v0

private theorem h939 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43] := by
  intro v0
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h24 hm _s0 v0

private theorem h940 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h28 hm v0 _s0

private theorem h941 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h43 hm v0 _s0

private theorem h942 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,47,48,49] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 44 := fun arg => h940 hm arg
  have _s1 : ¬p 49 := fun arg => h941 hm arg
  exact h45 hm _s0 v0 v1 v2 v3 _s1

private theorem h943 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h938 hm arg)
  exact h48 hm v0 _s0 _s1

private theorem h944 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h53 hm v0 _s0 v1

private theorem h945 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-3] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h938 hm arg)
  exact h56 hm v0 v1 _s0

private theorem h946 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h59 hm _s0 v0 v1

private theorem h947 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-52] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h62 hm v0 _s0 v1

private theorem h948 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h65 hm v0 _s0 v1

private theorem h949 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-5] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h938 hm arg)
  exact h71 hm v0 v1 _s0

private theorem h950 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h74 hm _s0 v0 v1

private theorem h951 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h75 hm _s0 v0 v1

private theorem h952 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-54] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h82 hm v0 _s0 v1

private theorem h953 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-55] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h83 hm v0 _s0 v1

private theorem h954 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h86 hm v0 _s0 v1

private theorem h955 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-7] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h938 hm arg)
  exact h95 hm v0 v1 _s0

private theorem h956 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h98 hm _s0 v0 v1

private theorem h957 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h99 hm _s0 v0 v1

private theorem h958 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h100 hm _s0 v0 v1

private theorem h959 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-57] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h113 hm v0 _s0 v1

private theorem h960 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-58] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h114 hm v0 _s0 v1

private theorem h961 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-59] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h115 hm v0 _s0 v1

private theorem h962 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h118 hm v0 _s0 v1

private theorem h963 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-9] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h938 hm arg)
  exact h130 hm v0 v1 _s0

private theorem h964 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h133 hm _s0 v0 v1

private theorem h965 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h134 hm _s0 v0 v1

private theorem h966 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h135 hm _s0 v0 v1

private theorem h967 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h136 hm _s0 v0 v1

private theorem h968 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-61] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h157 hm v0 _s0 v1

private theorem h969 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-62] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h158 hm v0 _s0 v1

private theorem h970 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-63] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h159 hm v0 _s0 v1

private theorem h971 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-64] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h160 hm v0 _s0 v1

private theorem h972 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h163 hm v0 _s0 v1

private theorem h973 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h937 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h938 hm arg)
  exact h178 hm v0 _s0 _s1

private theorem h974 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h181 hm _s0 v0 v1

private theorem h975 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h182 hm _s0 v0 v1

private theorem h976 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h183 hm _s0 v0 v1

private theorem h977 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h184 hm _s0 v0 v1

private theorem h978 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 70 := Classical.byContradiction (fun arg => h973 hm arg)
  exact h185 hm _s0 v0 _s1

private theorem h979 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22] := by
  intro v0 v1
  have _s0 : p 70 := Classical.byContradiction (fun arg => h973 hm arg)
  exact h192 hm v0 v1 _s0

private theorem h980 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20] := by
  intro v0 v1
  have _s0 : p 70 := Classical.byContradiction (fun arg => h973 hm arg)
  exact h199 hm v0 v1 _s0

private theorem h981 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18] := by
  intro v0 v1
  have _s0 : p 70 := Classical.byContradiction (fun arg => h973 hm arg)
  exact h206 hm v0 v1 _s0

private theorem h982 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16] := by
  intro v0 v1
  have _s0 : p 70 := Classical.byContradiction (fun arg => h973 hm arg)
  exact h213 hm v0 v1 _s0

private theorem h983 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h216 hm _s0 _s1 v0

private theorem h984 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : ¬p 65 := fun arg => h983 hm arg
  exact h972 hm _s0 v0

private theorem h985 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h217 hm _s0 _s1 v0

private theorem h986 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h218 hm _s0 _s1 v0

private theorem h987 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h219 hm _s0 _s1 v0

private theorem h988 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h220 hm _s0 _s1 v0

private theorem h989 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h223 hm v0 _s0 v1

private theorem h990 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h984 hm arg
  exact h225 hm v0 _s0

private theorem h991 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-15] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h238 hm v0 _s0 v1

private theorem h992 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,26,74,75,76,77] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 72 := fun arg => h990 hm arg
  exact h240 hm v0 v1 _s0 v2 v3 v4 v5

private theorem h993 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h242 hm _s0 v0 v1

private theorem h994 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h243 hm _s0 v0 v1

private theorem h995 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h244 hm _s0 v0 v1

private theorem h996 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h245 hm _s0 v0 v1

private theorem h997 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,6,72,75,76,77] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 72 := fun arg => h990 hm arg
  exact h253 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h998 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,22,72,75,76,77] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 72 := fun arg => h990 hm arg
  exact h254 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h999 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,8,72,74,76,77] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 72 := fun arg => h990 hm arg
  exact h260 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1000 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,20,72,74,76,77] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 72 := fun arg => h990 hm arg
  exact h261 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1001 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,10,72,74,75,77] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 72 := fun arg => h990 hm arg
  exact h267 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1002 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,18,72,74,75,77] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 72 := fun arg => h990 hm arg
  exact h268 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1003 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,16,72,74,75,76] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 72 := fun arg => h990 hm arg
  exact h275 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1004 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-72] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h276 hm _s0 v0 v1

private theorem h1005 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-74] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h278 hm _s0 v0 v1

private theorem h1006 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-75] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h279 hm _s0 v0 v1

private theorem h1007 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-76] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h280 hm _s0 v0 v1

private theorem h1008 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h283 hm v0 _s0 v1

private theorem h1009 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h984 hm arg
  exact h288 hm v0 _s0

private theorem h1010 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-17] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h298 hm v0 _s0 v1

private theorem h1011 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,28,79,81,82,83] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 79 := fun arg => h1009 hm arg
  exact h300 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1012 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h301 hm _s0 v0 v1

private theorem h1013 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h303 hm _s0 v0 v1

private theorem h1014 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h304 hm _s0 v0 v1

private theorem h1015 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h305 hm _s0 v0 v1

private theorem h1016 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,4,78,81,82,83] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 79 := fun arg => h1009 hm arg
  exact h306 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1017 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,26,78,81,82,83] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 79 := fun arg => h1009 hm arg
  exact h307 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1018 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,8,78,79,82,83] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 79 := fun arg => h1009 hm arg
  exact h320 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1019 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,22,78,79,82,83] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 79 := fun arg => h1009 hm arg
  exact h321 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1020 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,10,78,79,81,83] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 79 := fun arg => h1009 hm arg
  exact h327 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1021 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,20,78,79,81,83] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 79 := fun arg => h1009 hm arg
  exact h328 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1022 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,18,78,79,81,82] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 79 := fun arg => h1009 hm arg
  exact h335 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1023 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-78] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h336 hm _s0 v0 v1

private theorem h1024 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-79] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h337 hm _s0 v0 v1

private theorem h1025 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-81] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h339 hm _s0 v0 v1

private theorem h1026 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-82] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h340 hm _s0 v0 v1

private theorem h1027 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h343 hm v0 _s0 v1

private theorem h1028 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h984 hm arg
  exact h351 hm v0 _s0

private theorem h1029 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-19] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h358 hm v0 _s0 v1

private theorem h1030 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,30,85,86,88,89] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 86 := fun arg => h1028 hm arg
  exact h360 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1031 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-85] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h361 hm _s0 v0 v1

private theorem h1032 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-86] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h362 hm _s0 v0 v1

private theorem h1033 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h364 hm _s0 v0 v1

private theorem h1034 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-89] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h365 hm _s0 v0 v1

private theorem h1035 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,4,84,86,88,89] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 86 := fun arg => h1028 hm arg
  exact h366 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1036 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,28,84,86,88,89] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 86 := fun arg => h1028 hm arg
  exact h367 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1037 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,6,84,85,88,89] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 86 := fun arg => h1028 hm arg
  exact h373 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1038 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,26,84,85,88,89] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 86 := fun arg => h1028 hm arg
  exact h374 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1039 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,10,84,85,86,89] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 86 := fun arg => h1028 hm arg
  exact h387 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1040 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,22,84,85,86,89] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 86 := fun arg => h1028 hm arg
  exact h388 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1041 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,20,84,85,86,88] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 86 := fun arg => h1028 hm arg
  exact h395 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1042 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-84] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h396 hm _s0 v0 v1

private theorem h1043 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-85] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h397 hm _s0 v0 v1

private theorem h1044 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-86] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h398 hm _s0 v0 v1

private theorem h1045 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-88] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h400 hm _s0 v0 v1

private theorem h1046 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h403 hm v0 _s0 v1

private theorem h1047 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h984 hm arg
  exact h414 hm v0 _s0

private theorem h1048 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-21] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h418 hm v0 _s0 v1

private theorem h1049 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,32,91,92,93,95] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 93 := fun arg => h1047 hm arg
  exact h420 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1050 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-91] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h421 hm _s0 v0 v1

private theorem h1051 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-92] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h422 hm _s0 v0 v1

private theorem h1052 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-93] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h423 hm _s0 v0 v1

private theorem h1053 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-95] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h425 hm _s0 v0 v1

private theorem h1054 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,4,90,92,93,95] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 93 := fun arg => h1047 hm arg
  exact h426 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1055 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,30,90,92,93,95] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 93 := fun arg => h1047 hm arg
  exact h427 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1056 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,6,90,91,93,95] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 93 := fun arg => h1047 hm arg
  exact h433 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1057 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,28,90,91,93,95] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 93 := fun arg => h1047 hm arg
  exact h434 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1058 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,8,90,91,92,95] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 93 := fun arg => h1047 hm arg
  exact h440 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1059 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,26,90,91,92,95] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 93 := fun arg => h1047 hm arg
  exact h441 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1060 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,22,90,91,92,93] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 93 := fun arg => h1047 hm arg
  exact h455 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1061 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-90] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h456 hm _s0 v0 v1

private theorem h1062 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-91] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h457 hm _s0 v0 v1

private theorem h1063 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-92] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h458 hm _s0 v0 v1

private theorem h1064 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-93] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h459 hm _s0 v0 v1

private theorem h1065 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h463 hm v0 _s0 v1

private theorem h1066 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h984 hm arg
  exact h477 hm v0 _s0

private theorem h1067 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,34,97,98,99,100] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 100 := fun arg => h1066 hm arg
  exact h480 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1068 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-97] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h481 hm _s0 v0 v1

private theorem h1069 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-98] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h482 hm _s0 v0 v1

private theorem h1070 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-99] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h483 hm _s0 v0 v1

private theorem h1071 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-100] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h484 hm _s0 v0 v1

private theorem h1072 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,4,96,98,99,100] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 100 := fun arg => h1066 hm arg
  exact h486 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1073 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,32,96,98,99,100] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 100 := fun arg => h1066 hm arg
  exact h487 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1074 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,6,96,97,99,100] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 100 := fun arg => h1066 hm arg
  exact h493 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1075 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,30,96,97,99,100] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 100 := fun arg => h1066 hm arg
  exact h494 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1076 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,8,96,97,98,100] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 100 := fun arg => h1066 hm arg
  exact h500 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1077 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,28,96,97,98,100] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 100 := fun arg => h1066 hm arg
  exact h501 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1078 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,10,96,97,98,99] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 100 := fun arg => h1066 hm arg
  exact h507 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1079 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,26,96,97,98,99] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 100 := fun arg => h1066 hm arg
  exact h508 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1080 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h523 hm v0 _s0 v1

private theorem h1081 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-25] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h538 hm v0 _s0 v1

private theorem h1082 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-103] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h541 hm _s0 v0 v1

private theorem h1083 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-104] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h542 hm _s0 v0 v1

private theorem h1084 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-105] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h543 hm _s0 v0 v1

private theorem h1085 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-106] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h544 hm _s0 v0 v1

private theorem h1086 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-107] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h545 hm _s0 v0 v1

private theorem h1087 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-102] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h576 hm _s0 v0 v1

private theorem h1088 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-103] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h577 hm _s0 v0 v1

private theorem h1089 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-104] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h578 hm _s0 v0 v1

private theorem h1090 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-105] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h579 hm _s0 v0 v1

private theorem h1091 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-106] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h580 hm _s0 v0 v1

private theorem h1092 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-37] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h583 hm v0 _s0 v1

private theorem h1093 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-27] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h598 hm v0 _s0 v1

private theorem h1094 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-109] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h601 hm _s0 v0 v1

private theorem h1095 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-110] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h602 hm _s0 v0 v1

private theorem h1096 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-111] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h603 hm _s0 v0 v1

private theorem h1097 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-112] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h604 hm _s0 v0 v1

private theorem h1098 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-113] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h605 hm _s0 v0 v1

private theorem h1099 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-108] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h636 hm _s0 v0 v1

private theorem h1100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-109] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h637 hm _s0 v0 v1

private theorem h1101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-110] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h638 hm _s0 v0 v1

private theorem h1102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-111] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h639 hm _s0 v0 v1

private theorem h1103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-112] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h640 hm _s0 v0 v1

private theorem h1104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-39] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h643 hm v0 _s0 v1

private theorem h1105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-29] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h658 hm v0 _s0 v1

private theorem h1106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-115] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h661 hm _s0 v0 v1

private theorem h1107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-116] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h662 hm _s0 v0 v1

private theorem h1108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-117] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h663 hm _s0 v0 v1

private theorem h1109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-118] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h664 hm _s0 v0 v1

private theorem h1110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-119] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h665 hm _s0 v0 v1

private theorem h1111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-114] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h696 hm _s0 v0 v1

private theorem h1112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-115] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h697 hm _s0 v0 v1

private theorem h1113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-116] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h698 hm _s0 v0 v1

private theorem h1114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-117] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h699 hm _s0 v0 v1

private theorem h1115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-118] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h700 hm _s0 v0 v1

private theorem h1116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-41] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h703 hm v0 _s0 v1

private theorem h1117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [125,-31] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h718 hm v0 _s0 v1

private theorem h1118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-121] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h721 hm _s0 v0 v1

private theorem h1119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-122] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h722 hm _s0 v0 v1

private theorem h1120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-123] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h723 hm _s0 v0 v1

private theorem h1121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-124] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h724 hm _s0 v0 v1

private theorem h1122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-125] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h725 hm _s0 v0 v1

private theorem h1123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-120] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h756 hm _s0 v0 v1

private theorem h1124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-121] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h757 hm _s0 v0 v1

private theorem h1125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-122] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h758 hm _s0 v0 v1

private theorem h1126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-123] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h759 hm _s0 v0 v1

private theorem h1127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-124] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h760 hm _s0 v0 v1

private theorem h1128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [126] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  have _s1 : p 42 := Classical.byContradiction (fun arg => h939 hm arg)
  exact h763 hm v0 _s0 _s1

private theorem h1129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [131,-33] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h778 hm v0 _s0 v1

private theorem h1130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h781 hm _s0 _s1 v0

private theorem h1131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h782 hm _s0 _s1 v0

private theorem h1132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h783 hm _s0 _s1 v0

private theorem h1133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h784 hm _s0 _s1 v0

private theorem h1134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h785 hm _s0 _s1 v0

private theorem h1135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : ¬p 130 := fun arg => h1134 hm arg
  exact h1129 hm _s0 v0

private theorem h1136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h1135 hm arg
  exact h19 hm v0 _s0

private theorem h1137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h1135 hm arg
  exact h462 hm v0 _s0

private theorem h1138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h1135 hm arg
  exact h525 hm v0 _s0

private theorem h1139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h1135 hm arg
  exact h588 hm v0 _s0

private theorem h1140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h1135 hm arg
  exact h651 hm v0 _s0

private theorem h1141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h1135 hm arg
  exact h714 hm v0 _s0

private theorem h1142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42] := by
  intro v0 v1
  have _s0 : p 125 := Classical.byContradiction (fun arg => h1128 hm arg)
  exact h788 hm v0 v1 _s0

private theorem h1143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40] := by
  intro v0 v1
  have _s0 : p 125 := Classical.byContradiction (fun arg => h1128 hm arg)
  exact h795 hm v0 v1 _s0

private theorem h1144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38] := by
  intro v0 v1
  have _s0 : p 125 := Classical.byContradiction (fun arg => h1128 hm arg)
  exact h802 hm v0 v1 _s0

private theorem h1145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-36] := by
  intro v0 v1
  have _s0 : p 125 := Classical.byContradiction (fun arg => h1128 hm arg)
  exact h809 hm v0 v1 _s0

private theorem h1146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132,-3] := by
  intro v0 v1
  have _s0 : p 42 := Classical.byContradiction (fun arg => h939 hm arg)
  exact h823 hm v0 v1 _s0

private theorem h1147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [136,-35] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h835 hm v0 _s0 v1

private theorem h1148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-133] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h838 hm v0 _s0 v1

private theorem h1149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-134] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h839 hm v0 _s0 v1

private theorem h1150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-135] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h840 hm v0 _s0 v1

private theorem h1151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-136] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h841 hm v0 _s0 v1

private theorem h1152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-132] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h862 hm _s0 v0 v1

private theorem h1153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-133] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h863 hm _s0 v0 v1

private theorem h1154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-134] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h864 hm _s0 v0 v1

private theorem h1155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-135] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h865 hm _s0 v0 v1

private theorem h1156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [137,-5] := by
  intro v0 v1
  have _s0 : p 42 := Classical.byContradiction (fun arg => h939 hm arg)
  exact h868 hm v0 v1 _s0

private theorem h1157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [140,-37] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h877 hm v0 _s0 v1

private theorem h1158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-138] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h880 hm v0 _s0 v1

private theorem h1159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-139] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h881 hm v0 _s0 v1

private theorem h1160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-140] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h882 hm v0 _s0 v1

private theorem h1161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-137] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h895 hm _s0 v0 v1

private theorem h1162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-138] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h896 hm _s0 v0 v1

private theorem h1163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-139] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h897 hm _s0 v0 v1

private theorem h1164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [141,-7] := by
  intro v0 v1
  have _s0 : p 42 := Classical.byContradiction (fun arg => h939 hm arg)
  exact h900 hm v0 v1 _s0

private theorem h1165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [143,-39] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h906 hm v0 _s0 v1

private theorem h1166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-142] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h909 hm v0 _s0 v1

private theorem h1167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-143] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h910 hm v0 _s0 v1

private theorem h1168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-141] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h917 hm _s0 v0 v1

private theorem h1169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-142] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h918 hm _s0 v0 v1

private theorem h1170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [144,-9] := by
  intro v0 v1
  have _s0 : p 42 := Classical.byContradiction (fun arg => h939 hm arg)
  exact h921 hm v0 v1 _s0

private theorem h1171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [145,-41] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h924 hm v0 _s0 v1

private theorem h1172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-145] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h927 hm v0 _s0 v1

private theorem h1173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-144] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h930 hm _s0 v0 v1

private theorem h1174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [146] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h937 hm arg)
  have _s1 : p 42 := Classical.byContradiction (fun arg => h939 hm arg)
  exact h933 hm v0 _s0 _s1

private theorem h1175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7,-39,8,136,132] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 127 := fun arg => h1131 hm arg
  have _s1 : ¬p 128 := fun arg => h1132 hm arg
  have _s2 : ¬p 4 := fun arg => h769 hm _s0 arg v1
  have _s3 : ¬p 132 := fun arg => h824 hm arg _s2
  have _s4 : ¬p 36 := fun arg => h772 hm _s1 v0 arg
  have _s5 : p 133 := Classical.byContradiction (fun arg => h829 hm arg v0 v1)
  have _s6 : ¬p 134 := fun arg => h831 hm arg _s4
  exact h848 hm _s5 v2 v4 _s3 _s6 v3

private theorem h1176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,-9,-145] := by
  intro v0 v1 v2
  have _s0 : ¬p 126 := fun arg => h1130 hm arg
  have _s1 : ¬p 129 := fun arg => h1133 hm arg
  have _s2 : ¬p 127 := fun arg => h1131 hm arg
  have _s3 : p 40 := Classical.byContradiction (fun arg => h923 hm v2 arg)
  have _s4 : p 141 := Classical.byContradiction (fun arg => h903 hm arg v1 _s3)
  have _s5 : ¬p 7 := fun arg => h1166 hm arg _s4
  have _s6 : ¬p 34 := fun arg => h775 hm _s1 v1 arg
  have _s7 : ¬p 135 := fun arg => h834 hm arg _s6
  have _s8 : ¬p 2 := fun arg => h766 hm _s0 arg _s3
  have _s9 : ¬p 131 := fun arg => h821 hm arg _s8
  have _s10 : ¬p 9 := fun arg => h1172 hm arg v2
  have _s11 : ¬p 4 := fun arg => h769 hm _s2 arg v0
  have _s12 : p 138 := Classical.byContradiction (fun arg => h874 hm arg v1 v0)
  have _s13 : ¬p 132 := fun arg => h824 hm arg _s11
  have _s14 : ¬p 136 := fun arg => h866 hm arg _s11
  have _s15 : ¬p 37 := fun arg => h1163 hm arg _s12
  have _s16 : ¬p 6 := fun arg => h1175 hm arg v0 _s5 _s7 _s9
  have _s17 : ¬p 133 := fun arg => h827 hm arg _s16
  have _s18 : ¬p 137 := fun arg => h869 hm arg _s16
  have _s19 : ¬p 134 := fun arg => h855 hm arg _s15 _s9 _s13 _s17 _s7
  have _s20 : p 139 := Classical.byContradiction (fun arg => h888 hm _s12 _s10 _s14 _s18 arg)
  have _s21 : ¬p 36 := fun arg => h832 hm _s19 v1 arg
  exact h876 hm _s20 _s21

private theorem h1177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9,-145] := by
  intro v0 v1
  have _s0 : ¬p 126 := fun arg => h1130 hm arg
  have _s1 : ¬p 69 := fun arg => h988 hm arg
  have _s2 : ¬p 128 := fun arg => h1132 hm arg
  have _s3 : ¬p 67 := fun arg => h986 hm arg
  have _s4 : p 40 := Classical.byContradiction (fun arg => h923 hm v1 arg)
  have _s5 : ¬p 2 := fun arg => h766 hm _s0 arg _s4
  have _s6 : ¬p 57 := fun arg => h87 hm arg _s5
  have _s7 : ¬p 9 := fun arg => h1172 hm arg v1
  have _s8 : ¬p 14 := fun arg => h175 hm _s1 v0 arg
  have _s9 : p 141 := Classical.byContradiction (fun arg => h903 hm arg v0 _s4)
  have _s10 : ¬p 58 := fun arg => h91 hm arg _s8
  have _s11 : ¬p 7 := fun arg => h1166 hm arg _s9
  have _s12 : ¬p 38 := fun arg => h1176 hm arg v0 v1
  have _s13 : ¬p 138 := fun arg => h873 hm arg _s12
  have _s14 : ¬p 142 := fun arg => h905 hm arg _s12
  have _s15 : p 140 := Classical.byContradiction (fun arg => h911 hm _s9 _s7 arg _s14)
  have _s16 : p 6 := Classical.byContradiction (fun arg => h898 hm _s15 arg)
  have _s17 : p 59 := Classical.byContradiction (fun arg => h955 hm arg _s16)
  have _s18 : ¬p 36 := fun arg => h772 hm _s2 _s16 arg
  have _s19 : p 137 := Classical.byContradiction (fun arg => h871 hm arg _s16 _s4)
  have _s20 : p 56 := Classical.byContradiction (fun arg => h111 hm _s17 _s11 arg _s6 _s10)
  have _s21 : ¬p 139 := fun arg => h876 hm arg _s18
  have _s22 : p 136 := Classical.byContradiction (fun arg => h883 hm _s19 _s11 arg _s13 _s21)
  have _s23 : p 18 := Classical.byContradiction (fun arg => h85 hm _s20 arg)
  have _s24 : p 4 := Classical.byContradiction (fun arg => h866 hm _s22 arg)
  exact h169 hm _s3 _s24 _s23

private theorem h1178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7,140,-145] := by
  intro v0 v1 v2
  have _s0 : ¬p 126 := fun arg => h1130 hm arg
  have _s1 : ¬p 8 := fun arg => h1177 hm arg v2
  have _s2 : ¬p 138 := fun arg => h872 hm arg _s1
  have _s3 : ¬p 48 := fun arg => h39 hm arg _s1
  have _s4 : p 40 := Classical.byContradiction (fun arg => h923 hm v2 arg)
  have _s5 : ¬p 2 := fun arg => h766 hm _s0 arg _s4
  have _s6 : ¬p 45 := fun arg => h30 hm arg _s5
  have _s7 : ¬p 47 := fun arg => h36 hm arg v0
  have _s8 : ¬p 137 := fun arg => h869 hm arg v0
  have _s9 : p 46 := Classical.byContradiction (fun arg => h942 hm _s6 arg _s7 _s3)
  have _s10 : p 4 := Classical.byContradiction (fun arg => h33 hm _s9 arg)
  have _s11 : ¬p 5 := fun arg => h34 hm _s9 arg
  have _s12 : p 136 := Classical.byContradiction (fun arg => h1156 hm arg _s10)
  exact h878 hm _s12 _s11 _s8 _s2 v1

private theorem h1179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7,143,-145] := by
  intro v0 v1 v2
  have _s0 : ¬p 126 := fun arg => h1130 hm arg
  have _s1 : ¬p 68 := fun arg => h987 hm arg
  have _s2 : ¬p 8 := fun arg => h1177 hm arg v2
  have _s3 : ¬p 141 := fun arg => h901 hm arg _s2
  have _s4 : ¬p 48 := fun arg => h39 hm arg _s2
  have _s5 : p 40 := Classical.byContradiction (fun arg => h923 hm v2 arg)
  have _s6 : ¬p 2 := fun arg => h766 hm _s0 arg _s5
  have _s7 : ¬p 54 := fun arg => h66 hm arg _s6
  have _s8 : ¬p 45 := fun arg => h30 hm arg _s6
  have _s9 : ¬p 16 := fun arg => h172 hm _s1 v0 arg
  have _s10 : p 137 := Classical.byContradiction (fun arg => h871 hm arg v0 _s5)
  have _s11 : p 140 := Classical.byContradiction (fun arg => h1164 hm arg v0)
  have _s12 : ¬p 53 := fun arg => h64 hm arg _s9
  have _s13 : ¬p 5 := fun arg => h1158 hm arg _s10
  have _s14 : p 7 := Classical.byContradiction (fun arg => h907 hm _s11 arg _s3 v1)
  have _s15 : ¬p 55 := fun arg => h80 hm arg _s13 _s12 _s7
  have _s16 : ¬p 47 := fun arg => h37 hm arg _s14
  have _s17 : ¬p 4 := fun arg => h949 hm _s15 arg
  have _s18 : p 46 := Classical.byContradiction (fun arg => h942 hm _s8 arg _s16 _s4)
  exact h33 hm _s18 _s17

private theorem h1180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7,-145] := by
  intro v0 v1
  have _s0 : ¬p 126 := fun arg => h1130 hm arg
  have _s1 : ¬p 8 := fun arg => h1177 hm arg v1
  have _s2 : ¬p 143 := fun arg => h919 hm arg _s1
  have _s3 : p 41 := Classical.byContradiction (fun arg => h929 hm v1 arg _s2)
  have _s4 : ¬p 121 := fun arg => h1119 hm _s3 arg
  have _s5 : ¬p 48 := fun arg => h39 hm arg _s1
  have _s6 : p 40 := Classical.byContradiction (fun arg => h923 hm v1 arg)
  have _s7 : ¬p 2 := fun arg => h766 hm _s0 arg _s6
  have _s8 : ¬p 45 := fun arg => h30 hm arg _s7
  have _s9 : ¬p 47 := fun arg => h36 hm arg v0
  have _s10 : p 139 := Classical.byContradiction (fun arg => h1178 hm v0 arg v1)
  have _s11 : p 46 := Classical.byContradiction (fun arg => h942 hm _s8 arg _s9 _s5)
  have _s12 : p 36 := Classical.byContradiction (fun arg => h876 hm _s10 arg)
  have _s13 : p 4 := Classical.byContradiction (fun arg => h33 hm _s11 arg)
  exact h709 hm _s4 _s13 _s12

private theorem h1181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-145] := by
  intro v0
  have _s0 : ¬p 126 := fun arg => h1130 hm arg
  have _s1 : p 40 := Classical.byContradiction (fun arg => h923 hm v0 arg)
  have _s2 : ¬p 2 := fun arg => h766 hm _s0 arg _s1
  have _s3 : ¬p 131 := fun arg => h821 hm arg _s2
  have _s4 : ¬p 8 := fun arg => h1177 hm arg v0
  have _s5 : ¬p 143 := fun arg => h919 hm arg _s4
  have _s6 : p 41 := Classical.byContradiction (fun arg => h929 hm v0 arg _s5)
  have _s7 : ¬p 122 := fun arg => h1120 hm _s6 arg
  have _s8 : p 6 := Classical.byContradiction (fun arg => h1180 hm arg v0)
  have _s9 : ¬p 34 := fun arg => h712 hm _s7 _s8 arg
  have _s10 : p 142 := Classical.byContradiction (fun arg => h1179 hm _s8 arg v0)
  have _s11 : ¬p 135 := fun arg => h834 hm arg _s9
  have _s12 : p 38 := Classical.byContradiction (fun arg => h905 hm _s10 arg)
  have _s13 : ¬p 7 := fun arg => h1167 hm arg _s10
  exact h1175 hm _s8 _s12 _s13 _s11 _s3

private theorem h1182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : ¬p 144 := fun arg => h1181 hm arg
  exact h1171 hm _s0 v0

private theorem h1183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h1182 hm arg
  exact h23 hm v0 _s0

private theorem h1184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h1182 hm arg
  exact h702 hm v0 _s0

private theorem h1185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h1182 hm arg
  exact h825 hm v0 _s0

private theorem h1186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-138] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h1182 hm arg
  exact h870 hm v0 _s0

private theorem h1187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-142] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h1182 hm arg
  exact h902 hm v0 _s0

private theorem h1188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,56,54] := by
  intro v0 v1 v2
  have _s0 : p 2 := Classical.byContradiction (fun arg => h30 hm v0 arg)
  have _s1 : ¬p 3 := fun arg => h31 hm v0 arg
  have _s2 : p 52 := Classical.byContradiction (fun arg => h945 hm arg _s0)
  have _s3 : ¬p 54 := fun arg => h76 hm arg _s1 v2 v1
  have _s4 : p 51 := Classical.byContradiction (fun arg => h60 hm _s2 _s1 arg)
  have _s5 : ¬p 14 := fun arg => h68 hm _s3 _s0 arg
  exact h52 hm _s4 _s5

private theorem h1189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8,5,-7] := by
  intro v0 v1 v2
  have _s0 : ¬p 128 := fun arg => h1132 hm arg
  have _s1 : ¬p 137 := fun arg => h1186 hm arg
  have _s2 : ¬p 68 := fun arg => h987 hm arg
  have _s3 : ¬p 141 := fun arg => h1187 hm arg
  have _s4 : ¬p 95 := fun arg => h1137 hm arg
  have _s5 : ¬p 109 := fun arg => h1139 hm arg
  have _s6 : ¬p 123 := fun arg => h1141 hm arg
  have _s7 : ¬p 119 := fun arg => h1184 hm arg
  have _s8 : ¬p 55 := fun arg => h69 hm arg v1
  have _s9 : ¬p 16 := fun arg => h172 hm _s2 v2 arg
  have _s10 : ¬p 53 := fun arg => h64 hm arg _s9
  have _s11 : ¬p 45 := fun arg => h1188 hm arg _s8 _s10
  have _s12 : ¬p 136 := fun arg => h866 hm arg v1
  have _s13 : p 140 := Classical.byContradiction (fun arg => h1164 hm arg v2)
  have _s14 : ¬p 39 := fun arg => h1168 hm arg _s13
  have _s15 : ¬p 36 := fun arg => h772 hm _s0 v2 arg
  have _s16 : ¬p 139 := fun arg => h876 hm arg _s15
  have _s17 : ¬p 138 := fun arg => h889 hm arg _s14 _s12 _s1 _s16
  have _s18 : ¬p 97 := fun arg => h467 hm arg v1
  have _s19 : ¬p 121 := fun arg => h708 hm arg _s15
  have _s20 : ¬p 107 := fun arg => h582 hm arg _s15
  have _s21 : p 142 := Classical.byContradiction (fun arg => h907 hm _s13 v0 _s3 arg)
  have _s22 : p 38 := Classical.byContradiction (fun arg => h905 hm _s21 arg)
  have _s23 : ¬p 8 := fun arg => h874 hm _s17 arg _s22
  have _s24 : p 133 := Classical.byContradiction (fun arg => h829 hm arg v2 _s22)
  have _s25 : ¬p 99 := fun arg => h473 hm arg _s23
  have _s26 : ¬p 111 := fun arg => h593 hm arg _s23
  have _s27 : ¬p 3 := fun arg => h1149 hm arg _s24
  have _s28 : ¬p 2 := fun arg => h32 hm _s11 arg _s27
  have _s29 : ¬p 96 := fun arg => h464 hm arg _s28
  have _s30 : ¬p 108 := fun arg => h584 hm arg _s28
  have _s31 : ¬p 120 := fun arg => h704 hm arg _s28
  have _s32 : ¬p 131 := fun arg => h821 hm arg _s28
  have _s33 : ¬p 98 := fun arg => h1076 hm arg v0 _s4 _s29 _s18 _s25
  have _s34 : p 135 := Classical.byContradiction (fun arg => h1175 hm v2 _s22 v0 arg _s32)
  have _s35 : ¬p 26 := fun arg => h472 hm _s33 v2 arg
  have _s36 : p 34 := Classical.byContradiction (fun arg => h834 hm _s34 arg)
  have _s37 : ¬p 112 := fun arg => h597 hm arg _s35
  have _s38 : p 122 := Classical.byContradiction (fun arg => h712 hm arg v2 _s36)
  have _s39 : ¬p 110 := fun arg => h620 hm arg v0 _s20 _s30 _s5 _s26 _s37
  have _s40 : p 124 := Classical.byContradiction (fun arg => h740 hm _s38 v0 _s7 _s31 _s19 _s6 arg)
  have _s41 : ¬p 30 := fun arg => h592 hm _s39 v2 arg
  exact h717 hm _s40 _s41

private theorem h1190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : ¬p 144 := fun arg => h1181 hm arg
  have _s1 : p 8 := Classical.byContradiction (fun arg => h39 hm v0 arg)
  have _s2 : ¬p 9 := fun arg => h40 hm v0 arg
  have _s3 : p 143 := Classical.byContradiction (fun arg => h1170 hm arg _s1)
  exact h925 hm _s3 _s2 _s0

private theorem h1191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5,-7] := by
  intro v0 v1
  have _s0 : ¬p 68 := fun arg => h987 hm arg
  have _s1 : ¬p 48 := fun arg => h1190 hm arg
  have _s2 : ¬p 16 := fun arg => h172 hm _s0 v1 arg
  have _s3 : ¬p 53 := fun arg => h64 hm arg _s2
  have _s4 : ¬p 46 := fun arg => h33 hm arg v0
  have _s5 : ¬p 55 := fun arg => h69 hm arg v0
  have _s6 : p 7 := Classical.byContradiction (fun arg => h1189 hm arg v0 v1)
  have _s7 : ¬p 45 := fun arg => h1188 hm arg _s5 _s3
  have _s8 : ¬p 47 := fun arg => h37 hm arg _s6
  exact h942 hm _s7 _s4 _s8 _s1

private theorem h1192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7] := by
  intro v0
  have _s0 : ¬p 128 := fun arg => h1132 hm arg
  have _s1 : ¬p 127 := fun arg => h1131 hm arg
  have _s2 : ¬p 137 := fun arg => h1186 hm arg
  have _s3 : ¬p 141 := fun arg => h1187 hm arg
  have _s4 : ¬p 48 := fun arg => h1190 hm arg
  have _s5 : ¬p 36 := fun arg => h772 hm _s0 v0 arg
  have _s6 : p 140 := Classical.byContradiction (fun arg => h1164 hm arg v0)
  have _s7 : ¬p 139 := fun arg => h876 hm arg _s5
  have _s8 : p 4 := Classical.byContradiction (fun arg => h1191 hm arg v0)
  have _s9 : ¬p 38 := fun arg => h769 hm _s1 _s8 arg
  have _s10 : p 136 := Classical.byContradiction (fun arg => h1156 hm arg _s8)
  have _s11 : ¬p 138 := fun arg => h873 hm arg _s9
  have _s12 : ¬p 142 := fun arg => h905 hm arg _s9
  have _s13 : p 5 := Classical.byContradiction (fun arg => h878 hm _s10 arg _s2 _s11 _s7)
  have _s14 : p 7 := Classical.byContradiction (fun arg => h907 hm _s6 arg _s3 _s12)
  have _s15 : ¬p 46 := fun arg => h34 hm arg _s13
  have _s16 : ¬p 47 := fun arg => h37 hm arg _s14
  have _s17 : ¬p 58 := fun arg => h961 hm _s14 arg
  have _s18 : p 45 := Classical.byContradiction (fun arg => h942 hm arg _s15 _s16 _s4)
  have _s19 : ¬p 14 := fun arg => h92 hm _s17 _s8 arg
  have _s20 : p 2 := Classical.byContradiction (fun arg => h30 hm _s18 arg)
  have _s21 : ¬p 3 := fun arg => h31 hm _s18 arg
  have _s22 : ¬p 51 := fun arg => h52 hm arg _s19
  have _s23 : p 52 := Classical.byContradiction (fun arg => h945 hm arg _s20)
  exact h60 hm _s23 _s21 _s22

private theorem h1193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1192 hm arg
  exact h4 hm v0 _s0

private theorem h1194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1192 hm arg
  exact h36 hm v0 _s0

private theorem h1195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1192 hm arg
  exact h93 hm v0 _s0

private theorem h1196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1192 hm arg
  exact h125 hm v0 _s0

private theorem h1197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1192 hm arg
  exact h230 hm v0 _s0

private theorem h1198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1192 hm arg
  exact h290 hm v0 _s0

private theorem h1199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1192 hm arg
  exact h410 hm v0 _s0

private theorem h1200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1192 hm arg
  exact h470 hm v0 _s0

private theorem h1201 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1192 hm arg
  exact h530 hm v0 _s0

private theorem h1202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1192 hm arg
  exact h590 hm v0 _s0

private theorem h1203 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1192 hm arg
  exact h710 hm v0 _s0

private theorem h1204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1192 hm arg
  exact h827 hm v0 _s0

private theorem h1205 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-141] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1192 hm arg
  exact h898 hm v0 _s0

private theorem h1206 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-5] := by
  intro v0 v1
  have _s0 : ¬p 67 := fun arg => h986 hm arg
  have _s1 : ¬p 66 := fun arg => h985 hm arg
  have _s2 : ¬p 69 := fun arg => h988 hm arg
  have _s3 : ¬p 59 := fun arg => h1195 hm arg
  have _s4 : ¬p 63 := fun arg => h1196 hm arg
  have _s5 : ¬p 18 := fun arg => h169 hm _s0 v1 arg
  have _s6 : ¬p 61 := fun arg => h120 hm arg _s5
  have _s7 : ¬p 56 := fun arg => h85 hm arg _s5
  have _s8 : p 55 := Classical.byContradiction (fun arg => h949 hm arg v1)
  have _s9 : ¬p 17 := fun arg => h951 hm arg _s8
  have _s10 : p 2 := Classical.byContradiction (fun arg => h30 hm v0 arg)
  have _s11 : ¬p 3 := fun arg => h31 hm v0 arg
  have _s12 : p 52 := Classical.byContradiction (fun arg => h945 hm arg _s10)
  have _s13 : ¬p 20 := fun arg => h166 hm _s1 _s10 arg
  have _s14 : ¬p 15 := fun arg => h946 hm arg _s12
  have _s15 : p 51 := Classical.byContradiction (fun arg => h60 hm _s12 _s11 arg)
  have _s16 : ¬p 60 := fun arg => h117 hm arg _s13
  have _s17 : p 14 := Classical.byContradiction (fun arg => h52 hm _s15 arg)
  have _s18 : ¬p 8 := fun arg => h175 hm _s2 arg _s17
  have _s19 : p 58 := Classical.byContradiction (fun arg => h92 hm arg v1 _s17)
  have _s20 : ¬p 64 := fun arg => h128 hm arg _s18
  have _s21 : p 57 := Classical.byContradiction (fun arg => h107 hm _s19 _s14 _s7 arg _s3)
  have _s22 : ¬p 62 := fun arg => h144 hm arg _s9 _s16 _s6 _s4 _s20
  have _s23 : p 16 := Classical.byContradiction (fun arg => h88 hm _s21 arg)
  exact h124 hm _s22 v1 _s23

private theorem h1207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-3,-5] := by
  intro v0 v1
  have _s0 : ¬p 67 := fun arg => h986 hm arg
  have _s1 : ¬p 48 := fun arg => h1190 hm arg
  have _s2 : ¬p 47 := fun arg => h1194 hm arg
  have _s3 : ¬p 59 := fun arg => h1195 hm arg
  have _s4 : ¬p 45 := fun arg => h1206 hm arg v1
  have _s5 : p 46 := Classical.byContradiction (fun arg => h942 hm _s4 arg _s2 _s1)
  have _s6 : ¬p 5 := fun arg => h34 hm _s5 arg
  have _s7 : ¬p 18 := fun arg => h169 hm _s0 v1 arg
  have _s8 : ¬p 56 := fun arg => h85 hm arg _s7
  have _s9 : p 55 := Classical.byContradiction (fun arg => h949 hm arg v1)
  have _s10 : ¬p 17 := fun arg => h951 hm arg _s9
  have _s11 : p 3 := Classical.byContradiction (fun arg => h32 hm _s4 v0 arg)
  have _s12 : ¬p 51 := fun arg => h947 hm _s11 arg
  have _s13 : ¬p 14 := fun arg => h944 hm _s12 arg
  have _s14 : ¬p 54 := fun arg => h67 hm arg _s13
  have _s15 : ¬p 58 := fun arg => h91 hm arg _s13
  have _s16 : p 53 := Classical.byContradiction (fun arg => h80 hm _s9 _s6 arg _s14)
  have _s17 : ¬p 57 := fun arg => h102 hm arg _s10 _s8 _s15 _s3
  have _s18 : p 16 := Classical.byContradiction (fun arg => h64 hm _s16 arg)
  exact h89 hm _s17 v0 _s18

private theorem h1208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : ¬p 67 := fun arg => h986 hm arg
  have _s1 : ¬p 47 := fun arg => h1194 hm arg
  have _s2 : ¬p 59 := fun arg => h1195 hm arg
  have _s3 : ¬p 48 := fun arg => h1190 hm arg
  have _s4 : ¬p 63 := fun arg => h1196 hm arg
  have _s5 : ¬p 98 := fun arg => h1200 hm arg
  have _s6 : ¬p 95 := fun arg => h1137 hm arg
  have _s7 : ¬p 74 := fun arg => h1197 hm arg
  have _s8 : p 55 := Classical.byContradiction (fun arg => h949 hm arg v0)
  have _s9 : ¬p 18 := fun arg => h169 hm _s0 v0 arg
  have _s10 : ¬p 17 := fun arg => h951 hm arg _s8
  have _s11 : ¬p 56 := fun arg => h85 hm arg _s9
  have _s12 : ¬p 61 := fun arg => h120 hm arg _s9
  have _s13 : ¬p 88 := fun arg => h357 hm arg _s9
  have _s14 : ¬p 45 := fun arg => h1206 hm arg v0
  have _s15 : p 46 := Classical.byContradiction (fun arg => h942 hm _s14 arg _s1 _s3)
  have _s16 : ¬p 5 := fun arg => h34 hm _s15 arg
  have _s17 : ¬p 2 := fun arg => h1207 hm arg v0
  have _s18 : ¬p 54 := fun arg => h66 hm arg _s17
  have _s19 : ¬p 57 := fun arg => h87 hm arg _s17
  have _s20 : ¬p 84 := fun arg => h344 hm arg _s17
  have _s21 : ¬p 96 := fun arg => h464 hm arg _s17
  have _s22 : p 53 := Classical.byContradiction (fun arg => h80 hm _s8 _s16 arg _s18)
  have _s23 : ¬p 58 := fun arg => h106 hm arg _s16 _s11 _s19 _s2
  have _s24 : p 16 := Classical.byContradiction (fun arg => h64 hm _s22 arg)
  have _s25 : ¬p 14 := fun arg => h92 hm _s23 v0 arg
  have _s26 : p 62 := Classical.byContradiction (fun arg => h124 hm arg v0 _s24)
  have _s27 : ¬p 76 := fun arg => h237 hm arg _s25
  have _s28 : ¬p 9 := fun arg => h970 hm arg _s26
  have _s29 : ¬p 8 := fun arg => h41 hm _s3 arg _s28
  have _s30 : ¬p 64 := fun arg => h128 hm arg _s29
  have _s31 : ¬p 75 := fun arg => h233 hm arg _s29
  have _s32 : ¬p 87 := fun arg => h353 hm arg _s29
  have _s33 : ¬p 99 := fun arg => h473 hm arg _s29
  have _s34 : p 60 := Classical.byContradiction (fun arg => h144 hm _s26 _s10 arg _s12 _s4 _s30)
  have _s35 : ¬p 97 := fun arg => h1074 hm arg _s16 _s6 _s21 _s5 _s33
  have _s36 : p 20 := Classical.byContradiction (fun arg => h117 hm _s34 arg)
  have _s37 : ¬p 28 := fun arg => h469 hm _s35 v0 arg
  have _s38 : p 73 := Classical.byContradiction (fun arg => h229 hm arg v0 _s36)
  have _s39 : ¬p 83 := fun arg => h342 hm arg _s37
  have _s40 : p 71 := Classical.byContradiction (fun arg => h997 hm _s38 _s16 arg _s7 _s31 _s27)
  have _s41 : ¬p 85 := fun arg => h1037 hm arg _s16 _s39 _s20 _s32 _s13
  have _s42 : p 24 := Classical.byContradiction (fun arg => h222 hm _s40 arg)
  exact h349 hm _s41 v0 _s42

private theorem h1209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1208 hm arg
  exact h3 hm v0 _s0

private theorem h1210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1208 hm arg
  exact h33 hm v0 _s0

private theorem h1211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1208 hm arg
  exact h69 hm v0 _s0

private theorem h1212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1208 hm arg
  exact h90 hm v0 _s0

private theorem h1213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1208 hm arg
  exact h122 hm v0 _s0

private theorem h1214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1208 hm arg
  exact h227 hm v0 _s0

private theorem h1215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1208 hm arg
  exact h347 hm v0 _s0

private theorem h1216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1208 hm arg
  exact h407 hm v0 _s0

private theorem h1217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1208 hm arg
  exact h467 hm v0 _s0

private theorem h1218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1208 hm arg
  exact h527 hm v0 _s0

private theorem h1219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1208 hm arg
  exact h647 hm v0 _s0

private theorem h1220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1208 hm arg
  exact h707 hm v0 _s0

private theorem h1221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1208 hm arg
  exact h866 hm v0 _s0

private theorem h1222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := by
  intro v0
  have _s0 : ¬p 46 := fun arg => h1210 hm arg
  have _s1 : ¬p 47 := fun arg => h1194 hm arg
  have _s2 : ¬p 48 := fun arg => h1190 hm arg
  exact h942 hm v0 _s0 _s1 _s2

private theorem h1223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 45 := Classical.byContradiction (fun arg => h1222 hm arg)
  exact h30 hm _s0 v0

private theorem h1224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 45 := Classical.byContradiction (fun arg => h1222 hm arg)
  exact h31 hm _s0 v0

private theorem h1225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54] := by
  intro v0
  have _s0 : p 45 := Classical.byContradiction (fun arg => h1222 hm arg)
  have _s1 : ¬p 55 := fun arg => h1211 hm arg
  exact h1188 hm _s0 _s1 v0

private theorem h1226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1223 hm arg)
  exact h945 hm v0 _s0

private theorem h1227 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1223 hm arg)
  have _s1 : ¬p 66 := fun arg => h985 hm arg
  exact h166 hm _s1 _s0 v0

private theorem h1228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1223 hm arg)
  exact h1146 hm v0 _s0

private theorem h1229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17] := by
  intro v0
  have _s0 : p 53 := Classical.byContradiction (fun arg => h1225 hm arg)
  exact h64 hm _s0 v0

private theorem h1230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 52 := Classical.byContradiction (fun arg => h1226 hm arg)
  exact h946 hm v0 _s0

private theorem h1231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52] := by
  intro v0
  have _s0 : p 52 := Classical.byContradiction (fun arg => h1226 hm arg)
  have _s1 : ¬p 3 := fun arg => h1224 hm arg
  exact h60 hm _s0 _s1 v0

private theorem h1232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1227 hm arg
  exact h13 hm v0 _s0

private theorem h1233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1227 hm arg
  exact h117 hm v0 _s0

private theorem h1234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1227 hm arg
  exact h354 hm v0 _s0

private theorem h1235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1227 hm arg
  exact h417 hm v0 _s0

private theorem h1236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : p 131 := Classical.byContradiction (fun arg => h1228 hm arg)
  exact h1152 hm v0 _s0

private theorem h1237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83] := by
  intro v0
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1229 hm arg)
  exact h1010 hm v0 _s0

private theorem h1238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58] := by
  intro v0
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1229 hm arg)
  have _s1 : p 2 := Classical.byContradiction (fun arg => h1223 hm arg)
  exact h89 hm v0 _s1 _s0

private theorem h1239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 51 := Classical.byContradiction (fun arg => h1231 hm arg)
  exact h52 hm _s0 v0

private theorem h1240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 82 := Classical.byContradiction (fun arg => h1237 hm arg)
  exact h1015 hm v0 _s0

private theorem h1241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 57 := Classical.byContradiction (fun arg => h1238 hm arg)
  exact h956 hm v0 _s0

private theorem h1242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57] := by
  intro v0
  have _s0 : p 57 := Classical.byContradiction (fun arg => h1238 hm arg)
  have _s1 : ¬p 3 := fun arg => h1224 hm arg
  have _s2 : ¬p 58 := fun arg => h1212 hm arg
  have _s3 : ¬p 59 := fun arg => h1195 hm arg
  exact h101 hm _s0 _s1 v0 _s2 _s3

private theorem h1243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1239 hm arg)
  have _s1 : ¬p 69 := fun arg => h988 hm arg
  exact h175 hm _s1 v0 _s0

private theorem h1244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1239 hm arg)
  exact h991 hm v0 _s0

private theorem h1245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1239 hm arg)
  have _s1 : p 2 := Classical.byContradiction (fun arg => h1223 hm arg)
  exact h68 hm v0 _s1 _s0

private theorem h1246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19] := by
  intro v0
  have _s0 : p 56 := Classical.byContradiction (fun arg => h1242 hm arg)
  exact h85 hm _s0 v0

private theorem h1247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1243 hm arg
  exact h5 hm v0 _s0

private theorem h1248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1243 hm arg
  exact h128 hm v0 _s0

private theorem h1249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1243 hm arg
  exact h233 hm v0 _s0

private theorem h1250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1243 hm arg
  exact h293 hm v0 _s0

private theorem h1251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1243 hm arg
  exact h473 hm v0 _s0

private theorem h1252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1243 hm arg
  exact h533 hm v0 _s0

private theorem h1253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1243 hm arg
  exact h593 hm v0 _s0

private theorem h1254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1243 hm arg
  exact h653 hm v0 _s0

private theorem h1255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1243 hm arg
  exact h830 hm v0 _s0

private theorem h1256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-139] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1243 hm arg
  exact h872 hm v0 _s0

private theorem h1257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-144] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1243 hm arg
  exact h919 hm v0 _s0

private theorem h1258 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : p 76 := Classical.byContradiction (fun arg => h1244 hm arg)
  exact h996 hm v0 _s0

private theorem h1259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72] := by
  intro v0
  have _s0 : p 76 := Classical.byContradiction (fun arg => h1244 hm arg)
  have _s1 : ¬p 15 := fun arg => h1230 hm arg
  have _s2 : ¬p 73 := fun arg => h1214 hm arg
  have _s3 : ¬p 74 := fun arg => h1197 hm arg
  have _s4 : ¬p 75 := fun arg => h1249 hm arg
  exact h1003 hm _s0 _s1 v0 _s2 _s3 _s4

private theorem h1260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : p 54 := Classical.byContradiction (fun arg => h1245 hm arg)
  exact h950 hm v0 _s0

private theorem h1261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89] := by
  intro v0
  have _s0 : p 18 := Classical.byContradiction (fun arg => h1246 hm arg)
  exact h1029 hm v0 _s0

private theorem h1262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62] := by
  intro v0
  have _s0 : p 18 := Classical.byContradiction (fun arg => h1246 hm arg)
  have _s1 : p 2 := Classical.byContradiction (fun arg => h1223 hm arg)
  exact h121 hm v0 _s1 _s0

private theorem h1263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 61 := Classical.byContradiction (fun arg => h1262 hm arg)
  have _s1 : ¬p 64 := fun arg => h1248 hm arg
  have _s2 : ¬p 3 := fun arg => h1224 hm arg
  have _s3 : ¬p 62 := fun arg => h1213 hm arg
  have _s4 : ¬p 63 := fun arg => h1196 hm arg
  have _s5 : ¬p 60 := fun arg => h1233 hm arg
  exact h137 hm _s0 _s2 _s5 _s3 _s4 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h1263 hm)

theorem decoded : (numeric data).relabel (decode 5 15) = specification 5 15 [] := by rfl

theorem covered : (specification 5 15 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 5 15) unsat

#print axioms covered

end Green28R06.Pair05x15

