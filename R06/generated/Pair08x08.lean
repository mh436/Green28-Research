import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair08x08

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [-8,7],
   [-10,9],
   [-12,11],
   [-14,13],
   [-16,15],
   [-18,17],
   [2],
   [18],
   [-20,19],
   [-22,21],
   [-24,23],
   [-26,25],
   [-28,27],
   [-30,29],
   [-32,31],
   [-34,33],
   [-36,35],
   [20],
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
   [-45,17],
   [-45,-18]]

private def chunk2 : List (List Int) :=
  [[45,-17,18],
   [37,38,39,40,41,42,43,44,45],
   [-46,1],
   [-46,19],
   [46,-1,-19],
   [-46,2],
   [-46,20],
   [-47,1],
   [-47,21],
   [47,-1,-21],
   [-48,3],
   [-48,19],
   [48,-3,-19],
   [-47,2,48],
   [-47,22,48],
   [-2,-22,-48],
   [-48,4,47],
   [-48,20,47],
   [-4,-20,-47],
   [-49,1],
   [-49,23],
   [49,-1,-23],
   [-50,3],
   [-50,21]]

private def chunk3 : List (List Int) :=
  [[50,-3,-21],
   [-51,5],
   [-51,19],
   [51,-5,-19],
   [-49,2,50,51],
   [-49,24,50,51],
   [-2,-24,-50],
   [-2,-24,-51],
   [-50,4,49,51],
   [-50,22,49,51],
   [-4,-22,-49],
   [-4,-22,-51],
   [-51,6,49,50],
   [-51,20,49,50],
   [-6,-20,-49],
   [-6,-20,-50],
   [-52,1],
   [-52,25],
   [52,-1,-25],
   [-53,3],
   [-53,23],
   [53,-3,-23],
   [-54,5],
   [-54,21]]

private def chunk4 : List (List Int) :=
  [[54,-5,-21],
   [-55,7],
   [-55,19],
   [55,-7,-19],
   [-52,2,53,54,55],
   [-52,26,53,54,55],
   [-2,-26,-53],
   [-2,-26,-54],
   [-2,-26,-55],
   [-53,4,52,54,55],
   [-53,24,52,54,55],
   [-4,-24,-52],
   [-4,-24,-54],
   [-4,-24,-55],
   [-54,6,52,53,55],
   [-54,22,52,53,55],
   [-6,-22,-52],
   [-6,-22,-53],
   [-6,-22,-55],
   [-55,8,52,53,54],
   [-55,20,52,53,54],
   [-8,-20,-52],
   [-8,-20,-53],
   [-8,-20,-54]]

private def chunk5 : List (List Int) :=
  [[-56,1],
   [-56,27],
   [56,-1,-27],
   [-57,3],
   [-57,25],
   [57,-3,-25],
   [-58,5],
   [-58,23],
   [58,-5,-23],
   [-59,7],
   [-59,21],
   [59,-7,-21],
   [-60,9],
   [-60,19],
   [60,-9,-19],
   [-56,2,57,58,59,60],
   [-56,28,57,58,59,60],
   [-2,-28,-57],
   [-2,-28,-58],
   [-2,-28,-59],
   [-2,-28,-60],
   [-57,4,56,58,59,60],
   [-57,26,56,58,59,60],
   [-4,-26,-56]]

private def chunk6 : List (List Int) :=
  [[-4,-26,-58],
   [-4,-26,-59],
   [-4,-26,-60],
   [-58,6,56,57,59,60],
   [-58,24,56,57,59,60],
   [-6,-24,-56],
   [-6,-24,-57],
   [-6,-24,-59],
   [-6,-24,-60],
   [-59,8,56,57,58,60],
   [-59,22,56,57,58,60],
   [-8,-22,-56],
   [-8,-22,-57],
   [-8,-22,-58],
   [-8,-22,-60],
   [-60,10,56,57,58,59],
   [-60,20,56,57,58,59],
   [-10,-20,-56],
   [-10,-20,-57],
   [-10,-20,-58],
   [-10,-20,-59],
   [-61,1],
   [-61,29],
   [61,-1,-29]]

private def chunk7 : List (List Int) :=
  [[-62,3],
   [-62,27],
   [62,-3,-27],
   [-63,5],
   [-63,25],
   [63,-5,-25],
   [-64,7],
   [-64,23],
   [64,-7,-23],
   [-65,9],
   [-65,21],
   [65,-9,-21],
   [-66,11],
   [-66,19],
   [66,-11,-19],
   [-61,2,62,63,64,65,66],
   [-61,30,62,63,64,65,66],
   [-2,-30,-62],
   [-2,-30,-63],
   [-2,-30,-64],
   [-2,-30,-65],
   [-2,-30,-66],
   [-62,4,61,63,64,65,66],
   [-62,28,61,63,64,65,66]]

