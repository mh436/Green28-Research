import Row103
import Pilot103
import EdgeE2H0
import FaceE2H0
import EdgeE2H1
import FaceE2H1
import EdgeE3H0
import FaceE3H0
import EdgeE3H1
import FaceE3H1
import EdgeD4H0
import FaceD4H0
import EdgeD4H1
import FaceD4H1
import EdgeD6H0
import FaceD6H0
import EdgeD6H1
import FaceD6H1
import EdgeD9H0
import FaceD9H0
import EdgeD9H1
import FaceD9H1
import EdgeU4H0
import FaceU4H0
import EdgeU4H1
import FaceU4H1
import EdgeU5H0
import FaceU5H0
import EdgeU5H1
import FaceU5H1
import EdgeU6H0
import FaceU6H0
import EdgeU6H1
import FaceU6H1
import FaceU7H0
import EdgeU7H1
import FaceU7H1
namespace G103.Algebra
open G103.Data
theorem passE2 {a : ℝ} (h : Root a) : Pass a true E2 :=
  pass h edge_E2_0 edge_E2_1 face_E2_0 face_E2_1

theorem passE3 {a : ℝ} (h : Root a) : Pass a true E3 :=
  pass h edge_E3_0 edge_E3_1 face_E3_0 face_E3_1

theorem passD4 {a : ℝ} (h : Root a) : Pass a true D4 :=
  pass h edge_D4_0 edge_D4_1 face_D4_0 face_D4_1

theorem passD6 {a : ℝ} (h : Root a) : Pass a true D6 :=
  pass h edge_D6_0 edge_D6_1 face_D6_0 face_D6_1

theorem passD9 {a : ℝ} (h : Root a) : Pass a true D9 :=
  pass h edge_D9_0 edge_D9_1 face_D9_0 face_D9_1

theorem passU4 {a : ℝ} (h : Root a) : Pass a false U4 :=
  pass h edge_U4_0 edge_U4_1 face_U4_0 face_U4_1

theorem passU5 {a : ℝ} (h : Root a) : Pass a false U5 :=
  pass h edge_U5_0 edge_U5_1 face_U5_0 face_U5_1

theorem passU6 {a : ℝ} (h : Root a) : Pass a false U6 :=
  pass h edge_U6_0 edge_U6_1 face_U6_0 face_U6_1

theorem passU7 {a : ℝ} (h : Root a) : Pass a false U7 :=
  pass h edge_70 edge_U7_1 face_U7_0 face_U7_1
end G103.Algebra
