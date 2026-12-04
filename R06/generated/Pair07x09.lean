import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair07x09

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [-8,7],
   [-10,9],
   [-12,11],
   [-14,13],
   [-16,15],
   [2],
   [16],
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
   [18],
   [36],
   [-37,1],
   [-37,-2]]

private def chunk1 : List (List Int) :=
  [[37,-1,2],
   [-38,3],
   [-38,-4],
   [38,-3,4],
   [-39,5],
   [-39,-6],
   [39,-5,6],
   [-40,7],
   [-40,-8],
   [40,-7,8],
   [-41,9],
   [-41,-10],
   [41,-9,10],
   [-42,11],
   [-42,-12],
   [42,-11,12],
   [-43,13],
   [-43,-14],
   [43,-13,14],
   [-44,15],
   [-44,-16],
   [44,-15,16],
   [37,38,39,40,41,42,43,44],
   [-45,1]]

private def chunk2 : List (List Int) :=
  [[-45,17],
   [45,-1,-17],
   [-45,2],
   [-45,18],
   [-46,1],
   [-46,19],
   [46,-1,-19],
   [-47,3],
   [-47,17],
   [47,-3,-17],
   [-46,2,47],
   [-46,20,47],
   [-2,-20,-47],
   [-47,4,46],
   [-47,18,46],
   [-4,-18,-46],
   [-48,1],
   [-48,21],
   [48,-1,-21],
   [-49,3],
   [-49,19],
   [49,-3,-19],
   [-50,5],
   [-50,17]]

private def chunk3 : List (List Int) :=
  [[50,-5,-17],
   [-48,2,49,50],
   [-48,22,49,50],
   [-2,-22,-49],
   [-2,-22,-50],
   [-49,4,48,50],
   [-49,20,48,50],
   [-4,-20,-48],
   [-4,-20,-50],
   [-50,6,48,49],
   [-50,18,48,49],
   [-6,-18,-48],
   [-6,-18,-49],
   [-51,1],
   [-51,23],
   [51,-1,-23],
   [-52,3],
   [-52,21],
   [52,-3,-21],
   [-53,5],
   [-53,19],
   [53,-5,-19],
   [-54,7],
   [-54,17]]

private def chunk4 : List (List Int) :=
  [[54,-7,-17],
   [-51,2,52,53,54],
   [-51,24,52,53,54],
   [-2,-24,-52],
   [-2,-24,-53],
   [-2,-24,-54],
   [-52,4,51,53,54],
   [-52,22,51,53,54],
   [-4,-22,-51],
   [-4,-22,-53],
   [-4,-22,-54],
   [-53,6,51,52,54],
   [-53,20,51,52,54],
   [-6,-20,-51],
   [-6,-20,-52],
   [-6,-20,-54],
   [-54,8,51,52,53],
   [-54,18,51,52,53],
   [-8,-18,-51],
   [-8,-18,-52],
   [-8,-18,-53],
   [-55,1],
   [-55,25],
   [55,-1,-25]]

private def chunk5 : List (List Int) :=
  [[-56,3],
   [-56,23],
   [56,-3,-23],
   [-57,5],
   [-57,21],
   [57,-5,-21],
   [-58,7],
   [-58,19],
   [58,-7,-19],
   [-59,9],
   [-59,17],
   [59,-9,-17],
   [-55,2,56,57,58,59],
   [-55,26,56,57,58,59],
   [-2,-26,-56],
   [-2,-26,-57],
   [-2,-26,-58],
   [-2,-26,-59],
   [-56,4,55,57,58,59],
   [-56,24,55,57,58,59],
   [-4,-24,-55],
   [-4,-24,-57],
   [-4,-24,-58],
   [-4,-24,-59]]

private def chunk6 : List (List Int) :=
  [[-57,6,55,56,58,59],
   [-57,22,55,56,58,59],
   [-6,-22,-55],
   [-6,-22,-56],
   [-6,-22,-58],
   [-6,-22,-59],
   [-58,8,55,56,57,59],
   [-58,20,55,56,57,59],
   [-8,-20,-55],
   [-8,-20,-56],
   [-8,-20,-57],
   [-8,-20,-59],
   [-59,10,55,56,57,58],
   [-59,18,55,56,57,58],
   [-10,-18,-55],
   [-10,-18,-56],
   [-10,-18,-57],
   [-10,-18,-58],
   [-60,1],
   [-60,27],
   [60,-1,-27],
   [-61,3],
   [-61,25],
   [61,-3,-25]]

private def chunk7 : List (List Int) :=
  [[-62,5],
   [-62,23],
   [62,-5,-23],
   [-63,7],
   [-63,21],
   [63,-7,-21],
   [-64,9],
   [-64,19],
   [64,-9,-19],
   [-65,11],
   [-65,17],
   [65,-11,-17],
   [-60,2,61,62,63,64,65],
   [-60,28,61,62,63,64,65],
   [-2,-28,-61],
   [-2,-28,-62],
   [-2,-28,-63],
   [-2,-28,-64],
   [-2,-28,-65],
   [-61,4,60,62,63,64,65],
   [-61,26,60,62,63,64,65],
   [-4,-26,-60],
   [-4,-26,-62],
   [-4,-26,-63]]

private def chunk8 : List (List Int) :=
  [[-4,-26,-64],
   [-4,-26,-65],
   [-62,6,60,61,63,64,65],
   [-62,24,60,61,63,64,65],
   [-6,-24,-60],
   [-6,-24,-61],
   [-6,-24,-63],
   [-6,-24,-64],
   [-6,-24,-65],
   [-63,8,60,61,62,64,65],
   [-63,22,60,61,62,64,65],
   [-8,-22,-60],
   [-8,-22,-61],
   [-8,-22,-62],
   [-8,-22,-64],
   [-8,-22,-65],
   [-64,10,60,61,62,63,65],
   [-64,20,60,61,62,63,65],
   [-10,-20,-60],
   [-10,-20,-61],
   [-10,-20,-62],
   [-10,-20,-63],
   [-10,-20,-65],
   [-65,12,60,61,62,63,64]]

private def chunk9 : List (List Int) :=
  [[-65,18,60,61,62,63,64],
   [-12,-18,-60],
   [-12,-18,-61],
   [-12,-18,-62],
   [-12,-18,-63],
   [-12,-18,-64],
   [-66,1],
   [-66,29],
   [66,-1,-29],
   [-67,3],
   [-67,27],
   [67,-3,-27],
   [-68,5],
   [-68,25],
   [68,-5,-25],
   [-69,7],
   [-69,23],
   [69,-7,-23],
   [-70,9],
   [-70,21],
   [70,-9,-21],
   [-71,11],
   [-71,19],
   [71,-11,-19]]

private def chunk10 : List (List Int) :=
  [[-72,13],
   [-72,17],
   [72,-13,-17],
   [-66,2,67,68,69,70,71,72],
   [-66,30,67,68,69,70,71,72],
   [-2,-30,-67],
   [-2,-30,-68],
   [-2,-30,-69],
   [-2,-30,-70],
   [-2,-30,-71],
   [-2,-30,-72],
   [-67,4,66,68,69,70,71,72],
   [-67,28,66,68,69,70,71,72],
   [-4,-28,-66],
   [-4,-28,-68],
   [-4,-28,-69],
   [-4,-28,-70],
   [-4,-28,-71],
   [-4,-28,-72],
   [-68,6,66,67,69,70,71,72],
   [-68,26,66,67,69,70,71,72],
   [-6,-26,-66],
   [-6,-26,-67],
   [-6,-26,-69]]

private def chunk11 : List (List Int) :=
  [[-6,-26,-70],
   [-6,-26,-71],
   [-6,-26,-72],
   [-69,8,66,67,68,70,71,72],
   [-69,24,66,67,68,70,71,72],
   [-8,-24,-66],
   [-8,-24,-67],
   [-8,-24,-68],
   [-8,-24,-70],
   [-8,-24,-71],
   [-8,-24,-72],
   [-70,10,66,67,68,69,71,72],
   [-70,22,66,67,68,69,71,72],
   [-10,-22,-66],
   [-10,-22,-67],
   [-10,-22,-68],
   [-10,-22,-69],
   [-10,-22,-71],
   [-10,-22,-72],
   [-71,12,66,67,68,69,70,72],
   [-71,20,66,67,68,69,70,72],
   [-12,-20,-66],
   [-12,-20,-67],
   [-12,-20,-68]]

private def chunk12 : List (List Int) :=
  [[-12,-20,-69],
   [-12,-20,-70],
   [-12,-20,-72],
   [-72,14,66,67,68,69,70,71],
   [-72,18,66,67,68,69,70,71],
   [-14,-18,-66],
   [-14,-18,-67],
   [-14,-18,-68],
   [-14,-18,-69],
   [-14,-18,-70],
   [-14,-18,-71],
   [-73,1],
   [-73,31],
   [73,-1,-31],
   [-74,3],
   [-74,29],
   [74,-3,-29],
   [-75,5],
   [-75,27],
   [75,-5,-27],
   [-76,7],
   [-76,25],
   [76,-7,-25],
   [-77,9]]

private def chunk13 : List (List Int) :=
  [[-77,23],
   [77,-9,-23],
   [-78,11],
   [-78,21],
   [78,-11,-21],
   [-79,13],
   [-79,19],
   [79,-13,-19],
   [-80,15],
   [-80,17],
   [80,-15,-17],
   [-73,2,74,75,76,77,78,79,80],
   [-73,32,74,75,76,77,78,79,80],
   [-2,-32,-74],
   [-2,-32,-75],
   [-2,-32,-76],
   [-2,-32,-77],
   [-2,-32,-78],
   [-2,-32,-79],
   [-2,-32,-80],
   [-74,4,73,75,76,77,78,79,80],
   [-74,30,73,75,76,77,78,79,80],
   [-4,-30,-73],
   [-4,-30,-75]]

private def chunk14 : List (List Int) :=
  [[-4,-30,-76],
   [-4,-30,-77],
   [-4,-30,-78],
   [-4,-30,-79],
   [-4,-30,-80],
   [-75,6,73,74,76,77,78,79,80],
   [-75,28,73,74,76,77,78,79,80],
   [-6,-28,-73],
   [-6,-28,-74],
   [-6,-28,-76],
   [-6,-28,-77],
   [-6,-28,-78],
   [-6,-28,-79],
   [-6,-28,-80],
   [-76,8,73,74,75,77,78,79,80],
   [-76,26,73,74,75,77,78,79,80],
   [-8,-26,-73],
   [-8,-26,-74],
   [-8,-26,-75],
   [-8,-26,-77],
   [-8,-26,-78],
   [-8,-26,-79],
   [-8,-26,-80],
   [-77,10,73,74,75,76,78,79,80]]

