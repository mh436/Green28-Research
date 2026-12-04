import Pilot
import Pair01x01
import Pair01x02
import Pair01x03
import Pair01x04
import Pair01x05
import Pair01x06
import Pair01x07
import Pair01x08
import Pair01x09
import Pair01x10
import Pair01x11
import Pair01x12
import Pair01x13
import Pair01x14
import Pair01x15
import Pair01x16
import Pair01x17
import Pair01x18
import Pair01x19
import Pair01x20
import Pair02x02
import Pair02x03
import Pair02x04
import Pair02x05
import Pair02x06
import Pair02x07
import Pair02x08
import Pair02x09
import Pair02x10
import Pair02x11
import Pair02x12
import Pair02x13
import Pair02x14
import Pair02x15
import Pair02x16
import Pair02x17
import Pair02x18
import Pair02x19
import Pair03x03
import Pair03x04
import Pair03x05
import Pair03x06
import Pair03x07
import Pair03x08
import Pair03x09
import Pair03x10
import Pair03x11
import Pair03x12
import Pair03x13
import Pair03x14
import Pair03x15
import Pair03x16
import Pair03x17
import Pair03x18
import Pair04x04
import Pair04x05
import Pair04x06
import Pair04x07
import Pair04x08
import Pair04x09
import Pair04x10
import Pair04x11
import Pair04x12
import Pair04x13
import Pair04x14
import Pair04x15
import Pair04x16
import Pair04x17
import Pair05x05
import Pair05x06
import Pair05x07
import Pair05x08
import Pair05x09
import Pair05x10
import Pair05x11
import Pair05x12
import Pair05x13
import Pair05x14
import Pair05x15
import Pair05x16
import Pair06x06
import Pair06x07
import Pair06x08
import Pair06x09
import Pair06x10
import Pair06x11
import Pair06x12
import Pair06x13
import Pair06x14
import Pair06x15
import Pair07x07
import Pair07x08
import Pair07x09
import Pair07x10
import Pair07x11
import Pair07x12
import Pair07x14
import Pair08x08
import Pair08x09
import Pair08x10
import Pair08x11
import Pair08x12
import Pair08x13
import Pair09x09
import Pair09x10
import Pair09x11
import Pair09x12
import Pair10x10
import Pair10x11

namespace Green28R06

