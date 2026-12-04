import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair07x10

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
   [-38,37],
   [18],
   [38],
   [-39,1]]

private def chunk1 : List (List Int) :=
  [[-39,-2],
   [39,-1,2],
   [-40,3],
   [-40,-4],
   [40,-3,4],
   [-41,5],
   [-41,-6],
   [41,-5,6],
   [-42,7],
   [-42,-8],
   [42,-7,8],
   [-43,9],
   [-43,-10],
   [43,-9,10],
   [-44,11],
   [-44,-12],
   [44,-11,12],
   [-45,13],
   [-45,-14],
   [45,-13,14],
   [-46,15],
   [-46,-16],
   [46,-15,16],
   [39,40,41,42,43,44,45,46]]

private def chunk2 : List (List Int) :=
  [[-47,1],
   [-47,17],
   [47,-1,-17],
   [-47,2],
   [-47,18],
   [-48,1],
   [-48,19],
   [48,-1,-19],
   [-49,3],
   [-49,17],
   [49,-3,-17],
   [-48,2,49],
   [-48,20,49],
   [-2,-20,-49],
   [-49,4,48],
   [-49,18,48],
   [-4,-18,-48],
   [-50,1],
   [-50,21],
   [50,-1,-21],
   [-51,3],
   [-51,19],
   [51,-3,-19],
   [-52,5]]

private def chunk3 : List (List Int) :=
  [[-52,17],
   [52,-5,-17],
   [-50,2,51,52],
   [-50,22,51,52],
   [-2,-22,-51],
   [-2,-22,-52],
   [-51,4,50,52],
   [-51,20,50,52],
   [-4,-20,-50],
   [-4,-20,-52],
   [-52,6,50,51],
   [-52,18,50,51],
   [-6,-18,-50],
   [-6,-18,-51],
   [-53,1],
   [-53,23],
   [53,-1,-23],
   [-54,3],
   [-54,21],
   [54,-3,-21],
   [-55,5],
   [-55,19],
   [55,-5,-19],
   [-56,7]]

private def chunk4 : List (List Int) :=
  [[-56,17],
   [56,-7,-17],
   [-53,2,54,55,56],
   [-53,24,54,55,56],
   [-2,-24,-54],
   [-2,-24,-55],
   [-2,-24,-56],
   [-54,4,53,55,56],
   [-54,22,53,55,56],
   [-4,-22,-53],
   [-4,-22,-55],
   [-4,-22,-56],
   [-55,6,53,54,56],
   [-55,20,53,54,56],
   [-6,-20,-53],
   [-6,-20,-54],
   [-6,-20,-56],
   [-56,8,53,54,55],
   [-56,18,53,54,55],
   [-8,-18,-53],
   [-8,-18,-54],
   [-8,-18,-55],
   [-57,1],
   [-57,25]]

private def chunk5 : List (List Int) :=
  [[57,-1,-25],
   [-58,3],
   [-58,23],
   [58,-3,-23],
   [-59,5],
   [-59,21],
   [59,-5,-21],
   [-60,7],
   [-60,19],
   [60,-7,-19],
   [-61,9],
   [-61,17],
   [61,-9,-17],
   [-57,2,58,59,60,61],
   [-57,26,58,59,60,61],
   [-2,-26,-58],
   [-2,-26,-59],
   [-2,-26,-60],
   [-2,-26,-61],
   [-58,4,57,59,60,61],
   [-58,24,57,59,60,61],
   [-4,-24,-57],
   [-4,-24,-59],
   [-4,-24,-60]]

private def chunk6 : List (List Int) :=
  [[-4,-24,-61],
   [-59,6,57,58,60,61],
   [-59,22,57,58,60,61],
   [-6,-22,-57],
   [-6,-22,-58],
   [-6,-22,-60],
   [-6,-22,-61],
   [-60,8,57,58,59,61],
   [-60,20,57,58,59,61],
   [-8,-20,-57],
   [-8,-20,-58],
   [-8,-20,-59],
   [-8,-20,-61],
   [-61,10,57,58,59,60],
   [-61,18,57,58,59,60],
   [-10,-18,-57],
   [-10,-18,-58],
   [-10,-18,-59],
   [-10,-18,-60],
   [-62,1],
   [-62,27],
   [62,-1,-27],
   [-63,3],
   [-63,25]]

private def chunk7 : List (List Int) :=
  [[63,-3,-25],
   [-64,5],
   [-64,23],
   [64,-5,-23],
   [-65,7],
   [-65,21],
   [65,-7,-21],
   [-66,9],
   [-66,19],
   [66,-9,-19],
   [-67,11],
   [-67,17],
   [67,-11,-17],
   [-62,2,63,64,65,66,67],
   [-62,28,63,64,65,66,67],
   [-2,-28,-63],
   [-2,-28,-64],
   [-2,-28,-65],
   [-2,-28,-66],
   [-2,-28,-67],
   [-63,4,62,64,65,66,67],
   [-63,26,62,64,65,66,67],
   [-4,-26,-62],
   [-4,-26,-64]]

private def chunk8 : List (List Int) :=
  [[-4,-26,-65],
   [-4,-26,-66],
   [-4,-26,-67],
   [-64,6,62,63,65,66,67],
   [-64,24,62,63,65,66,67],
   [-6,-24,-62],
   [-6,-24,-63],
   [-6,-24,-65],
   [-6,-24,-66],
   [-6,-24,-67],
   [-65,8,62,63,64,66,67],
   [-65,22,62,63,64,66,67],
   [-8,-22,-62],
   [-8,-22,-63],
   [-8,-22,-64],
   [-8,-22,-66],
   [-8,-22,-67],
   [-66,10,62,63,64,65,67],
   [-66,20,62,63,64,65,67],
   [-10,-20,-62],
   [-10,-20,-63],
   [-10,-20,-64],
   [-10,-20,-65],
   [-10,-20,-67]]

private def chunk9 : List (List Int) :=
  [[-67,12,62,63,64,65,66],
   [-67,18,62,63,64,65,66],
   [-12,-18,-62],
   [-12,-18,-63],
   [-12,-18,-64],
   [-12,-18,-65],
   [-12,-18,-66],
   [-68,1],
   [-68,29],
   [68,-1,-29],
   [-69,3],
   [-69,27],
   [69,-3,-27],
   [-70,5],
   [-70,25],
   [70,-5,-25],
   [-71,7],
   [-71,23],
   [71,-7,-23],
   [-72,9],
   [-72,21],
   [72,-9,-21],
   [-73,11],
   [-73,19]]

private def chunk10 : List (List Int) :=
  [[73,-11,-19],
   [-74,13],
   [-74,17],
   [74,-13,-17],
   [-68,2,69,70,71,72,73,74],
   [-68,30,69,70,71,72,73,74],
   [-2,-30,-69],
   [-2,-30,-70],
   [-2,-30,-71],
   [-2,-30,-72],
   [-2,-30,-73],
   [-2,-30,-74],
   [-69,4,68,70,71,72,73,74],
   [-69,28,68,70,71,72,73,74],
   [-4,-28,-68],
   [-4,-28,-70],
   [-4,-28,-71],
   [-4,-28,-72],
   [-4,-28,-73],
   [-4,-28,-74],
   [-70,6,68,69,71,72,73,74],
   [-70,26,68,69,71,72,73,74],
   [-6,-26,-68],
   [-6,-26,-69]]

private def chunk11 : List (List Int) :=
  [[-6,-26,-71],
   [-6,-26,-72],
   [-6,-26,-73],
   [-6,-26,-74],
   [-71,8,68,69,70,72,73,74],
   [-71,24,68,69,70,72,73,74],
   [-8,-24,-68],
   [-8,-24,-69],
   [-8,-24,-70],
   [-8,-24,-72],
   [-8,-24,-73],
   [-8,-24,-74],
   [-72,10,68,69,70,71,73,74],
   [-72,22,68,69,70,71,73,74],
   [-10,-22,-68],
   [-10,-22,-69],
   [-10,-22,-70],
   [-10,-22,-71],
   [-10,-22,-73],
   [-10,-22,-74],
   [-73,12,68,69,70,71,72,74],
   [-73,20,68,69,70,71,72,74],
   [-12,-20,-68],
   [-12,-20,-69]]

private def chunk12 : List (List Int) :=
  [[-12,-20,-70],
   [-12,-20,-71],
   [-12,-20,-72],
   [-12,-20,-74],
   [-74,14,68,69,70,71,72,73],
   [-74,18,68,69,70,71,72,73],
   [-14,-18,-68],
   [-14,-18,-69],
   [-14,-18,-70],
   [-14,-18,-71],
   [-14,-18,-72],
   [-14,-18,-73],
   [-75,1],
   [-75,31],
   [75,-1,-31],
   [-76,3],
   [-76,29],
   [76,-3,-29],
   [-77,5],
   [-77,27],
   [77,-5,-27],
   [-78,7],
   [-78,25],
   [78,-7,-25]]

private def chunk13 : List (List Int) :=
  [[-79,9],
   [-79,23],
   [79,-9,-23],
   [-80,11],
   [-80,21],
   [80,-11,-21],
   [-81,13],
   [-81,19],
   [81,-13,-19],
   [-82,15],
   [-82,17],
   [82,-15,-17],
   [-75,2,76,77,78,79,80,81,82],
   [-75,32,76,77,78,79,80,81,82],
   [-2,-32,-76],
   [-2,-32,-77],
   [-2,-32,-78],
   [-2,-32,-79],
   [-2,-32,-80],
   [-2,-32,-81],
   [-2,-32,-82],
   [-76,4,75,77,78,79,80,81,82],
   [-76,30,75,77,78,79,80,81,82],
   [-4,-30,-75]]

private def chunk14 : List (List Int) :=
  [[-4,-30,-77],
   [-4,-30,-78],
   [-4,-30,-79],
   [-4,-30,-80],
   [-4,-30,-81],
   [-4,-30,-82],
   [-77,6,75,76,78,79,80,81,82],
   [-77,28,75,76,78,79,80,81,82],
   [-6,-28,-75],
   [-6,-28,-76],
   [-6,-28,-78],
   [-6,-28,-79],
   [-6,-28,-80],
   [-6,-28,-81],
   [-6,-28,-82],
   [-78,8,75,76,77,79,80,81,82],
   [-78,26,75,76,77,79,80,81,82],
   [-8,-26,-75],
   [-8,-26,-76],
   [-8,-26,-77],
   [-8,-26,-79],
   [-8,-26,-80],
   [-8,-26,-81],
   [-8,-26,-82]]

private def chunk15 : List (List Int) :=
  [[-79,10,75,76,77,78,80,81,82],
   [-79,24,75,76,77,78,80,81,82],
   [-10,-24,-75],
   [-10,-24,-76],
   [-10,-24,-77],
   [-10,-24,-78],
   [-10,-24,-80],
   [-10,-24,-81],
   [-10,-24,-82],
   [-80,12,75,76,77,78,79,81,82],
   [-80,22,75,76,77,78,79,81,82],
   [-12,-22,-75],
   [-12,-22,-76],
   [-12,-22,-77],
   [-12,-22,-78],
   [-12,-22,-79],
   [-12,-22,-81],
   [-12,-22,-82],
   [-81,14,75,76,77,78,79,80,82],
   [-81,20,75,76,77,78,79,80,82],
   [-14,-20,-75],
   [-14,-20,-76],
   [-14,-20,-77],
   [-14,-20,-78]]

private def chunk16 : List (List Int) :=
  [[-14,-20,-79],
   [-14,-20,-80],
   [-14,-20,-82],
   [-82,16,75,76,77,78,79,80,81],
   [-82,18,75,76,77,78,79,80,81],
   [-16,-18,-75],
   [-16,-18,-76],
   [-16,-18,-77],
   [-16,-18,-78],
   [-16,-18,-79],
   [-16,-18,-80],
   [-16,-18,-81],
   [-83,1],
   [-83,33],
   [83,-1,-33],
   [-84,3],
   [-84,31],
   [84,-3,-31],
   [-85,5],
   [-85,29],
   [85,-5,-29],
   [-86,7],
   [-86,27],
   [86,-7,-27]]

