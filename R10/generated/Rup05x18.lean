import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

open Green28R06

namespace Green28R10.Rup05x18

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
  [[-46,45],
   [-48,47],
   [-50,49],
   [14],
   [50],
   [-51,1],
   [-51,-2],
   [51,-1,2],
   [-52,3],
   [-52,-4],
   [52,-3,4],
   [-53,5],
   [-53,-6],
   [53,-5,6],
   [-54,7],
   [-54,-8],
   [54,-7,8],
   [-55,9],
   [-55,-10],
   [55,-9,10],
   [-56,11],
   [-56,-12],
   [56,-11,12],
   [51,52,53,54,55,56]]

private def chunk2 : List (List Int) :=
  [[-57,1],
   [-57,13],
   [57,-1,-13],
   [-57,2],
   [-57,14],
   [-58,1],
   [-58,15],
   [58,-1,-15],
   [-59,3],
   [-59,13],
   [59,-3,-13],
   [-58,2,59],
   [-58,16,59],
   [-2,-16,-59],
   [-59,4,58],
   [-59,14,58],
   [-4,-14,-58],
   [-60,1],
   [-60,17],
   [60,-1,-17],
   [-61,3],
   [-61,15],
   [61,-3,-15],
   [-62,5]]

private def chunk3 : List (List Int) :=
  [[-62,13],
   [62,-5,-13],
   [-60,2,61,62],
   [-60,18,61,62],
   [-2,-18,-61],
   [-2,-18,-62],
   [-61,4,60,62],
   [-61,16,60,62],
   [-4,-16,-60],
   [-4,-16,-62],
   [-62,6,60,61],
   [-62,14,60,61],
   [-6,-14,-60],
   [-6,-14,-61],
   [-63,1],
   [-63,19],
   [63,-1,-19],
   [-64,3],
   [-64,17],
   [64,-3,-17],
   [-65,5],
   [-65,15],
   [65,-5,-15],
   [-66,7]]

private def chunk4 : List (List Int) :=
  [[-66,13],
   [66,-7,-13],
   [-63,2,64,65,66],
   [-63,20,64,65,66],
   [-2,-20,-64],
   [-2,-20,-65],
   [-2,-20,-66],
   [-64,4,63,65,66],
   [-64,18,63,65,66],
   [-4,-18,-63],
   [-4,-18,-65],
   [-4,-18,-66],
   [-65,6,63,64,66],
   [-65,16,63,64,66],
   [-6,-16,-63],
   [-6,-16,-64],
   [-6,-16,-66],
   [-66,8,63,64,65],
   [-66,14,63,64,65],
   [-8,-14,-63],
   [-8,-14,-64],
   [-8,-14,-65],
   [-67,1],
   [-67,21]]

private def chunk5 : List (List Int) :=
  [[67,-1,-21],
   [-68,3],
   [-68,19],
   [68,-3,-19],
   [-69,5],
   [-69,17],
   [69,-5,-17],
   [-70,7],
   [-70,15],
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
   [-4,-20,-70]]

private def chunk6 : List (List Int) :=
  [[-4,-20,-71],
   [-69,6,67,68,70,71],
   [-69,18,67,68,70,71],
   [-6,-18,-67],
   [-6,-18,-68],
   [-6,-18,-70],
   [-6,-18,-71],
   [-70,8,67,68,69,71],
   [-70,16,67,68,69,71],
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
   [-73,21]]

private def chunk7 : List (List Int) :=
  [[73,-3,-21],
   [-74,5],
   [-74,19],
   [74,-5,-19],
   [-75,7],
   [-75,17],
   [75,-7,-17],
   [-76,9],
   [-76,15],
   [76,-9,-15],
   [-77,11],
   [-77,13],
   [77,-11,-13],
   [-72,2,73,74,75,76,77],
   [-72,24,73,74,75,76,77],
   [-2,-24,-73],
   [-2,-24,-74],
   [-2,-24,-75],
   [-2,-24,-76],
   [-2,-24,-77],
   [-73,4,72,74,75,76,77],
   [-73,22,72,74,75,76,77],
   [-4,-22,-72],
   [-4,-22,-74]]

private def chunk8 : List (List Int) :=
  [[-4,-22,-75],
   [-4,-22,-76],
   [-4,-22,-77],
   [-74,6,72,73,75,76,77],
   [-74,20,72,73,75,76,77],
   [-6,-20,-72],
   [-6,-20,-73],
   [-6,-20,-75],
   [-6,-20,-76],
   [-6,-20,-77],
   [-75,8,72,73,74,76,77],
   [-75,18,72,73,74,76,77],
   [-8,-18,-72],
   [-8,-18,-73],
   [-8,-18,-74],
   [-8,-18,-76],
   [-8,-18,-77],
   [-76,10,72,73,74,75,77],
   [-76,16,72,73,74,75,77],
   [-10,-16,-72],
   [-10,-16,-73],
   [-10,-16,-74],
   [-10,-16,-75],
   [-10,-16,-77]]

private def chunk9 : List (List Int) :=
  [[-77,12,72,73,74,75,76],
   [-77,14,72,73,74,75,76],
   [-12,-14,-72],
   [-12,-14,-73],
   [-12,-14,-74],
   [-12,-14,-75],
   [-12,-14,-76],
   [-78,1],
   [-78,25],
   [78,-1,-25],
   [-79,3],
   [-79,23],
   [79,-3,-23],
   [-80,5],
   [-80,21],
   [80,-5,-21],
   [-81,7],
   [-81,19],
   [81,-7,-19],
   [-82,9],
   [-82,17],
   [82,-9,-17],
   [-83,11],
   [-83,15]]

private def chunk10 : List (List Int) :=
  [[83,-11,-15],
   [-78,2,79,80,81,82,83],
   [-78,26,79,80,81,82,83],
   [-2,-26,-79],
   [-2,-26,-80],
   [-2,-26,-81],
   [-2,-26,-82],
   [-2,-26,-83],
   [-79,4,78,80,81,82,83],
   [-79,24,78,80,81,82,83],
   [-4,-24,-78],
   [-4,-24,-80],
   [-4,-24,-81],
   [-4,-24,-82],
   [-4,-24,-83],
   [-80,6,78,79,81,82,83],
   [-80,22,78,79,81,82,83],
   [-6,-22,-78],
   [-6,-22,-79],
   [-6,-22,-81],
   [-6,-22,-82],
   [-6,-22,-83],
   [-81,8,78,79,80,82,83],
   [-81,20,78,79,80,82,83]]

private def chunk11 : List (List Int) :=
  [[-8,-20,-78],
   [-8,-20,-79],
   [-8,-20,-80],
   [-8,-20,-82],
   [-8,-20,-83],
   [-82,10,78,79,80,81,83],
   [-82,18,78,79,80,81,83],
   [-10,-18,-78],
   [-10,-18,-79],
   [-10,-18,-80],
   [-10,-18,-81],
   [-10,-18,-83],
   [-83,12,78,79,80,81,82],
   [-83,16,78,79,80,81,82],
   [-12,-16,-78],
   [-12,-16,-79],
   [-12,-16,-80],
   [-12,-16,-81],
   [-12,-16,-82],
   [-84,1],
   [-84,27],
   [84,-1,-27],
   [-85,3],
   [-85,25]]

private def chunk12 : List (List Int) :=
  [[85,-3,-25],
   [-86,5],
   [-86,23],
   [86,-5,-23],
   [-87,7],
   [-87,21],
   [87,-7,-21],
   [-88,9],
   [-88,19],
   [88,-9,-19],
   [-89,11],
   [-89,17],
   [89,-11,-17],
   [-84,2,85,86,87,88,89],
   [-84,28,85,86,87,88,89],
   [-2,-28,-85],
   [-2,-28,-86],
   [-2,-28,-87],
   [-2,-28,-88],
   [-2,-28,-89],
   [-85,4,84,86,87,88,89],
   [-85,26,84,86,87,88,89],
   [-4,-26,-84],
   [-4,-26,-86]]

private def chunk13 : List (List Int) :=
  [[-4,-26,-87],
   [-4,-26,-88],
   [-4,-26,-89],
   [-86,6,84,85,87,88,89],
   [-86,24,84,85,87,88,89],
   [-6,-24,-84],
   [-6,-24,-85],
   [-6,-24,-87],
   [-6,-24,-88],
   [-6,-24,-89],
   [-87,8,84,85,86,88,89],
   [-87,22,84,85,86,88,89],
   [-8,-22,-84],
   [-8,-22,-85],
   [-8,-22,-86],
   [-8,-22,-88],
   [-8,-22,-89],
   [-88,10,84,85,86,87,89],
   [-88,20,84,85,86,87,89],
   [-10,-20,-84],
   [-10,-20,-85],
   [-10,-20,-86],
   [-10,-20,-87],
   [-10,-20,-89]]

private def chunk14 : List (List Int) :=
  [[-89,12,84,85,86,87,88],
   [-89,18,84,85,86,87,88],
   [-12,-18,-84],
   [-12,-18,-85],
   [-12,-18,-86],
   [-12,-18,-87],
   [-12,-18,-88],
   [-90,1],
   [-90,29],
   [90,-1,-29],
   [-91,3],
   [-91,27],
   [91,-3,-27],
   [-92,5],
   [-92,25],
   [92,-5,-25],
   [-93,7],
   [-93,23],
   [93,-7,-23],
   [-94,9],
   [-94,21],
   [94,-9,-21],
   [-95,11],
   [-95,19]]

private def chunk15 : List (List Int) :=
  [[95,-11,-19],
   [-90,2,91,92,93,94,95],
   [-90,30,91,92,93,94,95],
   [-2,-30,-91],
   [-2,-30,-92],
   [-2,-30,-93],
   [-2,-30,-94],
   [-2,-30,-95],
   [-91,4,90,92,93,94,95],
   [-91,28,90,92,93,94,95],
   [-4,-28,-90],
   [-4,-28,-92],
   [-4,-28,-93],
   [-4,-28,-94],
   [-4,-28,-95],
   [-92,6,90,91,93,94,95],
   [-92,26,90,91,93,94,95],
   [-6,-26,-90],
   [-6,-26,-91],
   [-6,-26,-93],
   [-6,-26,-94],
   [-6,-26,-95],
   [-93,8,90,91,92,94,95],
   [-93,24,90,91,92,94,95]]

private def chunk16 : List (List Int) :=
  [[-8,-24,-90],
   [-8,-24,-91],
   [-8,-24,-92],
   [-8,-24,-94],
   [-8,-24,-95],
   [-94,10,90,91,92,93,95],
   [-94,22,90,91,92,93,95],
   [-10,-22,-90],
   [-10,-22,-91],
   [-10,-22,-92],
   [-10,-22,-93],
   [-10,-22,-95],
   [-95,12,90,91,92,93,94],
   [-95,20,90,91,92,93,94],
   [-12,-20,-90],
   [-12,-20,-91],
   [-12,-20,-92],
   [-12,-20,-93],
   [-12,-20,-94],
   [-96,1],
   [-96,31],
   [96,-1,-31],
   [-97,3],
   [-97,29]]

private def chunk17 : List (List Int) :=
  [[97,-3,-29],
   [-98,5],
   [-98,27],
   [98,-5,-27],
   [-99,7],
   [-99,25],
   [99,-7,-25],
   [-100,9],
   [-100,23],
   [100,-9,-23],
   [-101,11],
   [-101,21],
   [101,-11,-21],
   [-96,2,97,98,99,100,101],
   [-96,32,97,98,99,100,101],
   [-2,-32,-97],
   [-2,-32,-98],
   [-2,-32,-99],
   [-2,-32,-100],
   [-2,-32,-101],
   [-97,4,96,98,99,100,101],
   [-97,30,96,98,99,100,101],
   [-4,-30,-96],
   [-4,-30,-98]]

private def chunk18 : List (List Int) :=
  [[-4,-30,-99],
   [-4,-30,-100],
   [-4,-30,-101],
   [-98,6,96,97,99,100,101],
   [-98,28,96,97,99,100,101],
   [-6,-28,-96],
   [-6,-28,-97],
   [-6,-28,-99],
   [-6,-28,-100],
   [-6,-28,-101],
   [-99,8,96,97,98,100,101],
   [-99,26,96,97,98,100,101],
   [-8,-26,-96],
   [-8,-26,-97],
   [-8,-26,-98],
   [-8,-26,-100],
   [-8,-26,-101],
   [-100,10,96,97,98,99,101],
   [-100,24,96,97,98,99,101],
   [-10,-24,-96],
   [-10,-24,-97],
   [-10,-24,-98],
   [-10,-24,-99],
   [-10,-24,-101]]

private def chunk19 : List (List Int) :=
  [[-101,12,96,97,98,99,100],
   [-101,22,96,97,98,99,100],
   [-12,-22,-96],
   [-12,-22,-97],
   [-12,-22,-98],
   [-12,-22,-99],
   [-12,-22,-100],
   [-102,1],
   [-102,33],
   [102,-1,-33],
   [-103,3],
   [-103,31],
   [103,-3,-31],
   [-104,5],
   [-104,29],
   [104,-5,-29],
   [-105,7],
   [-105,27],
   [105,-7,-27],
   [-106,9],
   [-106,25],
   [106,-9,-25],
   [-107,11],
   [-107,23]]

private def chunk20 : List (List Int) :=
  [[107,-11,-23],
   [-102,2,103,104,105,106,107],
   [-102,34,103,104,105,106,107],
   [-2,-34,-103],
   [-2,-34,-104],
   [-2,-34,-105],
   [-2,-34,-106],
   [-2,-34,-107],
   [-103,4,102,104,105,106,107],
   [-103,32,102,104,105,106,107],
   [-4,-32,-102],
   [-4,-32,-104],
   [-4,-32,-105],
   [-4,-32,-106],
   [-4,-32,-107],
   [-104,6,102,103,105,106,107],
   [-104,30,102,103,105,106,107],
   [-6,-30,-102],
   [-6,-30,-103],
   [-6,-30,-105],
   [-6,-30,-106],
   [-6,-30,-107],
   [-105,8,102,103,104,106,107],
   [-105,28,102,103,104,106,107]]

private def chunk21 : List (List Int) :=
  [[-8,-28,-102],
   [-8,-28,-103],
   [-8,-28,-104],
   [-8,-28,-106],
   [-8,-28,-107],
   [-106,10,102,103,104,105,107],
   [-106,26,102,103,104,105,107],
   [-10,-26,-102],
   [-10,-26,-103],
   [-10,-26,-104],
   [-10,-26,-105],
   [-10,-26,-107],
   [-107,12,102,103,104,105,106],
   [-107,24,102,103,104,105,106],
   [-12,-24,-102],
   [-12,-24,-103],
   [-12,-24,-104],
   [-12,-24,-105],
   [-12,-24,-106],
   [-108,1],
   [-108,35],
   [108,-1,-35],
   [-109,3],
   [-109,33]]

private def chunk22 : List (List Int) :=
  [[109,-3,-33],
   [-110,5],
   [-110,31],
   [110,-5,-31],
   [-111,7],
   [-111,29],
   [111,-7,-29],
   [-112,9],
   [-112,27],
   [112,-9,-27],
   [-113,11],
   [-113,25],
   [113,-11,-25],
   [-108,2,109,110,111,112,113],
   [-108,36,109,110,111,112,113],
   [-2,-36,-109],
   [-2,-36,-110],
   [-2,-36,-111],
   [-2,-36,-112],
   [-2,-36,-113],
   [-109,4,108,110,111,112,113],
   [-109,34,108,110,111,112,113],
   [-4,-34,-108],
   [-4,-34,-110]]

