import TwoRows104
import Mass104
import Cap103
noncomputable section
open Polynomial Finset G103.Poly
namespace G104
variable {a : ℝ} {t m l : ℤ} {U V F : ZP} {B : RP} {p i : ℕ}

theorem np (b : Table t m l a U V F B) (c : Input a U V B)
    (f : F.coeff 0=1) (vp : V.coeff p=1) (lo : Low p V) (hp : 0<p) :
    Low p (B-liftR b.A) ∧ b.A.coeff p+t=1 ∧ B.coeff p=1-a := by
  obtain ⟨lp,pp,lq,_,_⟩ := table_order b c.u c.v f vp lo
  have eq := b.entry p
  rw [pp,lq p (by omega),Int.cast_one,Int.cast_zero,mul_zero,mul_one,add_zero] at eq
  have bound : (0:ℝ)<(b.A.coeff p:ℝ)+t ∧ (b.A.coeff p:ℝ)+t<2 :=
    by constructor <;> linarith only [c.pos,c.lt,c.hb p,c.bound p,eq]
  have hi : (0:ℤ)<b.A.coeff p+t ∧ b.A.coeff p+t<2 := by exact_mod_cast bound
  have v : b.A.coeff p+t=1 := by omega
  refine ⟨?_,v,?_⟩
  · intro i ip
    rw [coeff_sub,b.entry,lp _ ip,lq _ (by omega),lift_coeff];simp
  have hl : (b.A.coeff p:ℝ)+t=1 := by exact_mod_cast v
  linarith

theorem two_pos (b : Table t m l a U V F B) (c : Input a U V B) (ind : Indep a)
    (f : F.coeff 0=1) (vp : V.coeff p=1) (lo : Low p V) :
    0<B.coeff (p+p) := by
  apply lt_of_le_of_ne (c.hb _)
  intro z
  obtain ⟨_,_,_,q,_⟩ := table_order b c.u c.v f vp lo
  have e := b.entry (p+p)
  rw [q,Int.cast_one,mul_one,←z] at e
  have w := ind (b.A.coeff (p+p)+t*b.P.coeff (p+p)+m) (-b.P.coeff (p+p)-t) 1
    (by push_cast; linarith only [e])
  omega

theorem occupied (c : Input a U V B) (eq : act a U V * B=liftR F) (hf : Bits F)
    (pos : 0<B.coeff i) : F.coeff i=1 := by
  apply (hf _).resolve_left
  intro z
  have k := pair_le c.am c.hb 0 i
  rw [zero_add,c.a0,one_mul,eq,lift_coeff,z,Int.cast_zero] at k
  exact not_le.mpr pos k

theorem shadow (b : Table t m l a U V F B) (c : Input a U V B)
    (d : Twin t m l a U V F B p) (h : 0<B.coeff (p+p))
    (dd : Low (p+1) (U-d.R)) (lw : Low (p+1) d.W)
    (low : Low p (B-liftR b.A)) :
    ((U-d.R)*b.A).coeff (p+p)=0 ∧ (d.W*b.A).coeff (p+p)=0 := by
  have step (i : ℕ) (lt : p+1≤i) (hi : i≤p+p) (nz : b.A.coeff (p+p-i)≠0) :
      U.coeff i=0 ∧ d.R.coeff i=0 ∧ d.W.coeff i=0 := by
    have e := low (p+p-i) (by omega)
    rw [coeff_sub,sub_eq_zero,lift_coeff] at e
    have up := c.bound (p+p-i)
    have nn := c.hb (p+p-i)
    rw [e] at nn up
    norm_cast at nn up
    rw [show b.A.coeff (p+p-i)=1 by omega,Int.cast_one] at e
    exact ⟨c.block h hi (by omega) e,c.opposite d h hi (by omega) e⟩
  constructor
  · apply dd.mul_zero
    intro i lt hi ne
    by_contra nz
    obtain ⟨u,r,_⟩ := step i lt hi nz
    exact ne (by rw [coeff_sub,u,r,sub_self])
  apply lw.mul_zero
  intro i lt hi ne
  by_contra nz
  exact ne (step i lt hi nz).2.2