private def chunk17 : List (List Int) :=
  [[-87,9],
   [-87,25],
   [87,-9,-25],
   [-88,11],
   [-88,23],
   [88,-11,-23],
   [-89,13],
   [-89,21],
   [89,-13,-21],
   [-90,15],
   [-90,19],
   [90,-15,-19],
   [-83,2,84,85,86,87,88,89,90],
   [-83,34,84,85,86,87,88,89,90],
   [-2,-34,-84],
   [-2,-34,-85],
   [-2,-34,-86],
   [-2,-34,-87],
   [-2,-34,-88],
   [-2,-34,-89],
   [-2,-34,-90],
   [-84,4,83,85,86,87,88,89,90],
   [-84,32,83,85,86,87,88,89,90],
   [-4,-32,-83]]

private def chunk18 : List (List Int) :=
  [[-4,-32,-85],
   [-4,-32,-86],
   [-4,-32,-87],
   [-4,-32,-88],
   [-4,-32,-89],
   [-4,-32,-90],
   [-85,6,83,84,86,87,88,89,90],
   [-85,30,83,84,86,87,88,89,90],
   [-6,-30,-83],
   [-6,-30,-84],
   [-6,-30,-86],
   [-6,-30,-87],
   [-6,-30,-88],
   [-6,-30,-89],
   [-6,-30,-90],
   [-86,8,83,84,85,87,88,89,90],
   [-86,28,83,84,85,87,88,89,90],
   [-8,-28,-83],
   [-8,-28,-84],
   [-8,-28,-85],
   [-8,-28,-87],
   [-8,-28,-88],
   [-8,-28,-89],
   [-8,-28,-90]]

private def chunk19 : List (List Int) :=
  [[-87,10,83,84,85,86,88,89,90],
   [-87,26,83,84,85,86,88,89,90],
   [-10,-26,-83],
   [-10,-26,-84],
   [-10,-26,-85],
   [-10,-26,-86],
   [-10,-26,-88],
   [-10,-26,-89],
   [-10,-26,-90],
   [-88,12,83,84,85,86,87,89,90],
   [-88,24,83,84,85,86,87,89,90],
   [-12,-24,-83],
   [-12,-24,-84],
   [-12,-24,-85],
   [-12,-24,-86],
   [-12,-24,-87],
   [-12,-24,-89],
   [-12,-24,-90],
   [-89,14,83,84,85,86,87,88,90],
   [-89,22,83,84,85,86,87,88,90],
   [-14,-22,-83],
   [-14,-22,-84],
   [-14,-22,-85],
   [-14,-22,-86]]

private def chunk20 : List (List Int) :=
  [[-14,-22,-87],
   [-14,-22,-88],
   [-14,-22,-90],
   [-90,16,83,84,85,86,87,88,89],
   [-90,20,83,84,85,86,87,88,89],
   [-16,-20,-83],
   [-16,-20,-84],
   [-16,-20,-85],
   [-16,-20,-86],
   [-16,-20,-87],
   [-16,-20,-88],
   [-16,-20,-89],
   [-91,1],
   [-91,35],
   [91,-1,-35],
   [-92,3],
   [-92,33],
   [92,-3,-33],
   [-93,5],
   [-93,31],
   [93,-5,-31],
   [-94,7],
   [-94,29],
   [94,-7,-29]]

private def chunk21 : List (List Int) :=
  [[-95,9],
   [-95,27],
   [95,-9,-27],
   [-96,11],
   [-96,25],
   [96,-11,-25],
   [-97,13],
   [-97,23],
   [97,-13,-23],
   [-98,15],
   [-98,21],
   [98,-15,-21],
   [-91,2,92,93,94,95,96,97,98],
   [-91,36,92,93,94,95,96,97,98],
   [-2,-36,-92],
   [-2,-36,-93],
   [-2,-36,-94],
   [-2,-36,-95],
   [-2,-36,-96],
   [-2,-36,-97],
   [-2,-36,-98],
   [-92,4,91,93,94,95,96,97,98],
   [-92,34,91,93,94,95,96,97,98],
   [-4,-34,-91]]

private def chunk22 : List (List Int) :=
  [[-4,-34,-93],
   [-4,-34,-94],
   [-4,-34,-95],
   [-4,-34,-96],
   [-4,-34,-97],
   [-4,-34,-98],
   [-93,6,91,92,94,95,96,97,98],
   [-93,32,91,92,94,95,96,97,98],
   [-6,-32,-91],
   [-6,-32,-92],
   [-6,-32,-94],
   [-6,-32,-95],
   [-6,-32,-96],
   [-6,-32,-97],
   [-6,-32,-98],
   [-94,8,91,92,93,95,96,97,98],
   [-94,30,91,92,93,95,96,97,98],
   [-8,-30,-91],
   [-8,-30,-92],
   [-8,-30,-93],
   [-8,-30,-95],
   [-8,-30,-96],
   [-8,-30,-97],
   [-8,-30,-98]]

private def chunk23 : List (List Int) :=
  [[-95,10,91,92,93,94,96,97,98],
   [-95,28,91,92,93,94,96,97,98],
   [-10,-28,-91],
   [-10,-28,-92],
   [-10,-28,-93],
   [-10,-28,-94],
   [-10,-28,-96],
   [-10,-28,-97],
   [-10,-28,-98],
   [-96,12,91,92,93,94,95,97,98],
   [-96,26,91,92,93,94,95,97,98],
   [-12,-26,-91],
   [-12,-26,-92],
   [-12,-26,-93],
   [-12,-26,-94],
   [-12,-26,-95],
   [-12,-26,-97],
   [-12,-26,-98],
   [-97,14,91,92,93,94,95,96,98],
   [-97,24,91,92,93,94,95,96,98],
   [-14,-24,-91],
   [-14,-24,-92],
   [-14,-24,-93],
   [-14,-24,-94]]

private def chunk24 : List (List Int) :=
  [[-14,-24,-95],
   [-14,-24,-96],
   [-14,-24,-98],
   [-98,16,91,92,93,94,95,96,97],
   [-98,22,91,92,93,94,95,96,97],
   [-16,-22,-91],
   [-16,-22,-92],
   [-16,-22,-93],
   [-16,-22,-94],
   [-16,-22,-95],
   [-16,-22,-96],
   [-16,-22,-97],
   [-99,1],
   [-99,37],
   [99,-1,-37],
   [-100,3],
   [-100,35],
   [100,-3,-35],
   [-101,5],
   [-101,33],
   [101,-5,-33],
   [-102,7],
   [-102,31],
   [102,-7,-31]]

private def chunk25 : List (List Int) :=
  [[-103,9],
   [-103,29],
   [103,-9,-29],
   [-104,11],
   [-104,27],
   [104,-11,-27],
   [-105,13],
   [-105,25],
   [105,-13,-25],
   [-106,15],
   [-106,23],
   [106,-15,-23],
   [-99,2,100,101,102,103,104,105,106],
   [-99,38,100,101,102,103,104,105,106],
   [-2,-38,-100],
   [-2,-38,-101],
   [-2,-38,-102],
   [-2,-38,-103],
   [-2,-38,-104],
   [-2,-38,-105],
   [-2,-38,-106],
   [-100,4,99,101,102,103,104,105,106],
   [-100,36,99,101,102,103,104,105,106],
   [-4,-36,-99]]

private def chunk26 : List (List Int) :=
  [[-4,-36,-101],
   [-4,-36,-102],
   [-4,-36,-103],
   [-4,-36,-104],
   [-4,-36,-105],
   [-4,-36,-106],
   [-101,6,99,100,102,103,104,105,106],
   [-101,34,99,100,102,103,104,105,106],
   [-6,-34,-99],
   [-6,-34,-100],
   [-6,-34,-102],
   [-6,-34,-103],
   [-6,-34,-104],
   [-6,-34,-105],
   [-6,-34,-106],
   [-102,8,99,100,101,103,104,105,106],
   [-102,32,99,100,101,103,104,105,106],
   [-8,-32,-99],
   [-8,-32,-100],
   [-8,-32,-101],
   [-8,-32,-103],
   [-8,-32,-104],
   [-8,-32,-105],
   [-8,-32,-106]]

private def chunk27 : List (List Int) :=
  [[-103,10,99,100,101,102,104,105,106],
   [-103,30,99,100,101,102,104,105,106],
   [-10,-30,-99],
   [-10,-30,-100],
   [-10,-30,-101],
   [-10,-30,-102],
   [-10,-30,-104],
   [-10,-30,-105],
   [-10,-30,-106],
   [-104,12,99,100,101,102,103,105,106],
   [-104,28,99,100,101,102,103,105,106],
   [-12,-28,-99],
   [-12,-28,-100],
   [-12,-28,-101],
   [-12,-28,-102],
   [-12,-28,-103],
   [-12,-28,-105],
   [-12,-28,-106],
   [-105,14,99,100,101,102,103,104,106],
   [-105,26,99,100,101,102,103,104,106],
   [-14,-26,-99],
   [-14,-26,-100],
   [-14,-26,-101],
   [-14,-26,-102]]

private def chunk28 : List (List Int) :=
  [[-14,-26,-103],
   [-14,-26,-104],
   [-14,-26,-106],
   [-106,16,99,100,101,102,103,104,105],
   [-106,24,99,100,101,102,103,104,105],
   [-16,-24,-99],
   [-16,-24,-100],
   [-16,-24,-101],
   [-16,-24,-102],
   [-16,-24,-103],
   [-16,-24,-104],
   [-16,-24,-105],
   [-107,3],
   [-107,37],
   [107,-3,-37],
   [-108,5],
   [-108,35],
   [108,-5,-35],
   [-109,7],
   [-109,33],
   [109,-7,-33],
   [-110,9],
   [-110,31],
   [110,-9,-31]]

private def chunk29 : List (List Int) :=
  [[-111,11],
   [-111,29],
   [111,-11,-29],
   [-112,13],
   [-112,27],
   [112,-13,-27],
   [-113,15],
   [-113,25],
   [113,-15,-25],
   [-107,4,108,109,110,111,112,113],
   [-107,38,108,109,110,111,112,113],
   [-4,-38,-108],
   [-4,-38,-109],
   [-4,-38,-110],
   [-4,-38,-111],
   [-4,-38,-112],
   [-4,-38,-113],
   [-108,6,107,109,110,111,112,113],
   [-108,36,107,109,110,111,112,113],
   [-6,-36,-107],
   [-6,-36,-109],
   [-6,-36,-110],
   [-6,-36,-111],
   [-6,-36,-112]]

private def chunk30 : List (List Int) :=
  [[-6,-36,-113],
   [-109,8,107,108,110,111,112,113],
   [-109,34,107,108,110,111,112,113],
   [-8,-34,-107],
   [-8,-34,-108],
   [-8,-34,-110],
   [-8,-34,-111],
   [-8,-34,-112],
   [-8,-34,-113],
   [-110,10,107,108,109,111,112,113],
   [-110,32,107,108,109,111,112,113],
   [-10,-32,-107],
   [-10,-32,-108],
   [-10,-32,-109],
   [-10,-32,-111],
   [-10,-32,-112],
   [-10,-32,-113],
   [-111,12,107,108,109,110,112,113],
   [-111,30,107,108,109,110,112,113],
   [-12,-30,-107],
   [-12,-30,-108],
   [-12,-30,-109],
   [-12,-30,-110],
   [-12,-30,-112]]

private def chunk31 : List (List Int) :=
  [[-12,-30,-113],
   [-112,14,107,108,109,110,111,113],
   [-112,28,107,108,109,110,111,113],
   [-14,-28,-107],
   [-14,-28,-108],
   [-14,-28,-109],
   [-14,-28,-110],
   [-14,-28,-111],
   [-14,-28,-113],
   [-113,16,107,108,109,110,111,112],
   [-113,26,107,108,109,110,111,112],
   [-16,-26,-107],
   [-16,-26,-108],
   [-16,-26,-109],
   [-16,-26,-110],
   [-16,-26,-111],
   [-16,-26,-112],
   [-114,5],
   [-114,37],
   [114,-5,-37],
   [-115,7],
   [-115,35],
   [115,-7,-35],
   [-116,9]]

private def chunk32 : List (List Int) :=
  [[-116,33],
   [116,-9,-33],
   [-117,11],
   [-117,31],
   [117,-11,-31],
   [-118,13],
   [-118,29],
   [118,-13,-29],
   [-119,15],
   [-119,27],
   [119,-15,-27],
   [-114,6,115,116,117,118,119],
   [-114,38,115,116,117,118,119],
   [-6,-38,-115],
   [-6,-38,-116],
   [-6,-38,-117],
   [-6,-38,-118],
   [-6,-38,-119],
   [-115,8,114,116,117,118,119],
   [-115,36,114,116,117,118,119],
   [-8,-36,-114],
   [-8,-36,-116],
   [-8,-36,-117],
   [-8,-36,-118]]

