import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair06x13

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [-8,7],
   [-10,9],
   [-12,11],
   [-14,13],
   [2],
   [14],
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
   [16]]

private def chunk1 : List (List Int) :=
  [[42],
   [-43,1],
   [-43,-2],
   [43,-1,2],
   [-44,3],
   [-44,-4],
   [44,-3,4],
   [-45,5],
   [-45,-6],
   [45,-5,6],
   [-46,7],
   [-46,-8],
   [46,-7,8],
   [-47,9],
   [-47,-10],
   [47,-9,10],
   [-48,11],
   [-48,-12],
   [48,-11,12],
   [-49,13],
   [-49,-14],
   [49,-13,14],
   [43,44,45,46,47,48,49],
   [-50,1]]

private def chunk2 : List (List Int) :=
  [[-50,15],
   [50,-1,-15],
   [-50,2],
   [-50,16],
   [-51,1],
   [-51,17],
   [51,-1,-17],
   [-52,3],
   [-52,15],
   [52,-3,-15],
   [-51,2,52],
   [-51,18,52],
   [-2,-18,-52],
   [-52,4,51],
   [-52,16,51],
   [-4,-16,-51],
   [-53,1],
   [-53,19],
   [53,-1,-19],
   [-54,3],
   [-54,17],
   [54,-3,-17],
   [-55,5],
   [-55,15]]

private def chunk3 : List (List Int) :=
  [[55,-5,-15],
   [-53,2,54,55],
   [-53,20,54,55],
   [-2,-20,-54],
   [-2,-20,-55],
   [-54,4,53,55],
   [-54,18,53,55],
   [-4,-18,-53],
   [-4,-18,-55],
   [-55,6,53,54],
   [-55,16,53,54],
   [-6,-16,-53],
   [-6,-16,-54],
   [-56,1],
   [-56,21],
   [56,-1,-21],
   [-57,3],
   [-57,19],
   [57,-3,-19],
   [-58,5],
   [-58,17],
   [58,-5,-17],
   [-59,7],
   [-59,15]]

private def chunk4 : List (List Int) :=
  [[59,-7,-15],
   [-56,2,57,58,59],
   [-56,22,57,58,59],
   [-2,-22,-57],
   [-2,-22,-58],
   [-2,-22,-59],
   [-57,4,56,58,59],
   [-57,20,56,58,59],
   [-4,-20,-56],
   [-4,-20,-58],
   [-4,-20,-59],
   [-58,6,56,57,59],
   [-58,18,56,57,59],
   [-6,-18,-56],
   [-6,-18,-57],
   [-6,-18,-59],
   [-59,8,56,57,58],
   [-59,16,56,57,58],
   [-8,-16,-56],
   [-8,-16,-57],
   [-8,-16,-58],
   [-60,1],
   [-60,23],
   [60,-1,-23]]

private def chunk5 : List (List Int) :=
  [[-61,3],
   [-61,21],
   [61,-3,-21],
   [-62,5],
   [-62,19],
   [62,-5,-19],
   [-63,7],
   [-63,17],
   [63,-7,-17],
   [-64,9],
   [-64,15],
   [64,-9,-15],
   [-60,2,61,62,63,64],
   [-60,24,61,62,63,64],
   [-2,-24,-61],
   [-2,-24,-62],
   [-2,-24,-63],
   [-2,-24,-64],
   [-61,4,60,62,63,64],
   [-61,22,60,62,63,64],
   [-4,-22,-60],
   [-4,-22,-62],
   [-4,-22,-63],
   [-4,-22,-64]]

private def chunk6 : List (List Int) :=
  [[-62,6,60,61,63,64],
   [-62,20,60,61,63,64],
   [-6,-20,-60],
   [-6,-20,-61],
   [-6,-20,-63],
   [-6,-20,-64],
   [-63,8,60,61,62,64],
   [-63,18,60,61,62,64],
   [-8,-18,-60],
   [-8,-18,-61],
   [-8,-18,-62],
   [-8,-18,-64],
   [-64,10,60,61,62,63],
   [-64,16,60,61,62,63],
   [-10,-16,-60],
   [-10,-16,-61],
   [-10,-16,-62],
   [-10,-16,-63],
   [-65,1],
   [-65,25],
   [65,-1,-25],
   [-66,3],
   [-66,23],
   [66,-3,-23]]

private def chunk7 : List (List Int) :=
  [[-67,5],
   [-67,21],
   [67,-5,-21],
   [-68,7],
   [-68,19],
   [68,-7,-19],
   [-69,9],
   [-69,17],
   [69,-9,-17],
   [-70,11],
   [-70,15],
   [70,-11,-15],
   [-65,2,66,67,68,69,70],
   [-65,26,66,67,68,69,70],
   [-2,-26,-66],
   [-2,-26,-67],
   [-2,-26,-68],
   [-2,-26,-69],
   [-2,-26,-70],
   [-66,4,65,67,68,69,70],
   [-66,24,65,67,68,69,70],
   [-4,-24,-65],
   [-4,-24,-67],
   [-4,-24,-68]]

private def chunk8 : List (List Int) :=
  [[-4,-24,-69],
   [-4,-24,-70],
   [-67,6,65,66,68,69,70],
   [-67,22,65,66,68,69,70],
   [-6,-22,-65],
   [-6,-22,-66],
   [-6,-22,-68],
   [-6,-22,-69],
   [-6,-22,-70],
   [-68,8,65,66,67,69,70],
   [-68,20,65,66,67,69,70],
   [-8,-20,-65],
   [-8,-20,-66],
   [-8,-20,-67],
   [-8,-20,-69],
   [-8,-20,-70],
   [-69,10,65,66,67,68,70],
   [-69,18,65,66,67,68,70],
   [-10,-18,-65],
   [-10,-18,-66],
   [-10,-18,-67],
   [-10,-18,-68],
   [-10,-18,-70],
   [-70,12,65,66,67,68,69]]

private def chunk9 : List (List Int) :=
  [[-70,16,65,66,67,68,69],
   [-12,-16,-65],
   [-12,-16,-66],
   [-12,-16,-67],
   [-12,-16,-68],
   [-12,-16,-69],
   [-71,1],
   [-71,27],
   [71,-1,-27],
   [-72,3],
   [-72,25],
   [72,-3,-25],
   [-73,5],
   [-73,23],
   [73,-5,-23],
   [-74,7],
   [-74,21],
   [74,-7,-21],
   [-75,9],
   [-75,19],
   [75,-9,-19],
   [-76,11],
   [-76,17],
   [76,-11,-17]]

private def chunk10 : List (List Int) :=
  [[-77,13],
   [-77,15],
   [77,-13,-15],
   [-71,2,72,73,74,75,76,77],
   [-71,28,72,73,74,75,76,77],
   [-2,-28,-72],
   [-2,-28,-73],
   [-2,-28,-74],
   [-2,-28,-75],
   [-2,-28,-76],
   [-2,-28,-77],
   [-72,4,71,73,74,75,76,77],
   [-72,26,71,73,74,75,76,77],
   [-4,-26,-71],
   [-4,-26,-73],
   [-4,-26,-74],
   [-4,-26,-75],
   [-4,-26,-76],
   [-4,-26,-77],
   [-73,6,71,72,74,75,76,77],
   [-73,24,71,72,74,75,76,77],
   [-6,-24,-71],
   [-6,-24,-72],
   [-6,-24,-74]]

private def chunk11 : List (List Int) :=
  [[-6,-24,-75],
   [-6,-24,-76],
   [-6,-24,-77],
   [-74,8,71,72,73,75,76,77],
   [-74,22,71,72,73,75,76,77],
   [-8,-22,-71],
   [-8,-22,-72],
   [-8,-22,-73],
   [-8,-22,-75],
   [-8,-22,-76],
   [-8,-22,-77],
   [-75,10,71,72,73,74,76,77],
   [-75,20,71,72,73,74,76,77],
   [-10,-20,-71],
   [-10,-20,-72],
   [-10,-20,-73],
   [-10,-20,-74],
   [-10,-20,-76],
   [-10,-20,-77],
   [-76,12,71,72,73,74,75,77],
   [-76,18,71,72,73,74,75,77],
   [-12,-18,-71],
   [-12,-18,-72],
   [-12,-18,-73]]

private def chunk12 : List (List Int) :=
  [[-12,-18,-74],
   [-12,-18,-75],
   [-12,-18,-77],
   [-77,14,71,72,73,74,75,76],
   [-77,16,71,72,73,74,75,76],
   [-14,-16,-71],
   [-14,-16,-72],
   [-14,-16,-73],
   [-14,-16,-74],
   [-14,-16,-75],
   [-14,-16,-76],
   [-78,1],
   [-78,29],
   [78,-1,-29],
   [-79,3],
   [-79,27],
   [79,-3,-27],
   [-80,5],
   [-80,25],
   [80,-5,-25],
   [-81,7],
   [-81,23],
   [81,-7,-23],
   [-82,9]]

private def chunk13 : List (List Int) :=
  [[-82,21],
   [82,-9,-21],
   [-83,11],
   [-83,19],
   [83,-11,-19],
   [-84,13],
   [-84,17],
   [84,-13,-17],
   [-78,2,79,80,81,82,83,84],
   [-78,30,79,80,81,82,83,84],
   [-2,-30,-79],
   [-2,-30,-80],
   [-2,-30,-81],
   [-2,-30,-82],
   [-2,-30,-83],
   [-2,-30,-84],
   [-79,4,78,80,81,82,83,84],
   [-79,28,78,80,81,82,83,84],
   [-4,-28,-78],
   [-4,-28,-80],
   [-4,-28,-81],
   [-4,-28,-82],
   [-4,-28,-83],
   [-4,-28,-84]]

private def chunk14 : List (List Int) :=
  [[-80,6,78,79,81,82,83,84],
   [-80,26,78,79,81,82,83,84],
   [-6,-26,-78],
   [-6,-26,-79],
   [-6,-26,-81],
   [-6,-26,-82],
   [-6,-26,-83],
   [-6,-26,-84],
   [-81,8,78,79,80,82,83,84],
   [-81,24,78,79,80,82,83,84],
   [-8,-24,-78],
   [-8,-24,-79],
   [-8,-24,-80],
   [-8,-24,-82],
   [-8,-24,-83],
   [-8,-24,-84],
   [-82,10,78,79,80,81,83,84],
   [-82,22,78,79,80,81,83,84],
   [-10,-22,-78],
   [-10,-22,-79],
   [-10,-22,-80],
   [-10,-22,-81],
   [-10,-22,-83],
   [-10,-22,-84]]

private def chunk15 : List (List Int) :=
  [[-83,12,78,79,80,81,82,84],
   [-83,20,78,79,80,81,82,84],
   [-12,-20,-78],
   [-12,-20,-79],
   [-12,-20,-80],
   [-12,-20,-81],
   [-12,-20,-82],
   [-12,-20,-84],
   [-84,14,78,79,80,81,82,83],
   [-84,18,78,79,80,81,82,83],
   [-14,-18,-78],
   [-14,-18,-79],
   [-14,-18,-80],
   [-14,-18,-81],
   [-14,-18,-82],
   [-14,-18,-83],
   [-85,1],
   [-85,31],
   [85,-1,-31],
   [-86,3],
   [-86,29],
   [86,-3,-29],
   [-87,5],
   [-87,27]]

private def chunk16 : List (List Int) :=
  [[87,-5,-27],
   [-88,7],
   [-88,25],
   [88,-7,-25],
   [-89,9],
   [-89,23],
   [89,-9,-23],
   [-90,11],
   [-90,21],
   [90,-11,-21],
   [-91,13],
   [-91,19],
   [91,-13,-19],
   [-85,2,86,87,88,89,90,91],
   [-85,32,86,87,88,89,90,91],
   [-2,-32,-86],
   [-2,-32,-87],
   [-2,-32,-88],
   [-2,-32,-89],
   [-2,-32,-90],
   [-2,-32,-91],
   [-86,4,85,87,88,89,90,91],
   [-86,30,85,87,88,89,90,91],
   [-4,-30,-85]]

private def chunk17 : List (List Int) :=
  [[-4,-30,-87],
   [-4,-30,-88],
   [-4,-30,-89],
   [-4,-30,-90],
   [-4,-30,-91],
   [-87,6,85,86,88,89,90,91],
   [-87,28,85,86,88,89,90,91],
   [-6,-28,-85],
   [-6,-28,-86],
   [-6,-28,-88],
   [-6,-28,-89],
   [-6,-28,-90],
   [-6,-28,-91],
   [-88,8,85,86,87,89,90,91],
   [-88,26,85,86,87,89,90,91],
   [-8,-26,-85],
   [-8,-26,-86],
   [-8,-26,-87],
   [-8,-26,-89],
   [-8,-26,-90],
   [-8,-26,-91],
   [-89,10,85,86,87,88,90,91],
   [-89,24,85,86,87,88,90,91],
   [-10,-24,-85]]

private def chunk18 : List (List Int) :=
  [[-10,-24,-86],
   [-10,-24,-87],
   [-10,-24,-88],
   [-10,-24,-90],
   [-10,-24,-91],
   [-90,12,85,86,87,88,89,91],
   [-90,22,85,86,87,88,89,91],
   [-12,-22,-85],
   [-12,-22,-86],
   [-12,-22,-87],
   [-12,-22,-88],
   [-12,-22,-89],
   [-12,-22,-91],
   [-91,14,85,86,87,88,89,90],
   [-91,20,85,86,87,88,89,90],
   [-14,-20,-85],
   [-14,-20,-86],
   [-14,-20,-87],
   [-14,-20,-88],
   [-14,-20,-89],
   [-14,-20,-90],
   [-92,1],
   [-92,33],
   [92,-1,-33]]

private def chunk19 : List (List Int) :=
  [[-93,3],
   [-93,31],
   [93,-3,-31],
   [-94,5],
   [-94,29],
   [94,-5,-29],
   [-95,7],
   [-95,27],
   [95,-7,-27],
   [-96,9],
   [-96,25],
   [96,-9,-25],
   [-97,11],
   [-97,23],
   [97,-11,-23],
   [-98,13],
   [-98,21],
   [98,-13,-21],
   [-92,2,93,94,95,96,97,98],
   [-92,34,93,94,95,96,97,98],
   [-2,-34,-93],
   [-2,-34,-94],
   [-2,-34,-95],
   [-2,-34,-96]]

private def chunk20 : List (List Int) :=
  [[-2,-34,-97],
   [-2,-34,-98],
   [-93,4,92,94,95,96,97,98],
   [-93,32,92,94,95,96,97,98],
   [-4,-32,-92],
   [-4,-32,-94],
   [-4,-32,-95],
   [-4,-32,-96],
   [-4,-32,-97],
   [-4,-32,-98],
   [-94,6,92,93,95,96,97,98],
   [-94,30,92,93,95,96,97,98],
   [-6,-30,-92],
   [-6,-30,-93],
   [-6,-30,-95],
   [-6,-30,-96],
   [-6,-30,-97],
   [-6,-30,-98],
   [-95,8,92,93,94,96,97,98],
   [-95,28,92,93,94,96,97,98],
   [-8,-28,-92],
   [-8,-28,-93],
   [-8,-28,-94],
   [-8,-28,-96]]

