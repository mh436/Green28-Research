import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair06x10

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
   [16],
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
   [37,38,39,40,41,42,43],
   [-44,1],
   [-44,15],
   [44,-1,-15],
   [-44,2]]

private def chunk2 : List (List Int) :=
  [[-44,16],
   [-45,1],
   [-45,17],
   [45,-1,-17],
   [-46,3],
   [-46,15],
   [46,-3,-15],
   [-45,2,46],
   [-45,18,46],
   [-2,-18,-46],
   [-46,4,45],
   [-46,16,45],
   [-4,-16,-45],
   [-47,1],
   [-47,19],
   [47,-1,-19],
   [-48,3],
   [-48,17],
   [48,-3,-17],
   [-49,5],
   [-49,15],
   [49,-5,-15],
   [-47,2,48,49],
   [-47,20,48,49]]

private def chunk3 : List (List Int) :=
  [[-2,-20,-48],
   [-2,-20,-49],
   [-48,4,47,49],
   [-48,18,47,49],
   [-4,-18,-47],
   [-4,-18,-49],
   [-49,6,47,48],
   [-49,16,47,48],
   [-6,-16,-47],
   [-6,-16,-48],
   [-50,1],
   [-50,21],
   [50,-1,-21],
   [-51,3],
   [-51,19],
   [51,-3,-19],
   [-52,5],
   [-52,17],
   [52,-5,-17],
   [-53,7],
   [-53,15],
   [53,-7,-15],
   [-50,2,51,52,53],
   [-50,22,51,52,53]]

private def chunk4 : List (List Int) :=
  [[-2,-22,-51],
   [-2,-22,-52],
   [-2,-22,-53],
   [-51,4,50,52,53],
   [-51,20,50,52,53],
   [-4,-20,-50],
   [-4,-20,-52],
   [-4,-20,-53],
   [-52,6,50,51,53],
   [-52,18,50,51,53],
   [-6,-18,-50],
   [-6,-18,-51],
   [-6,-18,-53],
   [-53,8,50,51,52],
   [-53,16,50,51,52],
   [-8,-16,-50],
   [-8,-16,-51],
   [-8,-16,-52],
   [-54,1],
   [-54,23],
   [54,-1,-23],
   [-55,3],
   [-55,21],
   [55,-3,-21]]

private def chunk5 : List (List Int) :=
  [[-56,5],
   [-56,19],
   [56,-5,-19],
   [-57,7],
   [-57,17],
   [57,-7,-17],
   [-58,9],
   [-58,15],
   [58,-9,-15],
   [-54,2,55,56,57,58],
   [-54,24,55,56,57,58],
   [-2,-24,-55],
   [-2,-24,-56],
   [-2,-24,-57],
   [-2,-24,-58],
   [-55,4,54,56,57,58],
   [-55,22,54,56,57,58],
   [-4,-22,-54],
   [-4,-22,-56],
   [-4,-22,-57],
   [-4,-22,-58],
   [-56,6,54,55,57,58],
   [-56,20,54,55,57,58],
   [-6,-20,-54]]

private def chunk6 : List (List Int) :=
  [[-6,-20,-55],
   [-6,-20,-57],
   [-6,-20,-58],
   [-57,8,54,55,56,58],
   [-57,18,54,55,56,58],
   [-8,-18,-54],
   [-8,-18,-55],
   [-8,-18,-56],
   [-8,-18,-58],
   [-58,10,54,55,56,57],
   [-58,16,54,55,56,57],
   [-10,-16,-54],
   [-10,-16,-55],
   [-10,-16,-56],
   [-10,-16,-57],
   [-59,1],
   [-59,25],
   [59,-1,-25],
   [-60,3],
   [-60,23],
   [60,-3,-23],
   [-61,5],
   [-61,21],
   [61,-5,-21]]

private def chunk7 : List (List Int) :=
  [[-62,7],
   [-62,19],
   [62,-7,-19],
   [-63,9],
   [-63,17],
   [63,-9,-17],
   [-64,11],
   [-64,15],
   [64,-11,-15],
   [-59,2,60,61,62,63,64],
   [-59,26,60,61,62,63,64],
   [-2,-26,-60],
   [-2,-26,-61],
   [-2,-26,-62],
   [-2,-26,-63],
   [-2,-26,-64],
   [-60,4,59,61,62,63,64],
   [-60,24,59,61,62,63,64],
   [-4,-24,-59],
   [-4,-24,-61],
   [-4,-24,-62],
   [-4,-24,-63],
   [-4,-24,-64],
   [-61,6,59,60,62,63,64]]

private def chunk8 : List (List Int) :=
  [[-61,22,59,60,62,63,64],
   [-6,-22,-59],
   [-6,-22,-60],
   [-6,-22,-62],
   [-6,-22,-63],
   [-6,-22,-64],
   [-62,8,59,60,61,63,64],
   [-62,20,59,60,61,63,64],
   [-8,-20,-59],
   [-8,-20,-60],
   [-8,-20,-61],
   [-8,-20,-63],
   [-8,-20,-64],
   [-63,10,59,60,61,62,64],
   [-63,18,59,60,61,62,64],
   [-10,-18,-59],
   [-10,-18,-60],
   [-10,-18,-61],
   [-10,-18,-62],
   [-10,-18,-64],
   [-64,12,59,60,61,62,63],
   [-64,16,59,60,61,62,63],
   [-12,-16,-59],
   [-12,-16,-60]]

private def chunk9 : List (List Int) :=
  [[-12,-16,-61],
   [-12,-16,-62],
   [-12,-16,-63],
   [-65,1],
   [-65,27],
   [65,-1,-27],
   [-66,3],
   [-66,25],
   [66,-3,-25],
   [-67,5],
   [-67,23],
   [67,-5,-23],
   [-68,7],
   [-68,21],
   [68,-7,-21],
   [-69,9],
   [-69,19],
   [69,-9,-19],
   [-70,11],
   [-70,17],
   [70,-11,-17],
   [-71,13],
   [-71,15],
   [71,-13,-15]]

private def chunk10 : List (List Int) :=
  [[-65,2,66,67,68,69,70,71],
   [-65,28,66,67,68,69,70,71],
   [-2,-28,-66],
   [-2,-28,-67],
   [-2,-28,-68],
   [-2,-28,-69],
   [-2,-28,-70],
   [-2,-28,-71],
   [-66,4,65,67,68,69,70,71],
   [-66,26,65,67,68,69,70,71],
   [-4,-26,-65],
   [-4,-26,-67],
   [-4,-26,-68],
   [-4,-26,-69],
   [-4,-26,-70],
   [-4,-26,-71],
   [-67,6,65,66,68,69,70,71],
   [-67,24,65,66,68,69,70,71],
   [-6,-24,-65],
   [-6,-24,-66],
   [-6,-24,-68],
   [-6,-24,-69],
   [-6,-24,-70],
   [-6,-24,-71]]

private def chunk11 : List (List Int) :=
  [[-68,8,65,66,67,69,70,71],
   [-68,22,65,66,67,69,70,71],
   [-8,-22,-65],
   [-8,-22,-66],
   [-8,-22,-67],
   [-8,-22,-69],
   [-8,-22,-70],
   [-8,-22,-71],
   [-69,10,65,66,67,68,70,71],
   [-69,20,65,66,67,68,70,71],
   [-10,-20,-65],
   [-10,-20,-66],
   [-10,-20,-67],
   [-10,-20,-68],
   [-10,-20,-70],
   [-10,-20,-71],
   [-70,12,65,66,67,68,69,71],
   [-70,18,65,66,67,68,69,71],
   [-12,-18,-65],
   [-12,-18,-66],
   [-12,-18,-67],
   [-12,-18,-68],
   [-12,-18,-69],
   [-12,-18,-71]]

private def chunk12 : List (List Int) :=
  [[-71,14,65,66,67,68,69,70],
   [-71,16,65,66,67,68,69,70],
   [-14,-16,-65],
   [-14,-16,-66],
   [-14,-16,-67],
   [-14,-16,-68],
   [-14,-16,-69],
   [-14,-16,-70],
   [-72,1],
   [-72,29],
   [72,-1,-29],
   [-73,3],
   [-73,27],
   [73,-3,-27],
   [-74,5],
   [-74,25],
   [74,-5,-25],
   [-75,7],
   [-75,23],
   [75,-7,-23],
   [-76,9],
   [-76,21],
   [76,-9,-21],
   [-77,11]]

private def chunk13 : List (List Int) :=
  [[-77,19],
   [77,-11,-19],
   [-78,13],
   [-78,17],
   [78,-13,-17],
   [-72,2,73,74,75,76,77,78],
   [-72,30,73,74,75,76,77,78],
   [-2,-30,-73],
   [-2,-30,-74],
   [-2,-30,-75],
   [-2,-30,-76],
   [-2,-30,-77],
   [-2,-30,-78],
   [-73,4,72,74,75,76,77,78],
   [-73,28,72,74,75,76,77,78],
   [-4,-28,-72],
   [-4,-28,-74],
   [-4,-28,-75],
   [-4,-28,-76],
   [-4,-28,-77],
   [-4,-28,-78],
   [-74,6,72,73,75,76,77,78],
   [-74,26,72,73,75,76,77,78],
   [-6,-26,-72]]

private def chunk14 : List (List Int) :=
  [[-6,-26,-73],
   [-6,-26,-75],
   [-6,-26,-76],
   [-6,-26,-77],
   [-6,-26,-78],
   [-75,8,72,73,74,76,77,78],
   [-75,24,72,73,74,76,77,78],
   [-8,-24,-72],
   [-8,-24,-73],
   [-8,-24,-74],
   [-8,-24,-76],
   [-8,-24,-77],
   [-8,-24,-78],
   [-76,10,72,73,74,75,77,78],
   [-76,22,72,73,74,75,77,78],
   [-10,-22,-72],
   [-10,-22,-73],
   [-10,-22,-74],
   [-10,-22,-75],
   [-10,-22,-77],
   [-10,-22,-78],
   [-77,12,72,73,74,75,76,78],
   [-77,20,72,73,74,75,76,78],
   [-12,-20,-72]]

private def chunk15 : List (List Int) :=
  [[-12,-20,-73],
   [-12,-20,-74],
   [-12,-20,-75],
   [-12,-20,-76],
   [-12,-20,-78],
   [-78,14,72,73,74,75,76,77],
   [-78,18,72,73,74,75,76,77],
   [-14,-18,-72],
   [-14,-18,-73],
   [-14,-18,-74],
   [-14,-18,-75],
   [-14,-18,-76],
   [-14,-18,-77],
   [-79,1],
   [-79,31],
   [79,-1,-31],
   [-80,3],
   [-80,29],
   [80,-3,-29],
   [-81,5],
   [-81,27],
   [81,-5,-27],
   [-82,7],
   [-82,25]]