private def chunk33 : List (List Int) :=
  [[-8,-36,-119],
   [-116,10,114,115,117,118,119],
   [-116,34,114,115,117,118,119],
   [-10,-34,-114],
   [-10,-34,-115],
   [-10,-34,-117],
   [-10,-34,-118],
   [-10,-34,-119],
   [-117,12,114,115,116,118,119],
   [-117,32,114,115,116,118,119],
   [-12,-32,-114],
   [-12,-32,-115],
   [-12,-32,-116],
   [-12,-32,-118],
   [-12,-32,-119],
   [-118,14,114,115,116,117,119],
   [-118,30,114,115,116,117,119],
   [-14,-30,-114],
   [-14,-30,-115],
   [-14,-30,-116],
   [-14,-30,-117],
   [-14,-30,-119],
   [-119,16,114,115,116,117,118],
   [-119,28,114,115,116,117,118]]

private def chunk34 : List (List Int) :=
  [[-16,-28,-114],
   [-16,-28,-115],
   [-16,-28,-116],
   [-16,-28,-117],
   [-16,-28,-118],
   [-120,7],
   [-120,37],
   [120,-7,-37],
   [-121,9],
   [-121,35],
   [121,-9,-35],
   [-122,11],
   [-122,33],
   [122,-11,-33],
   [-123,13],
   [-123,31],
   [123,-13,-31],
   [-124,15],
   [-124,29],
   [124,-15,-29],
   [-120,8,121,122,123,124],
   [-120,38,121,122,123,124],
   [-8,-38,-121],
   [-8,-38,-122]]

private def chunk35 : List (List Int) :=
  [[-8,-38,-123],
   [-8,-38,-124],
   [-121,10,120,122,123,124],
   [-121,36,120,122,123,124],
   [-10,-36,-120],
   [-10,-36,-122],
   [-10,-36,-123],
   [-10,-36,-124],
   [-122,12,120,121,123,124],
   [-122,34,120,121,123,124],
   [-12,-34,-120],
   [-12,-34,-121],
   [-12,-34,-123],
   [-12,-34,-124],
   [-123,14,120,121,122,124],
   [-123,32,120,121,122,124],
   [-14,-32,-120],
   [-14,-32,-121],
   [-14,-32,-122],
   [-14,-32,-124],
   [-124,16,120,121,122,123],
   [-124,30,120,121,122,123],
   [-16,-30,-120],
   [-16,-30,-121]]

private def chunk36 : List (List Int) :=
  [[-16,-30,-122],
   [-16,-30,-123],
   [-125,9],
   [-125,37],
   [125,-9,-37],
   [-126,11],
   [-126,35],
   [126,-11,-35],
   [-127,13],
   [-127,33],
   [127,-13,-33],
   [-128,15],
   [-128,31],
   [128,-15,-31],
   [-125,10,126,127,128],
   [-125,38,126,127,128],
   [-10,-38,-126],
   [-10,-38,-127],
   [-10,-38,-128],
   [-126,12,125,127,128],
   [-126,36,125,127,128],
   [-12,-36,-125],
   [-12,-36,-127],
   [-12,-36,-128]]

private def chunk37 : List (List Int) :=
  [[-127,14,125,126,128],
   [-127,34,125,126,128],
   [-14,-34,-125],
   [-14,-34,-126],
   [-14,-34,-128],
   [-128,16,125,126,127],
   [-128,32,125,126,127],
   [-16,-32,-125],
   [-16,-32,-126],
   [-16,-32,-127],
   [-129,11],
   [-129,37],
   [129,-11,-37],
   [-130,13],
   [-130,35],
   [130,-13,-35],
   [-131,15],
   [-131,33],
   [131,-15,-33],
   [-129,12,130,131],
   [-129,38,130,131],
   [-12,-38,-130],
   [-12,-38,-131],
   [-130,14,129,131]]

private def chunk38 : List (List Int) :=
  [[-130,36,129,131],
   [-14,-36,-129],
   [-14,-36,-131],
   [-131,16,129,130],
   [-131,34,129,130],
   [-16,-34,-129],
   [-16,-34,-130],
   [-132,13],
   [-132,37],
   [132,-13,-37],
   [-133,15],
   [-133,35],
   [133,-15,-35],
   [-132,14,133],
   [-132,38,133],
   [-14,-38,-133],
   [-133,16,132],
   [-133,36,132],
   [-16,-36,-132],
   [-134,15],
   [-134,37],
   [134,-15,-37],
   [-134,16],
   [-134,38]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28,chunk29,chunk30,chunk31,chunk32,chunk33,chunk34,chunk35,chunk36,chunk37,chunk38]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,15] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [16] := hm 0 9 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,17] := hm 0 10 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,23] := hm 0 13 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,35] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,37] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [18] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38] := hm 0 22 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,-2] := hm 1 0 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,3] := hm 1 2 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-4] := hm 1 3 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,5] := hm 1 5 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,-6] := hm 1 6 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-5,6] := hm 1 7 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,7] := hm 1 8 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-8] := hm 1 9 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-7,8] := hm 1 10 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,9] := hm 1 11 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,-10] := hm 1 12 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,11] := hm 1 14 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-12] := hm 1 15 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-11,12] := hm 1 16 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,13] := hm 1 17 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,-14] := hm 1 18 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-13,14] := hm 1 19 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-16] := hm 1 21 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,40,41,42,43,44,45,46] := hm 1 23 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-1,-17] := hm 2 2 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,19] := hm 2 6 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-1,-19] := hm 2 7 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,3] := hm 2 8 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-3,-17] := hm 2 10 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,20,49] := hm 2 12 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-49] := hm 2 13 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,4,48] := hm 2 14 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18,-48] := hm 2 16 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,21] := hm 2 18 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-1,-21] := hm 2 19 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,3] := hm 2 20 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-3,-19] := hm 2 22 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,5] := hm 2 23 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-5,-17] := hm 3 1 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,22,51,52] := hm 3 3 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-51] := hm 3 4 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-52] := hm 3 5 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,4,50,52] := hm 3 6 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,6,50,51] := hm 3 10 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-18,-50] := hm 3 12 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-18,-51] := hm 3 13 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,23] := hm 3 15 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-1,-23] := hm 3 16 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,3] := hm 3 17 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,21] := hm 3 18 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-3,-21] := hm 3 19 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,5] := hm 3 20 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,7] := hm 3 23 _ rfl

private theorem h98 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-7,-17] := hm 4 1 _ rfl

private theorem h101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-54] := hm 4 4 _ rfl

private theorem h102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-55] := hm 4 5 _ rfl

private theorem h103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-56] := hm 4 6 _ rfl

private theorem h104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,4,53,55,56] := hm 4 7 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,8,53,54,55] := hm 4 17 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-53] := hm 4 19 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-54] := hm 4 20 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-55] := hm 4 21 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,25] := hm 4 23 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-1,-25] := hm 5 0 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,23] := hm 5 2 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,5] := hm 5 4 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,19] := hm 5 8 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-9,-17] := hm 5 12 _ rfl

private theorem h136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-58] := hm 5 15 _ rfl

private theorem h137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-59] := hm 5 16 _ rfl

private theorem h138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-60] := hm 5 17 _ rfl

private theorem h139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-61] := hm 5 18 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,10,57,58,59,60] := hm 6 13 _ rfl

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-57] := hm 6 15 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-58] := hm 6 16 _ rfl

private theorem h162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-59] := hm 6 17 _ rfl

private theorem h163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-60] := hm 6 18 _ rfl

private theorem h165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,27] := hm 6 20 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-1,-27] := hm 6 21 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,3] := hm 6 22 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,23] := hm 7 2 _ rfl

private theorem h174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,21] := hm 7 5 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,9] := hm 7 7 _ rfl

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,19] := hm 7 8 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-11,-17] := hm 7 12 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-63] := hm 7 15 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-64] := hm 7 16 _ rfl

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-65] := hm 7 17 _ rfl

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-66] := hm 7 18 _ rfl

private theorem h188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-67] := hm 7 19 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,12,62,63,64,65,66] := hm 9 0 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-62] := hm 9 2 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-63] := hm 9 3 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-64] := hm 9 4 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-65] := hm 9 5 _ rfl

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-66] := hm 9 6 _ rfl

private theorem h226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-1,-29] := hm 9 9 _ rfl

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,23] := hm 9 17 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-13,-17] := hm 10 3 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-69] := hm 10 6 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-70] := hm 10 7 _ rfl

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-71] := hm 10 8 _ rfl

private theorem h250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-72] := hm 10 9 _ rfl

private theorem h251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-73] := hm 10 10 _ rfl

private theorem h252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-74] := hm 10 11 _ rfl

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-68] := hm 12 6 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-69] := hm 12 7 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-70] := hm 12 8 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-71] := hm 12 9 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-72] := hm 12 10 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-73] := hm 12 11 _ rfl

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-1,-31] := hm 12 14 _ rfl

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-3,-29] := hm 12 17 _ rfl

private theorem h309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-5,-27] := hm 12 20 _ rfl

private theorem h312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-7,-25] := hm 12 23 _ rfl

private theorem h318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-11,-21] := hm 13 5 _ rfl

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-13,-19] := hm 13 8 _ rfl

private theorem h324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-15,-17] := hm 13 11 _ rfl

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-76] := hm 13 14 _ rfl

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-77] := hm 13 15 _ rfl

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-78] := hm 13 16 _ rfl

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-79] := hm 13 17 _ rfl

private theorem h331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-80] := hm 13 18 _ rfl

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-81] := hm 13 19 _ rfl

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-82] := hm 13 20 _ rfl

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30,-82] := hm 14 5 _ rfl

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-28,-82] := hm 14 14 _ rfl

private theorem h360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-82] := hm 14 23 _ rfl

private theorem h369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-82] := hm 15 8 _ rfl

private theorem h378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-82] := hm 15 17 _ rfl

private theorem h387 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-82] := hm 16 2 _ rfl

private theorem h390 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-75] := hm 16 5 _ rfl

private theorem h391 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-76] := hm 16 6 _ rfl

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-77] := hm 16 7 _ rfl

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-78] := hm 16 8 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-79] := hm 16 9 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-80] := hm 16 10 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-81] := hm 16 11 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-1,-33] := hm 16 14 _ rfl

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,31] := hm 16 16 _ rfl

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,5] := hm 16 18 _ rfl

private theorem h407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,27] := hm 16 22 _ rfl

private theorem h410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,25] := hm 17 1 _ rfl

private theorem h413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,23] := hm 17 4 _ rfl

private theorem h416 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,21] := hm 17 7 _ rfl

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,19] := hm 17 10 _ rfl

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-15,-19] := hm 17 11 _ rfl

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,34,84,85,86,87,88,89,90] := hm 17 13 _ rfl

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-85] := hm 17 15 _ rfl

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-86] := hm 17 16 _ rfl

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-87] := hm 17 17 _ rfl

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-88] := hm 17 18 _ rfl

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-89] := hm 17 19 _ rfl

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-90] := hm 17 20 _ rfl

private theorem h439 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,6,83,84,86,87,88,89,90] := hm 18 6 _ rfl

private theorem h440 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,30,83,84,86,87,88,89,90] := hm 18 7 _ rfl

private theorem h448 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,8,83,84,85,87,88,89,90] := hm 18 15 _ rfl

private theorem h449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,28,83,84,85,87,88,89,90] := hm 18 16 _ rfl

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,10,83,84,85,86,88,89,90] := hm 19 0 _ rfl

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,26,83,84,85,86,88,89,90] := hm 19 1 _ rfl

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,12,83,84,85,86,87,89,90] := hm 19 9 _ rfl

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,24,83,84,85,86,87,89,90] := hm 19 10 _ rfl

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,14,83,84,85,86,87,88,90] := hm 19 18 _ rfl

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,22,83,84,85,86,87,88,90] := hm 19 19 _ rfl

private theorem h485 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,20,83,84,85,86,87,88,89] := hm 20 4 _ rfl

private theorem h486 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-83] := hm 20 5 _ rfl

private theorem h488 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-85] := hm 20 7 _ rfl

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-86] := hm 20 8 _ rfl

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-87] := hm 20 9 _ rfl

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-88] := hm 20 10 _ rfl

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-89] := hm 20 11 _ rfl