private def chunk23 : List (List Int) :=
  [[-4,-34,-111],
   [-4,-34,-112],
   [-4,-34,-113],
   [-110,6,108,109,111,112,113],
   [-110,32,108,109,111,112,113],
   [-6,-32,-108],
   [-6,-32,-109],
   [-6,-32,-111],
   [-6,-32,-112],
   [-6,-32,-113],
   [-111,8,108,109,110,112,113],
   [-111,30,108,109,110,112,113],
   [-8,-30,-108],
   [-8,-30,-109],
   [-8,-30,-110],
   [-8,-30,-112],
   [-8,-30,-113],
   [-112,10,108,109,110,111,113],
   [-112,28,108,109,110,111,113],
   [-10,-28,-108],
   [-10,-28,-109],
   [-10,-28,-110],
   [-10,-28,-111],
   [-10,-28,-113]]

private def chunk24 : List (List Int) :=
  [[-113,12,108,109,110,111,112],
   [-113,26,108,109,110,111,112],
   [-12,-26,-108],
   [-12,-26,-109],
   [-12,-26,-110],
   [-12,-26,-111],
   [-12,-26,-112],
   [-114,1],
   [-114,37],
   [114,-1,-37],
   [-115,3],
   [-115,35],
   [115,-3,-35],
   [-116,5],
   [-116,33],
   [116,-5,-33],
   [-117,7],
   [-117,31],
   [117,-7,-31],
   [-118,9],
   [-118,29],
   [118,-9,-29],
   [-119,11],
   [-119,27]]

private def chunk25 : List (List Int) :=
  [[119,-11,-27],
   [-114,2,115,116,117,118,119],
   [-114,38,115,116,117,118,119],
   [-2,-38,-115],
   [-2,-38,-116],
   [-2,-38,-117],
   [-2,-38,-118],
   [-2,-38,-119],
   [-115,4,114,116,117,118,119],
   [-115,36,114,116,117,118,119],
   [-4,-36,-114],
   [-4,-36,-116],
   [-4,-36,-117],
   [-4,-36,-118],
   [-4,-36,-119],
   [-116,6,114,115,117,118,119],
   [-116,34,114,115,117,118,119],
   [-6,-34,-114],
   [-6,-34,-115],
   [-6,-34,-117],
   [-6,-34,-118],
   [-6,-34,-119],
   [-117,8,114,115,116,118,119],
   [-117,32,114,115,116,118,119]]

private def chunk26 : List (List Int) :=
  [[-8,-32,-114],
   [-8,-32,-115],
   [-8,-32,-116],
   [-8,-32,-118],
   [-8,-32,-119],
   [-118,10,114,115,116,117,119],
   [-118,30,114,115,116,117,119],
   [-10,-30,-114],
   [-10,-30,-115],
   [-10,-30,-116],
   [-10,-30,-117],
   [-10,-30,-119],
   [-119,12,114,115,116,117,118],
   [-119,28,114,115,116,117,118],
   [-12,-28,-114],
   [-12,-28,-115],
   [-12,-28,-116],
   [-12,-28,-117],
   [-12,-28,-118],
   [-120,1],
   [-120,39],
   [120,-1,-39],
   [-121,3],
   [-121,37]]

private def chunk27 : List (List Int) :=
  [[121,-3,-37],
   [-122,5],
   [-122,35],
   [122,-5,-35],
   [-123,7],
   [-123,33],
   [123,-7,-33],
   [-124,9],
   [-124,31],
   [124,-9,-31],
   [-125,11],
   [-125,29],
   [125,-11,-29],
   [-120,2,121,122,123,124,125],
   [-120,40,121,122,123,124,125],
   [-2,-40,-121],
   [-2,-40,-122],
   [-2,-40,-123],
   [-2,-40,-124],
   [-2,-40,-125],
   [-121,4,120,122,123,124,125],
   [-121,38,120,122,123,124,125],
   [-4,-38,-120],
   [-4,-38,-122]]

private def chunk28 : List (List Int) :=
  [[-4,-38,-123],
   [-4,-38,-124],
   [-4,-38,-125],
   [-122,6,120,121,123,124,125],
   [-122,36,120,121,123,124,125],
   [-6,-36,-120],
   [-6,-36,-121],
   [-6,-36,-123],
   [-6,-36,-124],
   [-6,-36,-125],
   [-123,8,120,121,122,124,125],
   [-123,34,120,121,122,124,125],
   [-8,-34,-120],
   [-8,-34,-121],
   [-8,-34,-122],
   [-8,-34,-124],
   [-8,-34,-125],
   [-124,10,120,121,122,123,125],
   [-124,32,120,121,122,123,125],
   [-10,-32,-120],
   [-10,-32,-121],
   [-10,-32,-122],
   [-10,-32,-123],
   [-10,-32,-125]]

private def chunk29 : List (List Int) :=
  [[-125,12,120,121,122,123,124],
   [-125,30,120,121,122,123,124],
   [-12,-30,-120],
   [-12,-30,-121],
   [-12,-30,-122],
   [-12,-30,-123],
   [-12,-30,-124],
   [-126,1],
   [-126,41],
   [126,-1,-41],
   [-127,3],
   [-127,39],
   [127,-3,-39],
   [-128,5],
   [-128,37],
   [128,-5,-37],
   [-129,7],
   [-129,35],
   [129,-7,-35],
   [-130,9],
   [-130,33],
   [130,-9,-33],
   [-131,11],
   [-131,31]]

private def chunk30 : List (List Int) :=
  [[131,-11,-31],
   [-126,2,127,128,129,130,131],
   [-126,42,127,128,129,130,131],
   [-2,-42,-127],
   [-2,-42,-128],
   [-2,-42,-129],
   [-2,-42,-130],
   [-2,-42,-131],
   [-127,4,126,128,129,130,131],
   [-127,40,126,128,129,130,131],
   [-4,-40,-126],
   [-4,-40,-128],
   [-4,-40,-129],
   [-4,-40,-130],
   [-4,-40,-131],
   [-128,6,126,127,129,130,131],
   [-128,38,126,127,129,130,131],
   [-6,-38,-126],
   [-6,-38,-127],
   [-6,-38,-129],
   [-6,-38,-130],
   [-6,-38,-131],
   [-129,8,126,127,128,130,131],
   [-129,36,126,127,128,130,131]]

private def chunk31 : List (List Int) :=
  [[-8,-36,-126],
   [-8,-36,-127],
   [-8,-36,-128],
   [-8,-36,-130],
   [-8,-36,-131],
   [-130,10,126,127,128,129,131],
   [-130,34,126,127,128,129,131],
   [-10,-34,-126],
   [-10,-34,-127],
   [-10,-34,-128],
   [-10,-34,-129],
   [-10,-34,-131],
   [-131,12,126,127,128,129,130],
   [-131,32,126,127,128,129,130],
   [-12,-32,-126],
   [-12,-32,-127],
   [-12,-32,-128],
   [-12,-32,-129],
   [-12,-32,-130],
   [-132,1],
   [-132,43],
   [132,-1,-43],
   [-133,3],
   [-133,41]]

private def chunk32 : List (List Int) :=
  [[133,-3,-41],
   [-134,5],
   [-134,39],
   [134,-5,-39],
   [-135,7],
   [-135,37],
   [135,-7,-37],
   [-136,9],
   [-136,35],
   [136,-9,-35],
   [-137,11],
   [-137,33],
   [137,-11,-33],
   [-132,2,133,134,135,136,137],
   [-132,44,133,134,135,136,137],
   [-2,-44,-133],
   [-2,-44,-134],
   [-2,-44,-135],
   [-2,-44,-136],
   [-2,-44,-137],
   [-133,4,132,134,135,136,137],
   [-133,42,132,134,135,136,137],
   [-4,-42,-132],
   [-4,-42,-134]]

private def chunk33 : List (List Int) :=
  [[-4,-42,-135],
   [-4,-42,-136],
   [-4,-42,-137],
   [-134,6,132,133,135,136,137],
   [-134,40,132,133,135,136,137],
   [-6,-40,-132],
   [-6,-40,-133],
   [-6,-40,-135],
   [-6,-40,-136],
   [-6,-40,-137],
   [-135,8,132,133,134,136,137],
   [-135,38,132,133,134,136,137],
   [-8,-38,-132],
   [-8,-38,-133],
   [-8,-38,-134],
   [-8,-38,-136],
   [-8,-38,-137],
   [-136,10,132,133,134,135,137],
   [-136,36,132,133,134,135,137],
   [-10,-36,-132],
   [-10,-36,-133],
   [-10,-36,-134],
   [-10,-36,-135],
   [-10,-36,-137]]

private def chunk34 : List (List Int) :=
  [[-137,12,132,133,134,135,136],
   [-137,34,132,133,134,135,136],
   [-12,-34,-132],
   [-12,-34,-133],
   [-12,-34,-134],
   [-12,-34,-135],
   [-12,-34,-136],
   [-138,1],
   [-138,45],
   [138,-1,-45],
   [-139,3],
   [-139,43],
   [139,-3,-43],
   [-140,5],
   [-140,41],
   [140,-5,-41],
   [-141,7],
   [-141,39],
   [141,-7,-39],
   [-142,9],
   [-142,37],
   [142,-9,-37],
   [-143,11],
   [-143,35]]

private def chunk35 : List (List Int) :=
  [[143,-11,-35],
   [-138,2,139,140,141,142,143],
   [-138,46,139,140,141,142,143],
   [-2,-46,-139],
   [-2,-46,-140],
   [-2,-46,-141],
   [-2,-46,-142],
   [-2,-46,-143],
   [-139,4,138,140,141,142,143],
   [-139,44,138,140,141,142,143],
   [-4,-44,-138],
   [-4,-44,-140],
   [-4,-44,-141],
   [-4,-44,-142],
   [-4,-44,-143],
   [-140,6,138,139,141,142,143],
   [-140,42,138,139,141,142,143],
   [-6,-42,-138],
   [-6,-42,-139],
   [-6,-42,-141],
   [-6,-42,-142],
   [-6,-42,-143],
   [-141,8,138,139,140,142,143],
   [-141,40,138,139,140,142,143]]

private def chunk36 : List (List Int) :=
  [[-8,-40,-138],
   [-8,-40,-139],
   [-8,-40,-140],
   [-8,-40,-142],
   [-8,-40,-143],
   [-142,10,138,139,140,141,143],
   [-142,38,138,139,140,141,143],
   [-10,-38,-138],
   [-10,-38,-139],
   [-10,-38,-140],
   [-10,-38,-141],
   [-10,-38,-143],
   [-143,12,138,139,140,141,142],
   [-143,36,138,139,140,141,142],
   [-12,-36,-138],
   [-12,-36,-139],
   [-12,-36,-140],
   [-12,-36,-141],
   [-12,-36,-142],
   [-144,1],
   [-144,47],
   [144,-1,-47],
   [-145,3],
   [-145,45]]

private def chunk37 : List (List Int) :=
  [[145,-3,-45],
   [-146,5],
   [-146,43],
   [146,-5,-43],
   [-147,7],
   [-147,41],
   [147,-7,-41],
   [-148,9],
   [-148,39],
   [148,-9,-39],
   [-149,11],
   [-149,37],
   [149,-11,-37],
   [-144,2,145,146,147,148,149],
   [-144,48,145,146,147,148,149],
   [-2,-48,-145],
   [-2,-48,-146],
   [-2,-48,-147],
   [-2,-48,-148],
   [-2,-48,-149],
   [-145,4,144,146,147,148,149],
   [-145,46,144,146,147,148,149],
   [-4,-46,-144],
   [-4,-46,-146]]

private def chunk38 : List (List Int) :=
  [[-4,-46,-147],
   [-4,-46,-148],
   [-4,-46,-149],
   [-146,6,144,145,147,148,149],
   [-146,44,144,145,147,148,149],
   [-6,-44,-144],
   [-6,-44,-145],
   [-6,-44,-147],
   [-6,-44,-148],
   [-6,-44,-149],
   [-147,8,144,145,146,148,149],
   [-147,42,144,145,146,148,149],
   [-8,-42,-144],
   [-8,-42,-145],
   [-8,-42,-146],
   [-8,-42,-148],
   [-8,-42,-149],
   [-148,10,144,145,146,147,149],
   [-148,40,144,145,146,147,149],
   [-10,-40,-144],
   [-10,-40,-145],
   [-10,-40,-146],
   [-10,-40,-147],
   [-10,-40,-149]]

private def chunk39 : List (List Int) :=
  [[-149,12,144,145,146,147,148],
   [-149,38,144,145,146,147,148],
   [-12,-38,-144],
   [-12,-38,-145],
   [-12,-38,-146],
   [-12,-38,-147],
   [-12,-38,-148],
   [-150,1],
   [-150,49],
   [150,-1,-49],
   [-151,3],
   [-151,47],
   [151,-3,-47],
   [-152,5],
   [-152,45],
   [152,-5,-45],
   [-153,7],
   [-153,43],
   [153,-7,-43],
   [-154,9],
   [-154,41],
   [154,-9,-41],
   [-155,11],
   [-155,39]]

private def chunk40 : List (List Int) :=
  [[155,-11,-39],
   [-150,2,151,152,153,154,155],
   [-150,50,151,152,153,154,155],
   [-2,-50,-151],
   [-2,-50,-152],
   [-2,-50,-153],
   [-2,-50,-154],
   [-2,-50,-155],
   [-151,4,150,152,153,154,155],
   [-151,48,150,152,153,154,155],
   [-4,-48,-150],
   [-4,-48,-152],
   [-4,-48,-153],
   [-4,-48,-154],
   [-4,-48,-155],
   [-152,6,150,151,153,154,155],
   [-152,46,150,151,153,154,155],
   [-6,-46,-150],
   [-6,-46,-151],
   [-6,-46,-153],
   [-6,-46,-154],
   [-6,-46,-155],
   [-153,8,150,151,152,154,155],
   [-153,44,150,151,152,154,155]]

private def chunk41 : List (List Int) :=
  [[-8,-44,-150],
   [-8,-44,-151],
   [-8,-44,-152],
   [-8,-44,-154],
   [-8,-44,-155],
   [-154,10,150,151,152,153,155],
   [-154,42,150,151,152,153,155],
   [-10,-42,-150],
   [-10,-42,-151],
   [-10,-42,-152],
   [-10,-42,-153],
   [-10,-42,-155],
   [-155,12,150,151,152,153,154],
   [-155,40,150,151,152,153,154],
   [-12,-40,-150],
   [-12,-40,-151],
   [-12,-40,-152],
   [-12,-40,-153],
   [-12,-40,-154],
   [-156,3],
   [-156,49],
   [156,-3,-49],
   [-157,5],
   [-157,47]]

private def chunk42 : List (List Int) :=
  [[157,-5,-47],
   [-158,7],
   [-158,45],
   [158,-7,-45],
   [-159,9],
   [-159,43],
   [159,-9,-43],
   [-160,11],
   [-160,41],
   [160,-11,-41],
   [-156,4,157,158,159,160],
   [-156,50,157,158,159,160],
   [-4,-50,-157],
   [-4,-50,-158],
   [-4,-50,-159],
   [-4,-50,-160],
   [-157,6,156,158,159,160],
   [-157,48,156,158,159,160],
   [-6,-48,-156],
   [-6,-48,-158],
   [-6,-48,-159],
   [-6,-48,-160],
   [-158,8,156,157,159,160],
   [-158,46,156,157,159,160]]

private def chunk43 : List (List Int) :=
  [[-8,-46,-156],
   [-8,-46,-157],
   [-8,-46,-159],
   [-8,-46,-160],
   [-159,10,156,157,158,160],
   [-159,44,156,157,158,160],
   [-10,-44,-156],
   [-10,-44,-157],
   [-10,-44,-158],
   [-10,-44,-160],
   [-160,12,156,157,158,159],
   [-160,42,156,157,158,159],
   [-12,-42,-156],
   [-12,-42,-157],
   [-12,-42,-158],
   [-12,-42,-159],
   [-161,5],
   [-161,49],
   [161,-5,-49],
   [-162,7],
   [-162,47],
   [162,-7,-47],
   [-163,9],
   [-163,45]]