private def chunk21 : List (List Int) :=
  [[-8,-28,-97],
   [-8,-28,-98],
   [-96,10,92,93,94,95,97,98],
   [-96,26,92,93,94,95,97,98],
   [-10,-26,-92],
   [-10,-26,-93],
   [-10,-26,-94],
   [-10,-26,-95],
   [-10,-26,-97],
   [-10,-26,-98],
   [-97,12,92,93,94,95,96,98],
   [-97,24,92,93,94,95,96,98],
   [-12,-24,-92],
   [-12,-24,-93],
   [-12,-24,-94],
   [-12,-24,-95],
   [-12,-24,-96],
   [-12,-24,-98],
   [-98,14,92,93,94,95,96,97],
   [-98,22,92,93,94,95,96,97],
   [-14,-22,-92],
   [-14,-22,-93],
   [-14,-22,-94],
   [-14,-22,-95]]

private def chunk22 : List (List Int) :=
  [[-14,-22,-96],
   [-14,-22,-97],
   [-99,1],
   [-99,35],
   [99,-1,-35],
   [-100,3],
   [-100,33],
   [100,-3,-33],
   [-101,5],
   [-101,31],
   [101,-5,-31],
   [-102,7],
   [-102,29],
   [102,-7,-29],
   [-103,9],
   [-103,27],
   [103,-9,-27],
   [-104,11],
   [-104,25],
   [104,-11,-25],
   [-105,13],
   [-105,23],
   [105,-13,-23],
   [-99,2,100,101,102,103,104,105]]

private def chunk23 : List (List Int) :=
  [[-99,36,100,101,102,103,104,105],
   [-2,-36,-100],
   [-2,-36,-101],
   [-2,-36,-102],
   [-2,-36,-103],
   [-2,-36,-104],
   [-2,-36,-105],
   [-100,4,99,101,102,103,104,105],
   [-100,34,99,101,102,103,104,105],
   [-4,-34,-99],
   [-4,-34,-101],
   [-4,-34,-102],
   [-4,-34,-103],
   [-4,-34,-104],
   [-4,-34,-105],
   [-101,6,99,100,102,103,104,105],
   [-101,32,99,100,102,103,104,105],
   [-6,-32,-99],
   [-6,-32,-100],
   [-6,-32,-102],
   [-6,-32,-103],
   [-6,-32,-104],
   [-6,-32,-105],
   [-102,8,99,100,101,103,104,105]]

private def chunk24 : List (List Int) :=
  [[-102,30,99,100,101,103,104,105],
   [-8,-30,-99],
   [-8,-30,-100],
   [-8,-30,-101],
   [-8,-30,-103],
   [-8,-30,-104],
   [-8,-30,-105],
   [-103,10,99,100,101,102,104,105],
   [-103,28,99,100,101,102,104,105],
   [-10,-28,-99],
   [-10,-28,-100],
   [-10,-28,-101],
   [-10,-28,-102],
   [-10,-28,-104],
   [-10,-28,-105],
   [-104,12,99,100,101,102,103,105],
   [-104,26,99,100,101,102,103,105],
   [-12,-26,-99],
   [-12,-26,-100],
   [-12,-26,-101],
   [-12,-26,-102],
   [-12,-26,-103],
   [-12,-26,-105],
   [-105,14,99,100,101,102,103,104]]

private def chunk25 : List (List Int) :=
  [[-105,24,99,100,101,102,103,104],
   [-14,-24,-99],
   [-14,-24,-100],
   [-14,-24,-101],
   [-14,-24,-102],
   [-14,-24,-103],
   [-14,-24,-104],
   [-106,1],
   [-106,37],
   [106,-1,-37],
   [-107,3],
   [-107,35],
   [107,-3,-35],
   [-108,5],
   [-108,33],
   [108,-5,-33],
   [-109,7],
   [-109,31],
   [109,-7,-31],
   [-110,9],
   [-110,29],
   [110,-9,-29],
   [-111,11],
   [-111,27]]

private def chunk26 : List (List Int) :=
  [[111,-11,-27],
   [-112,13],
   [-112,25],
   [112,-13,-25],
   [-106,2,107,108,109,110,111,112],
   [-106,38,107,108,109,110,111,112],
   [-2,-38,-107],
   [-2,-38,-108],
   [-2,-38,-109],
   [-2,-38,-110],
   [-2,-38,-111],
   [-2,-38,-112],
   [-107,4,106,108,109,110,111,112],
   [-107,36,106,108,109,110,111,112],
   [-4,-36,-106],
   [-4,-36,-108],
   [-4,-36,-109],
   [-4,-36,-110],
   [-4,-36,-111],
   [-4,-36,-112],
   [-108,6,106,107,109,110,111,112],
   [-108,34,106,107,109,110,111,112],
   [-6,-34,-106],
   [-6,-34,-107]]

private def chunk27 : List (List Int) :=
  [[-6,-34,-109],
   [-6,-34,-110],
   [-6,-34,-111],
   [-6,-34,-112],
   [-109,8,106,107,108,110,111,112],
   [-109,32,106,107,108,110,111,112],
   [-8,-32,-106],
   [-8,-32,-107],
   [-8,-32,-108],
   [-8,-32,-110],
   [-8,-32,-111],
   [-8,-32,-112],
   [-110,10,106,107,108,109,111,112],
   [-110,30,106,107,108,109,111,112],
   [-10,-30,-106],
   [-10,-30,-107],
   [-10,-30,-108],
   [-10,-30,-109],
   [-10,-30,-111],
   [-10,-30,-112],
   [-111,12,106,107,108,109,110,112],
   [-111,28,106,107,108,109,110,112],
   [-12,-28,-106],
   [-12,-28,-107]]

private def chunk28 : List (List Int) :=
  [[-12,-28,-108],
   [-12,-28,-109],
   [-12,-28,-110],
   [-12,-28,-112],
   [-112,14,106,107,108,109,110,111],
   [-112,26,106,107,108,109,110,111],
   [-14,-26,-106],
   [-14,-26,-107],
   [-14,-26,-108],
   [-14,-26,-109],
   [-14,-26,-110],
   [-14,-26,-111],
   [-113,1],
   [-113,39],
   [113,-1,-39],
   [-114,3],
   [-114,37],
   [114,-3,-37],
   [-115,5],
   [-115,35],
   [115,-5,-35],
   [-116,7],
   [-116,33],
   [116,-7,-33]]

private def chunk29 : List (List Int) :=
  [[-117,9],
   [-117,31],
   [117,-9,-31],
   [-118,11],
   [-118,29],
   [118,-11,-29],
   [-119,13],
   [-119,27],
   [119,-13,-27],
   [-113,2,114,115,116,117,118,119],
   [-113,40,114,115,116,117,118,119],
   [-2,-40,-114],
   [-2,-40,-115],
   [-2,-40,-116],
   [-2,-40,-117],
   [-2,-40,-118],
   [-2,-40,-119],
   [-114,4,113,115,116,117,118,119],
   [-114,38,113,115,116,117,118,119],
   [-4,-38,-113],
   [-4,-38,-115],
   [-4,-38,-116],
   [-4,-38,-117],
   [-4,-38,-118]]

private def chunk30 : List (List Int) :=
  [[-4,-38,-119],
   [-115,6,113,114,116,117,118,119],
   [-115,36,113,114,116,117,118,119],
   [-6,-36,-113],
   [-6,-36,-114],
   [-6,-36,-116],
   [-6,-36,-117],
   [-6,-36,-118],
   [-6,-36,-119],
   [-116,8,113,114,115,117,118,119],
   [-116,34,113,114,115,117,118,119],
   [-8,-34,-113],
   [-8,-34,-114],
   [-8,-34,-115],
   [-8,-34,-117],
   [-8,-34,-118],
   [-8,-34,-119],
   [-117,10,113,114,115,116,118,119],
   [-117,32,113,114,115,116,118,119],
   [-10,-32,-113],
   [-10,-32,-114],
   [-10,-32,-115],
   [-10,-32,-116],
   [-10,-32,-118]]

private def chunk31 : List (List Int) :=
  [[-10,-32,-119],
   [-118,12,113,114,115,116,117,119],
   [-118,30,113,114,115,116,117,119],
   [-12,-30,-113],
   [-12,-30,-114],
   [-12,-30,-115],
   [-12,-30,-116],
   [-12,-30,-117],
   [-12,-30,-119],
   [-119,14,113,114,115,116,117,118],
   [-119,28,113,114,115,116,117,118],
   [-14,-28,-113],
   [-14,-28,-114],
   [-14,-28,-115],
   [-14,-28,-116],
   [-14,-28,-117],
   [-14,-28,-118],
   [-120,1],
   [-120,41],
   [120,-1,-41],
   [-121,3],
   [-121,39],
   [121,-3,-39],
   [-122,5]]

private def chunk32 : List (List Int) :=
  [[-122,37],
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
   [-126,13],
   [-126,29],
   [126,-13,-29],
   [-120,2,121,122,123,124,125,126],
   [-120,42,121,122,123,124,125,126],
   [-2,-42,-121],
   [-2,-42,-122],
   [-2,-42,-123],
   [-2,-42,-124],
   [-2,-42,-125],
   [-2,-42,-126],
   [-121,4,120,122,123,124,125,126],
   [-121,40,120,122,123,124,125,126]]

private def chunk33 : List (List Int) :=
  [[-4,-40,-120],
   [-4,-40,-122],
   [-4,-40,-123],
   [-4,-40,-124],
   [-4,-40,-125],
   [-4,-40,-126],
   [-122,6,120,121,123,124,125,126],
   [-122,38,120,121,123,124,125,126],
   [-6,-38,-120],
   [-6,-38,-121],
   [-6,-38,-123],
   [-6,-38,-124],
   [-6,-38,-125],
   [-6,-38,-126],
   [-123,8,120,121,122,124,125,126],
   [-123,36,120,121,122,124,125,126],
   [-8,-36,-120],
   [-8,-36,-121],
   [-8,-36,-122],
   [-8,-36,-124],
   [-8,-36,-125],
   [-8,-36,-126],
   [-124,10,120,121,122,123,125,126],
   [-124,34,120,121,122,123,125,126]]

private def chunk34 : List (List Int) :=
  [[-10,-34,-120],
   [-10,-34,-121],
   [-10,-34,-122],
   [-10,-34,-123],
   [-10,-34,-125],
   [-10,-34,-126],
   [-125,12,120,121,122,123,124,126],
   [-125,32,120,121,122,123,124,126],
   [-12,-32,-120],
   [-12,-32,-121],
   [-12,-32,-122],
   [-12,-32,-123],
   [-12,-32,-124],
   [-12,-32,-126],
   [-126,14,120,121,122,123,124,125],
   [-126,30,120,121,122,123,124,125],
   [-14,-30,-120],
   [-14,-30,-121],
   [-14,-30,-122],
   [-14,-30,-123],
   [-14,-30,-124],
   [-14,-30,-125],
   [-127,3],
   [-127,41]]

private def chunk35 : List (List Int) :=
  [[127,-3,-41],
   [-128,5],
   [-128,39],
   [128,-5,-39],
   [-129,7],
   [-129,37],
   [129,-7,-37],
   [-130,9],
   [-130,35],
   [130,-9,-35],
   [-131,11],
   [-131,33],
   [131,-11,-33],
   [-132,13],
   [-132,31],
   [132,-13,-31],
   [-127,4,128,129,130,131,132],
   [-127,42,128,129,130,131,132],
   [-4,-42,-128],
   [-4,-42,-129],
   [-4,-42,-130],
   [-4,-42,-131],
   [-4,-42,-132],
   [-128,6,127,129,130,131,132]]

private def chunk36 : List (List Int) :=
  [[-128,40,127,129,130,131,132],
   [-6,-40,-127],
   [-6,-40,-129],
   [-6,-40,-130],
   [-6,-40,-131],
   [-6,-40,-132],
   [-129,8,127,128,130,131,132],
   [-129,38,127,128,130,131,132],
   [-8,-38,-127],
   [-8,-38,-128],
   [-8,-38,-130],
   [-8,-38,-131],
   [-8,-38,-132],
   [-130,10,127,128,129,131,132],
   [-130,36,127,128,129,131,132],
   [-10,-36,-127],
   [-10,-36,-128],
   [-10,-36,-129],
   [-10,-36,-131],
   [-10,-36,-132],
   [-131,12,127,128,129,130,132],
   [-131,34,127,128,129,130,132],
   [-12,-34,-127],
   [-12,-34,-128]]

private def chunk37 : List (List Int) :=
  [[-12,-34,-129],
   [-12,-34,-130],
   [-12,-34,-132],
   [-132,14,127,128,129,130,131],
   [-132,32,127,128,129,130,131],
   [-14,-32,-127],
   [-14,-32,-128],
   [-14,-32,-129],
   [-14,-32,-130],
   [-14,-32,-131],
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
   [-137,13],
   [-137,33]]

private def chunk38 : List (List Int) :=
  [[137,-13,-33],
   [-133,6,134,135,136,137],
   [-133,42,134,135,136,137],
   [-6,-42,-134],
   [-6,-42,-135],
   [-6,-42,-136],
   [-6,-42,-137],
   [-134,8,133,135,136,137],
   [-134,40,133,135,136,137],
   [-8,-40,-133],
   [-8,-40,-135],
   [-8,-40,-136],
   [-8,-40,-137],
   [-135,10,133,134,136,137],
   [-135,38,133,134,136,137],
   [-10,-38,-133],
   [-10,-38,-134],
   [-10,-38,-136],
   [-10,-38,-137],
   [-136,12,133,134,135,137],
   [-136,36,133,134,135,137],
   [-12,-36,-133],
   [-12,-36,-134],
   [-12,-36,-135]]

private def chunk39 : List (List Int) :=
  [[-12,-36,-137],
   [-137,14,133,134,135,136],
   [-137,34,133,134,135,136],
   [-14,-34,-133],
   [-14,-34,-134],
   [-14,-34,-135],
   [-14,-34,-136],
   [-138,7],
   [-138,41],
   [138,-7,-41],
   [-139,9],
   [-139,39],
   [139,-9,-39],
   [-140,11],
   [-140,37],
   [140,-11,-37],
   [-141,13],
   [-141,35],
   [141,-13,-35],
   [-138,8,139,140,141],
   [-138,42,139,140,141],
   [-8,-42,-139],
   [-8,-42,-140],
   [-8,-42,-141]]

private def chunk40 : List (List Int) :=
  [[-139,10,138,140,141],
   [-139,40,138,140,141],
   [-10,-40,-138],
   [-10,-40,-140],
   [-10,-40,-141],
   [-140,12,138,139,141],
   [-140,38,138,139,141],
   [-12,-38,-138],
   [-12,-38,-139],
   [-12,-38,-141],
   [-141,14,138,139,140],
   [-141,36,138,139,140],
   [-14,-36,-138],
   [-14,-36,-139],
   [-14,-36,-140],
   [-142,9],
   [-142,41],
   [142,-9,-41],
   [-143,11],
   [-143,39],
   [143,-11,-39],
   [-144,13],
   [-144,37],
   [144,-13,-37]]