private theorem h494 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,35] := hm 20 13 _ rfl

private theorem h495 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-1,-35] := hm 20 14 _ rfl

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,33] := hm 20 16 _ rfl

private theorem h500 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,31] := hm 20 19 _ rfl

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-7,-29] := hm 20 23 _ rfl

private theorem h506 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,27] := hm 21 1 _ rfl

private theorem h509 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,25] := hm 21 4 _ rfl

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,23] := hm 21 7 _ rfl

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,21] := hm 21 10 _ rfl

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-15,-21] := hm 21 11 _ rfl

private theorem h518 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,36,92,93,94,95,96,97,98] := hm 21 13 _ rfl

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-92] := hm 21 14 _ rfl

private theorem h521 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-94] := hm 21 16 _ rfl

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-95] := hm 21 17 _ rfl

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-96] := hm 21 18 _ rfl

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-97] := hm 21 19 _ rfl

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-98] := hm 21 20 _ rfl

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,4,91,93,94,95,96,97,98] := hm 21 21 _ rfl

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,34,91,93,94,95,96,97,98] := hm 21 22 _ rfl

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,8,91,92,93,95,96,97,98] := hm 22 15 _ rfl

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,30,91,92,93,95,96,97,98] := hm 22 16 _ rfl

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,10,91,92,93,94,96,97,98] := hm 23 0 _ rfl

private theorem h554 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,28,91,92,93,94,96,97,98] := hm 23 1 _ rfl

private theorem h562 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,12,91,92,93,94,95,97,98] := hm 23 9 _ rfl

private theorem h563 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,26,91,92,93,94,95,97,98] := hm 23 10 _ rfl

private theorem h571 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,14,91,92,93,94,95,96,98] := hm 23 18 _ rfl

private theorem h572 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,24,91,92,93,94,95,96,98] := hm 23 19 _ rfl

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,22,91,92,93,94,95,96,97] := hm 24 4 _ rfl

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-22,-91] := hm 24 5 _ rfl

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-22,-92] := hm 24 6 _ rfl

private theorem h585 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-22,-94] := hm 24 8 _ rfl

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-22,-95] := hm 24 9 _ rfl

private theorem h587 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-22,-96] := hm 24 10 _ rfl

private theorem h588 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-22,-97] := hm 24 11 _ rfl

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-1,-37] := hm 24 14 _ rfl

private theorem h594 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-3,-35] := hm 24 17 _ rfl

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-5,-33] := hm 24 20 _ rfl

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,31] := hm 24 22 _ rfl

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-9,-29] := hm 25 2 _ rfl

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-11,-27] := hm 25 5 _ rfl

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-13,-25] := hm 25 8 _ rfl

private theorem h612 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-15,-23] := hm 25 11 _ rfl

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-100] := hm 25 14 _ rfl

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-101] := hm 25 15 _ rfl

private theorem h618 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-103] := hm 25 17 _ rfl

private theorem h619 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-104] := hm 25 18 _ rfl

private theorem h620 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-105] := hm 25 19 _ rfl

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-106] := hm 25 20 _ rfl

private theorem h624 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-99] := hm 25 23 _ rfl

private theorem h633 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34,-99] := hm 26 8 _ rfl

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-99] := hm 27 2 _ rfl

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-99] := hm 27 11 _ rfl

private theorem h669 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-99] := hm 27 20 _ rfl

private theorem h687 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-3,-37] := hm 28 14 _ rfl

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,35] := hm 28 16 _ rfl

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,31] := hm 28 22 _ rfl

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-15,-25] := hm 29 8 _ rfl

private theorem h706 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,4,108,109,110,111,112,113] := hm 29 9 _ rfl

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-108] := hm 29 11 _ rfl

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-109] := hm 29 12 _ rfl

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-111] := hm 29 14 _ rfl

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-112] := hm 29 15 _ rfl

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-113] := hm 29 16 _ rfl

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,6,107,109,110,111,112,113] := hm 29 17 _ rfl

private theorem h715 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,36,107,109,110,111,112,113] := hm 29 18 _ rfl

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,8,107,108,110,111,112,113] := hm 30 1 _ rfl

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,34,107,108,110,111,112,113] := hm 30 2 _ rfl

private theorem h738 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,12,107,108,109,110,112,113] := hm 30 17 _ rfl

private theorem h739 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,30,107,108,109,110,112,113] := hm 30 18 _ rfl

private theorem h746 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,14,107,108,109,110,111,113] := hm 31 1 _ rfl

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,28,107,108,109,110,111,113] := hm 31 2 _ rfl

private theorem h755 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,26,107,108,109,110,111,112] := hm 31 10 _ rfl

private theorem h756 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-26,-107] := hm 31 11 _ rfl

private theorem h757 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-26,-108] := hm 31 12 _ rfl

private theorem h758 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-26,-109] := hm 31 13 _ rfl

private theorem h760 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-26,-111] := hm 31 15 _ rfl

private theorem h761 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-26,-112] := hm 31 16 _ rfl

private theorem h762 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,5] := hm 31 17 _ rfl

private theorem h764 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-5,-37] := hm 31 19 _ rfl

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,35] := hm 31 21 _ rfl

private theorem h767 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-7,-35] := hm 31 22 _ rfl

private theorem h768 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,9] := hm 31 23 _ rfl

private theorem h769 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,33] := hm 32 0 _ rfl

private theorem h772 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,31] := hm 32 3 _ rfl

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,13] := hm 32 5 _ rfl

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,29] := hm 32 6 _ rfl

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,27] := hm 32 9 _ rfl

private theorem h779 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-15,-27] := hm 32 10 _ rfl

private theorem h780 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,6,115,116,117,118,119] := hm 32 11 _ rfl

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-115] := hm 32 13 _ rfl

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-116] := hm 32 14 _ rfl

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-118] := hm 32 16 _ rfl

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-119] := hm 32 17 _ rfl

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,8,114,116,117,118,119] := hm 32 18 _ rfl

private theorem h788 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,36,114,116,117,118,119] := hm 32 19 _ rfl

private theorem h794 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,10,114,115,117,118,119] := hm 33 1 _ rfl

private theorem h795 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,34,114,115,117,118,119] := hm 33 2 _ rfl

private theorem h808 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,14,114,115,116,117,119] := hm 33 15 _ rfl

private theorem h809 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,30,114,115,116,117,119] := hm 33 16 _ rfl

private theorem h816 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,28,114,115,116,117,118] := hm 33 23 _ rfl

private theorem h817 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-28,-114] := hm 34 0 _ rfl

private theorem h818 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-28,-115] := hm 34 1 _ rfl

private theorem h819 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-28,-116] := hm 34 2 _ rfl

private theorem h821 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-28,-118] := hm 34 4 _ rfl

private theorem h822 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,7] := hm 34 5 _ rfl

private theorem h824 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-7,-37] := hm 34 7 _ rfl

private theorem h825 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,9] := hm 34 8 _ rfl

private theorem h826 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,35] := hm 34 9 _ rfl

private theorem h828 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,11] := hm 34 11 _ rfl

private theorem h829 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,33] := hm 34 12 _ rfl

private theorem h830 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-11,-33] := hm 34 13 _ rfl

private theorem h832 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,31] := hm 34 15 _ rfl

private theorem h835 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,29] := hm 34 18 _ rfl

private theorem h836 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124,-15,-29] := hm 34 19 _ rfl

private theorem h837 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,8,121,122,123,124] := hm 34 20 _ rfl

private theorem h839 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-121] := hm 34 22 _ rfl

private theorem h840 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-122] := hm 34 23 _ rfl

private theorem h842 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-124] := hm 35 1 _ rfl

private theorem h843 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,10,120,122,123,124] := hm 35 2 _ rfl

private theorem h844 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,36,120,122,123,124] := hm 35 3 _ rfl

private theorem h849 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,12,120,121,123,124] := hm 35 8 _ rfl

private theorem h850 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,34,120,121,123,124] := hm 35 9 _ rfl

private theorem h862 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,30,120,121,122,123] := hm 35 21 _ rfl

private theorem h863 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-30,-120] := hm 35 22 _ rfl

private theorem h864 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-30,-121] := hm 35 23 _ rfl

private theorem h865 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-30,-122] := hm 36 0 _ rfl

private theorem h867 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,9] := hm 36 2 _ rfl

private theorem h869 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [125,-9,-37] := hm 36 4 _ rfl

private theorem h870 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,11] := hm 36 5 _ rfl

private theorem h871 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,35] := hm 36 6 _ rfl

private theorem h873 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,13] := hm 36 8 _ rfl

private theorem h874 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,33] := hm 36 9 _ rfl

private theorem h875 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [127,-13,-33] := hm 36 10 _ rfl

private theorem h877 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,31] := hm 36 12 _ rfl

private theorem h879 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,10,126,127,128] := hm 36 14 _ rfl

private theorem h881 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-38,-126] := hm 36 16 _ rfl

private theorem h882 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-38,-127] := hm 36 17 _ rfl

private theorem h884 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,12,125,127,128] := hm 36 19 _ rfl

private theorem h885 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,36,125,127,128] := hm 36 20 _ rfl

private theorem h886 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-36,-125] := hm 36 21 _ rfl

private theorem h889 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,14,125,126,128] := hm 37 0 _ rfl

private theorem h890 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,34,125,126,128] := hm 37 1 _ rfl

private theorem h899 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,11] := hm 37 10 _ rfl

private theorem h901 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [129,-11,-37] := hm 37 12 _ rfl

private theorem h902 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,13] := hm 37 13 _ rfl

private theorem h903 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,35] := hm 37 14 _ rfl

private theorem h904 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [130,-13,-35] := hm 37 15 _ rfl

private theorem h906 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,33] := hm 37 17 _ rfl

private theorem h907 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [131,-15,-33] := hm 37 18 _ rfl

private theorem h908 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,12,130,131] := hm 37 19 _ rfl

private theorem h910 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-130] := hm 37 21 _ rfl

private theorem h911 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-131] := hm 37 22 _ rfl

private theorem h912 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,14,129,131] := hm 37 23 _ rfl

private theorem h918 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-34,-129] := hm 38 5 _ rfl

private theorem h919 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-34,-130] := hm 38 6 _ rfl

private theorem h920 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,13] := hm 38 7 _ rfl

private theorem h922 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132,-13,-37] := hm 38 9 _ rfl

private theorem h924 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,35] := hm 38 11 _ rfl

private theorem h925 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [133,-15,-35] := hm 38 12 _ rfl

private theorem h926 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,14,133] := hm 38 13 _ rfl

private theorem h928 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-38,-133] := hm 38 15 _ rfl

private theorem h930 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,36,132] := hm 38 17 _ rfl

private theorem h931 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-36,-132] := hm 38 18 _ rfl

private theorem h934 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [134,-15,-37] := hm 38 21 _ rfl

private theorem h937 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h1 hm _s0 v0

private theorem h938 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h8 hm _s0 v0

private theorem h939 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h11 hm _s0 v0

private theorem h940 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37] := by
  intro v0
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h21 hm _s0 v0

private theorem h941 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h25 hm v0 _s0

private theorem h942 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h46 hm v0 _s0

private theorem h943 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,41,42,43,44,45] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 38 := fun arg => h941 hm arg
  have _s1 : ¬p 45 := fun arg => h942 hm arg
  exact h48 hm _s0 v0 v1 v2 v3 v4 v5 _s1

private theorem h944 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h937 hm arg)
  have _s1 : p 16 := Classical.byContradiction (fun arg => h939 hm arg)
  exact h51 hm v0 _s0 _s1

private theorem h945 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h56 hm v0 _s0 v1

private theorem h946 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-3] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h939 hm arg)
  exact h59 hm v0 v1 _s0

private theorem h947 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h62 hm _s0 v0 v1

private theorem h948 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-48] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h65 hm v0 _s0 v1

private theorem h949 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h68 hm v0 _s0 v1

private theorem h950 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-5] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h939 hm arg)
  exact h74 hm v0 v1 _s0

private theorem h951 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h77 hm _s0 v0 v1

private theorem h952 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h78 hm _s0 v0 v1

private theorem h953 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-50] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h85 hm v0 _s0 v1

private theorem h954 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-51] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h86 hm v0 _s0 v1

private theorem h955 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h89 hm v0 _s0 v1

private theorem h956 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-7] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h939 hm arg)
  exact h98 hm v0 v1 _s0