private def chunk16 : List (List Int) :=
  [[82,-7,-25],
   [-83,9],
   [-83,23],
   [83,-9,-23],
   [-84,11],
   [-84,21],
   [84,-11,-21],
   [-85,13],
   [-85,19],
   [85,-13,-19],
   [-79,2,80,81,82,83,84,85],
   [-79,32,80,81,82,83,84,85],
   [-2,-32,-80],
   [-2,-32,-81],
   [-2,-32,-82],
   [-2,-32,-83],
   [-2,-32,-84],
   [-2,-32,-85],
   [-80,4,79,81,82,83,84,85],
   [-80,30,79,81,82,83,84,85],
   [-4,-30,-79],
   [-4,-30,-81],
   [-4,-30,-82],
   [-4,-30,-83]]

private def chunk17 : List (List Int) :=
  [[-4,-30,-84],
   [-4,-30,-85],
   [-81,6,79,80,82,83,84,85],
   [-81,28,79,80,82,83,84,85],
   [-6,-28,-79],
   [-6,-28,-80],
   [-6,-28,-82],
   [-6,-28,-83],
   [-6,-28,-84],
   [-6,-28,-85],
   [-82,8,79,80,81,83,84,85],
   [-82,26,79,80,81,83,84,85],
   [-8,-26,-79],
   [-8,-26,-80],
   [-8,-26,-81],
   [-8,-26,-83],
   [-8,-26,-84],
   [-8,-26,-85],
   [-83,10,79,80,81,82,84,85],
   [-83,24,79,80,81,82,84,85],
   [-10,-24,-79],
   [-10,-24,-80],
   [-10,-24,-81],
   [-10,-24,-82]]

private def chunk18 : List (List Int) :=
  [[-10,-24,-84],
   [-10,-24,-85],
   [-84,12,79,80,81,82,83,85],
   [-84,22,79,80,81,82,83,85],
   [-12,-22,-79],
   [-12,-22,-80],
   [-12,-22,-81],
   [-12,-22,-82],
   [-12,-22,-83],
   [-12,-22,-85],
   [-85,14,79,80,81,82,83,84],
   [-85,20,79,80,81,82,83,84],
   [-14,-20,-79],
   [-14,-20,-80],
   [-14,-20,-81],
   [-14,-20,-82],
   [-14,-20,-83],
   [-14,-20,-84],
   [-86,1],
   [-86,33],
   [86,-1,-33],
   [-87,3],
   [-87,31],
   [87,-3,-31]]

private def chunk19 : List (List Int) :=
  [[-88,5],
   [-88,29],
   [88,-5,-29],
   [-89,7],
   [-89,27],
   [89,-7,-27],
   [-90,9],
   [-90,25],
   [90,-9,-25],
   [-91,11],
   [-91,23],
   [91,-11,-23],
   [-92,13],
   [-92,21],
   [92,-13,-21],
   [-86,2,87,88,89,90,91,92],
   [-86,34,87,88,89,90,91,92],
   [-2,-34,-87],
   [-2,-34,-88],
   [-2,-34,-89],
   [-2,-34,-90],
   [-2,-34,-91],
   [-2,-34,-92],
   [-87,4,86,88,89,90,91,92]]

private def chunk20 : List (List Int) :=
  [[-87,32,86,88,89,90,91,92],
   [-4,-32,-86],
   [-4,-32,-88],
   [-4,-32,-89],
   [-4,-32,-90],
   [-4,-32,-91],
   [-4,-32,-92],
   [-88,6,86,87,89,90,91,92],
   [-88,30,86,87,89,90,91,92],
   [-6,-30,-86],
   [-6,-30,-87],
   [-6,-30,-89],
   [-6,-30,-90],
   [-6,-30,-91],
   [-6,-30,-92],
   [-89,8,86,87,88,90,91,92],
   [-89,28,86,87,88,90,91,92],
   [-8,-28,-86],
   [-8,-28,-87],
   [-8,-28,-88],
   [-8,-28,-90],
   [-8,-28,-91],
   [-8,-28,-92],
   [-90,10,86,87,88,89,91,92]]

private def chunk21 : List (List Int) :=
  [[-90,26,86,87,88,89,91,92],
   [-10,-26,-86],
   [-10,-26,-87],
   [-10,-26,-88],
   [-10,-26,-89],
   [-10,-26,-91],
   [-10,-26,-92],
   [-91,12,86,87,88,89,90,92],
   [-91,24,86,87,88,89,90,92],
   [-12,-24,-86],
   [-12,-24,-87],
   [-12,-24,-88],
   [-12,-24,-89],
   [-12,-24,-90],
   [-12,-24,-92],
   [-92,14,86,87,88,89,90,91],
   [-92,22,86,87,88,89,90,91],
   [-14,-22,-86],
   [-14,-22,-87],
   [-14,-22,-88],
   [-14,-22,-89],
   [-14,-22,-90],
   [-14,-22,-91],
   [-93,1]]

private def chunk22 : List (List Int) :=
  [[-93,35],
   [93,-1,-35],
   [-94,3],
   [-94,33],
   [94,-3,-33],
   [-95,5],
   [-95,31],
   [95,-5,-31],
   [-96,7],
   [-96,29],
   [96,-7,-29],
   [-97,9],
   [-97,27],
   [97,-9,-27],
   [-98,11],
   [-98,25],
   [98,-11,-25],
   [-99,13],
   [-99,23],
   [99,-13,-23],
   [-93,2,94,95,96,97,98,99],
   [-93,36,94,95,96,97,98,99],
   [-2,-36,-94],
   [-2,-36,-95]]

private def chunk23 : List (List Int) :=
  [[-2,-36,-96],
   [-2,-36,-97],
   [-2,-36,-98],
   [-2,-36,-99],
   [-94,4,93,95,96,97,98,99],
   [-94,34,93,95,96,97,98,99],
   [-4,-34,-93],
   [-4,-34,-95],
   [-4,-34,-96],
   [-4,-34,-97],
   [-4,-34,-98],
   [-4,-34,-99],
   [-95,6,93,94,96,97,98,99],
   [-95,32,93,94,96,97,98,99],
   [-6,-32,-93],
   [-6,-32,-94],
   [-6,-32,-96],
   [-6,-32,-97],
   [-6,-32,-98],
   [-6,-32,-99],
   [-96,8,93,94,95,97,98,99],
   [-96,30,93,94,95,97,98,99],
   [-8,-30,-93],
   [-8,-30,-94]]

private def chunk24 : List (List Int) :=
  [[-8,-30,-95],
   [-8,-30,-97],
   [-8,-30,-98],
   [-8,-30,-99],
   [-97,10,93,94,95,96,98,99],
   [-97,28,93,94,95,96,98,99],
   [-10,-28,-93],
   [-10,-28,-94],
   [-10,-28,-95],
   [-10,-28,-96],
   [-10,-28,-98],
   [-10,-28,-99],
   [-98,12,93,94,95,96,97,99],
   [-98,26,93,94,95,96,97,99],
   [-12,-26,-93],
   [-12,-26,-94],
   [-12,-26,-95],
   [-12,-26,-96],
   [-12,-26,-97],
   [-12,-26,-99],
   [-99,14,93,94,95,96,97,98],
   [-99,24,93,94,95,96,97,98],
   [-14,-24,-93],
   [-14,-24,-94]]

private def chunk25 : List (List Int) :=
  [[-14,-24,-95],
   [-14,-24,-96],
   [-14,-24,-97],
   [-14,-24,-98],
   [-100,3],
   [-100,35],
   [100,-3,-35],
   [-101,5],
   [-101,33],
   [101,-5,-33],
   [-102,7],
   [-102,31],
   [102,-7,-31],
   [-103,9],
   [-103,29],
   [103,-9,-29],
   [-104,11],
   [-104,27],
   [104,-11,-27],
   [-105,13],
   [-105,25],
   [105,-13,-25],
   [-100,4,101,102,103,104,105],
   [-100,36,101,102,103,104,105]]

private def chunk26 : List (List Int) :=
  [[-4,-36,-101],
   [-4,-36,-102],
   [-4,-36,-103],
   [-4,-36,-104],
   [-4,-36,-105],
   [-101,6,100,102,103,104,105],
   [-101,34,100,102,103,104,105],
   [-6,-34,-100],
   [-6,-34,-102],
   [-6,-34,-103],
   [-6,-34,-104],
   [-6,-34,-105],
   [-102,8,100,101,103,104,105],
   [-102,32,100,101,103,104,105],
   [-8,-32,-100],
   [-8,-32,-101],
   [-8,-32,-103],
   [-8,-32,-104],
   [-8,-32,-105],
   [-103,10,100,101,102,104,105],
   [-103,30,100,101,102,104,105],
   [-10,-30,-100],
   [-10,-30,-101],
   [-10,-30,-102]]

private def chunk27 : List (List Int) :=
  [[-10,-30,-104],
   [-10,-30,-105],
   [-104,12,100,101,102,103,105],
   [-104,28,100,101,102,103,105],
   [-12,-28,-100],
   [-12,-28,-101],
   [-12,-28,-102],
   [-12,-28,-103],
   [-12,-28,-105],
   [-105,14,100,101,102,103,104],
   [-105,26,100,101,102,103,104],
   [-14,-26,-100],
   [-14,-26,-101],
   [-14,-26,-102],
   [-14,-26,-103],
   [-14,-26,-104],
   [-106,5],
   [-106,35],
   [106,-5,-35],
   [-107,7],
   [-107,33],
   [107,-7,-33],
   [-108,9],
   [-108,31]]

private def chunk28 : List (List Int) :=
  [[108,-9,-31],
   [-109,11],
   [-109,29],
   [109,-11,-29],
   [-110,13],
   [-110,27],
   [110,-13,-27],
   [-106,6,107,108,109,110],
   [-106,36,107,108,109,110],
   [-6,-36,-107],
   [-6,-36,-108],
   [-6,-36,-109],
   [-6,-36,-110],
   [-107,8,106,108,109,110],
   [-107,34,106,108,109,110],
   [-8,-34,-106],
   [-8,-34,-108],
   [-8,-34,-109],
   [-8,-34,-110],
   [-108,10,106,107,109,110],
   [-108,32,106,107,109,110],
   [-10,-32,-106],
   [-10,-32,-107],
   [-10,-32,-109]]

private def chunk29 : List (List Int) :=
  [[-10,-32,-110],
   [-109,12,106,107,108,110],
   [-109,30,106,107,108,110],
   [-12,-30,-106],
   [-12,-30,-107],
   [-12,-30,-108],
   [-12,-30,-110],
   [-110,14,106,107,108,109],
   [-110,28,106,107,108,109],
   [-14,-28,-106],
   [-14,-28,-107],
   [-14,-28,-108],
   [-14,-28,-109],
   [-111,7],
   [-111,35],
   [111,-7,-35],
   [-112,9],
   [-112,33],
   [112,-9,-33],
   [-113,11],
   [-113,31],
   [113,-11,-31],
   [-114,13],
   [-114,29]]

private def chunk30 : List (List Int) :=
  [[114,-13,-29],
   [-111,8,112,113,114],
   [-111,36,112,113,114],
   [-8,-36,-112],
   [-8,-36,-113],
   [-8,-36,-114],
   [-112,10,111,113,114],
   [-112,34,111,113,114],
   [-10,-34,-111],
   [-10,-34,-113],
   [-10,-34,-114],
   [-113,12,111,112,114],
   [-113,32,111,112,114],
   [-12,-32,-111],
   [-12,-32,-112],
   [-12,-32,-114],
   [-114,14,111,112,113],
   [-114,30,111,112,113],
   [-14,-30,-111],
   [-14,-30,-112],
   [-14,-30,-113],
   [-115,9],
   [-115,35],
   [115,-9,-35]]

