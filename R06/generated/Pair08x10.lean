import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair08x10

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
   [-38,37],
   [-40,39],
   [20],
   [40]]

private def chunk1 : List (List Int) :=
  [[-41,1],
   [-41,-2],
   [41,-1,2],
   [-42,3],
   [-42,-4],
   [42,-3,4],
   [-43,5],
   [-43,-6],
   [43,-5,6],
   [-44,7],
   [-44,-8],
   [44,-7,8],
   [-45,9],
   [-45,-10],
   [45,-9,10],
   [-46,11],
   [-46,-12],
   [46,-11,12],
   [-47,13],
   [-47,-14],
   [47,-13,14],
   [-48,15],
   [-48,-16],
   [48,-15,16]]

private def chunk2 : List (List Int) :=
  [[-49,17],
   [-49,-18],
   [49,-17,18],
   [41,42,43,44,45,46,47,48,49],
   [-50,1],
   [-50,19],
   [50,-1,-19],
   [-50,2],
   [-50,20],
   [-51,1],
   [-51,21],
   [51,-1,-21],
   [-52,3],
   [-52,19],
   [52,-3,-19],
   [-51,2,52],
   [-51,22,52],
   [-2,-22,-52],
   [-52,4,51],
   [-52,20,51],
   [-4,-20,-51],
   [-53,1],
   [-53,23],
   [53,-1,-23]]

private def chunk3 : List (List Int) :=
  [[-54,3],
   [-54,21],
   [54,-3,-21],
   [-55,5],
   [-55,19],
   [55,-5,-19],
   [-53,2,54,55],
   [-53,24,54,55],
   [-2,-24,-54],
   [-2,-24,-55],
   [-54,4,53,55],
   [-54,22,53,55],
   [-4,-22,-53],
   [-4,-22,-55],
   [-55,6,53,54],
   [-55,20,53,54],
   [-6,-20,-53],
   [-6,-20,-54],
   [-56,1],
   [-56,25],
   [56,-1,-25],
   [-57,3],
   [-57,23],
   [57,-3,-23]]

private def chunk4 : List (List Int) :=
  [[-58,5],
   [-58,21],
   [58,-5,-21],
   [-59,7],
   [-59,19],
   [59,-7,-19],
   [-56,2,57,58,59],
   [-56,26,57,58,59],
   [-2,-26,-57],
   [-2,-26,-58],
   [-2,-26,-59],
   [-57,4,56,58,59],
   [-57,24,56,58,59],
   [-4,-24,-56],
   [-4,-24,-58],
   [-4,-24,-59],
   [-58,6,56,57,59],
   [-58,22,56,57,59],
   [-6,-22,-56],
   [-6,-22,-57],
   [-6,-22,-59],
   [-59,8,56,57,58],
   [-59,20,56,57,58],
   [-8,-20,-56]]

private def chunk5 : List (List Int) :=
  [[-8,-20,-57],
   [-8,-20,-58],
   [-60,1],
   [-60,27],
   [60,-1,-27],
   [-61,3],
   [-61,25],
   [61,-3,-25],
   [-62,5],
   [-62,23],
   [62,-5,-23],
   [-63,7],
   [-63,21],
   [63,-7,-21],
   [-64,9],
   [-64,19],
   [64,-9,-19],
   [-60,2,61,62,63,64],
   [-60,28,61,62,63,64],
   [-2,-28,-61],
   [-2,-28,-62],
   [-2,-28,-63],
   [-2,-28,-64],
   [-61,4,60,62,63,64]]

private def chunk6 : List (List Int) :=
  [[-61,26,60,62,63,64],
   [-4,-26,-60],
   [-4,-26,-62],
   [-4,-26,-63],
   [-4,-26,-64],
   [-62,6,60,61,63,64],
   [-62,24,60,61,63,64],
   [-6,-24,-60],
   [-6,-24,-61],
   [-6,-24,-63],
   [-6,-24,-64],
   [-63,8,60,61,62,64],
   [-63,22,60,61,62,64],
   [-8,-22,-60],
   [-8,-22,-61],
   [-8,-22,-62],
   [-8,-22,-64],
   [-64,10,60,61,62,63],
   [-64,20,60,61,62,63],
   [-10,-20,-60],
   [-10,-20,-61],
   [-10,-20,-62],
   [-10,-20,-63],
   [-65,1]]

private def chunk7 : List (List Int) :=
  [[-65,29],
   [65,-1,-29],
   [-66,3],
   [-66,27],
   [66,-3,-27],
   [-67,5],
   [-67,25],
   [67,-5,-25],
   [-68,7],
   [-68,23],
   [68,-7,-23],
   [-69,9],
   [-69,21],
   [69,-9,-21],
   [-70,11],
   [-70,19],
   [70,-11,-19],
   [-65,2,66,67,68,69,70],
   [-65,30,66,67,68,69,70],
   [-2,-30,-66],
   [-2,-30,-67],
   [-2,-30,-68],
   [-2,-30,-69],
   [-2,-30,-70]]

private def chunk8 : List (List Int) :=
  [[-66,4,65,67,68,69,70],
   [-66,28,65,67,68,69,70],
   [-4,-28,-65],
   [-4,-28,-67],
   [-4,-28,-68],
   [-4,-28,-69],
   [-4,-28,-70],
   [-67,6,65,66,68,69,70],
   [-67,26,65,66,68,69,70],
   [-6,-26,-65],
   [-6,-26,-66],
   [-6,-26,-68],
   [-6,-26,-69],
   [-6,-26,-70],
   [-68,8,65,66,67,69,70],
   [-68,24,65,66,67,69,70],
   [-8,-24,-65],
   [-8,-24,-66],
   [-8,-24,-67],
   [-8,-24,-69],
   [-8,-24,-70],
   [-69,10,65,66,67,68,70],
   [-69,22,65,66,67,68,70],
   [-10,-22,-65]]

private def chunk9 : List (List Int) :=
  [[-10,-22,-66],
   [-10,-22,-67],
   [-10,-22,-68],
   [-10,-22,-70],
   [-70,12,65,66,67,68,69],
   [-70,20,65,66,67,68,69],
   [-12,-20,-65],
   [-12,-20,-66],
   [-12,-20,-67],
   [-12,-20,-68],
   [-12,-20,-69],
   [-71,1],
   [-71,31],
   [71,-1,-31],
   [-72,3],
   [-72,29],
   [72,-3,-29],
   [-73,5],
   [-73,27],
   [73,-5,-27],
   [-74,7],
   [-74,25],
   [74,-7,-25],
   [-75,9]]

private def chunk10 : List (List Int) :=
  [[-75,23],
   [75,-9,-23],
   [-76,11],
   [-76,21],
   [76,-11,-21],
   [-77,13],
   [-77,19],
   [77,-13,-19],
   [-71,2,72,73,74,75,76,77],
   [-71,32,72,73,74,75,76,77],
   [-2,-32,-72],
   [-2,-32,-73],
   [-2,-32,-74],
   [-2,-32,-75],
   [-2,-32,-76],
   [-2,-32,-77],
   [-72,4,71,73,74,75,76,77],
   [-72,30,71,73,74,75,76,77],
   [-4,-30,-71],
   [-4,-30,-73],
   [-4,-30,-74],
   [-4,-30,-75],
   [-4,-30,-76],
   [-4,-30,-77]]

private def chunk11 : List (List Int) :=
  [[-73,6,71,72,74,75,76,77],
   [-73,28,71,72,74,75,76,77],
   [-6,-28,-71],
   [-6,-28,-72],
   [-6,-28,-74],
   [-6,-28,-75],
   [-6,-28,-76],
   [-6,-28,-77],
   [-74,8,71,72,73,75,76,77],
   [-74,26,71,72,73,75,76,77],
   [-8,-26,-71],
   [-8,-26,-72],
   [-8,-26,-73],
   [-8,-26,-75],
   [-8,-26,-76],
   [-8,-26,-77],
   [-75,10,71,72,73,74,76,77],
   [-75,24,71,72,73,74,76,77],
   [-10,-24,-71],
   [-10,-24,-72],
   [-10,-24,-73],
   [-10,-24,-74],
   [-10,-24,-76],
   [-10,-24,-77]]

private def chunk12 : List (List Int) :=
  [[-76,12,71,72,73,74,75,77],
   [-76,22,71,72,73,74,75,77],
   [-12,-22,-71],
   [-12,-22,-72],
   [-12,-22,-73],
   [-12,-22,-74],
   [-12,-22,-75],
   [-12,-22,-77],
   [-77,14,71,72,73,74,75,76],
   [-77,20,71,72,73,74,75,76],
   [-14,-20,-71],
   [-14,-20,-72],
   [-14,-20,-73],
   [-14,-20,-74],
   [-14,-20,-75],
   [-14,-20,-76],
   [-78,1],
   [-78,33],
   [78,-1,-33],
   [-79,3],
   [-79,31],
   [79,-3,-31],
   [-80,5],
   [-80,29]]

private def chunk13 : List (List Int) :=
  [[80,-5,-29],
   [-81,7],
   [-81,27],
   [81,-7,-27],
   [-82,9],
   [-82,25],
   [82,-9,-25],
   [-83,11],
   [-83,23],
   [83,-11,-23],
   [-84,13],
   [-84,21],
   [84,-13,-21],
   [-85,15],
   [-85,19],
   [85,-15,-19],
   [-78,2,79,80,81,82,83,84,85],
   [-78,34,79,80,81,82,83,84,85],
   [-2,-34,-79],
   [-2,-34,-80],
   [-2,-34,-81],
   [-2,-34,-82],
   [-2,-34,-83],
   [-2,-34,-84]]

private def chunk14 : List (List Int) :=
  [[-2,-34,-85],
   [-79,4,78,80,81,82,83,84,85],
   [-79,32,78,80,81,82,83,84,85],
   [-4,-32,-78],
   [-4,-32,-80],
   [-4,-32,-81],
   [-4,-32,-82],
   [-4,-32,-83],
   [-4,-32,-84],
   [-4,-32,-85],
   [-80,6,78,79,81,82,83,84,85],
   [-80,30,78,79,81,82,83,84,85],
   [-6,-30,-78],
   [-6,-30,-79],
   [-6,-30,-81],
   [-6,-30,-82],
   [-6,-30,-83],
   [-6,-30,-84],
   [-6,-30,-85],
   [-81,8,78,79,80,82,83,84,85],
   [-81,28,78,79,80,82,83,84,85],
   [-8,-28,-78],
   [-8,-28,-79],
   [-8,-28,-80]]

private def chunk15 : List (List Int) :=
  [[-8,-28,-82],
   [-8,-28,-83],
   [-8,-28,-84],
   [-8,-28,-85],
   [-82,10,78,79,80,81,83,84,85],
   [-82,26,78,79,80,81,83,84,85],
   [-10,-26,-78],
   [-10,-26,-79],
   [-10,-26,-80],
   [-10,-26,-81],
   [-10,-26,-83],
   [-10,-26,-84],
   [-10,-26,-85],
   [-83,12,78,79,80,81,82,84,85],
   [-83,24,78,79,80,81,82,84,85],
   [-12,-24,-78],
   [-12,-24,-79],
   [-12,-24,-80],
   [-12,-24,-81],
   [-12,-24,-82],
   [-12,-24,-84],
   [-12,-24,-85],
   [-84,14,78,79,80,81,82,83,85],
   [-84,22,78,79,80,81,82,83,85]]

private def chunk16 : List (List Int) :=
  [[-14,-22,-78],
   [-14,-22,-79],
   [-14,-22,-80],
   [-14,-22,-81],
   [-14,-22,-82],
   [-14,-22,-83],
   [-14,-22,-85],
   [-85,16,78,79,80,81,82,83,84],
   [-85,20,78,79,80,81,82,83,84],
   [-16,-20,-78],
   [-16,-20,-79],
   [-16,-20,-80],
   [-16,-20,-81],
   [-16,-20,-82],
   [-16,-20,-83],
   [-16,-20,-84],
   [-86,1],
   [-86,35],
   [86,-1,-35],
   [-87,3],
   [-87,33],
   [87,-3,-33],
   [-88,5],
   [-88,31]]

private def chunk17 : List (List Int) :=
  [[88,-5,-31],
   [-89,7],
   [-89,29],
   [89,-7,-29],
   [-90,9],
   [-90,27],
   [90,-9,-27],
   [-91,11],
   [-91,25],
   [91,-11,-25],
   [-92,13],
   [-92,23],
   [92,-13,-23],
   [-93,15],
   [-93,21],
   [93,-15,-21],
   [-94,17],
   [-94,19],
   [94,-17,-19],
   [-86,2,87,88,89,90,91,92,93,94],
   [-86,36,87,88,89,90,91,92,93,94],
   [-2,-36,-87],
   [-2,-36,-88],
   [-2,-36,-89]]

private def chunk18 : List (List Int) :=
  [[-2,-36,-90],
   [-2,-36,-91],
   [-2,-36,-92],
   [-2,-36,-93],
   [-2,-36,-94],
   [-87,4,86,88,89,90,91,92,93,94],
   [-87,34,86,88,89,90,91,92,93,94],
   [-4,-34,-86],
   [-4,-34,-88],
   [-4,-34,-89],
   [-4,-34,-90],
   [-4,-34,-91],
   [-4,-34,-92],
   [-4,-34,-93],
   [-4,-34,-94],
   [-88,6,86,87,89,90,91,92,93,94],
   [-88,32,86,87,89,90,91,92,93,94],
   [-6,-32,-86],
   [-6,-32,-87],
   [-6,-32,-89],
   [-6,-32,-90],
   [-6,-32,-91],
   [-6,-32,-92],
   [-6,-32,-93]]

private def chunk19 : List (List Int) :=
  [[-6,-32,-94],
   [-89,8,86,87,88,90,91,92,93,94],
   [-89,30,86,87,88,90,91,92,93,94],
   [-8,-30,-86],
   [-8,-30,-87],
   [-8,-30,-88],
   [-8,-30,-90],
   [-8,-30,-91],
   [-8,-30,-92],
   [-8,-30,-93],
   [-8,-30,-94],
   [-90,10,86,87,88,89,91,92,93,94],
   [-90,28,86,87,88,89,91,92,93,94],
   [-10,-28,-86],
   [-10,-28,-87],
   [-10,-28,-88],
   [-10,-28,-89],
   [-10,-28,-91],
   [-10,-28,-92],
   [-10,-28,-93],
   [-10,-28,-94],
   [-91,12,86,87,88,89,90,92,93,94],
   [-91,26,86,87,88,89,90,92,93,94],
   [-12,-26,-86]]