private def chunk41 : List (List Int) :=
  [[-142,10,143,144],
   [-142,42,143,144],
   [-10,-42,-143],
   [-10,-42,-144],
   [-143,12,142,144],
   [-143,40,142,144],
   [-12,-40,-142],
   [-12,-40,-144],
   [-144,14,142,143],
   [-144,38,142,143],
   [-14,-38,-142],
   [-14,-38,-143],
   [-145,11],
   [-145,41],
   [145,-11,-41],
   [-146,13],
   [-146,39],
   [146,-13,-39],
   [-145,12,146],
   [-145,42,146],
   [-12,-42,-146],
   [-146,14,145],
   [-146,40,145],
   [-14,-40,-145]]

private def chunk42 : List (List Int) :=
  [[-147,13],
   [-147,41],
   [147,-13,-41],
   [-147,14],
   [-147,42]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28,chunk29,chunk30,chunk31,chunk32,chunk33,chunk34,chunk35,chunk36,chunk37,chunk38,chunk39,chunk40,chunk41,chunk42]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,15] := hm 0 9 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,29] := hm 0 16 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,39] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,41] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [16] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := hm 1 0 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,-2] := hm 1 2 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,3] := hm 1 4 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-4] := hm 1 5 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-3,4] := hm 1 6 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,5] := hm 1 7 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,-6] := hm 1 8 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,7] := hm 1 10 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-8] := hm 1 11 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-7,8] := hm 1 12 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,9] := hm 1 13 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,-10] := hm 1 14 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-9,10] := hm 1 15 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,11] := hm 1 16 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,-12] := hm 1 17 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-11,12] := hm 1 18 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,-14] := hm 1 20 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,44,45,46,47,48,49] := hm 1 22 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-1,-15] := hm 2 1 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,17] := hm 2 5 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-1,-17] := hm 2 6 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-3,-15] := hm 2 9 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-52] := hm 2 12 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,4,51] := hm 2 13 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-16,-51] := hm 2 15 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,19] := hm 2 17 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-1,-19] := hm 2 18 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,3] := hm 2 19 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,17] := hm 2 20 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-3,-17] := hm 2 21 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,5] := hm 2 22 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-5,-15] := hm 3 0 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-54] := hm 3 3 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-55] := hm 3 4 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,4,53,55] := hm 3 5 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,6,53,54] := hm 3 9 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-53] := hm 3 11 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-54] := hm 3 12 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,21] := hm 3 14 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-1,-21] := hm 3 15 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,3] := hm 3 16 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-3,-19] := hm 3 18 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,5] := hm 3 19 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,17] := hm 3 20 _ rfl

private theorem h97 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-7,-15] := hm 4 0 _ rfl

private theorem h100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-57] := hm 4 3 _ rfl

private theorem h101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-58] := hm 4 4 _ rfl

private theorem h102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-59] := hm 4 5 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,8,56,57,58] := hm 4 16 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-56] := hm 4 18 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-57] := hm 4 19 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-58] := hm 4 20 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,23] := hm 4 22 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-1,-23] := hm 4 23 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,3] := hm 5 0 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-3,-21] := hm 5 2 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,19] := hm 5 4 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-5,-19] := hm 5 5 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,7] := hm 5 6 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,17] := hm 5 7 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-7,-17] := hm 5 8 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,9] := hm 5 9 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-9,-15] := hm 5 11 _ rfl

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-61] := hm 5 14 _ rfl

private theorem h136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-62] := hm 5 15 _ rfl

private theorem h137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-63] := hm 5 16 _ rfl

private theorem h138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-64] := hm 5 17 _ rfl

private theorem h146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,20,60,61,63,64] := hm 6 1 _ rfl

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,10,60,61,62,63] := hm 6 12 _ rfl

private theorem h159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-60] := hm 6 14 _ rfl

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-61] := hm 6 15 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-62] := hm 6 16 _ rfl

private theorem h162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-63] := hm 6 17 _ rfl

private theorem h165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-1,-25] := hm 6 20 _ rfl

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-11,-15] := hm 7 11 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-66] := hm 7 14 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-67] := hm 7 15 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-68] := hm 7 16 _ rfl

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-69] := hm 7 17 _ rfl

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-70] := hm 7 18 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-65] := hm 9 1 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-66] := hm 9 2 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-67] := hm 9 3 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-68] := hm 9 4 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-69] := hm 9 5 _ rfl

private theorem h225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-1,-27] := hm 9 8 _ rfl

private theorem h228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-3,-25] := hm 9 11 _ rfl

private theorem h231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-5,-23] := hm 9 14 _ rfl

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-7,-21] := hm 9 17 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-9,-19] := hm 9 20 _ rfl

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-11,-17] := hm 9 23 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-13,-15] := hm 10 2 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-72] := hm 10 5 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-73] := hm 10 6 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-74] := hm 10 7 _ rfl

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-75] := hm 10 8 _ rfl

private theorem h250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-76] := hm 10 9 _ rfl

private theorem h251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-77] := hm 10 10 _ rfl

private theorem h259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26,-77] := hm 10 18 _ rfl

private theorem h267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24,-77] := hm 11 2 _ rfl

private theorem h275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-77] := hm 11 10 _ rfl

private theorem h283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20,-77] := hm 11 18 _ rfl

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-77] := hm 12 2 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-71] := hm 12 5 _ rfl

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-72] := hm 12 6 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-73] := hm 12 7 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-74] := hm 12 8 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-75] := hm 12 9 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-76] := hm 12 10 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,29] := hm 12 12 _ rfl

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-1,-29] := hm 12 13 _ rfl

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,27] := hm 12 15 _ rfl

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,5] := hm 12 17 _ rfl

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,25] := hm 12 18 _ rfl

private theorem h309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,7] := hm 12 20 _ rfl

private theorem h310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,23] := hm 12 21 _ rfl

private theorem h312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,9] := hm 12 23 _ rfl

private theorem h313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,21] := hm 13 0 _ rfl

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,11] := hm 13 2 _ rfl

private theorem h317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-11,-19] := hm 13 4 _ rfl

private theorem h319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,17] := hm 13 6 _ rfl

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-13,-17] := hm 13 7 _ rfl

private theorem h322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,30,79,80,81,82,83,84] := hm 13 9 _ rfl

private theorem h324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-80] := hm 13 11 _ rfl

private theorem h325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-81] := hm 13 12 _ rfl

private theorem h326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-82] := hm 13 13 _ rfl

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-83] := hm 13 14 _ rfl

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-84] := hm 13 15 _ rfl

private theorem h337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,6,78,79,81,82,83,84] := hm 14 0 _ rfl

private theorem h338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,26,78,79,81,82,83,84] := hm 14 1 _ rfl

private theorem h345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,8,78,79,80,82,83,84] := hm 14 8 _ rfl

private theorem h346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,24,78,79,80,82,83,84] := hm 14 9 _ rfl

private theorem h353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,10,78,79,80,81,83,84] := hm 14 16 _ rfl

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,22,78,79,80,81,83,84] := hm 14 17 _ rfl

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,12,78,79,80,81,82,84] := hm 15 0 _ rfl

private theorem h362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,20,78,79,80,81,82,84] := hm 15 1 _ rfl

private theorem h370 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,18,78,79,80,81,82,83] := hm 15 9 _ rfl

private theorem h371 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-78] := hm 15 10 _ rfl

private theorem h373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-80] := hm 15 12 _ rfl

private theorem h374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-81] := hm 15 13 _ rfl

private theorem h375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-82] := hm 15 14 _ rfl

private theorem h376 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-83] := hm 15 15 _ rfl

private theorem h378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,31] := hm 15 17 _ rfl

private theorem h379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-1,-31] := hm 15 18 _ rfl

private theorem h381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,29] := hm 15 20 _ rfl

private theorem h384 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,27] := hm 15 23 _ rfl

private theorem h386 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,7] := hm 16 1 _ rfl

private theorem h389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,9] := hm 16 4 _ rfl

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,11] := hm 16 7 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-13,-19] := hm 16 12 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,32,86,87,88,89,90,91] := hm 16 14 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-86] := hm 16 15 _ rfl

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-88] := hm 16 17 _ rfl

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-89] := hm 16 18 _ rfl

private theorem h404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-90] := hm 16 19 _ rfl

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-91] := hm 16 20 _ rfl

private theorem h406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,4,85,87,88,89,90,91] := hm 16 21 _ rfl

private theorem h407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,30,85,87,88,89,90,91] := hm 16 22 _ rfl

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,8,85,86,87,89,90,91] := hm 17 13 _ rfl

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,26,85,86,87,89,90,91] := hm 17 14 _ rfl

private theorem h430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,10,85,86,87,88,90,91] := hm 17 21 _ rfl

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,24,85,86,87,88,90,91] := hm 17 22 _ rfl

private theorem h438 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,12,85,86,87,88,89,91] := hm 18 5 _ rfl

private theorem h439 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,22,85,86,87,88,89,91] := hm 18 6 _ rfl

private theorem h447 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,20,85,86,87,88,89,90] := hm 18 14 _ rfl

private theorem h448 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-85] := hm 18 15 _ rfl

private theorem h449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-86] := hm 18 16 _ rfl

private theorem h451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-88] := hm 18 18 _ rfl

private theorem h452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-89] := hm 18 19 _ rfl

private theorem h453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-90] := hm 18 20 _ rfl

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-1,-33] := hm 18 23 _ rfl

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,3] := hm 19 0 _ rfl

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,29] := hm 19 4 _ rfl

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,27] := hm 19 7 _ rfl

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,9] := hm 19 9 _ rfl

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,23] := hm 19 13 _ rfl

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,21] := hm 19 16 _ rfl

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-13,-21] := hm 19 17 _ rfl

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,34,93,94,95,96,97,98] := hm 19 19 _ rfl

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-93] := hm 19 20 _ rfl

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-94] := hm 19 21 _ rfl

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-96] := hm 19 23 _ rfl

private theorem h481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-97] := hm 20 0 _ rfl

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-98] := hm 20 1 _ rfl

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,4,92,94,95,96,97,98] := hm 20 2 _ rfl

private theorem h484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,32,92,94,95,96,97,98] := hm 20 3 _ rfl

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,6,92,93,95,96,97,98] := hm 20 10 _ rfl

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,30,92,93,95,96,97,98] := hm 20 11 _ rfl

private theorem h507 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,10,92,93,94,95,97,98] := hm 21 2 _ rfl

private theorem h508 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,26,92,93,94,95,97,98] := hm 21 3 _ rfl

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,12,92,93,94,95,96,98] := hm 21 10 _ rfl

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,24,92,93,94,95,96,98] := hm 21 11 _ rfl

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,22,92,93,94,95,96,97] := hm 21 19 _ rfl

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-92] := hm 21 20 _ rfl

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-93] := hm 21 21 _ rfl

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-94] := hm 21 22 _ rfl

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-96] := hm 22 0 _ rfl

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-97] := hm 22 1 _ rfl

private theorem h532 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,35] := hm 22 3 _ rfl

private theorem h533 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-1,-35] := hm 22 4 _ rfl

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,3] := hm 22 5 _ rfl

private theorem h539 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-5,-31] := hm 22 10 _ rfl

private theorem h541 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,29] := hm 22 12 _ rfl

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,27] := hm 22 15 _ rfl

private theorem h546 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,11] := hm 22 17 _ rfl

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,23] := hm 22 21 _ rfl

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-13,-23] := hm 22 22 _ rfl

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,36,100,101,102,103,104,105] := hm 23 0 _ rfl

private theorem h554 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-100] := hm 23 1 _ rfl

private theorem h555 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-101] := hm 23 2 _ rfl

private theorem h556 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-102] := hm 23 3 _ rfl

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-104] := hm 23 5 _ rfl

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-105] := hm 23 6 _ rfl

private theorem h560 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,4,99,101,102,103,104,105] := hm 23 7 _ rfl

private theorem h561 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,34,99,101,102,103,104,105] := hm 23 8 _ rfl

private theorem h568 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,6,99,100,102,103,104,105] := hm 23 15 _ rfl

private theorem h569 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,32,99,100,102,103,104,105] := hm 23 16 _ rfl

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,8,99,100,101,103,104,105] := hm 23 23 _ rfl

private theorem h577 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,30,99,100,101,103,104,105] := hm 24 0 _ rfl

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,12,99,100,101,102,103,105] := hm 24 15 _ rfl

private theorem h593 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,26,99,100,101,102,103,105] := hm 24 16 _ rfl

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,24,99,100,101,102,103,104] := hm 25 0 _ rfl

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-99] := hm 25 1 _ rfl

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-100] := hm 25 2 _ rfl

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-101] := hm 25 3 _ rfl

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-102] := hm 25 4 _ rfl

private theorem h607 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-104] := hm 25 6 _ rfl

private theorem h610 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-1,-37] := hm 25 9 _ rfl

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,29] := hm 25 20 _ rfl

private theorem h624 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,27] := hm 25 23 _ rfl

private theorem h628 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-13,-25] := hm 26 3 _ rfl

private theorem h630 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,38,107,108,109,110,111,112] := hm 26 5 _ rfl

private theorem h631 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-107] := hm 26 6 _ rfl

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-108] := hm 26 7 _ rfl

private theorem h633 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-109] := hm 26 8 _ rfl

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-110] := hm 26 9 _ rfl

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-112] := hm 26 11 _ rfl

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,4,106,108,109,110,111,112] := hm 26 12 _ rfl

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,36,106,108,109,110,111,112] := hm 26 13 _ rfl

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,6,106,107,109,110,111,112] := hm 26 20 _ rfl

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,34,106,107,109,110,111,112] := hm 26 21 _ rfl

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,8,106,107,108,110,111,112] := hm 27 4 _ rfl

private theorem h654 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,32,106,107,108,110,111,112] := hm 27 5 _ rfl

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,10,106,107,108,109,111,112] := hm 27 12 _ rfl

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,30,106,107,108,109,111,112] := hm 27 13 _ rfl

private theorem h678 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,26,106,107,108,109,110,111] := hm 28 5 _ rfl

private theorem h679 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-106] := hm 28 6 _ rfl

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-107] := hm 28 7 _ rfl

private theorem h681 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-108] := hm 28 8 _ rfl

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-109] := hm 28 9 _ rfl

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-110] := hm 28 10 _ rfl

private theorem h686 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,39] := hm 28 13 _ rfl

private theorem h687 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-1,-39] := hm 28 14 _ rfl

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,3] := hm 28 15 _ rfl

private theorem h690 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-3,-37] := hm 28 17 _ rfl

private theorem h691 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,5] := hm 28 18 _ rfl

private theorem h693 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-5,-35] := hm 28 20 _ rfl

private theorem h694 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,7] := hm 28 21 _ rfl

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,33] := hm 28 22 _ rfl

private theorem h697 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,9] := hm 29 0 _ rfl

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,31] := hm 29 1 _ rfl

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,29] := hm 29 4 _ rfl

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,27] := hm 29 7 _ rfl

private theorem h707 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,40,114,115,116,117,118,119] := hm 29 10 _ rfl

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-114] := hm 29 11 _ rfl

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-115] := hm 29 12 _ rfl

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-116] := hm 29 13 _ rfl

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-117] := hm 29 14 _ rfl

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-118] := hm 29 15 _ rfl

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,4,113,115,116,117,118,119] := hm 29 17 _ rfl