private def chunk31 : List (List Int) :=
  [[-116,11],
   [-116,33],
   [116,-11,-33],
   [-117,13],
   [-117,31],
   [117,-13,-31],
   [-115,10,116,117],
   [-115,36,116,117],
   [-10,-36,-116],
   [-10,-36,-117],
   [-116,12,115,117],
   [-116,34,115,117],
   [-12,-34,-115],
   [-12,-34,-117],
   [-117,14,115,116],
   [-117,32,115,116],
   [-14,-32,-115],
   [-14,-32,-116],
   [-118,11],
   [-118,35],
   [118,-11,-35],
   [-119,13],
   [-119,33],
   [119,-13,-33]]

private def chunk32 : List (List Int) :=
  [[-118,12,119],
   [-118,36,119],
   [-12,-36,-119],
   [-119,14,118],
   [-119,34,118],
   [-14,-34,-118],
   [-120,13],
   [-120,35],
   [120,-13,-35],
   [-120,14],
   [-120,36]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28,chunk29,chunk30,chunk31,chunk32]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,15] := hm 0 9 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,23] := hm 0 13 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,29] := hm 0 16 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,31] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,33] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,35] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [16] := hm 0 20 _ rfl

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

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-9,10] := hm 1 12 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,11] := hm 1 13 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-12] := hm 1 14 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-11,12] := hm 1 15 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,-14] := hm 1 17 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,38,39,40,41,42,43] := hm 1 19 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-1,-15] := hm 1 22 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,17] := hm 2 2 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-1,-17] := hm 2 3 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-3,-15] := hm 2 6 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-46] := hm 2 9 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,4,45] := hm 2 10 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-16,-45] := hm 2 12 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,19] := hm 2 14 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-1,-19] := hm 2 15 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,3] := hm 2 16 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,17] := hm 2 17 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-3,-17] := hm 2 18 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,5] := hm 2 19 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-5,-15] := hm 2 21 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,20,48,49] := hm 2 23 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-48] := hm 3 0 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-49] := hm 3 1 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,4,47,49] := hm 3 2 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,6,47,48] := hm 3 6 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-47] := hm 3 8 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-48] := hm 3 9 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,21] := hm 3 11 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-1,-21] := hm 3 12 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,3] := hm 3 13 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,19] := hm 3 14 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-3,-19] := hm 3 15 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,5] := hm 3 16 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-7,-15] := hm 3 21 _ rfl

private theorem h97 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-51] := hm 4 0 _ rfl

private theorem h98 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-52] := hm 4 1 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-53] := hm 4 2 _ rfl

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-18,-53] := hm 4 12 _ rfl

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,8,50,51,52] := hm 4 13 _ rfl

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-50] := hm 4 15 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-51] := hm 4 16 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-52] := hm 4 17 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,23] := hm 4 19 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-1,-23] := hm 4 20 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,3] := hm 4 21 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,21] := hm 4 22 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,19] := hm 5 1 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,17] := hm 5 4 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-9,-15] := hm 5 8 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-55] := hm 5 11 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-56] := hm 5 12 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-57] := hm 5 13 _ rfl

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-58] := hm 5 14 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,10,54,55,56,57] := hm 6 9 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-54] := hm 6 11 _ rfl

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-55] := hm 6 12 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-56] := hm 6 13 _ rfl

private theorem h159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-57] := hm 6 14 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,25] := hm 6 16 _ rfl

private theorem h162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-1,-25] := hm 6 17 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,23] := hm 6 19 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,5] := hm 6 21 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,21] := hm 6 22 _ rfl

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,19] := hm 7 1 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-7,-19] := hm 7 2 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,17] := hm 7 4 _ rfl

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-11,-15] := hm 7 8 _ rfl

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-60] := hm 7 11 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-61] := hm 7 12 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-62] := hm 7 13 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-63] := hm 7 14 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-64] := hm 7 15 _ rfl

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,12,59,60,61,62,63] := hm 8 20 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-59] := hm 8 22 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-60] := hm 8 23 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-61] := hm 9 0 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-62] := hm 9 1 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-63] := hm 9 2 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-1,-27] := hm 9 5 _ rfl

private theorem h225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-3,-25] := hm 9 8 _ rfl

private theorem h231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-7,-21] := hm 9 14 _ rfl

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-9,-19] := hm 9 17 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-11,-17] := hm 9 20 _ rfl

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-13,-15] := hm 9 23 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-66] := hm 10 2 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-67] := hm 10 3 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-68] := hm 10 4 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-69] := hm 10 5 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-70] := hm 10 6 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-71] := hm 10 7 _ rfl

private theorem h256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26,-71] := hm 10 15 _ rfl

private theorem h264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24,-71] := hm 10 23 _ rfl

private theorem h272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-71] := hm 11 7 _ rfl

private theorem h280 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20,-71] := hm 11 15 _ rfl

private theorem h288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-71] := hm 11 23 _ rfl

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-65] := hm 12 2 _ rfl

private theorem h292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-66] := hm 12 3 _ rfl

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-67] := hm 12 4 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-68] := hm 12 5 _ rfl

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-69] := hm 12 6 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-70] := hm 12 7 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,29] := hm 12 9 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-1,-29] := hm 12 10 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,27] := hm 12 12 _ rfl

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,23] := hm 12 18 _ rfl

private theorem h310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,21] := hm 12 21 _ rfl

private theorem h317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-13,-17] := hm 13 4 _ rfl

private theorem h319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,30,73,74,75,76,77,78] := hm 13 6 _ rfl

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-74] := hm 13 8 _ rfl

private theorem h322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-75] := hm 13 9 _ rfl

private theorem h323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-76] := hm 13 10 _ rfl

private theorem h324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-77] := hm 13 11 _ rfl

private theorem h325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-78] := hm 13 12 _ rfl

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,6,72,73,75,76,77,78] := hm 13 21 _ rfl

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,26,72,73,75,76,77,78] := hm 13 22 _ rfl

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,8,72,73,74,76,77,78] := hm 14 5 _ rfl

private theorem h343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,24,72,73,74,76,77,78] := hm 14 6 _ rfl

private theorem h350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,10,72,73,74,75,77,78] := hm 14 13 _ rfl

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,22,72,73,74,75,77,78] := hm 14 14 _ rfl

private theorem h358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,12,72,73,74,75,76,78] := hm 14 21 _ rfl

private theorem h359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,20,72,73,74,75,76,78] := hm 14 22 _ rfl

private theorem h367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,18,72,73,74,75,76,77] := hm 15 6 _ rfl

private theorem h368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-72] := hm 15 7 _ rfl

private theorem h370 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-74] := hm 15 9 _ rfl

private theorem h371 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-75] := hm 15 10 _ rfl

private theorem h372 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-76] := hm 15 11 _ rfl

private theorem h373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-77] := hm 15 12 _ rfl

private theorem h375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,31] := hm 15 14 _ rfl

private theorem h376 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-1,-31] := hm 15 15 _ rfl

private theorem h377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,3] := hm 15 16 _ rfl

private theorem h378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,29] := hm 15 17 _ rfl

private theorem h381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,27] := hm 15 20 _ rfl

private theorem h384 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,25] := hm 15 23 _ rfl

private theorem h387 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,23] := hm 16 2 _ rfl

private theorem h389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,11] := hm 16 4 _ rfl

private theorem h390 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,21] := hm 16 5 _ rfl

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,19] := hm 16 8 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-13,-19] := hm 16 9 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,32,80,81,82,83,84,85] := hm 16 11 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-80] := hm 16 12 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-82] := hm 16 14 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-83] := hm 16 15 _ rfl

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-84] := hm 16 16 _ rfl

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-85] := hm 16 17 _ rfl

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,4,79,81,82,83,84,85] := hm 16 18 _ rfl

private theorem h404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,30,79,81,82,83,84,85] := hm 16 19 _ rfl

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,8,79,80,81,83,84,85] := hm 17 10 _ rfl

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,26,79,80,81,83,84,85] := hm 17 11 _ rfl

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,10,79,80,81,82,84,85] := hm 17 18 _ rfl

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,24,79,80,81,82,84,85] := hm 17 19 _ rfl

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,12,79,80,81,82,83,85] := hm 18 2 _ rfl

private theorem h436 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,22,79,80,81,82,83,85] := hm 18 3 _ rfl

private theorem h444 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,20,79,80,81,82,83,84] := hm 18 11 _ rfl

private theorem h445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-79] := hm 18 12 _ rfl

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-80] := hm 18 13 _ rfl

private theorem h448 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-82] := hm 18 15 _ rfl

private theorem h449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-83] := hm 18 16 _ rfl

private theorem h450 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-84] := hm 18 17 _ rfl

private theorem h452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,33] := hm 18 19 _ rfl

private theorem h453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-1,-33] := hm 18 20 _ rfl

private theorem h455 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,31] := hm 18 22 _ rfl

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,29] := hm 19 1 _ rfl

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-5,-29] := hm 19 2 _ rfl

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,27] := hm 19 4 _ rfl

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-9,-25] := hm 19 8 _ rfl

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,23] := hm 19 10 _ rfl

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,21] := hm 19 13 _ rfl

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-13,-21] := hm 19 14 _ rfl

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,34,87,88,89,90,91,92] := hm 19 16 _ rfl

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-87] := hm 19 17 _ rfl

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-88] := hm 19 18 _ rfl

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-90] := hm 19 20 _ rfl

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-91] := hm 19 21 _ rfl

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-92] := hm 19 22 _ rfl

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,4,86,88,89,90,91,92] := hm 19 23 _ rfl

private theorem h481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,32,86,88,89,90,91,92] := hm 20 0 _ rfl

private theorem h488 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,6,86,87,89,90,91,92] := hm 20 7 _ rfl

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,30,86,87,89,90,91,92] := hm 20 8 _ rfl

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,10,86,87,88,89,91,92] := hm 20 23 _ rfl

private theorem h505 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,26,86,87,88,89,91,92] := hm 21 0 _ rfl

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,12,86,87,88,89,90,92] := hm 21 7 _ rfl

private theorem h513 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,24,86,87,88,89,90,92] := hm 21 8 _ rfl

private theorem h521 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,22,86,87,88,89,90,91] := hm 21 16 _ rfl

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-86] := hm 21 17 _ rfl

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-87] := hm 21 18 _ rfl

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-88] := hm 21 19 _ rfl

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-90] := hm 21 21 _ rfl

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-91] := hm 21 22 _ rfl

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-1,-35] := hm 22 1 _ rfl

private theorem h533 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-3,-33] := hm 22 4 _ rfl

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-5,-31] := hm 22 7 _ rfl

private theorem h539 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-7,-29] := hm 22 10 _ rfl

private theorem h541 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,27] := hm 22 12 _ rfl

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-11,-25] := hm 22 16 _ rfl

private theorem h548 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-13,-23] := hm 22 19 _ rfl

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-94] := hm 22 22 _ rfl