private theorem h957 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h101 hm _s0 v0 v1

private theorem h958 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h102 hm _s0 v0 v1

private theorem h959 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h103 hm _s0 v0 v1

private theorem h960 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-53] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h116 hm v0 _s0 v1

private theorem h961 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-54] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h117 hm v0 _s0 v1

private theorem h962 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-55] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h118 hm v0 _s0 v1

private theorem h963 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h121 hm v0 _s0 v1

private theorem h964 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-9] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h939 hm arg)
  exact h133 hm v0 v1 _s0

private theorem h965 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h136 hm _s0 v0 v1

private theorem h966 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h137 hm _s0 v0 v1

private theorem h967 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h138 hm _s0 v0 v1

private theorem h968 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h139 hm _s0 v0 v1

private theorem h969 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-57] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h160 hm v0 _s0 v1

private theorem h970 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-58] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h161 hm v0 _s0 v1

private theorem h971 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-59] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h162 hm v0 _s0 v1

private theorem h972 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-60] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h163 hm v0 _s0 v1

private theorem h973 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h166 hm v0 _s0 v1

private theorem h974 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-11] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h939 hm arg)
  exact h181 hm v0 v1 _s0

private theorem h975 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h184 hm _s0 v0 v1

private theorem h976 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h185 hm _s0 v0 v1

private theorem h977 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h186 hm _s0 v0 v1

private theorem h978 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h187 hm _s0 v0 v1

private theorem h979 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h188 hm _s0 v0 v1

private theorem h980 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-62] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h219 hm v0 _s0 v1

private theorem h981 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-63] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h220 hm v0 _s0 v1

private theorem h982 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-64] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h221 hm v0 _s0 v1

private theorem h983 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-65] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h222 hm v0 _s0 v1

private theorem h984 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-66] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h223 hm v0 _s0 v1

private theorem h985 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h226 hm v0 _s0 v1

private theorem h986 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-13] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h939 hm arg)
  exact h244 hm v0 v1 _s0

private theorem h987 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h247 hm _s0 v0 v1

private theorem h988 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h248 hm _s0 v0 v1

private theorem h989 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h249 hm _s0 v0 v1

private theorem h990 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h250 hm _s0 v0 v1

private theorem h991 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h251 hm _s0 v0 v1

private theorem h992 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h252 hm _s0 v0 v1

private theorem h993 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-68] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h295 hm v0 _s0 v1

private theorem h994 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-69] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h296 hm v0 _s0 v1

private theorem h995 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-70] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h297 hm v0 _s0 v1

private theorem h996 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-71] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h298 hm v0 _s0 v1

private theorem h997 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-72] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h299 hm v0 _s0 v1

private theorem h998 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-73] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h300 hm v0 _s0 v1

private theorem h999 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h303 hm v0 _s0 v1

private theorem h1000 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h938 hm arg)
  have _s1 : p 16 := Classical.byContradiction (fun arg => h939 hm arg)
  exact h324 hm v0 _s0 _s1

private theorem h1001 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h327 hm _s0 v0 v1

private theorem h1002 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h328 hm _s0 v0 v1

private theorem h1003 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h329 hm _s0 v0 v1

private theorem h1004 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h330 hm _s0 v0 v1

private theorem h1005 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h331 hm _s0 v0 v1

private theorem h1006 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h332 hm _s0 v0 v1

private theorem h1007 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 81 := Classical.byContradiction (fun arg => h1000 hm arg)
  exact h333 hm _s0 v0 _s1

private theorem h1008 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30] := by
  intro v0 v1
  have _s0 : p 81 := Classical.byContradiction (fun arg => h1000 hm arg)
  exact h342 hm v0 v1 _s0

private theorem h1009 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-28] := by
  intro v0 v1
  have _s0 : p 81 := Classical.byContradiction (fun arg => h1000 hm arg)
  exact h351 hm v0 v1 _s0

private theorem h1010 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26] := by
  intro v0 v1
  have _s0 : p 81 := Classical.byContradiction (fun arg => h1000 hm arg)
  exact h360 hm v0 v1 _s0

private theorem h1011 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24] := by
  intro v0 v1
  have _s0 : p 81 := Classical.byContradiction (fun arg => h1000 hm arg)
  exact h369 hm v0 v1 _s0

private theorem h1012 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22] := by
  intro v0 v1
  have _s0 : p 81 := Classical.byContradiction (fun arg => h1000 hm arg)
  exact h378 hm v0 v1 _s0

private theorem h1013 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20] := by
  intro v0 v1
  have _s0 : p 81 := Classical.byContradiction (fun arg => h1000 hm arg)
  exact h387 hm v0 v1 _s0

private theorem h1014 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h390 hm _s0 _s1 v0

private theorem h1015 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : ¬p 74 := fun arg => h1014 hm arg
  exact h999 hm _s0 v0

private theorem h1016 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h391 hm _s0 _s1 v0

private theorem h1017 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h392 hm _s0 _s1 v0

private theorem h1018 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h393 hm _s0 _s1 v0

private theorem h1019 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h394 hm _s0 _s1 v0

private theorem h1020 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h395 hm _s0 _s1 v0

private theorem h1021 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h396 hm _s0 _s1 v0

private theorem h1022 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h399 hm v0 _s0 v1

private theorem h1023 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1015 hm arg
  exact h401 hm v0 _s0

private theorem h1024 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-19] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h938 hm arg)
  exact h420 hm v0 _s0 v1

private theorem h1025 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,34,85,86,87,88,89,90] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 83 := fun arg => h1023 hm arg
  exact h422 hm v0 v1 _s0 v2 v3 v4 v5 v6 v7

private theorem h1026 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-85] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h424 hm _s0 v0 v1

private theorem h1027 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-86] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h425 hm _s0 v0 v1

private theorem h1028 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-87] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h426 hm _s0 v0 v1

private theorem h1029 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h427 hm _s0 v0 v1

private theorem h1030 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-89] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h428 hm _s0 v0 v1

private theorem h1031 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-90] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h429 hm _s0 v0 v1

private theorem h1032 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,6,83,86,87,88,89,90] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 83 := fun arg => h1023 hm arg
  exact h439 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1033 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,30,83,86,87,88,89,90] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 83 := fun arg => h1023 hm arg
  exact h440 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1034 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,8,83,85,87,88,89,90] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 83 := fun arg => h1023 hm arg
  exact h448 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1035 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,28,83,85,87,88,89,90] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 83 := fun arg => h1023 hm arg
  exact h449 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1036 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,10,83,85,86,88,89,90] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 83 := fun arg => h1023 hm arg
  exact h457 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1037 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,26,83,85,86,88,89,90] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 83 := fun arg => h1023 hm arg
  exact h458 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1038 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,12,83,85,86,87,89,90] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 83 := fun arg => h1023 hm arg
  exact h466 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1039 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,24,83,85,86,87,89,90] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 83 := fun arg => h1023 hm arg
  exact h467 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1040 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,14,83,85,86,87,88,90] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 83 := fun arg => h1023 hm arg
  exact h475 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1041 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,22,83,85,86,87,88,90] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 83 := fun arg => h1023 hm arg
  exact h476 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1042 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,20,83,85,86,87,88,89] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 83 := fun arg => h1023 hm arg
  exact h485 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1043 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-83] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h486 hm _s0 v0 v1

private theorem h1044 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-85] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h488 hm _s0 v0 v1

private theorem h1045 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-86] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h489 hm _s0 v0 v1

private theorem h1046 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-87] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h490 hm _s0 v0 v1

private theorem h1047 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-88] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h491 hm _s0 v0 v1

private theorem h1048 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-89] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h492 hm _s0 v0 v1

private theorem h1049 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h495 hm v0 _s0 v1

private theorem h1050 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1015 hm arg
  exact h500 hm v0 _s0

private theorem h1051 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-21] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h938 hm arg)
  exact h516 hm v0 _s0 v1

private theorem h1052 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,36,92,94,95,96,97,98] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 92 := fun arg => h1050 hm arg
  exact h518 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1053 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-92] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h519 hm _s0 v0 v1

private theorem h1054 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-94] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h521 hm _s0 v0 v1

private theorem h1055 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-95] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h522 hm _s0 v0 v1

private theorem h1056 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-96] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h523 hm _s0 v0 v1

private theorem h1057 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-97] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h524 hm _s0 v0 v1

private theorem h1058 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-98] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h525 hm _s0 v0 v1

private theorem h1059 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,4,91,94,95,96,97,98] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 92 := fun arg => h1050 hm arg
  exact h526 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1060 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,34,91,94,95,96,97,98] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 92 := fun arg => h1050 hm arg
  exact h527 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1061 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,8,91,92,95,96,97,98] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 92 := fun arg => h1050 hm arg
  exact h544 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1062 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,30,91,92,95,96,97,98] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 92 := fun arg => h1050 hm arg
  exact h545 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1063 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,10,91,92,94,96,97,98] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 92 := fun arg => h1050 hm arg
  exact h553 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1064 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,28,91,92,94,96,97,98] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 92 := fun arg => h1050 hm arg
  exact h554 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1065 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,12,91,92,94,95,97,98] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 92 := fun arg => h1050 hm arg
  exact h562 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1066 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,26,91,92,94,95,97,98] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 92 := fun arg => h1050 hm arg
  exact h563 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1067 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,14,91,92,94,95,96,98] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 92 := fun arg => h1050 hm arg
  exact h571 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1068 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,24,91,92,94,95,96,98] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 92 := fun arg => h1050 hm arg
  exact h572 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1069 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,22,91,92,94,95,96,97] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 92 := fun arg => h1050 hm arg
  exact h581 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1070 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-91] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h582 hm _s0 v0 v1

private theorem h1071 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-92] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h583 hm _s0 v0 v1

private theorem h1072 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-94] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h585 hm _s0 v0 v1

private theorem h1073 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-95] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h586 hm _s0 v0 v1

private theorem h1074 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-96] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h587 hm _s0 v0 v1

private theorem h1075 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-97] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h588 hm _s0 v0 v1

private theorem h1076 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h937 hm arg)
  have _s1 : p 36 := Classical.byContradiction (fun arg => h940 hm arg)
  exact h591 hm v0 _s0 _s1

private theorem h1077 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1015 hm arg
  exact h599 hm v0 _s0

private theorem h1078 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-23] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h938 hm arg)
  exact h612 hm v0 _s0 v1

private theorem h1079 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h615 hm _s0 _s1 v0

private theorem h1080 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h616 hm _s0 _s1 v0

private theorem h1081 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h618 hm _s0 _s1 v0

private theorem h1082 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h619 hm _s0 _s1 v0

private theorem h1083 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h620 hm _s0 _s1 v0

private theorem h1084 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h621 hm _s0 _s1 v0

private theorem h1085 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : ¬p 105 := fun arg => h1084 hm arg
  exact h1078 hm _s0 v0

private theorem h1086 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1085 hm arg
  exact h14 hm v0 _s0

private theorem h1087 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1085 hm arg
  exact h88 hm v0 _s0

private theorem h1088 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1085 hm arg
  exact h123 hm v0 _s0

private theorem h1089 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1085 hm arg
  exact h171 hm v0 _s0

private theorem h1090 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1085 hm arg
  exact h234 hm v0 _s0

private theorem h1091 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1085 hm arg
  exact h413 hm v0 _s0

private theorem h1092 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1085 hm arg
  exact h512 hm v0 _s0

private theorem h1093 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36] := by
  intro v0 v1
  have _s0 : p 98 := Classical.byContradiction (fun arg => h1076 hm arg)
  exact h624 hm v0 v1 _s0

private theorem h1094 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34] := by
  intro v0 v1
  have _s0 : p 98 := Classical.byContradiction (fun arg => h1076 hm arg)
  exact h633 hm v0 v1 _s0

private theorem h1095 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30] := by
  intro v0 v1
  have _s0 : p 98 := Classical.byContradiction (fun arg => h1076 hm arg)
  exact h651 hm v0 v1 _s0

private theorem h1096 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28] := by
  intro v0 v1
  have _s0 : p 98 := Classical.byContradiction (fun arg => h1076 hm arg)
  exact h660 hm v0 v1 _s0

private theorem h1097 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26] := by
  intro v0 v1
  have _s0 : p 98 := Classical.byContradiction (fun arg => h1076 hm arg)
  exact h669 hm v0 v1 _s0

private theorem h1098 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-3] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h940 hm arg)
  exact h687 hm v0 v1 _s0