private theorem h715 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,38,113,115,116,117,118,119] := hm 29 18 _ rfl

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,6,113,114,116,117,118,119] := hm 30 1 _ rfl

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,36,113,114,116,117,118,119] := hm 30 2 _ rfl

private theorem h730 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,8,113,114,115,117,118,119] := hm 30 9 _ rfl

private theorem h731 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,34,113,114,115,117,118,119] := hm 30 10 _ rfl

private theorem h738 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,10,113,114,115,116,118,119] := hm 30 17 _ rfl

private theorem h739 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,32,113,114,115,116,118,119] := hm 30 18 _ rfl

private theorem h746 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,12,113,114,115,116,117,119] := hm 31 1 _ rfl

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,30,113,114,115,116,117,119] := hm 31 2 _ rfl

private theorem h764 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-1,-41] := hm 31 19 _ rfl

private theorem h767 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [121,-3,-39] := hm 31 22 _ rfl

private theorem h770 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-5,-37] := hm 32 1 _ rfl

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [123,-7,-35] := hm 32 4 _ rfl

private theorem h776 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124,-9,-33] := hm 32 7 _ rfl

private theorem h779 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [125,-11,-31] := hm 32 10 _ rfl

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [126,-13,-29] := hm 32 13 _ rfl

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-121] := hm 32 16 _ rfl

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-122] := hm 32 17 _ rfl

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-123] := hm 32 18 _ rfl

private theorem h788 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-124] := hm 32 19 _ rfl

private theorem h789 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-125] := hm 32 20 _ rfl

private theorem h790 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-126] := hm 32 21 _ rfl

private theorem h793 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-120] := hm 33 0 _ rfl

private theorem h801 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-120] := hm 33 8 _ rfl

private theorem h809 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36,-120] := hm 33 16 _ rfl

private theorem h817 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34,-120] := hm 34 0 _ rfl

private theorem h825 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-120] := hm 34 8 _ rfl

private theorem h839 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,3] := hm 34 22 _ rfl

private theorem h841 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [127,-3,-41] := hm 35 0 _ rfl

private theorem h843 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,39] := hm 35 2 _ rfl

private theorem h844 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128,-5,-39] := hm 35 3 _ rfl

private theorem h845 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,7] := hm 35 4 _ rfl

private theorem h846 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,37] := hm 35 5 _ rfl

private theorem h847 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [129,-7,-37] := hm 35 6 _ rfl

private theorem h848 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,9] := hm 35 7 _ rfl

private theorem h850 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [130,-9,-35] := hm 35 9 _ rfl

private theorem h851 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,11] := hm 35 10 _ rfl

private theorem h852 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,33] := hm 35 11 _ rfl

private theorem h855 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,31] := hm 35 14 _ rfl

private theorem h856 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132,-13,-31] := hm 35 15 _ rfl

private theorem h859 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42,-128] := hm 35 18 _ rfl

private theorem h860 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42,-129] := hm 35 19 _ rfl

private theorem h861 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42,-130] := hm 35 20 _ rfl

private theorem h862 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42,-131] := hm 35 21 _ rfl

private theorem h863 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42,-132] := hm 35 22 _ rfl

private theorem h864 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,6,127,129,130,131,132] := hm 35 23 _ rfl

private theorem h879 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,36,127,128,129,131,132] := hm 36 14 _ rfl

private theorem h894 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-32,-127] := hm 37 5 _ rfl

private theorem h895 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-32,-128] := hm 37 6 _ rfl

private theorem h896 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-32,-129] := hm 37 7 _ rfl

private theorem h897 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-32,-130] := hm 37 8 _ rfl

private theorem h898 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-32,-131] := hm 37 9 _ rfl

private theorem h899 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,5] := hm 37 10 _ rfl

private theorem h901 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [133,-5,-41] := hm 37 12 _ rfl

private theorem h902 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134,7] := hm 37 13 _ rfl

private theorem h903 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134,39] := hm 37 14 _ rfl

private theorem h905 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135,9] := hm 37 16 _ rfl

private theorem h906 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135,37] := hm 37 17 _ rfl

private theorem h907 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [135,-9,-37] := hm 37 18 _ rfl

private theorem h908 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-136,11] := hm 37 19 _ rfl

private theorem h909 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-136,35] := hm 37 20 _ rfl

private theorem h912 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137,33] := hm 37 23 _ rfl

private theorem h913 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [137,-13,-33] := hm 38 0 _ rfl

private theorem h914 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,6,134,135,136,137] := hm 38 1 _ rfl

private theorem h916 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-42,-134] := hm 38 3 _ rfl

private theorem h917 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-42,-135] := hm 38 4 _ rfl

private theorem h918 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-42,-136] := hm 38 5 _ rfl

private theorem h919 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-42,-137] := hm 38 6 _ rfl

private theorem h923 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40,-135] := hm 38 10 _ rfl

private theorem h926 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135,10,133,134,136,137] := hm 38 13 _ rfl

private theorem h936 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-36,-135] := hm 38 23 _ rfl

private theorem h940 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-34,-133] := hm 39 3 _ rfl

private theorem h941 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-34,-134] := hm 39 4 _ rfl

private theorem h942 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-34,-135] := hm 39 5 _ rfl

private theorem h943 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-34,-136] := hm 39 6 _ rfl

private theorem h946 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [138,-7,-41] := hm 39 9 _ rfl

private theorem h947 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-139,9] := hm 39 10 _ rfl

private theorem h948 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-139,39] := hm 39 11 _ rfl

private theorem h950 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-140,11] := hm 39 13 _ rfl

private theorem h951 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-140,37] := hm 39 14 _ rfl

private theorem h952 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [140,-11,-37] := hm 39 15 _ rfl

private theorem h954 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-141,35] := hm 39 17 _ rfl

private theorem h955 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [141,-13,-35] := hm 39 18 _ rfl

private theorem h956 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-138,8,139,140,141] := hm 39 19 _ rfl

private theorem h958 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-42,-139] := hm 39 21 _ rfl

private theorem h959 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-42,-140] := hm 39 22 _ rfl

private theorem h960 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-42,-141] := hm 39 23 _ rfl

private theorem h963 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-40,-138] := hm 40 2 _ rfl

private theorem h973 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-36,-138] := hm 40 12 _ rfl

private theorem h974 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-36,-139] := hm 40 13 _ rfl

private theorem h975 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-36,-140] := hm 40 14 _ rfl

private theorem h976 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-142,9] := hm 40 15 _ rfl

private theorem h978 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [142,-9,-41] := hm 40 17 _ rfl

private theorem h979 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-143,11] := hm 40 18 _ rfl

private theorem h980 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-143,39] := hm 40 19 _ rfl

private theorem h981 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [143,-11,-39] := hm 40 20 _ rfl

private theorem h983 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-144,37] := hm 40 22 _ rfl

private theorem h984 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [144,-13,-37] := hm 40 23 _ rfl

private theorem h985 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-142,10,143,144] := hm 41 0 _ rfl

private theorem h987 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-42,-143] := hm 41 2 _ rfl

private theorem h988 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-42,-144] := hm 41 3 _ rfl

private theorem h989 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-143,12,142,144] := hm 41 4 _ rfl

private theorem h995 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-38,-142] := hm 41 10 _ rfl

private theorem h996 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-38,-143] := hm 41 11 _ rfl

private theorem h997 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-145,11] := hm 41 12 _ rfl

private theorem h999 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [145,-11,-41] := hm 41 14 _ rfl

private theorem h1001 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-146,39] := hm 41 16 _ rfl

private theorem h1002 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [146,-13,-39] := hm 41 17 _ rfl

private theorem h1003 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-145,12,146] := hm 41 18 _ rfl

private theorem h1005 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-42,-146] := hm 41 20 _ rfl

private theorem h1007 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-146,40,145] := hm 41 22 _ rfl

private theorem h1008 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-40,-145] := hm 41 23 _ rfl

private theorem h1011 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [147,-13,-41] := hm 42 2 _ rfl

private theorem h1014 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h1 hm _s0 v0

private theorem h1015 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h7 hm _s0 v0

private theorem h1016 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h10 hm _s0 v0

private theorem h1017 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h23 hm _s0 v0

private theorem h1018 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h27 hm v0 _s0

private theorem h1019 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h45 hm v0 _s0

private theorem h1020 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,45,46,47,48] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 42 := fun arg => h1018 hm arg
  have _s1 : ¬p 48 := fun arg => h1019 hm arg
  exact h47 hm _s0 v0 v1 v2 v3 v4 _s1

private theorem h1021 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1014 hm arg)
  have _s1 : p 14 := Classical.byContradiction (fun arg => h1016 hm arg)
  exact h50 hm v0 _s0 _s1

private theorem h1022 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1014 hm arg)
  exact h55 hm v0 _s0 v1

private theorem h1023 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-3] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1016 hm arg)
  exact h58 hm v0 v1 _s0

private theorem h1024 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h61 hm _s0 v0 v1

private theorem h1025 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-51] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h64 hm v0 _s0 v1

private theorem h1026 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1014 hm arg)
  exact h67 hm v0 _s0 v1

private theorem h1027 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-5] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1016 hm arg)
  exact h73 hm v0 v1 _s0

private theorem h1028 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h76 hm _s0 v0 v1

private theorem h1029 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h77 hm _s0 v0 v1

private theorem h1030 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-53] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h84 hm v0 _s0 v1

private theorem h1031 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-54] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h85 hm v0 _s0 v1

private theorem h1032 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1014 hm arg)
  exact h88 hm v0 _s0 v1

private theorem h1033 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-7] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1016 hm arg)
  exact h97 hm v0 v1 _s0

private theorem h1034 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h100 hm _s0 v0 v1

private theorem h1035 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h101 hm _s0 v0 v1

private theorem h1036 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h102 hm _s0 v0 v1

private theorem h1037 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-56] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h115 hm v0 _s0 v1

private theorem h1038 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-57] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h116 hm v0 _s0 v1

private theorem h1039 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-58] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h117 hm v0 _s0 v1

private theorem h1040 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1014 hm arg)
  exact h120 hm v0 _s0 v1

private theorem h1041 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-9] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1016 hm arg)
  exact h132 hm v0 v1 _s0

private theorem h1042 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h135 hm _s0 v0 v1

private theorem h1043 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h136 hm _s0 v0 v1

private theorem h1044 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h137 hm _s0 v0 v1

private theorem h1045 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h138 hm _s0 v0 v1

private theorem h1046 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-60] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h159 hm v0 _s0 v1

private theorem h1047 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-61] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h160 hm v0 _s0 v1

private theorem h1048 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-62] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h161 hm v0 _s0 v1

private theorem h1049 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-63] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h162 hm v0 _s0 v1

private theorem h1050 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1014 hm arg)
  exact h165 hm v0 _s0 v1

private theorem h1051 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-11] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1016 hm arg)
  exact h180 hm v0 v1 _s0

private theorem h1052 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h183 hm _s0 v0 v1

private theorem h1053 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h184 hm _s0 v0 v1

private theorem h1054 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h185 hm _s0 v0 v1

private theorem h1055 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h186 hm _s0 v0 v1

private theorem h1056 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h187 hm _s0 v0 v1

private theorem h1057 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-65] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h218 hm v0 _s0 v1

private theorem h1058 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-66] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h219 hm v0 _s0 v1

private theorem h1059 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-67] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h220 hm v0 _s0 v1

private theorem h1060 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-68] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h221 hm v0 _s0 v1

private theorem h1061 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-69] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h222 hm v0 _s0 v1

private theorem h1062 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1014 hm arg)
  exact h225 hm v0 _s0 v1

private theorem h1063 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1015 hm arg)
  have _s1 : p 14 := Classical.byContradiction (fun arg => h1016 hm arg)
  exact h243 hm v0 _s0 _s1

private theorem h1064 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h246 hm _s0 v0 v1

private theorem h1065 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h247 hm _s0 v0 v1

private theorem h1066 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h248 hm _s0 v0 v1

private theorem h1067 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h249 hm _s0 v0 v1

private theorem h1068 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h250 hm _s0 v0 v1

private theorem h1069 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 76 := Classical.byContradiction (fun arg => h1063 hm arg)
  exact h251 hm _s0 v0 _s1

private theorem h1070 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26] := by
  intro v0 v1
  have _s0 : p 76 := Classical.byContradiction (fun arg => h1063 hm arg)
  exact h259 hm v0 v1 _s0

private theorem h1071 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24] := by
  intro v0 v1
  have _s0 : p 76 := Classical.byContradiction (fun arg => h1063 hm arg)
  exact h267 hm v0 v1 _s0

private theorem h1072 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22] := by
  intro v0 v1
  have _s0 : p 76 := Classical.byContradiction (fun arg => h1063 hm arg)
  exact h275 hm v0 v1 _s0

private theorem h1073 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20] := by
  intro v0 v1
  have _s0 : p 76 := Classical.byContradiction (fun arg => h1063 hm arg)
  exact h283 hm v0 v1 _s0

private theorem h1074 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18] := by
  intro v0 v1
  have _s0 : p 76 := Classical.byContradiction (fun arg => h1063 hm arg)
  exact h291 hm v0 v1 _s0

private theorem h1075 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h294 hm _s0 _s1 v0

private theorem h1076 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : ¬p 70 := fun arg => h1075 hm arg
  exact h1062 hm _s0 v0

private theorem h1077 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h295 hm _s0 _s1 v0

private theorem h1078 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h296 hm _s0 _s1 v0

private theorem h1079 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h297 hm _s0 _s1 v0

private theorem h1080 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h298 hm _s0 _s1 v0

private theorem h1081 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h299 hm _s0 _s1 v0

private theorem h1082 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1014 hm arg)
  exact h302 hm v0 _s0 v1

private theorem h1083 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h1076 hm arg
  exact h304 hm v0 _s0

private theorem h1084 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-17] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1015 hm arg)
  exact h320 hm v0 _s0 v1

private theorem h1085 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,30,80,81,82,83,84] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 78 := fun arg => h1083 hm arg
  exact h322 hm v0 v1 _s0 v2 v3 v4 v5 v6

private theorem h1086 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h324 hm _s0 v0 v1

private theorem h1087 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h325 hm _s0 v0 v1

private theorem h1088 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h326 hm _s0 v0 v1

private theorem h1089 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h327 hm _s0 v0 v1

private theorem h1090 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-84] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h328 hm _s0 v0 v1

private theorem h1091 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,6,78,81,82,83,84] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 78 := fun arg => h1083 hm arg
  exact h337 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1092 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,26,78,81,82,83,84] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 78 := fun arg => h1083 hm arg
  exact h338 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1093 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,8,78,80,82,83,84] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 78 := fun arg => h1083 hm arg
  exact h345 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1094 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,24,78,80,82,83,84] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 78 := fun arg => h1083 hm arg
  exact h346 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1095 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,10,78,80,81,83,84] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 78 := fun arg => h1083 hm arg
  exact h353 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1096 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,22,78,80,81,83,84] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 78 := fun arg => h1083 hm arg
  exact h354 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1097 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,12,78,80,81,82,84] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 78 := fun arg => h1083 hm arg
  exact h361 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1098 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,20,78,80,81,82,84] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 78 := fun arg => h1083 hm arg
  exact h362 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1099 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,18,78,80,81,82,83] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 78 := fun arg => h1083 hm arg
  exact h370 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-78] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h371 hm _s0 v0 v1