private theorem h552 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-95] := hm 22 23 _ rfl

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-96] := hm 23 0 _ rfl

private theorem h555 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-98] := hm 23 2 _ rfl

private theorem h556 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-99] := hm 23 3 _ rfl

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-93] := hm 23 6 _ rfl

private theorem h567 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32,-93] := hm 23 14 _ rfl

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-93] := hm 23 22 _ rfl

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-93] := hm 24 14 _ rfl

private theorem h607 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-3,-35] := hm 25 6 _ rfl

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,33] := hm 25 8 _ rfl

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,7] := hm 25 10 _ rfl

private theorem h612 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,31] := hm 25 11 _ rfl

private theorem h614 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,9] := hm 25 13 _ rfl

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,29] := hm 25 14 _ rfl

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-9,-29] := hm 25 15 _ rfl

private theorem h618 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,27] := hm 25 17 _ rfl

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,25] := hm 25 20 _ rfl

private theorem h622 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-13,-25] := hm 25 21 _ rfl

private theorem h623 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,4,101,102,103,104,105] := hm 25 22 _ rfl

private theorem h625 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-101] := hm 26 0 _ rfl

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-102] := hm 26 1 _ rfl

private theorem h627 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-103] := hm 26 2 _ rfl

private theorem h629 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-105] := hm 26 4 _ rfl

private theorem h630 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,6,100,102,103,104,105] := hm 26 5 _ rfl

private theorem h631 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,34,100,102,103,104,105] := hm 26 6 _ rfl

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,8,100,101,103,104,105] := hm 26 12 _ rfl

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,32,100,101,103,104,105] := hm 26 13 _ rfl

private theorem h644 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,10,100,101,102,104,105] := hm 26 19 _ rfl

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,30,100,101,102,104,105] := hm 26 20 _ rfl

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-100] := hm 26 21 _ rfl

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,26,100,101,102,103,104] := hm 27 10 _ rfl

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-100] := hm 27 11 _ rfl

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-101] := hm 27 12 _ rfl

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-102] := hm 27 13 _ rfl

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-103] := hm 27 14 _ rfl

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,5] := hm 27 16 _ rfl

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-5,-35] := hm 27 18 _ rfl

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,7] := hm 27 19 _ rfl

private theorem h669 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,33] := hm 27 20 _ rfl

private theorem h670 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-7,-33] := hm 27 21 _ rfl

private theorem h671 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,9] := hm 27 22 _ rfl

private theorem h672 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,31] := hm 27 23 _ rfl

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-9,-31] := hm 28 0 _ rfl

private theorem h674 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,11] := hm 28 1 _ rfl

private theorem h675 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,29] := hm 28 2 _ rfl

private theorem h678 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,27] := hm 28 5 _ rfl

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,6,107,108,109,110] := hm 28 7 _ rfl

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36,-107] := hm 28 9 _ rfl

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36,-108] := hm 28 10 _ rfl

private theorem h684 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36,-109] := hm 28 11 _ rfl

private theorem h686 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,8,106,108,109,110] := hm 28 13 _ rfl

private theorem h687 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,34,106,108,109,110] := hm 28 14 _ rfl

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-106] := hm 28 15 _ rfl

private theorem h692 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,10,106,107,109,110] := hm 28 19 _ rfl

private theorem h693 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,32,106,107,109,110] := hm 28 20 _ rfl

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,12,106,107,108,110] := hm 29 1 _ rfl

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,30,106,107,108,110] := hm 29 2 _ rfl

private theorem h700 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-106] := hm 29 3 _ rfl

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,7] := hm 29 13 _ rfl

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-7,-35] := hm 29 15 _ rfl

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,9] := hm 29 16 _ rfl

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,33] := hm 29 17 _ rfl

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,11] := hm 29 19 _ rfl

private theorem h717 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,31] := hm 29 20 _ rfl

private theorem h720 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,29] := hm 29 23 _ rfl

private theorem h721 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-13,-29] := hm 30 0 _ rfl

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,8,112,113,114] := hm 30 1 _ rfl

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36,-112] := hm 30 3 _ rfl

private theorem h725 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36,-113] := hm 30 4 _ rfl

private theorem h726 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36,-114] := hm 30 5 _ rfl

private theorem h729 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34,-111] := hm 30 8 _ rfl

private theorem h738 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,30,111,112,113] := hm 30 17 _ rfl

private theorem h739 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30,-111] := hm 30 18 _ rfl

private theorem h740 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30,-112] := hm 30 19 _ rfl

private theorem h741 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30,-113] := hm 30 20 _ rfl

private theorem h742 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,9] := hm 30 21 _ rfl

private theorem h744 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-9,-35] := hm 30 23 _ rfl

private theorem h745 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,11] := hm 31 0 _ rfl

private theorem h746 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,33] := hm 31 1 _ rfl

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116,-11,-33] := hm 31 2 _ rfl

private theorem h749 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,31] := hm 31 4 _ rfl

private theorem h750 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117,-13,-31] := hm 31 5 _ rfl

private theorem h751 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,10,116,117] := hm 31 6 _ rfl

private theorem h753 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-36,-116] := hm 31 8 _ rfl

private theorem h754 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-36,-117] := hm 31 9 _ rfl

private theorem h755 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,12,115,117] := hm 31 10 _ rfl

private theorem h761 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-32,-115] := hm 31 16 _ rfl

private theorem h762 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-32,-116] := hm 31 17 _ rfl

private theorem h763 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,11] := hm 31 18 _ rfl

private theorem h765 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [118,-11,-35] := hm 31 20 _ rfl

private theorem h767 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,33] := hm 31 22 _ rfl

private theorem h768 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-13,-33] := hm 31 23 _ rfl

private theorem h769 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,12,119] := hm 32 0 _ rfl

private theorem h771 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-36,-119] := hm 32 2 _ rfl

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,34,118] := hm 32 4 _ rfl

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-34,-118] := hm 32 5 _ rfl

private theorem h777 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-13,-35] := hm 32 8 _ rfl

private theorem h780 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h1 hm _s0 v0

private theorem h781 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h7 hm _s0 v0

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h10 hm _s0 v0

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35] := by
  intro v0
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h20 hm _s0 v0

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h24 hm v0 _s0

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h42 hm v0 _s0

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,39,40,41,42] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 36 := fun arg => h784 hm arg
  have _s1 : ¬p 42 := fun arg => h785 hm arg
  exact h44 hm _s0 v0 v1 v2 v3 v4 _s1

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h780 hm arg)
  have _s1 : p 14 := Classical.byContradiction (fun arg => h782 hm arg)
  exact h47 hm v0 _s0 _s1

private theorem h788 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h780 hm arg)
  exact h52 hm v0 _s0 v1

private theorem h789 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-3] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h782 hm arg)
  exact h55 hm v0 v1 _s0

private theorem h790 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-46] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h58 hm _s0 v0 v1

private theorem h791 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-45] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h61 hm v0 _s0 v1

private theorem h792 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h780 hm arg)
  exact h64 hm v0 _s0 v1

private theorem h793 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-5] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h782 hm arg)
  exact h70 hm v0 v1 _s0

private theorem h794 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h73 hm _s0 v0 v1

private theorem h795 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h74 hm _s0 v0 v1

private theorem h796 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-47] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h81 hm v0 _s0 v1

private theorem h797 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-48] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h82 hm v0 _s0 v1

private theorem h798 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h780 hm arg)
  exact h85 hm v0 _s0 v1

private theorem h799 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-7] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h782 hm arg)
  exact h94 hm v0 v1 _s0

private theorem h800 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h97 hm _s0 v0 v1

private theorem h801 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h98 hm _s0 v0 v1

private theorem h802 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h99 hm _s0 v0 v1

private theorem h803 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-50] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h112 hm v0 _s0 v1

private theorem h804 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-51] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h113 hm v0 _s0 v1

private theorem h805 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-52] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h114 hm v0 _s0 v1

private theorem h806 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h780 hm arg)
  exact h117 hm v0 _s0 v1

private theorem h807 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-9] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h782 hm arg)
  exact h129 hm v0 v1 _s0

private theorem h808 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h132 hm _s0 v0 v1

private theorem h809 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h133 hm _s0 v0 v1

private theorem h810 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h134 hm _s0 v0 v1

private theorem h811 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h135 hm _s0 v0 v1

private theorem h812 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-54] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h156 hm v0 _s0 v1

private theorem h813 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-55] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h157 hm v0 _s0 v1

private theorem h814 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-56] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h158 hm v0 _s0 v1

private theorem h815 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-57] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h159 hm v0 _s0 v1

private theorem h816 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h780 hm arg)
  exact h162 hm v0 _s0 v1

private theorem h817 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-11] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h782 hm arg)
  exact h177 hm v0 v1 _s0

private theorem h818 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h180 hm _s0 v0 v1

private theorem h819 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h181 hm _s0 v0 v1

private theorem h820 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h182 hm _s0 v0 v1

private theorem h821 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h183 hm _s0 v0 v1

private theorem h822 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h184 hm _s0 v0 v1

private theorem h823 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-59] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h215 hm v0 _s0 v1

private theorem h824 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-60] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h216 hm v0 _s0 v1

private theorem h825 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-61] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h217 hm v0 _s0 v1

private theorem h826 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-62] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h218 hm v0 _s0 v1

private theorem h827 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-63] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h219 hm v0 _s0 v1

private theorem h828 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h780 hm arg)
  exact h222 hm v0 _s0 v1

private theorem h829 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h781 hm arg)
  have _s1 : p 14 := Classical.byContradiction (fun arg => h782 hm arg)
  exact h240 hm v0 _s0 _s1

private theorem h830 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h243 hm _s0 v0 v1

private theorem h831 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h244 hm _s0 v0 v1

private theorem h832 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h245 hm _s0 v0 v1

private theorem h833 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h246 hm _s0 v0 v1

private theorem h834 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h247 hm _s0 v0 v1

private theorem h835 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 70 := Classical.byContradiction (fun arg => h829 hm arg)
  exact h248 hm _s0 v0 _s1

private theorem h836 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26] := by
  intro v0 v1
  have _s0 : p 70 := Classical.byContradiction (fun arg => h829 hm arg)
  exact h256 hm v0 v1 _s0

private theorem h837 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24] := by
  intro v0 v1
  have _s0 : p 70 := Classical.byContradiction (fun arg => h829 hm arg)
  exact h264 hm v0 v1 _s0

private theorem h838 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22] := by
  intro v0 v1
  have _s0 : p 70 := Classical.byContradiction (fun arg => h829 hm arg)
  exact h272 hm v0 v1 _s0

private theorem h839 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20] := by
  intro v0 v1
  have _s0 : p 70 := Classical.byContradiction (fun arg => h829 hm arg)
  exact h280 hm v0 v1 _s0

private theorem h840 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18] := by
  intro v0 v1
  have _s0 : p 70 := Classical.byContradiction (fun arg => h829 hm arg)
  exact h288 hm v0 v1 _s0

private theorem h841 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h291 hm _s0 _s1 v0

private theorem h842 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : ¬p 64 := fun arg => h841 hm arg
  exact h828 hm _s0 v0

private theorem h843 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h292 hm _s0 _s1 v0

private theorem h844 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h293 hm _s0 _s1 v0