private def chunk44 : List (List Int) :=
  [[163,-9,-45],
   [-164,11],
   [-164,43],
   [164,-11,-43],
   [-161,6,162,163,164],
   [-161,50,162,163,164],
   [-6,-50,-162],
   [-6,-50,-163],
   [-6,-50,-164],
   [-162,8,161,163,164],
   [-162,48,161,163,164],
   [-8,-48,-161],
   [-8,-48,-163],
   [-8,-48,-164],
   [-163,10,161,162,164],
   [-163,46,161,162,164],
   [-10,-46,-161],
   [-10,-46,-162],
   [-10,-46,-164],
   [-164,12,161,162,163],
   [-164,44,161,162,163],
   [-12,-44,-161],
   [-12,-44,-162],
   [-12,-44,-163]]

private def chunk45 : List (List Int) :=
  [[-165,7],
   [-165,49],
   [165,-7,-49],
   [-166,9],
   [-166,47],
   [166,-9,-47],
   [-167,11],
   [-167,45],
   [167,-11,-45],
   [-165,8,166,167],
   [-165,50,166,167],
   [-8,-50,-166],
   [-8,-50,-167],
   [-166,10,165,167],
   [-166,48,165,167],
   [-10,-48,-165],
   [-10,-48,-167],
   [-167,12,165,166],
   [-167,46,165,166],
   [-12,-46,-165],
   [-12,-46,-166],
   [-168,9],
   [-168,49],
   [168,-9,-49]]

private def chunk46 : List (List Int) :=
  [[-169,11],
   [-169,47],
   [169,-11,-47],
   [-168,10,169],
   [-168,50,169],
   [-10,-50,-169],
   [-169,12,168],
   [-169,48,168],
   [-12,-48,-168],
   [-170,11],
   [-170,49],
   [170,-11,-49],
   [-170,12],
   [-170,50]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28,chunk29,chunk30,chunk31,chunk32,chunk33,chunk34,chunk35,chunk36,chunk37,chunk38,chunk39,chunk40,chunk41,chunk42,chunk43,chunk44,chunk45,chunk46]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,21] := hm 0 12 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,39] := hm 0 21 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,47] := hm 1 1 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,49] := hm 1 2 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 1 3 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50] := hm 1 4 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,-2] := hm 1 6 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,3] := hm 1 8 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,-4] := hm 1 9 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-3,4] := hm 1 10 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,5] := hm 1 11 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,-6] := hm 1 12 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,7] := hm 1 14 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,-8] := hm 1 15 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,9] := hm 1 17 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,-10] := hm 1 18 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-9,10] := hm 1 19 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,-12] := hm 1 21 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,52,53,54,55,56] := hm 1 23 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-1,-13] := hm 2 2 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,15] := hm 2 6 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-1,-15] := hm 2 7 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,3] := hm 2 8 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-3,-13] := hm 2 10 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,16,59] := hm 2 12 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-59] := hm 2 13 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,4,58] := hm 2 14 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-58] := hm 2 16 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,17] := hm 2 18 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-1,-17] := hm 2 19 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,3] := hm 2 20 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,15] := hm 2 21 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-3,-15] := hm 2 22 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,5] := hm 2 23 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-5,-13] := hm 3 1 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-61] := hm 3 4 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-62] := hm 3 5 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,4,60,62] := hm 3 6 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,6,60,61] := hm 3 10 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-60] := hm 3 12 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-61] := hm 3 13 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,19] := hm 3 15 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-1,-19] := hm 3 16 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,3] := hm 3 17 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,17] := hm 3 18 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-3,-17] := hm 3 19 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,5] := hm 3 20 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,15] := hm 3 21 _ rfl

private theorem h95 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-5,-15] := hm 3 22 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,7] := hm 3 23 _ rfl

private theorem h98 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-7,-13] := hm 4 1 _ rfl

private theorem h101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-64] := hm 4 4 _ rfl

private theorem h102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-65] := hm 4 5 _ rfl

private theorem h103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-66] := hm 4 6 _ rfl

private theorem h104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,4,63,65,66] := hm 4 7 _ rfl

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,18,63,65,66] := hm 4 8 _ rfl

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,6,63,64,66] := hm 4 12 _ rfl

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,16,63,64,66] := hm 4 13 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,8,63,64,65] := hm 4 17 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-63] := hm 4 19 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-64] := hm 4 20 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-65] := hm 4 21 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,21] := hm 4 23 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-1,-21] := hm 5 0 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,3] := hm 5 1 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,19] := hm 5 2 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-3,-19] := hm 5 3 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,5] := hm 5 4 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,17] := hm 5 5 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-5,-17] := hm 5 6 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,7] := hm 5 7 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,15] := hm 5 8 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,9] := hm 5 10 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-9,-13] := hm 5 12 _ rfl

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,22,68,69,70,71] := hm 5 14 _ rfl

private theorem h136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-68] := hm 5 15 _ rfl

private theorem h137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-69] := hm 5 16 _ rfl

private theorem h138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-70] := hm 5 17 _ rfl

private theorem h139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-71] := hm 5 18 _ rfl

private theorem h140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,4,67,69,70,71] := hm 5 19 _ rfl

private theorem h146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,6,67,68,70,71] := hm 6 1 _ rfl

private theorem h147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,18,67,68,70,71] := hm 6 2 _ rfl

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-67] := hm 6 15 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-68] := hm 6 16 _ rfl

private theorem h162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-69] := hm 6 17 _ rfl

private theorem h163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-70] := hm 6 18 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-1,-23] := hm 6 21 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-3,-21] := hm 7 0 _ rfl

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-5,-19] := hm 7 3 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-7,-17] := hm 7 6 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-9,-15] := hm 7 9 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-11,-13] := hm 7 12 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-73] := hm 7 15 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-74] := hm 7 16 _ rfl

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-75] := hm 7 17 _ rfl

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-76] := hm 7 18 _ rfl

private theorem h188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-77] := hm 7 19 _ rfl

private theorem h195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22,-77] := hm 8 2 _ rfl

private theorem h202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20,-77] := hm 8 9 _ rfl

private theorem h209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-77] := hm 8 16 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-77] := hm 8 23 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-72] := hm 9 2 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-73] := hm 9 3 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-74] := hm 9 4 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-75] := hm 9 5 _ rfl

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-76] := hm 9 6 _ rfl

private theorem h225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,25] := hm 9 8 _ rfl

private theorem h226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-1,-25] := hm 9 9 _ rfl

private theorem h228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,23] := hm 9 11 _ rfl

private theorem h230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,5] := hm 9 13 _ rfl

private theorem h232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-5,-21] := hm 9 15 _ rfl

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,7] := hm 9 16 _ rfl

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-7,-19] := hm 9 18 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,9] := hm 9 19 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,17] := hm 9 20 _ rfl

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,15] := hm 9 23 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-11,-15] := hm 10 0 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,26,79,80,81,82,83] := hm 10 2 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-80] := hm 10 4 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-81] := hm 10 5 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-82] := hm 10 6 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-83] := hm 10 7 _ rfl

private theorem h256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,6,78,79,81,82,83] := hm 10 15 _ rfl

private theorem h257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,22,78,79,81,82,83] := hm 10 16 _ rfl

private theorem h263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,8,78,79,80,82,83] := hm 10 22 _ rfl

private theorem h264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,20,78,79,80,82,83] := hm 10 23 _ rfl

private theorem h270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,10,78,79,80,81,83] := hm 11 5 _ rfl

private theorem h271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,18,78,79,80,81,83] := hm 11 6 _ rfl

private theorem h278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,16,78,79,80,81,82] := hm 11 13 _ rfl

private theorem h279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-78] := hm 11 14 _ rfl

private theorem h281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-80] := hm 11 16 _ rfl

private theorem h282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-81] := hm 11 17 _ rfl

private theorem h283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-82] := hm 11 18 _ rfl

private theorem h286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-1,-27] := hm 11 21 _ rfl

private theorem h287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,3] := hm 11 22 _ rfl

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,23] := hm 12 2 _ rfl

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,7] := hm 12 4 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,21] := hm 12 5 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,9] := hm 12 7 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,17] := hm 12 11 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-11,-17] := hm 12 12 _ rfl

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,28,85,86,87,88,89] := hm 12 14 _ rfl

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-85] := hm 12 15 _ rfl

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-87] := hm 12 17 _ rfl

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-88] := hm 12 18 _ rfl

private theorem h308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-89] := hm 12 19 _ rfl

private theorem h309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,4,84,86,87,88,89] := hm 12 20 _ rfl

private theorem h310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,26,84,86,87,88,89] := hm 12 21 _ rfl

private theorem h323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,8,84,85,86,88,89] := hm 13 10 _ rfl

private theorem h324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,22,84,85,86,88,89] := hm 13 11 _ rfl

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,10,84,85,86,87,89] := hm 13 17 _ rfl

private theorem h331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,20,84,85,86,87,89] := hm 13 18 _ rfl

private theorem h338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,18,84,85,86,87,88] := hm 14 1 _ rfl

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-84] := hm 14 2 _ rfl

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-85] := hm 14 3 _ rfl

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-87] := hm 14 5 _ rfl

private theorem h343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-88] := hm 14 6 _ rfl

private theorem h345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,29] := hm 14 8 _ rfl

private theorem h346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-1,-29] := hm 14 9 _ rfl

private theorem h347 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,3] := hm 14 10 _ rfl

private theorem h350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,5] := hm 14 13 _ rfl

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-5,-25] := hm 14 15 _ rfl

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,23] := hm 14 17 _ rfl

private theorem h356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,9] := hm 14 19 _ rfl

private theorem h357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,21] := hm 14 20 _ rfl

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-11,-19] := hm 15 0 _ rfl

private theorem h363 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,30,91,92,93,94,95] := hm 15 2 _ rfl

private theorem h364 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-91] := hm 15 3 _ rfl

private theorem h365 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-92] := hm 15 4 _ rfl

private theorem h367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-94] := hm 15 6 _ rfl

private theorem h368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-95] := hm 15 7 _ rfl

private theorem h369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,4,90,92,93,94,95] := hm 15 8 _ rfl

private theorem h370 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,28,90,92,93,94,95] := hm 15 9 _ rfl

private theorem h376 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,6,90,91,93,94,95] := hm 15 15 _ rfl

private theorem h377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,26,90,91,93,94,95] := hm 15 16 _ rfl

private theorem h390 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,10,90,91,92,93,95] := hm 16 5 _ rfl

private theorem h391 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,22,90,91,92,93,95] := hm 16 6 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,20,90,91,92,93,94] := hm 16 13 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-90] := hm 16 14 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-91] := hm 16 15 _ rfl

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-92] := hm 16 16 _ rfl

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-94] := hm 16 18 _ rfl

private theorem h406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-1,-31] := hm 16 21 _ rfl

private theorem h410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,5] := hm 17 1 _ rfl

private theorem h413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,7] := hm 17 4 _ rfl

private theorem h415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-7,-25] := hm 17 6 _ rfl

private theorem h417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,23] := hm 17 8 _ rfl

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,21] := hm 17 11 _ rfl

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-11,-21] := hm 17 12 _ rfl

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,32,97,98,99,100,101] := hm 17 14 _ rfl

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-97] := hm 17 15 _ rfl

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-98] := hm 17 16 _ rfl

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-99] := hm 17 17 _ rfl

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-101] := hm 17 19 _ rfl

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,4,96,98,99,100,101] := hm 17 20 _ rfl

private theorem h430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,30,96,98,99,100,101] := hm 17 21 _ rfl

private theorem h436 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,6,96,97,99,100,101] := hm 18 3 _ rfl

private theorem h437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,28,96,97,99,100,101] := hm 18 4 _ rfl

private theorem h443 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,8,96,97,98,100,101] := hm 18 10 _ rfl

private theorem h444 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,26,96,97,98,100,101] := hm 18 11 _ rfl

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,22,96,97,98,99,100] := hm 19 1 _ rfl

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-96] := hm 19 2 _ rfl

private theorem h460 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-97] := hm 19 3 _ rfl

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-98] := hm 19 4 _ rfl

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-99] := hm 19 5 _ rfl

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-1,-33] := hm 19 9 _ rfl

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,3] := hm 19 10 _ rfl

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,5] := hm 19 13 _ rfl

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,29] := hm 19 14 _ rfl

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,7] := hm 19 16 _ rfl

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,27] := hm 19 17 _ rfl

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,9] := hm 19 19 _ rfl

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,23] := hm 19 23 _ rfl

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,34,103,104,105,106,107] := hm 20 2 _ rfl

private theorem h484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-103] := hm 20 3 _ rfl

private theorem h485 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-104] := hm 20 4 _ rfl

private theorem h486 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-105] := hm 20 5 _ rfl

private theorem h487 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-106] := hm 20 6 _ rfl

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,4,102,104,105,106,107] := hm 20 8 _ rfl

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,32,102,104,105,106,107] := hm 20 9 _ rfl

private theorem h496 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,6,102,103,105,106,107] := hm 20 15 _ rfl

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,30,102,103,105,106,107] := hm 20 16 _ rfl

private theorem h503 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,8,102,103,104,106,107] := hm 20 22 _ rfl

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,28,102,103,104,106,107] := hm 20 23 _ rfl

private theorem h510 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,10,102,103,104,105,107] := hm 21 5 _ rfl

private theorem h511 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,26,102,103,104,105,107] := hm 21 6 _ rfl

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-1,-35] := hm 21 21 _ rfl

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,5] := hm 22 1 _ rfl

private theorem h533 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,7] := hm 22 4 _ rfl

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,9] := hm 22 7 _ rfl

private theorem h541 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-11,-25] := hm 22 12 _ rfl

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-109] := hm 22 15 _ rfl

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-110] := hm 22 16 _ rfl

private theorem h546 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-111] := hm 22 17 _ rfl

private theorem h547 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-112] := hm 22 18 _ rfl

private theorem h548 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-113] := hm 22 19 _ rfl

private theorem h579 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-108] := hm 24 2 _ rfl

private theorem h580 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-109] := hm 24 3 _ rfl

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-110] := hm 24 4 _ rfl

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-111] := hm 24 5 _ rfl

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-112] := hm 24 6 _ rfl

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-1,-37] := hm 24 9 _ rfl

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,5] := hm 24 13 _ rfl

private theorem h593 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,7] := hm 24 16 _ rfl

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,9] := hm 24 19 _ rfl

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-11,-27] := hm 25 0 _ rfl

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-115] := hm 25 3 _ rfl

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-116] := hm 25 4 _ rfl

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-117] := hm 25 5 _ rfl

private theorem h607 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-118] := hm 25 6 _ rfl

private theorem h608 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-119] := hm 25 7 _ rfl

private theorem h639 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-114] := hm 26 14 _ rfl

private theorem h640 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-115] := hm 26 15 _ rfl

private theorem h641 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-116] := hm 26 16 _ rfl

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-117] := hm 26 17 _ rfl

private theorem h643 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-118] := hm 26 18 _ rfl

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,39] := hm 26 20 _ rfl

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-1,-39] := hm 26 21 _ rfl

private theorem h647 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,3] := hm 26 22 _ rfl

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,5] := hm 27 1 _ rfl

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,35] := hm 27 2 _ rfl

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,7] := hm 27 4 _ rfl

private theorem h654 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,33] := hm 27 5 _ rfl

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,9] := hm 27 7 _ rfl

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [125,-11,-29] := hm 27 12 _ rfl

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-121] := hm 27 15 _ rfl

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-122] := hm 27 16 _ rfl

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-123] := hm 27 17 _ rfl

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-124] := hm 27 18 _ rfl

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-125] := hm 27 19 _ rfl

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,30,120,121,122,123,124] := hm 29 1 _ rfl

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-120] := hm 29 2 _ rfl

private theorem h700 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-121] := hm 29 3 _ rfl

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-122] := hm 29 4 _ rfl

private theorem h702 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-123] := hm 29 5 _ rfl

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-124] := hm 29 6 _ rfl

