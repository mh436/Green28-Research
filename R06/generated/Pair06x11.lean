import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair06x11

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
   [16],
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
   [39,40,41,42,43,44,45],
   [-46,1],
   [-46,15],
   [46,-1,-15]]

private def chunk2 : List (List Int) :=
  [[-46,2],
   [-46,16],
   [-47,1],
   [-47,17],
   [47,-1,-17],
   [-48,3],
   [-48,15],
   [48,-3,-15],
   [-47,2,48],
   [-47,18,48],
   [-2,-18,-48],
   [-48,4,47],
   [-48,16,47],
   [-4,-16,-47],
   [-49,1],
   [-49,19],
   [49,-1,-19],
   [-50,3],
   [-50,17],
   [50,-3,-17],
   [-51,5],
   [-51,15],
   [51,-5,-15],
   [-49,2,50,51]]

private def chunk3 : List (List Int) :=
  [[-49,20,50,51],
   [-2,-20,-50],
   [-2,-20,-51],
   [-50,4,49,51],
   [-50,18,49,51],
   [-4,-18,-49],
   [-4,-18,-51],
   [-51,6,49,50],
   [-51,16,49,50],
   [-6,-16,-49],
   [-6,-16,-50],
   [-52,1],
   [-52,21],
   [52,-1,-21],
   [-53,3],
   [-53,19],
   [53,-3,-19],
   [-54,5],
   [-54,17],
   [54,-5,-17],
   [-55,7],
   [-55,15],
   [55,-7,-15],
   [-52,2,53,54,55]]

private def chunk4 : List (List Int) :=
  [[-52,22,53,54,55],
   [-2,-22,-53],
   [-2,-22,-54],
   [-2,-22,-55],
   [-53,4,52,54,55],
   [-53,20,52,54,55],
   [-4,-20,-52],
   [-4,-20,-54],
   [-4,-20,-55],
   [-54,6,52,53,55],
   [-54,18,52,53,55],
   [-6,-18,-52],
   [-6,-18,-53],
   [-6,-18,-55],
   [-55,8,52,53,54],
   [-55,16,52,53,54],
   [-8,-16,-52],
   [-8,-16,-53],
   [-8,-16,-54],
   [-56,1],
   [-56,23],
   [56,-1,-23],
   [-57,3],
   [-57,21]]

private def chunk5 : List (List Int) :=
  [[57,-3,-21],
   [-58,5],
   [-58,19],
   [58,-5,-19],
   [-59,7],
   [-59,17],
   [59,-7,-17],
   [-60,9],
   [-60,15],
   [60,-9,-15],
   [-56,2,57,58,59,60],
   [-56,24,57,58,59,60],
   [-2,-24,-57],
   [-2,-24,-58],
   [-2,-24,-59],
   [-2,-24,-60],
   [-57,4,56,58,59,60],
   [-57,22,56,58,59,60],
   [-4,-22,-56],
   [-4,-22,-58],
   [-4,-22,-59],
   [-4,-22,-60],
   [-58,6,56,57,59,60],
   [-58,20,56,57,59,60]]

private def chunk6 : List (List Int) :=
  [[-6,-20,-56],
   [-6,-20,-57],
   [-6,-20,-59],
   [-6,-20,-60],
   [-59,8,56,57,58,60],
   [-59,18,56,57,58,60],
   [-8,-18,-56],
   [-8,-18,-57],
   [-8,-18,-58],
   [-8,-18,-60],
   [-60,10,56,57,58,59],
   [-60,16,56,57,58,59],
   [-10,-16,-56],
   [-10,-16,-57],
   [-10,-16,-58],
   [-10,-16,-59],
   [-61,1],
   [-61,25],
   [61,-1,-25],
   [-62,3],
   [-62,23],
   [62,-3,-23],
   [-63,5],
   [-63,21]]

private def chunk7 : List (List Int) :=
  [[63,-5,-21],
   [-64,7],
   [-64,19],
   [64,-7,-19],
   [-65,9],
   [-65,17],
   [65,-9,-17],
   [-66,11],
   [-66,15],
   [66,-11,-15],
   [-61,2,62,63,64,65,66],
   [-61,26,62,63,64,65,66],
   [-2,-26,-62],
   [-2,-26,-63],
   [-2,-26,-64],
   [-2,-26,-65],
   [-2,-26,-66],
   [-62,4,61,63,64,65,66],
   [-62,24,61,63,64,65,66],
   [-4,-24,-61],
   [-4,-24,-63],
   [-4,-24,-64],
   [-4,-24,-65],
   [-4,-24,-66]]

private def chunk8 : List (List Int) :=
  [[-63,6,61,62,64,65,66],
   [-63,22,61,62,64,65,66],
   [-6,-22,-61],
   [-6,-22,-62],
   [-6,-22,-64],
   [-6,-22,-65],
   [-6,-22,-66],
   [-64,8,61,62,63,65,66],
   [-64,20,61,62,63,65,66],
   [-8,-20,-61],
   [-8,-20,-62],
   [-8,-20,-63],
   [-8,-20,-65],
   [-8,-20,-66],
   [-65,10,61,62,63,64,66],
   [-65,18,61,62,63,64,66],
   [-10,-18,-61],
   [-10,-18,-62],
   [-10,-18,-63],
   [-10,-18,-64],
   [-10,-18,-66],
   [-66,12,61,62,63,64,65],
   [-66,16,61,62,63,64,65],
   [-12,-16,-61]]

private def chunk9 : List (List Int) :=
  [[-12,-16,-62],
   [-12,-16,-63],
   [-12,-16,-64],
   [-12,-16,-65],
   [-67,1],
   [-67,27],
   [67,-1,-27],
   [-68,3],
   [-68,25],
   [68,-3,-25],
   [-69,5],
   [-69,23],
   [69,-5,-23],
   [-70,7],
   [-70,21],
   [70,-7,-21],
   [-71,9],
   [-71,19],
   [71,-9,-19],
   [-72,11],
   [-72,17],
   [72,-11,-17],
   [-73,13],
   [-73,15]]

private def chunk10 : List (List Int) :=
  [[73,-13,-15],
   [-67,2,68,69,70,71,72,73],
   [-67,28,68,69,70,71,72,73],
   [-2,-28,-68],
   [-2,-28,-69],
   [-2,-28,-70],
   [-2,-28,-71],
   [-2,-28,-72],
   [-2,-28,-73],
   [-68,4,67,69,70,71,72,73],
   [-68,26,67,69,70,71,72,73],
   [-4,-26,-67],
   [-4,-26,-69],
   [-4,-26,-70],
   [-4,-26,-71],
   [-4,-26,-72],
   [-4,-26,-73],
   [-69,6,67,68,70,71,72,73],
   [-69,24,67,68,70,71,72,73],
   [-6,-24,-67],
   [-6,-24,-68],
   [-6,-24,-70],
   [-6,-24,-71],
   [-6,-24,-72]]

private def chunk11 : List (List Int) :=
  [[-6,-24,-73],
   [-70,8,67,68,69,71,72,73],
   [-70,22,67,68,69,71,72,73],
   [-8,-22,-67],
   [-8,-22,-68],
   [-8,-22,-69],
   [-8,-22,-71],
   [-8,-22,-72],
   [-8,-22,-73],
   [-71,10,67,68,69,70,72,73],
   [-71,20,67,68,69,70,72,73],
   [-10,-20,-67],
   [-10,-20,-68],
   [-10,-20,-69],
   [-10,-20,-70],
   [-10,-20,-72],
   [-10,-20,-73],
   [-72,12,67,68,69,70,71,73],
   [-72,18,67,68,69,70,71,73],
   [-12,-18,-67],
   [-12,-18,-68],
   [-12,-18,-69],
   [-12,-18,-70],
   [-12,-18,-71]]

private def chunk12 : List (List Int) :=
  [[-12,-18,-73],
   [-73,14,67,68,69,70,71,72],
   [-73,16,67,68,69,70,71,72],
   [-14,-16,-67],
   [-14,-16,-68],
   [-14,-16,-69],
   [-14,-16,-70],
   [-14,-16,-71],
   [-14,-16,-72],
   [-74,1],
   [-74,29],
   [74,-1,-29],
   [-75,3],
   [-75,27],
   [75,-3,-27],
   [-76,5],
   [-76,25],
   [76,-5,-25],
   [-77,7],
   [-77,23],
   [77,-7,-23],
   [-78,9],
   [-78,21],
   [78,-9,-21]]

private def chunk13 : List (List Int) :=
  [[-79,11],
   [-79,19],
   [79,-11,-19],
   [-80,13],
   [-80,17],
   [80,-13,-17],
   [-74,2,75,76,77,78,79,80],
   [-74,30,75,76,77,78,79,80],
   [-2,-30,-75],
   [-2,-30,-76],
   [-2,-30,-77],
   [-2,-30,-78],
   [-2,-30,-79],
   [-2,-30,-80],
   [-75,4,74,76,77,78,79,80],
   [-75,28,74,76,77,78,79,80],
   [-4,-28,-74],
   [-4,-28,-76],
   [-4,-28,-77],
   [-4,-28,-78],
   [-4,-28,-79],
   [-4,-28,-80],
   [-76,6,74,75,77,78,79,80],
   [-76,26,74,75,77,78,79,80]]

private def chunk14 : List (List Int) :=
  [[-6,-26,-74],
   [-6,-26,-75],
   [-6,-26,-77],
   [-6,-26,-78],
   [-6,-26,-79],
   [-6,-26,-80],
   [-77,8,74,75,76,78,79,80],
   [-77,24,74,75,76,78,79,80],
   [-8,-24,-74],
   [-8,-24,-75],
   [-8,-24,-76],
   [-8,-24,-78],
   [-8,-24,-79],
   [-8,-24,-80],
   [-78,10,74,75,76,77,79,80],
   [-78,22,74,75,76,77,79,80],
   [-10,-22,-74],
   [-10,-22,-75],
   [-10,-22,-76],
   [-10,-22,-77],
   [-10,-22,-79],
   [-10,-22,-80],
   [-79,12,74,75,76,77,78,80],
   [-79,20,74,75,76,77,78,80]]

private def chunk15 : List (List Int) :=
  [[-12,-20,-74],
   [-12,-20,-75],
   [-12,-20,-76],
   [-12,-20,-77],
   [-12,-20,-78],
   [-12,-20,-80],
   [-80,14,74,75,76,77,78,79],
   [-80,18,74,75,76,77,78,79],
   [-14,-18,-74],
   [-14,-18,-75],
   [-14,-18,-76],
   [-14,-18,-77],
   [-14,-18,-78],
   [-14,-18,-79],
   [-81,1],
   [-81,31],
   [81,-1,-31],
   [-82,3],
   [-82,29],
   [82,-3,-29],
   [-83,5],
   [-83,27],
   [83,-5,-27],
   [-84,7]]

private def chunk16 : List (List Int) :=
  [[-84,25],
   [84,-7,-25],
   [-85,9],
   [-85,23],
   [85,-9,-23],
   [-86,11],
   [-86,21],
   [86,-11,-21],
   [-87,13],
   [-87,19],
   [87,-13,-19],
   [-81,2,82,83,84,85,86,87],
   [-81,32,82,83,84,85,86,87],
   [-2,-32,-82],
   [-2,-32,-83],
   [-2,-32,-84],
   [-2,-32,-85],
   [-2,-32,-86],
   [-2,-32,-87],
   [-82,4,81,83,84,85,86,87],
   [-82,30,81,83,84,85,86,87],
   [-4,-30,-81],
   [-4,-30,-83],
   [-4,-30,-84]]

private def chunk17 : List (List Int) :=
  [[-4,-30,-85],
   [-4,-30,-86],
   [-4,-30,-87],
   [-83,6,81,82,84,85,86,87],
   [-83,28,81,82,84,85,86,87],
   [-6,-28,-81],
   [-6,-28,-82],
   [-6,-28,-84],
   [-6,-28,-85],
   [-6,-28,-86],
   [-6,-28,-87],
   [-84,8,81,82,83,85,86,87],
   [-84,26,81,82,83,85,86,87],
   [-8,-26,-81],
   [-8,-26,-82],
   [-8,-26,-83],
   [-8,-26,-85],
   [-8,-26,-86],
   [-8,-26,-87],
   [-85,10,81,82,83,84,86,87],
   [-85,24,81,82,83,84,86,87],
   [-10,-24,-81],
   [-10,-24,-82],
   [-10,-24,-83]]