private theorem h845 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h294 hm _s0 _s1 v0

private theorem h846 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h295 hm _s0 _s1 v0

private theorem h847 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h296 hm _s0 _s1 v0

private theorem h848 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h780 hm arg)
  exact h299 hm v0 _s0 v1

private theorem h849 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h842 hm arg
  exact h301 hm v0 _s0

private theorem h850 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-17] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h781 hm arg)
  exact h317 hm v0 _s0 v1

private theorem h851 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,30,74,75,76,77,78] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 72 := fun arg => h849 hm arg
  exact h319 hm v0 v1 _s0 v2 v3 v4 v5 v6

private theorem h852 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h321 hm _s0 v0 v1

private theorem h853 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h322 hm _s0 v0 v1

private theorem h854 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h323 hm _s0 v0 v1

private theorem h855 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h324 hm _s0 v0 v1

private theorem h856 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h325 hm _s0 v0 v1

private theorem h857 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,6,72,75,76,77,78] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 72 := fun arg => h849 hm arg
  exact h334 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h858 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,26,72,75,76,77,78] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 72 := fun arg => h849 hm arg
  exact h335 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h859 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,8,72,74,76,77,78] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 72 := fun arg => h849 hm arg
  exact h342 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h860 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,24,72,74,76,77,78] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 72 := fun arg => h849 hm arg
  exact h343 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h861 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,10,72,74,75,77,78] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 72 := fun arg => h849 hm arg
  exact h350 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h862 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,22,72,74,75,77,78] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 72 := fun arg => h849 hm arg
  exact h351 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h863 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,12,72,74,75,76,78] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 72 := fun arg => h849 hm arg
  exact h358 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h864 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,20,72,74,75,76,78] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 72 := fun arg => h849 hm arg
  exact h359 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h865 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,18,72,74,75,76,77] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 72 := fun arg => h849 hm arg
  exact h367 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h866 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-72] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h368 hm _s0 v0 v1

private theorem h867 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-74] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h370 hm _s0 v0 v1

private theorem h868 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-75] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h371 hm _s0 v0 v1

private theorem h869 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-76] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h372 hm _s0 v0 v1

private theorem h870 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-77] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h373 hm _s0 v0 v1

private theorem h871 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h780 hm arg)
  exact h376 hm v0 _s0 v1

private theorem h872 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h842 hm arg
  exact h381 hm v0 _s0

private theorem h873 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-19] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h781 hm arg)
  exact h394 hm v0 _s0 v1

private theorem h874 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,32,80,82,83,84,85] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 80 := fun arg => h872 hm arg
  exact h396 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h875 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h397 hm _s0 v0 v1

private theorem h876 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h399 hm _s0 v0 v1

private theorem h877 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h400 hm _s0 v0 v1

private theorem h878 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-84] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h401 hm _s0 v0 v1

private theorem h879 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-85] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h402 hm _s0 v0 v1

private theorem h880 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,4,79,82,83,84,85] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 80 := fun arg => h872 hm arg
  exact h403 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h881 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,30,79,82,83,84,85] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 80 := fun arg => h872 hm arg
  exact h404 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h882 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,8,79,80,83,84,85] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 80 := fun arg => h872 hm arg
  exact h419 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h883 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,26,79,80,83,84,85] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 80 := fun arg => h872 hm arg
  exact h420 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h884 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,10,79,80,82,84,85] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 80 := fun arg => h872 hm arg
  exact h427 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h885 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,24,79,80,82,84,85] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 80 := fun arg => h872 hm arg
  exact h428 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h886 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,12,79,80,82,83,85] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 80 := fun arg => h872 hm arg
  exact h435 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h887 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,22,79,80,82,83,85] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 80 := fun arg => h872 hm arg
  exact h436 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h888 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,20,79,80,82,83,84] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 80 := fun arg => h872 hm arg
  exact h444 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h889 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-79] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h445 hm _s0 v0 v1

private theorem h890 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-80] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h446 hm _s0 v0 v1

private theorem h891 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-82] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h448 hm _s0 v0 v1

private theorem h892 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-83] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h449 hm _s0 v0 v1

private theorem h893 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-84] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h450 hm _s0 v0 v1

private theorem h894 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h780 hm arg)
  exact h453 hm v0 _s0 v1

private theorem h895 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h842 hm arg
  exact h461 hm v0 _s0

private theorem h896 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-21] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h781 hm arg)
  exact h471 hm v0 _s0 v1

private theorem h897 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,34,87,88,90,91,92] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 88 := fun arg => h895 hm arg
  exact h473 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h898 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-87] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h474 hm _s0 v0 v1

private theorem h899 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h475 hm _s0 v0 v1

private theorem h900 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-90] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h477 hm _s0 v0 v1

private theorem h901 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-91] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h478 hm _s0 v0 v1

private theorem h902 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-92] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h479 hm _s0 v0 v1

private theorem h903 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,4,86,88,90,91,92] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 88 := fun arg => h895 hm arg
  exact h480 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h904 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,32,86,88,90,91,92] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 88 := fun arg => h895 hm arg
  exact h481 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h905 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,6,86,87,90,91,92] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 88 := fun arg => h895 hm arg
  exact h488 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h906 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,30,86,87,90,91,92] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 88 := fun arg => h895 hm arg
  exact h489 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h907 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,10,86,87,88,91,92] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 88 := fun arg => h895 hm arg
  exact h504 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h908 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,26,86,87,88,91,92] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 88 := fun arg => h895 hm arg
  exact h505 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h909 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,12,86,87,88,90,92] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 88 := fun arg => h895 hm arg
  exact h512 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h910 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,24,86,87,88,90,92] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 88 := fun arg => h895 hm arg
  exact h513 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h911 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,22,86,87,88,90,91] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 88 := fun arg => h895 hm arg
  exact h521 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h912 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-86] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h522 hm _s0 v0 v1

private theorem h913 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-87] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h523 hm _s0 v0 v1

private theorem h914 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-88] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h524 hm _s0 v0 v1

private theorem h915 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-90] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h526 hm _s0 v0 v1

private theorem h916 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-91] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h527 hm _s0 v0 v1

private theorem h917 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h780 hm arg)
  have _s1 : p 34 := Classical.byContradiction (fun arg => h783 hm arg)
  exact h530 hm v0 _s0 _s1

private theorem h918 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h842 hm arg
  exact h541 hm v0 _s0

private theorem h919 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-23] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h781 hm arg)
  exact h548 hm v0 _s0 v1

private theorem h920 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h551 hm _s0 _s1 v0

private theorem h921 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h552 hm _s0 _s1 v0

private theorem h922 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h553 hm _s0 _s1 v0

private theorem h923 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h555 hm _s0 _s1 v0

private theorem h924 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h556 hm _s0 _s1 v0

private theorem h925 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : ¬p 98 := fun arg => h924 hm arg
  exact h919 hm _s0 v0

private theorem h926 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h925 hm arg
  exact h14 hm v0 _s0

private theorem h927 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h925 hm arg
  exact h116 hm v0 _s0

private theorem h928 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h925 hm arg
  exact h164 hm v0 _s0

private theorem h929 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h925 hm arg
  exact h307 hm v0 _s0

private theorem h930 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h925 hm arg
  exact h387 hm v0 _s0

private theorem h931 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h925 hm arg
  exact h467 hm v0 _s0

private theorem h932 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34] := by
  intro v0 v1
  have _s0 : p 92 := Classical.byContradiction (fun arg => h917 hm arg)
  exact h559 hm v0 v1 _s0

private theorem h933 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32] := by
  intro v0 v1
  have _s0 : p 92 := Classical.byContradiction (fun arg => h917 hm arg)
  exact h567 hm v0 v1 _s0

private theorem h934 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30] := by
  intro v0 v1
  have _s0 : p 92 := Classical.byContradiction (fun arg => h917 hm arg)
  exact h575 hm v0 v1 _s0

private theorem h935 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26] := by
  intro v0 v1
  have _s0 : p 92 := Classical.byContradiction (fun arg => h917 hm arg)
  exact h591 hm v0 v1 _s0

private theorem h936 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-3] := by
  intro v0 v1
  have _s0 : p 34 := Classical.byContradiction (fun arg => h783 hm arg)
  exact h607 hm v0 v1 _s0

private theorem h937 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h842 hm arg
  exact h618 hm v0 _s0

private theorem h938 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-25] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h781 hm arg)
  exact h622 hm v0 _s0 v1

private theorem h939 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,4,101,102,103,105] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 103 := fun arg => h937 hm arg
  exact h623 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h940 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-101] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h625 hm v0 _s0 v1

private theorem h941 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-102] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h626 hm v0 _s0 v1

private theorem h942 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-103] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h627 hm v0 _s0 v1

private theorem h943 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-105] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h629 hm v0 _s0 v1

private theorem h944 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,6,100,102,103,105] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 103 := fun arg => h937 hm arg
  exact h630 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h945 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,34,100,102,103,105] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 103 := fun arg => h937 hm arg
  exact h631 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h946 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,8,100,101,103,105] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 103 := fun arg => h937 hm arg
  exact h637 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h947 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,32,100,101,103,105] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 103 := fun arg => h937 hm arg
  exact h638 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h948 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,10,100,101,102,105] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 103 := fun arg => h937 hm arg
  exact h644 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h949 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,30,100,101,102,105] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 103 := fun arg => h937 hm arg
  exact h645 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h950 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,26,100,101,102,103] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 103 := fun arg => h937 hm arg
  exact h659 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h951 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-100] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h660 hm _s0 v0 v1

private theorem h952 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-101] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h661 hm _s0 v0 v1

private theorem h953 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-102] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h662 hm _s0 v0 v1

private theorem h954 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-103] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h663 hm _s0 v0 v1

private theorem h955 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-5] := by
  intro v0 v1
  have _s0 : p 34 := Classical.byContradiction (fun arg => h783 hm arg)
  exact h667 hm v0 v1 _s0

private theorem h956 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h842 hm arg
  exact h678 hm v0 _s0

private theorem h957 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,6,107,108,109] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 109 := fun arg => h956 hm arg
  exact h680 hm v0 v1 v2 v3 v4 _s0

private theorem h958 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-107] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h682 hm v0 _s0 v1

private theorem h959 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-108] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h683 hm v0 _s0 v1

private theorem h960 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-109] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h684 hm v0 _s0 v1

private theorem h961 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,8,106,108,109] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 109 := fun arg => h956 hm arg
  exact h686 hm v0 v1 v2 v3 v4 _s0

private theorem h962 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,34,106,108,109] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 109 := fun arg => h956 hm arg
  exact h687 hm v0 v1 v2 v3 v4 _s0

private theorem h963 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,10,106,107,109] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 109 := fun arg => h956 hm arg
  exact h692 hm v0 v1 v2 v3 v4 _s0

private theorem h964 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,32,106,107,109] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 109 := fun arg => h956 hm arg
  exact h693 hm v0 v1 v2 v3 v4 _s0

private theorem h965 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,12,106,107,108] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 109 := fun arg => h956 hm arg
  exact h698 hm v0 v1 v2 v3 v4 _s0

private theorem h966 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,30,106,107,108] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 109 := fun arg => h956 hm arg
  exact h699 hm v0 v1 v2 v3 v4 _s0