private theorem h706 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [126,-1,-41] := hm 29 9 _ rfl

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,39] := hm 29 11 _ rfl

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,5] := hm 29 13 _ rfl

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128,-5,-37] := hm 29 15 _ rfl

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,7] := hm 29 16 _ rfl

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,9] := hm 29 19 _ rfl

private theorem h721 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [131,-11,-31] := hm 30 0 _ rfl

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-127] := hm 30 3 _ rfl

private theorem h725 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-128] := hm 30 4 _ rfl

private theorem h726 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-129] := hm 30 5 _ rfl

private theorem h727 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-130] := hm 30 6 _ rfl

private theorem h728 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-131] := hm 30 7 _ rfl

private theorem h759 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-126] := hm 31 14 _ rfl

private theorem h760 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-127] := hm 31 15 _ rfl

private theorem h761 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-128] := hm 31 16 _ rfl

private theorem h762 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-129] := hm 31 17 _ rfl

private theorem h763 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-130] := hm 31 18 _ rfl

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132,-1,-43] := hm 31 21 _ rfl

private theorem h767 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,3] := hm 31 22 _ rfl

private theorem h771 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134,39] := hm 32 2 _ rfl

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135,7] := hm 32 4 _ rfl

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [135,-7,-37] := hm 32 6 _ rfl

private theorem h776 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-136,9] := hm 32 7 _ rfl

private theorem h780 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137,33] := hm 32 11 _ rfl

private theorem h781 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [137,-11,-33] := hm 32 12 _ rfl

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,44,133,134,135,136,137] := hm 32 14 _ rfl

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-133] := hm 32 15 _ rfl

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-134] := hm 32 16 _ rfl

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-135] := hm 32 17 _ rfl

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-136] := hm 32 18 _ rfl

private theorem h788 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-137] := hm 32 19 _ rfl

private theorem h819 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-132] := hm 34 2 _ rfl

private theorem h820 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-133] := hm 34 3 _ rfl

private theorem h821 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-134] := hm 34 4 _ rfl

private theorem h822 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-135] := hm 34 5 _ rfl

private theorem h823 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-136] := hm 34 6 _ rfl

private theorem h825 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-138,45] := hm 34 8 _ rfl

private theorem h826 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [138,-1,-45] := hm 34 9 _ rfl

private theorem h827 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-139,3] := hm 34 10 _ rfl

private theorem h830 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-140,5] := hm 34 13 _ rfl

private theorem h831 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-140,41] := hm 34 14 _ rfl

private theorem h834 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-141,39] := hm 34 17 _ rfl

private theorem h836 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-142,9] := hm 34 19 _ rfl

private theorem h841 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [143,-11,-35] := hm 35 0 _ rfl

private theorem h844 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-46,-139] := hm 35 3 _ rfl

private theorem h845 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-46,-140] := hm 35 4 _ rfl

private theorem h846 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-46,-141] := hm 35 5 _ rfl

private theorem h847 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-46,-142] := hm 35 6 _ rfl

private theorem h848 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-46,-143] := hm 35 7 _ rfl

private theorem h878 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-143,36,138,139,140,141,142] := hm 36 13 _ rfl

private theorem h879 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-36,-138] := hm 36 14 _ rfl

private theorem h880 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-36,-139] := hm 36 15 _ rfl

private theorem h881 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-36,-140] := hm 36 16 _ rfl

private theorem h882 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-36,-141] := hm 36 17 _ rfl

private theorem h883 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-36,-142] := hm 36 18 _ rfl

private theorem h885 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-144,47] := hm 36 20 _ rfl

private theorem h886 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [144,-1,-47] := hm 36 21 _ rfl

private theorem h887 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-145,3] := hm 36 22 _ rfl

private theorem h888 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-145,45] := hm 36 23 _ rfl

private theorem h890 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-146,5] := hm 37 1 _ rfl

private theorem h891 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-146,43] := hm 37 2 _ rfl

private theorem h892 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [146,-5,-43] := hm 37 3 _ rfl

private theorem h893 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-147,7] := hm 37 4 _ rfl

private theorem h895 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [147,-7,-41] := hm 37 6 _ rfl

private theorem h897 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-148,39] := hm 37 8 _ rfl

private theorem h900 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-149,37] := hm 37 11 _ rfl

private theorem h901 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [149,-11,-37] := hm 37 12 _ rfl

private theorem h904 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-48,-145] := hm 37 15 _ rfl

private theorem h905 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-48,-146] := hm 37 16 _ rfl

private theorem h906 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-48,-147] := hm 37 17 _ rfl

private theorem h907 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-48,-148] := hm 37 18 _ rfl

private theorem h908 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-48,-149] := hm 37 19 _ rfl

private theorem h916 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-146,6,144,145,147,148,149] := hm 38 3 _ rfl

private theorem h923 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-147,8,144,145,146,148,149] := hm 38 10 _ rfl

private theorem h939 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-144] := hm 39 2 _ rfl

private theorem h940 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-145] := hm 39 3 _ rfl

private theorem h941 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-146] := hm 39 4 _ rfl

private theorem h942 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-147] := hm 39 5 _ rfl

private theorem h943 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-148] := hm 39 6 _ rfl

private theorem h946 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [150,-1,-49] := hm 39 9 _ rfl

private theorem h949 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [151,-3,-47] := hm 39 12 _ rfl

private theorem h952 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [152,-5,-45] := hm 39 15 _ rfl

private theorem h955 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [153,-7,-43] := hm 39 18 _ rfl

private theorem h958 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [154,-9,-41] := hm 39 21 _ rfl

private theorem h961 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [155,-11,-39] := hm 40 0 _ rfl

private theorem h964 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-50,-151] := hm 40 3 _ rfl

private theorem h965 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-50,-152] := hm 40 4 _ rfl

private theorem h966 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-50,-153] := hm 40 5 _ rfl

private theorem h967 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-50,-154] := hm 40 6 _ rfl

private theorem h968 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-50,-155] := hm 40 7 _ rfl

private theorem h971 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-48,-150] := hm 40 10 _ rfl

private theorem h978 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-46,-150] := hm 40 17 _ rfl

private theorem h985 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-44,-150] := hm 41 0 _ rfl

private theorem h992 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-42,-150] := hm 41 7 _ rfl

private theorem h1004 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-156,3] := hm 41 19 _ rfl

private theorem h1006 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [156,-3,-49] := hm 41 21 _ rfl

private theorem h1007 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-157,5] := hm 41 22 _ rfl

private theorem h1008 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-157,47] := hm 41 23 _ rfl

private theorem h1010 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-158,7] := hm 42 1 _ rfl

private theorem h1012 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [158,-7,-45] := hm 42 3 _ rfl

private theorem h1013 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-159,9] := hm 42 4 _ rfl

private theorem h1014 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-159,43] := hm 42 5 _ rfl

private theorem h1015 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [159,-9,-43] := hm 42 6 _ rfl

private theorem h1017 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-160,41] := hm 42 8 _ rfl

private theorem h1018 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [160,-11,-41] := hm 42 9 _ rfl

private theorem h1021 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-50,-157] := hm 42 12 _ rfl

private theorem h1022 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-50,-158] := hm 42 13 _ rfl

private theorem h1023 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-50,-159] := hm 42 14 _ rfl

private theorem h1024 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-50,-160] := hm 42 15 _ rfl

private theorem h1031 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-158,8,156,157,159,160] := hm 42 22 _ rfl

private theorem h1038 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-159,44,156,157,158,160] := hm 43 5 _ rfl

private theorem h1044 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-160,42,156,157,158,159] := hm 43 11 _ rfl

private theorem h1045 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-42,-156] := hm 43 12 _ rfl

private theorem h1046 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-42,-157] := hm 43 13 _ rfl

private theorem h1047 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-42,-158] := hm 43 14 _ rfl

private theorem h1048 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-42,-159] := hm 43 15 _ rfl

private theorem h1049 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-161,5] := hm 43 16 _ rfl

private theorem h1051 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [161,-5,-49] := hm 43 18 _ rfl

private theorem h1052 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-162,7] := hm 43 19 _ rfl

private theorem h1053 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-162,47] := hm 43 20 _ rfl

private theorem h1054 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [162,-7,-47] := hm 43 21 _ rfl

private theorem h1055 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-163,9] := hm 43 22 _ rfl

private theorem h1056 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-163,45] := hm 43 23 _ rfl

private theorem h1057 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [163,-9,-45] := hm 44 0 _ rfl

private theorem h1059 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-164,43] := hm 44 2 _ rfl

private theorem h1060 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [164,-11,-43] := hm 44 3 _ rfl

private theorem h1061 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-161,6,162,163,164] := hm 44 4 _ rfl

private theorem h1063 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-50,-162] := hm 44 6 _ rfl

private theorem h1064 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-50,-163] := hm 44 7 _ rfl

private theorem h1065 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-50,-164] := hm 44 8 _ rfl

private theorem h1066 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-162,8,161,163,164] := hm 44 9 _ rfl

private theorem h1071 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-163,10,161,162,164] := hm 44 14 _ rfl

private theorem h1072 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-163,46,161,162,164] := hm 44 15 _ rfl

private theorem h1078 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-44,-161] := hm 44 21 _ rfl

private theorem h1079 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-44,-162] := hm 44 22 _ rfl

private theorem h1080 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-44,-163] := hm 44 23 _ rfl

private theorem h1081 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-165,7] := hm 45 0 _ rfl

private theorem h1083 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [165,-7,-49] := hm 45 2 _ rfl

private theorem h1084 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-166,9] := hm 45 3 _ rfl

private theorem h1085 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-166,47] := hm 45 4 _ rfl

private theorem h1086 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [166,-9,-47] := hm 45 5 _ rfl

private theorem h1088 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-167,45] := hm 45 7 _ rfl

private theorem h1089 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [167,-11,-45] := hm 45 8 _ rfl

private theorem h1090 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-165,8,166,167] := hm 45 9 _ rfl

private theorem h1092 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-50,-166] := hm 45 11 _ rfl

private theorem h1093 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-50,-167] := hm 45 12 _ rfl

private theorem h1094 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-166,10,165,167] := hm 45 13 _ rfl

private theorem h1100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-46,-165] := hm 45 19 _ rfl

private theorem h1101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-46,-166] := hm 45 20 _ rfl

private theorem h1102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-168,9] := hm 45 21 _ rfl

private theorem h1104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [168,-9,-49] := hm 45 23 _ rfl

private theorem h1106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-169,47] := hm 46 1 _ rfl

private theorem h1107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [169,-11,-47] := hm 46 2 _ rfl

private theorem h1108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-168,10,169] := hm 46 3 _ rfl

private theorem h1110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-50,-169] := hm 46 5 _ rfl

private theorem h1112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-169,48,168] := hm 46 7 _ rfl

private theorem h1113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-48,-168] := hm 46 8 _ rfl

private theorem h1116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [170,-11,-49] := hm 46 11 _ rfl

private theorem h1119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h1 hm _s0 v0

private theorem h1120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h6 hm _s0 v0

private theorem h1121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h28 hm arg)
  exact h9 hm _s0 v0

private theorem h1122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49] := by
  intro v0
  have _s0 : p 49 := Classical.byContradiction (fun arg => h29 hm arg)
  exact h27 hm _s0 v0

private theorem h1123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h31 hm v0 _s0

private theorem h1124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h46 hm v0 _s0

private theorem h1125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,53,54,55] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 50 := fun arg => h1123 hm arg
  have _s1 : ¬p 55 := fun arg => h1124 hm arg
  exact h48 hm _s0 v0 v1 v2 v3 _s1

private theorem h1126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1119 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h1121 hm arg)
  exact h51 hm v0 _s0 _s1

private theorem h1127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1119 hm arg)
  exact h56 hm v0 _s0 v1

private theorem h1128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-3] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1121 hm arg)
  exact h59 hm v0 v1 _s0

private theorem h1129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h62 hm _s0 v0 v1

private theorem h1130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-58] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h28 hm arg)
  exact h65 hm v0 _s0 v1

private theorem h1131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1119 hm arg)
  exact h68 hm v0 _s0 v1

private theorem h1132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-5] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1121 hm arg)
  exact h74 hm v0 v1 _s0

private theorem h1133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h77 hm _s0 v0 v1

private theorem h1134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h78 hm _s0 v0 v1

private theorem h1135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-60] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h28 hm arg)
  exact h85 hm v0 _s0 v1

private theorem h1136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-61] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h28 hm arg)
  exact h86 hm v0 _s0 v1

private theorem h1137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1119 hm arg)
  exact h89 hm v0 _s0 v1

private theorem h1138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-7] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1121 hm arg)
  exact h98 hm v0 v1 _s0

private theorem h1139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h101 hm _s0 v0 v1

private theorem h1140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h102 hm _s0 v0 v1

private theorem h1141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h103 hm _s0 v0 v1

private theorem h1142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-63] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h28 hm arg)
  exact h116 hm v0 _s0 v1

private theorem h1143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-64] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h28 hm arg)
  exact h117 hm v0 _s0 v1

private theorem h1144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-65] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h28 hm arg)
  exact h118 hm v0 _s0 v1

private theorem h1145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1119 hm arg)
  exact h121 hm v0 _s0 v1

private theorem h1146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-9] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1121 hm arg)
  exact h133 hm v0 v1 _s0

private theorem h1147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h136 hm _s0 v0 v1

private theorem h1148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h137 hm _s0 v0 v1

private theorem h1149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h138 hm _s0 v0 v1

private theorem h1150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h139 hm _s0 v0 v1

private theorem h1151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-67] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h28 hm arg)
  exact h160 hm v0 _s0 v1

private theorem h1152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-68] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h28 hm arg)
  exact h161 hm v0 _s0 v1

private theorem h1153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-69] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h28 hm arg)
  exact h162 hm v0 _s0 v1

private theorem h1154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-70] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h28 hm arg)
  exact h163 hm v0 _s0 v1

private theorem h1155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1119 hm arg)
  exact h166 hm v0 _s0 v1

private theorem h1156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1120 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h1121 hm arg)
  exact h181 hm v0 _s0 _s1

private theorem h1157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h184 hm _s0 v0 v1

private theorem h1158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h185 hm _s0 v0 v1

private theorem h1159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h186 hm _s0 v0 v1

private theorem h1160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h187 hm _s0 v0 v1

private theorem h1161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 76 := Classical.byContradiction (fun arg => h1156 hm arg)
  exact h188 hm _s0 v0 _s1

private theorem h1162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22] := by
  intro v0 v1
  have _s0 : p 76 := Classical.byContradiction (fun arg => h1156 hm arg)
  exact h195 hm v0 v1 _s0

private theorem h1163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20] := by
  intro v0 v1
  have _s0 : p 76 := Classical.byContradiction (fun arg => h1156 hm arg)
  exact h202 hm v0 v1 _s0

private theorem h1164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18] := by
  intro v0 v1
  have _s0 : p 76 := Classical.byContradiction (fun arg => h1156 hm arg)
  exact h209 hm v0 v1 _s0

private theorem h1165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16] := by
  intro v0 v1
  have _s0 : p 76 := Classical.byContradiction (fun arg => h1156 hm arg)
  exact h216 hm v0 v1 _s0

private theorem h1166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h28 hm arg)
  exact h219 hm _s0 _s1 v0

private theorem h1167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : ¬p 71 := fun arg => h1166 hm arg
  exact h1155 hm _s0 v0

private theorem h1168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h28 hm arg)
  exact h220 hm _s0 _s1 v0

private theorem h1169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h28 hm arg)
  exact h221 hm _s0 _s1 v0

private theorem h1170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h28 hm arg)
  exact h222 hm _s0 _s1 v0

private theorem h1171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h28 hm arg)
  exact h223 hm _s0 _s1 v0

private theorem h1172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1119 hm arg)
  exact h226 hm v0 _s0 v1

private theorem h1173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1167 hm arg
  exact h228 hm v0 _s0