private theorem h1101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-80] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h373 hm _s0 v0 v1

private theorem h1102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-81] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h374 hm _s0 v0 v1

private theorem h1103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-82] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h375 hm _s0 v0 v1

private theorem h1104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-83] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h376 hm _s0 v0 v1

private theorem h1105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1014 hm arg)
  exact h379 hm v0 _s0 v1

private theorem h1106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h1076 hm arg
  exact h384 hm v0 _s0

private theorem h1107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-19] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1015 hm arg)
  exact h397 hm v0 _s0 v1

private theorem h1108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,32,86,88,89,90,91] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 86 := fun arg => h1106 hm arg
  exact h399 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-86] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h400 hm _s0 v0 v1

private theorem h1110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h402 hm _s0 v0 v1

private theorem h1111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-89] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h403 hm _s0 v0 v1

private theorem h1112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-90] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h404 hm _s0 v0 v1

private theorem h1113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-91] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h405 hm _s0 v0 v1

private theorem h1114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,4,85,88,89,90,91] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 86 := fun arg => h1106 hm arg
  exact h406 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,30,85,88,89,90,91] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 86 := fun arg => h1106 hm arg
  exact h407 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,8,85,86,89,90,91] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 86 := fun arg => h1106 hm arg
  exact h422 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,26,85,86,89,90,91] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 86 := fun arg => h1106 hm arg
  exact h423 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,10,85,86,88,90,91] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 86 := fun arg => h1106 hm arg
  exact h430 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,24,85,86,88,90,91] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 86 := fun arg => h1106 hm arg
  exact h431 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,12,85,86,88,89,91] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 86 := fun arg => h1106 hm arg
  exact h438 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,22,85,86,88,89,91] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 86 := fun arg => h1106 hm arg
  exact h439 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,20,85,86,88,89,90] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 86 := fun arg => h1106 hm arg
  exact h447 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-85] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h448 hm _s0 v0 v1

private theorem h1124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-86] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h449 hm _s0 v0 v1

private theorem h1125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-88] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h451 hm _s0 v0 v1

private theorem h1126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-89] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h452 hm _s0 v0 v1

private theorem h1127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-90] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h453 hm _s0 v0 v1

private theorem h1128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1014 hm arg)
  exact h456 hm v0 _s0 v1

private theorem h1129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h1076 hm arg
  exact h464 hm v0 _s0

private theorem h1130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-21] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1015 hm arg)
  exact h474 hm v0 _s0 v1

private theorem h1131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,34,93,94,96,97,98] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 94 := fun arg => h1129 hm arg
  exact h476 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-93] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h477 hm _s0 v0 v1

private theorem h1133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-94] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h478 hm _s0 v0 v1

private theorem h1134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-96] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h480 hm _s0 v0 v1

private theorem h1135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-97] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h481 hm _s0 v0 v1

private theorem h1136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-98] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h482 hm _s0 v0 v1

private theorem h1137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,4,92,94,96,97,98] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 94 := fun arg => h1129 hm arg
  exact h483 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,32,92,94,96,97,98] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 94 := fun arg => h1129 hm arg
  exact h484 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,6,92,93,96,97,98] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 94 := fun arg => h1129 hm arg
  exact h491 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,30,92,93,96,97,98] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 94 := fun arg => h1129 hm arg
  exact h492 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,10,92,93,94,97,98] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 94 := fun arg => h1129 hm arg
  exact h507 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,26,92,93,94,97,98] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 94 := fun arg => h1129 hm arg
  exact h508 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,12,92,93,94,96,98] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 94 := fun arg => h1129 hm arg
  exact h515 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,24,92,93,94,96,98] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 94 := fun arg => h1129 hm arg
  exact h516 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,22,92,93,94,96,97] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 94 := fun arg => h1129 hm arg
  exact h524 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-92] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h525 hm _s0 v0 v1

private theorem h1147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-93] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h526 hm _s0 v0 v1

private theorem h1148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-94] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h527 hm _s0 v0 v1

private theorem h1149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-96] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h529 hm _s0 v0 v1

private theorem h1150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-97] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h530 hm _s0 v0 v1

private theorem h1151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1014 hm arg)
  exact h533 hm v0 _s0 v1

private theorem h1152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h1076 hm arg
  exact h544 hm v0 _s0

private theorem h1153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-23] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1015 hm arg)
  exact h551 hm v0 _s0 v1

private theorem h1154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,36,100,101,102,104,105] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 102 := fun arg => h1152 hm arg
  exact h553 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-100] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h554 hm _s0 v0 v1

private theorem h1156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-101] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h555 hm _s0 v0 v1

private theorem h1157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-102] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h556 hm _s0 v0 v1

private theorem h1158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-104] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h558 hm _s0 v0 v1

private theorem h1159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-105] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h559 hm _s0 v0 v1

private theorem h1160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,4,99,101,102,104,105] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 102 := fun arg => h1152 hm arg
  exact h560 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,34,99,101,102,104,105] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 102 := fun arg => h1152 hm arg
  exact h561 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,6,99,100,102,104,105] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 102 := fun arg => h1152 hm arg
  exact h568 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,32,99,100,102,104,105] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 102 := fun arg => h1152 hm arg
  exact h569 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,8,99,100,101,104,105] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 102 := fun arg => h1152 hm arg
  exact h576 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,30,99,100,101,104,105] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 102 := fun arg => h1152 hm arg
  exact h577 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,12,99,100,101,102,105] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 102 := fun arg => h1152 hm arg
  exact h592 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,26,99,100,101,102,105] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 102 := fun arg => h1152 hm arg
  exact h593 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,24,99,100,101,102,104] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 102 := fun arg => h1152 hm arg
  exact h601 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-99] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h602 hm _s0 v0 v1

private theorem h1170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-100] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h603 hm _s0 v0 v1

private theorem h1171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-101] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h604 hm _s0 v0 v1

private theorem h1172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-102] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h605 hm _s0 v0 v1

private theorem h1173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-104] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h607 hm _s0 v0 v1

private theorem h1174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-37] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1014 hm arg)
  exact h610 hm v0 _s0 v1

private theorem h1175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h1076 hm arg
  exact h624 hm v0 _s0

private theorem h1176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-25] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1015 hm arg)
  exact h628 hm v0 _s0 v1

private theorem h1177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,38,107,108,109,110,112] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 110 := fun arg => h1175 hm arg
  exact h630 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-107] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h631 hm _s0 v0 v1

private theorem h1179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-108] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h632 hm _s0 v0 v1

private theorem h1180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-109] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h633 hm _s0 v0 v1

private theorem h1181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-110] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h634 hm _s0 v0 v1

private theorem h1182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-112] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h636 hm _s0 v0 v1

private theorem h1183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,4,106,108,109,110,112] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 110 := fun arg => h1175 hm arg
  exact h637 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,36,106,108,109,110,112] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 110 := fun arg => h1175 hm arg
  exact h638 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,6,106,107,109,110,112] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 110 := fun arg => h1175 hm arg
  exact h645 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,34,106,107,109,110,112] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 110 := fun arg => h1175 hm arg
  exact h646 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,8,106,107,108,110,112] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 110 := fun arg => h1175 hm arg
  exact h653 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,32,106,107,108,110,112] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 110 := fun arg => h1175 hm arg
  exact h654 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,10,106,107,108,109,112] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 110 := fun arg => h1175 hm arg
  exact h661 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,30,106,107,108,109,112] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 110 := fun arg => h1175 hm arg
  exact h662 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,26,106,107,108,109,110] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 110 := fun arg => h1175 hm arg
  exact h678 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-106] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h679 hm _s0 v0 v1

private theorem h1193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-107] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h680 hm _s0 v0 v1

private theorem h1194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-108] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h681 hm _s0 v0 v1

private theorem h1195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-109] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h682 hm _s0 v0 v1

private theorem h1196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-110] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h683 hm _s0 v0 v1

private theorem h1197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-39] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1014 hm arg)
  exact h687 hm v0 _s0 v1

private theorem h1198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h1076 hm arg
  exact h704 hm v0 _s0

private theorem h1199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,40,114,115,116,117,118] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 118 := fun arg => h1198 hm arg
  exact h707 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-114] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h708 hm _s0 v0 v1

private theorem h1201 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-115] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h709 hm _s0 v0 v1

private theorem h1202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-116] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h710 hm _s0 v0 v1

private theorem h1203 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-117] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h711 hm _s0 v0 v1

private theorem h1204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-118] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h712 hm _s0 v0 v1

private theorem h1205 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,4,113,115,116,117,118] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 118 := fun arg => h1198 hm arg
  exact h714 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1206 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,38,113,115,116,117,118] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 118 := fun arg => h1198 hm arg
  exact h715 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,6,113,114,116,117,118] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 118 := fun arg => h1198 hm arg
  exact h722 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,36,113,114,116,117,118] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 118 := fun arg => h1198 hm arg
  exact h723 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,8,113,114,115,117,118] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 118 := fun arg => h1198 hm arg
  exact h730 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,34,113,114,115,117,118] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 118 := fun arg => h1198 hm arg
  exact h731 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,10,113,114,115,116,118] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 118 := fun arg => h1198 hm arg
  exact h738 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,32,113,114,115,116,118] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 118 := fun arg => h1198 hm arg
  exact h739 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,12,113,114,115,116,117] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 118 := fun arg => h1198 hm arg
  exact h746 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,30,113,114,115,116,117] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 118 := fun arg => h1198 hm arg
  exact h747 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1014 hm arg)
  have _s1 : p 40 := Classical.byContradiction (fun arg => h1017 hm arg)
  exact h764 hm v0 _s0 _s1

private theorem h1216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [126,-29] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1015 hm arg)
  exact h782 hm v0 _s0 v1

private theorem h1217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h785 hm _s0 _s1 v0

private theorem h1218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h786 hm _s0 _s1 v0

private theorem h1219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h787 hm _s0 _s1 v0

private theorem h1220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h788 hm _s0 _s1 v0

private theorem h1221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h789 hm _s0 _s1 v0

private theorem h1222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h790 hm _s0 _s1 v0

private theorem h1223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : ¬p 125 := fun arg => h1222 hm arg
  exact h1216 hm _s0 v0

private theorem h1224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h1223 hm arg
  exact h17 hm v0 _s0

private theorem h1225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h1223 hm arg
  exact h301 hm v0 _s0

private theorem h1226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h1223 hm arg
  exact h381 hm v0 _s0

private theorem h1227 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h1223 hm arg
  exact h461 hm v0 _s0

private theorem h1228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h1223 hm arg
  exact h541 hm v0 _s0

private theorem h1229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h1223 hm arg
  exact h621 hm v0 _s0

private theorem h1230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h1223 hm arg
  exact h701 hm v0 _s0

private theorem h1231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40] := by
  intro v0 v1
  have _s0 : p 119 := Classical.byContradiction (fun arg => h1215 hm arg)
  exact h793 hm v0 v1 _s0

private theorem h1232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38] := by
  intro v0 v1
  have _s0 : p 119 := Classical.byContradiction (fun arg => h1215 hm arg)
  exact h801 hm v0 v1 _s0

private theorem h1233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36] := by
  intro v0 v1
  have _s0 : p 119 := Classical.byContradiction (fun arg => h1215 hm arg)
  exact h809 hm v0 v1 _s0

private theorem h1234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34] := by
  intro v0 v1
  have _s0 : p 119 := Classical.byContradiction (fun arg => h1215 hm arg)
  exact h817 hm v0 v1 _s0

private theorem h1235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32] := by
  intro v0 v1
  have _s0 : p 119 := Classical.byContradiction (fun arg => h1215 hm arg)
  exact h825 hm v0 v1 _s0

private theorem h1236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [127,-3] := by
  intro v0 v1
  have _s0 : p 40 := Classical.byContradiction (fun arg => h1017 hm arg)
  exact h841 hm v0 v1 _s0

private theorem h1237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132,-31] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1015 hm arg)
  exact h856 hm v0 _s0 v1

private theorem h1238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-128] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h859 hm v0 _s0 v1

private theorem h1239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-129] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h860 hm v0 _s0 v1

private theorem h1240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-130] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h861 hm v0 _s0 v1

private theorem h1241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-131] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h862 hm v0 _s0 v1

private theorem h1242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-132] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h863 hm v0 _s0 v1

private theorem h1243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-127] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h894 hm _s0 v0 v1

private theorem h1244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-128] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h895 hm _s0 v0 v1

private theorem h1245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-129] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h896 hm _s0 v0 v1

private theorem h1246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-130] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h897 hm _s0 v0 v1

private theorem h1247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-131] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h898 hm _s0 v0 v1

private theorem h1248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [133,-5] := by
  intro v0 v1
  have _s0 : p 40 := Classical.byContradiction (fun arg => h1017 hm arg)
  exact h901 hm v0 v1 _s0

private theorem h1249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [137,-33] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1015 hm arg)
  exact h913 hm v0 _s0 v1

private theorem h1250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-134] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h916 hm v0 _s0 v1

private theorem h1251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-135] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h917 hm v0 _s0 v1

private theorem h1252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-136] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h918 hm v0 _s0 v1

private theorem h1253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-137] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h919 hm v0 _s0 v1

private theorem h1254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-133] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h940 hm _s0 v0 v1

private theorem h1255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-134] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h941 hm _s0 v0 v1

private theorem h1256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-135] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h942 hm _s0 v0 v1

private theorem h1257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-136] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h943 hm _s0 v0 v1

private theorem h1258 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [138,-7] := by
  intro v0 v1
  have _s0 : p 40 := Classical.byContradiction (fun arg => h1017 hm arg)
  exact h946 hm v0 v1 _s0

private theorem h1259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [141,-35] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1015 hm arg)
  exact h955 hm v0 _s0 v1

private theorem h1260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-139] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h958 hm v0 _s0 v1

private theorem h1261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-140] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h959 hm v0 _s0 v1

private theorem h1262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-141] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h960 hm v0 _s0 v1

private theorem h1263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-138] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h973 hm _s0 v0 v1

private theorem h1264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-139] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h974 hm _s0 v0 v1

private theorem h1265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-140] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h975 hm _s0 v0 v1

private theorem h1266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [142,-9] := by
  intro v0 v1
  have _s0 : p 40 := Classical.byContradiction (fun arg => h1017 hm arg)
  exact h978 hm v0 v1 _s0

private theorem h1267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [144,-37] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1015 hm arg)
  exact h984 hm v0 _s0 v1

private theorem h1268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-143] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h987 hm v0 _s0 v1

private theorem h1269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-144] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h988 hm v0 _s0 v1

private theorem h1270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-142] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h995 hm _s0 v0 v1

private theorem h1271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-143] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h996 hm _s0 v0 v1

private theorem h1272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [145,-11] := by
  intro v0 v1
  have _s0 : p 40 := Classical.byContradiction (fun arg => h1017 hm arg)
  exact h999 hm v0 v1 _s0

private theorem h1273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [146,-39] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1015 hm arg)
  exact h1002 hm v0 _s0 v1

private theorem h1274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-146] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h1005 hm v0 _s0 v1

private theorem h1275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-145] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h1008 hm _s0 v0 v1

private theorem h1276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [147] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1015 hm arg)
  have _s1 : p 40 := Classical.byContradiction (fun arg => h1017 hm arg)
  exact h1011 hm v0 _s0 _s1