private def chunk20 : List (List Int) :=
  [[-12,-26,-87],
   [-12,-26,-88],
   [-12,-26,-89],
   [-12,-26,-90],
   [-12,-26,-92],
   [-12,-26,-93],
   [-12,-26,-94],
   [-92,14,86,87,88,89,90,91,93,94],
   [-92,24,86,87,88,89,90,91,93,94],
   [-14,-24,-86],
   [-14,-24,-87],
   [-14,-24,-88],
   [-14,-24,-89],
   [-14,-24,-90],
   [-14,-24,-91],
   [-14,-24,-93],
   [-14,-24,-94],
   [-93,16,86,87,88,89,90,91,92,94],
   [-93,22,86,87,88,89,90,91,92,94],
   [-16,-22,-86],
   [-16,-22,-87],
   [-16,-22,-88],
   [-16,-22,-89],
   [-16,-22,-90]]

private def chunk21 : List (List Int) :=
  [[-16,-22,-91],
   [-16,-22,-92],
   [-16,-22,-94],
   [-94,18,86,87,88,89,90,91,92,93],
   [-94,20,86,87,88,89,90,91,92,93],
   [-18,-20,-86],
   [-18,-20,-87],
   [-18,-20,-88],
   [-18,-20,-89],
   [-18,-20,-90],
   [-18,-20,-91],
   [-18,-20,-92],
   [-18,-20,-93],
   [-95,1],
   [-95,37],
   [95,-1,-37],
   [-96,3],
   [-96,35],
   [96,-3,-35],
   [-97,5],
   [-97,33],
   [97,-5,-33],
   [-98,7],
   [-98,31]]

private def chunk22 : List (List Int) :=
  [[98,-7,-31],
   [-99,9],
   [-99,29],
   [99,-9,-29],
   [-100,11],
   [-100,27],
   [100,-11,-27],
   [-101,13],
   [-101,25],
   [101,-13,-25],
   [-102,15],
   [-102,23],
   [102,-15,-23],
   [-103,17],
   [-103,21],
   [103,-17,-21],
   [-95,2,96,97,98,99,100,101,102,103],
   [-95,38,96,97,98,99,100,101,102,103],
   [-2,-38,-96],
   [-2,-38,-97],
   [-2,-38,-98],
   [-2,-38,-99],
   [-2,-38,-100],
   [-2,-38,-101]]

private def chunk23 : List (List Int) :=
  [[-2,-38,-102],
   [-2,-38,-103],
   [-96,4,95,97,98,99,100,101,102,103],
   [-96,36,95,97,98,99,100,101,102,103],
   [-4,-36,-95],
   [-4,-36,-97],
   [-4,-36,-98],
   [-4,-36,-99],
   [-4,-36,-100],
   [-4,-36,-101],
   [-4,-36,-102],
   [-4,-36,-103],
   [-97,6,95,96,98,99,100,101,102,103],
   [-97,34,95,96,98,99,100,101,102,103],
   [-6,-34,-95],
   [-6,-34,-96],
   [-6,-34,-98],
   [-6,-34,-99],
   [-6,-34,-100],
   [-6,-34,-101],
   [-6,-34,-102],
   [-6,-34,-103],
   [-98,8,95,96,97,99,100,101,102,103],
   [-98,32,95,96,97,99,100,101,102,103]]

private def chunk24 : List (List Int) :=
  [[-8,-32,-95],
   [-8,-32,-96],
   [-8,-32,-97],
   [-8,-32,-99],
   [-8,-32,-100],
   [-8,-32,-101],
   [-8,-32,-102],
   [-8,-32,-103],
   [-99,10,95,96,97,98,100,101,102,103],
   [-99,30,95,96,97,98,100,101,102,103],
   [-10,-30,-95],
   [-10,-30,-96],
   [-10,-30,-97],
   [-10,-30,-98],
   [-10,-30,-100],
   [-10,-30,-101],
   [-10,-30,-102],
   [-10,-30,-103],
   [-100,12,95,96,97,98,99,101,102,103],
   [-100,28,95,96,97,98,99,101,102,103],
   [-12,-28,-95],
   [-12,-28,-96],
   [-12,-28,-97],
   [-12,-28,-98]]

private def chunk25 : List (List Int) :=
  [[-12,-28,-99],
   [-12,-28,-101],
   [-12,-28,-102],
   [-12,-28,-103],
   [-101,14,95,96,97,98,99,100,102,103],
   [-101,26,95,96,97,98,99,100,102,103],
   [-14,-26,-95],
   [-14,-26,-96],
   [-14,-26,-97],
   [-14,-26,-98],
   [-14,-26,-99],
   [-14,-26,-100],
   [-14,-26,-102],
   [-14,-26,-103],
   [-102,16,95,96,97,98,99,100,101,103],
   [-102,24,95,96,97,98,99,100,101,103],
   [-16,-24,-95],
   [-16,-24,-96],
   [-16,-24,-97],
   [-16,-24,-98],
   [-16,-24,-99],
   [-16,-24,-100],
   [-16,-24,-101],
   [-16,-24,-103]]

private def chunk26 : List (List Int) :=
  [[-103,18,95,96,97,98,99,100,101,102],
   [-103,22,95,96,97,98,99,100,101,102],
   [-18,-22,-95],
   [-18,-22,-96],
   [-18,-22,-97],
   [-18,-22,-98],
   [-18,-22,-99],
   [-18,-22,-100],
   [-18,-22,-101],
   [-18,-22,-102],
   [-104,1],
   [-104,39],
   [104,-1,-39],
   [-105,3],
   [-105,37],
   [105,-3,-37],
   [-106,5],
   [-106,35],
   [106,-5,-35],
   [-107,7],
   [-107,33],
   [107,-7,-33],
   [-108,9],
   [-108,31]]

private def chunk27 : List (List Int) :=
  [[108,-9,-31],
   [-109,11],
   [-109,29],
   [109,-11,-29],
   [-110,13],
   [-110,27],
   [110,-13,-27],
   [-111,15],
   [-111,25],
   [111,-15,-25],
   [-112,17],
   [-112,23],
   [112,-17,-23],
   [-104,2,105,106,107,108,109,110,111,112],
   [-104,40,105,106,107,108,109,110,111,112],
   [-2,-40,-105],
   [-2,-40,-106],
   [-2,-40,-107],
   [-2,-40,-108],
   [-2,-40,-109],
   [-2,-40,-110],
   [-2,-40,-111],
   [-2,-40,-112],
   [-105,4,104,106,107,108,109,110,111,112]]

private def chunk28 : List (List Int) :=
  [[-105,38,104,106,107,108,109,110,111,112],
   [-4,-38,-104],
   [-4,-38,-106],
   [-4,-38,-107],
   [-4,-38,-108],
   [-4,-38,-109],
   [-4,-38,-110],
   [-4,-38,-111],
   [-4,-38,-112],
   [-106,6,104,105,107,108,109,110,111,112],
   [-106,36,104,105,107,108,109,110,111,112],
   [-6,-36,-104],
   [-6,-36,-105],
   [-6,-36,-107],
   [-6,-36,-108],
   [-6,-36,-109],
   [-6,-36,-110],
   [-6,-36,-111],
   [-6,-36,-112],
   [-107,8,104,105,106,108,109,110,111,112],
   [-107,34,104,105,106,108,109,110,111,112],
   [-8,-34,-104],
   [-8,-34,-105],
   [-8,-34,-106]]

private def chunk29 : List (List Int) :=
  [[-8,-34,-108],
   [-8,-34,-109],
   [-8,-34,-110],
   [-8,-34,-111],
   [-8,-34,-112],
   [-108,10,104,105,106,107,109,110,111,112],
   [-108,32,104,105,106,107,109,110,111,112],
   [-10,-32,-104],
   [-10,-32,-105],
   [-10,-32,-106],
   [-10,-32,-107],
   [-10,-32,-109],
   [-10,-32,-110],
   [-10,-32,-111],
   [-10,-32,-112],
   [-109,12,104,105,106,107,108,110,111,112],
   [-109,30,104,105,106,107,108,110,111,112],
   [-12,-30,-104],
   [-12,-30,-105],
   [-12,-30,-106],
   [-12,-30,-107],
   [-12,-30,-108],
   [-12,-30,-110],
   [-12,-30,-111]]

private def chunk30 : List (List Int) :=
  [[-12,-30,-112],
   [-110,14,104,105,106,107,108,109,111,112],
   [-110,28,104,105,106,107,108,109,111,112],
   [-14,-28,-104],
   [-14,-28,-105],
   [-14,-28,-106],
   [-14,-28,-107],
   [-14,-28,-108],
   [-14,-28,-109],
   [-14,-28,-111],
   [-14,-28,-112],
   [-111,16,104,105,106,107,108,109,110,112],
   [-111,26,104,105,106,107,108,109,110,112],
   [-16,-26,-104],
   [-16,-26,-105],
   [-16,-26,-106],
   [-16,-26,-107],
   [-16,-26,-108],
   [-16,-26,-109],
   [-16,-26,-110],
   [-16,-26,-112],
   [-112,18,104,105,106,107,108,109,110,111],
   [-112,24,104,105,106,107,108,109,110,111],
   [-18,-24,-104]]

private def chunk31 : List (List Int) :=
  [[-18,-24,-105],
   [-18,-24,-106],
   [-18,-24,-107],
   [-18,-24,-108],
   [-18,-24,-109],
   [-18,-24,-110],
   [-18,-24,-111],
   [-113,3],
   [-113,39],
   [113,-3,-39],
   [-114,5],
   [-114,37],
   [114,-5,-37],
   [-115,7],
   [-115,35],
   [115,-7,-35],
   [-116,9],
   [-116,33],
   [116,-9,-33],
   [-117,11],
   [-117,31],
   [117,-11,-31],
   [-118,13],
   [-118,29]]

private def chunk32 : List (List Int) :=
  [[118,-13,-29],
   [-119,15],
   [-119,27],
   [119,-15,-27],
   [-120,17],
   [-120,25],
   [120,-17,-25],
   [-113,4,114,115,116,117,118,119,120],
   [-113,40,114,115,116,117,118,119,120],
   [-4,-40,-114],
   [-4,-40,-115],
   [-4,-40,-116],
   [-4,-40,-117],
   [-4,-40,-118],
   [-4,-40,-119],
   [-4,-40,-120],
   [-114,6,113,115,116,117,118,119,120],
   [-114,38,113,115,116,117,118,119,120],
   [-6,-38,-113],
   [-6,-38,-115],
   [-6,-38,-116],
   [-6,-38,-117],
   [-6,-38,-118],
   [-6,-38,-119]]

private def chunk33 : List (List Int) :=
  [[-6,-38,-120],
   [-115,8,113,114,116,117,118,119,120],
   [-115,36,113,114,116,117,118,119,120],
   [-8,-36,-113],
   [-8,-36,-114],
   [-8,-36,-116],
   [-8,-36,-117],
   [-8,-36,-118],
   [-8,-36,-119],
   [-8,-36,-120],
   [-116,10,113,114,115,117,118,119,120],
   [-116,34,113,114,115,117,118,119,120],
   [-10,-34,-113],
   [-10,-34,-114],
   [-10,-34,-115],
   [-10,-34,-117],
   [-10,-34,-118],
   [-10,-34,-119],
   [-10,-34,-120],
   [-117,12,113,114,115,116,118,119,120],
   [-117,32,113,114,115,116,118,119,120],
   [-12,-32,-113],
   [-12,-32,-114],
   [-12,-32,-115]]

private def chunk34 : List (List Int) :=
  [[-12,-32,-116],
   [-12,-32,-118],
   [-12,-32,-119],
   [-12,-32,-120],
   [-118,14,113,114,115,116,117,119,120],
   [-118,30,113,114,115,116,117,119,120],
   [-14,-30,-113],
   [-14,-30,-114],
   [-14,-30,-115],
   [-14,-30,-116],
   [-14,-30,-117],
   [-14,-30,-119],
   [-14,-30,-120],
   [-119,16,113,114,115,116,117,118,120],
   [-119,28,113,114,115,116,117,118,120],
   [-16,-28,-113],
   [-16,-28,-114],
   [-16,-28,-115],
   [-16,-28,-116],
   [-16,-28,-117],
   [-16,-28,-118],
   [-16,-28,-120],
   [-120,18,113,114,115,116,117,118,119],
   [-120,26,113,114,115,116,117,118,119]]

private def chunk35 : List (List Int) :=
  [[-18,-26,-113],
   [-18,-26,-114],
   [-18,-26,-115],
   [-18,-26,-116],
   [-18,-26,-117],
   [-18,-26,-118],
   [-18,-26,-119],
   [-121,5],
   [-121,39],
   [121,-5,-39],
   [-122,7],
   [-122,37],
   [122,-7,-37],
   [-123,9],
   [-123,35],
   [123,-9,-35],
   [-124,11],
   [-124,33],
   [124,-11,-33],
   [-125,13],
   [-125,31],
   [125,-13,-31],
   [-126,15],
   [-126,29]]

private def chunk36 : List (List Int) :=
  [[126,-15,-29],
   [-127,17],
   [-127,27],
   [127,-17,-27],
   [-121,6,122,123,124,125,126,127],
   [-121,40,122,123,124,125,126,127],
   [-6,-40,-122],
   [-6,-40,-123],
   [-6,-40,-124],
   [-6,-40,-125],
   [-6,-40,-126],
   [-6,-40,-127],
   [-122,8,121,123,124,125,126,127],
   [-122,38,121,123,124,125,126,127],
   [-8,-38,-121],
   [-8,-38,-123],
   [-8,-38,-124],
   [-8,-38,-125],
   [-8,-38,-126],
   [-8,-38,-127],
   [-123,10,121,122,124,125,126,127],
   [-123,36,121,122,124,125,126,127],
   [-10,-36,-121],
   [-10,-36,-122]]

private def chunk37 : List (List Int) :=
  [[-10,-36,-124],
   [-10,-36,-125],
   [-10,-36,-126],
   [-10,-36,-127],
   [-124,12,121,122,123,125,126,127],
   [-124,34,121,122,123,125,126,127],
   [-12,-34,-121],
   [-12,-34,-122],
   [-12,-34,-123],
   [-12,-34,-125],
   [-12,-34,-126],
   [-12,-34,-127],
   [-125,14,121,122,123,124,126,127],
   [-125,32,121,122,123,124,126,127],
   [-14,-32,-121],
   [-14,-32,-122],
   [-14,-32,-123],
   [-14,-32,-124],
   [-14,-32,-126],
   [-14,-32,-127],
   [-126,16,121,122,123,124,125,127],
   [-126,30,121,122,123,124,125,127],
   [-16,-30,-121],
   [-16,-30,-122]]