private def chunk18 : List (List Int) :=
  [[-10,-24,-84],
   [-10,-24,-86],
   [-10,-24,-87],
   [-86,12,81,82,83,84,85,87],
   [-86,22,81,82,83,84,85,87],
   [-12,-22,-81],
   [-12,-22,-82],
   [-12,-22,-83],
   [-12,-22,-84],
   [-12,-22,-85],
   [-12,-22,-87],
   [-87,14,81,82,83,84,85,86],
   [-87,20,81,82,83,84,85,86],
   [-14,-20,-81],
   [-14,-20,-82],
   [-14,-20,-83],
   [-14,-20,-84],
   [-14,-20,-85],
   [-14,-20,-86],
   [-88,1],
   [-88,33],
   [88,-1,-33],
   [-89,3],
   [-89,31]]

private def chunk19 : List (List Int) :=
  [[89,-3,-31],
   [-90,5],
   [-90,29],
   [90,-5,-29],
   [-91,7],
   [-91,27],
   [91,-7,-27],
   [-92,9],
   [-92,25],
   [92,-9,-25],
   [-93,11],
   [-93,23],
   [93,-11,-23],
   [-94,13],
   [-94,21],
   [94,-13,-21],
   [-88,2,89,90,91,92,93,94],
   [-88,34,89,90,91,92,93,94],
   [-2,-34,-89],
   [-2,-34,-90],
   [-2,-34,-91],
   [-2,-34,-92],
   [-2,-34,-93],
   [-2,-34,-94]]

private def chunk20 : List (List Int) :=
  [[-89,4,88,90,91,92,93,94],
   [-89,32,88,90,91,92,93,94],
   [-4,-32,-88],
   [-4,-32,-90],
   [-4,-32,-91],
   [-4,-32,-92],
   [-4,-32,-93],
   [-4,-32,-94],
   [-90,6,88,89,91,92,93,94],
   [-90,30,88,89,91,92,93,94],
   [-6,-30,-88],
   [-6,-30,-89],
   [-6,-30,-91],
   [-6,-30,-92],
   [-6,-30,-93],
   [-6,-30,-94],
   [-91,8,88,89,90,92,93,94],
   [-91,28,88,89,90,92,93,94],
   [-8,-28,-88],
   [-8,-28,-89],
   [-8,-28,-90],
   [-8,-28,-92],
   [-8,-28,-93],
   [-8,-28,-94]]

private def chunk21 : List (List Int) :=
  [[-92,10,88,89,90,91,93,94],
   [-92,26,88,89,90,91,93,94],
   [-10,-26,-88],
   [-10,-26,-89],
   [-10,-26,-90],
   [-10,-26,-91],
   [-10,-26,-93],
   [-10,-26,-94],
   [-93,12,88,89,90,91,92,94],
   [-93,24,88,89,90,91,92,94],
   [-12,-24,-88],
   [-12,-24,-89],
   [-12,-24,-90],
   [-12,-24,-91],
   [-12,-24,-92],
   [-12,-24,-94],
   [-94,14,88,89,90,91,92,93],
   [-94,22,88,89,90,91,92,93],
   [-14,-22,-88],
   [-14,-22,-89],
   [-14,-22,-90],
   [-14,-22,-91],
   [-14,-22,-92],
   [-14,-22,-93]]

private def chunk22 : List (List Int) :=
  [[-95,1],
   [-95,35],
   [95,-1,-35],
   [-96,3],
   [-96,33],
   [96,-3,-33],
   [-97,5],
   [-97,31],
   [97,-5,-31],
   [-98,7],
   [-98,29],
   [98,-7,-29],
   [-99,9],
   [-99,27],
   [99,-9,-27],
   [-100,11],
   [-100,25],
   [100,-11,-25],
   [-101,13],
   [-101,23],
   [101,-13,-23],
   [-95,2,96,97,98,99,100,101],
   [-95,36,96,97,98,99,100,101],
   [-2,-36,-96]]

private def chunk23 : List (List Int) :=
  [[-2,-36,-97],
   [-2,-36,-98],
   [-2,-36,-99],
   [-2,-36,-100],
   [-2,-36,-101],
   [-96,4,95,97,98,99,100,101],
   [-96,34,95,97,98,99,100,101],
   [-4,-34,-95],
   [-4,-34,-97],
   [-4,-34,-98],
   [-4,-34,-99],
   [-4,-34,-100],
   [-4,-34,-101],
   [-97,6,95,96,98,99,100,101],
   [-97,32,95,96,98,99,100,101],
   [-6,-32,-95],
   [-6,-32,-96],
   [-6,-32,-98],
   [-6,-32,-99],
   [-6,-32,-100],
   [-6,-32,-101],
   [-98,8,95,96,97,99,100,101],
   [-98,30,95,96,97,99,100,101],
   [-8,-30,-95]]

private def chunk24 : List (List Int) :=
  [[-8,-30,-96],
   [-8,-30,-97],
   [-8,-30,-99],
   [-8,-30,-100],
   [-8,-30,-101],
   [-99,10,95,96,97,98,100,101],
   [-99,28,95,96,97,98,100,101],
   [-10,-28,-95],
   [-10,-28,-96],
   [-10,-28,-97],
   [-10,-28,-98],
   [-10,-28,-100],
   [-10,-28,-101],
   [-100,12,95,96,97,98,99,101],
   [-100,26,95,96,97,98,99,101],
   [-12,-26,-95],
   [-12,-26,-96],
   [-12,-26,-97],
   [-12,-26,-98],
   [-12,-26,-99],
   [-12,-26,-101],
   [-101,14,95,96,97,98,99,100],
   [-101,24,95,96,97,98,99,100],
   [-14,-24,-95]]

private def chunk25 : List (List Int) :=
  [[-14,-24,-96],
   [-14,-24,-97],
   [-14,-24,-98],
   [-14,-24,-99],
   [-14,-24,-100],
   [-102,1],
   [-102,37],
   [102,-1,-37],
   [-103,3],
   [-103,35],
   [103,-3,-35],
   [-104,5],
   [-104,33],
   [104,-5,-33],
   [-105,7],
   [-105,31],
   [105,-7,-31],
   [-106,9],
   [-106,29],
   [106,-9,-29],
   [-107,11],
   [-107,27],
   [107,-11,-27],
   [-108,13]]

private def chunk26 : List (List Int) :=
  [[-108,25],
   [108,-13,-25],
   [-102,2,103,104,105,106,107,108],
   [-102,38,103,104,105,106,107,108],
   [-2,-38,-103],
   [-2,-38,-104],
   [-2,-38,-105],
   [-2,-38,-106],
   [-2,-38,-107],
   [-2,-38,-108],
   [-103,4,102,104,105,106,107,108],
   [-103,36,102,104,105,106,107,108],
   [-4,-36,-102],
   [-4,-36,-104],
   [-4,-36,-105],
   [-4,-36,-106],
   [-4,-36,-107],
   [-4,-36,-108],
   [-104,6,102,103,105,106,107,108],
   [-104,34,102,103,105,106,107,108],
   [-6,-34,-102],
   [-6,-34,-103],
   [-6,-34,-105],
   [-6,-34,-106]]

private def chunk27 : List (List Int) :=
  [[-6,-34,-107],
   [-6,-34,-108],
   [-105,8,102,103,104,106,107,108],
   [-105,32,102,103,104,106,107,108],
   [-8,-32,-102],
   [-8,-32,-103],
   [-8,-32,-104],
   [-8,-32,-106],
   [-8,-32,-107],
   [-8,-32,-108],
   [-106,10,102,103,104,105,107,108],
   [-106,30,102,103,104,105,107,108],
   [-10,-30,-102],
   [-10,-30,-103],
   [-10,-30,-104],
   [-10,-30,-105],
   [-10,-30,-107],
   [-10,-30,-108],
   [-107,12,102,103,104,105,106,108],
   [-107,28,102,103,104,105,106,108],
   [-12,-28,-102],
   [-12,-28,-103],
   [-12,-28,-104],
   [-12,-28,-105]]

private def chunk28 : List (List Int) :=
  [[-12,-28,-106],
   [-12,-28,-108],
   [-108,14,102,103,104,105,106,107],
   [-108,26,102,103,104,105,106,107],
   [-14,-26,-102],
   [-14,-26,-103],
   [-14,-26,-104],
   [-14,-26,-105],
   [-14,-26,-106],
   [-14,-26,-107],
   [-109,3],
   [-109,37],
   [109,-3,-37],
   [-110,5],
   [-110,35],
   [110,-5,-35],
   [-111,7],
   [-111,33],
   [111,-7,-33],
   [-112,9],
   [-112,31],
   [112,-9,-31],
   [-113,11],
   [-113,29]]

private def chunk29 : List (List Int) :=
  [[113,-11,-29],
   [-114,13],
   [-114,27],
   [114,-13,-27],
   [-109,4,110,111,112,113,114],
   [-109,38,110,111,112,113,114],
   [-4,-38,-110],
   [-4,-38,-111],
   [-4,-38,-112],
   [-4,-38,-113],
   [-4,-38,-114],
   [-110,6,109,111,112,113,114],
   [-110,36,109,111,112,113,114],
   [-6,-36,-109],
   [-6,-36,-111],
   [-6,-36,-112],
   [-6,-36,-113],
   [-6,-36,-114],
   [-111,8,109,110,112,113,114],
   [-111,34,109,110,112,113,114],
   [-8,-34,-109],
   [-8,-34,-110],
   [-8,-34,-112],
   [-8,-34,-113]]

private def chunk30 : List (List Int) :=
  [[-8,-34,-114],
   [-112,10,109,110,111,113,114],
   [-112,32,109,110,111,113,114],
   [-10,-32,-109],
   [-10,-32,-110],
   [-10,-32,-111],
   [-10,-32,-113],
   [-10,-32,-114],
   [-113,12,109,110,111,112,114],
   [-113,30,109,110,111,112,114],
   [-12,-30,-109],
   [-12,-30,-110],
   [-12,-30,-111],
   [-12,-30,-112],
   [-12,-30,-114],
   [-114,14,109,110,111,112,113],
   [-114,28,109,110,111,112,113],
   [-14,-28,-109],
   [-14,-28,-110],
   [-14,-28,-111],
   [-14,-28,-112],
   [-14,-28,-113],
   [-115,5],
   [-115,37]]

private def chunk31 : List (List Int) :=
  [[115,-5,-37],
   [-116,7],
   [-116,35],
   [116,-7,-35],
   [-117,9],
   [-117,33],
   [117,-9,-33],
   [-118,11],
   [-118,31],
   [118,-11,-31],
   [-119,13],
   [-119,29],
   [119,-13,-29],
   [-115,6,116,117,118,119],
   [-115,38,116,117,118,119],
   [-6,-38,-116],
   [-6,-38,-117],
   [-6,-38,-118],
   [-6,-38,-119],
   [-116,8,115,117,118,119],
   [-116,36,115,117,118,119],
   [-8,-36,-115],
   [-8,-36,-117],
   [-8,-36,-118]]

private def chunk32 : List (List Int) :=
  [[-8,-36,-119],
   [-117,10,115,116,118,119],
   [-117,34,115,116,118,119],
   [-10,-34,-115],
   [-10,-34,-116],
   [-10,-34,-118],
   [-10,-34,-119],
   [-118,12,115,116,117,119],
   [-118,32,115,116,117,119],
   [-12,-32,-115],
   [-12,-32,-116],
   [-12,-32,-117],
   [-12,-32,-119],
   [-119,14,115,116,117,118],
   [-119,30,115,116,117,118],
   [-14,-30,-115],
   [-14,-30,-116],
   [-14,-30,-117],
   [-14,-30,-118],
   [-120,7],
   [-120,37],
   [120,-7,-37],
   [-121,9],
   [-121,35]]

