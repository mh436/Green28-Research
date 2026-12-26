import DSmall112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem solo_integer (f : Side U V U W) (hs : First p V) (hc : Heavy U c m)
    (bd : t<p+c) (eq : f.money t=f.F.coeff t) :
    f.B.coeff t=0 ∨ f.B.coeff t=1 := by
  have cm := hc.2.1
  rw [real_full f hc,
    real_cast f hs (show t<c+p by omega),
    real_cast f hs (show t<m+p by omega),
    real_cast f hs (show t<2*m-c+p by omega),
    real_cast f hs (show t<2*m+p by omega)] at eq
  have z : f.B.coeff t=((f.F.coeff t-read t c f.b.A-read t m f.b.A-
      read t (2*m-c) f.b.A-read t (2*m) f.b.A : ℤ):ℝ) := by
    push_cast;linarith only [eq]
  have a := f.raw.bound t
  have u := f.raw.hb t
  rw [z] at a u ⊢
  norm_cast at a u ⊢
  omega

theorem d_minus (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : q<j) (margin : q+d<2*c) :
    b.h.B.coeff (n-c)=0 ∨ b.h.B.coeff (n-c)=1 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨v,z⟩ := d_long_void b h
  have a := w_account b h (q+d-c)
  rw [bank_bit_zero b.h ht (by omega) v,real_at _ (show d≤q+d-c by omega),
    show q+d-c-d=q-c by omega,bank_bit_zero b.h ht (by omega) z,
    real_before _ (show q+d-c<d+l by omega),real_before _ (show q+d-c<S by omega),
    show q+(q+d-c)=n-c by omega] at a
  apply solo_integer b.h ht h.hc (by omega)
  linarith only [a]

set_option maxHeartbeats 620000 in
theorem d_double (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : q<j) (margin : q+d<2*c) :
    b.h.B.coeff (2*q)=b.h.a^2 ∧
    b.h.B.coeff n=1-2*b.h.a*(1-b.h.a) ∧ b.h.B.coeff (n-c)=0 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨ok,unit,zl,zd,z⟩ := d_clip b h jq margin
  obtain ⟨f,g⟩ := d_small b h jq margin
  have v := w_account b h q
  rw [(b.h.b0 ht).2.2,real_at _ (show d≤q by omega),z,zd,
    real_before _ (show q<S by omega),←two_mul] at v
  have o := w_account b h (q+d)
  rw [f,real_at _ (show d≤q+d by omega),Nat.add_sub_cancel,(b.h.b0 ht).2.2,
    real_change _ (j:=q) (y:=l) (show q+d+l=q+(d+l) by omega),zl,
    real_before _ (show q+d<S by omega),show q+(q+d)=n by omega] at o
  have gt := mul_pos b.h.raw.pos (sub_pos.mpr b.h.raw.lt)
  have t := b.h.cost (2*q)
  have u := b.h.cost n
  have a : b.h.money (2*q)<1 := by linarith only [v,gt,t.2.2]
  have e : b.h.money n<1 := by linarith only [o,gt,u.2.2]
  have y := no_cash b.h ((h.hc.2.2.2 c).mpr (by omega)) (t:=n-c)
    (by rwa [show c+(n-c)=n by omega]) (d_minus b h jq margin)
  have tv := (b.h.bf (2*q)).resolve_left (fun t0 => by
    rw [t0,Int.cast_zero] at v
    linarith only [v,t.1,gt])
  have uv := (b.h.bf n).resolve_left (fun t0 => by
    rw [t0,Int.cast_zero] at o
    linarith only [o,u.1,gt])
  rw [tv,Int.cast_one,pair_total b.h ht h.hc (by omega) a,
    real_at _ (show c≤2*q by omega),g] at v
  rw [uv,Int.cast_one,pair_total b.h ht h.hc (by omega) e,
    real_at _ (show c≤n by omega),y] at o
  exact ⟨by linarith only [v],by linarith only [o],y⟩
end G112Audit
#check G112Audit.solo_integer
#print axioms G112Audit.solo_integer
#check G112Audit.d_minus
#print axioms G112Audit.d_minus
#check G112Audit.d_double
#print axioms G112Audit.d_double