private def chunk38 : List (List Int) :=
  [[-16,-30,-123],
   [-16,-30,-124],
   [-16,-30,-125],
   [-16,-30,-127],
   [-127,18,121,122,123,124,125,126],
   [-127,28,121,122,123,124,125,126],
   [-18,-28,-121],
   [-18,-28,-122],
   [-18,-28,-123],
   [-18,-28,-124],
   [-18,-28,-125],
   [-18,-28,-126],
   [-128,7],
   [-128,39],
   [128,-7,-39],
   [-129,9],
   [-129,37],
   [129,-9,-37],
   [-130,11],
   [-130,35],
   [130,-11,-35],
   [-131,13],
   [-131,33],
   [131,-13,-33]]

private def chunk39 : List (List Int) :=
  [[-132,15],
   [-132,31],
   [132,-15,-31],
   [-133,17],
   [-133,29],
   [133,-17,-29],
   [-128,8,129,130,131,132,133],
   [-128,40,129,130,131,132,133],
   [-8,-40,-129],
   [-8,-40,-130],
   [-8,-40,-131],
   [-8,-40,-132],
   [-8,-40,-133],
   [-129,10,128,130,131,132,133],
   [-129,38,128,130,131,132,133],
   [-10,-38,-128],
   [-10,-38,-130],
   [-10,-38,-131],
   [-10,-38,-132],
   [-10,-38,-133],
   [-130,12,128,129,131,132,133],
   [-130,36,128,129,131,132,133],
   [-12,-36,-128],
   [-12,-36,-129]]

private def chunk40 : List (List Int) :=
  [[-12,-36,-131],
   [-12,-36,-132],
   [-12,-36,-133],
   [-131,14,128,129,130,132,133],
   [-131,34,128,129,130,132,133],
   [-14,-34,-128],
   [-14,-34,-129],
   [-14,-34,-130],
   [-14,-34,-132],
   [-14,-34,-133],
   [-132,16,128,129,130,131,133],
   [-132,32,128,129,130,131,133],
   [-16,-32,-128],
   [-16,-32,-129],
   [-16,-32,-130],
   [-16,-32,-131],
   [-16,-32,-133],
   [-133,18,128,129,130,131,132],
   [-133,30,128,129,130,131,132],
   [-18,-30,-128],
   [-18,-30,-129],
   [-18,-30,-130],
   [-18,-30,-131],
   [-18,-30,-132]]

private def chunk41 : List (List Int) :=
  [[-134,9],
   [-134,39],
   [134,-9,-39],
   [-135,11],
   [-135,37],
   [135,-11,-37],
   [-136,13],
   [-136,35],
   [136,-13,-35],
   [-137,15],
   [-137,33],
   [137,-15,-33],
   [-138,17],
   [-138,31],
   [138,-17,-31],
   [-134,10,135,136,137,138],
   [-134,40,135,136,137,138],
   [-10,-40,-135],
   [-10,-40,-136],
   [-10,-40,-137],
   [-10,-40,-138],
   [-135,12,134,136,137,138],
   [-135,38,134,136,137,138],
   [-12,-38,-134]]

private def chunk42 : List (List Int) :=
  [[-12,-38,-136],
   [-12,-38,-137],
   [-12,-38,-138],
   [-136,14,134,135,137,138],
   [-136,36,134,135,137,138],
   [-14,-36,-134],
   [-14,-36,-135],
   [-14,-36,-137],
   [-14,-36,-138],
   [-137,16,134,135,136,138],
   [-137,34,134,135,136,138],
   [-16,-34,-134],
   [-16,-34,-135],
   [-16,-34,-136],
   [-16,-34,-138],
   [-138,18,134,135,136,137],
   [-138,32,134,135,136,137],
   [-18,-32,-134],
   [-18,-32,-135],
   [-18,-32,-136],
   [-18,-32,-137],
   [-139,11],
   [-139,39],
   [139,-11,-39]]

private def chunk43 : List (List Int) :=
  [[-140,13],
   [-140,37],
   [140,-13,-37],
   [-141,15],
   [-141,35],
   [141,-15,-35],
   [-142,17],
   [-142,33],
   [142,-17,-33],
   [-139,12,140,141,142],
   [-139,40,140,141,142],
   [-12,-40,-140],
   [-12,-40,-141],
   [-12,-40,-142],
   [-140,14,139,141,142],
   [-140,38,139,141,142],
   [-14,-38,-139],
   [-14,-38,-141],
   [-14,-38,-142],
   [-141,16,139,140,142],
   [-141,36,139,140,142],
   [-16,-36,-139],
   [-16,-36,-140],
   [-16,-36,-142]]

private def chunk44 : List (List Int) :=
  [[-142,18,139,140,141],
   [-142,34,139,140,141],
   [-18,-34,-139],
   [-18,-34,-140],
   [-18,-34,-141],
   [-143,13],
   [-143,39],
   [143,-13,-39],
   [-144,15],
   [-144,37],
   [144,-15,-37],
   [-145,17],
   [-145,35],
   [145,-17,-35],
   [-143,14,144,145],
   [-143,40,144,145],
   [-14,-40,-144],
   [-14,-40,-145],
   [-144,16,143,145],
   [-144,38,143,145],
   [-16,-38,-143],
   [-16,-38,-145],
   [-145,18,143,144],
   [-145,36,143,144]]

private def chunk45 : List (List Int) :=
  [[-18,-36,-143],
   [-18,-36,-144],
   [-146,15],
   [-146,39],
   [146,-15,-39],
   [-147,17],
   [-147,37],
   [147,-17,-37],
   [-146,16,147],
   [-146,40,147],
   [-16,-40,-147],
   [-147,18,146],
   [-147,38,146],
   [-18,-38,-146],
   [-148,17],
   [-148,39],
   [148,-17,-39],
   [-148,18],
   [-148,40]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28,chunk29,chunk30,chunk31,chunk32,chunk33,chunk34,chunk35,chunk36,chunk37,chunk38,chunk39,chunk40,chunk41,chunk42,chunk43,chunk44,chunk45]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,17] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 9 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [18] := hm 0 10 _ rfl

private theorem h12 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,19] := hm 0 11 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,23] := hm 0 13 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,31] := hm 0 17 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,37] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,39] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [20] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := hm 0 23 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,-2] := hm 1 1 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,3] := hm 1 3 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-4] := hm 1 4 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-3,4] := hm 1 5 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,5] := hm 1 6 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,-6] := hm 1 7 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-5,6] := hm 1 8 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,7] := hm 1 9 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-8] := hm 1 10 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,9] := hm 1 12 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,-10] := hm 1 13 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-9,10] := hm 1 14 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,11] := hm 1 15 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-12] := hm 1 16 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-11,12] := hm 1 17 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,13] := hm 1 18 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,-14] := hm 1 19 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,15] := hm 1 21 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,-16] := hm 1 22 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-15,16] := hm 1 23 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,-18] := hm 2 1 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,42,43,44,45,46,47,48,49] := hm 2 3 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-1,-19] := hm 2 6 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,21] := hm 2 10 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-1,-21] := hm 2 11 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,3] := hm 2 12 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-3,-19] := hm 2 14 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,22,52] := hm 2 16 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-52] := hm 2 17 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,4,51] := hm 2 18 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-20,-51] := hm 2 20 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,23] := hm 2 22 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-1,-23] := hm 2 23 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,3] := hm 3 0 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,21] := hm 3 1 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-3,-21] := hm 3 2 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,5] := hm 3 3 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-5,-19] := hm 3 5 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-54] := hm 3 8 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-55] := hm 3 9 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,4,53,55] := hm 3 10 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,6,53,54] := hm 3 14 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20,-53] := hm 3 16 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20,-54] := hm 3 17 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,25] := hm 3 19 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-1,-25] := hm 3 20 _ rfl

private theorem h95 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,23] := hm 3 22 _ rfl

private theorem h98 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,21] := hm 4 1 _ rfl

private theorem h102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-7,-19] := hm 4 5 _ rfl

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-57] := hm 4 8 _ rfl

private theorem h106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-58] := hm 4 9 _ rfl

private theorem h107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-59] := hm 4 10 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,8,56,57,58] := hm 4 21 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-56] := hm 4 23 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-57] := hm 5 0 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-58] := hm 5 1 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,27] := hm 5 3 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-1,-27] := hm 5 4 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,3] := hm 5 5 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-3,-25] := hm 5 7 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,23] := hm 5 9 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,21] := hm 5 12 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-7,-21] := hm 5 13 _ rfl

private theorem h137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-9,-19] := hm 5 16 _ rfl

private theorem h140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-61] := hm 5 19 _ rfl

private theorem h141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-62] := hm 5 20 _ rfl

private theorem h142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-63] := hm 5 21 _ rfl

private theorem h143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-64] := hm 5 22 _ rfl

private theorem h162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,10,60,61,62,63] := hm 6 17 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20,-60] := hm 6 19 _ rfl

private theorem h165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20,-61] := hm 6 20 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20,-62] := hm 6 21 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20,-63] := hm 6 22 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,29] := hm 7 0 _ rfl

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-1,-29] := hm 7 1 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,3] := hm 7 2 _ rfl

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,27] := hm 7 3 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-3,-27] := hm 7 4 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,25] := hm 7 6 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,23] := hm 7 9 _ rfl

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,9] := hm 7 11 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,21] := hm 7 12 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-11,-19] := hm 7 16 _ rfl

private theorem h188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-66] := hm 7 19 _ rfl

private theorem h189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-67] := hm 7 20 _ rfl

private theorem h190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-68] := hm 7 21 _ rfl

private theorem h191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-69] := hm 7 22 _ rfl

private theorem h192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-70] := hm 7 23 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,12,65,66,67,68,69] := hm 9 4 _ rfl

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-65] := hm 9 6 _ rfl

private theorem h224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-66] := hm 9 7 _ rfl

private theorem h225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-67] := hm 9 8 _ rfl

private theorem h226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-68] := hm 9 9 _ rfl

private theorem h227 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-69] := hm 9 10 _ rfl

private theorem h229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,31] := hm 9 12 _ rfl

private theorem h230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-1,-31] := hm 9 13 _ rfl

private theorem h231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,3] := hm 9 14 _ rfl

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,27] := hm 9 18 _ rfl

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,25] := hm 9 21 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,23] := hm 10 0 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,21] := hm 10 3 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-13,-19] := hm 10 7 _ rfl

private theorem h251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-72] := hm 10 10 _ rfl

private theorem h252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-73] := hm 10 11 _ rfl

private theorem h253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-74] := hm 10 12 _ rfl

private theorem h254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-75] := hm 10 13 _ rfl

private theorem h255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-76] := hm 10 14 _ rfl

private theorem h256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-77] := hm 10 15 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,14,71,72,73,74,75,76] := hm 12 8 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-71] := hm 12 10 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-72] := hm 12 11 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-73] := hm 12 12 _ rfl

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-74] := hm 12 13 _ rfl

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-75] := hm 12 14 _ rfl

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-76] := hm 12 15 _ rfl

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-1,-33] := hm 12 18 _ rfl

private theorem h309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,31] := hm 12 20 _ rfl

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,27] := hm 13 2 _ rfl

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,23] := hm 13 8 _ rfl

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-15,-19] := hm 13 15 _ rfl

private theorem h331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-79] := hm 13 18 _ rfl

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-80] := hm 13 19 _ rfl

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-81] := hm 13 20 _ rfl

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-82] := hm 13 21 _ rfl

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-83] := hm 13 22 _ rfl

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-84] := hm 13 23 _ rfl

private theorem h337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-85] := hm 14 0 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-78] := hm 16 9 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-79] := hm 16 10 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-80] := hm 16 11 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-81] := hm 16 12 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-82] := hm 16 13 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-83] := hm 16 14 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-84] := hm 16 15 _ rfl

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-1,-35] := hm 16 18 _ rfl

private theorem h406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-3,-33] := hm 16 21 _ rfl

private theorem h409 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-5,-31] := hm 17 0 _ rfl

private theorem h412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-7,-29] := hm 17 3 _ rfl

private theorem h415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-9,-27] := hm 17 6 _ rfl

private theorem h418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-11,-25] := hm 17 9 _ rfl

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-15,-21] := hm 17 15 _ rfl

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-17,-19] := hm 17 18 _ rfl

private theorem h430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-87] := hm 17 21 _ rfl

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-88] := hm 17 22 _ rfl

private theorem h432 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-89] := hm 17 23 _ rfl

private theorem h433 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-90] := hm 18 0 _ rfl

private theorem h434 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-91] := hm 18 1 _ rfl

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-92] := hm 18 2 _ rfl

private theorem h436 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-93] := hm 18 3 _ rfl

private theorem h437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-94] := hm 18 4 _ rfl

private theorem h447 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-94] := hm 18 14 _ rfl

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32,-94] := hm 19 0 _ rfl

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-94] := hm 19 10 _ rfl

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-94] := hm 19 20 _ rfl

private theorem h487 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-94] := hm 20 6 _ rfl

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-94] := hm 20 16 _ rfl

private theorem h507 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-22,-94] := hm 21 2 _ rfl

private theorem h510 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-20,-86] := hm 21 5 _ rfl

private theorem h511 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-20,-87] := hm 21 6 _ rfl

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-20,-88] := hm 21 7 _ rfl

private theorem h513 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-20,-89] := hm 21 8 _ rfl

private theorem h514 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-20,-90] := hm 21 9 _ rfl

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-20,-91] := hm 21 10 _ rfl

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-20,-92] := hm 21 11 _ rfl

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-20,-93] := hm 21 12 _ rfl

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,37] := hm 21 14 _ rfl

private theorem h520 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-1,-37] := hm 21 15 _ rfl

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,35] := hm 21 17 _ rfl

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,5] := hm 21 19 _ rfl

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,33] := hm 21 20 _ rfl

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,7] := hm 21 22 _ rfl

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,31] := hm 21 23 _ rfl

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,9] := hm 22 1 _ rfl

private theorem h533 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,11] := hm 22 4 _ rfl

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,27] := hm 22 5 _ rfl

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,13] := hm 22 7 _ rfl

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,25] := hm 22 8 _ rfl