private def chunk8 : List (List Int) :=
  [[-4,-28,-61],
   [-4,-28,-63],
   [-4,-28,-64],
   [-4,-28,-65],
   [-4,-28,-66],
   [-63,6,61,62,64,65,66],
   [-63,26,61,62,64,65,66],
   [-6,-26,-61],
   [-6,-26,-62],
   [-6,-26,-64],
   [-6,-26,-65],
   [-6,-26,-66],
   [-64,8,61,62,63,65,66],
   [-64,24,61,62,63,65,66],
   [-8,-24,-61],
   [-8,-24,-62],
   [-8,-24,-63],
   [-8,-24,-65],
   [-8,-24,-66],
   [-65,10,61,62,63,64,66],
   [-65,22,61,62,63,64,66],
   [-10,-22,-61],
   [-10,-22,-62],
   [-10,-22,-63]]

private def chunk9 : List (List Int) :=
  [[-10,-22,-64],
   [-10,-22,-66],
   [-66,12,61,62,63,64,65],
   [-66,20,61,62,63,64,65],
   [-12,-20,-61],
   [-12,-20,-62],
   [-12,-20,-63],
   [-12,-20,-64],
   [-12,-20,-65],
   [-67,1],
   [-67,31],
   [67,-1,-31],
   [-68,3],
   [-68,29],
   [68,-3,-29],
   [-69,5],
   [-69,27],
   [69,-5,-27],
   [-70,7],
   [-70,25],
   [70,-7,-25],
   [-71,9],
   [-71,23],
   [71,-9,-23]]

private def chunk10 : List (List Int) :=
  [[-72,11],
   [-72,21],
   [72,-11,-21],
   [-73,13],
   [-73,19],
   [73,-13,-19],
   [-67,2,68,69,70,71,72,73],
   [-67,32,68,69,70,71,72,73],
   [-2,-32,-68],
   [-2,-32,-69],
   [-2,-32,-70],
   [-2,-32,-71],
   [-2,-32,-72],
   [-2,-32,-73],
   [-68,4,67,69,70,71,72,73],
   [-68,30,67,69,70,71,72,73],
   [-4,-30,-67],
   [-4,-30,-69],
   [-4,-30,-70],
   [-4,-30,-71],
   [-4,-30,-72],
   [-4,-30,-73],
   [-69,6,67,68,70,71,72,73],
   [-69,28,67,68,70,71,72,73]]

private def chunk11 : List (List Int) :=
  [[-6,-28,-67],
   [-6,-28,-68],
   [-6,-28,-70],
   [-6,-28,-71],
   [-6,-28,-72],
   [-6,-28,-73],
   [-70,8,67,68,69,71,72,73],
   [-70,26,67,68,69,71,72,73],
   [-8,-26,-67],
   [-8,-26,-68],
   [-8,-26,-69],
   [-8,-26,-71],
   [-8,-26,-72],
   [-8,-26,-73],
   [-71,10,67,68,69,70,72,73],
   [-71,24,67,68,69,70,72,73],
   [-10,-24,-67],
   [-10,-24,-68],
   [-10,-24,-69],
   [-10,-24,-70],
   [-10,-24,-72],
   [-10,-24,-73],
   [-72,12,67,68,69,70,71,73],
   [-72,22,67,68,69,70,71,73]]

private def chunk12 : List (List Int) :=
  [[-12,-22,-67],
   [-12,-22,-68],
   [-12,-22,-69],
   [-12,-22,-70],
   [-12,-22,-71],
   [-12,-22,-73],
   [-73,14,67,68,69,70,71,72],
   [-73,20,67,68,69,70,71,72],
   [-14,-20,-67],
   [-14,-20,-68],
   [-14,-20,-69],
   [-14,-20,-70],
   [-14,-20,-71],
   [-14,-20,-72],
   [-74,1],
   [-74,33],
   [74,-1,-33],
   [-75,3],
   [-75,31],
   [75,-3,-31],
   [-76,5],
   [-76,29],
   [76,-5,-29],
   [-77,7]]

private def chunk13 : List (List Int) :=
  [[-77,27],
   [77,-7,-27],
   [-78,9],
   [-78,25],
   [78,-9,-25],
   [-79,11],
   [-79,23],
   [79,-11,-23],
   [-80,13],
   [-80,21],
   [80,-13,-21],
   [-81,15],
   [-81,19],
   [81,-15,-19],
   [-74,2,75,76,77,78,79,80,81],
   [-74,34,75,76,77,78,79,80,81],
   [-2,-34,-75],
   [-2,-34,-76],
   [-2,-34,-77],
   [-2,-34,-78],
   [-2,-34,-79],
   [-2,-34,-80],
   [-2,-34,-81],
   [-75,4,74,76,77,78,79,80,81]]