private theorem h1277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,-145,-39] := by
  intro v0 v1 v2
  have _s0 : ¬p 120 := fun arg => h1217 hm arg
  have _s1 : ¬p 75 := fun arg => h1081 hm arg
  have _s2 : ¬p 124 := fun arg => h1221 hm arg
  have _s3 : ¬p 121 := fun arg => h1218 hm arg
  have _s4 : ¬p 117 := fun arg => h1230 hm arg
  have _s5 : ¬p 73 := fun arg => h1079 hm arg
  have _s6 : p 10 := Classical.byContradiction (fun arg => h997 hm v1 arg)
  have _s7 : ¬p 30 := fun arg => h779 hm _s2 _s6 arg
  have _s8 : ¬p 116 := fun arg => h698 hm arg _s7
  have _s9 : ¬p 16 := fun arg => h240 hm _s1 _s6 arg
  have _s10 : ¬p 57 := fun arg => h93 hm arg _s9
  have _s11 : ¬p 39 := fun arg => h1275 hm arg v1
  have _s12 : ¬p 2 := fun arg => h767 hm _s0 arg v2
  have _s13 : ¬p 113 := fun arg => h688 hm arg _s12
  have _s14 : ¬p 56 := fun arg => h89 hm arg _s12
  have _s15 : p 112 := Classical.byContradiction (fun arg => h1197 hm arg v2)
  have _s16 : ¬p 4 := fun arg => h770 hm _s3 arg v0
  have _s17 : p 139 := Classical.byContradiction (fun arg => h952 hm arg _s6 v0)
  have _s18 : ¬p 114 := fun arg => h691 hm arg _s16
  have _s19 : ¬p 7 := fun arg => h1261 hm arg _s17
  have _s20 : p 115 := Classical.byContradiction (fun arg => h1199 hm _s15 _s11 _s13 _s18 arg _s8 _s4)
  have _s21 : p 6 := Classical.byContradiction (fun arg => h694 hm _s20 arg)
  have _s22 : p 58 := Classical.byContradiction (fun arg => h1033 hm arg _s21)
  have _s23 : ¬p 20 := fun arg => h234 hm _s5 _s21 arg
  have _s24 : p 55 := Classical.byContradiction (fun arg => h113 hm _s22 _s19 arg _s14 _s10)
  exact h87 hm _s24 _s23

private theorem h1278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-145,-146] := by
  intro v0 v1
  have _s0 : ¬p 120 := fun arg => h1217 hm arg
  have _s1 : ¬p 75 := fun arg => h1081 hm arg
  have _s2 : ¬p 124 := fun arg => h1221 hm arg
  have _s3 : ¬p 74 := fun arg => h1080 hm arg
  have _s4 : ¬p 123 := fun arg => h1220 hm arg
  have _s5 : ¬p 117 := fun arg => h1230 hm arg
  have _s6 : ¬p 72 := fun arg => h1078 hm arg
  have _s7 : p 38 := Classical.byContradiction (fun arg => h1001 hm v1 arg)
  have _s8 : ¬p 2 := fun arg => h767 hm _s0 arg _s7
  have _s9 : ¬p 113 := fun arg => h688 hm arg _s8
  have _s10 : ¬p 60 := fun arg => h121 hm arg _s8
  have _s11 : p 112 := Classical.byContradiction (fun arg => h1197 hm arg _s7)
  have _s12 : ¬p 11 := fun arg => h1274 hm arg v1
  have _s13 : p 10 := Classical.byContradiction (fun arg => h997 hm v0 arg)
  have _s14 : ¬p 39 := fun arg => h1275 hm arg v0
  have _s15 : ¬p 16 := fun arg => h240 hm _s1 _s13 arg
  have _s16 : ¬p 30 := fun arg => h779 hm _s2 _s13 arg
  have _s17 : p 142 := Classical.byContradiction (fun arg => h981 hm arg _s13 _s7)
  have _s18 : ¬p 62 := fun arg => h128 hm arg _s15
  have _s19 : ¬p 116 := fun arg => h698 hm arg _s16
  have _s20 : ¬p 9 := fun arg => h1268 hm arg _s17
  have _s21 : ¬p 36 := fun arg => h1277 hm arg v0 _s7
  have _s22 : ¬p 143 := fun arg => h983 hm arg _s21
  have _s23 : p 141 := Classical.byContradiction (fun arg => h989 hm _s17 _s12 arg _s22)
  have _s24 : p 8 := Classical.byContradiction (fun arg => h976 hm _s23 arg)
  have _s25 : p 63 := Classical.byContradiction (fun arg => h1041 hm arg _s24)
  have _s26 : ¬p 18 := fun arg => h237 hm _s3 _s24 arg
  have _s27 : ¬p 32 := fun arg => h776 hm _s4 _s24 arg
  have _s28 : ¬p 61 := fun arg => h125 hm arg _s26
  have _s29 : ¬p 115 := fun arg => h695 hm arg _s27
  have _s30 : p 59 := Classical.byContradiction (fun arg => h157 hm _s25 _s20 arg _s10 _s28 _s18)
  have _s31 : p 114 := Classical.byContradiction (fun arg => h1199 hm _s11 _s14 _s9 arg _s29 _s19 _s5)
  have _s32 : p 22 := Classical.byContradiction (fun arg => h119 hm _s30 arg)
  have _s33 : p 4 := Classical.byContradiction (fun arg => h691 hm _s31 arg)
  exact h231 hm _s6 _s33 _s32

private theorem h1279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,144,143] := by
  intro v0 v1 v2
  have _s0 : p 8 := Classical.byContradiction (fun arg => h38 hm v0 arg)
  have _s1 : ¬p 9 := fun arg => h39 hm v0 arg
  have _s2 : p 141 := Classical.byContradiction (fun arg => h1266 hm arg _s0)
  exact h985 hm _s2 _s1 v2 v1

private theorem h1280 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-142,144,-146] := by
  intro v0 v1 v2
  have _s0 : ¬p 120 := fun arg => h1217 hm arg
  have _s1 : ¬p 74 := fun arg => h1080 hm arg
  have _s2 : ¬p 144 := fun arg => h1278 hm arg v2
  have _s3 : ¬p 10 := fun arg => h1272 hm _s2 arg
  have _s4 : ¬p 142 := fun arg => h979 hm arg _s3
  have _s5 : ¬p 46 := fun arg => h1279 hm arg v1 _s4
  have _s6 : ¬p 47 := fun arg => h41 hm arg _s3
  have _s7 : p 39 := Classical.byContradiction (fun arg => h1007 hm v2 arg _s2)
  have _s8 : p 38 := Classical.byContradiction (fun arg => h1001 hm v2 arg)
  have _s9 : ¬p 2 := fun arg => h767 hm _s0 arg _s8
  have _s10 : ¬p 53 := fun arg => h68 hm arg _s9
  have _s11 : ¬p 43 := fun arg => h29 hm arg _s9
  have _s12 : p 8 := Classical.byContradiction (fun arg => h976 hm v0 arg)
  have _s13 : p 9 := Classical.byContradiction (fun arg => h985 hm v0 arg _s4 v1)
  have _s14 : ¬p 18 := fun arg => h237 hm _s1 _s12 arg
  have _s15 : ¬p 137 := fun arg => h963 hm _s13 _s7 arg
  have _s16 : ¬p 52 := fun arg => h66 hm arg _s14
  have _s17 : ¬p 6 := fun arg => h1258 hm _s15 arg
  have _s18 : ¬p 45 := fun arg => h35 hm arg _s17
  have _s19 : p 44 := Classical.byContradiction (fun arg => h1020 hm _s11 arg _s18 _s5 _s6)
  have _s20 : p 4 := Classical.byContradiction (fun arg => h32 hm _s19 arg)
  have _s21 : ¬p 5 := fun arg => h33 hm _s19 arg
  have _s22 : p 54 := Classical.byContradiction (fun arg => h1027 hm arg _s20)
  exact h82 hm _s22 _s21 _s16 _s10

private theorem h1281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,144,-146] := by
  intro v0 v1 v2
  have _s0 : ¬p 120 := fun arg => h1217 hm arg
  have _s1 : ¬p 72 := fun arg => h1078 hm arg
  have _s2 : ¬p 101 := fun arg => h1228 hm arg
  have _s3 : ¬p 141 := fun arg => h1280 hm arg v1 v2
  have _s4 : ¬p 8 := fun arg => h1266 hm _s3 arg
  have _s5 : ¬p 129 := fun arg => h848 hm arg _s4
  have _s6 : ¬p 36 := fun arg => h1267 hm v1 arg
  have _s7 : ¬p 128 := fun arg => h846 hm arg _s6
  have _s8 : ¬p 144 := fun arg => h1278 hm arg v2
  have _s9 : p 39 := Classical.byContradiction (fun arg => h1007 hm v2 arg _s8)
  have _s10 : ¬p 114 := fun arg => h1201 hm _s9 arg
  have _s11 : ¬p 10 := fun arg => h1272 hm _s8 arg
  have _s12 : ¬p 130 := fun arg => h851 hm arg _s11
  have _s13 : ¬p 103 := fun arg => h546 hm arg _s11
  have _s14 : p 38 := Classical.byContradiction (fun arg => h1001 hm v2 arg)
  have _s15 : ¬p 2 := fun arg => h767 hm _s0 arg _s14
  have _s16 : ¬p 126 := fun arg => h839 hm arg _s15
  have _s17 : ¬p 99 := fun arg => h534 hm arg _s15
  have _s18 : p 4 := Classical.byContradiction (fun arg => h32 hm v0 arg)
  have _s19 : ¬p 5 := fun arg => h33 hm v0 arg
  have _s20 : ¬p 22 := fun arg => h231 hm _s1 _s18 arg
  have _s21 : p 127 := Classical.byContradiction (fun arg => h844 hm arg _s18 _s14)
  have _s22 : ¬p 34 := fun arg => h693 hm _s10 _s18 arg
  have _s23 : ¬p 104 := fun arg => h550 hm arg _s20
  have _s24 : ¬p 31 := fun arg => h1244 hm arg _s21
  have _s25 : p 131 := Classical.byContradiction (fun arg => h864 hm _s21 _s19 _s16 _s7 _s5 _s12 arg)
  have _s26 : ¬p 98 := fun arg => h532 hm arg _s22
  have _s27 : p 30 := Classical.byContradiction (fun arg => h855 hm _s25 arg)
  have _s28 : ¬p 100 := fun arg => h1163 hm arg _s24 _s26 _s17 _s2 _s13 _s23
  exact h539 hm _s28 _s18 _s27

private theorem h1282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [144,-146] := by
  intro v0 v1
  have _s0 : ¬p 120 := fun arg => h1217 hm arg
  have _s1 : ¬p 122 := fun arg => h1219 hm arg
  have _s2 : ¬p 144 := fun arg => h1278 hm arg v1
  have _s3 : ¬p 10 := fun arg => h1272 hm _s2 arg
  have _s4 : ¬p 142 := fun arg => h979 hm arg _s3
  have _s5 : ¬p 139 := fun arg => h950 hm arg _s3
  have _s6 : ¬p 47 := fun arg => h41 hm arg _s3
  have _s7 : p 38 := Classical.byContradiction (fun arg => h1001 hm v1 arg)
  have _s8 : ¬p 2 := fun arg => h767 hm _s0 arg _s7
  have _s9 : ¬p 43 := fun arg => h29 hm arg _s8
  have _s10 : ¬p 46 := fun arg => h1279 hm arg v0 _s4
  have _s11 : ¬p 141 := fun arg => h1280 hm arg v0 v1
  have _s12 : ¬p 8 := fun arg => h1266 hm _s11 arg
  have _s13 : ¬p 138 := fun arg => h947 hm arg _s12
  have _s14 : ¬p 44 := fun arg => h1281 hm arg v0 v1
  have _s15 : p 45 := Classical.byContradiction (fun arg => h1020 hm _s9 _s14 arg _s10 _s6)
  have _s16 : p 6 := Classical.byContradiction (fun arg => h35 hm _s15 arg)
  have _s17 : ¬p 7 := fun arg => h36 hm _s15 arg
  have _s18 : ¬p 34 := fun arg => h773 hm _s1 _s16 arg
  have _s19 : p 137 := Classical.byContradiction (fun arg => h1258 hm arg _s16)
  have _s20 : ¬p 140 := fun arg => h954 hm arg _s18
  exact h956 hm _s19 _s17 _s13 _s5 _s20

private theorem h1283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-146] := by
  intro v0 v1
  have _s0 : ¬p 120 := fun arg => h1217 hm arg
  have _s1 : ¬p 121 := fun arg => h1218 hm arg
  have _s2 : ¬p 73 := fun arg => h1079 hm arg
  have _s3 : p 143 := Classical.byContradiction (fun arg => h1282 hm arg v1)
  have _s4 : p 36 := Classical.byContradiction (fun arg => h983 hm _s3 arg)
  have _s5 : ¬p 4 := fun arg => h770 hm _s1 arg _s4
  have _s6 : ¬p 57 := fun arg => h92 hm arg _s5
  have _s7 : p 38 := Classical.byContradiction (fun arg => h1001 hm v1 arg)
  have _s8 : ¬p 2 := fun arg => h767 hm _s0 arg _s7
  have _s9 : ¬p 56 := fun arg => h89 hm arg _s8
  have _s10 : p 6 := Classical.byContradiction (fun arg => h35 hm v0 arg)
  have _s11 : ¬p 7 := fun arg => h36 hm v0 arg
  have _s12 : p 58 := Classical.byContradiction (fun arg => h1033 hm arg _s10)
  have _s13 : ¬p 20 := fun arg => h234 hm _s2 _s10 arg
  have _s14 : p 55 := Classical.byContradiction (fun arg => h113 hm _s12 _s11 arg _s9 _s6)
  exact h87 hm _s14 _s13

private theorem h1284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-146] := by
  intro v0
  have _s0 : ¬p 120 := fun arg => h1217 hm arg
  have _s1 : ¬p 121 := fun arg => h1218 hm arg
  have _s2 : ¬p 123 := fun arg => h1220 hm arg
  have _s3 : p 38 := Classical.byContradiction (fun arg => h1001 hm v0 arg)
  have _s4 : ¬p 2 := fun arg => h767 hm _s0 arg _s3
  have _s5 : ¬p 43 := fun arg => h29 hm arg _s4
  have _s6 : ¬p 144 := fun arg => h1278 hm arg v0
  have _s7 : ¬p 10 := fun arg => h1272 hm _s6 arg
  have _s8 : p 39 := Classical.byContradiction (fun arg => h1007 hm v0 arg _s6)
  have _s9 : ¬p 47 := fun arg => h41 hm arg _s7
  have _s10 : ¬p 135 := fun arg => h908 hm arg _s7
  have _s11 : p 143 := Classical.byContradiction (fun arg => h1282 hm arg v0)
  have _s12 : p 36 := Classical.byContradiction (fun arg => h983 hm _s11 arg)
  have _s13 : ¬p 9 := fun arg => h1269 hm arg _s11
  have _s14 : ¬p 4 := fun arg => h770 hm _s1 arg _s12
  have _s15 : ¬p 44 := fun arg => h32 hm arg _s14
  have _s16 : ¬p 132 := fun arg => h899 hm arg _s14
  have _s17 : ¬p 45 := fun arg => h1283 hm arg v0
  have _s18 : p 46 := Classical.byContradiction (fun arg => h1020 hm _s5 _s15 _s17 arg _s9)
  have _s19 : p 8 := Classical.byContradiction (fun arg => h38 hm _s18 arg)
  have _s20 : ¬p 32 := fun arg => h776 hm _s2 _s19 arg
  have _s21 : p 134 := Classical.byContradiction (fun arg => h907 hm arg _s19 _s12)
  have _s22 : ¬p 136 := fun arg => h912 hm arg _s20
  have _s23 : p 133 := Classical.byContradiction (fun arg => h926 hm _s21 _s13 _s16 arg _s10 _s22)
  have _s24 : ¬p 7 := fun arg => h923 hm arg _s8 _s21
  have _s25 : p 6 := Classical.byContradiction (fun arg => h902 hm _s23 arg)
  exact h37 hm _s17 _s25 _s24