private theorem h538 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-13,-25] := hm 22 9 _ rfl

private theorem h540 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,23] := hm 22 11 _ rfl

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,21] := hm 22 14 _ rfl

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-17,-21] := hm 22 15 _ rfl

private theorem h546 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,38,96,97,98,99,100,101,102,103] := hm 22 17 _ rfl

private theorem h548 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-97] := hm 22 19 _ rfl

private theorem h549 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-98] := hm 22 20 _ rfl

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-99] := hm 22 21 _ rfl

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-100] := hm 22 22 _ rfl

private theorem h552 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-101] := hm 22 23 _ rfl

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-102] := hm 23 0 _ rfl

private theorem h554 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-103] := hm 23 1 _ rfl

private theorem h565 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,6,95,96,98,99,100,101,102,103] := hm 23 12 _ rfl

private theorem h566 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,34,95,96,98,99,100,101,102,103] := hm 23 13 _ rfl

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,8,95,96,97,99,100,101,102,103] := hm 23 22 _ rfl

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,32,95,96,97,99,100,101,102,103] := hm 23 23 _ rfl

private theorem h585 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,10,95,96,97,98,100,101,102,103] := hm 24 8 _ rfl

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,30,95,96,97,98,100,101,102,103] := hm 24 9 _ rfl

private theorem h594 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-103] := hm 24 17 _ rfl

private theorem h595 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,12,95,96,97,98,99,101,102,103] := hm 24 18 _ rfl

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,28,95,96,97,98,99,101,102,103] := hm 24 19 _ rfl

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,14,95,96,97,98,99,100,102,103] := hm 25 4 _ rfl

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,26,95,96,97,98,99,100,102,103] := hm 25 5 _ rfl

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,16,95,96,97,98,99,100,101,103] := hm 25 14 _ rfl

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,24,95,96,97,98,99,100,101,103] := hm 25 15 _ rfl

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,22,95,96,97,98,99,100,101,102] := hm 26 1 _ rfl

private theorem h627 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-22,-95] := hm 26 2 _ rfl

private theorem h629 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-22,-97] := hm 26 4 _ rfl

private theorem h630 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-22,-98] := hm 26 5 _ rfl

private theorem h631 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-22,-99] := hm 26 6 _ rfl

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-22,-100] := hm 26 7 _ rfl

private theorem h633 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-22,-101] := hm 26 8 _ rfl

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-22,-102] := hm 26 9 _ rfl

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-1,-39] := hm 26 12 _ rfl

private theorem h640 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-3,-37] := hm 26 15 _ rfl

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,35] := hm 26 17 _ rfl

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-7,-33] := hm 26 21 _ rfl

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-9,-31] := hm 27 0 _ rfl

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-11,-29] := hm 27 3 _ rfl

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-13,-27] := hm 27 6 _ rfl

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-15,-25] := hm 27 9 _ rfl

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-17,-23] := hm 27 12 _ rfl

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-105] := hm 27 15 _ rfl

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-107] := hm 27 17 _ rfl

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-108] := hm 27 18 _ rfl

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-109] := hm 27 19 _ rfl

private theorem h669 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-110] := hm 27 20 _ rfl

private theorem h670 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-111] := hm 27 21 _ rfl

private theorem h671 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-112] := hm 27 22 _ rfl

private theorem h674 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-104] := hm 28 1 _ rfl

private theorem h694 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-104] := hm 28 21 _ rfl

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-104] := hm 29 7 _ rfl

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-104] := hm 29 17 _ rfl

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-28,-104] := hm 30 3 _ rfl

private theorem h734 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-26,-104] := hm 30 13 _ rfl

private theorem h752 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,3] := hm 31 7 _ rfl

private theorem h754 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-3,-39] := hm 31 9 _ rfl

private theorem h756 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,37] := hm 31 11 _ rfl

private theorem h759 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,35] := hm 31 14 _ rfl

private theorem h762 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,33] := hm 31 17 _ rfl

private theorem h763 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116,-9,-33] := hm 31 18 _ rfl

private theorem h765 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,31] := hm 31 20 _ rfl

private theorem h768 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,29] := hm 31 23 _ rfl

private theorem h770 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,15] := hm 32 1 _ rfl

private theorem h771 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,27] := hm 32 2 _ rfl

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,25] := hm 32 5 _ rfl

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-17,-25] := hm 32 6 _ rfl

private theorem h776 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,4,114,115,116,117,118,119,120] := hm 32 7 _ rfl

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-114] := hm 32 9 _ rfl

private theorem h780 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-116] := hm 32 11 _ rfl

private theorem h781 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-117] := hm 32 12 _ rfl

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-118] := hm 32 13 _ rfl

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-119] := hm 32 14 _ rfl

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-120] := hm 32 15 _ rfl

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,6,113,115,116,117,118,119,120] := hm 32 16 _ rfl

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,38,113,115,116,117,118,119,120] := hm 32 17 _ rfl

private theorem h803 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,10,113,114,115,117,118,119,120] := hm 33 10 _ rfl

private theorem h804 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,34,113,114,115,117,118,119,120] := hm 33 11 _ rfl

private theorem h812 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,12,113,114,115,116,118,119,120] := hm 33 19 _ rfl

private theorem h813 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,32,113,114,115,116,118,119,120] := hm 33 20 _ rfl

private theorem h821 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,14,113,114,115,116,117,119,120] := hm 34 4 _ rfl

private theorem h822 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,30,113,114,115,116,117,119,120] := hm 34 5 _ rfl

private theorem h830 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,16,113,114,115,116,117,118,120] := hm 34 13 _ rfl

private theorem h831 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,28,113,114,115,116,117,118,120] := hm 34 14 _ rfl

private theorem h840 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,26,113,114,115,116,117,118,119] := hm 34 23 _ rfl

private theorem h841 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-26,-113] := hm 35 0 _ rfl

private theorem h842 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-26,-114] := hm 35 1 _ rfl

private theorem h844 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-26,-116] := hm 35 3 _ rfl

private theorem h845 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-26,-117] := hm 35 4 _ rfl

private theorem h846 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-26,-118] := hm 35 5 _ rfl

private theorem h847 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-26,-119] := hm 35 6 _ rfl

private theorem h850 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [121,-5,-39] := hm 35 9 _ rfl

private theorem h852 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,37] := hm 35 11 _ rfl

private theorem h855 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,35] := hm 35 14 _ rfl

private theorem h858 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,33] := hm 35 17 _ rfl

private theorem h861 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,31] := hm 35 20 _ rfl

private theorem h863 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,15] := hm 35 22 _ rfl

private theorem h867 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,27] := hm 36 2 _ rfl

private theorem h868 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [127,-17,-27] := hm 36 3 _ rfl

private theorem h869 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,6,122,123,124,125,126,127] := hm 36 4 _ rfl

private theorem h871 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-122] := hm 36 6 _ rfl

private theorem h873 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-124] := hm 36 8 _ rfl

private theorem h874 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-125] := hm 36 9 _ rfl

private theorem h875 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-126] := hm 36 10 _ rfl

private theorem h876 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-127] := hm 36 11 _ rfl

private theorem h877 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,8,121,123,124,125,126,127] := hm 36 12 _ rfl

private theorem h878 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,38,121,123,124,125,126,127] := hm 36 13 _ rfl

private theorem h893 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,12,121,122,123,125,126,127] := hm 37 4 _ rfl

private theorem h894 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,34,121,122,123,125,126,127] := hm 37 5 _ rfl

private theorem h901 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,14,121,122,123,124,126,127] := hm 37 12 _ rfl

private theorem h902 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,32,121,122,123,124,126,127] := hm 37 13 _ rfl

private theorem h909 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,16,121,122,123,124,125,127] := hm 37 20 _ rfl

private theorem h910 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,30,121,122,123,124,125,127] := hm 37 21 _ rfl

private theorem h918 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,28,121,122,123,124,125,126] := hm 38 5 _ rfl

private theorem h919 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-28,-121] := hm 38 6 _ rfl

private theorem h920 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-28,-122] := hm 38 7 _ rfl

private theorem h922 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-28,-124] := hm 38 9 _ rfl

private theorem h923 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-28,-125] := hm 38 10 _ rfl

private theorem h924 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-28,-126] := hm 38 11 _ rfl

private theorem h925 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,7] := hm 38 12 _ rfl

private theorem h927 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128,-7,-39] := hm 38 14 _ rfl

private theorem h928 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,9] := hm 38 15 _ rfl

private theorem h929 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,37] := hm 38 16 _ rfl

private theorem h932 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,35] := hm 38 19 _ rfl

private theorem h934 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,13] := hm 38 21 _ rfl

private theorem h935 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,33] := hm 38 22 _ rfl

private theorem h937 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,15] := hm 39 0 _ rfl

private theorem h938 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,31] := hm 39 1 _ rfl

private theorem h939 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132,-15,-31] := hm 39 2 _ rfl

private theorem h941 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,29] := hm 39 4 _ rfl

private theorem h942 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [133,-17,-29] := hm 39 5 _ rfl

private theorem h943 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,8,129,130,131,132,133] := hm 39 6 _ rfl

private theorem h945 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40,-129] := hm 39 8 _ rfl

private theorem h947 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40,-131] := hm 39 10 _ rfl

private theorem h948 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40,-132] := hm 39 11 _ rfl

private theorem h949 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40,-133] := hm 39 12 _ rfl

private theorem h950 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,10,128,130,131,132,133] := hm 39 13 _ rfl

private theorem h951 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,38,128,130,131,132,133] := hm 39 14 _ rfl

private theorem h952 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-38,-128] := hm 39 15 _ rfl

private theorem h964 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,14,128,129,130,132,133] := hm 40 3 _ rfl

private theorem h965 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,34,128,129,130,132,133] := hm 40 4 _ rfl

private theorem h971 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,16,128,129,130,131,133] := hm 40 10 _ rfl

private theorem h972 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,32,128,129,130,131,133] := hm 40 11 _ rfl

private theorem h973 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-32,-128] := hm 40 12 _ rfl

private theorem h979 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,30,128,129,130,131,132] := hm 40 18 _ rfl

private theorem h980 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-30,-128] := hm 40 19 _ rfl

private theorem h981 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-30,-129] := hm 40 20 _ rfl

private theorem h983 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-30,-131] := hm 40 22 _ rfl

private theorem h984 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-30,-132] := hm 40 23 _ rfl

private theorem h985 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134,9] := hm 41 0 _ rfl

private theorem h987 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [134,-9,-39] := hm 41 2 _ rfl

private theorem h989 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135,37] := hm 41 4 _ rfl

private theorem h992 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-136,35] := hm 41 7 _ rfl

private theorem h994 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137,15] := hm 41 9 _ rfl

private theorem h995 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137,33] := hm 41 10 _ rfl

private theorem h998 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-138,31] := hm 41 13 _ rfl

private theorem h999 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [138,-17,-31] := hm 41 14 _ rfl

private theorem h1000 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134,10,135,136,137,138] := hm 41 15 _ rfl

private theorem h1002 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-40,-135] := hm 41 17 _ rfl

private theorem h1004 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-40,-137] := hm 41 19 _ rfl

private theorem h1005 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-40,-138] := hm 41 20 _ rfl

private theorem h1006 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135,12,134,136,137,138] := hm 41 21 _ rfl

private theorem h1007 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135,38,134,136,137,138] := hm 41 22 _ rfl

private theorem h1018 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137,16,134,135,136,138] := hm 42 9 _ rfl

private theorem h1019 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137,34,134,135,136,138] := hm 42 10 _ rfl

private theorem h1025 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-138,32,134,135,136,137] := hm 42 16 _ rfl

private theorem h1026 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-32,-134] := hm 42 17 _ rfl

private theorem h1027 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-32,-135] := hm 42 18 _ rfl

private theorem h1029 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-32,-137] := hm 42 20 _ rfl

private theorem h1032 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [139,-11,-39] := hm 42 23 _ rfl

private theorem h1034 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-140,37] := hm 43 1 _ rfl

private theorem h1037 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-141,35] := hm 43 4 _ rfl

private theorem h1040 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-142,33] := hm 43 7 _ rfl

private theorem h1041 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [142,-17,-33] := hm 43 8 _ rfl

private theorem h1042 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-139,12,140,141,142] := hm 43 9 _ rfl

private theorem h1044 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-40,-140] := hm 43 11 _ rfl

private theorem h1046 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-40,-142] := hm 43 13 _ rfl

private theorem h1047 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-140,14,139,141,142] := hm 43 14 _ rfl

private theorem h1048 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-140,38,139,141,142] := hm 43 15 _ rfl

private theorem h1049 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-38,-139] := hm 43 16 _ rfl

private theorem h1058 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-142,34,139,140,141] := hm 44 1 _ rfl

private theorem h1059 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-34,-139] := hm 44 2 _ rfl

private theorem h1060 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-34,-140] := hm 44 3 _ rfl

private theorem h1062 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-143,13] := hm 44 5 _ rfl

private theorem h1064 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [143,-13,-39] := hm 44 7 _ rfl

private theorem h1065 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-144,15] := hm 44 8 _ rfl

private theorem h1066 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-144,37] := hm 44 9 _ rfl

private theorem h1067 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [144,-15,-37] := hm 44 10 _ rfl

private theorem h1069 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-145,35] := hm 44 12 _ rfl

private theorem h1071 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-143,14,144,145] := hm 44 14 _ rfl

private theorem h1073 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-40,-144] := hm 44 16 _ rfl

private theorem h1075 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-144,16,143,145] := hm 44 18 _ rfl

private theorem h1076 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-144,38,143,145] := hm 44 19 _ rfl

private theorem h1083 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-146,15] := hm 45 2 _ rfl

private theorem h1085 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [146,-15,-39] := hm 45 4 _ rfl

private theorem h1087 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-147,37] := hm 45 6 _ rfl

private theorem h1088 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [147,-17,-37] := hm 45 7 _ rfl

private theorem h1089 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-146,16,147] := hm 45 8 _ rfl

private theorem h1091 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-40,-147] := hm 45 10 _ rfl

private theorem h1093 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-147,38,146] := hm 45 12 _ rfl

private theorem h1094 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-38,-146] := hm 45 13 _ rfl

private theorem h1097 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [148,-17,-39] := hm 45 16 _ rfl

private theorem h1100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h1 hm _s0 v0

private theorem h1101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h9 hm _s0 v0

private theorem h1102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19] := by
  intro v0
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h12 hm _s0 v0