private def chunk33 : List (List Int) :=
  [[121,-9,-35],
   [-122,11],
   [-122,33],
   [122,-11,-33],
   [-123,13],
   [-123,31],
   [123,-13,-31],
   [-120,8,121,122,123],
   [-120,38,121,122,123],
   [-8,-38,-121],
   [-8,-38,-122],
   [-8,-38,-123],
   [-121,10,120,122,123],
   [-121,36,120,122,123],
   [-10,-36,-120],
   [-10,-36,-122],
   [-10,-36,-123],
   [-122,12,120,121,123],
   [-122,34,120,121,123],
   [-12,-34,-120],
   [-12,-34,-121],
   [-12,-34,-123],
   [-123,14,120,121,122],
   [-123,32,120,121,122]]

private def chunk34 : List (List Int) :=
  [[-14,-32,-120],
   [-14,-32,-121],
   [-14,-32,-122],
   [-124,9],
   [-124,37],
   [124,-9,-37],
   [-125,11],
   [-125,35],
   [125,-11,-35],
   [-126,13],
   [-126,33],
   [126,-13,-33],
   [-124,10,125,126],
   [-124,38,125,126],
   [-10,-38,-125],
   [-10,-38,-126],
   [-125,12,124,126],
   [-125,36,124,126],
   [-12,-36,-124],
   [-12,-36,-126],
   [-126,14,124,125],
   [-126,34,124,125],
   [-14,-34,-124],
   [-14,-34,-125]]

private def chunk35 : List (List Int) :=
  [[-127,11],
   [-127,37],
   [127,-11,-37],
   [-128,13],
   [-128,35],
   [128,-13,-35],
   [-127,12,128],
   [-127,38,128],
   [-12,-38,-128],
   [-128,14,127],
   [-128,36,127],
   [-14,-36,-127],
   [-129,13],
   [-129,37],
   [129,-13,-37],
   [-129,14],
   [-129,38]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28,chunk29,chunk30,chunk31,chunk32,chunk33,chunk34,chunk35]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,15] := hm 0 9 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,25] := hm 0 14 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,35] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,37] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [16] := hm 0 21 _ rfl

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

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-9,10] := hm 1 13 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,11] := hm 1 14 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-12] := hm 1 15 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-11,12] := hm 1 16 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,-14] := hm 1 18 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,40,41,42,43,44,45] := hm 1 20 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-1,-15] := hm 1 23 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,17] := hm 2 3 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-1,-17] := hm 2 4 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-3,-15] := hm 2 7 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-48] := hm 2 10 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,4,47] := hm 2 11 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-16,-47] := hm 2 13 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,19] := hm 2 15 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-1,-19] := hm 2 16 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,3] := hm 2 17 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-3,-17] := hm 2 19 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,5] := hm 2 20 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-5,-15] := hm 2 22 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-50] := hm 3 1 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-51] := hm 3 2 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,4,49,51] := hm 3 3 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,6,49,50] := hm 3 7 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-49] := hm 3 9 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-50] := hm 3 10 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,21] := hm 3 12 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-1,-21] := hm 3 13 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,3] := hm 3 14 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,19] := hm 3 15 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-3,-19] := hm 3 16 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,17] := hm 3 18 _ rfl

private theorem h95 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-7,-15] := hm 3 22 _ rfl

private theorem h98 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-53] := hm 4 1 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-54] := hm 4 2 _ rfl

private theorem h100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-55] := hm 4 3 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,8,52,53,54] := hm 4 14 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-52] := hm 4 16 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-53] := hm 4 17 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-54] := hm 4 18 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,23] := hm 4 20 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-1,-23] := hm 4 21 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,3] := hm 4 22 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,5] := hm 5 1 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,19] := hm 5 2 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,7] := hm 5 4 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,17] := hm 5 5 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-9,-15] := hm 5 9 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-57] := hm 5 12 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-58] := hm 5 13 _ rfl

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-59] := hm 5 14 _ rfl

private theorem h136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-60] := hm 5 15 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,10,56,57,58,59] := hm 6 10 _ rfl

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-56] := hm 6 12 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-57] := hm 6 13 _ rfl

private theorem h159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-58] := hm 6 14 _ rfl

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-59] := hm 6 15 _ rfl

private theorem h162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,25] := hm 6 17 _ rfl

private theorem h163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-1,-25] := hm 6 18 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,3] := hm 6 19 _ rfl

private theorem h165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,23] := hm 6 20 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,5] := hm 6 22 _ rfl

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,21] := hm 6 23 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-5,-21] := hm 7 0 _ rfl

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,7] := hm 7 1 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,19] := hm 7 2 _ rfl

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-7,-19] := hm 7 3 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,9] := hm 7 4 _ rfl

private theorem h174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,17] := hm 7 5 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-9,-17] := hm 7 6 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,11] := hm 7 7 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-11,-15] := hm 7 9 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-62] := hm 7 12 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-63] := hm 7 13 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-64] := hm 7 14 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-65] := hm 7 15 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-66] := hm 7 16 _ rfl

private theorem h193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,6,61,62,64,65,66] := hm 8 0 _ rfl

private theorem h207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,10,61,62,63,64,66] := hm 8 14 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,12,61,62,63,64,65] := hm 8 21 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-61] := hm 8 23 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-62] := hm 9 0 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-63] := hm 9 1 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-64] := hm 9 2 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-65] := hm 9 3 _ rfl

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-1,-27] := hm 9 6 _ rfl

private theorem h229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-5,-23] := hm 9 12 _ rfl

private theorem h232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-7,-21] := hm 9 15 _ rfl

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-9,-19] := hm 9 18 _ rfl

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-11,-17] := hm 9 21 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-13,-15] := hm 10 0 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-68] := hm 10 3 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-69] := hm 10 4 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-70] := hm 10 5 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-71] := hm 10 6 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-72] := hm 10 7 _ rfl

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-73] := hm 10 8 _ rfl

private theorem h257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26,-73] := hm 10 16 _ rfl

private theorem h265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24,-73] := hm 11 0 _ rfl

private theorem h273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-73] := hm 11 8 _ rfl

private theorem h281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20,-73] := hm 11 16 _ rfl

private theorem h289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-73] := hm 12 0 _ rfl

private theorem h292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-67] := hm 12 3 _ rfl

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-68] := hm 12 4 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-69] := hm 12 5 _ rfl

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-70] := hm 12 6 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-71] := hm 12 7 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-72] := hm 12 8 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-1,-29] := hm 12 11 _ rfl

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,27] := hm 12 13 _ rfl

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,25] := hm 12 16 _ rfl

private theorem h318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-13,-17] := hm 13 5 _ rfl

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,30,75,76,77,78,79,80] := hm 13 7 _ rfl

private theorem h322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-76] := hm 13 9 _ rfl

private theorem h323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-77] := hm 13 10 _ rfl

private theorem h324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-78] := hm 13 11 _ rfl

private theorem h325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-79] := hm 13 12 _ rfl

private theorem h326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-80] := hm 13 13 _ rfl

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,6,74,75,77,78,79,80] := hm 13 22 _ rfl

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,26,74,75,77,78,79,80] := hm 13 23 _ rfl

private theorem h343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,8,74,75,76,78,79,80] := hm 14 6 _ rfl

private theorem h344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,24,74,75,76,78,79,80] := hm 14 7 _ rfl

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,10,74,75,76,77,79,80] := hm 14 14 _ rfl

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,22,74,75,76,77,79,80] := hm 14 15 _ rfl

private theorem h359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,12,74,75,76,77,78,80] := hm 14 22 _ rfl

private theorem h360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,20,74,75,76,77,78,80] := hm 14 23 _ rfl

private theorem h368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,18,74,75,76,77,78,79] := hm 15 7 _ rfl

private theorem h369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-74] := hm 15 8 _ rfl

private theorem h371 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-76] := hm 15 10 _ rfl

private theorem h372 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-77] := hm 15 11 _ rfl

private theorem h373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-78] := hm 15 12 _ rfl

private theorem h374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-79] := hm 15 13 _ rfl

private theorem h377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-1,-31] := hm 15 16 _ rfl

private theorem h382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,27] := hm 15 21 _ rfl

private theorem h385 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,25] := hm 16 0 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-13,-19] := hm 16 10 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,32,82,83,84,85,86,87] := hm 16 12 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-82] := hm 16 13 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-84] := hm 16 15 _ rfl

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-85] := hm 16 16 _ rfl

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-86] := hm 16 17 _ rfl

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-87] := hm 16 18 _ rfl

private theorem h404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,4,81,83,84,85,86,87] := hm 16 19 _ rfl

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,30,81,83,84,85,86,87] := hm 16 20 _ rfl

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,8,81,82,83,85,86,87] := hm 17 11 _ rfl

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,26,81,82,83,85,86,87] := hm 17 12 _ rfl

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,10,81,82,83,84,86,87] := hm 17 19 _ rfl

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,24,81,82,83,84,86,87] := hm 17 20 _ rfl

private theorem h436 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,12,81,82,83,84,85,87] := hm 18 3 _ rfl

private theorem h437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,22,81,82,83,84,85,87] := hm 18 4 _ rfl

private theorem h445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,20,81,82,83,84,85,86] := hm 18 12 _ rfl

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-81] := hm 18 13 _ rfl

private theorem h447 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-82] := hm 18 14 _ rfl

private theorem h449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-84] := hm 18 16 _ rfl

private theorem h450 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-85] := hm 18 17 _ rfl

private theorem h451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-86] := hm 18 18 _ rfl

private theorem h453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,33] := hm 18 20 _ rfl

private theorem h454 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-1,-33] := hm 18 21 _ rfl

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,31] := hm 18 23 _ rfl

private theorem h460 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-5,-29] := hm 19 3 _ rfl

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,27] := hm 19 5 _ rfl

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,25] := hm 19 8 _ rfl

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,23] := hm 19 11 _ rfl

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,21] := hm 19 14 _ rfl

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-13,-21] := hm 19 15 _ rfl

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,34,89,90,91,92,93,94] := hm 19 17 _ rfl

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-89] := hm 19 18 _ rfl

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-90] := hm 19 19 _ rfl

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-92] := hm 19 21 _ rfl

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-93] := hm 19 22 _ rfl

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-94] := hm 19 23 _ rfl

private theorem h481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,4,88,90,91,92,93,94] := hm 20 0 _ rfl

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,32,88,90,91,92,93,94] := hm 20 1 _ rfl

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,6,88,89,91,92,93,94] := hm 20 8 _ rfl

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,30,88,89,91,92,93,94] := hm 20 9 _ rfl

private theorem h505 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,10,88,89,90,91,93,94] := hm 21 0 _ rfl

private theorem h506 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,26,88,89,90,91,93,94] := hm 21 1 _ rfl

private theorem h513 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,12,88,89,90,91,92,94] := hm 21 8 _ rfl

private theorem h514 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,24,88,89,90,91,92,94] := hm 21 9 _ rfl

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,22,88,89,90,91,92,93] := hm 21 17 _ rfl

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-88] := hm 21 18 _ rfl

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-89] := hm 21 19 _ rfl

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-90] := hm 21 20 _ rfl

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-92] := hm 21 22 _ rfl

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-93] := hm 21 23 _ rfl

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,35] := hm 22 1 _ rfl

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-1,-35] := hm 22 2 _ rfl

private theorem h533 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,33] := hm 22 4 _ rfl

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,31] := hm 22 7 _ rfl

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-5,-31] := hm 22 8 _ rfl

private theorem h538 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,7] := hm 22 9 _ rfl

private theorem h539 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,29] := hm 22 10 _ rfl

private theorem h540 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-7,-29] := hm 22 11 _ rfl

private theorem h542 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,27] := hm 22 13 _ rfl

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,25] := hm 22 16 _ rfl

private theorem h548 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,23] := hm 22 19 _ rfl

private theorem h549 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-13,-23] := hm 22 20 _ rfl

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,36,96,97,98,99,100,101] := hm 22 22 _ rfl

private theorem h552 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-96] := hm 22 23 _ rfl

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-97] := hm 23 0 _ rfl

private theorem h554 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-98] := hm 23 1 _ rfl

private theorem h556 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-100] := hm 23 3 _ rfl

private theorem h557 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-101] := hm 23 4 _ rfl

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,4,95,97,98,99,100,101] := hm 23 5 _ rfl

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,34,95,97,98,99,100,101] := hm 23 6 _ rfl

private theorem h566 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,6,95,96,98,99,100,101] := hm 23 13 _ rfl