private theorem h1285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : ¬p 145 := fun arg => h1284 hm arg
  exact h1273 hm _s0 v0

private theorem h1286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1285 hm arg
  exact h22 hm v0 _s0

private theorem h1287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1285 hm arg
  exact h686 hm v0 _s0

private theorem h1288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1285 hm arg
  exact h843 hm v0 _s0

private theorem h1289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1285 hm arg
  exact h903 hm v0 _s0

private theorem h1290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-139] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1285 hm arg
  exact h948 hm v0 _s0

private theorem h1291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-143] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1285 hm arg
  exact h980 hm v0 _s0

private theorem h1292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,48] := by
  intro v0 v1
  have _s0 : ¬p 142 := fun arg => h1291 hm arg
  have _s1 : ¬p 123 := fun arg => h1220 hm arg
  have _s2 : ¬p 121 := fun arg => h1218 hm arg
  have _s3 : ¬p 133 := fun arg => h1289 hm arg
  have _s4 : ¬p 75 := fun arg => h1081 hm arg
  have _s5 : ¬p 124 := fun arg => h1221 hm arg
  have _s6 : ¬p 122 := fun arg => h1219 hm arg
  have _s7 : ¬p 127 := fun arg => h1288 hm arg
  have _s8 : p 8 := Classical.byContradiction (fun arg => h38 hm v0 arg)
  have _s9 : ¬p 9 := fun arg => h39 hm v0 arg
  have _s10 : p 143 := Classical.byContradiction (fun arg => h1279 hm v0 arg _s0)
  have _s11 : ¬p 32 := fun arg => h776 hm _s1 _s8 arg
  have _s12 : p 36 := Classical.byContradiction (fun arg => h983 hm _s10 arg)
  have _s13 : ¬p 130 := fun arg => h852 hm arg _s11
  have _s14 : ¬p 136 := fun arg => h912 hm arg _s11
  have _s15 : ¬p 4 := fun arg => h770 hm _s2 arg _s12
  have _s16 : p 134 := Classical.byContradiction (fun arg => h907 hm arg _s8 _s12)
  have _s17 : ¬p 132 := fun arg => h899 hm arg _s15
  have _s18 : p 135 := Classical.byContradiction (fun arg => h926 hm _s16 _s9 _s17 _s3 arg _s14)
  have _s19 : p 10 := Classical.byContradiction (fun arg => h908 hm _s18 arg)
  have _s20 : p 34 := Classical.byContradiction (fun arg => h909 hm _s18 arg)
  have _s21 : p 11 := Classical.byContradiction (fun arg => h43 hm v1 _s19 arg)
  have _s22 : ¬p 16 := fun arg => h240 hm _s4 _s19 arg
  have _s23 : ¬p 30 := fun arg => h779 hm _s5 _s19 arg
  have _s24 : ¬p 6 := fun arg => h773 hm _s6 arg _s20
  have _s25 : p 129 := Classical.byContradiction (fun arg => h850 hm arg _s8 _s20)
  have _s26 : ¬p 35 := fun arg => h936 hm _s21 arg _s16
  have _s27 : ¬p 50 := fun arg => h54 hm arg _s22
  have _s28 : ¬p 131 := fun arg => h855 hm arg _s23
  have _s29 : ¬p 128 := fun arg => h845 hm arg _s24
  have _s30 : ¬p 3 := fun arg => h1240 hm arg _s25
  have _s31 : p 126 := Classical.byContradiction (fun arg => h879 hm _s25 _s26 arg _s7 _s29 _s13 _s28)
  have _s32 : ¬p 51 := fun arg => h62 hm arg _s30 _s27
  have _s33 : p 2 := Classical.byContradiction (fun arg => h839 hm _s31 arg)
  exact h1023 hm _s32 _s33

private theorem h1293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-144,7,48] := by
  intro v0 v1 v2
  have _s0 : ¬p 121 := fun arg => h1218 hm arg
  have _s1 : ¬p 117 := fun arg => h1230 hm arg
  have _s2 : ¬p 112 := fun arg => h1287 hm arg
  have _s3 : ¬p 115 := fun arg => h694 hm arg v1
  have _s4 : ¬p 45 := fun arg => h35 hm arg v1
  have _s5 : ¬p 46 := fun arg => h1292 hm arg v2
  have _s6 : p 36 := Classical.byContradiction (fun arg => h983 hm v0 arg)
  have _s7 : ¬p 9 := fun arg => h1269 hm arg v0
  have _s8 : ¬p 4 := fun arg => h770 hm _s0 arg _s6
  have _s9 : ¬p 8 := fun arg => h40 hm _s5 arg _s7
  have _s10 : ¬p 44 := fun arg => h32 hm arg _s8
  have _s11 : ¬p 114 := fun arg => h691 hm arg _s8
  have _s12 : ¬p 116 := fun arg => h697 hm arg _s9
  have _s13 : p 43 := Classical.byContradiction (fun arg => h1020 hm arg _s10 _s4 _s5 v2)
  have _s14 : p 2 := Classical.byContradiction (fun arg => h29 hm _s13 arg)
  have _s15 : ¬p 3 := fun arg => h30 hm _s13 arg
  have _s16 : p 113 := Classical.byContradiction (fun arg => h690 hm arg _s14 _s6)
  exact h1205 hm _s16 _s15 _s2 _s11 _s3 _s12 _s1

private theorem h1294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5,82,7,48] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 75 := fun arg => h1081 hm arg
  have _s1 : ¬p 77 := fun arg => h1225 hm arg
  have _s2 : ¬p 80 := fun arg => h309 hm arg v2
  have _s3 : ¬p 45 := fun arg => h35 hm arg v2
  have _s4 : ¬p 46 := fun arg => h1292 hm arg v3
  have _s5 : ¬p 44 := fun arg => h32 hm arg v0
  have _s6 : ¬p 79 := fun arg => h306 hm arg v0
  have _s7 : p 43 := Classical.byContradiction (fun arg => h1020 hm arg _s5 _s3 _s4 v3)
  have _s8 : p 2 := Classical.byContradiction (fun arg => h29 hm _s7 arg)
  have _s9 : ¬p 3 := fun arg => h30 hm _s7 arg
  have _s10 : p 51 := Classical.byContradiction (fun arg => h1023 hm arg _s8)
  have _s11 : ¬p 17 := fun arg => h1024 hm arg _s10
  have _s12 : p 50 := Classical.byContradiction (fun arg => h62 hm _s10 _s9 arg)
  have _s13 : p 16 := Classical.byContradiction (fun arg => h54 hm _s12 arg)
  have _s14 : ¬p 10 := fun arg => h240 hm _s0 arg _s13
  have _s15 : p 83 := Classical.byContradiction (fun arg => h1084 hm arg _s13)
  have _s16 : ¬p 82 := fun arg => h315 hm arg _s14
  exact h1099 hm _s15 _s11 _s1 _s6 _s2 v1 _s16

private theorem h1295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-3,4,82,81] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 71 := fun arg => h1077 hm arg
  have _s1 : ¬p 75 := fun arg => h1081 hm arg
  have _s2 : ¬p 77 := fun arg => h1225 hm arg
  have _s3 : p 51 := Classical.byContradiction (fun arg => h1023 hm arg v0)
  have _s4 : ¬p 24 := fun arg => h228 hm _s0 v0 arg
  have _s5 : ¬p 17 := fun arg => h1024 hm arg _s3
  have _s6 : p 50 := Classical.byContradiction (fun arg => h62 hm _s3 v1 arg)
  have _s7 : ¬p 79 := fun arg => h307 hm arg _s4
  have _s8 : p 16 := Classical.byContradiction (fun arg => h54 hm _s6 arg)
  have _s9 : ¬p 10 := fun arg => h240 hm _s1 arg _s8
  have _s10 : p 83 := Classical.byContradiction (fun arg => h1084 hm arg _s8)
  have _s11 : ¬p 82 := fun arg => h315 hm arg _s9
  exact h1099 hm _s10 _s5 _s2 _s7 v3 v2 _s11

private theorem h1296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3,9,7,48] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 72 := fun arg => h1078 hm arg
  have _s1 : ¬p 81 := fun arg => h312 hm arg v1
  have _s2 : p 4 := Classical.byContradiction (fun arg => h1294 hm arg _s1 v2 v3)
  have _s3 : ¬p 22 := fun arg => h231 hm _s0 _s2 arg
  have _s4 : ¬p 59 := fun arg => h119 hm arg _s3
  have _s5 : p 54 := Classical.byContradiction (fun arg => h1027 hm arg _s2)
  have _s6 : ¬p 19 := fun arg => h1029 hm arg _s5
  have _s7 : ¬p 63 := fun arg => h130 hm arg v1
  have _s8 : ¬p 62 := fun arg => h127 hm arg v2
  have _s9 : ¬p 45 := fun arg => h35 hm arg v2
  have _s10 : ¬p 46 := fun arg => h1292 hm arg v3
  have _s11 : ¬p 43 := fun arg => h29 hm arg v0
  have _s12 : ¬p 53 := fun arg => h68 hm arg v0
  have _s13 : ¬p 60 := fun arg => h121 hm arg v0
  have _s14 : p 44 := Classical.byContradiction (fun arg => h1020 hm _s11 arg _s9 _s10 v3)
  have _s15 : ¬p 61 := fun arg => h146 hm arg _s6 _s4 _s13 _s8 _s7
  have _s16 : ¬p 5 := fun arg => h33 hm _s14 arg
  have _s17 : ¬p 18 := fun arg => h126 hm _s15 _s2 arg
  have _s18 : p 52 := Classical.byContradiction (fun arg => h82 hm _s5 _s16 arg _s12)
  exact h66 hm _s18 _s17

private theorem h1297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9,7,48] := by
  intro v0 v1 v2
  have _s0 : ¬p 71 := fun arg => h1077 hm arg
  have _s1 : ¬p 77 := fun arg => h1225 hm arg
  have _s2 : ¬p 85 := fun arg => h1226 hm arg
  have _s3 : ¬p 87 := fun arg => h386 hm arg v1
  have _s4 : ¬p 80 := fun arg => h309 hm arg v1
  have _s5 : ¬p 45 := fun arg => h35 hm arg v1
  have _s6 : ¬p 46 := fun arg => h1292 hm arg v2
  have _s7 : ¬p 81 := fun arg => h312 hm arg v0
  have _s8 : ¬p 88 := fun arg => h389 hm arg v0
  have _s9 : p 4 := Classical.byContradiction (fun arg => h1294 hm arg _s7 v1 v2)
  have _s10 : p 54 := Classical.byContradiction (fun arg => h1027 hm arg _s9)
  have _s11 : ¬p 19 := fun arg => h1029 hm arg _s10
  have _s12 : p 2 := Classical.byContradiction (fun arg => h1296 hm arg v0 v1 v2)
  have _s13 : ¬p 24 := fun arg => h228 hm _s0 _s12 arg
  have _s14 : p 3 := Classical.byContradiction (fun arg => h1295 hm _s12 arg _s7 _s4)
  have _s15 : ¬p 79 := fun arg => h307 hm arg _s13
  have _s16 : ¬p 43 := fun arg => h30 hm arg _s14
  have _s17 : ¬p 50 := fun arg => h1025 hm _s14 arg
  have _s18 : ¬p 131 := fun arg => h1242 hm _s14 arg
  have _s19 : p 44 := Classical.byContradiction (fun arg => h1020 hm _s16 arg _s5 _s6 v2)
  have _s20 : ¬p 16 := fun arg => h1022 hm _s17 arg
  have _s21 : ¬p 30 := fun arg => h1237 hm _s18 arg
  have _s22 : ¬p 5 := fun arg => h33 hm _s19 arg
  have _s23 : ¬p 53 := fun arg => h69 hm arg _s20
  have _s24 : ¬p 83 := fun arg => h319 hm arg _s20
  have _s25 : ¬p 84 := fun arg => h378 hm arg _s21
  have _s26 : p 52 := Classical.byContradiction (fun arg => h82 hm _s10 _s22 arg _s23)
  have _s27 : ¬p 82 := fun arg => h1098 hm arg _s11 _s1 _s15 _s4 _s7 _s24
  have _s28 : p 18 := Classical.byContradiction (fun arg => h66 hm _s26 arg)
  have _s29 : p 90 := Classical.byContradiction (fun arg => h1107 hm arg _s28)
  have _s30 : ¬p 10 := fun arg => h317 hm _s27 arg _s28
  have _s31 : p 89 := Classical.byContradiction (fun arg => h1122 hm _s29 _s11 _s25 _s2 _s3 _s8 arg)
  exact h392 hm _s31 _s30

private theorem h1298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,7,48] := by
  intro v0 v1 v2
  have _s0 : ¬p 74 := fun arg => h1080 hm arg
  have _s1 : p 8 := Classical.byContradiction (fun arg => h1297 hm arg v1 v2)
  have _s2 : ¬p 18 := fun arg => h237 hm _s0 _s1 arg
  have _s3 : ¬p 52 := fun arg => h66 hm arg _s2
  have _s4 : ¬p 45 := fun arg => h35 hm arg v1
  have _s5 : ¬p 46 := fun arg => h1292 hm arg v2
  have _s6 : ¬p 43 := fun arg => h30 hm arg v0
  have _s7 : ¬p 50 := fun arg => h1025 hm v0 arg
  have _s8 : p 44 := Classical.byContradiction (fun arg => h1020 hm _s6 arg _s4 _s5 v2)
  have _s9 : ¬p 16 := fun arg => h1022 hm _s7 arg
  have _s10 : p 4 := Classical.byContradiction (fun arg => h32 hm _s8 arg)
  have _s11 : ¬p 5 := fun arg => h33 hm _s8 arg
  have _s12 : ¬p 53 := fun arg => h69 hm arg _s9
  have _s13 : p 54 := Classical.byContradiction (fun arg => h1027 hm arg _s10)
  exact h82 hm _s13 _s11 _s3 _s12