private theorem h1103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h22 hm _s0 v0

private theorem h1104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h26 hm v0 _s0

private theorem h1105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h50 hm v0 _s0

private theorem h1106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,43,44,45,46,47,48] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 40 := fun arg => h1104 hm arg
  have _s1 : ¬p 48 := fun arg => h1105 hm arg
  exact h52 hm _s0 v0 v1 v2 v3 v4 v5 v6 _s1

private theorem h1107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1100 hm arg)
  have _s1 : p 18 := Classical.byContradiction (fun arg => h1102 hm arg)
  exact h55 hm v0 _s0 _s1

private theorem h1108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1100 hm arg)
  exact h60 hm v0 _s0 v1

private theorem h1109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-3] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h1102 hm arg)
  exact h63 hm v0 v1 _s0

private theorem h1110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h66 hm _s0 v0 v1

private theorem h1111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-51] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h69 hm v0 _s0 v1

private theorem h1112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1100 hm arg)
  exact h72 hm v0 _s0 v1

private theorem h1113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-5] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h1102 hm arg)
  exact h78 hm v0 v1 _s0

private theorem h1114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h81 hm _s0 v0 v1

private theorem h1115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h82 hm _s0 v0 v1

private theorem h1116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-53] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h89 hm v0 _s0 v1

private theorem h1117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-54] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h90 hm v0 _s0 v1

private theorem h1118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1100 hm arg)
  exact h93 hm v0 _s0 v1

private theorem h1119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-7] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h1102 hm arg)
  exact h102 hm v0 v1 _s0

private theorem h1120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h105 hm _s0 v0 v1

private theorem h1121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h106 hm _s0 v0 v1

private theorem h1122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h107 hm _s0 v0 v1

private theorem h1123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-56] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h120 hm v0 _s0 v1

private theorem h1124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-57] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h121 hm v0 _s0 v1

private theorem h1125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-58] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h122 hm v0 _s0 v1

private theorem h1126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1100 hm arg)
  exact h125 hm v0 _s0 v1

private theorem h1127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-9] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h1102 hm arg)
  exact h137 hm v0 v1 _s0

private theorem h1128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h140 hm _s0 v0 v1

private theorem h1129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h141 hm _s0 v0 v1

private theorem h1130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h142 hm _s0 v0 v1

private theorem h1131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h143 hm _s0 v0 v1

private theorem h1132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-60] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h164 hm v0 _s0 v1

private theorem h1133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-61] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h165 hm v0 _s0 v1

private theorem h1134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-62] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h166 hm v0 _s0 v1

private theorem h1135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-63] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h167 hm v0 _s0 v1

private theorem h1136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1100 hm arg)
  exact h170 hm v0 _s0 v1

private theorem h1137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-11] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h1102 hm arg)
  exact h185 hm v0 v1 _s0

private theorem h1138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h188 hm _s0 v0 v1

private theorem h1139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h189 hm _s0 v0 v1

private theorem h1140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h190 hm _s0 v0 v1

private theorem h1141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h191 hm _s0 v0 v1

private theorem h1142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h192 hm _s0 v0 v1

private theorem h1143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-65] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h223 hm v0 _s0 v1

private theorem h1144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-66] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h224 hm v0 _s0 v1

private theorem h1145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-67] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h225 hm v0 _s0 v1

private theorem h1146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-68] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h226 hm v0 _s0 v1

private theorem h1147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-69] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h227 hm v0 _s0 v1

private theorem h1148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1100 hm arg)
  exact h230 hm v0 _s0 v1

private theorem h1149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-13] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h1102 hm arg)
  exact h248 hm v0 v1 _s0

private theorem h1150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h251 hm _s0 v0 v1

private theorem h1151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h252 hm _s0 v0 v1

private theorem h1152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h253 hm _s0 v0 v1

private theorem h1153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h254 hm _s0 v0 v1

private theorem h1154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h255 hm _s0 v0 v1

private theorem h1155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h256 hm _s0 v0 v1

private theorem h1156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-71] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h299 hm v0 _s0 v1

private theorem h1157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-72] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h300 hm v0 _s0 v1

private theorem h1158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-73] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h301 hm v0 _s0 v1

private theorem h1159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-74] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h302 hm v0 _s0 v1

private theorem h1160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-75] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h303 hm v0 _s0 v1

private theorem h1161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-76] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h304 hm v0 _s0 v1

private theorem h1162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1100 hm arg)
  exact h307 hm v0 _s0 v1

private theorem h1163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-15] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h1102 hm arg)
  exact h328 hm v0 v1 _s0

private theorem h1164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h331 hm _s0 v0 v1

private theorem h1165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h332 hm _s0 v0 v1

private theorem h1166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h333 hm _s0 v0 v1

private theorem h1167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h334 hm _s0 v0 v1

private theorem h1168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h335 hm _s0 v0 v1

private theorem h1169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-84] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h336 hm _s0 v0 v1

private theorem h1170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-85] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h337 hm _s0 v0 v1

private theorem h1171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-78] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h394 hm v0 _s0 v1

private theorem h1172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-79] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h395 hm v0 _s0 v1

private theorem h1173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-80] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h396 hm v0 _s0 v1

private theorem h1174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-81] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h397 hm v0 _s0 v1

private theorem h1175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-82] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h398 hm v0 _s0 v1

private theorem h1176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-83] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h399 hm v0 _s0 v1

private theorem h1177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-84] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h400 hm v0 _s0 v1

private theorem h1178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1100 hm arg)
  exact h403 hm v0 _s0 v1

private theorem h1179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94] := by
  intro v0
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1101 hm arg)
  have _s1 : p 18 := Classical.byContradiction (fun arg => h1102 hm arg)
  exact h427 hm v0 _s0 _s1

private theorem h1180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-87] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h430 hm _s0 v0 v1

private theorem h1181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h431 hm _s0 v0 v1

private theorem h1182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-89] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h432 hm _s0 v0 v1

private theorem h1183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-90] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h433 hm _s0 v0 v1

private theorem h1184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-91] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h434 hm _s0 v0 v1

private theorem h1185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-92] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h435 hm _s0 v0 v1

private theorem h1186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-93] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h436 hm _s0 v0 v1

private theorem h1187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 93 := Classical.byContradiction (fun arg => h1179 hm arg)
  exact h437 hm _s0 v0 _s1

private theorem h1188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34] := by
  intro v0 v1
  have _s0 : p 93 := Classical.byContradiction (fun arg => h1179 hm arg)
  exact h447 hm v0 v1 _s0

private theorem h1189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32] := by
  intro v0 v1
  have _s0 : p 93 := Classical.byContradiction (fun arg => h1179 hm arg)
  exact h457 hm v0 v1 _s0

private theorem h1190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30] := by
  intro v0 v1
  have _s0 : p 93 := Classical.byContradiction (fun arg => h1179 hm arg)
  exact h467 hm v0 v1 _s0

private theorem h1191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28] := by
  intro v0 v1
  have _s0 : p 93 := Classical.byContradiction (fun arg => h1179 hm arg)
  exact h477 hm v0 v1 _s0

private theorem h1192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26] := by
  intro v0 v1
  have _s0 : p 93 := Classical.byContradiction (fun arg => h1179 hm arg)
  exact h487 hm v0 v1 _s0

private theorem h1193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24] := by
  intro v0 v1
  have _s0 : p 93 := Classical.byContradiction (fun arg => h1179 hm arg)
  exact h497 hm v0 v1 _s0

private theorem h1194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-22] := by
  intro v0 v1
  have _s0 : p 93 := Classical.byContradiction (fun arg => h1179 hm arg)
  exact h507 hm v0 v1 _s0

private theorem h1195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h510 hm _s0 _s1 v0

private theorem h1196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : ¬p 85 := fun arg => h1195 hm arg
  exact h1178 hm _s0 v0

private theorem h1197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h511 hm _s0 _s1 v0

private theorem h1198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h512 hm _s0 _s1 v0

private theorem h1199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h513 hm _s0 _s1 v0

private theorem h1200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h514 hm _s0 _s1 v0

private theorem h1201 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h515 hm _s0 _s1 v0

private theorem h1202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h516 hm _s0 _s1 v0

private theorem h1203 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h517 hm _s0 _s1 v0

private theorem h1204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-37] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1100 hm arg)
  exact h520 hm v0 _s0 v1

private theorem h1205 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1196 hm arg
  exact h522 hm v0 _s0

private theorem h1206 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-21] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1101 hm arg)
  exact h544 hm v0 _s0 v1

private theorem h1207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,38,97,98,99,100,101,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  have _s0 : ¬p 95 := fun arg => h1205 hm arg
  exact h546 hm v0 v1 _s0 v2 v3 v4 v5 v6 v7 v8

private theorem h1208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-97] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h548 hm _s0 v0 v1

private theorem h1209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-98] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h549 hm _s0 v0 v1

private theorem h1210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-99] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h550 hm _s0 v0 v1

private theorem h1211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-100] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h551 hm _s0 v0 v1

private theorem h1212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-101] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h552 hm _s0 v0 v1

private theorem h1213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-102] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h553 hm _s0 v0 v1

private theorem h1214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-103] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h554 hm _s0 v0 v1

private theorem h1215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,6,95,98,99,100,101,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  have _s0 : ¬p 95 := fun arg => h1205 hm arg
  exact h565 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7 v8

private theorem h1216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,34,95,98,99,100,101,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  have _s0 : ¬p 95 := fun arg => h1205 hm arg
  exact h566 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7 v8

private theorem h1217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,8,95,97,99,100,101,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  have _s0 : ¬p 95 := fun arg => h1205 hm arg
  exact h575 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7 v8

private theorem h1218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,32,95,97,99,100,101,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  have _s0 : ¬p 95 := fun arg => h1205 hm arg
  exact h576 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7 v8

private theorem h1219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,10,95,97,98,100,101,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  have _s0 : ¬p 95 := fun arg => h1205 hm arg
  exact h585 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7 v8

private theorem h1220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,30,95,97,98,100,101,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  have _s0 : ¬p 95 := fun arg => h1205 hm arg
  exact h586 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7 v8

private theorem h1221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,12,95,97,98,99,101,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  have _s0 : ¬p 95 := fun arg => h1205 hm arg
  exact h595 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7 v8

private theorem h1222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,28,95,97,98,99,101,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  have _s0 : ¬p 95 := fun arg => h1205 hm arg
  exact h596 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7 v8

private theorem h1223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,14,95,97,98,99,100,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  have _s0 : ¬p 95 := fun arg => h1205 hm arg
  exact h605 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7 v8

private theorem h1224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,26,95,97,98,99,100,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  have _s0 : ¬p 95 := fun arg => h1205 hm arg
  exact h606 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7 v8

private theorem h1225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,16,95,97,98,99,100,101,103] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  have _s0 : ¬p 95 := fun arg => h1205 hm arg
  exact h615 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7 v8

private theorem h1226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,24,95,97,98,99,100,101,103] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  have _s0 : ¬p 95 := fun arg => h1205 hm arg
  exact h616 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7 v8

private theorem h1227 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,22,95,97,98,99,100,101,102] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7 v8
  have _s0 : ¬p 95 := fun arg => h1205 hm arg
  exact h626 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7 v8

private theorem h1228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-95] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h627 hm _s0 v0 v1

private theorem h1229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-97] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h629 hm _s0 v0 v1

private theorem h1230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-98] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h630 hm _s0 v0 v1

private theorem h1231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-99] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h631 hm _s0 v0 v1

private theorem h1232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-100] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h632 hm _s0 v0 v1

private theorem h1233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-101] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h633 hm _s0 v0 v1

private theorem h1234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-102] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h634 hm _s0 v0 v1

private theorem h1235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1100 hm arg)
  have _s1 : p 38 := Classical.byContradiction (fun arg => h1103 hm arg)
  exact h637 hm v0 _s0 _s1

private theorem h1236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1196 hm arg
  exact h642 hm v0 _s0

private theorem h1237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-23] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1101 hm arg)
  exact h661 hm v0 _s0 v1

private theorem h1238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h664 hm _s0 _s1 v0

private theorem h1239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h666 hm _s0 _s1 v0

private theorem h1240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h667 hm _s0 _s1 v0

private theorem h1241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h668 hm _s0 _s1 v0

private theorem h1242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h669 hm _s0 _s1 v0

private theorem h1243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h670 hm _s0 _s1 v0

private theorem h1244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h671 hm _s0 _s1 v0

private theorem h1245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : ¬p 111 := fun arg => h1244 hm arg
  exact h1237 hm _s0 v0

private theorem h1246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1245 hm arg
  exact h14 hm v0 _s0

private theorem h1247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1245 hm arg
  exact h71 hm v0 _s0

private theorem h1248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1245 hm arg
  exact h95 hm v0 _s0

private theorem h1249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1245 hm arg
  exact h130 hm v0 _s0

private theorem h1250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1245 hm arg
  exact h178 hm v0 _s0

private theorem h1251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1245 hm arg
  exact h241 hm v0 _s0

private theorem h1252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1245 hm arg
  exact h321 hm v0 _s0

private theorem h1253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1245 hm arg
  exact h540 hm v0 _s0

private theorem h1254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38] := by
  intro v0 v1
  have _s0 : p 103 := Classical.byContradiction (fun arg => h1235 hm arg)
  exact h674 hm v0 v1 _s0

private theorem h1255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34] := by
  intro v0 v1
  have _s0 : p 103 := Classical.byContradiction (fun arg => h1235 hm arg)
  exact h694 hm v0 v1 _s0

private theorem h1256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32] := by
  intro v0 v1
  have _s0 : p 103 := Classical.byContradiction (fun arg => h1235 hm arg)
  exact h704 hm v0 v1 _s0

private theorem h1257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30] := by
  intro v0 v1
  have _s0 : p 103 := Classical.byContradiction (fun arg => h1235 hm arg)
  exact h714 hm v0 v1 _s0

private theorem h1258 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-28] := by
  intro v0 v1
  have _s0 : p 103 := Classical.byContradiction (fun arg => h1235 hm arg)
  exact h724 hm v0 v1 _s0

private theorem h1259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-26] := by
  intro v0 v1
  have _s0 : p 103 := Classical.byContradiction (fun arg => h1235 hm arg)
  exact h734 hm v0 v1 _s0

private theorem h1260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-3] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h1103 hm arg)
  exact h754 hm v0 v1 _s0

private theorem h1261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1196 hm arg
  exact h759 hm v0 _s0

private theorem h1262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-25] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1101 hm arg)
  exact h775 hm v0 _s0 v1