private theorem h1099 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1015 hm arg
  exact h695 hm v0 _s0

private theorem h1100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-25] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h938 hm arg)
  exact h705 hm v0 _s0 v1

private theorem h1101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,4,108,109,111,112,113] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 109 := fun arg => h1099 hm arg
  exact h706 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-108] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h708 hm v0 _s0 v1

private theorem h1103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-109] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h709 hm v0 _s0 v1

private theorem h1104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-111] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h711 hm v0 _s0 v1

private theorem h1105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-112] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h712 hm v0 _s0 v1

private theorem h1106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-113] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h713 hm v0 _s0 v1

private theorem h1107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,6,107,109,111,112,113] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 109 := fun arg => h1099 hm arg
  exact h714 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,36,107,109,111,112,113] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 109 := fun arg => h1099 hm arg
  exact h715 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,8,107,108,111,112,113] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 109 := fun arg => h1099 hm arg
  exact h722 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,34,107,108,111,112,113] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 109 := fun arg => h1099 hm arg
  exact h723 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,12,107,108,109,112,113] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 109 := fun arg => h1099 hm arg
  exact h738 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,30,107,108,109,112,113] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 109 := fun arg => h1099 hm arg
  exact h739 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,14,107,108,109,111,113] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 109 := fun arg => h1099 hm arg
  exact h746 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,28,107,108,109,111,113] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 109 := fun arg => h1099 hm arg
  exact h747 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,26,107,108,109,111,112] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 109 := fun arg => h1099 hm arg
  exact h755 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-107] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h756 hm _s0 v0 v1

private theorem h1117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-108] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h757 hm _s0 v0 v1

private theorem h1118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-109] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h758 hm _s0 v0 v1

private theorem h1119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-111] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h760 hm _s0 v0 v1

private theorem h1120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-112] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h761 hm _s0 v0 v1

private theorem h1121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-5] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h940 hm arg)
  exact h764 hm v0 v1 _s0

private theorem h1122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1015 hm arg
  exact h772 hm v0 _s0

private theorem h1123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-27] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h938 hm arg)
  exact h779 hm v0 _s0 v1

private theorem h1124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,6,115,116,118,119] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 116 := fun arg => h1122 hm arg
  exact h780 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-115] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h782 hm v0 _s0 v1

private theorem h1126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-116] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h783 hm v0 _s0 v1

private theorem h1127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-118] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h785 hm v0 _s0 v1

private theorem h1128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-119] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h786 hm v0 _s0 v1

private theorem h1129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,8,114,116,118,119] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 116 := fun arg => h1122 hm arg
  exact h787 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,36,114,116,118,119] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 116 := fun arg => h1122 hm arg
  exact h788 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,10,114,115,118,119] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 116 := fun arg => h1122 hm arg
  exact h794 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,34,114,115,118,119] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 116 := fun arg => h1122 hm arg
  exact h795 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,14,114,115,116,119] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 116 := fun arg => h1122 hm arg
  exact h808 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,30,114,115,116,119] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 116 := fun arg => h1122 hm arg
  exact h809 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,28,114,115,116,118] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 116 := fun arg => h1122 hm arg
  exact h816 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-114] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h817 hm _s0 v0 v1

private theorem h1137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-115] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h818 hm _s0 v0 v1

private theorem h1138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-116] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h819 hm _s0 v0 v1

private theorem h1139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-118] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h821 hm _s0 v0 v1

private theorem h1140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-7] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h940 hm arg)
  exact h824 hm v0 v1 _s0

private theorem h1141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1015 hm arg
  exact h832 hm v0 _s0

private theorem h1142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124,-29] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h938 hm arg)
  exact h836 hm v0 _s0 v1

private theorem h1143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,8,121,122,124] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 122 := fun arg => h1141 hm arg
  exact h837 hm v0 v1 v2 v3 _s0 v4

private theorem h1144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-121] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h839 hm v0 _s0 v1

private theorem h1145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-122] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h840 hm v0 _s0 v1

private theorem h1146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-124] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h842 hm v0 _s0 v1

private theorem h1147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,10,120,122,124] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 122 := fun arg => h1141 hm arg
  exact h843 hm v0 v1 v2 v3 _s0 v4

private theorem h1148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,36,120,122,124] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 122 := fun arg => h1141 hm arg
  exact h844 hm v0 v1 v2 v3 _s0 v4

private theorem h1149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,12,120,121,124] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 122 := fun arg => h1141 hm arg
  exact h849 hm v0 v1 v2 v3 _s0 v4

private theorem h1150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,34,120,121,124] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 122 := fun arg => h1141 hm arg
  exact h850 hm v0 v1 v2 v3 _s0 v4

private theorem h1151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,30,120,121,122] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 122 := fun arg => h1141 hm arg
  exact h862 hm v0 v1 v2 v3 v4 _s0

private theorem h1152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-120] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h863 hm _s0 v0 v1

private theorem h1153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-121] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h864 hm _s0 v0 v1

private theorem h1154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-122] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h865 hm _s0 v0 v1

private theorem h1155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [125,-9] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h940 hm arg)
  exact h869 hm v0 v1 _s0

private theorem h1156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1015 hm arg
  exact h877 hm v0 _s0

private theorem h1157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,10,126,127] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 127 := fun arg => h1156 hm arg
  exact h879 hm v0 v1 v2 v3 _s0

private theorem h1158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-126] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h881 hm v0 _s0 v1

private theorem h1159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-127] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h882 hm v0 _s0 v1

private theorem h1160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,12,125,127] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 127 := fun arg => h1156 hm arg
  exact h884 hm v0 v1 v2 v3 _s0

private theorem h1161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,36,125,127] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 127 := fun arg => h1156 hm arg
  exact h885 hm v0 v1 v2 v3 _s0

private theorem h1162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,14,125,126] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 127 := fun arg => h1156 hm arg
  exact h889 hm v0 v1 v2 v3 _s0

private theorem h1163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,34,125,126] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 127 := fun arg => h1156 hm arg
  exact h890 hm v0 v1 v2 v3 _s0

private theorem h1164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [129,-11] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h940 hm arg)
  exact h901 hm v0 v1 _s0

private theorem h1165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [131,-33] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h938 hm arg)
  exact h907 hm v0 _s0 v1

private theorem h1166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-130] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h910 hm v0 _s0 v1

private theorem h1167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-131] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h911 hm v0 _s0 v1

private theorem h1168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-129] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h918 hm _s0 v0 v1

private theorem h1169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-130] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h919 hm _s0 v0 v1

private theorem h1170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132,-13] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h940 hm arg)
  exact h922 hm v0 v1 _s0

private theorem h1171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [133,-35] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h938 hm arg)
  exact h925 hm v0 _s0 v1

private theorem h1172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-133] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h928 hm v0 _s0 v1

private theorem h1173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-132] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h931 hm _s0 v0 v1

private theorem h1174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [134] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h938 hm arg)
  have _s1 : p 36 := Classical.byContradiction (fun arg => h940 hm arg)
  exact h934 hm v0 _s0 _s1

private theorem h1175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,-13,-133] := by
  intro v0 v1 v2
  have _s0 : ¬p 99 := fun arg => h1079 hm arg
  have _s1 : ¬p 80 := fun arg => h1021 hm arg
  have _s2 : ¬p 104 := fun arg => h1083 hm arg
  have _s3 : ¬p 100 := fun arg => h1080 hm arg
  have _s4 : ¬p 57 := fun arg => h1088 hm arg
  have _s5 : ¬p 87 := fun arg => h1091 hm arg
  have _s6 : ¬p 103 := fun arg => h1082 hm arg
  have _s7 : p 34 := Classical.byContradiction (fun arg => h924 hm v2 arg)
  have _s8 : p 129 := Classical.byContradiction (fun arg => h904 hm arg v1 _s7)
  have _s9 : ¬p 33 := fun arg => h1169 hm arg _s8
  have _s10 : ¬p 24 := fun arg => h609 hm _s2 v1 arg
  have _s11 : ¬p 86 := fun arg => h410 hm arg _s10
  have _s12 : ¬p 56 := fun arg => h120 hm arg _s10
  have _s13 : ¬p 18 := fun arg => h321 hm _s1 v1 arg
  have _s14 : ¬p 89 := fun arg => h419 hm arg _s13
  have _s15 : ¬p 59 := fun arg => h129 hm arg _s13
  have _s16 : ¬p 2 := fun arg => h594 hm _s0 arg _s7
  have _s17 : ¬p 50 := fun arg => h69 hm arg _s16
  have _s18 : p 90 := Classical.byContradiction (fun arg => h1049 hm arg _s7)
  have _s19 : ¬p 21 := fun arg => h1070 hm arg _s18
  have _s20 : ¬p 13 := fun arg => h1172 hm arg v2
  have _s21 : p 82 := Classical.byContradiction (fun arg => h1022 hm arg v0)
  have _s22 : ¬p 4 := fun arg => h597 hm _s3 arg v0
  have _s23 : p 126 := Classical.byContradiction (fun arg => h875 hm arg v1 v0)
  have _s24 : ¬p 51 := fun arg => h72 hm arg _s22
  have _s25 : ¬p 58 := fun arg => h125 hm arg _s22
  have _s26 : ¬p 84 := fun arg => h403 hm arg _s22
  have _s27 : ¬p 9 := fun arg => h1159 hm arg _s23
  have _s28 : ¬p 49 := fun arg => h76 hm arg _s19 _s17 _s24
  have _s29 : ¬p 60 := fun arg => h158 hm arg _s27 _s12 _s4 _s25 _s15
  have _s30 : ¬p 20 := fun arg => h949 hm _s28 arg
  have _s31 : ¬p 8 := fun arg => h964 hm _s29 arg
  have _s32 : ¬p 88 := fun arg => h416 hm arg _s30
  have _s33 : ¬p 124 := fun arg => h867 hm arg _s31
  have _s34 : p 85 := Classical.byContradiction (fun arg => h1025 hm _s21 _s9 _s26 arg _s11 _s5 _s32 _s14)
  have _s35 : p 125 := Classical.byContradiction (fun arg => h1162 hm _s23 _s20 _s33 arg)
  have _s36 : p 26 := Classical.byContradiction (fun arg => h407 hm _s34 arg)
  have _s37 : p 10 := Classical.byContradiction (fun arg => h870 hm _s35 arg)
  exact h606 hm _s6 _s37 _s36

private theorem h1176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13,-133] := by
  intro v0 v1
  have _s0 : ¬p 99 := fun arg => h1079 hm arg
  have _s1 : ¬p 80 := fun arg => h1021 hm arg
  have _s2 : ¬p 79 := fun arg => h1020 hm arg
  have _s3 : ¬p 103 := fun arg => h1082 hm arg
  have _s4 : ¬p 63 := fun arg => h1089 hm arg
  have _s5 : p 34 := Classical.byContradiction (fun arg => h924 hm v1 arg)
  have _s6 : ¬p 2 := fun arg => h594 hm _s0 arg _s5
  have _s7 : ¬p 62 := fun arg => h167 hm arg _s6
  have _s8 : ¬p 13 := fun arg => h1172 hm arg v1
  have _s9 : ¬p 18 := fun arg => h321 hm _s1 v0 arg
  have _s10 : p 129 := Classical.byContradiction (fun arg => h904 hm arg v0 _s5)
  have _s11 : ¬p 65 := fun arg => h177 hm arg _s9
  have _s12 : ¬p 11 := fun arg => h1166 hm arg _s10
  have _s13 : ¬p 32 := fun arg => h1175 hm arg v0 v1
  have _s14 : ¬p 130 := fun arg => h906 hm arg _s13
  have _s15 : p 128 := Classical.byContradiction (fun arg => h912 hm _s10 _s8 arg _s14)
  have _s16 : p 10 := Classical.byContradiction (fun arg => h899 hm _s15 arg)
  have _s17 : p 66 := Classical.byContradiction (fun arg => h974 hm arg _s16)
  have _s18 : ¬p 20 := fun arg => h318 hm _s2 _s16 arg
  have _s19 : ¬p 26 := fun arg => h606 hm _s3 _s16 arg
  have _s20 : ¬p 64 := fun arg => h174 hm arg _s18
  have _s21 : ¬p 61 := fun arg => h165 hm arg _s19
  exact h217 hm _s17 _s12 _s21 _s7 _s4 _s20 _s11

