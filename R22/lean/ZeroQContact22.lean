import ZeroQEndpoints22

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21
namespace Green28R22

theorem Side.first_unit_parts {A B : Poly} {t s k a} {m P D : ℤ[X]} (H : Side A B t s k m P D)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i) (at' : a<t)
    (tr : m.coeff (k+3)= -1) (sec : m.coeff (k+2)=0) :
    (firstPart P D k).coeff a=0 ∧ (firstPart P D k).coeff (t+a)=1 ∧ (thirdPart P D k).coeff a= -2 := by
  have S:=H.real_factor
  let M:=firstPart P D k
  let N:=P^(k+2)*D
  let J:=thirdPart P D k
  have oa:=mem_units.mp au
  have pa : P.coeff a=1:=by rw [H.mask];simp [unitMask_coeff,oa]
  have f1 : (word m P D k t).coeff a=1:=by
    have h:=nonzero_sum A B S.ha S.hb (oa ▸ one_ne_zero) (S.b0 ▸ one_ne_zero)
    have one:=(S.bits a).resolve_left (by simpa using h)
    have e:=H.real_coeff a;rw [one] at e;exact_mod_cast e.symm
  have gap (j) (lt : j<a) : P.coeff j=(1:ℤ[X]).coeff j:=by
    rw [H.mask];exact mask_prefix_one S.a0 least lt j le_rfl
  have d (n : ℕ) : (P^n*D).coeff a-D.coeff a=n:=by
    have q:=power_gap P 1 D a n H.p0 (by simp) H.d0 gap
    simpa [pa,coeff_one,ap,Ne.symm ap] using q
  have z:=zero_q_row (P:=P) (D:=D) (r:=t) H.top tr sec (j:=a) (by omega)
  rw [f1] at z
  simp only [shifted,if_neg (not_le_of_gt at'),if_neg (show ¬3*t≤a by omega),mul_zero,add_zero] at z
  have m0 : M.coeff a=0:=by dsimp [M,firstPart];have :=d (k+3);have :=d (k+4);push_cast at *;omega
  have n' : N.coeff a= -1:=by dsimp [N];have :=d (k+2);have :=d (k+4);push_cast at *;omega
  have j' : J.coeff a= -2:=by dsimp [J,thirdPart];have :=d (k+1);have :=d (k+4);push_cast at *;omega
  have mid:=H.first_two tr (t+a) (by omega)
  rw [show B.coeff (t+a)=A.coeff t by simpa [add_comm] using (S.least_unit_contact au ap least).2,
    shift_at,show (P^(k+2)*D).coeff a= -1 from n'] at mid
  push_cast at mid
  exact ⟨m0,by exact_mod_cast (show ((firstPart P D k).coeff (t+a):ℝ)=1 by linarith only [mid]),j'⟩

theorem Side.paired_upper {A B : Poly} {t s k a} {m P D : ℤ[X]} (H : Side A B t s k m P D)
    (ts : t<s) (st : s<2*t) (le : t+a≤s) (recip : P=P.reverse)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (tr : m.coeff (k+3)= -1) (sec : m.coeff (k+2)=0) : -m.coeff (k+1)≤0 := by
  let S:=H.real_factor
  let M:=firstPart P D k
  let J:=thirdPart P D k
  let F:=word m P D k t
  let G:=word m P.reverse D k s
  let c:= -m.coeff (k+1)
  have same (i) : P.coeff i=P.reverse.coeff i:=congrArg (fun U:ℤ[X]=>U.coeff i) recip
  obtain ⟨ma,mt,ja⟩:=H.first_unit_parts au ap least (by omega) tr sec
  have bits:=H.front_bits ts tr sec (fun i _=>same i)
  have fill1 : F.coeff (t+a)=1:=by
    have oa:=mem_units.mp au
    have h:=nonzero_sum A B S.ha S.hb (oa ▸ one_ne_zero) (mem_fracs.mp S.first_weight.1).1
    have one:=(S.bits (t+a)).resolve_left (by simpa [add_comm] using h)
    have eq:=H.real_coeff (t+a);rw [one] at eq;exact_mod_cast eq.symm
  have sep : t+a<s:=by
    by_contra! bad
    have equal : s=t+a:=by omega
    have z:=H.zero_q_before tr sec (j:=t+a) (by omega) (by omega) (fun i _=>same i)
    rw [show (word m P D k t).coeff (t+a)=1 from fill1,
      show shifted M s (t+a)=1 by simp [equal,shifted,M,firstPart,part_zero H.p0 H.d0],shift_at,ma] at z
    have cap:=bit_bounds (H.flip (t+a))
    omega
  have fill2 : F.coeff (2*t+a)=1:=by
    have copy:=(S.least_unit_contact au ap least).2
    rw [show 2*t+a=t+(a+t) by omega];exact H.live_entry _ (copy ▸ S.fraction.1)
  have fill3 : F.coeff (3*t+a)=1:=by
    have nz:=(mem_fracs.mp (fractional_rep S (by decide : 0<2)
      (by have :=normalized_degree_ge_four S;omega) (by decide) (second_tower S au ap least 2))).1
    rw [show 3*t+a=t+(2*t+a) by omega];exact H.live_entry _ nz
  let U:=(units A).erase 0
  let E:=∑p∈U.erase a,shifted M p (2*t+a)
  have rest : 0≤E:=by
    apply sum_nonneg;intro p hp
    obtain ⟨pa,un⟩:=mem_erase.mp hp
    obtain ⟨nz,pp⟩:=mem_erase.mp un
    have :=least p pp nz
    exact shifted_nonneg_if (fun _=>(bit_bounds (bits _ (by omega))).1)
  have cut:=sum_erase_add U (fun p=>shifted M p (2*t+a)) (mem_erase.mpr ⟨ap,au⟩ : a∈U)
  change E+shifted M a (2*t+a)=∑p∈U,shifted M p (2*t+a) at cut
  have row:=H.zero_q_ordinary tr sec (j:=2*t+a) (by omega)
  change F.coeff (2*t+a)=M.coeff (2*t+a)+(∑p∈U,shifted M p (2*t+a))+shifted M t (2*t+a) at row
  rw [fill2,←cut,show shifted M a (2*t+a)=M.coeff (2*t) by simp [shifted],
    show shifted M t (2*t+a)=M.coeff (t+a) by rw [show 2*t+a=t+(t+a) by omega,shift_at],mt] at row
  have eq:=H.zero_q_agree tr sec (j:=3*t+a) (by omega) (by omega) (fun i _=>same i)
  change G.coeff (3*t+a)-F.coeff (3*t+a) = shifted M s (3*t+a)-shifted M t (3*t+a)+
    c*(shifted J (3*s) (3*t+a)-shifted J (3*t) (3*t+a)) at eq
  rw [fill3,show shifted M t (3*t+a)=M.coeff (2*t+a) by rw [show 3*t+a=t+(2*t+a) by omega,shift_at],
    show shifted J (3*s) (3*t+a)=0 by simp [shifted,show ¬3*s≤3*t+a by omega],shift_at,ja] at eq
  have first:=H.front_endpoint ts tr sec (fun i _=>same i)
  change c=1-G.coeff (3*t)+shifted M s (3*t)-M.coeff (2*t) at first
  have nz1 : 0≤shifted M s (3*t):=shifted_nonneg_if (fun _=>(bit_bounds (bits _ (by omega))).1)
  have nz2 : 0≤shifted M s (3*t+a):=shifted_nonneg_if (fun _=>(bit_bounds (bits _ (by omega))).1)
  have g1 : G.coeff (3*t)≤1:=(bit_bounds (H.flip _)).2
  have g2 : G.coeff (3*t+a)≤1:=(bit_bounds (H.flip _)).2
  change c≤0
  linarith only [row,eq,first,nz1,nz2,rest,g1,g2]

end Green28R22