private theorem h1174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-15] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1120 hm arg)
  exact h241 hm v0 _s0 v1

private theorem h1175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,26,80,81,82,83] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 78 := fun arg => h1173 hm arg
  exact h243 hm v0 v1 _s0 v2 v3 v4 v5

private theorem h1176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h245 hm _s0 v0 v1

private theorem h1177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h246 hm _s0 v0 v1

private theorem h1178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h247 hm _s0 v0 v1

private theorem h1179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h248 hm _s0 v0 v1

private theorem h1180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,6,78,81,82,83] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 78 := fun arg => h1173 hm arg
  exact h256 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,22,78,81,82,83] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 78 := fun arg => h1173 hm arg
  exact h257 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,8,78,80,82,83] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 78 := fun arg => h1173 hm arg
  exact h263 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,20,78,80,82,83] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 78 := fun arg => h1173 hm arg
  exact h264 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,10,78,80,81,83] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 78 := fun arg => h1173 hm arg
  exact h270 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,18,78,80,81,83] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 78 := fun arg => h1173 hm arg
  exact h271 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,16,78,80,81,82] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 78 := fun arg => h1173 hm arg
  exact h278 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-78] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h279 hm _s0 v0 v1

private theorem h1188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-80] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h281 hm _s0 v0 v1

private theorem h1189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-81] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h282 hm _s0 v0 v1

private theorem h1190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-82] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h283 hm _s0 v0 v1

private theorem h1191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1119 hm arg)
  exact h286 hm v0 _s0 v1

private theorem h1192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1167 hm arg
  exact h291 hm v0 _s0

private theorem h1193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-17] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1120 hm arg)
  exact h301 hm v0 _s0 v1

private theorem h1194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,28,85,87,88,89] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 85 := fun arg => h1192 hm arg
  exact h303 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-85] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h304 hm _s0 v0 v1

private theorem h1196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-87] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h306 hm _s0 v0 v1

private theorem h1197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h307 hm _s0 v0 v1

private theorem h1198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-89] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h308 hm _s0 v0 v1

private theorem h1199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,4,84,87,88,89] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 85 := fun arg => h1192 hm arg
  exact h309 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,26,84,87,88,89] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 85 := fun arg => h1192 hm arg
  exact h310 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1201 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,8,84,85,88,89] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 85 := fun arg => h1192 hm arg
  exact h323 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,22,84,85,88,89] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 85 := fun arg => h1192 hm arg
  exact h324 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1203 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,10,84,85,87,89] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 85 := fun arg => h1192 hm arg
  exact h330 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,20,84,85,87,89] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 85 := fun arg => h1192 hm arg
  exact h331 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1205 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,18,84,85,87,88] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 85 := fun arg => h1192 hm arg
  exact h338 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1206 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-84] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h339 hm _s0 v0 v1

private theorem h1207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-85] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h340 hm _s0 v0 v1

private theorem h1208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-87] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h342 hm _s0 v0 v1

private theorem h1209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-88] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h343 hm _s0 v0 v1

private theorem h1210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1119 hm arg)
  exact h346 hm v0 _s0 v1

private theorem h1211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1167 hm arg
  exact h354 hm v0 _s0

private theorem h1212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-19] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1120 hm arg)
  exact h361 hm v0 _s0 v1

private theorem h1213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,30,91,92,94,95] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 92 := fun arg => h1211 hm arg
  exact h363 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-91] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h364 hm _s0 v0 v1

private theorem h1215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-92] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h365 hm _s0 v0 v1

private theorem h1216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-94] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h367 hm _s0 v0 v1

private theorem h1217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-95] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h368 hm _s0 v0 v1

private theorem h1218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,4,90,92,94,95] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 92 := fun arg => h1211 hm arg
  exact h369 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,28,90,92,94,95] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 92 := fun arg => h1211 hm arg
  exact h370 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,6,90,91,94,95] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 92 := fun arg => h1211 hm arg
  exact h376 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,26,90,91,94,95] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 92 := fun arg => h1211 hm arg
  exact h377 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,10,90,91,92,95] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 92 := fun arg => h1211 hm arg
  exact h390 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,22,90,91,92,95] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 92 := fun arg => h1211 hm arg
  exact h391 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,20,90,91,92,94] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 92 := fun arg => h1211 hm arg
  exact h398 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-90] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h399 hm _s0 v0 v1

private theorem h1226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-91] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h400 hm _s0 v0 v1

private theorem h1227 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-92] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h401 hm _s0 v0 v1

private theorem h1228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-94] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h403 hm _s0 v0 v1

private theorem h1229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1119 hm arg)
  exact h406 hm v0 _s0 v1

private theorem h1230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1167 hm arg
  exact h417 hm v0 _s0

private theorem h1231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-21] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1120 hm arg)
  exact h421 hm v0 _s0 v1

private theorem h1232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,32,97,98,99,101] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 99 := fun arg => h1230 hm arg
  exact h423 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-97] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h424 hm _s0 v0 v1

private theorem h1234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-98] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h425 hm _s0 v0 v1

private theorem h1235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-99] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h426 hm _s0 v0 v1

private theorem h1236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-101] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h428 hm _s0 v0 v1

private theorem h1237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,4,96,98,99,101] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 99 := fun arg => h1230 hm arg
  exact h429 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,30,96,98,99,101] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 99 := fun arg => h1230 hm arg
  exact h430 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,6,96,97,99,101] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 99 := fun arg => h1230 hm arg
  exact h436 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,28,96,97,99,101] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 99 := fun arg => h1230 hm arg
  exact h437 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,8,96,97,98,101] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 99 := fun arg => h1230 hm arg
  exact h443 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,26,96,97,98,101] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 99 := fun arg => h1230 hm arg
  exact h444 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,22,96,97,98,99] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 99 := fun arg => h1230 hm arg
  exact h458 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-96] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h459 hm _s0 v0 v1

private theorem h1245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-97] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h460 hm _s0 v0 v1

private theorem h1246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-98] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h461 hm _s0 v0 v1

private theorem h1247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-99] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h462 hm _s0 v0 v1

private theorem h1248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1119 hm arg)
  exact h466 hm v0 _s0 v1

private theorem h1249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1167 hm arg
  exact h480 hm v0 _s0

private theorem h1250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,34,103,104,105,106] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 106 := fun arg => h1249 hm arg
  exact h483 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-103] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h484 hm _s0 v0 v1

private theorem h1252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-104] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h485 hm _s0 v0 v1

private theorem h1253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-105] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h486 hm _s0 v0 v1

private theorem h1254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-106] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h487 hm _s0 v0 v1

private theorem h1255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,4,102,104,105,106] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 106 := fun arg => h1249 hm arg
  exact h489 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,32,102,104,105,106] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 106 := fun arg => h1249 hm arg
  exact h490 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,6,102,103,105,106] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 106 := fun arg => h1249 hm arg
  exact h496 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1258 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,30,102,103,105,106] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 106 := fun arg => h1249 hm arg
  exact h497 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,8,102,103,104,106] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 106 := fun arg => h1249 hm arg
  exact h503 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,28,102,103,104,106] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 106 := fun arg => h1249 hm arg
  exact h504 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,10,102,103,104,105] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 106 := fun arg => h1249 hm arg
  exact h510 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,26,102,103,104,105] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 106 := fun arg => h1249 hm arg
  exact h511 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1119 hm arg)
  exact h526 hm v0 _s0 v1

private theorem h1264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-25] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1120 hm arg)
  exact h541 hm v0 _s0 v1

private theorem h1265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-109] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h544 hm _s0 v0 v1

private theorem h1266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-110] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h545 hm _s0 v0 v1

private theorem h1267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-111] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h546 hm _s0 v0 v1

private theorem h1268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-112] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h547 hm _s0 v0 v1

private theorem h1269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-113] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h548 hm _s0 v0 v1

private theorem h1270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-108] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h579 hm _s0 v0 v1

private theorem h1271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-109] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h580 hm _s0 v0 v1

private theorem h1272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-110] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h581 hm _s0 v0 v1

private theorem h1273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-111] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h582 hm _s0 v0 v1

private theorem h1274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-112] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h583 hm _s0 v0 v1

private theorem h1275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-37] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1119 hm arg)
  exact h586 hm v0 _s0 v1

private theorem h1276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-27] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1120 hm arg)
  exact h601 hm v0 _s0 v1

private theorem h1277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-115] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h604 hm _s0 v0 v1

private theorem h1278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-116] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h605 hm _s0 v0 v1

private theorem h1279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-117] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h606 hm _s0 v0 v1

private theorem h1280 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-118] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h607 hm _s0 v0 v1

private theorem h1281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-119] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h608 hm _s0 v0 v1

private theorem h1282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-114] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h639 hm _s0 v0 v1

private theorem h1283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-115] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h640 hm _s0 v0 v1

private theorem h1284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-116] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h641 hm _s0 v0 v1

private theorem h1285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-117] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h642 hm _s0 v0 v1

private theorem h1286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-118] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h643 hm _s0 v0 v1

private theorem h1287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-39] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1119 hm arg)
  exact h646 hm v0 _s0 v1

private theorem h1288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [125,-29] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1120 hm arg)
  exact h661 hm v0 _s0 v1

private theorem h1289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-121] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h664 hm _s0 v0 v1

private theorem h1290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-122] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h665 hm _s0 v0 v1

private theorem h1291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-123] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h666 hm _s0 v0 v1

private theorem h1292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-124] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h667 hm _s0 v0 v1

private theorem h1293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-125] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h668 hm _s0 v0 v1

private theorem h1294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-120] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h699 hm _s0 v0 v1

private theorem h1295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-121] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h700 hm _s0 v0 v1

private theorem h1296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-122] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h701 hm _s0 v0 v1

private theorem h1297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-123] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h702 hm _s0 v0 v1

private theorem h1298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-124] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h703 hm _s0 v0 v1

private theorem h1299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [126,-41] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1119 hm arg)
  exact h706 hm v0 _s0 v1

private theorem h1300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [131,-31] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1120 hm arg)
  exact h721 hm v0 _s0 v1

private theorem h1301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-127] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h724 hm _s0 v0 v1

private theorem h1302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-128] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h725 hm _s0 v0 v1

private theorem h1303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-129] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h726 hm _s0 v0 v1

private theorem h1304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-130] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h727 hm _s0 v0 v1

private theorem h1305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-131] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h728 hm _s0 v0 v1

private theorem h1306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-126] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h759 hm _s0 v0 v1

private theorem h1307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-127] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h760 hm _s0 v0 v1

private theorem h1308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-128] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h761 hm _s0 v0 v1

private theorem h1309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-129] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h762 hm _s0 v0 v1

private theorem h1310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-130] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h763 hm _s0 v0 v1

private theorem h1311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132,-43] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1119 hm arg)
  exact h766 hm v0 _s0 v1

private theorem h1312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [137,-33] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1120 hm arg)
  exact h781 hm v0 _s0 v1

private theorem h1313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-133] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h784 hm _s0 v0 v1

private theorem h1314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-134] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h785 hm _s0 v0 v1

private theorem h1315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-135] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h786 hm _s0 v0 v1

private theorem h1316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-136] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h787 hm _s0 v0 v1

private theorem h1317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-137] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h788 hm _s0 v0 v1

private theorem h1318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-132] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h819 hm _s0 v0 v1

private theorem h1319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-133] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h820 hm _s0 v0 v1

private theorem h1320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-134] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h821 hm _s0 v0 v1

private theorem h1321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-135] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h822 hm _s0 v0 v1

private theorem h1322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-136] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h823 hm _s0 v0 v1

private theorem h1323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [138,-45] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1119 hm arg)
  exact h826 hm v0 _s0 v1

private theorem h1324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [143,-35] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1120 hm arg)
  exact h841 hm v0 _s0 v1

private theorem h1325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-139] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h844 hm _s0 v0 v1

private theorem h1326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-140] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h845 hm _s0 v0 v1

private theorem h1327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-141] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h846 hm _s0 v0 v1

private theorem h1328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-142] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h847 hm _s0 v0 v1

private theorem h1329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-143] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h848 hm _s0 v0 v1

private theorem h1330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-138] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h879 hm _s0 v0 v1

private theorem h1331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-139] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h880 hm _s0 v0 v1

private theorem h1332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-140] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h881 hm _s0 v0 v1

private theorem h1333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-141] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h882 hm _s0 v0 v1

private theorem h1334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-142] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h883 hm _s0 v0 v1

private theorem h1335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [144,-47] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1119 hm arg)
  exact h886 hm v0 _s0 v1

private theorem h1336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [149,-37] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1120 hm arg)
  exact h901 hm v0 _s0 v1

private theorem h1337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,-145] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h904 hm _s0 v0 v1

private theorem h1338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,-146] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h905 hm _s0 v0 v1

private theorem h1339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,-147] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h906 hm _s0 v0 v1

private theorem h1340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,-148] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h907 hm _s0 v0 v1

private theorem h1341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,-149] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h908 hm _s0 v0 v1

private theorem h1342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-144] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h939 hm _s0 v0 v1

private theorem h1343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-145] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h940 hm _s0 v0 v1

private theorem h1344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-146] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h941 hm _s0 v0 v1

private theorem h1345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-147] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h942 hm _s0 v0 v1

private theorem h1346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-148] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h943 hm _s0 v0 v1

private theorem h1347 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [150] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1119 hm arg)
  have _s1 : p 48 := Classical.byContradiction (fun arg => h1122 hm arg)
  exact h946 hm v0 _s0 _s1

private theorem h1348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [155,-39] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1120 hm arg)
  exact h961 hm v0 _s0 v1

private theorem h1349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-151] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 49 := Classical.byContradiction (fun arg => h29 hm arg)
  exact h964 hm _s0 _s1 v0

private theorem h1350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-152] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 49 := Classical.byContradiction (fun arg => h29 hm arg)
  exact h965 hm _s0 _s1 v0

private theorem h1351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-153] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 49 := Classical.byContradiction (fun arg => h29 hm arg)
  exact h966 hm _s0 _s1 v0

private theorem h1352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-154] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 49 := Classical.byContradiction (fun arg => h29 hm arg)
  exact h967 hm _s0 _s1 v0

private theorem h1353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-155] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 49 := Classical.byContradiction (fun arg => h29 hm arg)
  exact h968 hm _s0 _s1 v0

private theorem h1354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : ¬p 154 := fun arg => h1353 hm arg
  exact h1348 hm _s0 v0

private theorem h1355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1354 hm arg
  exact h22 hm v0 _s0

private theorem h1356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1354 hm arg
  exact h645 hm v0 _s0

private theorem h1357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1354 hm arg
  exact h708 hm v0 _s0

private theorem h1358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1354 hm arg
  exact h771 hm v0 _s0

private theorem h1359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-141] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1354 hm arg
  exact h834 hm v0 _s0

private theorem h1360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-148] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1354 hm arg
  exact h897 hm v0 _s0

private theorem h1361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-48] := by
  intro v0 v1
  have _s0 : p 149 := Classical.byContradiction (fun arg => h1347 hm arg)
  exact h971 hm v0 v1 _s0

private theorem h1362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-46] := by
  intro v0 v1
  have _s0 : p 149 := Classical.byContradiction (fun arg => h1347 hm arg)
  exact h978 hm v0 v1 _s0

private theorem h1363 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-44] := by
  intro v0 v1
  have _s0 : p 149 := Classical.byContradiction (fun arg => h1347 hm arg)
  exact h985 hm v0 v1 _s0

private theorem h1364 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-42] := by
  intro v0 v1
  have _s0 : p 149 := Classical.byContradiction (fun arg => h1347 hm arg)
  exact h992 hm v0 v1 _s0

private theorem h1365 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [156,-3] := by
  intro v0 v1
  have _s0 : p 48 := Classical.byContradiction (fun arg => h1122 hm arg)
  exact h1006 hm v0 v1 _s0

private theorem h1366 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [160,-41] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1120 hm arg)
  exact h1018 hm v0 _s0 v1