private theorem h567 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,32,95,96,98,99,100,101] := hm 23 14 _ rfl

private theorem h574 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,8,95,96,97,99,100,101] := hm 23 21 _ rfl

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,30,95,96,97,99,100,101] := hm 23 22 _ rfl

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,12,95,96,97,98,99,101] := hm 24 13 _ rfl

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,26,95,96,97,98,99,101] := hm 24 14 _ rfl

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,24,95,96,97,98,99,100] := hm 24 22 _ rfl

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-95] := hm 24 23 _ rfl

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-96] := hm 25 0 _ rfl

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-97] := hm 25 1 _ rfl

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-98] := hm 25 2 _ rfl

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-100] := hm 25 4 _ rfl

private theorem h608 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-1,-37] := hm 25 7 _ rfl

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-3,-35] := hm 25 10 _ rfl

private theorem h614 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-5,-33] := hm 25 13 _ rfl

private theorem h617 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-7,-31] := hm 25 16 _ rfl

private theorem h620 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-9,-29] := hm 25 19 _ rfl

private theorem h622 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,27] := hm 25 21 _ rfl

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-13,-25] := hm 26 1 _ rfl

private theorem h629 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-103] := hm 26 4 _ rfl

private theorem h630 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-104] := hm 26 5 _ rfl

private theorem h631 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-105] := hm 26 6 _ rfl

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-106] := hm 26 7 _ rfl

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-108] := hm 26 9 _ rfl

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-102] := hm 26 12 _ rfl

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34,-102] := hm 26 20 _ rfl

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-102] := hm 27 4 _ rfl

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-102] := hm 27 12 _ rfl

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,3] := hm 28 10 _ rfl

private theorem h685 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-3,-37] := hm 28 12 _ rfl

private theorem h687 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,35] := hm 28 14 _ rfl

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-5,-35] := hm 28 15 _ rfl

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,7] := hm 28 16 _ rfl

private theorem h690 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,33] := hm 28 17 _ rfl

private theorem h692 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,9] := hm 28 19 _ rfl

private theorem h694 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-9,-31] := hm 28 21 _ rfl

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,11] := hm 28 22 _ rfl

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,29] := hm 28 23 _ rfl

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,27] := hm 29 2 _ rfl

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,4,110,111,112,113,114] := hm 29 4 _ rfl

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-110] := hm 29 6 _ rfl

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-111] := hm 29 7 _ rfl

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-112] := hm 29 8 _ rfl

private theorem h706 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-113] := hm 29 9 _ rfl

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,6,109,111,112,113,114] := hm 29 11 _ rfl

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,36,109,111,112,113,114] := hm 29 12 _ rfl

private theorem h715 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,8,109,110,112,113,114] := hm 29 18 _ rfl

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,34,109,110,112,113,114] := hm 29 19 _ rfl

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,10,109,110,111,113,114] := hm 30 1 _ rfl

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,32,109,110,111,113,114] := hm 30 2 _ rfl

private theorem h729 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,12,109,110,111,112,114] := hm 30 8 _ rfl

private theorem h730 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,30,109,110,111,112,114] := hm 30 9 _ rfl

private theorem h743 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,5] := hm 30 22 _ rfl

private theorem h745 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-5,-37] := hm 31 0 _ rfl

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,35] := hm 31 2 _ rfl

private theorem h750 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,33] := hm 31 5 _ rfl

private theorem h751 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117,-9,-33] := hm 31 6 _ rfl

private theorem h752 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,11] := hm 31 7 _ rfl

private theorem h753 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,31] := hm 31 8 _ rfl

private theorem h756 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,29] := hm 31 11 _ rfl

private theorem h757 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-13,-29] := hm 31 12 _ rfl

private theorem h758 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,6,116,117,118,119] := hm 31 13 _ rfl

private theorem h760 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-116] := hm 31 15 _ rfl

private theorem h761 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-117] := hm 31 16 _ rfl

private theorem h762 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-118] := hm 31 17 _ rfl

private theorem h763 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-119] := hm 31 18 _ rfl

private theorem h770 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,10,115,116,118,119] := hm 32 1 _ rfl

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-115] := hm 32 9 _ rfl

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30,-115] := hm 32 15 _ rfl

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30,-116] := hm 32 16 _ rfl

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30,-117] := hm 32 17 _ rfl

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30,-118] := hm 32 18 _ rfl

private theorem h788 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,7] := hm 32 19 _ rfl

private theorem h790 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-7,-37] := hm 32 21 _ rfl

private theorem h791 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,9] := hm 32 22 _ rfl

private theorem h792 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,35] := hm 32 23 _ rfl

private theorem h794 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,11] := hm 33 1 _ rfl

private theorem h795 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,33] := hm 33 2 _ rfl

private theorem h796 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-11,-33] := hm 33 3 _ rfl

private theorem h798 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,31] := hm 33 5 _ rfl

private theorem h799 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [123,-13,-31] := hm 33 6 _ rfl

private theorem h800 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,8,121,122,123] := hm 33 7 _ rfl

private theorem h802 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-121] := hm 33 9 _ rfl

private theorem h803 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-122] := hm 33 10 _ rfl

private theorem h804 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-123] := hm 33 11 _ rfl

private theorem h807 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-36,-120] := hm 33 14 _ rfl

private theorem h816 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,32,120,121,122] := hm 33 23 _ rfl

private theorem h817 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-32,-120] := hm 34 0 _ rfl

private theorem h818 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-32,-121] := hm 34 1 _ rfl

private theorem h819 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-32,-122] := hm 34 2 _ rfl

private theorem h820 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,9] := hm 34 3 _ rfl

private theorem h822 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124,-9,-37] := hm 34 5 _ rfl

private theorem h823 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,11] := hm 34 6 _ rfl

private theorem h824 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,35] := hm 34 7 _ rfl

private theorem h825 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [125,-11,-35] := hm 34 8 _ rfl

private theorem h827 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,33] := hm 34 10 _ rfl

private theorem h828 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [126,-13,-33] := hm 34 11 _ rfl

private theorem h829 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,10,125,126] := hm 34 12 _ rfl

private theorem h831 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-38,-125] := hm 34 14 _ rfl

private theorem h832 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-38,-126] := hm 34 15 _ rfl

private theorem h833 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,12,124,126] := hm 34 16 _ rfl

private theorem h839 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-34,-124] := hm 34 22 _ rfl

private theorem h840 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-34,-125] := hm 34 23 _ rfl

private theorem h841 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,11] := hm 35 0 _ rfl

private theorem h843 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [127,-11,-37] := hm 35 2 _ rfl

private theorem h845 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,35] := hm 35 4 _ rfl

private theorem h846 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128,-13,-35] := hm 35 5 _ rfl

private theorem h847 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,12,128] := hm 35 6 _ rfl

private theorem h849 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-128] := hm 35 8 _ rfl

private theorem h851 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,36,127] := hm 35 10 _ rfl

private theorem h852 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-36,-127] := hm 35 11 _ rfl

private theorem h855 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [129,-13,-37] := hm 35 14 _ rfl

private theorem h858 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h1 hm _s0 v0

private theorem h859 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h7 hm _s0 v0

private theorem h860 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h10 hm _s0 v0

private theorem h861 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37] := by
  intro v0
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h21 hm _s0 v0

private theorem h862 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h25 hm v0 _s0

private theorem h863 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h43 hm v0 _s0

private theorem h864 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,41,42,43,44] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 38 := fun arg => h862 hm arg
  have _s1 : ¬p 44 := fun arg => h863 hm arg
  exact h45 hm _s0 v0 v1 v2 v3 v4 _s1

private theorem h865 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h858 hm arg)
  have _s1 : p 14 := Classical.byContradiction (fun arg => h860 hm arg)
  exact h48 hm v0 _s0 _s1

private theorem h866 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h858 hm arg)
  exact h53 hm v0 _s0 v1

private theorem h867 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-3] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h860 hm arg)
  exact h56 hm v0 v1 _s0

private theorem h868 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h59 hm _s0 v0 v1

private theorem h869 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-47] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h62 hm v0 _s0 v1

private theorem h870 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h858 hm arg)
  exact h65 hm v0 _s0 v1

private theorem h871 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-5] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h860 hm arg)
  exact h71 hm v0 v1 _s0

private theorem h872 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h74 hm _s0 v0 v1

private theorem h873 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h75 hm _s0 v0 v1

private theorem h874 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-49] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h82 hm v0 _s0 v1

private theorem h875 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-50] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h83 hm v0 _s0 v1

private theorem h876 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h858 hm arg)
  exact h86 hm v0 _s0 v1

private theorem h877 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-7] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h860 hm arg)
  exact h95 hm v0 v1 _s0

private theorem h878 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h98 hm _s0 v0 v1

private theorem h879 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h99 hm _s0 v0 v1

private theorem h880 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h100 hm _s0 v0 v1

private theorem h881 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-52] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h113 hm v0 _s0 v1

private theorem h882 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-53] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h114 hm v0 _s0 v1

private theorem h883 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-54] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h115 hm v0 _s0 v1

private theorem h884 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h858 hm arg)
  exact h118 hm v0 _s0 v1

private theorem h885 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-9] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h860 hm arg)
  exact h130 hm v0 v1 _s0

private theorem h886 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h133 hm _s0 v0 v1

private theorem h887 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h134 hm _s0 v0 v1

private theorem h888 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h135 hm _s0 v0 v1

private theorem h889 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h136 hm _s0 v0 v1

private theorem h890 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-56] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h157 hm v0 _s0 v1

private theorem h891 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-57] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h158 hm v0 _s0 v1

private theorem h892 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-58] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h159 hm v0 _s0 v1

private theorem h893 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-59] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h160 hm v0 _s0 v1

private theorem h894 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h858 hm arg)
  exact h163 hm v0 _s0 v1

private theorem h895 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-11] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h860 hm arg)
  exact h178 hm v0 v1 _s0

private theorem h896 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h181 hm _s0 v0 v1

private theorem h897 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h182 hm _s0 v0 v1

private theorem h898 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h183 hm _s0 v0 v1

private theorem h899 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h184 hm _s0 v0 v1

private theorem h900 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h185 hm _s0 v0 v1

private theorem h901 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-61] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h216 hm v0 _s0 v1

private theorem h902 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-62] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h217 hm v0 _s0 v1

private theorem h903 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-63] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h218 hm v0 _s0 v1

private theorem h904 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-64] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h219 hm v0 _s0 v1

private theorem h905 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-65] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h220 hm v0 _s0 v1

private theorem h906 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h858 hm arg)
  exact h223 hm v0 _s0 v1

private theorem h907 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h859 hm arg)
  have _s1 : p 14 := Classical.byContradiction (fun arg => h860 hm arg)
  exact h241 hm v0 _s0 _s1

private theorem h908 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h244 hm _s0 v0 v1

private theorem h909 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h245 hm _s0 v0 v1

private theorem h910 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h246 hm _s0 v0 v1

private theorem h911 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h247 hm _s0 v0 v1

private theorem h912 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h248 hm _s0 v0 v1

private theorem h913 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 72 := Classical.byContradiction (fun arg => h907 hm arg)
  exact h249 hm _s0 v0 _s1

private theorem h914 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26] := by
  intro v0 v1
  have _s0 : p 72 := Classical.byContradiction (fun arg => h907 hm arg)
  exact h257 hm v0 v1 _s0

private theorem h915 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24] := by
  intro v0 v1
  have _s0 : p 72 := Classical.byContradiction (fun arg => h907 hm arg)
  exact h265 hm v0 v1 _s0

private theorem h916 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22] := by
  intro v0 v1
  have _s0 : p 72 := Classical.byContradiction (fun arg => h907 hm arg)
  exact h273 hm v0 v1 _s0

private theorem h917 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20] := by
  intro v0 v1
  have _s0 : p 72 := Classical.byContradiction (fun arg => h907 hm arg)
  exact h281 hm v0 v1 _s0

private theorem h918 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18] := by
  intro v0 v1
  have _s0 : p 72 := Classical.byContradiction (fun arg => h907 hm arg)
  exact h289 hm v0 v1 _s0

private theorem h919 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h292 hm _s0 _s1 v0