theorem all_sizes (m n : Nat) (positive : 0<m) (ordered : m≤n) (cap : m+n≤21) : Solves m n := by
  have ms : m=1 ∨ m=2 ∨ m=3 ∨ m=4 ∨ m=5 ∨ m=6 ∨ m=7 ∨ m=8 ∨ m=9 ∨ m=10 := by omega
  rcases ms with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · have ns : n=1 ∨ n=2 ∨ n=3 ∨ n=4 ∨ n=5 ∨ n=6 ∨ n=7 ∨ n=8 ∨ n=9 ∨ n=10 ∨ n=11 ∨ n=12 ∨ n=13 ∨ n=14 ∨ n=15 ∨ n=16 ∨ n=17 ∨ n=18 ∨ n=19 ∨ n=20 := by omega
    rcases ns with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact solves_empty Pair01x01.covered
    · exact solves_empty Pair01x02.covered
    · exact solves_empty Pair01x03.covered
    · exact solves_empty Pair01x04.covered
    · exact solves_empty Pair01x05.covered
    · exact solves_empty Pair01x06.covered
    · exact solves_empty Pair01x07.covered
    · exact solves_empty Pair01x08.covered
    · exact solves_empty Pair01x09.covered
    · exact solves_empty Pair01x10.covered
    · exact solves_empty Pair01x11.covered
    · exact solves_empty Pair01x12.covered
    · exact solves_empty Pair01x13.covered
    · exact solves_empty Pair01x14.covered
    · exact solves_empty Pair01x15.covered
    · exact solves_empty Pair01x16.covered
    · exact solves_empty Pair01x17.covered
    · exact solves_empty Pair01x18.covered
    · exact solves_empty Pair01x19.covered
    · exact solves_empty Pair01x20.covered
  · have ns : n=2 ∨ n=3 ∨ n=4 ∨ n=5 ∨ n=6 ∨ n=7 ∨ n=8 ∨ n=9 ∨ n=10 ∨ n=11 ∨ n=12 ∨ n=13 ∨ n=14 ∨ n=15 ∨ n=16 ∨ n=17 ∨ n=18 ∨ n=19 := by omega
    rcases ns with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact solves_empty Pair02x02.covered
    · exact solves_empty Pair02x03.covered
    · exact solves_empty Pair02x04.covered
    · exact solves_empty Pair02x05.covered
    · exact solves_empty Pair02x06.covered
    · exact solves_empty Pair02x07.covered
    · exact solves_empty Pair02x08.covered
    · exact solves_empty Pair02x09.covered
    · exact solves_empty Pair02x10.covered
    · exact solves_empty Pair02x11.covered
    · exact solves_empty Pair02x12.covered
    · exact solves_empty Pair02x13.covered
    · exact solves_empty Pair02x14.covered
    · exact solves_empty Pair02x15.covered
    · exact solves_empty Pair02x16.covered
    · exact solves_empty Pair02x17.covered
    · exact solves_empty Pair02x18.covered
    · exact solves_empty Pair02x19.covered
  · have ns : n=3 ∨ n=4 ∨ n=5 ∨ n=6 ∨ n=7 ∨ n=8 ∨ n=9 ∨ n=10 ∨ n=11 ∨ n=12 ∨ n=13 ∨ n=14 ∨ n=15 ∨ n=16 ∨ n=17 ∨ n=18 := by omega
    rcases ns with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact solves_empty Pair03x03.covered
    · exact solves_empty Pair03x04.covered
    · exact solves_empty Pair03x05.covered
    · exact solves_empty Pair03x06.covered
    · exact solves_empty Pair03x07.covered
    · exact solves_empty Pair03x08.covered
    · exact solves_empty Pair03x09.covered
    · exact solves_empty Pair03x10.covered
    · exact solves_empty Pair03x11.covered
    · exact solves_empty Pair03x12.covered
    · exact solves_empty Pair03x13.covered
    · exact solves_empty Pair03x14.covered
    · exact solves_empty Pair03x15.covered
    · exact solves_empty Pair03x16.covered
    · exact solves_empty Pair03x17.covered
    · exact solves_empty Pair03x18.covered
  · have ns : n=4 ∨ n=5 ∨ n=6 ∨ n=7 ∨ n=8 ∨ n=9 ∨ n=10 ∨ n=11 ∨ n=12 ∨ n=13 ∨ n=14 ∨ n=15 ∨ n=16 ∨ n=17 := by omega
    rcases ns with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact solves_empty Pair04x04.covered
    · exact solves_empty Pair04x05.covered
    · exact solves_empty Pair04x06.covered
    · exact solves_empty Pair04x07.covered
    · exact solves_empty Pair04x08.covered
    · exact solves_empty Pair04x09.covered
    · exact solves_empty Pair04x10.covered
    · exact solves_empty Pair04x11.covered
    · exact solves_empty Pair04x12.covered
    · exact solves_empty Pair04x13.covered
    · exact solves_empty Pair04x14.covered
    · exact solves_empty Pair04x15.covered
    · exact solves_empty Pair04x16.covered
    · exact solves_empty Pair04x17.covered
  · have ns : n=5 ∨ n=6 ∨ n=7 ∨ n=8 ∨ n=9 ∨ n=10 ∨ n=11 ∨ n=12 ∨ n=13 ∨ n=14 ∨ n=15 ∨ n=16 := by omega
    rcases ns with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact solves_empty Pair05x05.covered
    · exact solves_empty Pair05x06.covered
    · exact solves_empty Pair05x07.covered
    · exact solves_empty Pair05x08.covered
    · exact solves_empty Pair05x09.covered
    · exact solves_empty Pair05x10.covered
    · exact solves_empty Pair05x11.covered
    · exact solves_empty Pair05x12.covered
    · exact solves_empty Pair05x13.covered
    · exact solves_empty Pair05x14.covered
    · exact solves_empty Pair05x15.covered
    · exact solves_empty Pair05x16.covered
  · have ns : n=6 ∨ n=7 ∨ n=8 ∨ n=9 ∨ n=10 ∨ n=11 ∨ n=12 ∨ n=13 ∨ n=14 ∨ n=15 := by omega
    rcases ns with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact solves_empty Pair06x06.covered
    · exact solves_empty Pair06x07.covered
    · exact solves_empty Pair06x08.covered
    · exact solves_empty Pair06x09.covered
    · exact solves_empty Pair06x10.covered
    · exact solves_empty Pair06x11.covered
    · exact solves_empty Pair06x12.covered
    · exact solves_empty Pair06x13.covered
    · exact solves_empty Pair06x14.covered
    · exact solves_empty Pair06x15.covered
  · have ns : n=7 ∨ n=8 ∨ n=9 ∨ n=10 ∨ n=11 ∨ n=12 ∨ n=13 ∨ n=14 := by omega
    rcases ns with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact solves_empty Pair07x07.covered
    · exact solves_empty Pair07x08.covered
    · exact solves_empty Pair07x09.covered
    · exact solves_empty Pair07x10.covered
    · exact solves_empty Pair07x11.covered
    · exact solves_empty Pair07x12.covered
    · exact pilot_seven_thirteen
    · intro A B c da db
      exact normalized_fair_pair c da db profiles07x14 (excludes07x14 c da db) Pair07x14.covered
  · have ns : n=8 ∨ n=9 ∨ n=10 ∨ n=11 ∨ n=12 ∨ n=13 := by omega
    rcases ns with rfl | rfl | rfl | rfl | rfl | rfl
    · exact solves_empty Pair08x08.covered
    · exact solves_empty Pair08x09.covered
    · exact solves_empty Pair08x10.covered
    · exact solves_empty Pair08x11.covered
    · exact solves_empty Pair08x12.covered
    · exact solves_empty Pair08x13.covered
  · have ns : n=9 ∨ n=10 ∨ n=11 ∨ n=12 := by omega
    rcases ns with rfl | rfl | rfl | rfl
    · exact solves_empty Pair09x09.covered
    · exact solves_empty Pair09x10.covered
    · intro A B c da db
      exact normalized_fair_pair c da db profiles09x11 (excludes09x11 c da db) Pair09x11.covered
    · exact solves_empty Pair09x12.covered
  · have ns : n=10 ∨ n=11 := by omega
    rcases ns with rfl | rfl
    · exact solves_empty Pair10x10.covered
    · exact solves_empty Pair10x11.covered

end Green28R06