private def chunk14 : List (List Int) :=
  [[-75,32,74,76,77,78,79,80,81],
   [-4,-32,-74],
   [-4,-32,-76],
   [-4,-32,-77],
   [-4,-32,-78],
   [-4,-32,-79],
   [-4,-32,-80],
   [-4,-32,-81],
   [-76,6,74,75,77,78,79,80,81],
   [-76,30,74,75,77,78,79,80,81],
   [-6,-30,-74],
   [-6,-30,-75],
   [-6,-30,-77],
   [-6,-30,-78],
   [-6,-30,-79],
   [-6,-30,-80],
   [-6,-30,-81],
   [-77,8,74,75,76,78,79,80,81],
   [-77,28,74,75,76,78,79,80,81],
   [-8,-28,-74],
   [-8,-28,-75],
   [-8,-28,-76],
   [-8,-28,-78],
   [-8,-28,-79]]

private def chunk15 : List (List Int) :=
  [[-8,-28,-80],
   [-8,-28,-81],
   [-78,10,74,75,76,77,79,80,81],
   [-78,26,74,75,76,77,79,80,81],
   [-10,-26,-74],
   [-10,-26,-75],
   [-10,-26,-76],
   [-10,-26,-77],
   [-10,-26,-79],
   [-10,-26,-80],
   [-10,-26,-81],
   [-79,12,74,75,76,77,78,80,81],
   [-79,24,74,75,76,77,78,80,81],
   [-12,-24,-74],
   [-12,-24,-75],
   [-12,-24,-76],
   [-12,-24,-77],
   [-12,-24,-78],
   [-12,-24,-80],
   [-12,-24,-81],
   [-80,14,74,75,76,77,78,79,81],
   [-80,22,74,75,76,77,78,79,81],
   [-14,-22,-74],
   [-14,-22,-75]]

private def chunk16 : List (List Int) :=
  [[-14,-22,-76],
   [-14,-22,-77],
   [-14,-22,-78],
   [-14,-22,-79],
   [-14,-22,-81],
   [-81,16,74,75,76,77,78,79,80],
   [-81,20,74,75,76,77,78,79,80],
   [-16,-20,-74],
   [-16,-20,-75],
   [-16,-20,-76],
   [-16,-20,-77],
   [-16,-20,-78],
   [-16,-20,-79],
   [-16,-20,-80],
   [-82,1],
   [-82,35],
   [82,-1,-35],
   [-83,3],
   [-83,33],
   [83,-3,-33],
   [-84,5],
   [-84,31],
   [84,-5,-31],
   [-85,7]]

private def chunk17 : List (List Int) :=
  [[-85,29],
   [85,-7,-29],
   [-86,9],
   [-86,27],
   [86,-9,-27],
   [-87,11],
   [-87,25],
   [87,-11,-25],
   [-88,13],
   [-88,23],
   [88,-13,-23],
   [-89,15],
   [-89,21],
   [89,-15,-21],
   [-90,17],
   [-90,19],
   [90,-17,-19],
   [-82,2,83,84,85,86,87,88,89,90],
   [-82,36,83,84,85,86,87,88,89,90],
   [-2,-36,-83],
   [-2,-36,-84],
   [-2,-36,-85],
   [-2,-36,-86],
   [-2,-36,-87]]

private def chunk18 : List (List Int) :=
  [[-2,-36,-88],
   [-2,-36,-89],
   [-2,-36,-90],
   [-83,4,82,84,85,86,87,88,89,90],
   [-83,34,82,84,85,86,87,88,89,90],
   [-4,-34,-82],
   [-4,-34,-84],
   [-4,-34,-85],
   [-4,-34,-86],
   [-4,-34,-87],
   [-4,-34,-88],
   [-4,-34,-89],
   [-4,-34,-90],
   [-84,6,82,83,85,86,87,88,89,90],
   [-84,32,82,83,85,86,87,88,89,90],
   [-6,-32,-82],
   [-6,-32,-83],
   [-6,-32,-85],
   [-6,-32,-86],
   [-6,-32,-87],
   [-6,-32,-88],
   [-6,-32,-89],
   [-6,-32,-90],
   [-85,8,82,83,84,86,87,88,89,90]]

private def chunk19 : List (List Int) :=
  [[-85,30,82,83,84,86,87,88,89,90],
   [-8,-30,-82],
   [-8,-30,-83],
   [-8,-30,-84],
   [-8,-30,-86],
   [-8,-30,-87],
   [-8,-30,-88],
   [-8,-30,-89],
   [-8,-30,-90],
   [-86,10,82,83,84,85,87,88,89,90],
   [-86,28,82,83,84,85,87,88,89,90],
   [-10,-28,-82],
   [-10,-28,-83],
   [-10,-28,-84],
   [-10,-28,-85],
   [-10,-28,-87],
   [-10,-28,-88],
   [-10,-28,-89],
   [-10,-28,-90],
   [-87,12,82,83,84,85,86,88,89,90],
   [-87,26,82,83,84,85,86,88,89,90],
   [-12,-26,-82],
   [-12,-26,-83],
   [-12,-26,-84]]