private theorem h1367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-157] := by
  intro v0 v1
  have _s0 : p 49 := Classical.byContradiction (fun arg => h29 hm arg)
  exact h1021 hm v0 _s0 v1

private theorem h1368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-158] := by
  intro v0 v1
  have _s0 : p 49 := Classical.byContradiction (fun arg => h29 hm arg)
  exact h1022 hm v0 _s0 v1

private theorem h1369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-159] := by
  intro v0 v1
  have _s0 : p 49 := Classical.byContradiction (fun arg => h29 hm arg)
  exact h1023 hm v0 _s0 v1

private theorem h1370 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-160] := by
  intro v0 v1
  have _s0 : p 49 := Classical.byContradiction (fun arg => h29 hm arg)
  exact h1024 hm v0 _s0 v1

private theorem h1371 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-156] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h1045 hm _s0 v0 v1

private theorem h1372 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-157] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h1046 hm _s0 v0 v1

private theorem h1373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-158] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h1047 hm _s0 v0 v1

private theorem h1374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-159] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h1048 hm _s0 v0 v1

private theorem h1375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [161,-5] := by
  intro v0 v1
  have _s0 : p 48 := Classical.byContradiction (fun arg => h1122 hm arg)
  exact h1051 hm v0 v1 _s0

private theorem h1376 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [164,-43] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1120 hm arg)
  exact h1060 hm v0 _s0 v1

private theorem h1377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-162] := by
  intro v0 v1
  have _s0 : p 49 := Classical.byContradiction (fun arg => h29 hm arg)
  exact h1063 hm v0 _s0 v1

private theorem h1378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-163] := by
  intro v0 v1
  have _s0 : p 49 := Classical.byContradiction (fun arg => h29 hm arg)
  exact h1064 hm v0 _s0 v1

private theorem h1379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-164] := by
  intro v0 v1
  have _s0 : p 49 := Classical.byContradiction (fun arg => h29 hm arg)
  exact h1065 hm v0 _s0 v1

private theorem h1380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-161] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h1078 hm _s0 v0 v1

private theorem h1381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-162] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h1079 hm _s0 v0 v1

private theorem h1382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-163] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h1080 hm _s0 v0 v1

private theorem h1383 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [165,-7] := by
  intro v0 v1
  have _s0 : p 48 := Classical.byContradiction (fun arg => h1122 hm arg)
  exact h1083 hm v0 v1 _s0

private theorem h1384 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [167,-45] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1120 hm arg)
  exact h1089 hm v0 _s0 v1

private theorem h1385 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-166] := by
  intro v0 v1
  have _s0 : p 49 := Classical.byContradiction (fun arg => h29 hm arg)
  exact h1092 hm v0 _s0 v1

private theorem h1386 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-167] := by
  intro v0 v1
  have _s0 : p 49 := Classical.byContradiction (fun arg => h29 hm arg)
  exact h1093 hm v0 _s0 v1

private theorem h1387 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-165] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h1100 hm _s0 v0 v1

private theorem h1388 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-166] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h1101 hm _s0 v0 v1

private theorem h1389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [168,-9] := by
  intro v0 v1
  have _s0 : p 48 := Classical.byContradiction (fun arg => h1122 hm arg)
  exact h1104 hm v0 v1 _s0

private theorem h1390 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [169,-47] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1120 hm arg)
  exact h1107 hm v0 _s0 v1

private theorem h1391 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-169] := by
  intro v0 v1
  have _s0 : p 49 := Classical.byContradiction (fun arg => h29 hm arg)
  exact h1110 hm v0 _s0 v1

private theorem h1392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,-168] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h1113 hm _s0 v0 v1

private theorem h1393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [170] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h1120 hm arg)
  have _s1 : p 48 := Classical.byContradiction (fun arg => h1122 hm arg)
  exact h1116 hm v0 _s0 _s1

private theorem h1394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7,-45,8,160,156] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 151 := fun arg => h1350 hm arg
  have _s1 : ¬p 152 := fun arg => h1351 hm arg
  have _s2 : ¬p 4 := fun arg => h952 hm _s0 arg v1
  have _s3 : ¬p 156 := fun arg => h1007 hm arg _s2
  have _s4 : ¬p 42 := fun arg => h955 hm _s1 v0 arg
  have _s5 : p 157 := Classical.byContradiction (fun arg => h1012 hm arg v0 v1)
  have _s6 : ¬p 158 := fun arg => h1014 hm arg _s4
  exact h1031 hm _s5 v2 v4 _s3 _s6 v3

private theorem h1395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,-9,-169] := by
  intro v0 v1 v2
  have _s0 : ¬p 150 := fun arg => h1349 hm arg
  have _s1 : ¬p 153 := fun arg => h1352 hm arg
  have _s2 : ¬p 151 := fun arg => h1350 hm arg
  have _s3 : p 46 := Classical.byContradiction (fun arg => h1106 hm v2 arg)
  have _s4 : p 165 := Classical.byContradiction (fun arg => h1086 hm arg v1 _s3)
  have _s5 : ¬p 7 := fun arg => h1385 hm arg _s4
  have _s6 : ¬p 40 := fun arg => h958 hm _s1 v1 arg
  have _s7 : ¬p 159 := fun arg => h1017 hm arg _s6
  have _s8 : ¬p 2 := fun arg => h949 hm _s0 arg _s3
  have _s9 : ¬p 155 := fun arg => h1004 hm arg _s8
  have _s10 : ¬p 9 := fun arg => h1391 hm arg v2
  have _s11 : ¬p 4 := fun arg => h952 hm _s2 arg v0
  have _s12 : p 162 := Classical.byContradiction (fun arg => h1057 hm arg v1 v0)
  have _s13 : ¬p 156 := fun arg => h1007 hm arg _s11
  have _s14 : ¬p 160 := fun arg => h1049 hm arg _s11
  have _s15 : ¬p 43 := fun arg => h1382 hm arg _s12
  have _s16 : ¬p 6 := fun arg => h1394 hm arg v0 _s5 _s7 _s9
  have _s17 : ¬p 157 := fun arg => h1010 hm arg _s16
  have _s18 : ¬p 161 := fun arg => h1052 hm arg _s16
  have _s19 : ¬p 158 := fun arg => h1038 hm arg _s15 _s9 _s13 _s17 _s7
  have _s20 : p 163 := Classical.byContradiction (fun arg => h1071 hm _s12 _s10 _s14 _s18 arg)
  have _s21 : ¬p 42 := fun arg => h1015 hm _s19 v1 arg
  exact h1059 hm _s20 _s21

private theorem h1396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9,-169] := by
  intro v0 v1
  have _s0 : ¬p 150 := fun arg => h1349 hm arg
  have _s1 : ¬p 75 := fun arg => h1171 hm arg
  have _s2 : ¬p 152 := fun arg => h1351 hm arg
  have _s3 : ¬p 73 := fun arg => h1169 hm arg
  have _s4 : p 46 := Classical.byContradiction (fun arg => h1106 hm v1 arg)
  have _s5 : ¬p 2 := fun arg => h949 hm _s0 arg _s4
  have _s6 : ¬p 63 := fun arg => h90 hm arg _s5
  have _s7 : ¬p 9 := fun arg => h1391 hm arg v1
  have _s8 : ¬p 14 := fun arg => h178 hm _s1 v0 arg
  have _s9 : p 165 := Classical.byContradiction (fun arg => h1086 hm arg v0 _s4)
  have _s10 : ¬p 64 := fun arg => h94 hm arg _s8
  have _s11 : ¬p 7 := fun arg => h1385 hm arg _s9
  have _s12 : ¬p 44 := fun arg => h1395 hm arg v0 v1
  have _s13 : ¬p 162 := fun arg => h1056 hm arg _s12
  have _s14 : ¬p 166 := fun arg => h1088 hm arg _s12
  have _s15 : p 164 := Classical.byContradiction (fun arg => h1094 hm _s9 _s7 arg _s14)
  have _s16 : p 6 := Classical.byContradiction (fun arg => h1081 hm _s15 arg)
  have _s17 : p 65 := Classical.byContradiction (fun arg => h1138 hm arg _s16)
  have _s18 : ¬p 42 := fun arg => h955 hm _s2 _s16 arg
  have _s19 : p 161 := Classical.byContradiction (fun arg => h1054 hm arg _s16 _s4)
  have _s20 : p 62 := Classical.byContradiction (fun arg => h114 hm _s17 _s11 arg _s6 _s10)
  have _s21 : ¬p 163 := fun arg => h1059 hm arg _s18
  have _s22 : p 160 := Classical.byContradiction (fun arg => h1066 hm _s19 _s11 arg _s13 _s21)
  have _s23 : p 18 := Classical.byContradiction (fun arg => h88 hm _s20 arg)
  have _s24 : p 4 := Classical.byContradiction (fun arg => h1049 hm _s22 arg)
  exact h172 hm _s3 _s24 _s23

private theorem h1397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7,164,-169] := by
  intro v0 v1 v2
  have _s0 : ¬p 150 := fun arg => h1349 hm arg
  have _s1 : ¬p 8 := fun arg => h1396 hm arg v2
  have _s2 : ¬p 162 := fun arg => h1055 hm arg _s1
  have _s3 : ¬p 54 := fun arg => h42 hm arg _s1
  have _s4 : p 46 := Classical.byContradiction (fun arg => h1106 hm v2 arg)
  have _s5 : ¬p 2 := fun arg => h949 hm _s0 arg _s4
  have _s6 : ¬p 51 := fun arg => h33 hm arg _s5
  have _s7 : ¬p 53 := fun arg => h39 hm arg v0
  have _s8 : ¬p 161 := fun arg => h1052 hm arg v0
  have _s9 : p 52 := Classical.byContradiction (fun arg => h1125 hm _s6 arg _s7 _s3)
  have _s10 : p 4 := Classical.byContradiction (fun arg => h36 hm _s9 arg)
  have _s11 : ¬p 5 := fun arg => h37 hm _s9 arg
  have _s12 : p 160 := Classical.byContradiction (fun arg => h1375 hm arg _s10)
  exact h1061 hm _s12 _s11 _s8 _s2 v1

private theorem h1398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7,167,-169] := by
  intro v0 v1 v2
  have _s0 : ¬p 150 := fun arg => h1349 hm arg
  have _s1 : ¬p 74 := fun arg => h1170 hm arg
  have _s2 : ¬p 8 := fun arg => h1396 hm arg v2
  have _s3 : ¬p 165 := fun arg => h1084 hm arg _s2
  have _s4 : ¬p 54 := fun arg => h42 hm arg _s2
  have _s5 : p 46 := Classical.byContradiction (fun arg => h1106 hm v2 arg)
  have _s6 : ¬p 2 := fun arg => h949 hm _s0 arg _s5
  have _s7 : ¬p 60 := fun arg => h69 hm arg _s6
  have _s8 : ¬p 51 := fun arg => h33 hm arg _s6
  have _s9 : ¬p 16 := fun arg => h175 hm _s1 v0 arg
  have _s10 : p 161 := Classical.byContradiction (fun arg => h1054 hm arg v0 _s5)
  have _s11 : p 164 := Classical.byContradiction (fun arg => h1383 hm arg v0)
  have _s12 : ¬p 59 := fun arg => h67 hm arg _s9
  have _s13 : ¬p 5 := fun arg => h1377 hm arg _s10
  have _s14 : p 7 := Classical.byContradiction (fun arg => h1090 hm _s11 arg _s3 v1)
  have _s15 : ¬p 61 := fun arg => h83 hm arg _s13 _s12 _s7
  have _s16 : ¬p 53 := fun arg => h40 hm arg _s14
  have _s17 : ¬p 4 := fun arg => h1132 hm _s15 arg
  have _s18 : p 52 := Classical.byContradiction (fun arg => h1125 hm _s8 arg _s16 _s4)
  exact h36 hm _s18 _s17

private theorem h1399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7,-169] := by
  intro v0 v1
  have _s0 : ¬p 150 := fun arg => h1349 hm arg
  have _s1 : ¬p 8 := fun arg => h1396 hm arg v1
  have _s2 : ¬p 167 := fun arg => h1102 hm arg _s1
  have _s3 : p 47 := Classical.byContradiction (fun arg => h1112 hm v1 arg _s2)
  have _s4 : ¬p 145 := fun arg => h1338 hm _s3 arg
  have _s5 : ¬p 54 := fun arg => h42 hm arg _s1
  have _s6 : p 46 := Classical.byContradiction (fun arg => h1106 hm v1 arg)
  have _s7 : ¬p 2 := fun arg => h949 hm _s0 arg _s6
  have _s8 : ¬p 51 := fun arg => h33 hm arg _s7
  have _s9 : ¬p 53 := fun arg => h39 hm arg v0
  have _s10 : p 163 := Classical.byContradiction (fun arg => h1397 hm v0 arg v1)
  have _s11 : p 52 := Classical.byContradiction (fun arg => h1125 hm _s8 arg _s9 _s5)
  have _s12 : p 42 := Classical.byContradiction (fun arg => h1059 hm _s10 arg)
  have _s13 : p 4 := Classical.byContradiction (fun arg => h36 hm _s11 arg)
  exact h892 hm _s4 _s13 _s12

private theorem h1400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-169] := by
  intro v0
  have _s0 : ¬p 150 := fun arg => h1349 hm arg
  have _s1 : p 46 := Classical.byContradiction (fun arg => h1106 hm v0 arg)
  have _s2 : ¬p 2 := fun arg => h949 hm _s0 arg _s1
  have _s3 : ¬p 155 := fun arg => h1004 hm arg _s2
  have _s4 : ¬p 8 := fun arg => h1396 hm arg v0
  have _s5 : ¬p 167 := fun arg => h1102 hm arg _s4
  have _s6 : p 47 := Classical.byContradiction (fun arg => h1112 hm v0 arg _s5)
  have _s7 : ¬p 146 := fun arg => h1339 hm _s6 arg
  have _s8 : p 6 := Classical.byContradiction (fun arg => h1399 hm arg v0)
  have _s9 : ¬p 40 := fun arg => h895 hm _s7 _s8 arg
  have _s10 : p 166 := Classical.byContradiction (fun arg => h1398 hm _s8 arg v0)
  have _s11 : ¬p 159 := fun arg => h1017 hm arg _s9
  have _s12 : p 44 := Classical.byContradiction (fun arg => h1088 hm _s10 arg)
  have _s13 : ¬p 7 := fun arg => h1386 hm arg _s10
  exact h1394 hm _s8 _s12 _s13 _s11 _s3

private theorem h1401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : ¬p 168 := fun arg => h1400 hm arg
  exact h1390 hm _s0 v0

private theorem h1402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : ¬p 46 := fun arg => h1401 hm arg
  exact h26 hm v0 _s0

private theorem h1403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-144] := by
  intro v0
  have _s0 : ¬p 46 := fun arg => h1401 hm arg
  exact h885 hm v0 _s0

private theorem h1404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-157] := by
  intro v0
  have _s0 : ¬p 46 := fun arg => h1401 hm arg
  exact h1008 hm v0 _s0

private theorem h1405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-162] := by
  intro v0
  have _s0 : ¬p 46 := fun arg => h1401 hm arg
  exact h1053 hm v0 _s0

private theorem h1406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-166] := by
  intro v0
  have _s0 : ¬p 46 := fun arg => h1401 hm arg
  exact h1085 hm v0 _s0

private theorem h1407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,62,60] := by
  intro v0 v1 v2
  have _s0 : p 2 := Classical.byContradiction (fun arg => h33 hm v0 arg)
  have _s1 : ¬p 3 := fun arg => h34 hm v0 arg
  have _s2 : p 58 := Classical.byContradiction (fun arg => h1128 hm arg _s0)
  have _s3 : ¬p 60 := fun arg => h79 hm arg _s1 v2 v1
  have _s4 : p 57 := Classical.byContradiction (fun arg => h63 hm _s2 _s1 arg)
  have _s5 : ¬p 14 := fun arg => h71 hm _s3 _s0 arg
  exact h55 hm _s4 _s5