private theorem h920 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : ¬p 66 := fun arg => h919 hm arg
  exact h906 hm _s0 v0

private theorem h921 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h293 hm _s0 _s1 v0

private theorem h922 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h294 hm _s0 _s1 v0

private theorem h923 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h295 hm _s0 _s1 v0

private theorem h924 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h296 hm _s0 _s1 v0

private theorem h925 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h297 hm _s0 _s1 v0

private theorem h926 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h858 hm arg)
  exact h300 hm v0 _s0 v1

private theorem h927 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h920 hm arg
  exact h302 hm v0 _s0

private theorem h928 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-17] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h859 hm arg)
  exact h318 hm v0 _s0 v1

private theorem h929 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,30,76,77,78,79,80] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 74 := fun arg => h927 hm arg
  exact h320 hm v0 v1 _s0 v2 v3 v4 v5 v6

private theorem h930 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h322 hm _s0 v0 v1

private theorem h931 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h323 hm _s0 v0 v1

private theorem h932 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h324 hm _s0 v0 v1

private theorem h933 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h325 hm _s0 v0 v1

private theorem h934 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h326 hm _s0 v0 v1

private theorem h935 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,6,74,77,78,79,80] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 74 := fun arg => h927 hm arg
  exact h335 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h936 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,26,74,77,78,79,80] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 74 := fun arg => h927 hm arg
  exact h336 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h937 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,8,74,76,78,79,80] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 74 := fun arg => h927 hm arg
  exact h343 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h938 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,24,74,76,78,79,80] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 74 := fun arg => h927 hm arg
  exact h344 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h939 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,10,74,76,77,79,80] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 74 := fun arg => h927 hm arg
  exact h351 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h940 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,22,74,76,77,79,80] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 74 := fun arg => h927 hm arg
  exact h352 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h941 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,12,74,76,77,78,80] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 74 := fun arg => h927 hm arg
  exact h359 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h942 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,20,74,76,77,78,80] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 74 := fun arg => h927 hm arg
  exact h360 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h943 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,18,74,76,77,78,79] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 74 := fun arg => h927 hm arg
  exact h368 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h944 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-74] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h369 hm _s0 v0 v1

private theorem h945 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-76] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h371 hm _s0 v0 v1

private theorem h946 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-77] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h372 hm _s0 v0 v1

private theorem h947 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-78] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h373 hm _s0 v0 v1

private theorem h948 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-79] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h374 hm _s0 v0 v1

private theorem h949 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h858 hm arg)
  exact h377 hm v0 _s0 v1

private theorem h950 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h920 hm arg
  exact h382 hm v0 _s0

private theorem h951 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-19] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h859 hm arg)
  exact h395 hm v0 _s0 v1

private theorem h952 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,32,82,84,85,86,87] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 82 := fun arg => h950 hm arg
  exact h397 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h953 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h398 hm _s0 v0 v1

private theorem h954 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-84] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h400 hm _s0 v0 v1

private theorem h955 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-85] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h401 hm _s0 v0 v1

private theorem h956 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-86] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h402 hm _s0 v0 v1

private theorem h957 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-87] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h403 hm _s0 v0 v1

private theorem h958 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,4,81,84,85,86,87] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 82 := fun arg => h950 hm arg
  exact h404 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h959 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,30,81,84,85,86,87] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 82 := fun arg => h950 hm arg
  exact h405 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h960 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,8,81,82,85,86,87] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 82 := fun arg => h950 hm arg
  exact h420 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h961 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,26,81,82,85,86,87] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 82 := fun arg => h950 hm arg
  exact h421 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h962 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,10,81,82,84,86,87] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 82 := fun arg => h950 hm arg
  exact h428 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h963 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,24,81,82,84,86,87] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 82 := fun arg => h950 hm arg
  exact h429 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h964 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,12,81,82,84,85,87] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 82 := fun arg => h950 hm arg
  exact h436 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h965 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,22,81,82,84,85,87] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 82 := fun arg => h950 hm arg
  exact h437 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h966 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,20,81,82,84,85,86] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 82 := fun arg => h950 hm arg
  exact h445 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h967 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-81] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h446 hm _s0 v0 v1

private theorem h968 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-82] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h447 hm _s0 v0 v1

private theorem h969 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-84] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h449 hm _s0 v0 v1

private theorem h970 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-85] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h450 hm _s0 v0 v1

private theorem h971 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-86] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h451 hm _s0 v0 v1

private theorem h972 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h858 hm arg)
  exact h454 hm v0 _s0 v1

private theorem h973 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h920 hm arg
  exact h462 hm v0 _s0

private theorem h974 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-21] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h859 hm arg)
  exact h472 hm v0 _s0 v1

private theorem h975 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,34,89,90,92,93,94] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 90 := fun arg => h973 hm arg
  exact h474 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h976 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-89] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h475 hm _s0 v0 v1

private theorem h977 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-90] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h476 hm _s0 v0 v1

private theorem h978 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-92] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h478 hm _s0 v0 v1

private theorem h979 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-93] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h479 hm _s0 v0 v1

private theorem h980 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-94] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h480 hm _s0 v0 v1

private theorem h981 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,4,88,90,92,93,94] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 90 := fun arg => h973 hm arg
  exact h481 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h982 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,32,88,90,92,93,94] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 90 := fun arg => h973 hm arg
  exact h482 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h983 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,6,88,89,92,93,94] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 90 := fun arg => h973 hm arg
  exact h489 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h984 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,30,88,89,92,93,94] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 90 := fun arg => h973 hm arg
  exact h490 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h985 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,10,88,89,90,93,94] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 90 := fun arg => h973 hm arg
  exact h505 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h986 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,26,88,89,90,93,94] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 90 := fun arg => h973 hm arg
  exact h506 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h987 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,12,88,89,90,92,94] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 90 := fun arg => h973 hm arg
  exact h513 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h988 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,24,88,89,90,92,94] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 90 := fun arg => h973 hm arg
  exact h514 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h989 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,22,88,89,90,92,93] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 90 := fun arg => h973 hm arg
  exact h522 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h990 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-88] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h523 hm _s0 v0 v1

private theorem h991 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-89] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h524 hm _s0 v0 v1

private theorem h992 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-90] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h525 hm _s0 v0 v1

private theorem h993 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-92] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h527 hm _s0 v0 v1

private theorem h994 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-93] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h528 hm _s0 v0 v1

private theorem h995 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h858 hm arg)
  exact h531 hm v0 _s0 v1

private theorem h996 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h920 hm arg
  exact h542 hm v0 _s0

private theorem h997 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-23] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h859 hm arg)
  exact h549 hm v0 _s0 v1

private theorem h998 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,36,96,97,98,100,101] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 98 := fun arg => h996 hm arg
  exact h551 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h999 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-96] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h552 hm _s0 v0 v1

private theorem h1000 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-97] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h553 hm _s0 v0 v1

private theorem h1001 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-98] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h554 hm _s0 v0 v1

private theorem h1002 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-100] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h556 hm _s0 v0 v1

private theorem h1003 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-101] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h557 hm _s0 v0 v1

private theorem h1004 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,4,95,97,98,100,101] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 98 := fun arg => h996 hm arg
  exact h558 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1005 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,34,95,97,98,100,101] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 98 := fun arg => h996 hm arg
  exact h559 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1006 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,6,95,96,98,100,101] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 98 := fun arg => h996 hm arg
  exact h566 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1007 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,32,95,96,98,100,101] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 98 := fun arg => h996 hm arg
  exact h567 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1008 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,8,95,96,97,100,101] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 98 := fun arg => h996 hm arg
  exact h574 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1009 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,30,95,96,97,100,101] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 98 := fun arg => h996 hm arg
  exact h575 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1010 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,12,95,96,97,98,101] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 98 := fun arg => h996 hm arg
  exact h590 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1011 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,26,95,96,97,98,101] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 98 := fun arg => h996 hm arg
  exact h591 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1012 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,24,95,96,97,98,100] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 98 := fun arg => h996 hm arg
  exact h599 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1013 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-95] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h600 hm _s0 v0 v1

private theorem h1014 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-96] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h601 hm _s0 v0 v1

private theorem h1015 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-97] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h602 hm _s0 v0 v1

private theorem h1016 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-98] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h603 hm _s0 v0 v1

private theorem h1017 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-100] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h605 hm _s0 v0 v1

private theorem h1018 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h858 hm arg)
  have _s1 : p 36 := Classical.byContradiction (fun arg => h861 hm arg)
  exact h608 hm v0 _s0 _s1

private theorem h1019 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h920 hm arg
  exact h622 hm v0 _s0

private theorem h1020 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-25] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h859 hm arg)
  exact h626 hm v0 _s0 v1

private theorem h1021 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h629 hm _s0 _s1 v0

private theorem h1022 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h630 hm _s0 _s1 v0

private theorem h1023 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h631 hm _s0 _s1 v0

private theorem h1024 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h632 hm _s0 _s1 v0

private theorem h1025 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h634 hm _s0 _s1 v0

private theorem h1026 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : ¬p 107 := fun arg => h1025 hm arg
  exact h1020 hm _s0 v0

private theorem h1027 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h1026 hm arg
  exact h15 hm v0 _s0

private theorem h1028 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h1026 hm arg
  exact h162 hm v0 _s0

private theorem h1029 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h1026 hm arg
  exact h305 hm v0 _s0

private theorem h1030 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h1026 hm arg
  exact h385 hm v0 _s0

private theorem h1031 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h1026 hm arg
  exact h465 hm v0 _s0

private theorem h1032 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h1026 hm arg
  exact h545 hm v0 _s0

private theorem h1033 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36] := by
  intro v0 v1
  have _s0 : p 101 := Classical.byContradiction (fun arg => h1018 hm arg)
  exact h637 hm v0 v1 _s0

private theorem h1034 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34] := by
  intro v0 v1
  have _s0 : p 101 := Classical.byContradiction (fun arg => h1018 hm arg)
  exact h645 hm v0 v1 _s0

private theorem h1035 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32] := by
  intro v0 v1
  have _s0 : p 101 := Classical.byContradiction (fun arg => h1018 hm arg)
  exact h653 hm v0 v1 _s0

private theorem h1036 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30] := by
  intro v0 v1
  have _s0 : p 101 := Classical.byContradiction (fun arg => h1018 hm arg)
  exact h661 hm v0 v1 _s0

private theorem h1037 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-3] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h861 hm arg)
  exact h685 hm v0 v1 _s0

private theorem h1038 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h920 hm arg
  exact h699 hm v0 _s0

private theorem h1039 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,4,110,111,112,113] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 113 := fun arg => h1038 hm arg
  exact h701 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1040 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-110] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h703 hm v0 _s0 v1

private theorem h1041 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-111] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h704 hm v0 _s0 v1

private theorem h1042 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-112] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h705 hm v0 _s0 v1

private theorem h1043 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-113] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h706 hm v0 _s0 v1

private theorem h1044 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,6,109,111,112,113] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 113 := fun arg => h1038 hm arg
  exact h708 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1045 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,36,109,111,112,113] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 113 := fun arg => h1038 hm arg
  exact h709 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1046 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,8,109,110,112,113] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 113 := fun arg => h1038 hm arg
  exact h715 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1047 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,34,109,110,112,113] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 113 := fun arg => h1038 hm arg
  exact h716 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1048 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,10,109,110,111,113] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 113 := fun arg => h1038 hm arg
  exact h722 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1049 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,32,109,110,111,113] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 113 := fun arg => h1038 hm arg
  exact h723 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1050 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,12,109,110,111,112] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 113 := fun arg => h1038 hm arg
  exact h729 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1051 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,30,109,110,111,112] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 113 := fun arg => h1038 hm arg
  exact h730 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1052 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-5] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h861 hm arg)
  exact h745 hm v0 v1 _s0

private theorem h1053 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-29] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h859 hm arg)
  exact h757 hm v0 _s0 v1

private theorem h1054 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-116] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h760 hm v0 _s0 v1

private theorem h1055 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-117] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h761 hm v0 _s0 v1

private theorem h1056 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-118] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h762 hm v0 _s0 v1

private theorem h1057 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-119] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h763 hm v0 _s0 v1

private theorem h1058 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-115] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h784 hm _s0 v0 v1

private theorem h1059 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-116] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h785 hm _s0 v0 v1