private def chunk20 : List (List Int) :=
  [[-12,-26,-85],
   [-12,-26,-86],
   [-12,-26,-88],
   [-12,-26,-89],
   [-12,-26,-90],
   [-88,14,82,83,84,85,86,87,89,90],
   [-88,24,82,83,84,85,86,87,89,90],
   [-14,-24,-82],
   [-14,-24,-83],
   [-14,-24,-84],
   [-14,-24,-85],
   [-14,-24,-86],
   [-14,-24,-87],
   [-14,-24,-89],
   [-14,-24,-90],
   [-89,16,82,83,84,85,86,87,88,90],
   [-89,22,82,83,84,85,86,87,88,90],
   [-16,-22,-82],
   [-16,-22,-83],
   [-16,-22,-84],
   [-16,-22,-85],
   [-16,-22,-86],
   [-16,-22,-87],
   [-16,-22,-88]]

private def chunk21 : List (List Int) :=
  [[-16,-22,-90],
   [-90,18,82,83,84,85,86,87,88,89],
   [-90,20,82,83,84,85,86,87,88,89],
   [-18,-20,-82],
   [-18,-20,-83],
   [-18,-20,-84],
   [-18,-20,-85],
   [-18,-20,-86],
   [-18,-20,-87],
   [-18,-20,-88],
   [-18,-20,-89],
   [-91,3],
   [-91,35],
   [91,-3,-35],
   [-92,5],
   [-92,33],
   [92,-5,-33],
   [-93,7],
   [-93,31],
   [93,-7,-31],
   [-94,9],
   [-94,29],
   [94,-9,-29],
   [-95,11]]

private def chunk22 : List (List Int) :=
  [[-95,27],
   [95,-11,-27],
   [-96,13],
   [-96,25],
   [96,-13,-25],
   [-97,15],
   [-97,23],
   [97,-15,-23],
   [-98,17],
   [-98,21],
   [98,-17,-21],
   [-91,4,92,93,94,95,96,97,98],
   [-91,36,92,93,94,95,96,97,98],
   [-4,-36,-92],
   [-4,-36,-93],
   [-4,-36,-94],
   [-4,-36,-95],
   [-4,-36,-96],
   [-4,-36,-97],
   [-4,-36,-98],
   [-92,6,91,93,94,95,96,97,98],
   [-92,34,91,93,94,95,96,97,98],
   [-6,-34,-91],
   [-6,-34,-93]]

private def chunk23 : List (List Int) :=
  [[-6,-34,-94],
   [-6,-34,-95],
   [-6,-34,-96],
   [-6,-34,-97],
   [-6,-34,-98],
   [-93,8,91,92,94,95,96,97,98],
   [-93,32,91,92,94,95,96,97,98],
   [-8,-32,-91],
   [-8,-32,-92],
   [-8,-32,-94],
   [-8,-32,-95],
   [-8,-32,-96],
   [-8,-32,-97],
   [-8,-32,-98],
   [-94,10,91,92,93,95,96,97,98],
   [-94,30,91,92,93,95,96,97,98],
   [-10,-30,-91],
   [-10,-30,-92],
   [-10,-30,-93],
   [-10,-30,-95],
   [-10,-30,-96],
   [-10,-30,-97],
   [-10,-30,-98],
   [-95,12,91,92,93,94,96,97,98]]

private def chunk24 : List (List Int) :=
  [[-95,28,91,92,93,94,96,97,98],
   [-12,-28,-91],
   [-12,-28,-92],
   [-12,-28,-93],
   [-12,-28,-94],
   [-12,-28,-96],
   [-12,-28,-97],
   [-12,-28,-98],
   [-96,14,91,92,93,94,95,97,98],
   [-96,26,91,92,93,94,95,97,98],
   [-14,-26,-91],
   [-14,-26,-92],
   [-14,-26,-93],
   [-14,-26,-94],
   [-14,-26,-95],
   [-14,-26,-97],
   [-14,-26,-98],
   [-97,16,91,92,93,94,95,96,98],
   [-97,24,91,92,93,94,95,96,98],
   [-16,-24,-91],
   [-16,-24,-92],
   [-16,-24,-93],
   [-16,-24,-94],
   [-16,-24,-95]]

