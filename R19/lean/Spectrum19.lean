import Coordinates19

noncomputable section
open Green28R18 Green28R17 Green28 Polynomial
namespace Green28R19

theorem strict_norms {u w : ℝ} (alpha : Alphabet u w) {T N a c : ℤ}
    (R : IntegerRows u w T N a c) : N<0 ∧ 0<1-T+N := by
  let M:=1-T+N
  let l:=(T:ℝ)-u
  have norm : u*l=(N:ℝ):=by dsimp [l];nlinarith only [R.quad]
  have atone : (1-u)*(1-l)=(M:ℝ):=by dsimp [M,l];push_cast;nlinarith only [R.quad]
  have nz : N≠0:=by
    intro zero
    rw [zero,Int.cast_zero] at norm
    have lz:=(mul_eq_zero.mp norm).resolve_left alpha.up.ne'
    exact alpha.irr (T:ℚ) (by push_cast;dsimp [l] at lz;linarith only [lz])
  obtain ⟨r,kr⟩:=R.wrow
  obtain ⟨q1,q2⟩:=r.coords alpha.irr R.quad R.coord R.coord
  have ni:=r.ni;have nj:=r.nj
  have isneg (Nneg : N<0) : 0<M := by
    have nr : (N:ℝ)<0:=by exact_mod_cast Nneg
    have ll : l<0:=by by_contra! h;linarith only [norm,nr,mul_nonneg alpha.up.le h]
    have val:=mul_pos (sub_pos.mpr alpha.ub) (show 0<1-l by linarith only [ll])
    exact_mod_cast (show (0:ℝ)<M by linarith only [val,atone])
  rcases gap_slope alpha R.coord with ⟨cn,ap,_⟩|⟨cp,_,bp⟩
  · have Nneg : N<0:=by
      by_contra! h
      have bad:=mul_neg_of_neg_of_pos (show c<0 by omega) (show 0<N by omega)
      have ge:=mul_le_mul_of_nonneg_left kr (show 0≤a by omega)
      nlinarith only [q1,bad,ge,ap,nj]
    exact ⟨Nneg,isneg Nneg⟩
  · have pos : 0<M:=by
      by_contra! h
      have bad:=mul_nonpos_of_nonneg_of_nonpos (show 0≤c by omega) h
      have ge:=mul_le_mul_of_nonneg_left kr (show 0≤a+c by omega)
      dsimp [M] at bad
      nlinarith only [q2,bad,ge,bp,ni]
    have pm : (0:ℝ)<M:=by exact_mod_cast pos
    have ll : l<1:=by
      by_contra! h
      have bad:=mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr alpha.ub.le) (sub_nonpos.mpr h)
      linarith only [atone,pm,bad]
    have bound:=mul_lt_mul_of_pos_left ll alpha.up
    have realN : (N:ℝ)<1:=by linarith only [norm,bound,alpha.ub]
    have intN : N<1:=by exact_mod_cast realN
    exact ⟨by omega,pos⟩