private def chunk15 : List (List Int) :=
  [[-77,24,73,74,75,76,78,79,80],
   [-10,-24,-73],
   [-10,-24,-74],
   [-10,-24,-75],
   [-10,-24,-76],
   [-10,-24,-78],
   [-10,-24,-79],
   [-10,-24,-80],
   [-78,12,73,74,75,76,77,79,80],
   [-78,22,73,74,75,76,77,79,80],
   [-12,-22,-73],
   [-12,-22,-74],
   [-12,-22,-75],
   [-12,-22,-76],
   [-12,-22,-77],
   [-12,-22,-79],
   [-12,-22,-80],
   [-79,14,73,74,75,76,77,78,80],
   [-79,20,73,74,75,76,77,78,80],
   [-14,-20,-73],
   [-14,-20,-74],
   [-14,-20,-75],
   [-14,-20,-76],
   [-14,-20,-77]]

private def chunk16 : List (List Int) :=
  [[-14,-20,-78],
   [-14,-20,-80],
   [-80,16,73,74,75,76,77,78,79],
   [-80,18,73,74,75,76,77,78,79],
   [-16,-18,-73],
   [-16,-18,-74],
   [-16,-18,-75],
   [-16,-18,-76],
   [-16,-18,-77],
   [-16,-18,-78],
   [-16,-18,-79],
   [-81,1],
   [-81,33],
   [81,-1,-33],
   [-82,3],
   [-82,31],
   [82,-3,-31],
   [-83,5],
   [-83,29],
   [83,-5,-29],
   [-84,7],
   [-84,27],
   [84,-7,-27],
   [-85,9]]

private def chunk17 : List (List Int) :=
  [[-85,25],
   [85,-9,-25],
   [-86,11],
   [-86,23],
   [86,-11,-23],
   [-87,13],
   [-87,21],
   [87,-13,-21],
   [-88,15],
   [-88,19],
   [88,-15,-19],
   [-81,2,82,83,84,85,86,87,88],
   [-81,34,82,83,84,85,86,87,88],
   [-2,-34,-82],
   [-2,-34,-83],
   [-2,-34,-84],
   [-2,-34,-85],
   [-2,-34,-86],
   [-2,-34,-87],
   [-2,-34,-88],
   [-82,4,81,83,84,85,86,87,88],
   [-82,32,81,83,84,85,86,87,88],
   [-4,-32,-81],
   [-4,-32,-83]]

private def chunk18 : List (List Int) :=
  [[-4,-32,-84],
   [-4,-32,-85],
   [-4,-32,-86],
   [-4,-32,-87],
   [-4,-32,-88],
   [-83,6,81,82,84,85,86,87,88],
   [-83,30,81,82,84,85,86,87,88],
   [-6,-30,-81],
   [-6,-30,-82],
   [-6,-30,-84],
   [-6,-30,-85],
   [-6,-30,-86],
   [-6,-30,-87],
   [-6,-30,-88],
   [-84,8,81,82,83,85,86,87,88],
   [-84,28,81,82,83,85,86,87,88],
   [-8,-28,-81],
   [-8,-28,-82],
   [-8,-28,-83],
   [-8,-28,-85],
   [-8,-28,-86],
   [-8,-28,-87],
   [-8,-28,-88],
   [-85,10,81,82,83,84,86,87,88]]

private def chunk19 : List (List Int) :=
  [[-85,26,81,82,83,84,86,87,88],
   [-10,-26,-81],
   [-10,-26,-82],
   [-10,-26,-83],
   [-10,-26,-84],
   [-10,-26,-86],
   [-10,-26,-87],
   [-10,-26,-88],
   [-86,12,81,82,83,84,85,87,88],
   [-86,24,81,82,83,84,85,87,88],
   [-12,-24,-81],
   [-12,-24,-82],
   [-12,-24,-83],
   [-12,-24,-84],
   [-12,-24,-85],
   [-12,-24,-87],
   [-12,-24,-88],
   [-87,14,81,82,83,84,85,86,88],
   [-87,22,81,82,83,84,85,86,88],
   [-14,-22,-81],
   [-14,-22,-82],
   [-14,-22,-83],
   [-14,-22,-84],
   [-14,-22,-85]]

private def chunk20 : List (List Int) :=
  [[-14,-22,-86],
   [-14,-22,-88],
   [-88,16,81,82,83,84,85,86,87],
   [-88,20,81,82,83,84,85,86,87],
   [-16,-20,-81],
   [-16,-20,-82],
   [-16,-20,-83],
   [-16,-20,-84],
   [-16,-20,-85],
   [-16,-20,-86],
   [-16,-20,-87],
   [-89,1],
   [-89,35],
   [89,-1,-35],
   [-90,3],
   [-90,33],
   [90,-3,-33],
   [-91,5],
   [-91,31],
   [91,-5,-31],
   [-92,7],
   [-92,29],
   [92,-7,-29],
   [-93,9]]

private def chunk21 : List (List Int) :=
  [[-93,27],
   [93,-9,-27],
   [-94,11],
   [-94,25],
   [94,-11,-25],
   [-95,13],
   [-95,23],
   [95,-13,-23],
   [-96,15],
   [-96,21],
   [96,-15,-21],
   [-89,2,90,91,92,93,94,95,96],
   [-89,36,90,91,92,93,94,95,96],
   [-2,-36,-90],
   [-2,-36,-91],
   [-2,-36,-92],
   [-2,-36,-93],
   [-2,-36,-94],
   [-2,-36,-95],
   [-2,-36,-96],
   [-90,4,89,91,92,93,94,95,96],
   [-90,34,89,91,92,93,94,95,96],
   [-4,-34,-89],
   [-4,-34,-91]]

private def chunk22 : List (List Int) :=
  [[-4,-34,-92],
   [-4,-34,-93],
   [-4,-34,-94],
   [-4,-34,-95],
   [-4,-34,-96],
   [-91,6,89,90,92,93,94,95,96],
   [-91,32,89,90,92,93,94,95,96],
   [-6,-32,-89],
   [-6,-32,-90],
   [-6,-32,-92],
   [-6,-32,-93],
   [-6,-32,-94],
   [-6,-32,-95],
   [-6,-32,-96],
   [-92,8,89,90,91,93,94,95,96],
   [-92,30,89,90,91,93,94,95,96],
   [-8,-30,-89],
   [-8,-30,-90],
   [-8,-30,-91],
   [-8,-30,-93],
   [-8,-30,-94],
   [-8,-30,-95],
   [-8,-30,-96],
   [-93,10,89,90,91,92,94,95,96]]

private def chunk23 : List (List Int) :=
  [[-93,28,89,90,91,92,94,95,96],
   [-10,-28,-89],
   [-10,-28,-90],
   [-10,-28,-91],
   [-10,-28,-92],
   [-10,-28,-94],
   [-10,-28,-95],
   [-10,-28,-96],
   [-94,12,89,90,91,92,93,95,96],
   [-94,26,89,90,91,92,93,95,96],
   [-12,-26,-89],
   [-12,-26,-90],
   [-12,-26,-91],
   [-12,-26,-92],
   [-12,-26,-93],
   [-12,-26,-95],
   [-12,-26,-96],
   [-95,14,89,90,91,92,93,94,96],
   [-95,24,89,90,91,92,93,94,96],
   [-14,-24,-89],
   [-14,-24,-90],
   [-14,-24,-91],
   [-14,-24,-92],
   [-14,-24,-93]]

private def chunk24 : List (List Int) :=
  [[-14,-24,-94],
   [-14,-24,-96],
   [-96,16,89,90,91,92,93,94,95],
   [-96,22,89,90,91,92,93,94,95],
   [-16,-22,-89],
   [-16,-22,-90],
   [-16,-22,-91],
   [-16,-22,-92],
   [-16,-22,-93],
   [-16,-22,-94],
   [-16,-22,-95],
   [-97,3],
   [-97,35],
   [97,-3,-35],
   [-98,5],
   [-98,33],
   [98,-5,-33],
   [-99,7],
   [-99,31],
   [99,-7,-31],
   [-100,9],
   [-100,29],
   [100,-9,-29],
   [-101,11]]

private def chunk25 : List (List Int) :=
  [[-101,27],
   [101,-11,-27],
   [-102,13],
   [-102,25],
   [102,-13,-25],
   [-103,15],
   [-103,23],
   [103,-15,-23],
   [-97,4,98,99,100,101,102,103],
   [-97,36,98,99,100,101,102,103],
   [-4,-36,-98],
   [-4,-36,-99],
   [-4,-36,-100],
   [-4,-36,-101],
   [-4,-36,-102],
   [-4,-36,-103],
   [-98,6,97,99,100,101,102,103],
   [-98,34,97,99,100,101,102,103],
   [-6,-34,-97],
   [-6,-34,-99],
   [-6,-34,-100],
   [-6,-34,-101],
   [-6,-34,-102],
   [-6,-34,-103]]

private def chunk26 : List (List Int) :=
  [[-99,8,97,98,100,101,102,103],
   [-99,32,97,98,100,101,102,103],
   [-8,-32,-97],
   [-8,-32,-98],
   [-8,-32,-100],
   [-8,-32,-101],
   [-8,-32,-102],
   [-8,-32,-103],
   [-100,10,97,98,99,101,102,103],
   [-100,30,97,98,99,101,102,103],
   [-10,-30,-97],
   [-10,-30,-98],
   [-10,-30,-99],
   [-10,-30,-101],
   [-10,-30,-102],
   [-10,-30,-103],
   [-101,12,97,98,99,100,102,103],
   [-101,28,97,98,99,100,102,103],
   [-12,-28,-97],
   [-12,-28,-98],
   [-12,-28,-99],
   [-12,-28,-100],
   [-12,-28,-102],
   [-12,-28,-103]]

