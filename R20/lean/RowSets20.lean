import FamilyRows19
import InteriorPartners

noncomputable section
open Finset Polynomial Green28 Green28R17 Green28R18 Green28R19
namespace Green28R20

def mark (B : Poly) (x : ℝ) : Finset ℤ := (sites B.support B.coeff x).image (fun n : ℕ => (n:ℤ))

theorem mem_mark {B : Poly} {y : ℤ} {x : ℝ} (nx : x≠0) : y∈mark B x ↔ zcoeff B y=x := by
  constructor
  · rintro hy
    obtain ⟨n,hn,rfl⟩:=mem_image.mp hy
    exact (zcoeff_nat _ _).trans (mem_filter.mp hn).2
  · intro hit
    have nn : 0≤y := by by_contra! neg;exact nx ((zcoeff_neg _ neg).symm.trans hit).symm
    have nat:=Int.toNat_of_nonneg nn
    rw [←nat,zcoeff_nat] at hit
    exact mem_image.mpr ⟨y.toNat,mem_filter.mpr ⟨mem_support_iff.mpr (hit ▸ nx),hit⟩,nat⟩

def steps {u w} (Q : Word u w) : Finset ℤ := Q.U.image (fun i : ℕ=>(i:ℤ)-Q.t)

theorem pred_mark {u w x} (Q : Word u w) {B : Poly} (hb : Q.β=zcoeff B) (nx : x≠0) (y : ℤ) :
    ((mark B x).filter (fun j=>y-j∈steps Q)).card=Q.cnt y x := by
  let pos (i : ℕ) := (Q.t:ℤ)+y-i
  have inj : Function.Injective pos := fun i j h=>by dsimp [pos] at h;omega
  have eq : (mark B x).filter (fun j=>y-j∈steps Q)=(sites Q.U (Q.slot y) x).image pos := by
    ext j
    constructor
    · intro hj
      obtain ⟨hm,hs⟩:=mem_filter.mp hj
      obtain ⟨i,hi,ei⟩:=mem_image.mp hs
      have ij : pos i=j:=by dsimp [pos];omega
      have value:= (mem_mark nx).mp hm
      exact mem_image.mpr ⟨i,mem_filter.mpr ⟨hi,by change Q.β (pos i)=x;rw [ij,hb,value]⟩,ij⟩
    · intro hj
      obtain ⟨i,hi,rfl⟩:=mem_image.mp hj
      obtain ⟨ui,hit⟩:=mem_filter.mp hi
      change Q.β (pos i)=x at hit
      rw [hb] at hit
      exact mem_filter.mpr ⟨(mem_mark nx).mpr hit,mem_image.mpr ⟨i,ui,by dsimp [pos];omega⟩⟩
  rw [eq,card_image_of_injective _ inj]
  rfl

theorem pred_pair {u w x x'} (Q : Word u w) {B : Poly} (hb : Q.β=zcoeff B)
    (nx : x≠0) (nx' : x'≠0) (diff : x≠x') (y : ℤ) :
    (((mark B x)∪mark B x').filter (fun j=>y-j∈steps Q)).card=Q.cnt y x+Q.cnt y x' := by
  rw [filter_union,card_union_of_disjoint, pred_mark Q hb nx, pred_mark Q hb nx']
  apply disjoint_left.mpr
  intro z m m'
  exact diff (((mem_mark nx).mp (mem_filter.mp m).1).symm.trans ((mem_mark nx').mp (mem_filter.mp m').1))

theorem live_of_count {u w x} (Q : Word u w) {y : ℤ} (lo : 0<x) (hi : x<1) (nz : 0<Q.cnt y x) : Q.Live y := by
  obtain ⟨i,ui,e⟩:=Q.find_cn nz
  exact Or.inr ⟨_,ui,by rw [e];exact lo,by rw [e];exact hi⟩

theorem inactive_first {A B : Poly} {t w} (P : Single A B t) (Q : Word (A.coeff t) w)
    (eu : Q.U=units A) (et : Q.t=t) {y : ℤ} (frac : zcoeff B y≠0 ∧ zcoeff B y≠1) :
    y-(t:ℤ)∉steps Q := by
  intro used
  have ny : 0≤y:=by by_contra! bad;exact frac.1 (zcoeff_neg _ bad)
  have nat:=Int.toNat_of_nonneg ny
  rw [←nat,zcoeff_nat] at frac
  obtain ⟨_,_,_,_,_,block⟩:=P.inactive_ends
  obtain ⟨i,hi,edge⟩:=mem_image.mp used
  rw [eu] at hi
  change (i:ℤ)-Q.t=y-t at edge
  rw [et] at edge
  exact (block y.toNat (mem_fracs.mpr frac)).1 (mem_fiber.mpr ⟨P.first_weight.1,i,hi,by omega⟩)

end Green28R20