theorem first_mode {u w : ℝ} (alpha : Alphabet u w) {K L s : ℤ}
    (kp : 1≤K) (sl : 1≤s) (su : s≤2) (lp : 2≤L) (order : s≤L)
    (quad : u^2+(K:ℝ)*u=1) (coord : w=(s:ℝ)-(L:ℝ)*u)
    (i j k : ℤ) (ni : 0≤i) (nj : 0≤j) (kp' : 1≤k)
    (ei : i=1-(K-1)*L-s+(L-s)*k) (ej : j=1+L-s*k)
    (mass : u*w+(i:ℝ)*u+(j:ℝ)*(1-u)+(k:ℝ)*w=1) : ∃ f,Family.Matches u w f := by
  have up:=alpha.up;have ub:=alpha.ub;have wp:=alpha.wp
  by_cases k2 : 2≤K
  · have Kge : (2:ℝ)≤K:=by exact_mod_cast k2
    have half : u<1/2:=by nlinarith only [quad,sq_pos_of_pos up,mul_le_mul_of_nonneg_right Kge up.le]
    have sr : (s:ℝ)≤2:=by exact_mod_cast su
    have step : (s:ℝ)*u<1:=by nlinarith only [half,mul_le_mul_of_nonneg_right sr up.le]
    have lk : (L:ℝ)<(s:ℝ)*K+1:=by
      have pos:=mul_pos wp (show 0<(K:ℝ)+u by linarith only [Kge,up])
      have scale:=congrArg (fun x : ℝ=>(L:ℝ)*x) quad
      rw [coord] at pos
      dsimp only at scale
      nlinarith only [scale,pos,step]
    have li : L≤s*K:=by
      have h : L<s*K+1:=by exact_mod_cast lk
      omega
    have many : K≤k:=by
      by_contra! less
      have mul:=mul_le_mul_of_nonneg_left (show k≤K-1 by omega) (sub_nonneg.mpr order)
      have sk:=mul_le_mul_of_nonneg_left sl (show 0≤K by omega)
      nlinarith only [mul,ei,ni,sk,k2]
    have last : 0≤1+L-s*(K+1):=by
      by_cases e : k=K
      · rw [e] at ei;nlinarith only [ei,ni]
      · have ge:=mul_le_mul_of_nonneg_left (show K+1≤k by omega) (show 0≤s by omega)
        nlinarith only [ge,ej,nj]
    have se : s=1:=by nlinarith only [last,li,sl]
    rw [se] at li last coord
    have leq : L=K:=by omega
    have cast : (K.toNat:ℤ)=K:=Int.toNat_of_nonneg (by omega)
    refine ⟨.first K.toNat,by omega,?_,?_⟩
    · have count : (K.toNat:ℝ)=(K:ℝ):=by exact_mod_cast cast
      rwa [count]
    · rw [leq] at coord;push_cast at coord;nlinarith only [coord,quad]
  · have ko : K=1:=by omega
    rw [ko] at quad
    norm_num at quad
    have half : (1:ℝ)/2<u:=by
      by_contra! h
      nlinarith only [quad,mul_le_mul_of_nonneg_right h up.le,h]
    have upper : u<2/3:=by
      by_contra! h
      nlinarith only [quad,mul_le_mul_of_nonneg_right h up.le,h]
    have sg : s=2:=by
      by_contra h
      have s1 : s=1:=by omega
      rw [s1] at coord;push_cast at coord
      have lr : (2:ℝ)≤L:=by exact_mod_cast lp
      nlinarith only [wp,coord,half,mul_le_mul_of_nonneg_right lr up.le]
    have ll : L≤3:=by
      by_contra! h
      have lr : (4:ℝ)≤L:=by exact_mod_cast h
      rw [sg] at coord;push_cast at coord
      nlinarith only [wp,coord,half,mul_le_mul_of_nonneg_right lr up.le]
    have leq : L=3:=by
      by_contra h
      have l2 : L=2:=by omega
      rw [sg,l2] at coord;push_cast at coord
      have ir : (0:ℝ)≤i:=by exact_mod_cast ni
      have jr : (0:ℝ)≤j:=by exact_mod_cast nj
      have kr : (1:ℝ)≤k:=by exact_mod_cast kp'
      have limit : (1+u)*w≤1:=by
        nlinarith only [mass,mul_le_mul_of_nonneg_right kr wp.le,mul_nonneg ir up.le,mul_nonneg jr (sub_nonneg.mpr ub.le)]
      have comp : w≤u:=by
        by_contra! gt
        have prod:=mul_pos (show 0<1+u by linarith only [up]) (sub_pos.mpr gt)
        nlinarith only [quad,prod,limit]
      linarith only [comp,coord,upper]
    rw [sg,leq] at coord;push_cast at coord
    exact ⟨.golden,quad,by nlinarith only [quad,coord]⟩

theorem second_mode {u w : ℝ} (alpha : Alphabet u w) {K L : ℤ} (kp : 2≤K) (lp : 2≤L)
    (quad : u^2=((K:ℝ)-1)*(1-u)) (coord : w=1-(L:ℝ)*(1-u))
    (i j k : ℤ) (ni : 0≤i) (nj : 0≤j)
    (ei : i=1-(K-1)*L+(L-1)*k) (ej : j=L-k) : ∃ f,Family.Matches u w f := by
  have vp:=sub_pos.mpr alpha.ub
  have inv : ((K:ℝ)+u)*(1-u)=1:=by nlinarith only [quad]
  have lkr : (L:ℝ)<(K:ℝ)+u:=by
    by_contra! h
    have le:=mul_le_mul_of_nonneg_right h vp.le
    linarith only [coord,inv,alpha.wp,le]
  have li : L≤K:=by
    have limit : (L:ℝ)<(K:ℝ)+1:=by linarith only [lkr,alpha.ub]
    have e : L<K+1:=by exact_mod_cast limit
    omega
  have leq : L=K:=by
    by_contra h
    have kl : k≤K-1:=by omega
    have prod:=mul_le_mul_of_nonneg_left kl (show 0≤L-1 by omega)
    have big : 3≤K:=by omega
    nlinarith only [ei,ni,prod,big]
  have cast : (K.toNat:ℤ)=K:=Int.toNat_of_nonneg (by omega)
  refine ⟨.second K.toNat,by omega,?_,?_⟩
  · have count : (K.toNat:ℝ)=(K:ℝ):=by exact_mod_cast cast
    rwa [count]
  · rw [leq] at coord;nlinarith only [coord,inv]
end Green28R19