private def chunk27 : List (List Int) :=
  [[-102,14,97,98,99,100,101,103],
   [-102,26,97,98,99,100,101,103],
   [-14,-26,-97],
   [-14,-26,-98],
   [-14,-26,-99],
   [-14,-26,-100],
   [-14,-26,-101],
   [-14,-26,-103],
   [-103,16,97,98,99,100,101,102],
   [-103,24,97,98,99,100,101,102],
   [-16,-24,-97],
   [-16,-24,-98],
   [-16,-24,-99],
   [-16,-24,-100],
   [-16,-24,-101],
   [-16,-24,-102],
   [-104,5],
   [-104,35],
   [104,-5,-35],
   [-105,7],
   [-105,33],
   [105,-7,-33],
   [-106,9],
   [-106,31]]

private def chunk28 : List (List Int) :=
  [[106,-9,-31],
   [-107,11],
   [-107,29],
   [107,-11,-29],
   [-108,13],
   [-108,27],
   [108,-13,-27],
   [-109,15],
   [-109,25],
   [109,-15,-25],
   [-104,6,105,106,107,108,109],
   [-104,36,105,106,107,108,109],
   [-6,-36,-105],
   [-6,-36,-106],
   [-6,-36,-107],
   [-6,-36,-108],
   [-6,-36,-109],
   [-105,8,104,106,107,108,109],
   [-105,34,104,106,107,108,109],
   [-8,-34,-104],
   [-8,-34,-106],
   [-8,-34,-107],
   [-8,-34,-108],
   [-8,-34,-109]]

private def chunk29 : List (List Int) :=
  [[-106,10,104,105,107,108,109],
   [-106,32,104,105,107,108,109],
   [-10,-32,-104],
   [-10,-32,-105],
   [-10,-32,-107],
   [-10,-32,-108],
   [-10,-32,-109],
   [-107,12,104,105,106,108,109],
   [-107,30,104,105,106,108,109],
   [-12,-30,-104],
   [-12,-30,-105],
   [-12,-30,-106],
   [-12,-30,-108],
   [-12,-30,-109],
   [-108,14,104,105,106,107,109],
   [-108,28,104,105,106,107,109],
   [-14,-28,-104],
   [-14,-28,-105],
   [-14,-28,-106],
   [-14,-28,-107],
   [-14,-28,-109],
   [-109,16,104,105,106,107,108],
   [-109,26,104,105,106,107,108],
   [-16,-26,-104]]

private def chunk30 : List (List Int) :=
  [[-16,-26,-105],
   [-16,-26,-106],
   [-16,-26,-107],
   [-16,-26,-108],
   [-110,7],
   [-110,35],
   [110,-7,-35],
   [-111,9],
   [-111,33],
   [111,-9,-33],
   [-112,11],
   [-112,31],
   [112,-11,-31],
   [-113,13],
   [-113,29],
   [113,-13,-29],
   [-114,15],
   [-114,27],
   [114,-15,-27],
   [-110,8,111,112,113,114],
   [-110,36,111,112,113,114],
   [-8,-36,-111],
   [-8,-36,-112],
   [-8,-36,-113]]

private def chunk31 : List (List Int) :=
  [[-8,-36,-114],
   [-111,10,110,112,113,114],
   [-111,34,110,112,113,114],
   [-10,-34,-110],
   [-10,-34,-112],
   [-10,-34,-113],
   [-10,-34,-114],
   [-112,12,110,111,113,114],
   [-112,32,110,111,113,114],
   [-12,-32,-110],
   [-12,-32,-111],
   [-12,-32,-113],
   [-12,-32,-114],
   [-113,14,110,111,112,114],
   [-113,30,110,111,112,114],
   [-14,-30,-110],
   [-14,-30,-111],
   [-14,-30,-112],
   [-14,-30,-114],
   [-114,16,110,111,112,113],
   [-114,28,110,111,112,113],
   [-16,-28,-110],
   [-16,-28,-111],
   [-16,-28,-112]]

private def chunk32 : List (List Int) :=
  [[-16,-28,-113],
   [-115,9],
   [-115,35],
   [115,-9,-35],
   [-116,11],
   [-116,33],
   [116,-11,-33],
   [-117,13],
   [-117,31],
   [117,-13,-31],
   [-118,15],
   [-118,29],
   [118,-15,-29],
   [-115,10,116,117,118],
   [-115,36,116,117,118],
   [-10,-36,-116],
   [-10,-36,-117],
   [-10,-36,-118],
   [-116,12,115,117,118],
   [-116,34,115,117,118],
   [-12,-34,-115],
   [-12,-34,-117],
   [-12,-34,-118],
   [-117,14,115,116,118]]

private def chunk33 : List (List Int) :=
  [[-117,32,115,116,118],
   [-14,-32,-115],
   [-14,-32,-116],
   [-14,-32,-118],
   [-118,16,115,116,117],
   [-118,30,115,116,117],
   [-16,-30,-115],
   [-16,-30,-116],
   [-16,-30,-117],
   [-119,11],
   [-119,35],
   [119,-11,-35],
   [-120,13],
   [-120,33],
   [120,-13,-33],
   [-121,15],
   [-121,31],
   [121,-15,-31],
   [-119,12,120,121],
   [-119,36,120,121],
   [-12,-36,-120],
   [-12,-36,-121],
   [-120,14,119,121],
   [-120,34,119,121]]

private def chunk34 : List (List Int) :=
  [[-14,-34,-119],
   [-14,-34,-121],
   [-121,16,119,120],
   [-121,32,119,120],
   [-16,-32,-119],
   [-16,-32,-120],
   [-122,13],
   [-122,35],
   [122,-13,-35],
   [-123,15],
   [-123,33],
   [123,-15,-33],
   [-122,14,123],
   [-122,36,123],
   [-14,-36,-123],
   [-123,16,122],
   [-123,34,122],
   [-16,-34,-122],
   [-124,15],
   [-124,35],
   [124,-15,-35],
   [-124,16],
   [-124,36]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28,chunk29,chunk30,chunk31,chunk32,chunk33,chunk34]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,15] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [16] := hm 0 9 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,17] := hm 0 10 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,21] := hm 0 12 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,33] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,35] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [18] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36] := hm 0 21 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,-2] := hm 0 23 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,3] := hm 1 1 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-4] := hm 1 2 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,5] := hm 1 4 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,-6] := hm 1 5 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-5,6] := hm 1 6 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,7] := hm 1 7 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-8] := hm 1 8 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-7,8] := hm 1 9 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,9] := hm 1 10 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,-10] := hm 1 11 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,11] := hm 1 13 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-12] := hm 1 14 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-11,12] := hm 1 15 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,13] := hm 1 16 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,-14] := hm 1 17 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-13,14] := hm 1 18 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-16] := hm 1 20 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,38,39,40,41,42,43,44] := hm 1 22 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-1,-17] := hm 2 1 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,19] := hm 2 5 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-1,-19] := hm 2 6 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,3] := hm 2 7 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-3,-17] := hm 2 9 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,20,47] := hm 2 11 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-47] := hm 2 12 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,4,46] := hm 2 13 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18,-46] := hm 2 15 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,21] := hm 2 17 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-1,-21] := hm 2 18 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,3] := hm 2 19 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,19] := hm 2 20 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-3,-19] := hm 2 21 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,5] := hm 2 22 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-5,-17] := hm 3 0 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-49] := hm 3 3 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-50] := hm 3 4 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,4,48,50] := hm 3 5 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,6,48,49] := hm 3 9 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-18,-48] := hm 3 11 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-18,-49] := hm 3 12 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,23] := hm 3 14 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-1,-23] := hm 3 15 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,21] := hm 3 17 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,19] := hm 3 20 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-5,-19] := hm 3 21 _ rfl

private theorem h97 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-7,-17] := hm 4 0 _ rfl

private theorem h100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-52] := hm 4 3 _ rfl

private theorem h101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-53] := hm 4 4 _ rfl

private theorem h102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-54] := hm 4 5 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,8,51,52,53] := hm 4 16 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-51] := hm 4 18 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-52] := hm 4 19 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-53] := hm 4 20 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,25] := hm 4 22 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-1,-25] := hm 4 23 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,3] := hm 5 0 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,21] := hm 5 4 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,19] := hm 5 7 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-9,-17] := hm 5 11 _ rfl

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-56] := hm 5 14 _ rfl

private theorem h136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-57] := hm 5 15 _ rfl

private theorem h137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-58] := hm 5 16 _ rfl

private theorem h138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-59] := hm 5 17 _ rfl

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,10,55,56,57,58] := hm 6 12 _ rfl

private theorem h159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-55] := hm 6 14 _ rfl

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-56] := hm 6 15 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-57] := hm 6 16 _ rfl

private theorem h162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-58] := hm 6 17 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,27] := hm 6 19 _ rfl

private theorem h165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-1,-27] := hm 6 20 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,3] := hm 6 21 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,25] := hm 6 22 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,5] := hm 7 0 _ rfl

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,23] := hm 7 1 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,21] := hm 7 4 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,9] := hm 7 6 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,19] := hm 7 7 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,11] := hm 7 9 _ rfl

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-11,-17] := hm 7 11 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,28,61,62,63,64,65] := hm 7 13 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-61] := hm 7 14 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-62] := hm 7 15 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-63] := hm 7 16 _ rfl

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-64] := hm 7 17 _ rfl

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-65] := hm 7 18 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,12,60,61,62,63,64] := hm 8 23 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-60] := hm 9 1 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-61] := hm 9 2 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-62] := hm 9 3 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-63] := hm 9 4 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-64] := hm 9 5 _ rfl

private theorem h224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,29] := hm 9 7 _ rfl

private theorem h225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-1,-29] := hm 9 8 _ rfl

private theorem h226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,3] := hm 9 9 _ rfl

private theorem h227 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,27] := hm 9 10 _ rfl

private theorem h230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,25] := hm 9 13 _ rfl

private theorem h231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-5,-25] := hm 9 14 _ rfl

private theorem h232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,7] := hm 9 15 _ rfl

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-7,-23] := hm 9 17 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,21] := hm 9 19 _ rfl

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,11] := hm 9 21 _ rfl

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,19] := hm 9 22 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,13] := hm 10 0 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-13,-17] := hm 10 2 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-67] := hm 10 5 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-68] := hm 10 6 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-69] := hm 10 7 _ rfl

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-70] := hm 10 8 _ rfl