private theorem h967 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-7] := by
  intro v0 v1
  have _s0 : p 34 := Classical.byContradiction (fun arg => h783 hm arg)
  exact h712 hm v0 v1 _s0

private theorem h968 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-29] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h781 hm arg)
  exact h721 hm v0 _s0 v1

private theorem h969 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-112] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h724 hm v0 _s0 v1

private theorem h970 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-113] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h725 hm v0 _s0 v1

private theorem h971 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-114] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h726 hm v0 _s0 v1

private theorem h972 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-111] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h739 hm _s0 v0 v1

private theorem h973 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-112] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h740 hm _s0 v0 v1

private theorem h974 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-113] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h741 hm _s0 v0 v1

private theorem h975 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-9] := by
  intro v0 v1
  have _s0 : p 34 := Classical.byContradiction (fun arg => h783 hm arg)
  exact h744 hm v0 v1 _s0

private theorem h976 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117,-31] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h781 hm arg)
  exact h750 hm v0 _s0 v1

private theorem h977 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-116] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h753 hm v0 _s0 v1

private theorem h978 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-117] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h754 hm v0 _s0 v1

private theorem h979 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-115] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h761 hm _s0 v0 v1

private theorem h980 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-116] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h762 hm _s0 v0 v1

private theorem h981 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [118,-11] := by
  intro v0 v1
  have _s0 : p 34 := Classical.byContradiction (fun arg => h783 hm arg)
  exact h765 hm v0 v1 _s0

private theorem h982 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-33] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h781 hm arg)
  exact h768 hm v0 _s0 v1

private theorem h983 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-119] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h771 hm v0 _s0 v1

private theorem h984 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-118] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h774 hm _s0 v0 v1

private theorem h985 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h781 hm arg)
  have _s1 : p 34 := Classical.byContradiction (fun arg => h783 hm arg)
  exact h777 hm v0 _s0 _s1

private theorem h986 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,-11,-119] := by
  intro v0 v1 v2
  have _s0 : ¬p 93 := fun arg => h920 hm arg
  have _s1 : ¬p 69 := fun arg => h847 hm arg
  have _s2 : ¬p 97 := fun arg => h923 hm arg
  have _s3 : ¬p 94 := fun arg => h921 hm arg
  have _s4 : ¬p 59 := fun arg => h928 hm arg
  have _s5 : ¬p 24 := fun arg => h545 hm _s2 v1 arg
  have _s6 : ¬p 58 := fun arg => h161 hm arg _s5
  have _s7 : ¬p 16 := fun arg => h237 hm _s1 v1 arg
  have _s8 : ¬p 62 := fun arg => h173 hm arg _s7
  have _s9 : p 63 := Classical.byContradiction (fun arg => h817 hm arg v1)
  have _s10 : p 32 := Classical.byContradiction (fun arg => h767 hm v2 arg)
  have _s11 : ¬p 2 := fun arg => h533 hm _s0 arg _s10
  have _s12 : ¬p 47 := fun arg => h65 hm arg _s11
  have _s13 : ¬p 11 := fun arg => h983 hm arg v2
  have _s14 : p 78 := Classical.byContradiction (fun arg => h871 hm arg v0)
  have _s15 : ¬p 4 := fun arg => h536 hm _s3 arg v0
  have _s16 : ¬p 19 := fun arg => h889 hm arg _s14
  have _s17 : ¬p 48 := fun arg => h68 hm arg _s15
  have _s18 : ¬p 60 := fun arg => h166 hm arg _s15
  have _s19 : ¬p 46 := fun arg => h72 hm arg _s16 _s12 _s17
  have _s20 : p 61 := Classical.byContradiction (fun arg => h213 hm _s9 _s13 _s6 _s4 _s18 arg _s8)
  have _s21 : ¬p 18 := fun arg => h792 hm _s19 arg
  exact h170 hm _s20 _s21

private theorem h987 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11,-119] := by
  intro v0 v1
  have _s0 : ¬p 93 := fun arg => h920 hm arg
  have _s1 : ¬p 69 := fun arg => h847 hm arg
  have _s2 : ¬p 68 := fun arg => h846 hm arg
  have _s3 : ¬p 53 := fun arg => h927 hm arg
  have _s4 : p 32 := Classical.byContradiction (fun arg => h767 hm v1 arg)
  have _s5 : ¬p 2 := fun arg => h533 hm _s0 arg _s4
  have _s6 : ¬p 54 := fun arg => h118 hm arg _s5
  have _s7 : ¬p 11 := fun arg => h983 hm arg v1
  have _s8 : ¬p 16 := fun arg => h237 hm _s1 v0 arg
  have _s9 : p 115 := Classical.byContradiction (fun arg => h747 hm arg v0 _s4)
  have _s10 : ¬p 56 := fun arg => h125 hm arg _s8
  have _s11 : ¬p 9 := fun arg => h977 hm arg _s9
  have _s12 : ¬p 30 := fun arg => h986 hm arg v0 v1
  have _s13 : ¬p 116 := fun arg => h749 hm arg _s12
  have _s14 : p 114 := Classical.byContradiction (fun arg => h755 hm _s9 _s7 arg _s13)
  have _s15 : p 8 := Classical.byContradiction (fun arg => h742 hm _s14 arg)
  have _s16 : p 57 := Classical.byContradiction (fun arg => h807 hm arg _s15)
  have _s17 : ¬p 18 := fun arg => h234 hm _s2 _s15 arg
  have _s18 : p 55 := Classical.byContradiction (fun arg => h154 hm _s16 _s11 _s3 _s6 arg _s10)
  exact h122 hm _s18 _s17

private theorem h988 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,108,-119] := by
  intro v0 v1 v2
  have _s0 : ¬p 93 := fun arg => h920 hm arg
  have _s1 : ¬p 10 := fun arg => h987 hm arg v2
  have _s2 : ¬p 117 := fun arg => h763 hm arg _s1
  have _s3 : p 33 := Classical.byContradiction (fun arg => h773 hm v2 arg _s2)
  have _s4 : ¬p 108 := fun arg => h674 hm arg _s1
  have _s5 : ¬p 41 := fun arg => h38 hm arg _s1
  have _s6 : p 32 := Classical.byContradiction (fun arg => h767 hm v2 arg)
  have _s7 : ¬p 2 := fun arg => h533 hm _s0 arg _s6
  have _s8 : ¬p 37 := fun arg => h26 hm arg _s7
  have _s9 : ¬p 40 := fun arg => h36 hm arg v0
  have _s10 : ¬p 110 := fun arg => h729 hm v0 _s3 arg
  have _s11 : ¬p 6 := fun arg => h967 hm _s10 arg
  have _s12 : ¬p 39 := fun arg => h32 hm arg _s11
  have _s13 : ¬p 106 := fun arg => h668 hm arg _s11
  have _s14 : p 38 := Classical.byContradiction (fun arg => h786 hm _s8 arg _s12 _s9 _s5)
  have _s15 : p 4 := Classical.byContradiction (fun arg => h29 hm _s14 arg)
  have _s16 : ¬p 5 := fun arg => h30 hm _s14 arg
  have _s17 : p 105 := Classical.byContradiction (fun arg => h955 hm arg _s15)
  exact h957 hm _s17 _s16 _s13 v1 _s4

private theorem h989 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,41,-119] := by
  intro v0 v1 v2
  have _s0 : ¬p 93 := fun arg => h920 hm arg
  have _s1 : ¬p 10 := fun arg => h987 hm arg v2
  have _s2 : ¬p 41 := fun arg => h38 hm arg _s1
  have _s3 : p 32 := Classical.byContradiction (fun arg => h767 hm v2 arg)
  have _s4 : ¬p 2 := fun arg => h533 hm _s0 arg _s3
  have _s5 : ¬p 37 := fun arg => h26 hm arg _s4
  have _s6 : ¬p 38 := fun arg => h30 hm arg v0
  have _s7 : ¬p 106 := fun arg => h958 hm v0 arg
  have _s8 : p 39 := Classical.byContradiction (fun arg => h786 hm _s5 _s6 arg v1 _s2)
  have _s9 : ¬p 6 := fun arg => h670 hm _s7 arg _s3
  exact h32 hm _s8 _s9

private theorem h990 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5,41,-119] := by
  intro v0 v1 v2
  have _s0 : ¬p 93 := fun arg => h920 hm arg
  have _s1 : ¬p 10 := fun arg => h987 hm arg v2
  have _s2 : ¬p 117 := fun arg => h763 hm arg _s1
  have _s3 : p 33 := Classical.byContradiction (fun arg => h773 hm v2 arg _s2)
  have _s4 : ¬p 91 := fun arg => h902 hm _s3 arg
  have _s5 : ¬p 20 := fun arg => h896 hm _s4 arg
  have _s6 : ¬p 49 := fun arg => h84 hm arg _s5
  have _s7 : ¬p 41 := fun arg => h38 hm arg _s1
  have _s8 : p 32 := Classical.byContradiction (fun arg => h767 hm v2 arg)
  have _s9 : ¬p 2 := fun arg => h533 hm _s0 arg _s8
  have _s10 : ¬p 50 := fun arg => h86 hm arg _s9
  have _s11 : ¬p 37 := fun arg => h26 hm arg _s9
  have _s12 : ¬p 38 := fun arg => h29 hm arg v0
  have _s13 : ¬p 51 := fun arg => h89 hm arg v0
  have _s14 : p 39 := Classical.byContradiction (fun arg => h786 hm _s11 _s12 arg v1 _s7)
  have _s15 : p 6 := Classical.byContradiction (fun arg => h32 hm _s14 arg)
  have _s16 : ¬p 7 := fun arg => h33 hm _s14 arg
  have _s17 : p 52 := Classical.byContradiction (fun arg => h799 hm arg _s15)
  exact h110 hm _s17 _s16 _s6 _s10 _s13

private theorem h991 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117,-119] := by
  intro v0 v1
  have _s0 : ¬p 10 := fun arg => h987 hm arg v1
  have _s1 : ¬p 117 := fun arg => h763 hm arg _s0
  have _s2 : p 33 := Classical.byContradiction (fun arg => h773 hm v1 arg _s1)
  have _s3 : ¬p 87 := fun arg => h899 hm _s2 arg
  have _s4 : ¬p 115 := fun arg => h745 hm arg _s0
  have _s5 : ¬p 112 := fun arg => h716 hm arg _s0
  have _s6 : ¬p 108 := fun arg => h674 hm arg _s0
  have _s7 : ¬p 30 := fun arg => h976 hm v0 arg
  have _s8 : ¬p 107 := fun arg => h672 hm arg _s7
  have _s9 : ¬p 9 := fun arg => h988 hm arg _s8 v1
  have _s10 : ¬p 114 := fun arg => h751 hm arg _s9 _s4 v0
  have _s11 : ¬p 8 := fun arg => h975 hm _s10 arg
  have _s12 : ¬p 40 := fun arg => h35 hm arg _s11
  have _s13 : ¬p 111 := fun arg => h713 hm arg _s11
  have _s14 : ¬p 5 := fun arg => h989 hm arg _s12 v1
  have _s15 : p 4 := Classical.byContradiction (fun arg => h990 hm arg _s12 v1)
  have _s16 : p 105 := Classical.byContradiction (fun arg => h955 hm arg _s15)
  have _s17 : ¬p 28 := fun arg => h459 hm _s3 _s15 arg
  have _s18 : p 106 := Classical.byContradiction (fun arg => h957 hm _s16 _s14 arg _s8 _s6)
  have _s19 : ¬p 7 := fun arg => h688 hm arg _s2 _s16
  have _s20 : ¬p 113 := fun arg => h720 hm arg _s17
  have _s21 : p 6 := Classical.byContradiction (fun arg => h668 hm _s18 arg)
  have _s22 : ¬p 110 := fun arg => h722 hm arg _s19 _s13 _s5 _s20
  exact h967 hm _s22 _s21