theorem pay (c : Input a U V B) (vp : V.coeff p=1) (lo : Low p V)
    (A : ZP) (low : Low p (B-liftR A)) (bp : B.coeff p=1-a) (ap : A.coeff p=0) :
    0≤(V*A).coeff (p+p) ∧ a*((V*A).coeff (p+p):ℝ)+a*(1-a)≤1 := by
  have non : 0≤(V*A).coeff (p+p) := by
    rw [coeff_mul]
    apply sum_nonneg
    rintro ⟨i,j⟩ hij
    have e : i+j=p+p := mem_antidiagonal.mp hij
    change 0≤ V.coeff i * A.coeff j
    by_cases ip : i<p
    · rw [lo i ip,zero_mul]
    apply mul_nonneg (by rcases c.hv i with k|k <;> omega)
    by_cases je : j=p
    · rw [je,ap]
    have h := low j (by omega)
    rw [coeff_sub,sub_eq_zero,lift_coeff] at h
    have x := c.hb j
    rw [h] at x
    exact_mod_cast x
  refine ⟨non,?_⟩
  have k := (low_lift lo).leading low
  rw [lift_coeff,vp,Int.cast_one,one_mul,coeff_sub,bp,lift_coeff,ap,Int.cast_zero,
      mul_sub,coeff_sub,show liftR V*liftR A=liftR (V*A) by simp [liftR],lift_coeff] at k
  have h := cap c.bin (p+p)
  rw [act,add_mul,mul_assoc (C a),coeff_add,coeff_C_mul] at h
  linarith only [h,congrArg (fun x : ℝ => a*x) k,pos_conv c.hu c.hb (p+p)]

theorem oriented (c : Input a U V B) (rel : a^3-t*a^2+m*a+l=0) (ind : Indep a)
    (eq : act a U V*B=liftR F) (hf : Bits F)
    (vp : V.coeff p=1) (lo : Low p V) (rp : Low p (reflect U.natDegree V)) :
    a^3+a=1 := by
  have hp : 0<p := Nat.pos_of_ne_zero (by intro z;rw [z,c.v] at vp;contradiction)
  have f : F.coeff 0=1 := by
    have x := congrArg (fun P : RP => P.coeff 0) eq
    simp only [coeff_mul_zero,c.a0,c.b,lift_coeff,one_mul] at x
    exact_mod_cast x.symm
  have mon := mono_of_bit c.hu (by intro z; have k:=c.u;rw [z,coeff_zero] at k;contradiction)
  obtain ⟨b⟩ := mkTable rel ind mon c.dv eq
  obtain ⟨d⟩ := twin rel ind c.hu c.hv hf c.u c.nv c.dv eq hp rp
  obtain ⟨low,ap,bp⟩ := np b c f vp lo hp
  have pos : 0<B.coeff p := by rw [bp];exact sub_pos.mpr c.lt
  have two := two_pos b c ind f vp lo
  have e := c.opposite d pos le_rfl hp (by rw [Nat.sub_self];exact c.b)
  have z := c.block pos le_rfl hp (by rw [Nat.sub_self];exact c.b)
  have dd := (agree c.u d.r0 f hf d.bh lo d.lw d.eq).ext (by rw [coeff_sub,z,e.1,sub_zero])
  have lw := d.lw.ext e.2
  have exp := expanded b c.u hp lo lw dd d.eq
  obtain ⟨lp,pp,_,_,a0⟩ := table_order b c.u c.v f vp lo
  have ep := exp p (by omega)
  rw [occupied c eq hf pos,(dd.right _) _ (by omega),sub_mul,coeff_sub,lo.head,vp,a0,
      (lw.right _) _ (by omega),(lo.prod lp) _ (by omega)] at ep
  have tr : t=0 ∨ t=1 := by have := d.bh p; omega
  obtain ⟨s1,s2⟩ := shadow b c d two dd lw low
  have sqr := exp (p+p) le_rfl
  rw [occupied c eq hf two,s1,sub_mul,coeff_sub,s2,lo.leading lp,vp,pp] at sqr
  have bit := d.bh (p+p)
  rcases tr with ht|ht
  · subst t
    exact force_root (n:=0) c.pos c.lt rel ind (.inl rfl) (by omega) le_rfl
      (by push_cast;nlinarith [c.lt])
  have h := pay c vp lo b.A low bp (by omega)
  exact force_root c.pos c.lt rel ind (.inr ht) (by simp only [sub_zero] at sqr;omega) h.1 h.2
end G104