private theorem h1060 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-117] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h786 hm _s0 v0 v1

private theorem h1061 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-118] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h787 hm _s0 v0 v1

private theorem h1062 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-7] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h861 hm arg)
  exact h790 hm v0 v1 _s0

private theorem h1063 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [123,-31] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h859 hm arg)
  exact h799 hm v0 _s0 v1

private theorem h1064 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-121] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h802 hm v0 _s0 v1

private theorem h1065 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-122] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h803 hm v0 _s0 v1

private theorem h1066 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-123] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h804 hm v0 _s0 v1

private theorem h1067 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-120] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h817 hm _s0 v0 v1

private theorem h1068 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-121] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h818 hm _s0 v0 v1

private theorem h1069 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-122] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h819 hm _s0 v0 v1

private theorem h1070 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124,-9] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h861 hm arg)
  exact h822 hm v0 v1 _s0

private theorem h1071 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [126,-33] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h859 hm arg)
  exact h828 hm v0 _s0 v1

private theorem h1072 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-125] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h831 hm v0 _s0 v1

private theorem h1073 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-126] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h832 hm v0 _s0 v1

private theorem h1074 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-124] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h839 hm _s0 v0 v1

private theorem h1075 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-125] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h840 hm _s0 v0 v1

private theorem h1076 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [127,-11] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h861 hm arg)
  exact h843 hm v0 v1 _s0

private theorem h1077 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128,-35] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h859 hm arg)
  exact h846 hm v0 _s0 v1

private theorem h1078 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-128] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h849 hm v0 _s0 v1

private theorem h1079 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-127] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h852 hm _s0 v0 v1

private theorem h1080 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [129] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h859 hm arg)
  have _s1 : p 36 := Classical.byContradiction (fun arg => h861 hm arg)
  exact h855 hm v0 _s0 _s1

private theorem h1081 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,-11,-128] := by
  intro v0 v1 v2
  have _s0 : ¬p 102 := fun arg => h1021 hm arg
  have _s1 : ¬p 71 := fun arg => h925 hm arg
  have _s2 : ¬p 103 := fun arg => h1022 hm arg
  have _s3 : ¬p 60 := fun arg => h1028 hm arg
  have _s4 : ¬p 69 := fun arg => h923 hm arg
  have _s5 : ¬p 16 := fun arg => h238 hm _s1 v1 arg
  have _s6 : ¬p 64 := fun arg => h174 hm arg _s5
  have _s7 : ¬p 53 := fun arg => h91 hm arg _s5
  have _s8 : p 65 := Classical.byContradiction (fun arg => h895 hm arg v1)
  have _s9 : p 34 := Classical.byContradiction (fun arg => h845 hm v2 arg)
  have _s10 : ¬p 2 := fun arg => h611 hm _s0 arg _s9
  have _s11 : ¬p 61 := fun arg => h164 hm arg _s10
  have _s12 : ¬p 52 := fun arg => h87 hm arg _s10
  have _s13 : ¬p 11 := fun arg => h1078 hm arg v2
  have _s14 : ¬p 4 := fun arg => h614 hm _s2 arg v0
  have _s15 : p 121 := Classical.byContradiction (fun arg => h796 hm arg v1 v0)
  have _s16 : ¬p 62 := fun arg => h167 hm arg _s14
  have _s17 : ¬p 7 := fun arg => h1065 hm arg _s15
  have _s18 : p 63 := Classical.byContradiction (fun arg => h214 hm _s8 _s13 _s3 _s11 _s16 arg _s6)
  have _s19 : p 6 := Classical.byContradiction (fun arg => h170 hm _s18 arg)
  have _s20 : p 54 := Classical.byContradiction (fun arg => h877 hm arg _s19)
  have _s21 : ¬p 20 := fun arg => h232 hm _s4 _s19 arg
  have _s22 : p 51 := Classical.byContradiction (fun arg => h111 hm _s20 _s17 arg _s12 _s7)
  exact h85 hm _s22 _s21

private theorem h1082 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11,-128] := by
  intro v0 v1
  have _s0 : ¬p 102 := fun arg => h1021 hm arg
  have _s1 : ¬p 71 := fun arg => h925 hm arg
  have _s2 : ¬p 70 := fun arg => h924 hm arg
  have _s3 : ¬p 60 := fun arg => h1028 hm arg
  have _s4 : ¬p 68 := fun arg => h922 hm arg
  have _s5 : p 34 := Classical.byContradiction (fun arg => h845 hm v1 arg)
  have _s6 : ¬p 2 := fun arg => h611 hm _s0 arg _s5
  have _s7 : ¬p 61 := fun arg => h164 hm arg _s6
  have _s8 : ¬p 56 := fun arg => h119 hm arg _s6
  have _s9 : ¬p 11 := fun arg => h1078 hm arg v1
  have _s10 : p 65 := Classical.byContradiction (fun arg => h895 hm arg v0)
  have _s11 : ¬p 16 := fun arg => h238 hm _s1 v0 arg
  have _s12 : p 124 := Classical.byContradiction (fun arg => h825 hm arg v0 _s5)
  have _s13 : ¬p 58 := fun arg => h126 hm arg _s11
  have _s14 : ¬p 64 := fun arg => h174 hm arg _s11
  have _s15 : ¬p 9 := fun arg => h1072 hm arg _s12
  have _s16 : ¬p 32 := fun arg => h1081 hm arg v0 v1
  have _s17 : ¬p 125 := fun arg => h827 hm arg _s16
  have _s18 : p 123 := Classical.byContradiction (fun arg => h833 hm _s12 _s9 arg _s17)
  have _s19 : p 8 := Classical.byContradiction (fun arg => h820 hm _s18 arg)
  have _s20 : p 59 := Classical.byContradiction (fun arg => h885 hm arg _s19)
  have _s21 : ¬p 18 := fun arg => h235 hm _s2 _s19 arg
  have _s22 : ¬p 57 := fun arg => h123 hm arg _s21
  have _s23 : ¬p 63 := fun arg => h171 hm arg _s21
  have _s24 : p 55 := Classical.byContradiction (fun arg => h155 hm _s20 _s15 arg _s8 _s22 _s13)
  have _s25 : p 62 := Classical.byContradiction (fun arg => h214 hm _s10 _s9 _s3 _s7 arg _s23 _s14)
  have _s26 : p 22 := Classical.byContradiction (fun arg => h117 hm _s24 arg)
  have _s27 : p 4 := Classical.byContradiction (fun arg => h167 hm _s25 arg)
  exact h229 hm _s4 _s27 _s26

private theorem h1083 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,64,65,-128] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 102 := fun arg => h1021 hm arg
  have _s1 : ¬p 60 := fun arg => h1028 hm arg
  have _s2 : ¬p 69 := fun arg => h923 hm arg
  have _s3 : ¬p 10 := fun arg => h1082 hm arg v3
  have _s4 : ¬p 126 := fun arg => h841 hm arg _s3
  have _s5 : p 35 := Classical.byContradiction (fun arg => h851 hm v3 arg _s4)
  have _s6 : ¬p 100 := fun arg => h1003 hm _s5 arg
  have _s7 : ¬p 22 := fun arg => h997 hm _s6 arg
  have _s8 : ¬p 55 := fun arg => h117 hm arg _s7
  have _s9 : ¬p 65 := fun arg => h176 hm arg _s3
  have _s10 : ¬p 43 := fun arg => h39 hm arg _s3
  have _s11 : p 34 := Classical.byContradiction (fun arg => h845 hm v3 arg)
  have _s12 : ¬p 2 := fun arg => h611 hm _s0 arg _s11
  have _s13 : ¬p 61 := fun arg => h164 hm arg _s12
  have _s14 : ¬p 56 := fun arg => h119 hm arg _s12
  have _s15 : ¬p 39 := fun arg => h27 hm arg _s12
  have _s16 : p 20 := Classical.byContradiction (fun arg => h168 hm v0 arg)
  have _s17 : p 5 := Classical.byContradiction (fun arg => h193 hm v0 arg _s1 _s13 v1 v2 _s9)
  have _s18 : ¬p 6 := fun arg => h232 hm _s2 arg _s16
  have _s19 : ¬p 40 := fun arg => h31 hm arg _s17
  have _s20 : ¬p 48 := fun arg => h874 hm _s17 arg
  have _s21 : ¬p 41 := fun arg => h33 hm arg _s18
  have _s22 : ¬p 58 := fun arg => h125 hm arg _s18
  have _s23 : ¬p 18 := fun arg => h870 hm _s20 arg
  have _s24 : p 42 := Classical.byContradiction (fun arg => h864 hm _s15 _s19 _s21 arg _s10)
  have _s25 : ¬p 57 := fun arg => h123 hm arg _s23
  have _s26 : p 8 := Classical.byContradiction (fun arg => h36 hm _s24 arg)
  have _s27 : ¬p 9 := fun arg => h37 hm _s24 arg
  have _s28 : ¬p 59 := fun arg => h155 hm arg _s27 _s8 _s14 _s25 _s22
  exact h885 hm _s28 _s26

private theorem h1084 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21,43,63,-128] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 102 := fun arg => h1021 hm arg
  have _s1 : ¬p 69 := fun arg => h923 hm arg
  have _s2 : ¬p 10 := fun arg => h1082 hm arg v3
  have _s3 : ¬p 43 := fun arg => h39 hm arg _s2
  have _s4 : p 34 := Classical.byContradiction (fun arg => h845 hm v3 arg)
  have _s5 : ¬p 2 := fun arg => h611 hm _s0 arg _s4
  have _s6 : ¬p 39 := fun arg => h27 hm arg _s5
  have _s7 : ¬p 6 := fun arg => h232 hm _s1 arg v0
  have _s8 : ¬p 4 := fun arg => h169 hm v2 arg v0
  have _s9 : ¬p 41 := fun arg => h33 hm arg _s7
  have _s10 : ¬p 40 := fun arg => h30 hm arg _s8
  exact h864 hm _s6 _s10 _s9 v1 _s3

private theorem h1085 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,49,50] := by
  intro v0 v1 v2
  have _s0 : p 4 := Classical.byContradiction (fun arg => h30 hm v0 arg)
  have _s1 : ¬p 5 := fun arg => h31 hm v0 arg
  have _s2 : p 50 := Classical.byContradiction (fun arg => h871 hm arg _s0)
  exact h80 hm _s2 _s1 v1 v2

private theorem h1086 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,121,122] := by
  intro v0 v1 v2
  have _s0 : ¬p 104 := fun arg => h1023 hm arg
  have _s1 : p 6 := Classical.byContradiction (fun arg => h33 hm v0 arg)
  have _s2 : ¬p 7 := fun arg => h34 hm v0 arg
  have _s3 : ¬p 30 := fun arg => h617 hm _s0 _s1 arg
  have _s4 : p 119 := Classical.byContradiction (fun arg => h1062 hm arg _s1)
  have _s5 : ¬p 122 := fun arg => h798 hm arg _s3
  exact h800 hm _s4 _s2 v1 v2 _s5

private theorem h1087 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9,111,-128] := by
  intro v0 v1 v2
  have _s0 : ¬p 102 := fun arg => h1021 hm arg
  have _s1 : ¬p 10 := fun arg => h1082 hm arg v2
  have _s2 : ¬p 121 := fun arg => h794 hm arg _s1
  have _s3 : ¬p 112 := fun arg => h695 hm arg _s1
  have _s4 : ¬p 43 := fun arg => h39 hm arg _s1
  have _s5 : p 34 := Classical.byContradiction (fun arg => h845 hm v2 arg)
  have _s6 : ¬p 2 := fun arg => h611 hm _s0 arg _s5
  have _s7 : ¬p 108 := fun arg => h683 hm arg _s6
  have _s8 : ¬p 39 := fun arg => h27 hm arg _s6
  have _s9 : ¬p 42 := fun arg => h36 hm arg v0
  have _s10 : ¬p 111 := fun arg => h692 hm arg v0
  have _s11 : ¬p 120 := fun arg => h791 hm arg v0
  have _s12 : ¬p 41 := fun arg => h1086 hm arg _s11 _s2
  have _s13 : p 40 := Classical.byContradiction (fun arg => h864 hm _s8 arg _s12 _s9 _s4)
  have _s14 : p 4 := Classical.byContradiction (fun arg => h30 hm _s13 arg)
  have _s15 : ¬p 5 := fun arg => h31 hm _s13 arg
  have _s16 : p 109 := Classical.byContradiction (fun arg => h688 hm arg _s14 _s5)
  exact h1044 hm _s16 _s15 _s7 v1 _s10 _s3