private theorem h992 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119] := by
  intro v0
  have _s0 : ¬p 93 := fun arg => h920 hm arg
  have _s1 : ¬p 94 := fun arg => h921 hm arg
  have _s2 : ¬p 82 := fun arg => h930 hm arg
  have _s3 : p 32 := Classical.byContradiction (fun arg => h767 hm v0 arg)
  have _s4 : ¬p 2 := fun arg => h533 hm _s0 arg _s3
  have _s5 : ¬p 47 := fun arg => h65 hm arg _s4
  have _s6 : ¬p 79 := fun arg => h377 hm arg _s4
  have _s7 : ¬p 10 := fun arg => h987 hm arg v0
  have _s8 : ¬p 83 := fun arg => h389 hm arg _s7
  have _s9 : ¬p 117 := fun arg => h763 hm arg _s7
  have _s10 : p 33 := Classical.byContradiction (fun arg => h773 hm v0 arg _s9)
  have _s11 : ¬p 89 := fun arg => h900 hm _s10 arg
  have _s12 : p 116 := Classical.byContradiction (fun arg => h991 hm arg v0)
  have _s13 : p 30 := Classical.byContradiction (fun arg => h749 hm _s12 arg)
  have _s14 : p 78 := Classical.byContradiction (fun arg => h871 hm arg _s13)
  have _s15 : ¬p 4 := fun arg => h536 hm _s1 arg _s13
  have _s16 : ¬p 19 := fun arg => h889 hm arg _s14
  have _s17 : ¬p 48 := fun arg => h68 hm arg _s15
  have _s18 : p 40 := Classical.byContradiction (fun arg => h990 hm _s15 arg v0)
  have _s19 : ¬p 46 := fun arg => h72 hm arg _s16 _s5 _s17
  have _s20 : p 8 := Classical.byContradiction (fun arg => h35 hm _s18 arg)
  have _s21 : ¬p 18 := fun arg => h792 hm _s19 arg
  have _s22 : ¬p 24 := fun arg => h465 hm _s11 _s20 arg
  have _s23 : p 114 := Classical.byContradiction (fun arg => h975 hm arg _s20)
  have _s24 : ¬p 84 := fun arg => h393 hm arg _s21
  have _s25 : ¬p 81 := fun arg => h384 hm arg _s22
  have _s26 : ¬p 31 := fun arg => h979 hm arg _s23
  exact h874 hm _s14 _s26 _s6 _s25 _s2 _s8 _s24

private theorem h993 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : ¬p 118 := fun arg => h992 hm arg
  exact h982 hm _s0 v0

private theorem h994 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h993 hm arg
  exact h19 hm v0 _s0

private theorem h995 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h993 hm arg
  exact h452 hm v0 _s0

private theorem h996 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h993 hm arg
  exact h609 hm v0 _s0

private theorem h997 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h993 hm arg
  exact h669 hm v0 _s0

private theorem h998 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h993 hm arg
  exact h714 hm v0 _s0

private theorem h999 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h993 hm arg
  exact h746 hm v0 _s0

private theorem h1000 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : ¬p 68 := fun arg => h846 hm arg
  have _s1 : ¬p 115 := fun arg => h999 hm arg
  have _s2 : ¬p 94 := fun arg => h921 hm arg
  have _s3 : ¬p 106 := fun arg => h997 hm arg
  have _s4 : ¬p 69 := fun arg => h847 hm arg
  have _s5 : ¬p 53 := fun arg => h927 hm arg
  have _s6 : p 8 := Classical.byContradiction (fun arg => h35 hm v0 arg)
  have _s7 : ¬p 9 := fun arg => h36 hm v0 arg
  have _s8 : p 57 := Classical.byContradiction (fun arg => h807 hm arg _s6)
  have _s9 : ¬p 18 := fun arg => h234 hm _s0 _s6 arg
  have _s10 : p 114 := Classical.byContradiction (fun arg => h975 hm arg _s6)
  have _s11 : ¬p 55 := fun arg => h122 hm arg _s9
  have _s12 : p 116 := Classical.byContradiction (fun arg => h751 hm _s10 _s7 _s1 arg)
  have _s13 : p 30 := Classical.byContradiction (fun arg => h749 hm _s12 arg)
  have _s14 : ¬p 4 := fun arg => h536 hm _s2 arg _s13
  have _s15 : p 107 := Classical.byContradiction (fun arg => h673 hm arg _s6 _s13)
  have _s16 : ¬p 105 := fun arg => h665 hm arg _s14
  have _s17 : p 108 := Classical.byContradiction (fun arg => h963 hm _s15 _s7 _s16 _s3 arg)
  have _s18 : p 10 := Classical.byContradiction (fun arg => h674 hm _s17 arg)
  have _s19 : p 28 := Classical.byContradiction (fun arg => h675 hm _s17 arg)
  have _s20 : ¬p 16 := fun arg => h237 hm _s4 _s18 arg
  have _s21 : p 102 := Classical.byContradiction (fun arg => h616 hm arg _s6 _s19)
  have _s22 : ¬p 44 := fun arg => h51 hm arg _s20
  have _s23 : ¬p 56 := fun arg => h125 hm arg _s20
  have _s24 : ¬p 3 := fun arg => h942 hm arg _s21
  have _s25 : ¬p 45 := fun arg => h59 hm arg _s24 _s22
  have _s26 : p 54 := Classical.byContradiction (fun arg => h154 hm _s8 _s7 _s5 arg _s11 _s23)
  have _s27 : ¬p 2 := fun arg => h789 hm _s25 arg
  exact h118 hm _s26 _s27

private theorem h1001 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,5,-10,40] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 106 := fun arg => h997 hm arg
  have _s1 : ¬p 40 := fun arg => h1000 hm arg
  have _s2 : ¬p 105 := fun arg => h665 hm arg v1
  have _s3 : ¬p 38 := fun arg => h29 hm arg v1
  have _s4 : ¬p 116 := fun arg => h978 hm v2 arg
  have _s5 : ¬p 30 := fun arg => h976 hm _s4 arg
  have _s6 : ¬p 107 := fun arg => h672 hm arg _s5
  have _s7 : p 11 := Classical.byContradiction (fun arg => h965 hm v0 arg _s2 _s0 _s6)
  have _s8 : p 29 := Classical.byContradiction (fun arg => h966 hm v0 arg _s2 _s0 _s6)
  have _s9 : ¬p 41 := fun arg => h39 hm arg _s7
  have _s10 : ¬p 99 := fun arg => h646 hm v2 _s8 arg
  have _s11 : p 37 := Classical.byContradiction (fun arg => h786 hm arg _s3 v3 _s1 _s9)
  have _s12 : ¬p 2 := fun arg => h936 hm _s10 arg
  exact h26 hm _s11 _s12

private theorem h1002 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,49,47] := by
  intro v0 v1 v2
  have _s0 : p 2 := Classical.byContradiction (fun arg => h26 hm v0 arg)
  have _s1 : ¬p 3 := fun arg => h27 hm v0 arg
  have _s2 : p 45 := Classical.byContradiction (fun arg => h789 hm arg _s0)
  have _s3 : ¬p 47 := fun arg => h75 hm arg _s1 v2 v1
  have _s4 : p 44 := Classical.byContradiction (fun arg => h59 hm _s2 _s1 arg)
  have _s5 : ¬p 16 := fun arg => h67 hm _s3 _s0 arg
  exact h51 hm _s4 _s5

private theorem h1003 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : ¬p 118 := fun arg => h992 hm arg
  have _s1 : p 10 := Classical.byContradiction (fun arg => h38 hm v0 arg)
  have _s2 : ¬p 11 := fun arg => h39 hm v0 arg
  have _s3 : p 117 := Classical.byContradiction (fun arg => h981 hm arg _s1)
  exact h769 hm _s3 _s2 _s0

private theorem h1004 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5,47,40] := by
  intro v0 v1 v2
  have _s0 : ¬p 41 := fun arg => h1003 hm arg
  have _s1 : ¬p 40 := fun arg => h1000 hm arg
  have _s2 : ¬p 38 := fun arg => h29 hm arg v0
  have _s3 : ¬p 48 := fun arg => h68 hm arg v0
  have _s4 : p 37 := Classical.byContradiction (fun arg => h786 hm arg _s2 v2 _s1 _s0)
  exact h1002 hm _s4 _s3 v1

private theorem h1005 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-5,40] := by
  intro v0 v1 v2
  have _s0 : ¬p 41 := fun arg => h1003 hm arg
  have _s1 : ¬p 40 := fun arg => h1000 hm arg
  have _s2 : p 5 := Classical.byContradiction (fun arg => h31 hm v0 v1 arg)
  have _s3 : p 37 := Classical.byContradiction (fun arg => h786 hm arg v0 v2 _s1 _s0)
  have _s4 : ¬p 47 := fun arg => h797 hm _s2 arg
  have _s5 : p 2 := Classical.byContradiction (fun arg => h26 hm _s3 arg)
  have _s6 : ¬p 3 := fun arg => h27 hm _s3 arg
  have _s7 : ¬p 16 := fun arg => h67 hm _s4 _s5 arg
  have _s8 : p 45 := Classical.byContradiction (fun arg => h789 hm arg _s5)
  have _s9 : ¬p 44 := fun arg => h51 hm arg _s7
  exact h59 hm _s8 _s6 _s9

private theorem h1006 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9,40] := by
  intro v0 v1
  have _s0 : ¬p 68 := fun arg => h846 hm arg
  have _s1 : ¬p 40 := fun arg => h1000 hm arg
  have _s2 : ¬p 106 := fun arg => h997 hm arg
  have _s3 : ¬p 69 := fun arg => h847 hm arg
  have _s4 : ¬p 18 := fun arg => h234 hm _s0 v0 arg
  have _s5 : p 9 := Classical.byContradiction (fun arg => h37 hm _s1 v0 arg)
  have _s6 : ¬p 46 := fun arg => h63 hm arg _s4
  have _s7 : ¬p 116 := fun arg => h978 hm _s5 arg
  have _s8 : ¬p 30 := fun arg => h976 hm _s7 arg
  have _s9 : ¬p 107 := fun arg => h672 hm arg _s8
  have _s10 : p 4 := Classical.byContradiction (fun arg => h1004 hm arg _s6 v1)
  have _s11 : p 48 := Classical.byContradiction (fun arg => h793 hm arg _s10)
  have _s12 : p 105 := Classical.byContradiction (fun arg => h955 hm arg _s10)
  have _s13 : p 38 := Classical.byContradiction (fun arg => h1005 hm arg _s10 v1)
  have _s14 : ¬p 5 := fun arg => h30 hm _s13 arg
  have _s15 : p 108 := Classical.byContradiction (fun arg => h957 hm _s12 _s14 _s2 _s9 arg)
  have _s16 : p 47 := Classical.byContradiction (fun arg => h79 hm _s11 _s14 _s6 arg)
  have _s17 : p 10 := Classical.byContradiction (fun arg => h674 hm _s15 arg)
  have _s18 : p 16 := Classical.byContradiction (fun arg => h66 hm _s16 arg)
  exact h237 hm _s3 _s17 _s18