private theorem h1263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,4,114,116,117,118,119,120] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 114 := fun arg => h1261 hm arg
  exact h776 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-114] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h778 hm v0 _s0 v1

private theorem h1265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-116] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h780 hm v0 _s0 v1

private theorem h1266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-117] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h781 hm v0 _s0 v1

private theorem h1267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-118] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h782 hm v0 _s0 v1

private theorem h1268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-119] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h783 hm v0 _s0 v1

private theorem h1269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-120] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h784 hm v0 _s0 v1

private theorem h1270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,6,113,116,117,118,119,120] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 114 := fun arg => h1261 hm arg
  exact h785 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,38,113,116,117,118,119,120] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 114 := fun arg => h1261 hm arg
  exact h786 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,10,113,114,117,118,119,120] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 114 := fun arg => h1261 hm arg
  exact h803 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,34,113,114,117,118,119,120] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 114 := fun arg => h1261 hm arg
  exact h804 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,12,113,114,116,118,119,120] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 114 := fun arg => h1261 hm arg
  exact h812 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,32,113,114,116,118,119,120] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 114 := fun arg => h1261 hm arg
  exact h813 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,14,113,114,116,117,119,120] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 114 := fun arg => h1261 hm arg
  exact h821 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,30,113,114,116,117,119,120] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 114 := fun arg => h1261 hm arg
  exact h822 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,16,113,114,116,117,118,120] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 114 := fun arg => h1261 hm arg
  exact h830 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,28,113,114,116,117,118,120] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 114 := fun arg => h1261 hm arg
  exact h831 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1280 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,26,113,114,116,117,118,119] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 114 := fun arg => h1261 hm arg
  exact h840 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-113] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h841 hm _s0 v0 v1

private theorem h1282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-114] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h842 hm _s0 v0 v1

private theorem h1283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-116] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h844 hm _s0 v0 v1

private theorem h1284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-117] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h845 hm _s0 v0 v1

private theorem h1285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-118] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h846 hm _s0 v0 v1

private theorem h1286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-119] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h847 hm _s0 v0 v1

private theorem h1287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [121,-5] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h1103 hm arg)
  exact h850 hm v0 v1 _s0

private theorem h1288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1196 hm arg
  exact h855 hm v0 _s0

private theorem h1289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [127,-27] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1101 hm arg)
  exact h868 hm v0 _s0 v1

private theorem h1290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,6,122,124,125,126,127] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 122 := fun arg => h1288 hm arg
  exact h869 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-122] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h871 hm v0 _s0 v1

private theorem h1292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-124] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h873 hm v0 _s0 v1

private theorem h1293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-125] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h874 hm v0 _s0 v1

private theorem h1294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-126] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h875 hm v0 _s0 v1

private theorem h1295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-127] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h876 hm v0 _s0 v1

private theorem h1296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,8,121,124,125,126,127] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 122 := fun arg => h1288 hm arg
  exact h877 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,38,121,124,125,126,127] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 122 := fun arg => h1288 hm arg
  exact h878 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,12,121,122,125,126,127] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 122 := fun arg => h1288 hm arg
  exact h893 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,34,121,122,125,126,127] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 122 := fun arg => h1288 hm arg
  exact h894 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,14,121,122,124,126,127] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 122 := fun arg => h1288 hm arg
  exact h901 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,32,121,122,124,126,127] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 122 := fun arg => h1288 hm arg
  exact h902 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,16,121,122,124,125,127] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 122 := fun arg => h1288 hm arg
  exact h909 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,30,121,122,124,125,127] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 122 := fun arg => h1288 hm arg
  exact h910 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,28,121,122,124,125,126] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 122 := fun arg => h1288 hm arg
  exact h918 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-121] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h919 hm _s0 v0 v1

private theorem h1306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-122] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h920 hm _s0 v0 v1

private theorem h1307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-124] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h922 hm _s0 v0 v1

private theorem h1308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-125] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h923 hm _s0 v0 v1

private theorem h1309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-126] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h924 hm _s0 v0 v1

private theorem h1310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128,-7] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h1103 hm arg)
  exact h927 hm v0 v1 _s0

private theorem h1311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1196 hm arg
  exact h932 hm v0 _s0

private theorem h1312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [133,-29] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1101 hm arg)
  exact h942 hm v0 _s0 v1

private theorem h1313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,8,129,131,132,133] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 129 := fun arg => h1311 hm arg
  exact h943 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-129] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h945 hm v0 _s0 v1

private theorem h1315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-131] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h947 hm v0 _s0 v1

private theorem h1316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-132] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h948 hm v0 _s0 v1

private theorem h1317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-133] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h949 hm v0 _s0 v1

private theorem h1318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,10,128,131,132,133] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 129 := fun arg => h1311 hm arg
  exact h950 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,38,128,131,132,133] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 129 := fun arg => h1311 hm arg
  exact h951 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,14,128,129,132,133] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 129 := fun arg => h1311 hm arg
  exact h964 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,34,128,129,132,133] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 129 := fun arg => h1311 hm arg
  exact h965 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,16,128,129,131,133] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 129 := fun arg => h1311 hm arg
  exact h971 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,32,128,129,131,133] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 129 := fun arg => h1311 hm arg
  exact h972 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,30,128,129,131,132] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 129 := fun arg => h1311 hm arg
  exact h979 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-128] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h980 hm _s0 v0 v1

private theorem h1326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-129] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h981 hm _s0 v0 v1

private theorem h1327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-131] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h983 hm _s0 v0 v1

private theorem h1328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-132] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h984 hm _s0 v0 v1

private theorem h1329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [134,-9] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h1103 hm arg)
  exact h987 hm v0 v1 _s0

private theorem h1330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-136] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1196 hm arg
  exact h992 hm v0 _s0

private theorem h1331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [138,-31] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1101 hm arg)
  exact h999 hm v0 _s0 v1

private theorem h1332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134,10,135,137,138] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 135 := fun arg => h1330 hm arg
  exact h1000 hm v0 v1 v2 _s0 v3 v4

private theorem h1333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-135] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h1002 hm v0 _s0 v1

private theorem h1334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-137] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h1004 hm v0 _s0 v1

private theorem h1335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-138] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h1005 hm v0 _s0 v1

private theorem h1336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135,12,134,137,138] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 135 := fun arg => h1330 hm arg
  exact h1006 hm v0 v1 v2 _s0 v3 v4

private theorem h1337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135,38,134,137,138] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 135 := fun arg => h1330 hm arg
  exact h1007 hm v0 v1 v2 _s0 v3 v4

private theorem h1338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137,16,134,135,138] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 135 := fun arg => h1330 hm arg
  exact h1018 hm v0 v1 v2 v3 _s0 v4

private theorem h1339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137,34,134,135,138] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 135 := fun arg => h1330 hm arg
  exact h1019 hm v0 v1 v2 v3 _s0 v4

private theorem h1340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-138,32,134,135,137] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 135 := fun arg => h1330 hm arg
  exact h1025 hm v0 v1 v2 v3 _s0 v4

private theorem h1341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-134] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h1026 hm _s0 v0 v1

private theorem h1342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-135] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h1027 hm _s0 v0 v1

private theorem h1343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-137] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h1029 hm _s0 v0 v1

private theorem h1344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [139,-11] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h1103 hm arg)
  exact h1032 hm v0 v1 _s0

private theorem h1345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-141] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1196 hm arg
  exact h1037 hm v0 _s0

private theorem h1346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [142,-33] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1101 hm arg)
  exact h1041 hm v0 _s0 v1

private theorem h1347 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-139,12,140,142] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 140 := fun arg => h1345 hm arg
  exact h1042 hm v0 v1 v2 _s0 v3

private theorem h1348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-140] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h1044 hm v0 _s0 v1

private theorem h1349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-142] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h1046 hm v0 _s0 v1

private theorem h1350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-140,14,139,142] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 140 := fun arg => h1345 hm arg
  exact h1047 hm v0 v1 v2 _s0 v3

private theorem h1351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-140,38,139,142] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 140 := fun arg => h1345 hm arg
  exact h1048 hm v0 v1 v2 _s0 v3

private theorem h1352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-142,34,139,140] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 140 := fun arg => h1345 hm arg
  exact h1058 hm v0 v1 v2 v3 _s0

private theorem h1353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-139] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h1059 hm _s0 v0 v1

private theorem h1354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-140] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h1060 hm _s0 v0 v1

private theorem h1355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [143,-13] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h1103 hm arg)
  exact h1064 hm v0 v1 _s0

private theorem h1356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-145] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1196 hm arg
  exact h1069 hm v0 _s0

private theorem h1357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-143,14,144] := by
  intro v0 v1 v2
  have _s0 : ¬p 144 := fun arg => h1356 hm arg
  exact h1071 hm v0 v1 v2 _s0

private theorem h1358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-144] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h1073 hm v0 _s0 v1

private theorem h1359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-144,16,143] := by
  intro v0 v1 v2
  have _s0 : ¬p 144 := fun arg => h1356 hm arg
  exact h1075 hm v0 v1 v2 _s0

private theorem h1360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-144,38,143] := by
  intro v0 v1 v2
  have _s0 : ¬p 144 := fun arg => h1356 hm arg
  exact h1076 hm v0 v1 v2 _s0

private theorem h1361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [146,-15] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h1103 hm arg)
  exact h1085 hm v0 v1 _s0

private theorem h1362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [147,-37] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1101 hm arg)
  exact h1088 hm v0 _s0 v1

private theorem h1363 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-147] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h1091 hm v0 _s0 v1

private theorem h1364 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-146] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h1094 hm _s0 v0 v1

private theorem h1365 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [148] := by
  intro v0
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1101 hm arg)
  have _s1 : p 38 := Classical.byContradiction (fun arg => h1103 hm arg)
  exact h1097 hm v0 _s0 _s1

private theorem h1366 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-146,-147] := by
  intro v0 v1
  have _s0 : ¬p 104 := fun arg => h1238 hm arg
  have _s1 : ¬p 110 := fun arg => h1243 hm arg
  have _s2 : ¬p 109 := fun arg => h1242 hm arg
  have _s3 : ¬p 74 := fun arg => h1251 hm arg
  have _s4 : ¬p 87 := fun arg => h1198 hm arg
  have _s5 : ¬p 107 := fun arg => h1240 hm arg
  have _s6 : ¬p 101 := fun arg => h1253 hm arg
  have _s7 : ¬p 56 := fun arg => h1248 hm arg
  have _s8 : p 36 := Classical.byContradiction (fun arg => h1087 hm v1 arg)
  have _s9 : ¬p 2 := fun arg => h640 hm _s0 arg _s8
  have _s10 : ¬p 51 := fun arg => h61 hm arg _s9
  have _s11 : p 94 := Classical.byContradiction (fun arg => h1204 hm arg _s8)
  have _s12 : ¬p 21 := fun arg => h1228 hm arg _s11
  have _s13 : ¬p 50 := fun arg => h65 hm arg _s12 _s10
  have _s14 : ¬p 20 := fun arg => h1108 hm _s13 arg
  have _s15 : ¬p 102 := fun arg => h543 hm arg _s14
  have _s16 : ¬p 75 := fun arg => h244 hm arg _s14
  have _s17 : ¬p 57 := fun arg => h98 hm arg _s14
  have _s18 : ¬p 71 := fun arg => h231 hm arg _s9
  have _s19 : ¬p 15 := fun arg => h1363 hm arg v1
  have _s20 : p 14 := Classical.byContradiction (fun arg => h1083 hm v0 arg)
  have _s21 : ¬p 37 := fun arg => h1364 hm arg v0
  have _s22 : ¬p 24 := fun arg => h658 hm _s1 _s20 arg
  have _s23 : p 143 := Classical.byContradiction (fun arg => h1067 hm arg _s20 _s8)
  have _s24 : ¬p 55 := fun arg => h92 hm arg _s22
  have _s25 : ¬p 73 := fun arg => h238 hm arg _s22
  have _s26 : ¬p 100 := fun arg => h537 hm arg _s22
  have _s27 : ¬p 13 := fun arg => h1358 hm arg _s23
  have _s28 : p 142 := Classical.byContradiction (fun arg => h1359 hm _s23 _s19 arg)
  have _s29 : p 12 := Classical.byContradiction (fun arg => h1062 hm _s28 arg)
  have _s30 : p 76 := Classical.byContradiction (fun arg => h1149 hm arg _s29)
  have _s31 : ¬p 26 := fun arg => h655 hm _s2 _s29 arg
  have _s32 : ¬p 72 := fun arg => h235 hm arg _s31
  have _s33 : ¬p 99 := fun arg => h534 hm arg _s31
  have _s34 : p 70 := Classical.byContradiction (fun arg => h297 hm _s30 _s27 arg _s18 _s32 _s25 _s3 _s16)
  have _s35 : p 30 := Classical.byContradiction (fun arg => h229 hm _s34 arg)
  have _s36 : ¬p 4 := fun arg => h409 hm _s4 arg _s35
  have _s37 : ¬p 8 := fun arg => h649 hm _s5 arg _s35
  have _s38 : p 131 := Classical.byContradiction (fun arg => h939 hm arg _s20 _s35)
  have _s39 : ¬p 96 := fun arg => h524 hm arg _s36
  have _s40 : ¬p 98 := fun arg => h530 hm arg _s37
  have _s41 : ¬p 7 := fun arg => h1316 hm arg _s38
  have _s42 : p 97 := Classical.byContradiction (fun arg => h1207 hm _s11 _s21 _s39 arg _s40 _s33 _s26 _s6 _s15)
  have _s43 : ¬p 58 := fun arg => h118 hm arg _s41 _s24 _s7 _s17
  have _s44 : p 6 := Classical.byContradiction (fun arg => h527 hm _s42 arg)
  exact h1119 hm _s43 _s44

private theorem h1367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,54] := by
  intro v0 v1
  have _s0 : ¬p 52 := fun arg => h1247 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h31 hm v0 arg)
  have _s2 : ¬p 5 := fun arg => h32 hm v0 arg
  have _s3 : p 54 := Classical.byContradiction (fun arg => h1113 hm arg _s1)
  exact h87 hm _s3 _s2 _s0 v1