private theorem h250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-71] := hm 10 9 _ rfl

private theorem h251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-72] := hm 10 10 _ rfl

private theorem h260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,6,66,67,69,70,71,72] := hm 10 19 _ rfl

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,8,66,67,68,70,71,72] := hm 11 3 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-66] := hm 12 5 _ rfl

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-67] := hm 12 6 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-68] := hm 12 7 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-69] := hm 12 8 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-70] := hm 12 9 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-71] := hm 12 10 _ rfl

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-1,-31] := hm 12 13 _ rfl

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-3,-29] := hm 12 16 _ rfl

private theorem h308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-5,-27] := hm 12 19 _ rfl

private theorem h311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-7,-25] := hm 12 22 _ rfl

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-9,-23] := hm 13 1 _ rfl

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-13,-19] := hm 13 7 _ rfl

private theorem h323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-15,-17] := hm 13 10 _ rfl

private theorem h326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-74] := hm 13 13 _ rfl

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-75] := hm 13 14 _ rfl

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-76] := hm 13 15 _ rfl

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-77] := hm 13 16 _ rfl

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-78] := hm 13 17 _ rfl

private theorem h331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-79] := hm 13 18 _ rfl

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-80] := hm 13 19 _ rfl

private theorem h341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30,-80] := hm 14 4 _ rfl

private theorem h350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-28,-80] := hm 14 13 _ rfl

private theorem h359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-80] := hm 14 22 _ rfl

private theorem h368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-80] := hm 15 7 _ rfl

private theorem h377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-80] := hm 15 16 _ rfl

private theorem h386 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-80] := hm 16 1 _ rfl

private theorem h389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-73] := hm 16 4 _ rfl

private theorem h390 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-74] := hm 16 5 _ rfl

private theorem h391 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-75] := hm 16 6 _ rfl

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-76] := hm 16 7 _ rfl

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-77] := hm 16 8 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-78] := hm 16 9 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-79] := hm 16 10 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,33] := hm 16 12 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-1,-33] := hm 16 13 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,31] := hm 16 15 _ rfl

private theorem h410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-9,-25] := hm 17 1 _ rfl

private theorem h415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,21] := hm 17 6 _ rfl

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-15,-19] := hm 17 10 _ rfl

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,34,82,83,84,85,86,87,88] := hm 17 12 _ rfl

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-83] := hm 17 14 _ rfl

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-84] := hm 17 15 _ rfl

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-85] := hm 17 16 _ rfl

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-86] := hm 17 17 _ rfl

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-87] := hm 17 18 _ rfl

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-88] := hm 17 19 _ rfl

private theorem h438 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,6,81,82,84,85,86,87,88] := hm 18 5 _ rfl

private theorem h439 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,30,81,82,84,85,86,87,88] := hm 18 6 _ rfl

private theorem h447 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,8,81,82,83,85,86,87,88] := hm 18 14 _ rfl

private theorem h448 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,28,81,82,83,85,86,87,88] := hm 18 15 _ rfl

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,10,81,82,83,84,86,87,88] := hm 18 23 _ rfl

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,26,81,82,83,84,86,87,88] := hm 19 0 _ rfl

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,12,81,82,83,84,85,87,88] := hm 19 8 _ rfl

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,24,81,82,83,84,85,87,88] := hm 19 9 _ rfl

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,14,81,82,83,84,85,86,88] := hm 19 17 _ rfl

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,22,81,82,83,84,85,86,88] := hm 19 18 _ rfl

private theorem h484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,20,81,82,83,84,85,86,87] := hm 20 3 _ rfl

private theorem h485 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-81] := hm 20 4 _ rfl

private theorem h487 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-83] := hm 20 6 _ rfl

private theorem h488 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-84] := hm 20 7 _ rfl

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-85] := hm 20 8 _ rfl

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-86] := hm 20 9 _ rfl

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-87] := hm 20 10 _ rfl

private theorem h494 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-1,-35] := hm 20 13 _ rfl

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-3,-33] := hm 20 16 _ rfl

private theorem h499 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,31] := hm 20 18 _ rfl

private theorem h503 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-7,-29] := hm 20 22 _ rfl

private theorem h506 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-9,-27] := hm 21 1 _ rfl

private theorem h509 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-11,-25] := hm 21 4 _ rfl

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-13,-23] := hm 21 7 _ rfl

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-15,-21] := hm 21 10 _ rfl

private theorem h518 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-90] := hm 21 13 _ rfl

private theorem h520 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-92] := hm 21 15 _ rfl

private theorem h521 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-93] := hm 21 16 _ rfl

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-94] := hm 21 17 _ rfl

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-95] := hm 21 18 _ rfl

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-96] := hm 21 19 _ rfl

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-89] := hm 21 22 _ rfl

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-89] := hm 22 16 _ rfl

private theorem h554 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-89] := hm 23 1 _ rfl

private theorem h563 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-89] := hm 23 10 _ rfl

private theorem h572 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-89] := hm 23 19 _ rfl

private theorem h588 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,3] := hm 24 11 _ rfl

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-3,-35] := hm 24 13 _ rfl

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,5] := hm 24 14 _ rfl

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,33] := hm 24 15 _ rfl

private theorem h595 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,31] := hm 24 18 _ rfl

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,9] := hm 24 20 _ rfl

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-9,-29] := hm 24 22 _ rfl

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,27] := hm 25 0 _ rfl

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-11,-27] := hm 25 1 _ rfl

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,13] := hm 25 2 _ rfl

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,25] := hm 25 3 _ rfl

private theorem h607 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,23] := hm 25 6 _ rfl

private theorem h608 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-15,-23] := hm 25 7 _ rfl

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,4,98,99,100,101,102,103] := hm 25 8 _ rfl

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-98] := hm 25 10 _ rfl

private theorem h613 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-100] := hm 25 12 _ rfl

private theorem h614 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-101] := hm 25 13 _ rfl

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-102] := hm 25 14 _ rfl

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-103] := hm 25 15 _ rfl

private theorem h617 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,6,97,99,100,101,102,103] := hm 25 16 _ rfl

private theorem h618 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,34,97,99,100,101,102,103] := hm 25 17 _ rfl

private theorem h633 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,10,97,98,99,101,102,103] := hm 26 8 _ rfl

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,30,97,98,99,101,102,103] := hm 26 9 _ rfl

private theorem h641 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,12,97,98,99,100,102,103] := hm 26 16 _ rfl

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,28,97,98,99,100,102,103] := hm 26 17 _ rfl

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,14,97,98,99,100,101,103] := hm 27 0 _ rfl

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,26,97,98,99,100,101,103] := hm 27 1 _ rfl

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,24,97,98,99,100,101,102] := hm 27 9 _ rfl

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-24,-97] := hm 27 10 _ rfl

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-24,-98] := hm 27 11 _ rfl

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-24,-100] := hm 27 13 _ rfl

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-24,-101] := hm 27 14 _ rfl

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-24,-102] := hm 27 15 _ rfl

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-5,-35] := hm 27 18 _ rfl

private theorem h669 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,33] := hm 27 20 _ rfl

private theorem h672 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,31] := hm 27 23 _ rfl

private theorem h675 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,29] := hm 28 2 _ rfl

private theorem h678 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,27] := hm 28 5 _ rfl

private theorem h681 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,25] := hm 28 8 _ rfl

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-15,-25] := hm 28 9 _ rfl

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,6,105,106,107,108,109] := hm 28 10 _ rfl

private theorem h685 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36,-105] := hm 28 12 _ rfl

private theorem h687 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36,-107] := hm 28 14 _ rfl

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36,-108] := hm 28 15 _ rfl

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36,-109] := hm 28 16 _ rfl

private theorem h690 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,8,104,106,107,108,109] := hm 28 17 _ rfl

private theorem h691 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,34,104,106,107,108,109] := hm 28 18 _ rfl

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,12,104,105,106,108,109] := hm 29 7 _ rfl

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,30,104,105,106,108,109] := hm 29 8 _ rfl

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,14,104,105,106,107,109] := hm 29 14 _ rfl

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,28,104,105,106,107,109] := hm 29 15 _ rfl

private theorem h719 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,26,104,105,106,107,108] := hm 29 22 _ rfl

private theorem h720 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-26,-104] := hm 29 23 _ rfl

private theorem h721 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-26,-105] := hm 30 0 _ rfl

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-26,-107] := hm 30 2 _ rfl

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-26,-108] := hm 30 3 _ rfl

private theorem h727 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-7,-35] := hm 30 6 _ rfl

private theorem h729 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,33] := hm 30 8 _ rfl

private theorem h732 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,31] := hm 30 11 _ rfl

private theorem h735 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,29] := hm 30 14 _ rfl

private theorem h738 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,27] := hm 30 17 _ rfl

private theorem h739 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-15,-27] := hm 30 18 _ rfl

private theorem h740 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,8,111,112,113,114] := hm 30 19 _ rfl

private theorem h742 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36,-111] := hm 30 21 _ rfl

private theorem h744 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36,-113] := hm 30 23 _ rfl

private theorem h745 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36,-114] := hm 31 0 _ rfl

private theorem h746 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,10,110,112,113,114] := hm 31 1 _ rfl

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,34,110,112,113,114] := hm 31 2 _ rfl

private theorem h758 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,14,110,111,112,114] := hm 31 13 _ rfl

private theorem h759 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,30,110,111,112,114] := hm 31 14 _ rfl

private theorem h765 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,28,110,111,112,113] := hm 31 20 _ rfl

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-28,-110] := hm 31 21 _ rfl

private theorem h767 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-28,-111] := hm 31 22 _ rfl

private theorem h769 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-28,-113] := hm 32 0 _ rfl

private theorem h772 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-9,-35] := hm 32 3 _ rfl

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,33] := hm 32 5 _ rfl

private theorem h777 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,31] := hm 32 8 _ rfl

private theorem h780 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,29] := hm 32 11 _ rfl

private theorem h781 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [118,-15,-29] := hm 32 12 _ rfl

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,10,116,117,118] := hm 32 13 _ rfl

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-36,-116] := hm 32 15 _ rfl

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-36,-118] := hm 32 17 _ rfl

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,12,115,117,118] := hm 32 18 _ rfl

private theorem h788 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,34,115,117,118] := hm 32 19 _ rfl

private theorem h798 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,30,115,116,117] := hm 33 5 _ rfl