private theorem h1408 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8,5,-7] := by
  intro v0 v1 v2
  have _s0 : ¬p 152 := fun arg => h1351 hm arg
  have _s1 : ¬p 161 := fun arg => h1405 hm arg
  have _s2 : ¬p 74 := fun arg => h1170 hm arg
  have _s3 : ¬p 165 := fun arg => h1406 hm arg
  have _s4 : ¬p 119 := fun arg => h1356 hm arg
  have _s5 : ¬p 147 := fun arg => h1360 hm arg
  have _s6 : ¬p 143 := fun arg => h1403 hm arg
  have _s7 : ¬p 61 := fun arg => h72 hm arg v1
  have _s8 : ¬p 16 := fun arg => h175 hm _s2 v2 arg
  have _s9 : ¬p 59 := fun arg => h67 hm arg _s8
  have _s10 : ¬p 51 := fun arg => h1407 hm arg _s7 _s9
  have _s11 : ¬p 160 := fun arg => h1049 hm arg v1
  have _s12 : p 164 := Classical.byContradiction (fun arg => h1383 hm arg v2)
  have _s13 : ¬p 45 := fun arg => h1387 hm arg _s12
  have _s14 : ¬p 42 := fun arg => h955 hm _s0 v2 arg
  have _s15 : ¬p 163 := fun arg => h1059 hm arg _s14
  have _s16 : ¬p 162 := fun arg => h1072 hm arg _s13 _s11 _s1 _s15
  have _s17 : ¬p 121 := fun arg => h650 hm arg v1
  have _s18 : ¬p 103 := fun arg => h470 hm arg v1
  have _s19 : ¬p 91 := fun arg => h350 hm arg v1
  have _s20 : ¬p 79 := fun arg => h230 hm arg v1
  have _s21 : ¬p 64 := fun arg => h93 hm arg v1
  have _s22 : ¬p 145 := fun arg => h891 hm arg _s14
  have _s23 : ¬p 88 := fun arg => h300 hm arg _s8
  have _s24 : ¬p 81 := fun arg => h237 hm arg _s8
  have _s25 : ¬p 68 := fun arg => h126 hm arg _s8
  have _s26 : ¬p 63 := fun arg => h91 hm arg _s8
  have _s27 : p 65 := Classical.byContradiction (fun arg => h1138 hm arg v2)
  have _s28 : ¬p 19 := fun arg => h1141 hm arg _s27
  have _s29 : p 166 := Classical.byContradiction (fun arg => h1090 hm _s12 v0 _s3 arg)
  have _s30 : p 62 := Classical.byContradiction (fun arg => h114 hm _s27 v0 arg _s26 _s21)
  have _s31 : p 44 := Classical.byContradiction (fun arg => h1088 hm _s29 arg)
  have _s32 : p 18 := Classical.byContradiction (fun arg => h88 hm _s30 arg)
  have _s33 : ¬p 8 := fun arg => h1057 hm _s16 arg _s31
  have _s34 : p 157 := Classical.byContradiction (fun arg => h1012 hm arg v2 _s31)
  have _s35 : p 94 := Classical.byContradiction (fun arg => h1212 hm arg _s32)
  have _s36 : p 80 := Classical.byContradiction (fun arg => h235 hm arg v2 _s32)
  have _s37 : ¬p 70 := fun arg => h131 hm arg _s33
  have _s38 : ¬p 87 := fun arg => h296 hm arg _s33
  have _s39 : ¬p 93 := fun arg => h356 hm arg _s33
  have _s40 : ¬p 105 := fun arg => h476 hm arg _s33
  have _s41 : ¬p 123 := fun arg => h656 hm arg _s33
  have _s42 : ¬p 3 := fun arg => h1368 hm arg _s34
  have _s43 : ¬p 29 := fun arg => h1217 hm arg _s35
  have _s44 : ¬p 15 := fun arg => h1189 hm arg _s36
  have _s45 : ¬p 2 := fun arg => h35 hm _s10 arg _s42
  have _s46 : ¬p 58 := fun arg => h57 hm arg _s45
  have _s47 : ¬p 67 := fun arg => h122 hm arg _s45
  have _s48 : ¬p 84 := fun arg => h287 hm arg _s45
  have _s49 : ¬p 90 := fun arg => h347 hm arg _s45
  have _s50 : ¬p 102 := fun arg => h467 hm arg _s45
  have _s51 : ¬p 120 := fun arg => h647 hm arg _s45
  have _s52 : ¬p 144 := fun arg => h887 hm arg _s45
  have _s53 : ¬p 155 := fun arg => h1004 hm arg _s45
  have _s54 : ¬p 57 := fun arg => h61 hm arg _s44 _s46
  have _s55 : p 89 := Classical.byContradiction (fun arg => h1224 hm _s35 _s28 arg _s49 _s19 _s39)
  have _s56 : p 159 := Classical.byContradiction (fun arg => h1394 hm v2 _s31 v0 arg _s53)
  have _s57 : ¬p 14 := fun arg => h1127 hm _s54 arg
  have _s58 : p 28 := Classical.byContradiction (fun arg => h345 hm _s55 arg)
  have _s59 : p 40 := Classical.byContradiction (fun arg => h1017 hm _s56 arg)
  have _s60 : ¬p 69 := fun arg => h129 hm arg _s57
  have _s61 : ¬p 82 := fun arg => h240 hm arg _s57
  have _s62 : p 124 := Classical.byContradiction (fun arg => h1288 hm arg _s58)
  have _s63 : p 146 := Classical.byContradiction (fun arg => h895 hm arg v2 _s59)
  have _s64 : p 77 := Classical.byContradiction (fun arg => h1182 hm _s36 v0 arg _s20 _s24 _s61)
  have _s65 : p 122 := Classical.byContradiction (fun arg => h698 hm _s62 _s43 _s4 _s51 _s17 arg _s41)
  have _s66 : p 148 := Classical.byContradiction (fun arg => h923 hm _s63 v0 _s6 _s52 _s22 _s5 arg)
  have _s67 : p 24 := Classical.byContradiction (fun arg => h225 hm _s64 arg)
  have _s68 : p 32 := Classical.byContradiction (fun arg => h654 hm _s65 arg)
  have _s69 : p 36 := Classical.byContradiction (fun arg => h900 hm _s66 arg)
  have _s70 : p 98 := Classical.byContradiction (fun arg => h415 hm arg v2 _s67)
  have _s71 : p 101 := Classical.byContradiction (fun arg => h1248 hm arg _s68)
  have _s72 : p 113 := Classical.byContradiction (fun arg => h1275 hm arg _s69)
  have _s73 : p 134 := Classical.byContradiction (fun arg => h775 hm arg v2 _s69)
  have _s74 : ¬p 21 := fun arg => h1247 hm arg _s70
  have _s75 : ¬p 27 := fun arg => h1282 hm arg _s72
  have _s76 : ¬p 33 := fun arg => h1321 hm arg _s73
  have _s77 : ¬p 66 := fun arg => h135 hm arg _s74 _s47 _s25 _s60 _s37
  have _s78 : p 104 := Classical.byContradiction (fun arg => h1250 hm _s71 _s76 _s50 _s18 arg _s40)
  have _s79 : ¬p 20 := fun arg => h1145 hm _s77 arg
  have _s80 : p 26 := Classical.byContradiction (fun arg => h474 hm _s78 arg)
  have _s81 : ¬p 86 := fun arg => h294 hm arg _s79
  have _s82 : p 83 := Classical.byContradiction (fun arg => h1191 hm arg _s80)
  exact h1194 hm _s82 _s75 _s48 _s81 _s38 _s23

private theorem h1409 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : ¬p 168 := fun arg => h1400 hm arg
  have _s1 : p 8 := Classical.byContradiction (fun arg => h42 hm v0 arg)
  have _s2 : ¬p 9 := fun arg => h43 hm v0 arg
  have _s3 : p 167 := Classical.byContradiction (fun arg => h1389 hm arg _s1)
  exact h1108 hm _s3 _s2 _s0

private theorem h1410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5,-7] := by
  intro v0 v1
  have _s0 : ¬p 74 := fun arg => h1170 hm arg
  have _s1 : ¬p 54 := fun arg => h1409 hm arg
  have _s2 : ¬p 16 := fun arg => h175 hm _s0 v1 arg
  have _s3 : ¬p 59 := fun arg => h67 hm arg _s2
  have _s4 : ¬p 52 := fun arg => h36 hm arg v0
  have _s5 : ¬p 61 := fun arg => h72 hm arg v0
  have _s6 : p 7 := Classical.byContradiction (fun arg => h1408 hm arg v0 v1)
  have _s7 : ¬p 51 := fun arg => h1407 hm arg _s5 _s3
  have _s8 : ¬p 53 := fun arg => h40 hm arg _s6
  exact h1125 hm _s7 _s4 _s8 _s1

private theorem h1411 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7] := by
  intro v0
  have _s0 : ¬p 152 := fun arg => h1351 hm arg
  have _s1 : ¬p 151 := fun arg => h1350 hm arg
  have _s2 : ¬p 161 := fun arg => h1405 hm arg
  have _s3 : ¬p 165 := fun arg => h1406 hm arg
  have _s4 : ¬p 54 := fun arg => h1409 hm arg
  have _s5 : ¬p 42 := fun arg => h955 hm _s0 v0 arg
  have _s6 : p 164 := Classical.byContradiction (fun arg => h1383 hm arg v0)
  have _s7 : ¬p 163 := fun arg => h1059 hm arg _s5
  have _s8 : p 4 := Classical.byContradiction (fun arg => h1410 hm arg v0)
  have _s9 : ¬p 44 := fun arg => h952 hm _s1 _s8 arg
  have _s10 : p 160 := Classical.byContradiction (fun arg => h1375 hm arg _s8)
  have _s11 : ¬p 162 := fun arg => h1056 hm arg _s9
  have _s12 : ¬p 166 := fun arg => h1088 hm arg _s9
  have _s13 : p 5 := Classical.byContradiction (fun arg => h1061 hm _s10 arg _s2 _s11 _s7)
  have _s14 : p 7 := Classical.byContradiction (fun arg => h1090 hm _s6 arg _s3 _s12)
  have _s15 : ¬p 52 := fun arg => h37 hm arg _s13
  have _s16 : ¬p 53 := fun arg => h40 hm arg _s14
  have _s17 : ¬p 64 := fun arg => h1144 hm _s14 arg
  have _s18 : p 51 := Classical.byContradiction (fun arg => h1125 hm arg _s15 _s16 _s4)
  have _s19 : ¬p 14 := fun arg => h95 hm _s17 _s8 arg
  have _s20 : p 2 := Classical.byContradiction (fun arg => h33 hm _s18 arg)
  have _s21 : ¬p 3 := fun arg => h34 hm _s18 arg
  have _s22 : ¬p 57 := fun arg => h55 hm arg _s19
  have _s23 : p 58 := Classical.byContradiction (fun arg => h1128 hm arg _s20)
  exact h63 hm _s23 _s21 _s22

private theorem h1412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1411 hm arg
  exact h4 hm v0 _s0

private theorem h1413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1411 hm arg
  exact h39 hm v0 _s0

private theorem h1414 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1411 hm arg
  exact h96 hm v0 _s0

private theorem h1415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1411 hm arg
  exact h128 hm v0 _s0

private theorem h1416 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1411 hm arg
  exact h233 hm v0 _s0

private theorem h1417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1411 hm arg
  exact h293 hm v0 _s0

private theorem h1418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1411 hm arg
  exact h413 hm v0 _s0

private theorem h1419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1411 hm arg
  exact h473 hm v0 _s0

private theorem h1420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1411 hm arg
  exact h533 hm v0 _s0

private theorem h1421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1411 hm arg
  exact h593 hm v0 _s0

private theorem h1422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1411 hm arg
  exact h653 hm v0 _s0

private theorem h1423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1411 hm arg
  exact h713 hm v0 _s0

private theorem h1424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1411 hm arg
  exact h773 hm v0 _s0

private theorem h1425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-147] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1411 hm arg
  exact h893 hm v0 _s0

private theorem h1426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-158] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1411 hm arg
  exact h1010 hm v0 _s0

private theorem h1427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-165] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1411 hm arg
  exact h1081 hm v0 _s0

private theorem h1428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,-5] := by
  intro v0 v1
  have _s0 : ¬p 73 := fun arg => h1169 hm arg
  have _s1 : ¬p 72 := fun arg => h1168 hm arg
  have _s2 : ¬p 75 := fun arg => h1171 hm arg
  have _s3 : ¬p 65 := fun arg => h1414 hm arg
  have _s4 : ¬p 69 := fun arg => h1415 hm arg
  have _s5 : ¬p 18 := fun arg => h172 hm _s0 v1 arg
  have _s6 : ¬p 67 := fun arg => h123 hm arg _s5
  have _s7 : ¬p 62 := fun arg => h88 hm arg _s5
  have _s8 : p 61 := Classical.byContradiction (fun arg => h1132 hm arg v1)
  have _s9 : ¬p 17 := fun arg => h1134 hm arg _s8
  have _s10 : p 2 := Classical.byContradiction (fun arg => h33 hm v0 arg)
  have _s11 : ¬p 3 := fun arg => h34 hm v0 arg
  have _s12 : p 58 := Classical.byContradiction (fun arg => h1128 hm arg _s10)
  have _s13 : ¬p 20 := fun arg => h169 hm _s1 _s10 arg
  have _s14 : ¬p 15 := fun arg => h1129 hm arg _s12
  have _s15 : p 57 := Classical.byContradiction (fun arg => h63 hm _s12 _s11 arg)
  have _s16 : ¬p 66 := fun arg => h120 hm arg _s13
  have _s17 : p 14 := Classical.byContradiction (fun arg => h55 hm _s15 arg)
  have _s18 : ¬p 8 := fun arg => h178 hm _s2 arg _s17
  have _s19 : p 64 := Classical.byContradiction (fun arg => h95 hm arg v1 _s17)
  have _s20 : ¬p 70 := fun arg => h131 hm arg _s18
  have _s21 : p 63 := Classical.byContradiction (fun arg => h110 hm _s19 _s14 _s7 arg _s3)
  have _s22 : ¬p 68 := fun arg => h147 hm arg _s9 _s16 _s6 _s4 _s20
  have _s23 : p 16 := Classical.byContradiction (fun arg => h91 hm _s21 arg)
  exact h127 hm _s22 v1 _s23

private theorem h1429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15,-5] := by
  intro v0 v1
  have _s0 : ¬p 73 := fun arg => h1169 hm arg
  have _s1 : ¬p 54 := fun arg => h1409 hm arg
  have _s2 : ¬p 53 := fun arg => h1413 hm arg
  have _s3 : ¬p 65 := fun arg => h1414 hm arg
  have _s4 : ¬p 51 := fun arg => h1428 hm arg v1
  have _s5 : p 52 := Classical.byContradiction (fun arg => h1125 hm _s4 arg _s2 _s1)
  have _s6 : ¬p 5 := fun arg => h37 hm _s5 arg
  have _s7 : ¬p 18 := fun arg => h172 hm _s0 v1 arg
  have _s8 : ¬p 62 := fun arg => h88 hm arg _s7
  have _s9 : p 57 := Classical.byContradiction (fun arg => h1127 hm arg v0)
  have _s10 : p 64 := Classical.byContradiction (fun arg => h95 hm arg v1 v0)
  have _s11 : ¬p 3 := fun arg => h1130 hm arg _s9
  have _s12 : p 63 := Classical.byContradiction (fun arg => h109 hm _s10 _s6 _s8 arg _s3)
  have _s13 : ¬p 2 := fun arg => h35 hm _s4 arg _s11
  exact h90 hm _s12 _s13