private def chunk25 : List (List Int) :=
  [[-16,-24,-96],
   [-16,-24,-98],
   [-98,18,91,92,93,94,95,96,97],
   [-98,22,91,92,93,94,95,96,97],
   [-18,-22,-91],
   [-18,-22,-92],
   [-18,-22,-93],
   [-18,-22,-94],
   [-18,-22,-95],
   [-18,-22,-96],
   [-18,-22,-97],
   [-99,5],
   [-99,35],
   [99,-5,-35],
   [-100,7],
   [-100,33],
   [100,-7,-33],
   [-101,9],
   [-101,31],
   [101,-9,-31],
   [-102,11],
   [-102,29],
   [102,-11,-29],
   [-103,13]]

private def chunk26 : List (List Int) :=
  [[-103,27],
   [103,-13,-27],
   [-104,15],
   [-104,25],
   [104,-15,-25],
   [-105,17],
   [-105,23],
   [105,-17,-23],
   [-99,6,100,101,102,103,104,105],
   [-99,36,100,101,102,103,104,105],
   [-6,-36,-100],
   [-6,-36,-101],
   [-6,-36,-102],
   [-6,-36,-103],
   [-6,-36,-104],
   [-6,-36,-105],
   [-100,8,99,101,102,103,104,105],
   [-100,34,99,101,102,103,104,105],
   [-8,-34,-99],
   [-8,-34,-101],
   [-8,-34,-102],
   [-8,-34,-103],
   [-8,-34,-104],
   [-8,-34,-105]]

private def chunk27 : List (List Int) :=
  [[-101,10,99,100,102,103,104,105],
   [-101,32,99,100,102,103,104,105],
   [-10,-32,-99],
   [-10,-32,-100],
   [-10,-32,-102],
   [-10,-32,-103],
   [-10,-32,-104],
   [-10,-32,-105],
   [-102,12,99,100,101,103,104,105],
   [-102,30,99,100,101,103,104,105],
   [-12,-30,-99],
   [-12,-30,-100],
   [-12,-30,-101],
   [-12,-30,-103],
   [-12,-30,-104],
   [-12,-30,-105],
   [-103,14,99,100,101,102,104,105],
   [-103,28,99,100,101,102,104,105],
   [-14,-28,-99],
   [-14,-28,-100],
   [-14,-28,-101],
   [-14,-28,-102],
   [-14,-28,-104],
   [-14,-28,-105]]

private def chunk28 : List (List Int) :=
  [[-104,16,99,100,101,102,103,105],
   [-104,26,99,100,101,102,103,105],
   [-16,-26,-99],
   [-16,-26,-100],
   [-16,-26,-101],
   [-16,-26,-102],
   [-16,-26,-103],
   [-16,-26,-105],
   [-105,18,99,100,101,102,103,104],
   [-105,24,99,100,101,102,103,104],
   [-18,-24,-99],
   [-18,-24,-100],
   [-18,-24,-101],
   [-18,-24,-102],
   [-18,-24,-103],
   [-18,-24,-104],
   [-106,7],
   [-106,35],
   [106,-7,-35],
   [-107,9],
   [-107,33],
   [107,-9,-33],
   [-108,11],
   [-108,31]]

private def chunk29 : List (List Int) :=
  [[108,-11,-31],
   [-109,13],
   [-109,29],
   [109,-13,-29],
   [-110,15],
   [-110,27],
   [110,-15,-27],
   [-111,17],
   [-111,25],
   [111,-17,-25],
   [-106,8,107,108,109,110,111],
   [-106,36,107,108,109,110,111],
   [-8,-36,-107],
   [-8,-36,-108],
   [-8,-36,-109],
   [-8,-36,-110],
   [-8,-36,-111],
   [-107,10,106,108,109,110,111],
   [-107,34,106,108,109,110,111],
   [-10,-34,-106],
   [-10,-34,-108],
   [-10,-34,-109],
   [-10,-34,-110],
   [-10,-34,-111]]

private def chunk30 : List (List Int) :=
  [[-108,12,106,107,109,110,111],
   [-108,32,106,107,109,110,111],
   [-12,-32,-106],
   [-12,-32,-107],
   [-12,-32,-109],
   [-12,-32,-110],
   [-12,-32,-111],
   [-109,14,106,107,108,110,111],
   [-109,30,106,107,108,110,111],
   [-14,-30,-106],
   [-14,-30,-107],
   [-14,-30,-108],
   [-14,-30,-110],
   [-14,-30,-111],
   [-110,16,106,107,108,109,111],
   [-110,28,106,107,108,109,111],
   [-16,-28,-106],
   [-16,-28,-107],
   [-16,-28,-108],
   [-16,-28,-109],
   [-16,-28,-111],
   [-111,18,106,107,108,109,110],
   [-111,26,106,107,108,109,110],
   [-18,-26,-106]]