private theorem h799 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-30,-115] := hm 33 6 _ rfl

private theorem h800 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-30,-116] := hm 33 7 _ rfl

private theorem h802 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,11] := hm 33 9 _ rfl

private theorem h804 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-11,-35] := hm 33 11 _ rfl

private theorem h805 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,13] := hm 33 12 _ rfl

private theorem h806 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,33] := hm 33 13 _ rfl

private theorem h807 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-13,-33] := hm 33 14 _ rfl

private theorem h809 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,31] := hm 33 16 _ rfl

private theorem h811 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,12,120,121] := hm 33 18 _ rfl

private theorem h813 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-36,-120] := hm 33 20 _ rfl

private theorem h815 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,14,119,121] := hm 33 22 _ rfl

private theorem h816 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,34,119,121] := hm 33 23 _ rfl

private theorem h823 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,13] := hm 34 6 _ rfl

private theorem h825 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-13,-35] := hm 34 8 _ rfl

private theorem h827 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,33] := hm 34 10 _ rfl

private theorem h828 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [123,-15,-33] := hm 34 11 _ rfl

private theorem h829 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,14,123] := hm 34 12 _ rfl

private theorem h831 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-36,-123] := hm 34 14 _ rfl

private theorem h833 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,34,122] := hm 34 16 _ rfl

private theorem h834 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-34,-122] := hm 34 17 _ rfl

private theorem h837 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124,-15,-35] := hm 34 20 _ rfl

private theorem h840 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h1 hm _s0 v0

private theorem h841 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h8 hm _s0 v0

private theorem h842 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h11 hm _s0 v0

private theorem h843 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35] := by
  intro v0
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h20 hm _s0 v0

private theorem h844 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h24 hm v0 _s0

private theorem h845 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h45 hm v0 _s0

private theorem h846 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,39,40,41,42,43] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 36 := fun arg => h844 hm arg
  have _s1 : ¬p 43 := fun arg => h845 hm arg
  exact h47 hm _s0 v0 v1 v2 v3 v4 v5 _s1

private theorem h847 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h840 hm arg)
  have _s1 : p 16 := Classical.byContradiction (fun arg => h842 hm arg)
  exact h50 hm v0 _s0 _s1

private theorem h848 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h840 hm arg)
  exact h55 hm v0 _s0 v1

private theorem h849 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-3] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h842 hm arg)
  exact h58 hm v0 v1 _s0

private theorem h850 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-47] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h61 hm _s0 v0 v1

private theorem h851 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-46] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h64 hm v0 _s0 v1

private theorem h852 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h840 hm arg)
  exact h67 hm v0 _s0 v1

private theorem h853 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-5] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h842 hm arg)
  exact h73 hm v0 v1 _s0

private theorem h854 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h76 hm _s0 v0 v1

private theorem h855 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h77 hm _s0 v0 v1

private theorem h856 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-48] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h84 hm v0 _s0 v1

private theorem h857 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-49] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h85 hm v0 _s0 v1

private theorem h858 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h840 hm arg)
  exact h88 hm v0 _s0 v1

private theorem h859 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-7] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h842 hm arg)
  exact h97 hm v0 v1 _s0

private theorem h860 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h100 hm _s0 v0 v1

private theorem h861 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h101 hm _s0 v0 v1

private theorem h862 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h102 hm _s0 v0 v1

private theorem h863 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-51] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h115 hm v0 _s0 v1

private theorem h864 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-52] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h116 hm v0 _s0 v1

private theorem h865 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-53] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h117 hm v0 _s0 v1

private theorem h866 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h840 hm arg)
  exact h120 hm v0 _s0 v1

private theorem h867 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-9] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h842 hm arg)
  exact h132 hm v0 v1 _s0

private theorem h868 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h135 hm _s0 v0 v1

private theorem h869 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h136 hm _s0 v0 v1

private theorem h870 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h137 hm _s0 v0 v1

private theorem h871 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h138 hm _s0 v0 v1

private theorem h872 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-55] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h159 hm v0 _s0 v1

private theorem h873 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-56] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h160 hm v0 _s0 v1

private theorem h874 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-57] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h161 hm v0 _s0 v1

private theorem h875 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-58] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h162 hm v0 _s0 v1

private theorem h876 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h840 hm arg)
  exact h165 hm v0 _s0 v1

private theorem h877 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-11] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h842 hm arg)
  exact h180 hm v0 v1 _s0

private theorem h878 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h183 hm _s0 v0 v1

private theorem h879 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h184 hm _s0 v0 v1

private theorem h880 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h185 hm _s0 v0 v1

private theorem h881 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h186 hm _s0 v0 v1

private theorem h882 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h187 hm _s0 v0 v1

private theorem h883 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-60] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h218 hm v0 _s0 v1

private theorem h884 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-61] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h219 hm v0 _s0 v1

private theorem h885 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-62] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h220 hm v0 _s0 v1

private theorem h886 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-63] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h221 hm v0 _s0 v1

private theorem h887 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-64] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h222 hm v0 _s0 v1

private theorem h888 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h840 hm arg)
  exact h225 hm v0 _s0 v1

private theorem h889 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-13] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h842 hm arg)
  exact h243 hm v0 v1 _s0

private theorem h890 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h246 hm _s0 v0 v1

private theorem h891 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h247 hm _s0 v0 v1

private theorem h892 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h248 hm _s0 v0 v1

private theorem h893 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h249 hm _s0 v0 v1

private theorem h894 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h250 hm _s0 v0 v1

private theorem h895 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h251 hm _s0 v0 v1

private theorem h896 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-66] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h294 hm v0 _s0 v1

private theorem h897 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-67] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h295 hm v0 _s0 v1

private theorem h898 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-68] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h296 hm v0 _s0 v1

private theorem h899 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-69] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h297 hm v0 _s0 v1

private theorem h900 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-70] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h298 hm v0 _s0 v1

private theorem h901 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-71] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h299 hm v0 _s0 v1

private theorem h902 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h840 hm arg)
  exact h302 hm v0 _s0 v1

private theorem h903 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h841 hm arg)
  have _s1 : p 16 := Classical.byContradiction (fun arg => h842 hm arg)
  exact h323 hm v0 _s0 _s1

private theorem h904 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h326 hm _s0 v0 v1

private theorem h905 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h327 hm _s0 v0 v1

private theorem h906 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h328 hm _s0 v0 v1

private theorem h907 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h329 hm _s0 v0 v1

private theorem h908 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h330 hm _s0 v0 v1

private theorem h909 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h331 hm _s0 v0 v1

private theorem h910 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 79 := Classical.byContradiction (fun arg => h903 hm arg)
  exact h332 hm _s0 v0 _s1

private theorem h911 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30] := by
  intro v0 v1
  have _s0 : p 79 := Classical.byContradiction (fun arg => h903 hm arg)
  exact h341 hm v0 v1 _s0

private theorem h912 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-28] := by
  intro v0 v1
  have _s0 : p 79 := Classical.byContradiction (fun arg => h903 hm arg)
  exact h350 hm v0 v1 _s0

private theorem h913 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26] := by
  intro v0 v1
  have _s0 : p 79 := Classical.byContradiction (fun arg => h903 hm arg)
  exact h359 hm v0 v1 _s0

private theorem h914 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24] := by
  intro v0 v1
  have _s0 : p 79 := Classical.byContradiction (fun arg => h903 hm arg)
  exact h368 hm v0 v1 _s0

private theorem h915 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22] := by
  intro v0 v1
  have _s0 : p 79 := Classical.byContradiction (fun arg => h903 hm arg)
  exact h377 hm v0 v1 _s0

private theorem h916 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20] := by
  intro v0 v1
  have _s0 : p 79 := Classical.byContradiction (fun arg => h903 hm arg)
  exact h386 hm v0 v1 _s0

private theorem h917 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h389 hm _s0 _s1 v0

private theorem h918 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : ¬p 72 := fun arg => h917 hm arg
  exact h902 hm _s0 v0

private theorem h919 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h390 hm _s0 _s1 v0

private theorem h920 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h391 hm _s0 _s1 v0

private theorem h921 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h392 hm _s0 _s1 v0

private theorem h922 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h393 hm _s0 _s1 v0

private theorem h923 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h394 hm _s0 _s1 v0

private theorem h924 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h395 hm _s0 _s1 v0

private theorem h925 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h840 hm arg)
  exact h398 hm v0 _s0 v1

private theorem h926 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h918 hm arg
  exact h400 hm v0 _s0

private theorem h927 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-19] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h841 hm arg)
  exact h419 hm v0 _s0 v1

private theorem h928 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,34,83,84,85,86,87,88] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 81 := fun arg => h926 hm arg
  exact h421 hm v0 v1 _s0 v2 v3 v4 v5 v6 v7

private theorem h929 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h423 hm _s0 v0 v1

private theorem h930 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-84] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h424 hm _s0 v0 v1

private theorem h931 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-85] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h425 hm _s0 v0 v1

private theorem h932 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-86] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h426 hm _s0 v0 v1

private theorem h933 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-87] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h427 hm _s0 v0 v1

private theorem h934 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h428 hm _s0 v0 v1

private theorem h935 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,6,81,84,85,86,87,88] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 81 := fun arg => h926 hm arg
  exact h438 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h936 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,30,81,84,85,86,87,88] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 81 := fun arg => h926 hm arg
  exact h439 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h937 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,8,81,83,85,86,87,88] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 81 := fun arg => h926 hm arg
  exact h447 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h938 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,28,81,83,85,86,87,88] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 81 := fun arg => h926 hm arg
  exact h448 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h939 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,10,81,83,84,86,87,88] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 81 := fun arg => h926 hm arg
  exact h456 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h940 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,26,81,83,84,86,87,88] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 81 := fun arg => h926 hm arg
  exact h457 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h941 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,12,81,83,84,85,87,88] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 81 := fun arg => h926 hm arg
  exact h465 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h942 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,24,81,83,84,85,87,88] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 81 := fun arg => h926 hm arg
  exact h466 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h943 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,14,81,83,84,85,86,88] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 81 := fun arg => h926 hm arg
  exact h474 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h944 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,22,81,83,84,85,86,88] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 81 := fun arg => h926 hm arg
  exact h475 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h945 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,20,81,83,84,85,86,87] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 81 := fun arg => h926 hm arg
  exact h484 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h946 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-81] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h485 hm _s0 v0 v1