private theorem h1088 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [126,-128] := by
  intro v0 v1
  have _s0 : ¬p 102 := fun arg => h1021 hm arg
  have _s1 : ¬p 70 := fun arg => h924 hm arg
  have _s2 : ¬p 10 := fun arg => h1082 hm arg v1
  have _s3 : ¬p 126 := fun arg => h841 hm arg _s2
  have _s4 : p 35 := Classical.byContradiction (fun arg => h851 hm v1 arg _s3)
  have _s5 : ¬p 124 := fun arg => h823 hm arg _s2
  have _s6 : ¬p 43 := fun arg => h39 hm arg _s2
  have _s7 : p 34 := Classical.byContradiction (fun arg => h845 hm v1 arg)
  have _s8 : ¬p 2 := fun arg => h611 hm _s0 arg _s7
  have _s9 : ¬p 49 := fun arg => h66 hm arg _s8
  have _s10 : ¬p 39 := fun arg => h27 hm arg _s8
  have _s11 : ¬p 32 := fun arg => h1071 hm v0 arg
  have _s12 : ¬p 110 := fun arg => h690 hm arg _s11
  have _s13 : p 8 := Classical.byContradiction (fun arg => h1087 hm arg _s12 v1)
  have _s14 : ¬p 18 := fun arg => h235 hm _s1 _s13 arg
  have _s15 : p 123 := Classical.byContradiction (fun arg => h1070 hm arg _s13)
  have _s16 : ¬p 48 := fun arg => h64 hm arg _s14
  have _s17 : p 9 := Classical.byContradiction (fun arg => h829 hm _s15 arg _s5 v0)
  have _s18 : ¬p 40 := fun arg => h1085 hm arg _s16 _s9
  have _s19 : ¬p 42 := fun arg => h37 hm arg _s17
  have _s20 : ¬p 119 := fun arg => h807 hm _s17 _s4 arg
  have _s21 : p 41 := Classical.byContradiction (fun arg => h864 hm _s10 _s18 arg _s19 _s6)
  have _s22 : ¬p 6 := fun arg => h1062 hm _s20 arg
  exact h33 hm _s21 _s22

private theorem h1089 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-128] := by
  intro v0 v1
  have _s0 : ¬p 102 := fun arg => h1021 hm arg
  have _s1 : ¬p 103 := fun arg => h1022 hm arg
  have _s2 : p 125 := Classical.byContradiction (fun arg => h1088 hm arg v1)
  have _s3 : p 32 := Classical.byContradiction (fun arg => h827 hm _s2 arg)
  have _s4 : ¬p 4 := fun arg => h614 hm _s1 arg _s3
  have _s5 : ¬p 40 := fun arg => h30 hm arg _s4
  have _s6 : ¬p 9 := fun arg => h1073 hm arg _s2
  have _s7 : ¬p 10 := fun arg => h1082 hm arg v1
  have _s8 : ¬p 121 := fun arg => h794 hm arg _s7
  have _s9 : ¬p 43 := fun arg => h39 hm arg _s7
  have _s10 : p 34 := Classical.byContradiction (fun arg => h845 hm v1 arg)
  have _s11 : ¬p 2 := fun arg => h611 hm _s0 arg _s10
  have _s12 : ¬p 39 := fun arg => h27 hm arg _s11
  have _s13 : ¬p 8 := fun arg => h38 hm v0 arg _s6
  have _s14 : p 41 := Classical.byContradiction (fun arg => h864 hm _s12 _s5 arg v0 _s9)
  have _s15 : ¬p 120 := fun arg => h791 hm arg _s13
  exact h1086 hm _s14 _s15 _s8

private theorem h1090 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128] := by
  intro v0
  have _s0 : ¬p 102 := fun arg => h1021 hm arg
  have _s1 : ¬p 103 := fun arg => h1022 hm arg
  have _s2 : ¬p 70 := fun arg => h924 hm arg
  have _s3 : ¬p 60 := fun arg => h1028 hm arg
  have _s4 : p 34 := Classical.byContradiction (fun arg => h845 hm v0 arg)
  have _s5 : ¬p 2 := fun arg => h611 hm _s0 arg _s4
  have _s6 : ¬p 56 := fun arg => h119 hm arg _s5
  have _s7 : ¬p 61 := fun arg => h164 hm arg _s5
  have _s8 : ¬p 10 := fun arg => h1082 hm arg v0
  have _s9 : ¬p 65 := fun arg => h176 hm arg _s8
  have _s10 : ¬p 126 := fun arg => h841 hm arg _s8
  have _s11 : p 35 := Classical.byContradiction (fun arg => h851 hm v0 arg _s10)
  have _s12 : ¬p 100 := fun arg => h1003 hm _s11 arg
  have _s13 : ¬p 22 := fun arg => h997 hm _s12 arg
  have _s14 : ¬p 55 := fun arg => h117 hm arg _s13
  have _s15 : p 125 := Classical.byContradiction (fun arg => h1088 hm arg v0)
  have _s16 : p 32 := Classical.byContradiction (fun arg => h827 hm _s15 arg)
  have _s17 : ¬p 9 := fun arg => h1073 hm arg _s15
  have _s18 : ¬p 4 := fun arg => h614 hm _s1 arg _s16
  have _s19 : ¬p 57 := fun arg => h122 hm arg _s18
  have _s20 : ¬p 62 := fun arg => h167 hm arg _s18
  have _s21 : p 42 := Classical.byContradiction (fun arg => h1089 hm arg v0)
  have _s22 : p 8 := Classical.byContradiction (fun arg => h36 hm _s21 arg)
  have _s23 : p 59 := Classical.byContradiction (fun arg => h885 hm arg _s22)
  have _s24 : ¬p 18 := fun arg => h235 hm _s2 _s22 arg
  have _s25 : p 58 := Classical.byContradiction (fun arg => h155 hm _s23 _s17 _s14 _s6 _s19 arg)
  have _s26 : ¬p 63 := fun arg => h171 hm arg _s24
  have _s27 : p 16 := Classical.byContradiction (fun arg => h126 hm _s25 arg)
  have _s28 : ¬p 64 := fun arg => h207 hm arg _s17 _s3 _s7 _s20 _s26 _s9
  exact h175 hm _s28 _s22 _s27

private theorem h1091 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : ¬p 127 := fun arg => h1090 hm arg
  exact h1077 hm _s0 v0

private theorem h1092 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1091 hm arg
  exact h20 hm v0 _s0

private theorem h1093 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1091 hm arg
  exact h530 hm v0 _s0

private theorem h1094 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1091 hm arg
  exact h687 hm v0 _s0

private theorem h1095 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1091 hm arg
  exact h747 hm v0 _s0

private theorem h1096 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1091 hm arg
  exact h792 hm v0 _s0

private theorem h1097 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1091 hm arg
  exact h824 hm v0 _s0

private theorem h1098 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : ¬p 105 := fun arg => h1024 hm arg
  have _s1 : ¬p 124 := fun arg => h1097 hm arg
  have _s2 : ¬p 103 := fun arg => h1022 hm arg
  have _s3 : ¬p 115 := fun arg => h1095 hm arg
  have _s4 : ¬p 71 := fun arg => h925 hm arg
  have _s5 : ¬p 104 := fun arg => h1023 hm arg
  have _s6 : ¬p 109 := fun arg => h1094 hm arg
  have _s7 : p 8 := Classical.byContradiction (fun arg => h36 hm v0 arg)
  have _s8 : ¬p 9 := fun arg => h37 hm v0 arg
  have _s9 : ¬p 28 := fun arg => h620 hm _s0 _s7 arg
  have _s10 : p 123 := Classical.byContradiction (fun arg => h1070 hm arg _s7)
  have _s11 : ¬p 112 := fun arg => h696 hm arg _s9
  have _s12 : ¬p 118 := fun arg => h756 hm arg _s9
  have _s13 : p 125 := Classical.byContradiction (fun arg => h829 hm _s10 _s8 _s1 arg)
  have _s14 : p 32 := Classical.byContradiction (fun arg => h827 hm _s13 arg)
  have _s15 : ¬p 4 := fun arg => h614 hm _s2 arg _s14
  have _s16 : p 116 := Classical.byContradiction (fun arg => h751 hm arg _s7 _s14)
  have _s17 : ¬p 114 := fun arg => h743 hm arg _s15
  have _s18 : p 117 := Classical.byContradiction (fun arg => h770 hm _s16 _s8 _s17 _s3 arg _s12)
  have _s19 : p 10 := Classical.byContradiction (fun arg => h752 hm _s18 arg)
  have _s20 : p 30 := Classical.byContradiction (fun arg => h753 hm _s18 arg)
  have _s21 : ¬p 16 := fun arg => h238 hm _s4 _s19 arg
  have _s22 : ¬p 6 := fun arg => h617 hm _s5 arg _s20
  have _s23 : p 111 := Classical.byContradiction (fun arg => h694 hm arg _s7 _s20)
  have _s24 : ¬p 46 := fun arg => h52 hm arg _s21
  have _s25 : ¬p 110 := fun arg => h689 hm arg _s22
  have _s26 : ¬p 3 := fun arg => h1042 hm arg _s23
  have _s27 : ¬p 47 := fun arg => h60 hm arg _s26 _s24
  have _s28 : p 108 := Classical.byContradiction (fun arg => h1048 hm _s23 _s8 arg _s6 _s25 _s11)
  have _s29 : ¬p 2 := fun arg => h867 hm _s27 arg
  exact h683 hm _s28 _s29

private theorem h1099 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,42,44] := by
  intro v0 v1 v2
  have _s0 : ¬p 109 := fun arg => h1094 hm arg
  have _s1 : ¬p 70 := fun arg => h924 hm arg
  have _s2 : ¬p 71 := fun arg => h925 hm arg
  have _s3 : ¬p 42 := fun arg => h1098 hm arg
  have _s4 : p 39 := Classical.byContradiction (fun arg => h864 hm arg v0 v1 _s3 v2)
  have _s5 : p 2 := Classical.byContradiction (fun arg => h27 hm _s4 arg)
  have _s6 : ¬p 3 := fun arg => h28 hm _s4 arg
  have _s7 : p 47 := Classical.byContradiction (fun arg => h867 hm arg _s5)
  have _s8 : p 108 := Classical.byContradiction (fun arg => h1037 hm arg _s5)
  have _s9 : p 46 := Classical.byContradiction (fun arg => h60 hm _s7 _s6 arg)
  have _s10 : p 16 := Classical.byContradiction (fun arg => h52 hm _s9 arg)
  have _s11 : ¬p 10 := fun arg => h238 hm _s2 arg _s10
  have _s12 : p 49 := Classical.byContradiction (fun arg => h68 hm arg _s5 _s10)
  have _s13 : ¬p 112 := fun arg => h695 hm arg _s11
  have _s14 : ¬p 5 := fun arg => h875 hm arg _s12
  have _s15 : ¬p 4 := fun arg => h32 hm v0 arg _s14
  have _s16 : ¬p 50 := fun arg => h69 hm arg _s15
  have _s17 : p 48 := Classical.byContradiction (fun arg => h76 hm _s12 _s6 arg _s16)
  have _s18 : p 18 := Classical.byContradiction (fun arg => h64 hm _s17 arg)
  have _s19 : ¬p 8 := fun arg => h235 hm _s1 arg _s18
  have _s20 : p 52 := Classical.byContradiction (fun arg => h89 hm arg _s5 _s18)
  have _s21 : ¬p 111 := fun arg => h692 hm arg _s19
  have _s22 : ¬p 7 := fun arg => h882 hm arg _s20
  have _s23 : p 110 := Classical.byContradiction (fun arg => h1039 hm _s8 _s6 _s0 arg _s21 _s13)
  have _s24 : ¬p 6 := fun arg => h35 hm v1 arg _s22
  exact h689 hm _s23 _s24