private def chunk31 : List (List Int) :=
  [[-18,-26,-107],
   [-18,-26,-108],
   [-18,-26,-109],
   [-18,-26,-110],
   [-112,9],
   [-112,35],
   [112,-9,-35],
   [-113,11],
   [-113,33],
   [113,-11,-33],
   [-114,13],
   [-114,31],
   [114,-13,-31],
   [-115,15],
   [-115,29],
   [115,-15,-29],
   [-116,17],
   [-116,27],
   [116,-17,-27],
   [-112,10,113,114,115,116],
   [-112,36,113,114,115,116],
   [-10,-36,-113],
   [-10,-36,-114],
   [-10,-36,-115]]

private def chunk32 : List (List Int) :=
  [[-10,-36,-116],
   [-113,12,112,114,115,116],
   [-113,34,112,114,115,116],
   [-12,-34,-112],
   [-12,-34,-114],
   [-12,-34,-115],
   [-12,-34,-116],
   [-114,14,112,113,115,116],
   [-114,32,112,113,115,116],
   [-14,-32,-112],
   [-14,-32,-113],
   [-14,-32,-115],
   [-14,-32,-116],
   [-115,16,112,113,114,116],
   [-115,30,112,113,114,116],
   [-16,-30,-112],
   [-16,-30,-113],
   [-16,-30,-114],
   [-16,-30,-116],
   [-116,18,112,113,114,115],
   [-116,28,112,113,114,115],
   [-18,-28,-112],
   [-18,-28,-113],
   [-18,-28,-114]]

private def chunk33 : List (List Int) :=
  [[-18,-28,-115],
   [-117,11],
   [-117,35],
   [117,-11,-35],
   [-118,13],
   [-118,33],
   [118,-13,-33],
   [-119,15],
   [-119,31],
   [119,-15,-31],
   [-120,17],
   [-120,29],
   [120,-17,-29],
   [-117,12,118,119,120],
   [-117,36,118,119,120],
   [-12,-36,-118],
   [-12,-36,-119],
   [-12,-36,-120],
   [-118,14,117,119,120],
   [-118,34,117,119,120],
   [-14,-34,-117],
   [-14,-34,-119],
   [-14,-34,-120],
   [-119,16,117,118,120]]

private def chunk34 : List (List Int) :=
  [[-119,32,117,118,120],
   [-16,-32,-117],
   [-16,-32,-118],
   [-16,-32,-120],
   [-120,18,117,118,119],
   [-120,30,117,118,119],
   [-18,-30,-117],
   [-18,-30,-118],
   [-18,-30,-119],
   [-121,13],
   [-121,35],
   [121,-13,-35],
   [-122,15],
   [-122,33],
   [122,-15,-33],
   [-123,17],
   [-123,31],
   [123,-17,-31],
   [-121,14,122,123],
   [-121,36,122,123],
   [-14,-36,-122],
   [-14,-36,-123],
   [-122,16,121,123],
   [-122,34,121,123]]

private def chunk35 : List (List Int) :=
  [[-16,-34,-121],
   [-16,-34,-123],
   [-123,18,121,122],
   [-123,32,121,122],
   [-18,-32,-121],
   [-18,-32,-122],
   [-124,15],
   [-124,35],
   [124,-15,-35],
   [-125,17],
   [-125,33],
   [125,-17,-33],
   [-124,16,125],
   [-124,36,125],
   [-16,-36,-125],
   [-125,18,124],
   [-125,34,124],
   [-18,-34,-124],
   [-126,17],
   [-126,35],
   [126,-17,-35],
   [-126,18],
   [-126,36]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28,chunk29,chunk30,chunk31,chunk32,chunk33,chunk34,chunk35]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,17] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 9 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [18] := hm 0 10 _ rfl

private theorem h12 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,19] := hm 0 11 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,35] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [20] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36] := hm 0 21 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,-2] := hm 0 23 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,-18] := hm 1 23 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,38,39,40,41,42,43,44,45] := hm 2 1 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-1,-19] := hm 2 4 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-1,-21] := hm 2 9 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-3,-19] := hm 2 12 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-48] := hm 2 15 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-20,-47] := hm 2 18 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-1,-23] := hm 2 21 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-5,-19] := hm 3 3 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-50] := hm 3 6 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-51] := hm 3 7 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20,-49] := hm 3 14 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20,-50] := hm 3 15 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-1,-25] := hm 3 18 _ rfl

private theorem h100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-7,-19] := hm 4 3 _ rfl

private theorem h103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-53] := hm 4 6 _ rfl

private theorem h104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-54] := hm 4 7 _ rfl

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-55] := hm 4 8 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-52] := hm 4 21 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-53] := hm 4 22 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-54] := hm 4 23 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-1,-27] := hm 5 2 _ rfl

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-9,-19] := hm 5 14 _ rfl

private theorem h138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-57] := hm 5 17 _ rfl

private theorem h139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-58] := hm 5 18 _ rfl

private theorem h140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-59] := hm 5 19 _ rfl

