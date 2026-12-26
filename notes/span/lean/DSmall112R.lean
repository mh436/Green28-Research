import DReserve112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem w_account (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (t : ℕ) :
    b.h.money (q+t) + b.h.a*(b.h.B.coeff t+real_read t d b.h.B+
      real_read t (d+l) b.h.B+real_read t S b.h.B)=b.h.F.coeff (q+t) := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have a := b.h.mass (q+t)
  rw [real_four b.h (h.data.back b) dp (by omega) (by omega),
    show S-c=d+l by omega] at a
  exact a

theorem solo_w (f : Side U V U W) (hs : First p V) (hc : Heavy U c m)
    (bd : t<p+c) (mass : f.money t+f.a=f.F.coeff t) :
    f.B.coeff t=1-f.a := by
  have nn := (f.cost t).1
  have ft := (f.bf t).resolve_left (fun u => by
    rw [u,Int.cast_zero] at mass
    linarith only [nn,mass,f.raw.pos])
  rw [ft,Int.cast_one] at mass
  rw [←solo_total f hs hc bd (by linarith only [mass,f.raw.pos])]
  linarith only [mass]

theorem d_small (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : q<j) (margin : q+d<2*c) :
    b.h.B.coeff (q+d)=1-b.h.a ∧ b.h.B.coeff (2*q-c)=1-b.h.a := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  obtain ⟨ok,unit,_⟩ := d_clip b h jq margin
  have zd : b.h.b.A.coeff d=0 := high_fill b.rev ht wq wd (by omega) dp
  constructor
  · have eq := w_account b h d
    rw [bank_bit_zero b.h ht (by omega) zd,real_at _ (le_refl d),Nat.sub_self,
      b.h.raw.b,real_before _ (show d<d+l by omega),real_before _ (show d<S by omega)] at eq
    apply solo_w b.h ht h.hc (by omega)
    linarith only [eq]
  have eq := w_account b h (q-c)
  rw [bank_bit_zero b.h ht (by omega) (d_long_void b h).2,real_at _ (show d≤q-c by omega),
    unit,real_before _ (show q-c<d+l by omega),real_before _ (show q-c<S by omega),
    show q+(q-c)=2*q-c by omega] at eq
  apply solo_w b.h ht h.hc (by omega)
  linarith only [eq]
end G112Audit
#check G112Audit.w_account
#print axioms G112Audit.w_account
#check G112Audit.solo_w
#print axioms G112Audit.solo_w
#check G112Audit.d_small
#print axioms G112Audit.d_small
