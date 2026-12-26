import IGoods112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem budget_cp (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) : b.f.B.coeff (p+c)=b.f.a ∧ b.f.B.coeff (p-c)=0 := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vi,vj,vs,wq,wd,wl,ws⟩ := lite_i b h
  obtain ⟨w,lg,pc,sr,hc,_⟩ := i_lock b h
  have uc := (h.hc.2.2.2 c).mpr (by omega)
  have zz : b.f.B.coeff c=0 := by
    have := b.f.free uc (by omega)
    linarith [b.f.raw.hb c]
  have off := (b.f.below hs (show c-i<p by omega)).1.resolve_right
    (G112.avoid b vi vp (by omega) hc (by omega))
  have eq := b.f.mass (p+c)
  rw [real_four b.f h.data.form (by omega) ij (by omega),zz,
    real_at _ (show i≤c by omega),off,real_before _ (show c<j by omega),
    real_before _ (show c<S by omega),real_heavy b.f h.hc (by omega),
    real_at _ (show c≤p+c by omega),Nat.add_sub_cancel,
    real_before _ (show p+c<m by omega),(b.f.b0 hs).2.2,
    positiveB b.f uc (show 0<b.f.B.coeff p by rw [(b.f.b0 hs).2.2];exact sub_pos.mpr b.f.raw.lt),
    Int.cast_one] at eq
  refine ⟨by linarith only [eq],(b.f.below hs (show p-c<p by omega)).1.resolve_right ?_⟩
  exact fun v => zero_ne_one ((b.f.noFull ((b.f.act_hit vp).2.trans_lt
    (show 1-b.f.a<1 by linarith [b.f.raw.pos])) v cp.le).symm.trans uc)

theorem paid_top (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) : (eqpay b.f).coeff (p+2*m)=0 ∧
    b.f.B.coeff (p+2*m)=0 ∧ b.f.B.coeff (p+(2*m-c))=0 ∧ b.f.B.coeff (p+m)=0 := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have u := budget_cp b h
  have row := real_full b.f h.hc (p+2*m)
  rw [real_at _ (show c≤p+2*m by omega),show p+2*m-c=p+(2*m-c) by omega,
    real_at _ (show m≤p+2*m by omega),show p+2*m-m=p+m by omega,
    real_at _ (show 2*m-c≤p+2*m by omega),show p+2*m-(2*m-c)=p+c by omega,u.1,
    real_at _ (show 2*m≤p+2*m by omega),Nat.add_sub_cancel,(b.f.b0 hs).2.2] at row
  have a := b.f.raw.hb (p+2*m)
  have v := b.f.raw.hb (p+(2*m-c))
  have g := b.f.raw.hb (p+m)
  have lim := (b.f.cost (p+2*m)).2.1.trans (b.f.cost (p+2*m)).2.2
  refine ⟨one_ledger b.f _ (.inl (by linarith only [a,v,g,row,lim])),?_,?_,?_⟩ <;>
     linarith only [a,v,g,row,lim]
end G112Audit
#check G112Audit.budget_cp
#print axioms G112Audit.budget_cp
#check G112Audit.paid_top
#print axioms G112Audit.paid_top