private theorem h947 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-83] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h487 hm _s0 v0 v1

private theorem h948 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-84] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h488 hm _s0 v0 v1

private theorem h949 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-85] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h489 hm _s0 v0 v1

private theorem h950 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-86] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h490 hm _s0 v0 v1

private theorem h951 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-87] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h491 hm _s0 v0 v1

private theorem h952 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h840 hm arg)
  have _s1 : p 34 := Classical.byContradiction (fun arg => h843 hm arg)
  exact h494 hm v0 _s0 _s1

private theorem h953 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h918 hm arg
  exact h499 hm v0 _s0

private theorem h954 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-21] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h841 hm arg)
  exact h515 hm v0 _s0 v1

private theorem h955 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h518 hm _s0 _s1 v0

private theorem h956 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h520 hm _s0 _s1 v0

private theorem h957 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h521 hm _s0 _s1 v0

private theorem h958 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h522 hm _s0 _s1 v0

private theorem h959 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h523 hm _s0 _s1 v0

private theorem h960 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h524 hm _s0 _s1 v0

private theorem h961 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : ¬p 95 := fun arg => h960 hm arg
  exact h954 hm _s0 v0

private theorem h962 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h961 hm arg
  exact h13 hm v0 _s0

private theorem h963 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h961 hm arg
  exact h66 hm v0 _s0

private theorem h964 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h961 hm arg
  exact h90 hm v0 _s0

private theorem h965 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h961 hm arg
  exact h125 hm v0 _s0

private theorem h966 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h961 hm arg
  exact h173 hm v0 _s0

private theorem h967 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h961 hm arg
  exact h236 hm v0 _s0

private theorem h968 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h961 hm arg
  exact h415 hm v0 _s0

private theorem h969 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34] := by
  intro v0 v1
  have _s0 : p 88 := Classical.byContradiction (fun arg => h952 hm arg)
  exact h527 hm v0 v1 _s0

private theorem h970 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30] := by
  intro v0 v1
  have _s0 : p 88 := Classical.byContradiction (fun arg => h952 hm arg)
  exact h545 hm v0 v1 _s0

private theorem h971 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28] := by
  intro v0 v1
  have _s0 : p 88 := Classical.byContradiction (fun arg => h952 hm arg)
  exact h554 hm v0 v1 _s0

private theorem h972 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26] := by
  intro v0 v1
  have _s0 : p 88 := Classical.byContradiction (fun arg => h952 hm arg)
  exact h563 hm v0 v1 _s0

private theorem h973 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24] := by
  intro v0 v1
  have _s0 : p 88 := Classical.byContradiction (fun arg => h952 hm arg)
  exact h572 hm v0 v1 _s0

private theorem h974 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-3] := by
  intro v0 v1
  have _s0 : p 34 := Classical.byContradiction (fun arg => h843 hm arg)
  exact h590 hm v0 v1 _s0

private theorem h975 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h918 hm arg
  exact h595 hm v0 _s0

private theorem h976 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-23] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h841 hm arg)
  exact h608 hm v0 _s0 v1

private theorem h977 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,4,98,100,101,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 98 := fun arg => h975 hm arg
  exact h609 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h978 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-98] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h611 hm v0 _s0 v1

private theorem h979 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-100] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h613 hm v0 _s0 v1

private theorem h980 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-101] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h614 hm v0 _s0 v1

private theorem h981 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-102] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h615 hm v0 _s0 v1

private theorem h982 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-103] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h616 hm v0 _s0 v1

private theorem h983 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,6,97,100,101,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 98 := fun arg => h975 hm arg
  exact h617 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h984 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,34,97,100,101,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 98 := fun arg => h975 hm arg
  exact h618 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h985 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,10,97,98,101,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 98 := fun arg => h975 hm arg
  exact h633 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h986 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,30,97,98,101,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 98 := fun arg => h975 hm arg
  exact h634 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h987 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,12,97,98,100,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 98 := fun arg => h975 hm arg
  exact h641 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h988 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,28,97,98,100,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 98 := fun arg => h975 hm arg
  exact h642 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h989 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,14,97,98,100,101,103] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 98 := fun arg => h975 hm arg
  exact h649 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h990 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,26,97,98,100,101,103] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 98 := fun arg => h975 hm arg
  exact h650 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h991 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,24,97,98,100,101,102] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 98 := fun arg => h975 hm arg
  exact h658 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h992 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-97] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h659 hm _s0 v0 v1

private theorem h993 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-98] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h660 hm _s0 v0 v1

private theorem h994 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-100] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h662 hm _s0 v0 v1

private theorem h995 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-101] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h663 hm _s0 v0 v1

private theorem h996 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-102] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h664 hm _s0 v0 v1

private theorem h997 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-5] := by
  intro v0 v1
  have _s0 : p 34 := Classical.byContradiction (fun arg => h843 hm arg)
  exact h667 hm v0 v1 _s0

private theorem h998 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h918 hm arg
  exact h672 hm v0 _s0

private theorem h999 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-25] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h841 hm arg)
  exact h682 hm v0 _s0 v1

private theorem h1000 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,6,105,107,108,109] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 105 := fun arg => h998 hm arg
  exact h683 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1001 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-105] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h685 hm v0 _s0 v1

private theorem h1002 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-107] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h687 hm v0 _s0 v1

private theorem h1003 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-108] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h688 hm v0 _s0 v1

private theorem h1004 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-109] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h689 hm v0 _s0 v1

private theorem h1005 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,8,104,107,108,109] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 105 := fun arg => h998 hm arg
  exact h690 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1006 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,34,104,107,108,109] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 105 := fun arg => h998 hm arg
  exact h691 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1007 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,12,104,105,108,109] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 105 := fun arg => h998 hm arg
  exact h704 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1008 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,30,104,105,108,109] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 105 := fun arg => h998 hm arg
  exact h705 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1009 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,14,104,105,107,109] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 105 := fun arg => h998 hm arg
  exact h711 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1010 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,28,104,105,107,109] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 105 := fun arg => h998 hm arg
  exact h712 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1011 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,26,104,105,107,108] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 105 := fun arg => h998 hm arg
  exact h719 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1012 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-104] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h720 hm _s0 v0 v1

private theorem h1013 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-105] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h721 hm _s0 v0 v1

private theorem h1014 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-107] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h723 hm _s0 v0 v1

private theorem h1015 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-108] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h724 hm _s0 v0 v1

private theorem h1016 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-7] := by
  intro v0 v1
  have _s0 : p 34 := Classical.byContradiction (fun arg => h843 hm arg)
  exact h727 hm v0 v1 _s0

private theorem h1017 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h918 hm arg
  exact h732 hm v0 _s0

private theorem h1018 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-27] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h841 hm arg)
  exact h739 hm v0 _s0 v1

private theorem h1019 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,8,111,113,114] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 111 := fun arg => h1017 hm arg
  exact h740 hm v0 v1 v2 _s0 v3 v4

private theorem h1020 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-111] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h742 hm v0 _s0 v1

private theorem h1021 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-113] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h744 hm v0 _s0 v1

private theorem h1022 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-114] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h745 hm v0 _s0 v1

private theorem h1023 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,10,110,113,114] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 111 := fun arg => h1017 hm arg
  exact h746 hm v0 v1 v2 _s0 v3 v4

private theorem h1024 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,34,110,113,114] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 111 := fun arg => h1017 hm arg
  exact h747 hm v0 v1 v2 _s0 v3 v4

private theorem h1025 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,14,110,111,114] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 111 := fun arg => h1017 hm arg
  exact h758 hm v0 v1 v2 v3 _s0 v4

private theorem h1026 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,30,110,111,114] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 111 := fun arg => h1017 hm arg
  exact h759 hm v0 v1 v2 v3 _s0 v4

private theorem h1027 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,28,110,111,113] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 111 := fun arg => h1017 hm arg
  exact h765 hm v0 v1 v2 v3 _s0 v4

private theorem h1028 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-110] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h766 hm _s0 v0 v1

private theorem h1029 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-111] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h767 hm _s0 v0 v1

private theorem h1030 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-113] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h769 hm _s0 v0 v1

private theorem h1031 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-9] := by
  intro v0 v1
  have _s0 : p 34 := Classical.byContradiction (fun arg => h843 hm arg)
  exact h772 hm v0 v1 _s0

private theorem h1032 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h918 hm arg
  exact h777 hm v0 _s0

private theorem h1033 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [118,-29] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h841 hm arg)
  exact h781 hm v0 _s0 v1

private theorem h1034 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,10,116,118] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 116 := fun arg => h1032 hm arg
  exact h782 hm v0 v1 v2 _s0 v3

private theorem h1035 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-116] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h784 hm v0 _s0 v1

private theorem h1036 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-118] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h786 hm v0 _s0 v1

private theorem h1037 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,12,115,118] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 116 := fun arg => h1032 hm arg
  exact h787 hm v0 v1 v2 _s0 v3

private theorem h1038 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,34,115,118] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 116 := fun arg => h1032 hm arg
  exact h788 hm v0 v1 v2 _s0 v3

private theorem h1039 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,30,115,116] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 116 := fun arg => h1032 hm arg
  exact h798 hm v0 v1 v2 v3 _s0

private theorem h1040 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-115] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h799 hm _s0 v0 v1

private theorem h1041 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-116] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h800 hm _s0 v0 v1

private theorem h1042 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-11] := by
  intro v0 v1
  have _s0 : p 34 := Classical.byContradiction (fun arg => h843 hm arg)
  exact h804 hm v0 v1 _s0

private theorem h1043 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h918 hm arg
  exact h809 hm v0 _s0

private theorem h1044 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,12,120] := by
  intro v0 v1 v2
  have _s0 : ¬p 120 := fun arg => h1043 hm arg
  exact h811 hm v0 v1 v2 _s0

private theorem h1045 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-120] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h813 hm v0 _s0 v1

private theorem h1046 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,14,119] := by
  intro v0 v1 v2
  have _s0 : ¬p 120 := fun arg => h1043 hm arg
  exact h815 hm v0 v1 v2 _s0

private theorem h1047 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,34,119] := by
  intro v0 v1 v2
  have _s0 : ¬p 120 := fun arg => h1043 hm arg
  exact h816 hm v0 v1 v2 _s0