private theorem h1177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,55,54] := by
  intro v0 v1 v2
  have _s0 : ¬p 52 := fun arg => h1087 hm arg
  have _s1 : p 6 := Classical.byContradiction (fun arg => h33 hm v0 arg)
  have _s2 : ¬p 7 := fun arg => h34 hm v0 arg
  have _s3 : p 55 := Classical.byContradiction (fun arg => h956 hm arg _s1)
  exact h114 hm _s3 _s2 _s0 v2 v1

private theorem h1178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,-133] := by
  intro v0 v1
  have _s0 : ¬p 99 := fun arg => h1079 hm arg
  have _s1 : ¬p 12 := fun arg => h1176 hm arg v1
  have _s2 : ¬p 131 := fun arg => h920 hm arg _s1
  have _s3 : p 35 := Classical.byContradiction (fun arg => h930 hm v1 arg _s2)
  have _s4 : ¬p 97 := fun arg => h1058 hm _s3 arg
  have _s5 : ¬p 20 := fun arg => h1051 hm _s4 arg
  have _s6 : ¬p 49 := fun arg => h67 hm arg _s5
  have _s7 : p 34 := Classical.byContradiction (fun arg => h924 hm v1 arg)
  have _s8 : ¬p 2 := fun arg => h594 hm _s0 arg _s7
  have _s9 : ¬p 50 := fun arg => h69 hm arg _s8
  have _s10 : p 4 := Classical.byContradiction (fun arg => h30 hm v0 arg)
  have _s11 : ¬p 5 := fun arg => h31 hm v0 arg
  have _s12 : p 51 := Classical.byContradiction (fun arg => h950 hm arg _s10)
  exact h83 hm _s12 _s11 _s6 _s9

private theorem h1179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,122,-133] := by
  intro v0 v1 v2
  have _s0 : ¬p 99 := fun arg => h1079 hm arg
  have _s1 : ¬p 40 := fun arg => h1178 hm arg v2
  have _s2 : ¬p 12 := fun arg => h1176 hm arg v2
  have _s3 : ¬p 131 := fun arg => h920 hm arg _s2
  have _s4 : p 35 := Classical.byContradiction (fun arg => h930 hm v2 arg _s3)
  have _s5 : ¬p 93 := fun arg => h1054 hm _s4 arg
  have _s6 : ¬p 44 := fun arg => h42 hm arg _s2
  have _s7 : p 34 := Classical.byContradiction (fun arg => h924 hm v2 arg)
  have _s8 : ¬p 2 := fun arg => h594 hm _s0 arg _s7
  have _s9 : ¬p 39 := fun arg => h27 hm arg _s8
  have _s10 : ¬p 43 := fun arg => h40 hm arg v0
  have _s11 : ¬p 124 := fun arg => h886 hm v0 _s4 arg
  have _s12 : ¬p 8 := fun arg => h1155 hm _s11 arg
  have _s13 : ¬p 42 := fun arg => h36 hm arg _s12
  have _s14 : ¬p 120 := fun arg => h825 hm arg _s12
  have _s15 : p 41 := Classical.byContradiction (fun arg => h943 hm _s9 _s1 arg _s13 _s10 _s6)
  have _s16 : p 6 := Classical.byContradiction (fun arg => h33 hm _s15 arg)
  have _s17 : ¬p 7 := fun arg => h34 hm _s15 arg
  have _s18 : ¬p 28 := fun arg => h504 hm _s5 _s16 arg
  have _s19 : p 119 := Classical.byContradiction (fun arg => h1140 hm arg _s16)
  have _s20 : ¬p 123 := fun arg => h835 hm arg _s18
  exact h1143 hm _s19 _s17 _s14 v1 _s20

private theorem h1180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-133] := by
  intro v0 v1
  have _s0 : ¬p 99 := fun arg => h1079 hm arg
  have _s1 : ¬p 40 := fun arg => h1178 hm arg v1
  have _s2 : p 34 := Classical.byContradiction (fun arg => h924 hm v1 arg)
  have _s3 : ¬p 2 := fun arg => h594 hm _s0 arg _s2
  have _s4 : ¬p 53 := fun arg => h90 hm arg _s3
  have _s5 : p 6 := Classical.byContradiction (fun arg => h33 hm v0 arg)
  have _s6 : p 54 := Classical.byContradiction (fun arg => h1177 hm v0 arg _s4)
  have _s7 : p 114 := Classical.byContradiction (fun arg => h767 hm arg _s5 _s2)
  have _s8 : p 4 := Classical.byContradiction (fun arg => h93 hm _s6 arg)
  have _s9 : ¬p 5 := fun arg => h1125 hm arg _s7
  exact h32 hm _s1 _s8 _s9

private theorem h1181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11,-133] := by
  intro v0 v1
  have _s0 : ¬p 99 := fun arg => h1079 hm arg
  have _s1 : ¬p 41 := fun arg => h1180 hm arg v1
  have _s2 : ¬p 40 := fun arg => h1178 hm arg v1
  have _s3 : ¬p 12 := fun arg => h1176 hm arg v1
  have _s4 : ¬p 126 := fun arg => h873 hm arg _s3
  have _s5 : ¬p 44 := fun arg => h42 hm arg _s3
  have _s6 : p 34 := Classical.byContradiction (fun arg => h924 hm v1 arg)
  have _s7 : ¬p 2 := fun arg => h594 hm _s0 arg _s6
  have _s8 : ¬p 39 := fun arg => h27 hm arg _s7
  have _s9 : ¬p 43 := fun arg => h39 hm arg v0
  have _s10 : ¬p 125 := fun arg => h870 hm arg v0
  have _s11 : p 42 := Classical.byContradiction (fun arg => h943 hm _s8 _s2 _s1 arg _s9 _s5)
  have _s12 : p 8 := Classical.byContradiction (fun arg => h36 hm _s11 arg)
  have _s13 : ¬p 9 := fun arg => h37 hm _s11 arg
  have _s14 : p 124 := Classical.byContradiction (fun arg => h1155 hm arg _s12)
  exact h1157 hm _s14 _s13 _s10 _s4

private theorem h1182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-133] := by
  intro v0 v1
  have _s0 : ¬p 99 := fun arg => h1079 hm arg
  have _s1 : p 10 := Classical.byContradiction (fun arg => h1181 hm arg v1)
  have _s2 : ¬p 41 := fun arg => h1180 hm arg v1
  have _s3 : ¬p 40 := fun arg => h1178 hm arg v1
  have _s4 : ¬p 12 := fun arg => h1176 hm arg v1
  have _s5 : ¬p 131 := fun arg => h920 hm arg _s4
  have _s6 : p 35 := Classical.byContradiction (fun arg => h930 hm v1 arg _s5)
  have _s7 : ¬p 44 := fun arg => h42 hm arg _s4
  have _s8 : p 34 := Classical.byContradiction (fun arg => h924 hm v1 arg)
  have _s9 : ¬p 2 := fun arg => h594 hm _s0 arg _s8
  have _s10 : ¬p 39 := fun arg => h27 hm arg _s9
  have _s11 : p 11 := Classical.byContradiction (fun arg => h41 hm v0 _s1 arg)
  have _s12 : p 42 := Classical.byContradiction (fun arg => h943 hm _s10 _s3 _s2 arg v0 _s7)
  have _s13 : ¬p 124 := fun arg => h886 hm _s11 _s6 arg
  have _s14 : p 8 := Classical.byContradiction (fun arg => h36 hm _s12 arg)
  exact h1155 hm _s13 _s14

private theorem h1183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133] := by
  intro v0
  have _s0 : ¬p 99 := fun arg => h1079 hm arg
  have _s1 : ¬p 103 := fun arg => h1082 hm arg
  have _s2 : ¬p 63 := fun arg => h1089 hm arg
  have _s3 : p 34 := Classical.byContradiction (fun arg => h924 hm v0 arg)
  have _s4 : ¬p 2 := fun arg => h594 hm _s0 arg _s3
  have _s5 : ¬p 48 := fun arg => h57 hm arg _s4
  have _s6 : ¬p 62 := fun arg => h167 hm arg _s4
  have _s7 : ¬p 12 := fun arg => h1176 hm arg v0
  have _s8 : ¬p 129 := fun arg => h902 hm arg _s7
  have _s9 : ¬p 131 := fun arg => h920 hm arg _s7
  have _s10 : p 35 := Classical.byContradiction (fun arg => h930 hm v0 arg _s9)
  have _s11 : ¬p 97 := fun arg => h1058 hm _s10 arg
  have _s12 : ¬p 20 := fun arg => h1051 hm _s11 arg
  have _s13 : ¬p 64 := fun arg => h174 hm arg _s12
  have _s14 : p 10 := Classical.byContradiction (fun arg => h1181 hm arg v0)
  have _s15 : p 66 := Classical.byContradiction (fun arg => h974 hm arg _s14)
  have _s16 : ¬p 26 := fun arg => h606 hm _s1 _s14 arg
  have _s17 : p 128 := Classical.byContradiction (fun arg => h1164 hm arg _s14)
  have _s18 : ¬p 61 := fun arg => h165 hm arg _s16
  have _s19 : p 43 := Classical.byContradiction (fun arg => h1182 hm arg v0)
  have _s20 : ¬p 11 := fun arg => h40 hm _s19 arg
  have _s21 : p 130 := Classical.byContradiction (fun arg => h908 hm _s17 _s20 _s8 arg)
  have _s22 : p 65 := Classical.byContradiction (fun arg => h217 hm _s15 _s20 _s18 _s6 _s2 _s13 arg)
  have _s23 : p 32 := Classical.byContradiction (fun arg => h906 hm _s21 arg)
  have _s24 : p 18 := Classical.byContradiction (fun arg => h177 hm _s22 arg)
  have _s25 : p 82 := Classical.byContradiction (fun arg => h1022 hm arg _s23)
  have _s26 : p 47 := Classical.byContradiction (fun arg => h945 hm arg _s24)
  have _s27 : ¬p 19 := fun arg => h1043 hm arg _s25
  exact h61 hm _s26 _s27 _s5

private theorem h1184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : ¬p 132 := fun arg => h1183 hm arg
  exact h1171 hm _s0 v0

private theorem h1185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1184 hm arg
  exact h20 hm v0 _s0

private theorem h1186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1184 hm arg
  exact h494 hm v0 _s0

private theorem h1187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1184 hm arg
  exact h689 hm v0 _s0

private theorem h1188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1184 hm arg
  exact h766 hm v0 _s0

private theorem h1189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1184 hm arg
  exact h826 hm v0 _s0

private theorem h1190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1184 hm arg
  exact h871 hm v0 _s0

private theorem h1191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1184 hm arg
  exact h903 hm v0 _s0

private theorem h1192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : ¬p 79 := fun arg => h1020 hm arg
  have _s1 : ¬p 103 := fun arg => h1082 hm arg
  have _s2 : ¬p 129 := fun arg => h1191 hm arg
  have _s3 : ¬p 100 := fun arg => h1080 hm arg
  have _s4 : ¬p 120 := fun arg => h1189 hm arg
  have _s5 : ¬p 75 := fun arg => h1016 hm arg
  have _s6 : ¬p 102 := fun arg => h1081 hm arg
  have _s7 : ¬p 63 := fun arg => h1089 hm arg
  have _s8 : p 10 := Classical.byContradiction (fun arg => h39 hm v0 arg)
  have _s9 : ¬p 11 := fun arg => h40 hm v0 arg
  have _s10 : p 66 := Classical.byContradiction (fun arg => h974 hm arg _s8)
  have _s11 : ¬p 20 := fun arg => h318 hm _s0 _s8 arg
  have _s12 : ¬p 26 := fun arg => h606 hm _s1 _s8 arg
  have _s13 : p 128 := Classical.byContradiction (fun arg => h1164 hm arg _s8)
  have _s14 : p 130 := Classical.byContradiction (fun arg => h908 hm _s13 _s9 _s2 arg)
  have _s15 : ¬p 53 := fun arg => h91 hm arg _s11
  have _s16 : ¬p 64 := fun arg => h174 hm arg _s11
  have _s17 : ¬p 61 := fun arg => h165 hm arg _s12
  have _s18 : p 32 := Classical.byContradiction (fun arg => h906 hm _s14 arg)
  have _s19 : ¬p 4 := fun arg => h597 hm _s3 arg _s18
  have _s20 : p 121 := Classical.byContradiction (fun arg => h830 hm arg _s8 _s18)
  have _s21 : ¬p 54 := fun arg => h93 hm arg _s19
  have _s22 : ¬p 7 := fun arg => h1145 hm arg _s20
  have _s23 : ¬p 41 := fun arg => h1177 hm arg _s21 _s15
  have _s24 : ¬p 6 := fun arg => h35 hm _s23 arg _s22
  have _s25 : ¬p 119 := fun arg => h822 hm arg _s24
  have _s26 : p 123 := Classical.byContradiction (fun arg => h1149 hm _s20 _s9 _s25 _s4 arg)
  have _s27 : p 28 := Classical.byContradiction (fun arg => h835 hm _s26 arg)
  have _s28 : ¬p 2 := fun arg => h306 hm _s5 arg _s27
  have _s29 : ¬p 8 := fun arg => h603 hm _s6 arg _s27
  have _s30 : ¬p 62 := fun arg => h167 hm arg _s28
  have _s31 : ¬p 65 := fun arg => h176 hm arg _s29
  exact h217 hm _s10 _s9 _s17 _s30 _s7 _s16 _s31