private theorem h1100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-41] := by
  intro v0 v1
  have _s0 : ¬p 103 := fun arg => h1022 hm arg
  have _s1 : ¬p 71 := fun arg => h925 hm arg
  have _s2 : ¬p 109 := fun arg => h1094 hm arg
  have _s3 : ¬p 115 := fun arg => h1095 hm arg
  have _s4 : ¬p 105 := fun arg => h1024 hm arg
  have _s5 : p 4 := Classical.byContradiction (fun arg => h30 hm v1 arg)
  have _s6 : ¬p 32 := fun arg => h614 hm _s0 _s5 arg
  have _s7 : ¬p 116 := fun arg => h750 hm arg _s6
  have _s8 : ¬p 110 := fun arg => h690 hm arg _s6
  have _s9 : p 114 := Classical.byContradiction (fun arg => h1052 hm arg _s5)
  have _s10 : ¬p 5 := fun arg => h31 hm v1 arg
  have _s11 : p 2 := Classical.byContradiction (fun arg => h27 hm v0 arg)
  have _s12 : ¬p 3 := fun arg => h28 hm v0 arg
  have _s13 : p 47 := Classical.byContradiction (fun arg => h867 hm arg _s11)
  have _s14 : p 108 := Classical.byContradiction (fun arg => h1037 hm arg _s11)
  have _s15 : p 46 := Classical.byContradiction (fun arg => h60 hm _s13 _s12 arg)
  have _s16 : p 16 := Classical.byContradiction (fun arg => h52 hm _s15 arg)
  have _s17 : ¬p 10 := fun arg => h238 hm _s1 arg _s16
  have _s18 : ¬p 112 := fun arg => h695 hm arg _s17
  have _s19 : ¬p 117 := fun arg => h752 hm arg _s17
  have _s20 : p 111 := Classical.byContradiction (fun arg => h1039 hm _s14 _s12 _s2 _s8 arg _s18)
  have _s21 : p 118 := Classical.byContradiction (fun arg => h758 hm _s9 _s10 _s3 _s7 _s19 arg)
  have _s22 : p 8 := Classical.byContradiction (fun arg => h692 hm _s20 arg)
  have _s23 : p 28 := Classical.byContradiction (fun arg => h756 hm _s21 arg)
  exact h620 hm _s4 _s22 _s23

private theorem h1101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29,-41] := by
  intro v0 v1
  have _s0 : ¬p 68 := fun arg => h922 hm arg
  have _s1 : ¬p 103 := fun arg => h1022 hm arg
  have _s2 : ¬p 99 := fun arg => h1032 hm arg
  have _s3 : ¬p 94 := fun arg => h1093 hm arg
  have _s4 : ¬p 115 := fun arg => h1095 hm arg
  have _s5 : p 4 := Classical.byContradiction (fun arg => h30 hm v1 arg)
  have _s6 : ¬p 32 := fun arg => h614 hm _s1 _s5 arg
  have _s7 : ¬p 116 := fun arg => h750 hm arg _s6
  have _s8 : ¬p 95 := fun arg => h533 hm arg _s6
  have _s9 : ¬p 22 := fun arg => h229 hm _s0 _s5 arg
  have _s10 : ¬p 100 := fun arg => h548 hm arg _s9
  have _s11 : p 114 := Classical.byContradiction (fun arg => h1052 hm arg _s5)
  have _s12 : ¬p 5 := fun arg => h31 hm v1 arg
  have _s13 : ¬p 97 := fun arg => h539 hm arg v0
  have _s14 : ¬p 118 := fun arg => h756 hm arg v0
  have _s15 : ¬p 96 := fun arg => h1006 hm arg _s12 _s3 _s8 _s13 _s2 _s10
  have _s16 : p 117 := Classical.byContradiction (fun arg => h758 hm _s11 _s12 _s4 _s7 arg _s14)
  have _s17 : ¬p 30 := fun arg => h537 hm _s15 _s5 arg
  exact h753 hm _s16 _s17

private theorem h1102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,-5,44] := by
  intro v0 v1 v2
  have _s0 : ¬p 103 := fun arg => h1022 hm arg
  have _s1 : ¬p 104 := fun arg => h1023 hm arg
  have _s2 : ¬p 120 := fun arg => h1096 hm arg
  have _s3 : ¬p 32 := fun arg => h614 hm _s0 v1 arg
  have _s4 : ¬p 121 := fun arg => h795 hm arg _s3
  have _s5 : p 114 := Classical.byContradiction (fun arg => h1052 hm arg v1)
  have _s6 : p 10 := Classical.byContradiction (fun arg => h752 hm v0 arg)
  have _s7 : p 30 := Classical.byContradiction (fun arg => h753 hm v0 arg)
  have _s8 : p 11 := Classical.byContradiction (fun arg => h41 hm v2 _s6 arg)
  have _s9 : ¬p 6 := fun arg => h617 hm _s1 arg _s7
  have _s10 : p 122 := Classical.byContradiction (fun arg => h1063 hm arg _s7)
  have _s11 : ¬p 31 := fun arg => h778 hm _s8 arg _s5
  have _s12 : ¬p 119 := fun arg => h788 hm arg _s9
  exact h816 hm _s10 _s11 _s12 _s2 _s4

private theorem h1103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,-41] := by
  intro v0 v1
  have _s0 : ¬p 68 := fun arg => h922 hm arg
  have _s1 : ¬p 103 := fun arg => h1022 hm arg
  have _s2 : ¬p 104 := fun arg => h1023 hm arg
  have _s3 : ¬p 99 := fun arg => h1032 hm arg
  have _s4 : ¬p 94 := fun arg => h1093 hm arg
  have _s5 : p 4 := Classical.byContradiction (fun arg => h30 hm v1 arg)
  have _s6 : ¬p 32 := fun arg => h614 hm _s1 _s5 arg
  have _s7 : ¬p 95 := fun arg => h533 hm arg _s6
  have _s8 : ¬p 22 := fun arg => h229 hm _s0 _s5 arg
  have _s9 : ¬p 100 := fun arg => h548 hm arg _s8
  have _s10 : ¬p 5 := fun arg => h31 hm v1 arg
  have _s11 : ¬p 6 := fun arg => h617 hm _s2 arg v0
  have _s12 : p 96 := Classical.byContradiction (fun arg => h537 hm arg _s5 v0)
  have _s13 : ¬p 97 := fun arg => h538 hm arg _s11
  exact h1006 hm _s12 _s10 _s4 _s7 _s13 _s3 _s9

private theorem h1104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,44] := by
  intro v0 v1
  have _s0 : ¬p 68 := fun arg => h922 hm arg
  have _s1 : ¬p 103 := fun arg => h1022 hm arg
  have _s2 : ¬p 105 := fun arg => h1024 hm arg
  have _s3 : ¬p 91 := fun arg => h1031 hm arg
  have _s4 : ¬p 99 := fun arg => h1032 hm arg
  have _s5 : ¬p 94 := fun arg => h1093 hm arg
  have _s6 : ¬p 60 := fun arg => h1028 hm arg
  have _s7 : p 4 := Classical.byContradiction (fun arg => h30 hm v0 arg)
  have _s8 : ¬p 5 := fun arg => h31 hm v0 arg
  have _s9 : ¬p 22 := fun arg => h229 hm _s0 _s7 arg
  have _s10 : ¬p 32 := fun arg => h614 hm _s1 _s7 arg
  have _s11 : p 114 := Classical.byContradiction (fun arg => h1052 hm arg _s7)
  have _s12 : ¬p 61 := fun arg => h165 hm arg _s9
  have _s13 : ¬p 92 := fun arg => h468 hm arg _s9
  have _s14 : ¬p 100 := fun arg => h548 hm arg _s9
  have _s15 : ¬p 87 := fun arg => h453 hm arg _s10
  have _s16 : ¬p 95 := fun arg => h533 hm arg _s10
  have _s17 : ¬p 29 := fun arg => h1058 hm arg _s11
  have _s18 : p 28 := Classical.byContradiction (fun arg => h1101 hm arg v0)
  have _s19 : ¬p 8 := fun arg => h620 hm _s2 arg _s18
  have _s20 : p 89 := Classical.byContradiction (fun arg => h460 hm arg _s7 _s18)
  have _s21 : ¬p 64 := fun arg => h173 hm arg _s19
  have _s22 : ¬p 30 := fun arg => h1103 hm arg v0
  have _s23 : ¬p 88 := fun arg => h456 hm arg _s22
  have _s24 : ¬p 96 := fun arg => h536 hm arg _s22
  have _s25 : p 93 := Classical.byContradiction (fun arg => h983 hm _s20 _s8 _s15 _s23 _s3 _s13 arg)
  have _s26 : ¬p 97 := fun arg => h1009 hm arg _s17 _s5 _s16 _s24 _s4 _s14
  have _s27 : p 20 := Classical.byContradiction (fun arg => h471 hm _s25 arg)
  have _s28 : ¬p 6 := fun arg => h540 hm _s26 arg _s18
  have _s29 : p 62 := Classical.byContradiction (fun arg => h169 hm arg _s7 _s27)
  have _s30 : ¬p 63 := fun arg => h170 hm arg _s28
  have _s31 : ¬p 11 := fun arg => h903 hm arg _s29
  have _s32 : p 65 := Classical.byContradiction (fun arg => h193 hm _s29 _s8 _s6 _s12 _s30 _s21 arg)
  have _s33 : ¬p 10 := fun arg => h41 hm v1 arg _s31
  exact h176 hm _s32 _s33

private theorem h1105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,44] := by
  intro v0 v1
  have _s0 : ¬p 71 := fun arg => h925 hm arg
  have _s1 : ¬p 69 := fun arg => h923 hm arg
  have _s2 : ¬p 120 := fun arg => h1096 hm arg
  have _s3 : p 41 := Classical.byContradiction (fun arg => h1099 hm v0 arg v1)
  have _s4 : p 6 := Classical.byContradiction (fun arg => h33 hm _s3 arg)
  have _s5 : ¬p 7 := fun arg => h34 hm _s3 arg
  have _s6 : p 121 := Classical.byContradiction (fun arg => h1086 hm _s3 _s2 arg)
  have _s7 : p 54 := Classical.byContradiction (fun arg => h877 hm arg _s4)
  have _s8 : ¬p 20 := fun arg => h232 hm _s1 _s4 arg
  have _s9 : p 10 := Classical.byContradiction (fun arg => h794 hm _s6 arg)
  have _s10 : ¬p 51 := fun arg => h85 hm arg _s8
  have _s11 : p 11 := Classical.byContradiction (fun arg => h41 hm v1 _s9 arg)
  have _s12 : ¬p 16 := fun arg => h238 hm _s0 _s9 arg
  have _s13 : ¬p 63 := fun arg => h904 hm _s11 arg
  have _s14 : ¬p 53 := fun arg => h91 hm arg _s12
  have _s15 : ¬p 18 := fun arg => h172 hm _s13 _s4 arg
  have _s16 : p 52 := Classical.byContradiction (fun arg => h111 hm _s7 _s5 _s10 arg _s14)
  exact h88 hm _s16 _s15

private theorem h1106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h1104 hm arg v0
  exact h1105 hm _s0 v0

private theorem h1107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 43 := Classical.byContradiction (fun arg => h1106 hm arg)
  exact h39 hm _s0 v0

private theorem h1108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 43 := Classical.byContradiction (fun arg => h1106 hm arg)
  exact h40 hm _s0 v0

private theorem h1109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1107 hm arg)
  exact h895 hm v0 _s0

private theorem h1110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1107 hm arg)
  have _s1 : ¬p 71 := fun arg => h925 hm arg
  exact h238 hm _s1 _s0 v0

private theorem h1111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [127] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1107 hm arg)
  exact h1076 hm v0 _s0

private theorem h1112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 126 := Classical.byContradiction (fun arg => h1111 hm arg)
  have _s1 : ¬p 11 := fun arg => h1108 hm arg
  have _s2 : ¬p 127 := fun arg => h1090 hm arg
  exact h847 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h1112 hm)

theorem decoded : (numeric data).relabel (decode 6 11) = specification 6 11 [] := by rfl

theorem covered : (specification 6 11 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 6 11) unsat

#print axioms covered

end Green28R06.Pair06x11