private theorem h1048 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-13] := by
  intro v0 v1
  have _s0 : p 34 := Classical.byContradiction (fun arg => h843 hm arg)
  exact h825 hm v0 v1 _s0

private theorem h1049 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [123,-33] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h841 hm arg)
  exact h828 hm v0 _s0 v1

private theorem h1050 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-123] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h831 hm v0 _s0 v1

private theorem h1051 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-122] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h834 hm _s0 v0 v1

private theorem h1052 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h841 hm arg)
  have _s1 : p 34 := Classical.byContradiction (fun arg => h843 hm arg)
  exact h837 hm v0 _s0 _s1

private theorem h1053 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13,-123] := by
  intro v0 v1
  have _s0 : ¬p 89 := fun arg => h955 hm arg
  have _s1 : ¬p 94 := fun arg => h959 hm arg
  have _s2 : ¬p 93 := fun arg => h958 hm arg
  have _s3 : ¬p 62 := fun arg => h966 hm arg
  have _s4 : ¬p 74 := fun arg => h920 hm arg
  have _s5 : ¬p 92 := fun arg => h957 hm arg
  have _s6 : p 32 := Classical.byContradiction (fun arg => h827 hm v1 arg)
  have _s7 : ¬p 2 := fun arg => h497 hm _s0 arg _s6
  have _s8 : ¬p 46 := fun arg => h56 hm arg _s7
  have _s9 : p 80 := Classical.byContradiction (fun arg => h925 hm arg _s6)
  have _s10 : ¬p 19 := fun arg => h946 hm arg _s9
  have _s11 : ¬p 45 := fun arg => h60 hm arg _s10 _s8
  have _s12 : ¬p 18 := fun arg => h848 hm _s11 arg
  have _s13 : ¬p 63 := fun arg => h176 hm arg _s12
  have _s14 : ¬p 96 := fun arg => h588 hm arg _s7
  have _s15 : ¬p 60 := fun arg => h166 hm arg _s7
  have _s16 : ¬p 13 := fun arg => h1050 hm arg v1
  have _s17 : ¬p 22 := fun arg => h512 hm _s1 v0 arg
  have _s18 : p 119 := Classical.byContradiction (fun arg => h807 hm arg v0 _s6)
  have _s19 : ¬p 61 := fun arg => h170 hm arg _s17
  have _s20 : ¬p 102 := fun arg => h607 hm arg _s17
  have _s21 : ¬p 11 := fun arg => h1045 hm arg _s18
  have _s22 : p 118 := Classical.byContradiction (fun arg => h1046 hm _s18 _s16 arg)
  have _s23 : p 10 := Classical.byContradiction (fun arg => h802 hm _s22 arg)
  have _s24 : p 64 := Classical.byContradiction (fun arg => h877 hm arg _s23)
  have _s25 : ¬p 24 := fun arg => h509 hm _s2 _s23 arg
  have _s26 : p 59 := Classical.byContradiction (fun arg => h216 hm _s24 _s21 arg _s15 _s19 _s3 _s13)
  have _s27 : ¬p 101 := fun arg => h604 hm arg _s25
  have _s28 : p 26 := Classical.byContradiction (fun arg => h164 hm _s26 arg)
  have _s29 : ¬p 4 := fun arg => h308 hm _s4 arg _s28
  have _s30 : ¬p 8 := fun arg => h506 hm _s5 arg _s28
  have _s31 : p 100 := Classical.byContradiction (fun arg => h602 hm arg _s23 _s28)
  have _s32 : ¬p 97 := fun arg => h591 hm arg _s29
  have _s33 : ¬p 99 := fun arg => h597 hm arg _s30
  exact h987 hm _s31 _s21 _s14 _s32 _s33 _s27 _s20

private theorem h1054 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,51,53] := by
  intro v0 v1 v2
  have _s0 : ¬p 51 := fun arg => h964 hm arg
  have _s1 : p 6 := Classical.byContradiction (fun arg => h32 hm v0 arg)
  have _s2 : ¬p 7 := fun arg => h33 hm v0 arg
  have _s3 : p 53 := Classical.byContradiction (fun arg => h859 hm arg _s1)
  exact h113 hm _s3 _s2 v1 _s0 v2

private theorem h1055 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,49] := by
  intro v0 v1
  have _s0 : ¬p 47 := fun arg => h963 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h29 hm v0 arg)
  have _s2 : ¬p 5 := fun arg => h30 hm v0 arg
  have _s3 : p 49 := Classical.byContradiction (fun arg => h853 hm arg _s1)
  exact h82 hm _s3 _s2 _s0 v1

private theorem h1056 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-123] := by
  intro v0 v1
  have _s0 : ¬p 89 := fun arg => h955 hm arg
  have _s1 : ¬p 75 := fun arg => h921 hm arg
  have _s2 : ¬p 91 := fun arg => h956 hm arg
  have _s3 : ¬p 69 := fun arg => h967 hm arg
  have _s4 : ¬p 12 := fun arg => h1053 hm arg v1
  have _s5 : ¬p 71 := fun arg => h241 hm arg _s4
  have _s6 : p 32 := Classical.byContradiction (fun arg => h827 hm v1 arg)
  have _s7 : ¬p 2 := fun arg => h497 hm _s0 arg _s6
  have _s8 : ¬p 46 := fun arg => h56 hm arg _s7
  have _s9 : p 80 := Classical.byContradiction (fun arg => h925 hm arg _s6)
  have _s10 : ¬p 19 := fun arg => h946 hm arg _s9
  have _s11 : ¬p 45 := fun arg => h60 hm arg _s10 _s8
  have _s12 : ¬p 18 := fun arg => h848 hm _s11 arg
  have _s13 : ¬p 70 := fun arg => h239 hm arg _s12
  have _s14 : ¬p 52 := fun arg => h93 hm arg _s12
  have _s15 : ¬p 66 := fun arg => h226 hm arg _s7
  have _s16 : p 6 := Classical.byContradiction (fun arg => h32 hm v0 arg)
  have _s17 : ¬p 7 := fun arg => h33 hm v0 arg
  have _s18 : p 50 := Classical.byContradiction (fun arg => h1054 hm v0 arg _s14)
  have _s19 : ¬p 24 := fun arg => h311 hm _s1 _s16 arg
  have _s20 : ¬p 28 := fun arg => h503 hm _s2 _s16 arg
  have _s21 : p 22 := Classical.byContradiction (fun arg => h87 hm _s18 arg)
  have _s22 : ¬p 67 := fun arg => h230 hm arg _s19
  have _s23 : ¬p 65 := fun arg => h224 hm arg _s20
  have _s24 : p 68 := Classical.byContradiction (fun arg => h234 hm arg _s16 _s21)
  exact h268 hm _s24 _s17 _s23 _s15 _s22 _s3 _s13 _s5

private theorem h1057 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,-123] := by
  intro v0 v1
  have _s0 : ¬p 89 := fun arg => h955 hm arg
  have _s1 : ¬p 56 := fun arg => h965 hm arg
  have _s2 : ¬p 12 := fun arg => h1053 hm arg v1
  have _s3 : ¬p 121 := fun arg => h823 hm arg _s2
  have _s4 : p 33 := Classical.byContradiction (fun arg => h833 hm v1 arg _s3)
  have _s5 : ¬p 84 := fun arg => h931 hm _s4 arg
  have _s6 : p 32 := Classical.byContradiction (fun arg => h827 hm v1 arg)
  have _s7 : ¬p 2 := fun arg => h497 hm _s0 arg _s6
  have _s8 : ¬p 46 := fun arg => h56 hm arg _s7
  have _s9 : p 80 := Classical.byContradiction (fun arg => h925 hm arg _s6)
  have _s10 : ¬p 19 := fun arg => h946 hm arg _s9
  have _s11 : ¬p 45 := fun arg => h60 hm arg _s10 _s8
  have _s12 : ¬p 18 := fun arg => h848 hm _s11 arg
  have _s13 : ¬p 57 := fun arg => h128 hm arg _s12
  have _s14 : ¬p 55 := fun arg => h121 hm arg _s7
  have _s15 : p 8 := Classical.byContradiction (fun arg => h35 hm v0 arg)
  have _s16 : ¬p 9 := fun arg => h36 hm v0 arg
  have _s17 : p 58 := Classical.byContradiction (fun arg => h867 hm arg _s15)
  have _s18 : ¬p 24 := fun arg => h410 hm _s5 _s15 arg
  have _s19 : p 54 := Classical.byContradiction (fun arg => h157 hm _s17 _s16 arg _s14 _s1 _s13)
  exact h119 hm _s19 _s18

private theorem h1058 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123] := by
  intro v0
  have _s0 : ¬p 89 := fun arg => h955 hm arg
  have _s1 : p 32 := Classical.byContradiction (fun arg => h827 hm v0 arg)
  have _s2 : ¬p 2 := fun arg => h497 hm _s0 arg _s1
  have _s3 : ¬p 37 := fun arg => h26 hm arg _s2
  have _s4 : ¬p 48 := fun arg => h68 hm arg _s2
  have _s5 : ¬p 12 := fun arg => h1053 hm arg v0
  have _s6 : ¬p 42 := fun arg => h41 hm arg _s5
  have _s7 : ¬p 119 := fun arg => h805 hm arg _s5
  have _s8 : ¬p 38 := fun arg => h1055 hm arg _s4
  have _s9 : ¬p 39 := fun arg => h1056 hm arg v0
  have _s10 : ¬p 40 := fun arg => h1057 hm arg v0
  have _s11 : p 41 := Classical.byContradiction (fun arg => h846 hm _s3 _s8 _s9 _s10 arg _s6)
  have _s12 : p 10 := Classical.byContradiction (fun arg => h38 hm _s11 arg)
  have _s13 : ¬p 11 := fun arg => h39 hm _s11 arg
  have _s14 : p 118 := Classical.byContradiction (fun arg => h1042 hm arg _s12)
  exact h1044 hm _s14 _s13 _s7

private theorem h1059 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : ¬p 122 := fun arg => h1058 hm arg
  exact h1049 hm _s0 v0

private theorem h1060 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h1059 hm arg
  exact h19 hm v0 _s0

private theorem h1061 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h1059 hm arg
  exact h397 hm v0 _s0