private theorem h1007 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5,7] := by
  intro v0 v1
  have _s0 : ¬p 94 := fun arg => h921 hm arg
  have _s1 : ¬p 106 := fun arg => h997 hm arg
  have _s2 : ¬p 41 := fun arg => h1003 hm arg
  have _s3 : ¬p 111 := fun arg => h998 hm arg
  have _s4 : ¬p 39 := fun arg => h32 hm arg v1
  have _s5 : ¬p 8 := fun arg => h1006 hm arg _s4
  have _s6 : ¬p 107 := fun arg => h671 hm arg _s5
  have _s7 : ¬p 110 := fun arg => h710 hm arg v1
  have _s8 : ¬p 30 := fun arg => h536 hm _s0 v0 arg
  have _s9 : p 105 := Classical.byContradiction (fun arg => h955 hm arg v0)
  have _s10 : p 38 := Classical.byContradiction (fun arg => h1005 hm arg v0 _s4)
  have _s11 : ¬p 112 := fun arg => h717 hm arg _s8
  have _s12 : ¬p 5 := fun arg => h30 hm _s10 arg
  have _s13 : p 108 := Classical.byContradiction (fun arg => h957 hm _s9 _s12 _s1 _s6 arg)
  have _s14 : p 10 := Classical.byContradiction (fun arg => h674 hm _s13 arg)
  have _s15 : p 28 := Classical.byContradiction (fun arg => h675 hm _s13 arg)
  have _s16 : p 11 := Classical.byContradiction (fun arg => h40 hm _s2 _s14 arg)
  have _s17 : p 113 := Classical.byContradiction (fun arg => h968 hm arg _s15)
  have _s18 : ¬p 29 := fun arg => h700 hm _s16 arg _s9
  exact h738 hm _s17 _s18 _s7 _s3 _s11

private theorem h1008 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : ¬p 41 := fun arg => h1003 hm arg
  have _s1 : ¬p 40 := fun arg => h1000 hm arg
  have _s2 : ¬p 65 := fun arg => h843 hm arg
  have _s3 : ¬p 100 := fun arg => h996 hm arg
  have _s4 : ¬p 39 := fun arg => h32 hm arg v0
  have _s5 : ¬p 101 := fun arg => h611 hm arg v0
  have _s6 : ¬p 8 := fun arg => h1006 hm arg _s4
  have _s7 : ¬p 102 := fun arg => h614 hm arg _s6
  have _s8 : ¬p 4 := fun arg => h1007 hm arg v0
  have _s9 : ¬p 38 := fun arg => h29 hm arg _s8
  have _s10 : p 37 := Classical.byContradiction (fun arg => h786 hm arg _s9 _s4 _s1 _s0)
  have _s11 : p 2 := Classical.byContradiction (fun arg => h26 hm _s10 arg)
  have _s12 : ¬p 3 := fun arg => h27 hm _s10 arg
  have _s13 : ¬p 24 := fun arg => h225 hm _s2 _s11 arg
  have _s14 : p 99 := Classical.byContradiction (fun arg => h936 hm arg _s11)
  have _s15 : ¬p 104 := fun arg => h621 hm arg _s13
  exact h939 hm _s14 _s12 _s3 _s5 _s7 _s15

private theorem h1009 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h1008 hm arg)
  exact h799 hm v0 _s0

private theorem h1010 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h1008 hm arg)
  have _s1 : ¬p 67 := fun arg => h845 hm arg
  exact h231 hm _s1 _s0 v0

private theorem h1011 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h1008 hm arg)
  have _s1 : ¬p 95 := fun arg => h922 hm arg
  exact h539 hm _s1 _s0 v0

private theorem h1012 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h1008 hm arg)
  exact h967 hm v0 _s0

private theorem h1013 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : p 52 := Classical.byContradiction (fun arg => h1009 hm arg)
  exact h802 hm v0 _s0

private theorem h1014 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1010 hm arg
  exact h84 hm v0 _s0

private theorem h1015 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1010 hm arg
  exact h119 hm v0 _s0

private theorem h1016 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1010 hm arg
  exact h167 hm v0 _s0

private theorem h1017 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1010 hm arg
  exact h310 hm v0 _s0

private theorem h1018 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1010 hm arg
  exact h390 hm v0 _s0

private theorem h1019 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1010 hm arg
  exact h470 hm v0 _s0

private theorem h1020 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h1011 hm arg
  exact h17 hm v0 _s0

private theorem h1021 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h1011 hm arg
  exact h298 hm v0 _s0

private theorem h1022 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h1011 hm arg
  exact h378 hm v0 _s0

private theorem h1023 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h1011 hm arg
  exact h458 hm v0 _s0

private theorem h1024 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h1011 hm arg
  exact h615 hm v0 _s0

private theorem h1025 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h1011 hm arg
  exact h675 hm v0 _s0

private theorem h1026 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h1011 hm arg
  exact h720 hm v0 _s0

private theorem h1027 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,5] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h1008 hm arg)
  have _s1 : ¬p 41 := fun arg => h1003 hm arg
  have _s2 : ¬p 40 := fun arg => h1000 hm arg
  have _s3 : ¬p 38 := fun arg => h29 hm arg v1
  have _s4 : p 7 := Classical.byContradiction (fun arg => h34 hm v0 _s0 arg)
  have _s5 : p 46 := Classical.byContradiction (fun arg => h1004 hm v1 arg v0)
  have _s6 : p 37 := Classical.byContradiction (fun arg => h786 hm arg _s3 v0 _s2 _s1)
  have _s7 : ¬p 50 := fun arg => h804 hm _s4 arg
  have _s8 : p 18 := Classical.byContradiction (fun arg => h63 hm _s5 arg)
  have _s9 : p 2 := Classical.byContradiction (fun arg => h26 hm _s6 arg)
  exact h88 hm _s7 _s9 _s8

private theorem h1028 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8,52] := by
  intro v0 v1
  have _s0 : ¬p 41 := fun arg => h1003 hm arg
  have _s1 : p 6 := Classical.byContradiction (fun arg => h1008 hm arg)
  have _s2 : p 110 := Classical.byContradiction (fun arg => h1012 hm arg)
  have _s3 : ¬p 113 := fun arg => h1026 hm arg
  have _s4 : ¬p 111 := fun arg => h998 hm arg
  have _s5 : ¬p 49 := fun arg => h1014 hm arg
  have _s6 : p 52 := Classical.byContradiction (fun arg => h1009 hm arg)
  have _s7 : p 50 := Classical.byContradiction (fun arg => h110 hm _s6 v0 _s5 arg v1)
  have _s8 : p 112 := Classical.byContradiction (fun arg => h722 hm _s2 v0 _s4 arg _s3)
  have _s9 : p 18 := Classical.byContradiction (fun arg => h87 hm _s7 arg)
  have _s10 : p 10 := Classical.byContradiction (fun arg => h716 hm _s8 arg)
  have _s11 : p 61 := Classical.byContradiction (fun arg => h171 hm arg _s1 _s9)
  have _s12 : p 11 := Classical.byContradiction (fun arg => h40 hm _s0 _s10 arg)
  exact h826 hm _s12 _s11

private theorem h1029 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : ¬p 51 := fun arg => h89 hm arg v0
  have _s1 : p 39 := Classical.byContradiction (fun arg => h1027 hm arg v0)
  have _s2 : ¬p 7 := fun arg => h33 hm _s1 arg
  exact h1028 hm _s2 _s0

private theorem h1030 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h1029 hm arg)
  exact h793 hm v0 _s0

private theorem h1031 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h1029 hm arg)
  have _s1 : ¬p 94 := fun arg => h921 hm arg
  exact h536 hm _s1 _s0 v0

private theorem h1032 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h1029 hm arg)
  exact h955 hm v0 _s0

private theorem h1033 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 48 := Classical.byContradiction (fun arg => h1030 hm arg)
  exact h795 hm v0 _s0

private theorem h1034 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1031 hm arg
  exact h18 hm v0 _s0

private theorem h1035 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1031 hm arg
  exact h375 hm v0 _s0

private theorem h1036 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1031 hm arg
  exact h455 hm v0 _s0

private theorem h1037 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1031 hm arg
  exact h612 hm v0 _s0

private theorem h1038 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1031 hm arg
  exact h672 hm v0 _s0

private theorem h1039 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1031 hm arg
  exact h717 hm v0 _s0

private theorem h1040 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1031 hm arg
  exact h749 hm v0 _s0

private theorem h1041 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := by
  intro v0
  have _s0 : p 105 := Classical.byContradiction (fun arg => h1032 hm arg)
  have _s1 : ¬p 106 := fun arg => h997 hm arg
  have _s2 : ¬p 107 := fun arg => h1038 hm arg
  have _s3 : ¬p 108 := fun arg => h1025 hm arg
  exact h957 hm _s0 v0 _s1 _s2 _s3

private theorem h1042 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := by
  intro v0
  have _s0 : ¬p 112 := fun arg => h1039 hm arg
  have _s1 : p 110 := Classical.byContradiction (fun arg => h1012 hm arg)
  have _s2 : ¬p 113 := fun arg => h1026 hm arg
  have _s3 : ¬p 111 := fun arg => h998 hm arg
  exact h722 hm _s1 v0 _s3 _s0 _s2

private theorem h1043 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h1041 hm arg)
  exact h30 hm v0 _s0

private theorem h1044 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h1041 hm arg)
  exact h796 hm _s0 v0

private theorem h1045 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h1041 hm arg)
  exact h797 hm _s0 v0

private theorem h1046 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h1041 hm arg)
  have _s1 : p 52 := Classical.byContradiction (fun arg => h1009 hm arg)
  exact h109 hm _s0 v0 _s1

private theorem h1047 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h1042 hm arg)
  exact h33 hm v0 _s0

private theorem h1048 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h1042 hm arg)
  exact h804 hm _s0 v0

private theorem h1049 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h1042 hm arg)
  exact h805 hm _s0 v0

private theorem h1050 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 38 := fun arg => h1043 hm arg
  have _s1 : ¬p 39 := fun arg => h1047 hm arg
  have _s2 : p 4 := Classical.byContradiction (fun arg => h1029 hm arg)
  exact h1005 hm _s0 _s2 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h1050 hm)

theorem decoded : (numeric data).relabel (decode 6 10) = specification 6 10 [] := by rfl

theorem covered : (specification 6 10 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 6 10) unsat

#print axioms covered

end Green28R06.Pair06x10