private theorem h141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-60] := hm 5 20 _ rfl

private theorem h162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20,-56] := hm 6 17 _ rfl

private theorem h163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20,-57] := hm 6 18 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20,-58] := hm 6 19 _ rfl

private theorem h165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20,-59] := hm 6 20 _ rfl

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-1,-29] := hm 6 23 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-11,-19] := hm 7 14 _ rfl

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-62] := hm 7 17 _ rfl

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-63] := hm 7 18 _ rfl

private theorem h188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-64] := hm 7 19 _ rfl

private theorem h189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-65] := hm 7 20 _ rfl

private theorem h190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-66] := hm 7 21 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-61] := hm 9 4 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-62] := hm 9 5 _ rfl

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-63] := hm 9 6 _ rfl

private theorem h224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-64] := hm 9 7 _ rfl

private theorem h225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-65] := hm 9 8 _ rfl

private theorem h228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-1,-31] := hm 9 11 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-13,-19] := hm 10 5 _ rfl

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-68] := hm 10 8 _ rfl

private theorem h250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-69] := hm 10 9 _ rfl

private theorem h251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-70] := hm 10 10 _ rfl

private theorem h252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-71] := hm 10 11 _ rfl

private theorem h253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-72] := hm 10 12 _ rfl

private theorem h254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-73] := hm 10 13 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-67] := hm 12 8 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-68] := hm 12 9 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-69] := hm 12 10 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-70] := hm 12 11 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-71] := hm 12 12 _ rfl

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-72] := hm 12 13 _ rfl

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-1,-33] := hm 12 16 _ rfl

private theorem h326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-15,-19] := hm 13 13 _ rfl

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-75] := hm 13 16 _ rfl

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-76] := hm 13 17 _ rfl

private theorem h331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-77] := hm 13 18 _ rfl

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-78] := hm 13 19 _ rfl

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-79] := hm 13 20 _ rfl

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-80] := hm 13 21 _ rfl

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-81] := hm 13 22 _ rfl

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-74] := hm 16 7 _ rfl

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-75] := hm 16 8 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-76] := hm 16 9 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-77] := hm 16 10 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-78] := hm 16 11 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-79] := hm 16 12 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-80] := hm 16 13 _ rfl

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-1,-35] := hm 16 16 _ rfl

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-17,-19] := hm 17 16 _ rfl

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-83] := hm 17 19 _ rfl

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-84] := hm 17 20 _ rfl

private theorem h430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-85] := hm 17 21 _ rfl

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-86] := hm 17 22 _ rfl

private theorem h432 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-87] := hm 17 23 _ rfl

private theorem h433 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-88] := hm 18 0 _ rfl

private theorem h434 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-89] := hm 18 1 _ rfl

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-90] := hm 18 2 _ rfl

private theorem h864 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h1 hm _s0 v0

private theorem h865 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h9 hm _s0 v0

private theorem h866 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19] := by
  intro v0
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h12 hm _s0 v0

private theorem h867 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35] := by
  intro v0
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h20 hm _s0 v0

private theorem h868 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h24 hm v0 _s0

private theorem h869 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h48 hm v0 _s0

private theorem h870 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,39,40,41,42,43,44] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 36 := fun arg => h868 hm arg
  have _s1 : ¬p 44 := fun arg => h869 hm arg
  exact h50 hm _s0 v0 v1 v2 v3 v4 v5 v6 _s1

private theorem h871 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h864 hm arg)
  have _s1 : p 18 := Classical.byContradiction (fun arg => h866 hm arg)
  exact h53 hm v0 _s0 _s1

private theorem h872 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h864 hm arg)
  exact h58 hm v0 _s0 v1

private theorem h873 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-3] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h866 hm arg)
  exact h61 hm v0 v1 _s0

private theorem h874 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h64 hm _s0 v0 v1

private theorem h875 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-47] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h67 hm v0 _s0 v1

private theorem h876 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h864 hm arg)
  exact h70 hm v0 _s0 v1

private theorem h877 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-5] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h866 hm arg)
  exact h76 hm v0 v1 _s0

private theorem h878 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h79 hm _s0 v0 v1

private theorem h879 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h80 hm _s0 v0 v1

private theorem h880 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-49] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h87 hm v0 _s0 v1

private theorem h881 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-50] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h88 hm v0 _s0 v1

private theorem h882 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h864 hm arg)
  exact h91 hm v0 _s0 v1

private theorem h883 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-7] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h866 hm arg)
  exact h100 hm v0 v1 _s0

private theorem h884 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h103 hm _s0 v0 v1

private theorem h885 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h104 hm _s0 v0 v1

private theorem h886 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h105 hm _s0 v0 v1

private theorem h887 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-52] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h118 hm v0 _s0 v1

private theorem h888 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-53] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h119 hm v0 _s0 v1