private theorem h1299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6,-5,137,53,135] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 133 := fun arg => h1289 hm arg
  have _s1 : ¬p 75 := fun arg => h1081 hm arg
  have _s2 : p 132 := Classical.byContradiction (fun arg => h1248 hm arg v1)
  have _s3 : p 54 := Classical.byContradiction (fun arg => h1027 hm arg v1)
  have _s4 : p 53 := Classical.byContradiction (fun arg => h82 hm _s3 v0 v3 arg)
  have _s5 : p 135 := Classical.byContradiction (fun arg => h914 hm _s2 v0 _s0 v4 arg v2)
  have _s6 : p 16 := Classical.byContradiction (fun arg => h69 hm _s4 arg)
  have _s7 : p 10 := Classical.byContradiction (fun arg => h908 hm _s5 arg)
  exact h240 hm _s1 _s7 _s6

private theorem h1300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-3,4,61,81] := by
  intro v0 v1 v2 v3
  have _s0 : p 81 := Classical.byContradiction (fun arg => h1295 hm v0 v1 arg v3)
  have _s1 : ¬p 20 := fun arg => h123 hm v2 v0 arg
  exact h313 hm _s0 _s1

private theorem h1301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7,48] := by
  intro v0 v1
  have _s0 : ¬p 74 := fun arg => h1080 hm arg
  have _s1 : ¬p 123 := fun arg => h1220 hm arg
  have _s2 : ¬p 46 := fun arg => h1292 hm arg v1
  have _s3 : ¬p 45 := fun arg => h35 hm arg v0
  have _s4 : ¬p 80 := fun arg => h309 hm arg v0
  have _s5 : ¬p 143 := fun arg => h1293 hm arg v0 v1
  have _s6 : ¬p 36 := fun arg => h1267 hm _s5 arg
  have _s7 : ¬p 134 := fun arg => h906 hm arg _s6
  have _s8 : p 8 := Classical.byContradiction (fun arg => h1297 hm arg v0 v1)
  have _s9 : ¬p 18 := fun arg => h237 hm _s0 _s8 arg
  have _s10 : ¬p 32 := fun arg => h776 hm _s1 _s8 arg
  have _s11 : p 9 := Classical.byContradiction (fun arg => h40 hm _s2 _s8 arg)
  have _s12 : ¬p 52 := fun arg => h66 hm arg _s9
  have _s13 : ¬p 136 := fun arg => h912 hm arg _s10
  have _s14 : ¬p 60 := fun arg => h1047 hm _s11 arg
  have _s15 : ¬p 3 := fun arg => h1298 hm arg v0 v1
  have _s16 : ¬p 2 := fun arg => h1300 hm arg _s15 _s14 _s4
  have _s17 : ¬p 43 := fun arg => h29 hm arg _s16
  have _s18 : p 44 := Classical.byContradiction (fun arg => h1020 hm _s17 arg _s3 _s2 v1)
  have _s19 : p 4 := Classical.byContradiction (fun arg => h32 hm _s18 arg)
  have _s20 : ¬p 5 := fun arg => h33 hm _s18 arg
  exact h1299 hm _s20 _s19 _s13 _s12 _s7

private theorem h1302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,57,44,48] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 73 := fun arg => h1079 hm arg
  have _s1 : ¬p 74 := fun arg => h1080 hm arg
  have _s2 : ¬p 123 := fun arg => h1220 hm arg
  have _s3 : p 6 := Classical.byContradiction (fun arg => h1301 hm arg v3)
  have _s4 : ¬p 20 := fun arg => h234 hm _s0 _s3 arg
  have _s5 : ¬p 55 := fun arg => h87 hm arg _s4
  have _s6 : p 58 := Classical.byContradiction (fun arg => h1033 hm arg _s3)
  have _s7 : ¬p 46 := fun arg => h1292 hm arg v3
  have _s8 : p 8 := Classical.byContradiction (fun arg => h5 hm v0 arg)
  have _s9 : ¬p 62 := fun arg => h1049 hm v0 arg
  have _s10 : ¬p 143 := fun arg => h1269 hm v0 arg
  have _s11 : ¬p 18 := fun arg => h237 hm _s1 _s8 arg
  have _s12 : ¬p 32 := fun arg => h776 hm _s2 _s8 arg
  have _s13 : ¬p 16 := fun arg => h129 hm _s9 _s3 arg
  have _s14 : ¬p 36 := fun arg => h1267 hm _s10 arg
  have _s15 : ¬p 52 := fun arg => h66 hm arg _s11
  have _s16 : ¬p 136 := fun arg => h912 hm arg _s12
  have _s17 : ¬p 57 := fun arg => h93 hm arg _s13
  have _s18 : ¬p 134 := fun arg => h906 hm arg _s14
  have _s19 : p 7 := Classical.byContradiction (fun arg => h113 hm _s6 arg _s5 v1 _s17)
  have _s20 : ¬p 45 := fun arg => h36 hm arg _s19
  have _s21 : p 44 := Classical.byContradiction (fun arg => h1020 hm v2 arg _s20 _s7 v3)
  have _s22 : p 4 := Classical.byContradiction (fun arg => h32 hm _s21 arg)
  have _s23 : ¬p 5 := fun arg => h33 hm _s21 arg
  exact h1299 hm _s23 _s22 _s16 _s15 _s18

private theorem h1303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5,97,135,96,93,44,48] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 73 := fun arg => h1079 hm arg
  have _s1 : ¬p 122 := fun arg => h1219 hm arg
  have _s2 : ¬p 121 := fun arg => h1218 hm arg
  have _s3 : ¬p 138 := fun arg => h1290 hm arg
  have _s4 : ¬p 93 := fun arg => h1227 hm arg
  have _s5 : ¬p 133 := fun arg => h1289 hm arg
  have _s6 : p 6 := Classical.byContradiction (fun arg => h1301 hm arg v6)
  have _s7 : ¬p 34 := fun arg => h773 hm _s1 _s6 arg
  have _s8 : ¬p 140 := fun arg => h954 hm arg _s7
  have _s9 : ¬p 135 := fun arg => h909 hm arg _s7
  have _s10 : ¬p 20 := fun arg => h234 hm _s0 _s6 arg
  have _s11 : ¬p 97 := fun arg => h473 hm arg _s10
  have _s12 : p 137 := Classical.byContradiction (fun arg => h1258 hm arg _s6)
  have _s13 : ¬p 46 := fun arg => h1292 hm arg v6
  have _s14 : ¬p 36 := fun arg => h770 hm _s2 v0 arg
  have _s15 : p 132 := Classical.byContradiction (fun arg => h1248 hm arg v0)
  have _s16 : ¬p 139 := fun arg => h951 hm arg _s14
  have _s17 : ¬p 33 := fun arg => h1254 hm arg _s15
  have _s18 : p 7 := Classical.byContradiction (fun arg => h956 hm _s12 arg _s3 _s16 _s8)
  have _s19 : ¬p 91 := fun arg => h1131 hm arg _s17 v4 _s4 v3 v1 _s11
  have _s20 : ¬p 45 := fun arg => h36 hm arg _s18
  have _s21 : ¬p 32 := fun arg => h1128 hm _s19 arg
  have _s22 : p 44 := Classical.byContradiction (fun arg => h1020 hm v5 arg _s20 _s13 v6)
  have _s23 : ¬p 136 := fun arg => h912 hm arg _s21
  have _s24 : ¬p 5 := fun arg => h33 hm _s22 arg
  exact h914 hm _s15 _s24 _s5 v2 _s9 _s23

private theorem h1304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5,57,44,48] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 73 := fun arg => h1079 hm arg
  have _s1 : p 6 := Classical.byContradiction (fun arg => h1301 hm arg v3)
  have _s2 : ¬p 20 := fun arg => h234 hm _s0 _s1 arg
  have _s3 : ¬p 55 := fun arg => h87 hm arg _s2
  have _s4 : p 58 := Classical.byContradiction (fun arg => h1033 hm arg _s1)
  have _s5 : ¬p 46 := fun arg => h1292 hm arg v3
  have _s6 : ¬p 44 := fun arg => h32 hm arg v0
  have _s7 : ¬p 57 := fun arg => h92 hm arg v0
  have _s8 : p 45 := Classical.byContradiction (fun arg => h1020 hm v2 _s6 arg _s5 v3)
  have _s9 : p 7 := Classical.byContradiction (fun arg => h113 hm _s4 arg _s3 v1 _s7)
  exact h36 hm _s8 _s9

private theorem h1305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,4,48] := by
  intro v0 v1 v2
  have _s0 : ¬p 72 := fun arg => h1078 hm arg
  have _s1 : ¬p 46 := fun arg => h1292 hm arg v2
  have _s2 : ¬p 2 := fun arg => h31 hm v0 arg v1
  have _s3 : ¬p 56 := fun arg => h89 hm arg _s2
  have _s4 : ¬p 92 := fun arg => h457 hm arg _s2
  have _s5 : ¬p 9 := fun arg => h1302 hm arg _s3 v0 v2
  have _s6 : ¬p 8 := fun arg => h40 hm _s1 arg _s5
  have _s7 : ¬p 95 := fun arg => h466 hm arg _s6
  have _s8 : ¬p 134 := fun arg => h905 hm arg _s6
  have _s9 : p 4 := Classical.byContradiction (fun arg => h1304 hm arg _s3 v0 v2)
  have _s10 : ¬p 22 := fun arg => h231 hm _s0 _s9 arg
  have _s11 : p 96 := Classical.byContradiction (fun arg => h1303 hm _s9 arg _s8 _s7 _s4 v0 v2)
  exact h470 hm _s11 _s10

private theorem h1306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4,48] := by
  intro v0 v1
  have _s0 : ¬p 73 := fun arg => h1079 hm arg
  have _s1 : ¬p 122 := fun arg => h1219 hm arg
  have _s2 : ¬p 72 := fun arg => h1078 hm arg
  have _s3 : ¬p 75 := fun arg => h1081 hm arg
  have _s4 : ¬p 138 := fun arg => h1290 hm arg
  have _s5 : p 6 := Classical.byContradiction (fun arg => h1301 hm arg v1)
  have _s6 : ¬p 34 := fun arg => h773 hm _s1 _s5 arg
  have _s7 : ¬p 140 := fun arg => h954 hm arg _s6
  have _s8 : ¬p 20 := fun arg => h234 hm _s0 _s5 arg
  have _s9 : ¬p 81 := fun arg => h313 hm arg _s8
  have _s10 : p 137 := Classical.byContradiction (fun arg => h1258 hm arg _s5)
  have _s11 : p 43 := Classical.byContradiction (fun arg => h1305 hm arg v0 v1)
  have _s12 : p 2 := Classical.byContradiction (fun arg => h29 hm _s11 arg)
  have _s13 : p 51 := Classical.byContradiction (fun arg => h1023 hm arg _s12)
  have _s14 : p 80 := Classical.byContradiction (fun arg => h1295 hm _s12 v0 _s9 arg)
  have _s15 : p 50 := Classical.byContradiction (fun arg => h62 hm _s13 v0 arg)
  have _s16 : p 22 := Classical.byContradiction (fun arg => h310 hm _s14 arg)
  have _s17 : p 16 := Classical.byContradiction (fun arg => h54 hm _s15 arg)
  have _s18 : ¬p 4 := fun arg => h231 hm _s2 arg _s16
  have _s19 : ¬p 10 := fun arg => h240 hm _s3 arg _s17
  have _s20 : p 53 := Classical.byContradiction (fun arg => h70 hm arg _s12 _s17)
  have _s21 : ¬p 54 := fun arg => h71 hm arg _s18
  have _s22 : ¬p 139 := fun arg => h950 hm arg _s19
  have _s23 : p 52 := Classical.byContradiction (fun arg => h78 hm _s20 v0 arg _s21)
  have _s24 : p 7 := Classical.byContradiction (fun arg => h956 hm _s10 arg _s4 _s22 _s7)
  have _s25 : p 18 := Classical.byContradiction (fun arg => h66 hm _s23 arg)
  have _s26 : ¬p 56 := fun arg => h1038 hm _s24 arg
  exact h91 hm _s26 _s12 _s25

private theorem h1307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48] := by
  intro v0
  have _s0 : ¬p 122 := fun arg => h1219 hm arg
  have _s1 : ¬p 138 := fun arg => h1290 hm arg
  have _s2 : ¬p 46 := fun arg => h1292 hm arg v0
  have _s3 : p 6 := Classical.byContradiction (fun arg => h1301 hm arg v0)
  have _s4 : ¬p 34 := fun arg => h773 hm _s0 _s3 arg
  have _s5 : p 137 := Classical.byContradiction (fun arg => h1258 hm arg _s3)
  have _s6 : ¬p 140 := fun arg => h954 hm arg _s4
  have _s7 : p 3 := Classical.byContradiction (fun arg => h1306 hm arg v0)
  have _s8 : p 2 := Classical.byContradiction (fun arg => h2 hm _s7 arg)
  have _s9 : ¬p 43 := fun arg => h30 hm arg _s7
  have _s10 : ¬p 50 := fun arg => h1025 hm _s7 arg
  have _s11 : ¬p 128 := fun arg => h1239 hm _s7 arg
  have _s12 : ¬p 16 := fun arg => h1022 hm _s10 arg
  have _s13 : ¬p 36 := fun arg => h847 hm _s11 _s3 arg
  have _s14 : ¬p 53 := fun arg => h69 hm arg _s12
  have _s15 : ¬p 139 := fun arg => h951 hm arg _s13
  have _s16 : p 7 := Classical.byContradiction (fun arg => h956 hm _s5 arg _s1 _s15 _s6)
  have _s17 : ¬p 45 := fun arg => h36 hm arg _s16
  have _s18 : ¬p 56 := fun arg => h1038 hm _s16 arg
  have _s19 : p 44 := Classical.byContradiction (fun arg => h1020 hm _s9 arg _s17 _s2 v0)
  have _s20 : ¬p 18 := fun arg => h91 hm _s18 _s8 arg
  have _s21 : p 4 := Classical.byContradiction (fun arg => h1304 hm arg _s18 _s9 v0)
  have _s22 : ¬p 5 := fun arg => h33 hm _s19 arg
  have _s23 : ¬p 52 := fun arg => h66 hm arg _s20
  have _s24 : p 54 := Classical.byContradiction (fun arg => h1027 hm arg _s21)
  exact h82 hm _s24 _s22 _s23 _s14

private theorem h1308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 47 := Classical.byContradiction (fun arg => h1307 hm arg)
  exact h41 hm _s0 v0

private theorem h1309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 47 := Classical.byContradiction (fun arg => h1307 hm arg)
  exact h42 hm _s0 v0

private theorem h1310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1308 hm arg)
  exact h1051 hm v0 _s0

private theorem h1311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1308 hm arg)
  have _s1 : ¬p 75 := fun arg => h1081 hm arg
  exact h240 hm _s1 _s0 v0

private theorem h1312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1308 hm arg)
  have _s1 : ¬p 124 := fun arg => h1221 hm arg
  exact h779 hm _s1 _s0 v0

private theorem h1313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [145] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1308 hm arg)
  exact h1272 hm v0 _s0

private theorem h1314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 144 := Classical.byContradiction (fun arg => h1313 hm arg)
  have _s1 : ¬p 11 := fun arg => h1309 hm arg
  have _s2 : ¬p 145 := fun arg => h1284 hm arg
  exact h1003 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h1314 hm)

theorem decoded : (numeric data).relabel (decode 6 13) = specification 6 13 [] := by rfl

theorem covered : (specification 6 13 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 6 13) unsat

#print axioms covered

end Green28R06.Pair06x13