private theorem h1368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,60,-37] := by
  intro v0 v1 v2
  have _s0 : ¬p 104 := fun arg => h1238 hm arg
  have _s1 : ¬p 61 := fun arg => h1249 hm arg
  have _s2 : ¬p 2 := fun arg => h640 hm _s0 arg v2
  have _s3 : ¬p 51 := fun arg => h61 hm arg _s2
  have _s4 : p 94 := Classical.byContradiction (fun arg => h1204 hm arg v2)
  have _s5 : ¬p 21 := fun arg => h1228 hm arg _s4
  have _s6 : ¬p 50 := fun arg => h65 hm arg _s5 _s3
  have _s7 : ¬p 20 := fun arg => h1108 hm _s6 arg
  have _s8 : ¬p 62 := fun arg => h133 hm arg _s7
  have _s9 : ¬p 60 := fun arg => h126 hm arg _s2
  have _s10 : p 8 := Classical.byContradiction (fun arg => h37 hm v0 arg)
  have _s11 : ¬p 9 := fun arg => h38 hm v0 arg
  have _s12 : p 63 := Classical.byContradiction (fun arg => h1127 hm arg _s10)
  exact h162 hm _s12 _s11 v1 _s9 _s1 _s8

private theorem h1369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-143,-147] := by
  intro v0 v1
  have _s0 : ¬p 104 := fun arg => h1238 hm arg
  have _s1 : ¬p 109 := fun arg => h1242 hm arg
  have _s2 : ¬p 56 := fun arg => h1248 hm arg
  have _s3 : p 36 := Classical.byContradiction (fun arg => h1087 hm v1 arg)
  have _s4 : ¬p 2 := fun arg => h640 hm _s0 arg _s3
  have _s5 : ¬p 53 := fun arg => h73 hm arg _s4
  have _s6 : ¬p 42 := fun arg => h1367 hm arg _s5
  have _s7 : ¬p 145 := fun arg => h1366 hm arg v1
  have _s8 : p 37 := Classical.byContradiction (fun arg => h1093 hm v1 arg _s7)
  have _s9 : ¬p 100 := fun arg => h1212 hm _s8 arg
  have _s10 : ¬p 14 := fun arg => h1361 hm _s7 arg
  have _s11 : ¬p 143 := fun arg => h1065 hm arg _s10
  have _s12 : ¬p 47 := fun arg => h46 hm arg _s10
  have _s13 : ¬p 51 := fun arg => h61 hm arg _s4
  have _s14 : p 94 := Classical.byContradiction (fun arg => h1204 hm arg _s3)
  have _s15 : ¬p 21 := fun arg => h1228 hm arg _s14
  have _s16 : ¬p 50 := fun arg => h65 hm arg _s15 _s13
  have _s17 : ¬p 20 := fun arg => h1108 hm _s16 arg
  have _s18 : ¬p 57 := fun arg => h98 hm arg _s17
  have _s19 : ¬p 41 := fun arg => h28 hm arg _s4
  have _s20 : p 12 := Classical.byContradiction (fun arg => h1062 hm v0 arg)
  have _s21 : p 13 := Classical.byContradiction (fun arg => h1357 hm v0 arg _s11)
  have _s22 : ¬p 24 := fun arg => h538 hm _s9 _s20 arg
  have _s23 : ¬p 26 := fun arg => h655 hm _s1 _s20 arg
  have _s24 : ¬p 46 := fun arg => h44 hm arg _s21
  have _s25 : ¬p 138 := fun arg => h1049 hm _s21 _s8 arg
  have _s26 : ¬p 55 := fun arg => h92 hm arg _s22
  have _s27 : ¬p 59 := fun arg => h124 hm arg _s23
  have _s28 : ¬p 10 := fun arg => h1344 hm _s25 arg
  have _s29 : ¬p 45 := fun arg => h40 hm arg _s28
  have _s30 : ¬p 44 := fun arg => h1368 hm arg _s27 _s3
  have _s31 : p 43 := Classical.byContradiction (fun arg => h1106 hm _s19 _s6 arg _s30 _s29 _s24 _s12)
  have _s32 : p 6 := Classical.byContradiction (fun arg => h34 hm _s31 arg)
  have _s33 : ¬p 7 := fun arg => h35 hm _s31 arg
  have _s34 : p 58 := Classical.byContradiction (fun arg => h1119 hm arg _s32)
  exact h118 hm _s34 _s33 _s26 _s2 _s18

private theorem h1370 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,46,-147] := by
  intro v0 v1 v2
  have _s0 : ¬p 104 := fun arg => h1238 hm arg
  have _s1 : ¬p 88 := fun arg => h1199 hm arg
  have _s2 : ¬p 142 := fun arg => h1369 hm arg v2
  have _s3 : ¬p 12 := fun arg => h1355 hm _s2 arg
  have _s4 : ¬p 130 := fun arg => h934 hm arg _s3
  have _s5 : ¬p 46 := fun arg => h43 hm arg _s3
  have _s6 : p 36 := Classical.byContradiction (fun arg => h1087 hm v2 arg)
  have _s7 : ¬p 2 := fun arg => h640 hm _s0 arg _s6
  have _s8 : ¬p 53 := fun arg => h73 hm arg _s7
  have _s9 : ¬p 42 := fun arg => h1367 hm arg _s8
  have _s10 : ¬p 145 := fun arg => h1366 hm arg v2
  have _s11 : ¬p 14 := fun arg => h1361 hm _s10 arg
  have _s12 : ¬p 131 := fun arg => h937 hm arg _s11
  have _s13 : ¬p 47 := fun arg => h46 hm arg _s11
  have _s14 : p 37 := Classical.byContradiction (fun arg => h1093 hm v2 arg _s10)
  have _s15 : ¬p 41 := fun arg => h28 hm arg _s7
  have _s16 : p 43 := Classical.byContradiction (fun arg => h1106 hm _s15 _s9 arg v0 v1 _s5 _s13)
  have _s17 : p 6 := Classical.byContradiction (fun arg => h34 hm _s16 arg)
  have _s18 : ¬p 7 := fun arg => h35 hm _s16 arg
  have _s19 : ¬p 28 := fun arg => h412 hm _s1 _s17 arg
  have _s20 : p 127 := Classical.byContradiction (fun arg => h1310 hm arg _s17)
  have _s21 : ¬p 132 := fun arg => h941 hm arg _s19
  have _s22 : ¬p 9 := fun arg => h952 hm arg _s14 _s20
  have _s23 : p 128 := Classical.byContradiction (fun arg => h1313 hm _s20 _s18 arg _s4 _s12 _s21)
  have _s24 : ¬p 8 := fun arg => h39 hm v0 arg _s22
  exact h928 hm _s23 _s24

private theorem h1371 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,-37] := by
  intro v0 v1
  have _s0 : ¬p 89 := fun arg => h1200 hm arg
  have _s1 : p 8 := Classical.byContradiction (fun arg => h37 hm v0 arg)
  have _s2 : p 59 := Classical.byContradiction (fun arg => h1368 hm v0 arg v1)
  have _s3 : ¬p 26 := fun arg => h415 hm _s0 _s1 arg
  exact h124 hm _s2 _s3

private theorem h1372 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-147] := by
  intro v0
  have _s0 : ¬p 104 := fun arg => h1238 hm arg
  have _s1 : ¬p 90 := fun arg => h1201 hm arg
  have _s2 : ¬p 108 := fun arg => h1241 hm arg
  have _s3 : ¬p 67 := fun arg => h1250 hm arg
  have _s4 : p 36 := Classical.byContradiction (fun arg => h1087 hm v0 arg)
  have _s5 : p 94 := Classical.byContradiction (fun arg => h1204 hm arg _s4)
  have _s6 : ¬p 2 := fun arg => h640 hm _s0 arg _s4
  have _s7 : ¬p 21 := fun arg => h1228 hm arg _s5
  have _s8 : ¬p 51 := fun arg => h61 hm arg _s6
  have _s9 : ¬p 65 := fun arg => h171 hm arg _s6
  have _s10 : ¬p 50 := fun arg => h65 hm arg _s7 _s8
  have _s11 : ¬p 20 := fun arg => h1108 hm _s10 arg
  have _s12 : ¬p 68 := fun arg => h181 hm arg _s11
  have _s13 : ¬p 44 := fun arg => h1371 hm arg _s4
  have _s14 : p 45 := Classical.byContradiction (fun arg => h1370 hm _s13 arg v0)
  have _s15 : p 10 := Classical.byContradiction (fun arg => h40 hm _s14 arg)
  have _s16 : ¬p 11 := fun arg => h41 hm _s14 arg
  have _s17 : p 69 := Classical.byContradiction (fun arg => h1137 hm arg _s15)
  have _s18 : ¬p 24 := fun arg => h418 hm _s1 _s15 arg
  have _s19 : ¬p 28 := fun arg => h652 hm _s2 _s15 arg
  have _s20 : ¬p 66 := fun arg => h175 hm arg _s18
  have _s21 : ¬p 64 := fun arg => h169 hm arg _s19
  exact h221 hm _s17 _s16 _s21 _s9 _s20 _s3 _s12

private theorem h1373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : ¬p 146 := fun arg => h1372 hm arg
  exact h1362 hm _s0 v0

private theorem h1374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1373 hm arg
  exact h21 hm v0 _s0

private theorem h1375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1373 hm arg
  exact h519 hm v0 _s0

private theorem h1376 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1373 hm arg
  exact h756 hm v0 _s0

private theorem h1377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1373 hm arg
  exact h852 hm v0 _s0

private theorem h1378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1373 hm arg
  exact h929 hm v0 _s0

private theorem h1379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1373 hm arg
  exact h989 hm v0 _s0

private theorem h1380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-140] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1373 hm arg
  exact h1034 hm v0 _s0

private theorem h1381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-144] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1373 hm arg
  exact h1066 hm v0 _s0

private theorem h1382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : ¬p 90 := fun arg => h1201 hm arg
  have _s1 : ¬p 108 := fun arg => h1241 hm arg
  have _s2 : ¬p 139 := fun arg => h1380 hm arg
  have _s3 : ¬p 86 := fun arg => h1197 hm arg
  have _s4 : ¬p 146 := fun arg => h1372 hm arg
  have _s5 : ¬p 67 := fun arg => h1250 hm arg
  have _s6 : ¬p 107 := fun arg => h1240 hm arg
  have _s7 : ¬p 113 := fun arg => h1376 hm arg
  have _s8 : p 10 := Classical.byContradiction (fun arg => h40 hm v0 arg)
  have _s9 : ¬p 11 := fun arg => h41 hm v0 arg
  have _s10 : p 69 := Classical.byContradiction (fun arg => h1137 hm arg _s8)
  have _s11 : ¬p 24 := fun arg => h418 hm _s0 _s8 arg
  have _s12 : ¬p 28 := fun arg => h652 hm _s1 _s8 arg
  have _s13 : p 138 := Classical.byContradiction (fun arg => h1344 hm arg _s8)
  have _s14 : ¬p 66 := fun arg => h175 hm arg _s11
  have _s15 : ¬p 119 := fun arg => h774 hm arg _s11
  have _s16 : ¬p 64 := fun arg => h169 hm arg _s12
  have _s17 : ¬p 117 := fun arg => h768 hm arg _s12
  have _s18 : p 141 := Classical.byContradiction (fun arg => h1347 hm _s13 _s9 _s2 arg)
  have _s19 : ¬p 33 := fun arg => h1353 hm arg _s13
  have _s20 : p 32 := Classical.byContradiction (fun arg => h1040 hm _s18 arg)
  have _s21 : p 77 := Classical.byContradiction (fun arg => h1162 hm arg _s20)
  have _s22 : ¬p 2 := fun arg => h406 hm _s3 arg _s20
  have _s23 : ¬p 15 := fun arg => h1171 hm arg _s21
  have _s24 : ¬p 65 := fun arg => h171 hm arg _s22
  have _s25 : ¬p 112 := fun arg => h752 hm arg _s22
  have _s26 : ¬p 145 := fun arg => h1089 hm arg _s23 _s4
  have _s27 : p 68 := Classical.byContradiction (fun arg => h221 hm _s10 _s9 _s16 _s24 _s14 _s5 arg)
  have _s28 : ¬p 14 := fun arg => h1361 hm _s26 arg
  have _s29 : p 8 := Classical.byContradiction (fun arg => h180 hm _s27 arg)
  have _s30 : ¬p 118 := fun arg => h770 hm arg _s28
  have _s31 : ¬p 30 := fun arg => h649 hm _s6 _s29 arg
  have _s32 : p 115 := Classical.byContradiction (fun arg => h763 hm arg _s29 _s20)
  have _s33 : ¬p 116 := fun arg => h765 hm arg _s31
  exact h1273 hm _s32 _s19 _s25 _s7 _s33 _s17 _s30 _s15

private theorem h1383 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,132,117,119,-10] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 86 := fun arg => h1197 hm arg
  have _s1 : ¬p 113 := fun arg => h1376 hm arg
  have _s2 : ¬p 128 := fun arg => h1378 hm arg
  have _s3 : ¬p 62 := fun arg => h1135 hm v4 arg
  have _s4 : ¬p 60 := fun arg => h1133 hm v4 arg
  have _s5 : p 2 := Classical.byContradiction (fun arg => h28 hm v0 arg)
  have _s6 : ¬p 3 := fun arg => h29 hm v0 arg
  have _s7 : p 51 := Classical.byContradiction (fun arg => h1109 hm arg _s5)
  have _s8 : ¬p 32 := fun arg => h406 hm _s0 _s5 arg
  have _s9 : p 112 := Classical.byContradiction (fun arg => h1260 hm arg _s5)
  have _s10 : ¬p 24 := fun arg => h128 hm _s4 _s5 arg
  have _s11 : p 50 := Classical.byContradiction (fun arg => h67 hm _s7 _s6 arg)
  have _s12 : ¬p 115 := fun arg => h762 hm arg _s8
  have _s13 : ¬p 130 := fun arg => h935 hm arg _s8
  have _s14 : ¬p 119 := fun arg => h774 hm arg _s10
  have _s15 : p 20 := Classical.byContradiction (fun arg => h59 hm _s11 arg)
  have _s16 : p 117 := Classical.byContradiction (fun arg => h1263 hm _s9 _s6 _s1 _s12 v2 arg v3 _s14)
  have _s17 : p 102 := Classical.byContradiction (fun arg => h1206 hm arg _s15)
  have _s18 : ¬p 6 := fun arg => h134 hm _s3 arg _s15
  have _s19 : p 28 := Classical.byContradiction (fun arg => h768 hm _s16 arg)
  have _s20 : ¬p 29 := fun arg => h594 hm v4 arg _s17
  have _s21 : ¬p 127 := fun arg => h925 hm arg _s18
  have _s22 : p 132 := Classical.byContradiction (fun arg => h1312 hm arg _s19)
  exact h1324 hm _s22 _s20 _s21 _s2 _s13 v1