private theorem h889 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-54] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h120 hm v0 _s0 v1

private theorem h890 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h864 hm arg)
  exact h123 hm v0 _s0 v1

private theorem h891 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-9] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h866 hm arg)
  exact h135 hm v0 v1 _s0

private theorem h892 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h138 hm _s0 v0 v1

private theorem h893 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h139 hm _s0 v0 v1

private theorem h894 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h140 hm _s0 v0 v1

private theorem h895 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h141 hm _s0 v0 v1

private theorem h896 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-56] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h162 hm v0 _s0 v1

private theorem h897 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-57] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h163 hm v0 _s0 v1

private theorem h898 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-58] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h164 hm v0 _s0 v1

private theorem h899 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-59] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h165 hm v0 _s0 v1

private theorem h900 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h864 hm arg)
  exact h168 hm v0 _s0 v1

private theorem h901 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-11] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h866 hm arg)
  exact h183 hm v0 v1 _s0

private theorem h902 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h186 hm _s0 v0 v1

private theorem h903 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h187 hm _s0 v0 v1

private theorem h904 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h188 hm _s0 v0 v1

private theorem h905 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h189 hm _s0 v0 v1

private theorem h906 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h190 hm _s0 v0 v1

private theorem h907 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-61] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h221 hm v0 _s0 v1

private theorem h908 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-62] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h222 hm v0 _s0 v1

private theorem h909 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-63] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h223 hm v0 _s0 v1

private theorem h910 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-64] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h224 hm v0 _s0 v1

private theorem h911 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-65] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h225 hm v0 _s0 v1

private theorem h912 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h864 hm arg)
  exact h228 hm v0 _s0 v1

private theorem h913 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-13] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h866 hm arg)
  exact h246 hm v0 v1 _s0

private theorem h914 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h249 hm _s0 v0 v1

private theorem h915 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h250 hm _s0 v0 v1

private theorem h916 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h251 hm _s0 v0 v1

private theorem h917 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h252 hm _s0 v0 v1

private theorem h918 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h253 hm _s0 v0 v1

private theorem h919 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h254 hm _s0 v0 v1

private theorem h920 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-67] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h297 hm v0 _s0 v1

private theorem h921 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-68] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h298 hm v0 _s0 v1

private theorem h922 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-69] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h299 hm v0 _s0 v1

private theorem h923 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-70] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h300 hm v0 _s0 v1

private theorem h924 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-71] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h301 hm v0 _s0 v1

private theorem h925 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-72] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h302 hm v0 _s0 v1

private theorem h926 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h864 hm arg)
  exact h305 hm v0 _s0 v1

private theorem h927 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-15] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h866 hm arg)
  exact h326 hm v0 v1 _s0

private theorem h928 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h329 hm _s0 v0 v1

private theorem h929 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h330 hm _s0 v0 v1

private theorem h930 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h331 hm _s0 v0 v1

private theorem h931 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h332 hm _s0 v0 v1

private theorem h932 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h333 hm _s0 v0 v1

private theorem h933 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h334 hm _s0 v0 v1

private theorem h934 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h335 hm _s0 v0 v1

private theorem h935 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-74] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h392 hm v0 _s0 v1

private theorem h936 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-75] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h393 hm v0 _s0 v1

private theorem h937 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-76] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h394 hm v0 _s0 v1

private theorem h938 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-77] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h395 hm v0 _s0 v1

private theorem h939 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-78] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h396 hm v0 _s0 v1

private theorem h940 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-79] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h397 hm v0 _s0 v1

private theorem h941 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-80] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h398 hm v0 _s0 v1

private theorem h942 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h864 hm arg)
  have _s1 : p 34 := Classical.byContradiction (fun arg => h867 hm arg)
  exact h401 hm v0 _s0 _s1

private theorem h943 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90] := by
  intro v0
  have _s0 : p 16 := Classical.byContradiction (fun arg => h865 hm arg)
  have _s1 : p 18 := Classical.byContradiction (fun arg => h866 hm arg)
  exact h425 hm v0 _s0 _s1

private theorem h944 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h428 hm _s0 _s1 v0

private theorem h945 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h429 hm _s0 _s1 v0

private theorem h946 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h430 hm _s0 _s1 v0

private theorem h947 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h431 hm _s0 _s1 v0

private theorem h948 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h432 hm _s0 _s1 v0

private theorem h949 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h433 hm _s0 _s1 v0

private theorem h950 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h434 hm _s0 _s1 v0

private theorem h951 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  have _s2 : p 89 := Classical.byContradiction (fun arg => h943 hm arg)
  exact h435 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h951 hm)

theorem decoded : (numeric data).relabel (decode 8 8) = specification 8 8 [] := by rfl

theorem covered : (specification 8 8 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 8 8) unsat

#print axioms covered

end Green28R06.Pair08x08

