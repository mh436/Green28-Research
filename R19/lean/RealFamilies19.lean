import Spectrum19

noncomputable section
open Green28R18 Green28R17 Green28 Polynomial
namespace Green28R19

theorem classify_integer_rows {u w : ℝ} (alpha : Alphabet u w) {T N a c : ℤ}
    (R : IntegerRows u w T N a c) : ∃ f,Family.Matches u w f := by
  obtain ⟨nn,mp⟩:=strict_norms alpha R
  obtain ⟨W,kw⟩:=R.wrow
  obtain ⟨wj,wi⟩:=W.coords alpha.irr R.quad R.coord R.coord
  obtain ⟨X,Y,choice,E,ek⟩:=R.first
  obtain ⟨ej,ei⟩:=E.coords alpha.irr R.quad R.coord rfl
  rw [ek,mul_one] at ej ei
  have x0 : 0≤X := by rcases choice with h|h|h|h <;> omega
  have y1 : -1≤Y := by rcases choice with h|h|h|h <;> omega
  rcases gap_slope alpha R.coord with ⟨cn,ap,bl⟩|⟨cp,al,bp⟩
  · obtain ⟨r⟩:=R.urow
    have ur:=(r.coords alpha.irr R.quad R.coord (X:=0) (Y:=1) (by simp)).1
    have nn1 : N= -1:=by nlinarith only [nn,r.nj,ur,mul_nonneg (show 0≤a by omega) r.nk]
    rw [nn1] at mp ej wj wi
    have q:=R.quad;rw [nn1] at q;push_cast at q
    have su : a≤2:=by nlinarith only [ej,E.nj,y1]
    apply first_mode alpha (K:=-T) (L:=-c) (s:=a) (by omega) ap su (by omega) (by omega)
      (by push_cast;nlinarith only [q]) (by push_cast;linarith only [R.coord]) W.i W.j W.k W.ni W.nj kw
    · nlinarith only [wi]
    · nlinarith only [wj]
    · exact W.mass
  · obtain ⟨r⟩:=R.vrow
    have vr:=(r.coords alpha.irr R.quad R.coord (X:=1) (Y:=-1) (by push_cast;ring)).2
    have nt : N=T:=by nlinarith only [mp,r.ni,vr,mul_nonneg (show 0≤a+c by omega) r.nk]
    rw [←nt] at ei wi
    have ac : a=1-c:=by nlinarith only [ei,x0,E.ni,bp]
    have q:=R.quad;rw [←nt] at q
    have co:=R.coord;rw [ac] at co;push_cast at co
    rw [ac] at wj wi
    apply second_mode alpha (K:=1-N) (L:=c) (by omega) cp
      (by push_cast;nlinarith only [q]) (by nlinarith only [co]) W.j W.i W.k W.nj W.ni
    · nlinarith only [wj]
    · nlinarith only [wi]

theorem actual_families {A B : Poly} {t : ℕ} (P : Single A B t) (three : (weightValues B).card=3)
    {w : ℝ} (alpha : Alphabet (A.coeff t) w) (wt : w∈weightValues B)
    (all : ∀ x∈weightValues B,x=A.coeff t ∨ x=1-A.coeff t ∨ x=w) : ∃ f, Family.Matches (A.coeff t) w f := by
  obtain ⟨T,N,q⟩:=three_value_quadratic P three
  obtain ⟨j,_,hit⟩:=Finset.mem_image.mp wt
  obtain ⟨a,c,co⟩:=cofactor_integer_pairs P q j
  rw [hit] at co
  obtain ⟨W,_,_,_⟩:=actual_word P three alpha wt all
  exact classify_integer_rows alpha (word_integer_rows W q co)
end Green28R19