private theorem h1430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : ¬p 73 := fun arg => h1169 hm arg
  have _s1 : ¬p 151 := fun arg => h1350 hm arg
  have _s2 : ¬p 53 := fun arg => h1413 hm arg
  have _s3 : ¬p 161 := fun arg => h1405 hm arg
  have _s4 : ¬p 147 := fun arg => h1360 hm arg
  have _s5 : ¬p 146 := fun arg => h1425 hm arg
  have _s6 : ¬p 143 := fun arg => h1403 hm arg
  have _s7 : ¬p 65 := fun arg => h1414 hm arg
  have _s8 : ¬p 54 := fun arg => h1409 hm arg
  have _s9 : ¬p 69 := fun arg => h1415 hm arg
  have _s10 : ¬p 134 := fun arg => h1424 hm arg
  have _s11 : ¬p 133 := fun arg => h1358 hm arg
  have _s12 : ¬p 156 := fun arg => h1404 hm arg
  have _s13 : ¬p 157 := fun arg => h1426 hm arg
  have _s14 : ¬p 80 := fun arg => h1416 hm arg
  have _s15 : ¬p 104 := fun arg => h1419 hm arg
  have _s16 : ¬p 140 := fun arg => h1359 hm arg
  have _s17 : ¬p 122 := fun arg => h1422 hm arg
  have _s18 : ¬p 119 := fun arg => h1356 hm arg
  have _s19 : p 61 := Classical.byContradiction (fun arg => h1132 hm arg v0)
  have _s20 : ¬p 18 := fun arg => h172 hm _s0 v0 arg
  have _s21 : ¬p 44 := fun arg => h952 hm _s1 v0 arg
  have _s22 : p 160 := Classical.byContradiction (fun arg => h1375 hm arg v0)
  have _s23 : ¬p 17 := fun arg => h1134 hm arg _s19
  have _s24 : ¬p 62 := fun arg => h88 hm arg _s20
  have _s25 : ¬p 67 := fun arg => h123 hm arg _s20
  have _s26 : ¬p 137 := fun arg => h825 hm arg _s21
  have _s27 : ¬p 144 := fun arg => h888 hm arg _s21
  have _s28 : ¬p 162 := fun arg => h1056 hm arg _s21
  have _s29 : ¬p 43 := fun arg => h1380 hm arg _s22
  have _s30 : ¬p 51 := fun arg => h1428 hm arg v0
  have _s31 : p 52 := Classical.byContradiction (fun arg => h1125 hm _s30 arg _s2 _s8)
  have _s32 : ¬p 5 := fun arg => h37 hm _s31 arg
  have _s33 : p 163 := Classical.byContradiction (fun arg => h1061 hm _s22 _s32 _s3 _s28 arg)
  have _s34 : p 42 := Classical.byContradiction (fun arg => h1059 hm _s33 arg)
  have _s35 : p 131 := Classical.byContradiction (fun arg => h1311 hm arg _s34)
  have _s36 : p 145 := Classical.byContradiction (fun arg => h892 hm arg v0 _s34)
  have _s37 : ¬p 33 := fun arg => h1318 hm arg _s35
  have _s38 : p 148 := Classical.byContradiction (fun arg => h916 hm _s36 _s32 _s6 _s27 _s5 _s4 arg)
  have _s39 : p 36 := Classical.byContradiction (fun arg => h900 hm _s38 arg)
  have _s40 : p 127 := Classical.byContradiction (fun arg => h712 hm arg v0 _s39)
  have _s41 : ¬p 41 := fun arg => h1302 hm arg _s40
  have _s42 : ¬p 14 := fun arg => h1429 hm arg v0
  have _s43 : ¬p 60 := fun arg => h70 hm arg _s42
  have _s44 : ¬p 64 := fun arg => h94 hm arg _s42
  have _s45 : ¬p 82 := fun arg => h240 hm arg _s42
  have _s46 : p 59 := Classical.byContradiction (fun arg => h83 hm _s19 _s32 arg _s43)
  have _s47 : ¬p 63 := fun arg => h105 hm arg _s23 _s24 _s44 _s7
  have _s48 : p 16 := Classical.byContradiction (fun arg => h67 hm _s46 arg)
  have _s49 : ¬p 2 := fun arg => h92 hm _s47 arg _s48
  have _s50 : p 68 := Classical.byContradiction (fun arg => h127 hm arg v0 _s48)
  have _s51 : ¬p 102 := fun arg => h467 hm arg _s49
  have _s52 : ¬p 120 := fun arg => h647 hm arg _s49
  have _s53 : ¬p 132 := fun arg => h767 hm arg _s49
  have _s54 : ¬p 138 := fun arg => h827 hm arg _s49
  have _s55 : ¬p 155 := fun arg => h1004 hm arg _s49
  have _s56 : ¬p 9 := fun arg => h1153 hm arg _s50
  have _s57 : ¬p 8 := fun arg => h44 hm _s8 arg _s56
  have _s58 : ¬p 70 := fun arg => h131 hm arg _s57
  have _s59 : ¬p 81 := fun arg => h236 hm arg _s57
  have _s60 : ¬p 105 := fun arg => h476 hm arg _s57
  have _s61 : ¬p 123 := fun arg => h656 hm arg _s57
  have _s62 : ¬p 135 := fun arg => h776 hm arg _s57
  have _s63 : ¬p 141 := fun arg => h836 hm arg _s57
  have _s64 : ¬p 158 := fun arg => h1013 hm arg _s57
  have _s65 : p 66 := Classical.byContradiction (fun arg => h146 hm _s50 _s32 arg _s25 _s9 _s58)
  have _s66 : p 136 := Classical.byContradiction (fun arg => h783 hm _s35 _s29 _s53 _s11 _s10 _s62 arg)
  have _s67 : ¬p 159 := fun arg => h1044 hm arg _s41 _s55 _s12 _s13 _s64
  have _s68 : p 20 := Classical.byContradiction (fun arg => h120 hm _s65 arg)
  have _s69 : p 32 := Classical.byContradiction (fun arg => h780 hm _s66 arg)
  have _s70 : ¬p 40 := fun arg => h1366 hm _s67 arg
  have _s71 : p 79 := Classical.byContradiction (fun arg => h232 hm arg v0 _s68)
  have _s72 : p 101 := Classical.byContradiction (fun arg => h1248 hm arg _s69)
  have _s73 : ¬p 139 := fun arg => h831 hm arg _s70
  have _s74 : p 77 := Classical.byContradiction (fun arg => h1180 hm _s71 _s32 arg _s14 _s59 _s45)
  have _s75 : p 103 := Classical.byContradiction (fun arg => h1250 hm _s72 _s37 _s51 arg _s15 _s60)
  have _s76 : p 24 := Classical.byContradiction (fun arg => h225 hm _s74 arg)
  have _s77 : p 28 := Classical.byContradiction (fun arg => h471 hm _s75 arg)
  have _s78 : p 112 := Classical.byContradiction (fun arg => h1264 hm arg _s76)
  have _s79 : p 91 := Classical.byContradiction (fun arg => h352 hm arg v0 _s76)
  have _s80 : p 124 := Classical.byContradiction (fun arg => h1288 hm arg _s77)
  have _s81 : ¬p 35 := fun arg => h1269 hm arg _s78
  have _s82 : ¬p 29 := fun arg => h1215 hm arg _s79
  have _s83 : ¬p 142 := fun arg => h878 hm arg _s81 _s26 _s54 _s73 _s16 _s63
  have _s84 : p 121 := Classical.byContradiction (fun arg => h698 hm _s80 _s82 _s18 _s52 arg _s17 _s61)
  have _s85 : ¬p 34 := fun arg => h1324 hm _s83 arg
  exact h651 hm _s84 _s85

private theorem h1431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1430 hm arg
  exact h3 hm v0 _s0

private theorem h1432 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1430 hm arg
  exact h36 hm v0 _s0

private theorem h1433 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1430 hm arg
  exact h72 hm v0 _s0

private theorem h1434 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1430 hm arg
  exact h93 hm v0 _s0

private theorem h1435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1430 hm arg
  exact h125 hm v0 _s0

private theorem h1436 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1430 hm arg
  exact h230 hm v0 _s0

private theorem h1437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1430 hm arg
  exact h350 hm v0 _s0

private theorem h1438 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1430 hm arg
  exact h410 hm v0 _s0

private theorem h1439 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1430 hm arg
  exact h470 hm v0 _s0

private theorem h1440 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1430 hm arg
  exact h530 hm v0 _s0

private theorem h1441 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1430 hm arg
  exact h590 hm v0 _s0

private theorem h1442 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1430 hm arg
  exact h650 hm v0 _s0

private theorem h1443 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1430 hm arg
  exact h710 hm v0 _s0

private theorem h1444 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-140] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1430 hm arg
  exact h830 hm v0 _s0

private theorem h1445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-146] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1430 hm arg
  exact h890 hm v0 _s0

private theorem h1446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-161] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1430 hm arg
  exact h1049 hm v0 _s0

private theorem h1447 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52] := by
  intro v0
  have _s0 : ¬p 52 := fun arg => h1432 hm arg
  have _s1 : ¬p 53 := fun arg => h1413 hm arg
  have _s2 : ¬p 54 := fun arg => h1409 hm arg
  exact h1125 hm v0 _s0 _s1 _s2

private theorem h1448 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 51 := Classical.byContradiction (fun arg => h1447 hm arg)
  exact h33 hm _s0 v0

private theorem h1449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 51 := Classical.byContradiction (fun arg => h1447 hm arg)
  exact h34 hm _s0 v0

private theorem h1450 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60] := by
  intro v0
  have _s0 : p 51 := Classical.byContradiction (fun arg => h1447 hm arg)
  have _s1 : ¬p 61 := fun arg => h1433 hm arg
  exact h1407 hm _s0 _s1 v0

private theorem h1451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1448 hm arg)
  exact h1128 hm v0 _s0

private theorem h1452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1448 hm arg)
  have _s1 : ¬p 72 := fun arg => h1168 hm arg
  exact h169 hm _s1 _s0 v0

private theorem h1453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [156] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1448 hm arg)
  exact h1365 hm v0 _s0

private theorem h1454 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17] := by
  intro v0
  have _s0 : p 59 := Classical.byContradiction (fun arg => h1450 hm arg)
  exact h67 hm _s0 v0

private theorem h1455 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 58 := Classical.byContradiction (fun arg => h1451 hm arg)
  exact h1129 hm v0 _s0

private theorem h1456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58] := by
  intro v0
  have _s0 : p 58 := Classical.byContradiction (fun arg => h1451 hm arg)
  have _s1 : ¬p 3 := fun arg => h1449 hm arg
  exact h63 hm _s0 _s1 v0

private theorem h1457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1452 hm arg
  exact h13 hm v0 _s0

private theorem h1458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1452 hm arg
  exact h120 hm v0 _s0

private theorem h1459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1452 hm arg
  exact h357 hm v0 _s0

private theorem h1460 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1452 hm arg
  exact h420 hm v0 _s0

private theorem h1461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : p 155 := Classical.byContradiction (fun arg => h1453 hm arg)
  exact h1371 hm v0 _s0

private theorem h1462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89] := by
  intro v0
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1454 hm arg)
  exact h1193 hm v0 _s0

private theorem h1463 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64] := by
  intro v0
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1454 hm arg)
  have _s1 : p 2 := Classical.byContradiction (fun arg => h1448 hm arg)
  exact h92 hm v0 _s1 _s0

private theorem h1464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 57 := Classical.byContradiction (fun arg => h1456 hm arg)
  exact h55 hm _s0 v0

private theorem h1465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 88 := Classical.byContradiction (fun arg => h1462 hm arg)
  exact h1198 hm v0 _s0

private theorem h1466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 63 := Classical.byContradiction (fun arg => h1463 hm arg)
  exact h1139 hm v0 _s0

private theorem h1467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63] := by
  intro v0
  have _s0 : p 63 := Classical.byContradiction (fun arg => h1463 hm arg)
  have _s1 : ¬p 3 := fun arg => h1449 hm arg
  have _s2 : ¬p 64 := fun arg => h1434 hm arg
  have _s3 : ¬p 65 := fun arg => h1414 hm arg
  exact h104 hm _s0 _s1 v0 _s2 _s3

private theorem h1468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1464 hm arg)
  have _s1 : ¬p 75 := fun arg => h1171 hm arg
  exact h178 hm _s1 v0 _s0

private theorem h1469 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1464 hm arg)
  exact h1174 hm v0 _s0

private theorem h1470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1464 hm arg)
  have _s1 : p 2 := Classical.byContradiction (fun arg => h1448 hm arg)
  exact h71 hm v0 _s1 _s0

private theorem h1471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19] := by
  intro v0
  have _s0 : p 62 := Classical.byContradiction (fun arg => h1467 hm arg)
  exact h88 hm _s0 v0

private theorem h1472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1468 hm arg
  exact h5 hm v0 _s0

private theorem h1473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1468 hm arg
  exact h131 hm v0 _s0

private theorem h1474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1468 hm arg
  exact h236 hm v0 _s0

private theorem h1475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1468 hm arg
  exact h296 hm v0 _s0

private theorem h1476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1468 hm arg
  exact h476 hm v0 _s0

private theorem h1477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1468 hm arg
  exact h536 hm v0 _s0

private theorem h1478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1468 hm arg
  exact h596 hm v0 _s0

private theorem h1479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1468 hm arg
  exact h656 hm v0 _s0

private theorem h1480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1468 hm arg
  exact h716 hm v0 _s0

private theorem h1481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-136] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1468 hm arg
  exact h776 hm v0 _s0

private theorem h1482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-142] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1468 hm arg
  exact h836 hm v0 _s0

private theorem h1483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-159] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1468 hm arg
  exact h1013 hm v0 _s0

private theorem h1484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-163] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1468 hm arg
  exact h1055 hm v0 _s0

private theorem h1485 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-168] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1468 hm arg
  exact h1102 hm v0 _s0

private theorem h1486 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : p 82 := Classical.byContradiction (fun arg => h1469 hm arg)
  exact h1179 hm v0 _s0

private theorem h1487 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78] := by
  intro v0
  have _s0 : p 82 := Classical.byContradiction (fun arg => h1469 hm arg)
  have _s1 : ¬p 15 := fun arg => h1455 hm arg
  have _s2 : ¬p 79 := fun arg => h1436 hm arg
  have _s3 : ¬p 80 := fun arg => h1416 hm arg
  have _s4 : ¬p 81 := fun arg => h1474 hm arg
  exact h1186 hm _s0 _s1 v0 _s2 _s3 _s4

private theorem h1488 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : p 60 := Classical.byContradiction (fun arg => h1470 hm arg)
  exact h1133 hm v0 _s0

private theorem h1489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95] := by
  intro v0
  have _s0 : p 18 := Classical.byContradiction (fun arg => h1471 hm arg)
  exact h1212 hm v0 _s0

private theorem h1490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68] := by
  intro v0
  have _s0 : p 18 := Classical.byContradiction (fun arg => h1471 hm arg)
  have _s1 : p 2 := Classical.byContradiction (fun arg => h1448 hm arg)
  exact h124 hm v0 _s1 _s0

private theorem h1491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 67 := Classical.byContradiction (fun arg => h1490 hm arg)
  have _s1 : ¬p 70 := fun arg => h1473 hm arg
  have _s2 : ¬p 3 := fun arg => h1449 hm arg
  have _s3 : ¬p 68 := fun arg => h1435 hm arg
  have _s4 : ¬p 69 := fun arg => h1415 hm arg
  have _s5 : ¬p 66 := fun arg => h1458 hm arg
  exact h140 hm _s0 _s2 _s5 _s3 _s4 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h1491 hm)

def words : List Profile := []

theorem decoded : (numeric data).relabel (decode 5 18) = specification 5 18 words := by rfl

theorem covered : (specification 5 18 words).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 5 18) unsat

#print axioms covered

end Green28R10.Rup05x18

