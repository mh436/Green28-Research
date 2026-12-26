import SFrame112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem chart_strict (b : Bridge U V U W) (h : Data U V W p q n d i j S)
    (hc : Heavy U c m) (short : U.natDegree<4*q+5)
    (chart : G112.Chart b p q n d i j S c) :
    ∃ l r x y z, Strict b p q n d i j S c m l r x y z := by
  have ij := h.ij
  have pq := h.cut.st
  rcases chart with ⟨al,_,_,e⟩|⟨al,ip,ex⟩
  · have ic : i<c := by
      have le : i≤c := by
        by_contra! lt
        have uc := (hc.2.2.2 c).mpr (by omega)
        exact zero_ne_one (((first_longer b h).2 c hc.1 lt).symm.trans uc)
      rcases le.eq_or_lt with eq|lt
      · subst i
        exact (no_equal b h hc al short).elim
      exact lt
    have ei : n<2*p+i := by rcases e with e|e <;> omega
    have pn := (zero_delay b h.cut h.beta al).1
    obtain ⟨w,iw,wd,uw,_⟩ := solitary b h al short
    have cm := hc.2.1
    have w1 := (hc.2.2.2 w).mp uw
    have ip := h.di
    exact ⟨j-i,q-p,n-3*p,i-(n-2*p),c-i,h,hc,al,short,by omega,by omega,by omega,
      by omega,by omega,by omega,by omega,by omega⟩
  exfalso
  rcases ex with ⟨nj,hi⟩|⟨ni,_,_,_,u⟩
  · subst c
    exact no_second b (l:=j-i) ⟨h,hc,ip,nj,by omega,al,short⟩
  rcases u with ⟨cp,ci,_⟩|⟨pc,_⟩
  · exact no_first b (l:=j-i) (r:=q-p) ⟨h,hc,ci,cp,ni,by omega,by omega,short⟩
  exact late_reduction b h hc ni al pc
end G112Audit
#check G112Audit.chart_strict
#print axioms G112Audit.chart_strict