private theorem h1384 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,42] := by
  intro v0 v1
  have _s0 : p 2 := Classical.byContradiction (fun arg => h73 hm v0 arg)
  have _s1 : p 20 := Classical.byContradiction (fun arg => h74 hm v0 arg)
  have _s2 : p 3 := Classical.byContradiction (fun arg => h30 hm v1 _s0 arg)
  have _s3 : p 50 := Classical.byContradiction (fun arg => h1108 hm arg _s1)
  exact h1111 hm _s2 _s3

private theorem h1385 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,132] := by
  intro v0 v1
  have _s0 : ¬p 88 := fun arg => h1199 hm arg
  have _s1 : ¬p 106 := fun arg => h1239 hm arg
  have _s2 : ¬p 128 := fun arg => h1378 hm arg
  have _s3 : p 6 := Classical.byContradiction (fun arg => h34 hm v0 arg)
  have _s4 : ¬p 7 := fun arg => h35 hm v0 arg
  have _s5 : ¬p 28 := fun arg => h412 hm _s0 _s3 arg
  have _s6 : ¬p 32 := fun arg => h646 hm _s1 _s3 arg
  have _s7 : p 127 := Classical.byContradiction (fun arg => h1310 hm arg _s3)
  have _s8 : ¬p 132 := fun arg => h941 hm arg _s5
  have _s9 : ¬p 130 := fun arg => h935 hm arg _s6
  exact h1313 hm _s7 _s4 _s2 _s9 v1 _s8

private theorem h1386 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : ¬p 143 := fun arg => h1381 hm arg
  have _s1 : p 12 := Classical.byContradiction (fun arg => h43 hm v0 arg)
  have _s2 : ¬p 13 := fun arg => h44 hm v0 arg
  have _s3 : p 142 := Classical.byContradiction (fun arg => h1355 hm arg _s1)
  exact h1357 hm _s3 _s2 _s0

private theorem h1387 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : ¬p 146 := fun arg => h1372 hm arg
  have _s1 : p 14 := Classical.byContradiction (fun arg => h46 hm v0 arg)
  have _s2 : ¬p 15 := fun arg => h47 hm v0 arg
  have _s3 : p 145 := Classical.byContradiction (fun arg => h1361 hm arg _s1)
  exact h1089 hm _s3 _s2 _s0

private theorem h1388 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : ¬p 106 := fun arg => h1239 hm arg
  have _s1 : ¬p 47 := fun arg => h1387 hm arg
  have _s2 : ¬p 107 := fun arg => h1240 hm arg
  have _s3 : ¬p 134 := fun arg => h1379 hm arg
  have _s4 : p 6 := Classical.byContradiction (fun arg => h34 hm v0 arg)
  have _s5 : p 131 := Classical.byContradiction (fun arg => h1385 hm v0 arg)
  have _s6 : ¬p 32 := fun arg => h646 hm _s0 _s4 arg
  have _s7 : p 127 := Classical.byContradiction (fun arg => h1310 hm arg _s4)
  have _s8 : p 14 := Classical.byContradiction (fun arg => h937 hm _s5 arg)
  have _s9 : p 30 := Classical.byContradiction (fun arg => h938 hm _s5 arg)
  have _s10 : ¬p 136 := fun arg => h995 hm arg _s6
  have _s11 : p 15 := Classical.byContradiction (fun arg => h48 hm _s1 _s8 arg)
  have _s12 : ¬p 8 := fun arg => h649 hm _s2 arg _s9
  have _s13 : p 137 := Classical.byContradiction (fun arg => h1331 hm arg _s9)
  have _s14 : ¬p 31 := fun arg => h973 hm _s11 arg _s7
  have _s15 : ¬p 133 := fun arg => h985 hm arg _s12
  exact h1340 hm _s13 _s14 _s15 _s3 _s10

private theorem h1389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,45] := by
  intro v0 v1
  have _s0 : ¬p 52 := fun arg => h1247 hm arg
  have _s1 : ¬p 43 := fun arg => h1388 hm arg
  have _s2 : ¬p 46 := fun arg => h1386 hm arg
  have _s3 : ¬p 47 := fun arg => h1387 hm arg
  have _s4 : ¬p 45 := fun arg => h1382 hm arg
  have _s5 : p 41 := Classical.byContradiction (fun arg => h1106 hm arg v0 _s1 v1 _s4 _s2 _s3)
  have _s6 : p 2 := Classical.byContradiction (fun arg => h28 hm _s5 arg)
  have _s7 : ¬p 3 := fun arg => h29 hm _s5 arg
  have _s8 : p 51 := Classical.byContradiction (fun arg => h1109 hm arg _s6)
  have _s9 : p 50 := Classical.byContradiction (fun arg => h67 hm _s8 _s7 arg)
  have _s10 : p 20 := Classical.byContradiction (fun arg => h59 hm _s9 arg)
  have _s11 : p 53 := Classical.byContradiction (fun arg => h75 hm arg _s6 _s10)
  have _s12 : p 54 := Classical.byContradiction (fun arg => h83 hm _s11 _s7 _s0 arg)
  have _s13 : ¬p 5 := fun arg => h1117 hm arg _s11
  have _s14 : p 4 := Classical.byContradiction (fun arg => h76 hm _s12 arg)
  exact h33 hm v0 _s14 _s13

private theorem h1390 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45] := by
  intro v0
  have _s0 : ¬p 87 := fun arg => h1198 hm arg
  have _s1 : ¬p 86 := fun arg => h1197 hm arg
  have _s2 : ¬p 92 := fun arg => h1203 hm arg
  have _s3 : ¬p 121 := fun arg => h1377 hm arg
  have _s4 : ¬p 109 := fun arg => h1242 hm arg
  have _s5 : ¬p 101 := fun arg => h1253 hm arg
  have _s6 : ¬p 94 := fun arg => h1375 hm arg
  have _s7 : ¬p 45 := fun arg => h1382 hm arg
  have _s8 : p 42 := Classical.byContradiction (fun arg => h1389 hm arg v0)
  have _s9 : p 4 := Classical.byContradiction (fun arg => h31 hm _s8 arg)
  have _s10 : ¬p 5 := fun arg => h32 hm _s8 arg
  have _s11 : p 53 := Classical.byContradiction (fun arg => h1367 hm _s8 arg)
  have _s12 : ¬p 30 := fun arg => h409 hm _s0 _s9 arg
  have _s13 : p 120 := Classical.byContradiction (fun arg => h1287 hm arg _s9)
  have _s14 : p 2 := Classical.byContradiction (fun arg => h73 hm _s11 arg)
  have _s15 : p 20 := Classical.byContradiction (fun arg => h74 hm _s11 arg)
  have _s16 : p 41 := Classical.byContradiction (fun arg => h1384 hm _s11 arg)
  have _s17 : ¬p 97 := fun arg => h528 hm arg _s12
  have _s18 : ¬p 116 := fun arg => h765 hm arg _s12
  have _s19 : ¬p 124 := fun arg => h861 hm arg _s12
  have _s20 : ¬p 131 := fun arg => h938 hm arg _s12
  have _s21 : p 51 := Classical.byContradiction (fun arg => h1109 hm arg _s14)
  have _s22 : ¬p 32 := fun arg => h406 hm _s1 _s14 arg
  have _s23 : ¬p 14 := fun arg => h424 hm _s2 arg _s15
  have _s24 : p 102 := Classical.byContradiction (fun arg => h1206 hm arg _s15)
  have _s25 : ¬p 21 := fun arg => h1110 hm arg _s21
  have _s26 : ¬p 96 := fun arg => h525 hm arg _s22
  have _s27 : ¬p 123 := fun arg => h858 hm arg _s22
  have _s28 : ¬p 118 := fun arg => h770 hm arg _s23
  have _s29 : ¬p 125 := fun arg => h863 hm arg _s23
  have _s30 : p 126 := Classical.byContradiction (fun arg => h1290 hm _s13 _s10 _s3 _s27 _s19 _s29 arg)
  have _s31 : ¬p 9 := fun arg => h1383 hm _s16 _s20 _s18 _s28 arg
  have _s32 : p 26 := Classical.byContradiction (fun arg => h867 hm _s30 arg)
  have _s33 : ¬p 8 := fun arg => h39 hm v0 arg _s31
  have _s34 : ¬p 12 := fun arg => h655 hm _s4 arg _s32
  have _s35 : p 65 := Classical.byContradiction (fun arg => h173 hm arg _s14 _s32)
  have _s36 : ¬p 98 := fun arg => h530 hm arg _s33
  have _s37 : ¬p 100 := fun arg => h536 hm arg _s34
  have _s38 : ¬p 11 := fun arg => h1144 hm arg _s35
  have _s39 : p 99 := Classical.byContradiction (fun arg => h1227 hm _s24 _s25 _s6 _s26 _s17 _s36 arg _s37 _s5)
  have _s40 : ¬p 10 := fun arg => h42 hm _s7 arg _s38
  exact h533 hm _s39 _s40

private theorem h1391 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 44 := Classical.byContradiction (fun arg => h1390 hm arg)
  exact h37 hm _s0 v0

private theorem h1392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 44 := Classical.byContradiction (fun arg => h1390 hm arg)
  exact h38 hm _s0 v0

private theorem h1393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h1391 hm arg)
  exact h1127 hm v0 _s0

private theorem h1394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h1391 hm arg)
  have _s1 : ¬p 89 := fun arg => h1200 hm arg
  exact h415 hm _s1 _s0 v0

private theorem h1395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h1391 hm arg)
  have _s1 : ¬p 107 := fun arg => h1240 hm arg
  exact h649 hm _s1 _s0 v0

private theorem h1396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [134] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h1391 hm arg)
  exact h1329 hm v0 _s0

private theorem h1397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 63 := Classical.byContradiction (fun arg => h1393 hm arg)
  exact h1131 hm v0 _s0

private theorem h1398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h1394 hm arg
  exact h124 hm v0 _s0

private theorem h1399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h1394 hm arg
  exact h172 hm v0 _s0

private theorem h1400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h1394 hm arg
  exact h235 hm v0 _s0

private theorem h1401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h1394 hm arg
  exact h315 hm v0 _s0

private theorem h1402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h1394 hm arg
  exact h534 hm v0 _s0

private theorem h1403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h1394 hm arg
  exact h771 hm v0 _s0

private theorem h1404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h1394 hm arg
  exact h867 hm v0 _s0

private theorem h1405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1395 hm arg
  exact h18 hm v0 _s0

private theorem h1406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1395 hm arg
  exact h229 hm v0 _s0

private theorem h1407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1395 hm arg
  exact h309 hm v0 _s0

private theorem h1408 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1395 hm arg
  exact h528 hm v0 _s0

private theorem h1409 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1395 hm arg
  exact h765 hm v0 _s0

private theorem h1410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1395 hm arg
  exact h861 hm v0 _s0

private theorem h1411 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1395 hm arg
  exact h938 hm v0 _s0

private theorem h1412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-138] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1395 hm arg
  exact h998 hm v0 _s0

private theorem h1413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [137] := by
  intro v0
  have _s0 : p 133 := Classical.byContradiction (fun arg => h1396 hm arg)
  have _s1 : ¬p 134 := fun arg => h1379 hm arg
  have _s2 : ¬p 9 := fun arg => h1392 hm arg
  have _s3 : ¬p 137 := fun arg => h1412 hm arg
  exact h1332 hm _s0 _s2 _s1 v0 _s3

private theorem h1414 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 136 := Classical.byContradiction (fun arg => h1413 hm arg)
  exact h994 hm _s0 v0

private theorem h1415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33] := by
  intro v0
  have _s0 : p 136 := Classical.byContradiction (fun arg => h1413 hm arg)
  exact h995 hm _s0 v0

private theorem h1416 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [16] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1414 hm arg)
  have _s1 : ¬p 47 := fun arg => h1387 hm arg
  exact h48 hm _s1 _s0 v0

private theorem h1417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1414 hm arg)
  exact h1163 hm v0 _s0

private theorem h1418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1414 hm arg)
  have _s1 : ¬p 92 := fun arg => h1203 hm arg
  exact h424 hm _s1 _s0 v0

private theorem h1419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1414 hm arg)
  have _s1 : ¬p 110 := fun arg => h1243 hm arg
  exact h658 hm _s1 _s0 v0

private theorem h1420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [146] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1414 hm arg)
  exact h1361 hm v0 _s0

private theorem h1421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78] := by
  intro v0
  have _s0 : p 32 := Classical.byContradiction (fun arg => h1415 hm arg)
  exact h1162 hm v0 _s0

private theorem h1422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-3] := by
  intro v0
  have _s0 : p 32 := Classical.byContradiction (fun arg => h1415 hm arg)
  have _s1 : ¬p 86 := fun arg => h1197 hm arg
  exact h406 hm _s1 v0 _s0

private theorem h1423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7] := by
  intro v0
  have _s0 : p 32 := Classical.byContradiction (fun arg => h1415 hm arg)
  have _s1 : ¬p 106 := fun arg => h1239 hm arg
  exact h646 hm _s1 v0 _s0

private theorem h1424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [142] := by
  intro v0
  have _s0 : p 32 := Classical.byContradiction (fun arg => h1415 hm arg)
  exact h1346 hm v0 _s0

private theorem h1425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116] := by
  intro v0
  have _s0 : p 32 := Classical.byContradiction (fun arg => h1415 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h1391 hm arg)
  exact h763 hm v0 _s1 _s0

private theorem h1426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h1416 hm arg)
  exact h1173 hm _s0 v0

private theorem h1427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h1416 hm arg)
  exact h1175 hm _s0 v0

private theorem h1428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h1416 hm arg)
  exact h1177 hm _s0 v0

private theorem h1429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h1416 hm arg)
  exact h1194 hm _s0 v0

private theorem h1430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h1416 hm arg)
  exact h1259 hm _s0 v0

private theorem h1431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 15 := Classical.byContradiction (fun arg => h1416 hm arg)
  have _s1 : p 77 := Classical.byContradiction (fun arg => h1421 hm arg)
  exact h1171 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h1431 hm)

theorem decoded : (numeric data).relabel (decode 8 10) = specification 8 10 [] := by rfl

theorem covered : (specification 8 10 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 8 10) unsat

#print axioms covered

end Green28R06.Pair08x10