private theorem h1193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,42,45,43] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 52 := fun arg => h1087 hm arg
  have _s1 : ¬p 43 := fun arg => h1192 hm arg
  have _s2 : p 39 := Classical.byContradiction (fun arg => h943 hm arg v0 v1 v3 _s1 v2)
  have _s3 : p 2 := Classical.byContradiction (fun arg => h27 hm _s2 arg)
  have _s4 : ¬p 3 := fun arg => h28 hm _s2 arg
  have _s5 : p 48 := Classical.byContradiction (fun arg => h946 hm arg _s3)
  have _s6 : p 47 := Classical.byContradiction (fun arg => h63 hm _s5 _s4 arg)
  have _s7 : p 18 := Classical.byContradiction (fun arg => h55 hm _s6 arg)
  have _s8 : p 50 := Classical.byContradiction (fun arg => h71 hm arg _s3 _s7)
  have _s9 : ¬p 5 := fun arg => h954 hm arg _s8
  have _s10 : ¬p 4 := fun arg => h32 hm v0 arg _s9
  have _s11 : ¬p 51 := fun arg => h72 hm arg _s10
  have _s12 : ¬p 54 := fun arg => h93 hm arg _s10
  have _s13 : p 49 := Classical.byContradiction (fun arg => h79 hm _s8 _s4 arg _s11)
  have _s14 : p 20 := Classical.byContradiction (fun arg => h67 hm _s13 arg)
  have _s15 : p 53 := Classical.byContradiction (fun arg => h92 hm arg _s3 _s14)
  have _s16 : p 55 := Classical.byContradiction (fun arg => h104 hm _s15 _s4 _s0 _s12 arg)
  have _s17 : ¬p 7 := fun arg => h961 hm arg _s15
  have _s18 : p 6 := Classical.byContradiction (fun arg => h96 hm _s16 arg)
  exact h35 hm v1 _s18 _s17

private theorem h1194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,45] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h774 hm v0 arg)
  have _s1 : p 28 := Classical.byContradiction (fun arg => h775 hm v0 arg)
  have _s2 : p 13 := Classical.byContradiction (fun arg => h44 hm v1 _s0 arg)
  have _s3 : p 67 := Classical.byContradiction (fun arg => h985 hm arg _s1)
  exact h993 hm _s2 _s3

private theorem h1195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5,54,43,45] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 40 := fun arg => h30 hm arg v0
  have _s1 : ¬p 54 := fun arg => h93 hm arg v0
  have _s2 : p 41 := Classical.byContradiction (fun arg => h1193 hm _s0 arg v3 v2)
  exact h1177 hm _s2 _s1 v1

private theorem h1196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29,6,43,45] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 75 := fun arg => h1016 hm arg
  have _s1 : ¬p 102 := fun arg => h1081 hm arg
  have _s2 : ¬p 76 := fun arg => h1017 hm arg
  have _s3 : ¬p 114 := fun arg => h1188 hm arg
  have _s4 : ¬p 117 := fun arg => h1194 hm arg v3
  have _s5 : ¬p 2 := fun arg => h306 hm _s0 arg v0
  have _s6 : ¬p 8 := fun arg => h603 hm _s1 arg v0
  have _s7 : ¬p 53 := fun arg => h90 hm arg _s5
  have _s8 : ¬p 115 := fun arg => h768 hm arg _s6
  have _s9 : p 4 := Classical.byContradiction (fun arg => h1195 hm arg _s7 v2 v3)
  have _s10 : ¬p 26 := fun arg => h309 hm _s2 _s9 arg
  have _s11 : p 113 := Classical.byContradiction (fun arg => h1121 hm arg _s9)
  have _s12 : ¬p 118 := fun arg => h778 hm arg _s10
  exact h1124 hm _s11 v1 _s3 _s8 _s4 _s12

private theorem h1197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,6,118] := by
  intro v0 v1 v2
  have _s0 : ¬p 76 := fun arg => h1017 hm arg
  have _s1 : ¬p 100 := fun arg => h1080 hm arg
  have _s2 : ¬p 114 := fun arg => h1188 hm arg
  have _s3 : p 4 := Classical.byContradiction (fun arg => h762 hm v0 arg)
  have _s4 : ¬p 26 := fun arg => h309 hm _s0 _s3 arg
  have _s5 : ¬p 32 := fun arg => h597 hm _s1 _s3 arg
  have _s6 : ¬p 118 := fun arg => h778 hm arg _s4
  have _s7 : ¬p 115 := fun arg => h769 hm arg _s5
  exact h1124 hm v0 v1 _s2 _s7 v2 _s6

private theorem h1198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6,43,45] := by
  intro v0 v1 v2
  have _s0 : ¬p 79 := fun arg => h1020 hm arg
  have _s1 : ¬p 120 := fun arg => h1189 hm arg
  have _s2 : ¬p 117 := fun arg => h1194 hm arg v2
  have _s3 : ¬p 28 := fun arg => h1196 hm arg v0 v1 v2
  have _s4 : ¬p 123 := fun arg => h835 hm arg _s3
  have _s5 : ¬p 113 := fun arg => h1197 hm arg v0 _s2
  have _s6 : ¬p 4 := fun arg => h1121 hm _s5 arg
  have _s7 : ¬p 40 := fun arg => h30 hm arg _s6
  have _s8 : p 53 := Classical.byContradiction (fun arg => h1195 hm _s6 arg v1 v2)
  have _s9 : p 41 := Classical.byContradiction (fun arg => h1193 hm _s7 arg v2 v1)
  have _s10 : p 20 := Classical.byContradiction (fun arg => h91 hm _s8 arg)
  have _s11 : ¬p 7 := fun arg => h961 hm arg _s8
  have _s12 : p 6 := Classical.byContradiction (fun arg => h33 hm _s9 arg)
  have _s13 : ¬p 10 := fun arg => h318 hm _s0 arg _s10
  have _s14 : p 119 := Classical.byContradiction (fun arg => h1140 hm arg _s12)
  have _s15 : ¬p 121 := fun arg => h828 hm arg _s13
  exact h1143 hm _s14 _s11 _s1 _s15 _s4

private theorem h1199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,45] := by
  intro v0 v1
  have _s0 : ¬p 90 := fun arg => h1186 hm arg
  have _s1 : ¬p 96 := fun arg => h1092 hm arg
  have _s2 : ¬p 120 := fun arg => h1189 hm arg
  have _s3 : ¬p 77 := fun arg => h1018 hm arg
  have _s4 : ¬p 100 := fun arg => h1080 hm arg
  have _s5 : ¬p 76 := fun arg => h1017 hm arg
  have _s6 : p 5 := Classical.byContradiction (fun arg => h1198 hm arg v0 v1)
  have _s7 : p 4 := Classical.byContradiction (fun arg => h3 hm _s6 arg)
  have _s8 : ¬p 40 := fun arg => h31 hm arg _s6
  have _s9 : ¬p 49 := fun arg => h953 hm _s6 arg
  have _s10 : ¬p 26 := fun arg => h309 hm _s5 _s7 arg
  have _s11 : ¬p 32 := fun arg => h597 hm _s4 _s7 arg
  have _s12 : p 41 := Classical.byContradiction (fun arg => h1193 hm _s8 arg v1 v0)
  have _s13 : ¬p 20 := fun arg => h949 hm _s9 arg
  have _s14 : ¬p 94 := fun arg => h506 hm arg _s10
  have _s15 : ¬p 91 := fun arg => h497 hm arg _s11
  have _s16 : ¬p 121 := fun arg => h829 hm arg _s11
  have _s17 : p 6 := Classical.byContradiction (fun arg => h33 hm _s12 arg)
  have _s18 : ¬p 7 := fun arg => h34 hm _s12 arg
  have _s19 : ¬p 97 := fun arg => h515 hm arg _s13
  have _s20 : ¬p 24 := fun arg => h312 hm _s3 _s17 arg
  have _s21 : p 119 := Classical.byContradiction (fun arg => h1140 hm arg _s17)
  have _s22 : ¬p 95 := fun arg => h509 hm arg _s20
  have _s23 : p 123 := Classical.byContradiction (fun arg => h1143 hm _s21 _s18 _s2 _s16 arg)
  have _s24 : ¬p 93 := fun arg => h1061 hm arg _s18 _s0 _s15 _s14 _s22 _s1 _s19
  have _s25 : p 28 := Classical.byContradiction (fun arg => h835 hm _s23 arg)
  exact h504 hm _s24 _s17 _s25

private theorem h1200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : ¬p 125 := fun arg => h1190 hm arg
  have _s1 : ¬p 80 := fun arg => h1021 hm arg
  have _s2 : ¬p 104 := fun arg => h1083 hm arg
  have _s3 : ¬p 100 := fun arg => h1080 hm arg
  have _s4 : ¬p 57 := fun arg => h1088 hm arg
  have _s5 : p 8 := Classical.byContradiction (fun arg => h36 hm v0 arg)
  have _s6 : ¬p 9 := fun arg => h37 hm v0 arg
  have _s7 : p 60 := Classical.byContradiction (fun arg => h964 hm arg _s5)
  have _s8 : p 124 := Classical.byContradiction (fun arg => h1155 hm arg _s5)
  have _s9 : p 126 := Classical.byContradiction (fun arg => h1157 hm _s8 _s6 _s0 arg)
  have _s10 : p 12 := Classical.byContradiction (fun arg => h873 hm _s9 arg)
  have _s11 : p 32 := Classical.byContradiction (fun arg => h874 hm _s9 arg)
  have _s12 : ¬p 18 := fun arg => h321 hm _s1 _s10 arg
  have _s13 : ¬p 24 := fun arg => h609 hm _s2 _s10 arg
  have _s14 : ¬p 4 := fun arg => h597 hm _s3 arg _s11
  have _s15 : ¬p 59 := fun arg => h129 hm arg _s12
  have _s16 : ¬p 56 := fun arg => h120 hm arg _s13
  have _s17 : ¬p 58 := fun arg => h125 hm arg _s14
  exact h158 hm _s7 _s6 _s16 _s4 _s17 _s15

private theorem h1201 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45] := by
  intro v0
  have _s0 : ¬p 42 := fun arg => h1200 hm arg
  exact h1199 hm _s0 v0

private theorem h1202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 44 := Classical.byContradiction (fun arg => h1201 hm arg)
  exact h42 hm _s0 v0

private theorem h1203 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : p 44 := Classical.byContradiction (fun arg => h1201 hm arg)
  exact h43 hm _s0 v0

private theorem h1204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1202 hm arg)
  exact h986 hm v0 _s0

private theorem h1205 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1202 hm arg)
  have _s1 : ¬p 80 := fun arg => h1021 hm arg
  exact h321 hm _s1 _s0 v0

private theorem h1206 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1202 hm arg)
  have _s1 : ¬p 104 := fun arg => h1083 hm arg
  exact h609 hm _s1 _s0 v0

private theorem h1207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1202 hm arg)
  exact h1170 hm v0 _s0

private theorem h1208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 131 := Classical.byContradiction (fun arg => h1207 hm arg)
  have _s1 : ¬p 13 := fun arg => h1203 hm arg
  have _s2 : ¬p 132 := fun arg => h1183 hm arg
  exact h926 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h1208 hm)

theorem decoded : (numeric data).relabel (decode 7 10) = specification 7 10 [] := by rfl

theorem covered : (specification 7 10 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 7 10) unsat

#print axioms covered

end Green28R06.Pair07x10