private theorem h1062 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h1059 hm arg
  exact h592 hm v0 _s0

private theorem h1063 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h1059 hm arg
  exact h669 hm v0 _s0

private theorem h1064 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h1059 hm arg
  exact h729 hm v0 _s0

private theorem h1065 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h1059 hm arg
  exact h774 hm v0 _s0

private theorem h1066 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h1059 hm arg
  exact h806 hm v0 _s0

private theorem h1067 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : ¬p 119 := fun arg => h1066 hm arg
  have _s1 : p 10 := Classical.byContradiction (fun arg => h38 hm v0 arg)
  have _s2 : ¬p 11 := fun arg => h39 hm v0 arg
  have _s3 : p 118 := Classical.byContradiction (fun arg => h1042 hm arg _s1)
  exact h1044 hm _s3 _s2 _s0

private theorem h1068 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,40,43,41] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 47 := fun arg => h963 hm arg
  have _s1 : ¬p 41 := fun arg => h1067 hm arg
  have _s2 : p 37 := Classical.byContradiction (fun arg => h846 hm arg v0 v1 v3 _s1 v2)
  have _s3 : p 2 := Classical.byContradiction (fun arg => h26 hm _s2 arg)
  have _s4 : ¬p 3 := fun arg => h27 hm _s2 arg
  have _s5 : p 46 := Classical.byContradiction (fun arg => h849 hm arg _s3)
  have _s6 : p 45 := Classical.byContradiction (fun arg => h62 hm _s5 _s4 arg)
  have _s7 : p 18 := Classical.byContradiction (fun arg => h54 hm _s6 arg)
  have _s8 : p 48 := Classical.byContradiction (fun arg => h70 hm arg _s3 _s7)
  have _s9 : p 49 := Classical.byContradiction (fun arg => h78 hm _s8 _s4 _s0 arg)
  have _s10 : ¬p 5 := fun arg => h857 hm arg _s8
  have _s11 : p 4 := Classical.byContradiction (fun arg => h71 hm _s9 arg)
  exact h31 hm v0 _s11 _s10

private theorem h1069 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,41,43] := by
  intro v0 v1 v2
  have _s0 : ¬p 69 := fun arg => h967 hm arg
  have _s1 : ¬p 93 := fun arg => h958 hm arg
  have _s2 : ¬p 104 := fun arg => h1063 hm arg
  have _s3 : ¬p 78 := fun arg => h924 hm arg
  have _s4 : ¬p 73 := fun arg => h919 hm arg
  have _s5 : ¬p 74 := fun arg => h920 hm arg
  have _s6 : p 38 := Classical.byContradiction (fun arg => h1068 hm arg v0 v2 v1)
  have _s7 : p 4 := Classical.byContradiction (fun arg => h29 hm _s6 arg)
  have _s8 : ¬p 5 := fun arg => h30 hm _s6 arg
  have _s9 : p 48 := Classical.byContradiction (fun arg => h1055 hm _s6 arg)
  have _s10 : ¬p 26 := fun arg => h308 hm _s5 _s7 arg
  have _s11 : p 103 := Classical.byContradiction (fun arg => h997 hm arg _s7)
  have _s12 : p 2 := Classical.byContradiction (fun arg => h68 hm _s9 arg)
  have _s13 : p 18 := Classical.byContradiction (fun arg => h69 hm _s9 arg)
  have _s14 : ¬p 66 := fun arg => h227 hm arg _s10
  have _s15 : ¬p 107 := fun arg => h678 hm arg _s10
  have _s16 : ¬p 28 := fun arg => h305 hm _s4 _s12 arg
  have _s17 : ¬p 12 := fun arg => h320 hm _s3 arg _s13
  have _s18 : p 52 := Classical.byContradiction (fun arg => h94 hm arg _s7 _s13)
  have _s19 : ¬p 65 := fun arg => h224 hm arg _s16
  have _s20 : ¬p 106 := fun arg => h675 hm arg _s16
  have _s21 : ¬p 71 := fun arg => h241 hm arg _s17
  have _s22 : ¬p 7 := fun arg => h865 hm arg _s18
  have _s23 : p 108 := Classical.byContradiction (fun arg => h1000 hm _s11 _s8 _s2 _s20 _s15 arg)
  have _s24 : ¬p 6 := fun arg => h34 hm v0 arg _s22
  have _s25 : p 24 := Classical.byContradiction (fun arg => h681 hm _s23 arg)
  have _s26 : ¬p 68 := fun arg => h232 hm arg _s24
  have _s27 : ¬p 10 := fun arg => h509 hm _s1 arg _s25
  have _s28 : p 67 := Classical.byContradiction (fun arg => h231 hm arg _s7 _s25)
  have _s29 : ¬p 70 := fun arg => h238 hm arg _s27
  exact h260 hm _s28 _s8 _s19 _s14 _s26 _s0 _s29 _s21

private theorem h1070 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : ¬p 75 := fun arg => h921 hm arg
  have _s1 : ¬p 91 := fun arg => h956 hm arg
  have _s2 : ¬p 110 := fun arg => h1064 hm arg
  have _s3 : ¬p 74 := fun arg => h920 hm arg
  have _s4 : ¬p 92 := fun arg => h957 hm arg
  have _s5 : ¬p 41 := fun arg => h1067 hm arg
  have _s6 : ¬p 62 := fun arg => h966 hm arg
  have _s7 : p 6 := Classical.byContradiction (fun arg => h32 hm v0 arg)
  have _s8 : ¬p 7 := fun arg => h33 hm v0 arg
  have _s9 : ¬p 24 := fun arg => h311 hm _s0 _s7 arg
  have _s10 : ¬p 28 := fun arg => h503 hm _s1 _s7 arg
  have _s11 : p 109 := Classical.byContradiction (fun arg => h1016 hm arg _s7)
  have _s12 : ¬p 60 := fun arg => h167 hm arg _s9
  have _s13 : ¬p 112 := fun arg => h735 hm arg _s10
  have _s14 : ¬p 27 := fun arg => h1028 hm arg _s11
  have _s15 : p 113 := Classical.byContradiction (fun arg => h1019 hm _s11 _s8 _s2 _s13 arg)
  have _s16 : p 26 := Classical.byContradiction (fun arg => h738 hm _s15 arg)
  have _s17 : p 59 := Classical.byContradiction (fun arg => h876 hm arg _s16)
  have _s18 : ¬p 4 := fun arg => h308 hm _s3 arg _s16
  have _s19 : ¬p 8 := fun arg => h506 hm _s4 arg _s16
  have _s20 : ¬p 11 := fun arg => h883 hm arg _s17
  have _s21 : ¬p 61 := fun arg => h169 hm arg _s18
  have _s22 : ¬p 63 := fun arg => h175 hm arg _s19
  have _s23 : ¬p 10 := fun arg => h40 hm _s5 arg _s20
  have _s24 : p 64 := Classical.byContradiction (fun arg => h182 hm _s17 _s14 _s12 _s21 _s6 _s22 arg)
  exact h178 hm _s24 _s23

private theorem h1071 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43] := by
  intro v0
  have _s0 : ¬p 39 := fun arg => h1070 hm arg
  have _s1 : ¬p 76 := fun arg => h922 hm arg
  have _s2 : ¬p 92 := fun arg => h957 hm arg
  have _s3 : ¬p 115 := fun arg => h1065 hm arg
  have _s4 : ¬p 73 := fun arg => h919 hm arg
  have _s5 : ¬p 97 := fun arg => h1062 hm arg
  have _s6 : p 40 := Classical.byContradiction (fun arg => h1069 hm _s0 arg v0)
  have _s7 : p 8 := Classical.byContradiction (fun arg => h35 hm _s6 arg)
  have _s8 : ¬p 9 := fun arg => h36 hm _s6 arg
  have _s9 : ¬p 22 := fun arg => h314 hm _s1 _s7 arg
  have _s10 : ¬p 26 := fun arg => h506 hm _s2 _s7 arg
  have _s11 : p 114 := Classical.byContradiction (fun arg => h1031 hm arg _s7)
  have _s12 : ¬p 102 := fun arg => h607 hm arg _s9
  have _s13 : ¬p 100 := fun arg => h601 hm arg _s10
  have _s14 : p 117 := Classical.byContradiction (fun arg => h1034 hm _s11 _s8 _s3 arg)
  have _s15 : p 28 := Classical.byContradiction (fun arg => h780 hm _s14 arg)
  have _s16 : p 65 := Classical.byContradiction (fun arg => h888 hm arg _s15)
  have _s17 : ¬p 2 := fun arg => h305 hm _s4 arg _s15
  have _s18 : p 99 := Classical.byContradiction (fun arg => h599 hm arg _s7 _s15)
  have _s19 : ¬p 13 := fun arg => h896 hm arg _s16
  have _s20 : ¬p 96 := fun arg => h588 hm arg _s17
  have _s21 : p 101 := Classical.byContradiction (fun arg => h985 hm _s18 _s8 _s20 _s5 _s13 arg _s12)
  have _s22 : ¬p 12 := fun arg => h43 hm v0 arg _s19
  exact h603 hm _s21 _s22

private theorem h1072 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 42 := Classical.byContradiction (fun arg => h1071 hm arg)
  exact h41 hm _s0 v0

private theorem h1073 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : p 42 := Classical.byContradiction (fun arg => h1071 hm arg)
  exact h42 hm _s0 v0

private theorem h1074 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1072 hm arg)
  exact h889 hm v0 _s0

private theorem h1075 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1072 hm arg)
  have _s1 : ¬p 78 := fun arg => h924 hm arg
  exact h320 hm _s1 _s0 v0

private theorem h1076 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1072 hm arg)
  have _s1 : ¬p 94 := fun arg => h959 hm arg
  exact h512 hm _s1 _s0 v0

private theorem h1077 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1072 hm arg)
  exact h1048 hm v0 _s0

private theorem h1078 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 121 := Classical.byContradiction (fun arg => h1077 hm arg)
  have _s1 : ¬p 13 := fun arg => h1073 hm arg
  have _s2 : ¬p 122 := fun arg => h1058 hm arg
  exact h829 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h1078 hm)

theorem decoded : (numeric data).relabel (decode 7 9) = specification 7 9 [] := by rfl

theorem covered : (specification 7 9 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 7 9) unsat

#print axioms covered

end Green28R06.Pair07x09

