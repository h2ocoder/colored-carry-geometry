import ColoredCarry.Symbolic

/-! Block identities for the scalar residue operator. We work on integer
observables modulo constants. The multiplier h represents division by 2
at the chosen ternary precision. The parameter t marks an odd branch. -/

namespace ColoredCarry.Residue

abbrev Obs := ℤ → ℤ

def Level (N : ℤ) (f : Obs) : Prop := ∀ x y, N ∣ x-y → f x = f y

def steps (h t : ℤ) : ℕ → Obs → Obs
  | 0, f => f
  | n+1, f => fun x =>
    steps h t n f (h*x) + t*(steps h t n f (h*(3*x+1)) - steps h t n f h)

def rot (h : ℤ) (n : ℕ) (f : Obs) : Obs := fun x => f (h^n*x)
def remOp (h t : ℤ) (n : ℕ) (f : Obs) : Obs := steps h t n f - rot h n f

def block (m : ℕ) := 2*3^m
def modulus (m : ℕ) := (3:ℤ)^(m+1)

theorem steps_add (h t : ℤ) (n : ℕ) (f g : Obs) :
    steps h t n (f+g) = steps h t n f + steps h t n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    funext x
    simp only [steps,ih,Pi.add_apply]
    ring

theorem steps_comp (h t : ℤ) (m n : ℕ) (f : Obs) :
    steps h t (m+n) f = steps h t n (steps h t m f) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Nat.add_succ]
    funext x
    simp only [steps,ih]

theorem preserve (h t N : ℤ) (n : ℕ) {f : Obs} (hf : Level N f) :
    Level N (steps h t n f) := by
  induction n with
  | zero => exact hf
  | succ n ih =>
    intro x y hd
    have hh := ih (h*x) (h*y) (by rw [← mul_sub]; exact dvd_mul_of_dvd_right hd _)
    have hh' := ih (h*(3*x+1)) (h*(3*y+1)) (by
      rw [← mul_sub,add_sub_add_right_eq_sub,← mul_sub]
      exact dvd_mul_of_dvd_right (dvd_mul_of_dvd_right hd _) _)
    simp only [steps,hh,hh']

theorem drops (h t N : ℤ) (n : ℕ) {f : Obs} (hf : Level (3*N) f) :
    Level N (remOp h t n f) := by
  induction n with
  | zero =>
    intro x y _
    simp [remOp,steps,rot]
  | succ n ih =>
    intro x y hd
    have hh := ih (h*x) (h*y) (by rw [← mul_sub]; exact dvd_mul_of_dvd_right hd _)
    have hh' := preserve h t _ n hf (h*(3*x+1)) (h*(3*y+1)) (by
      rw [← mul_sub,add_sub_add_right_eq_sub,← mul_sub]
      exact dvd_mul_of_dvd_right (mul_dvd_mul_left _ hd) _)
    simp only [remOp,Pi.sub_apply,rot,steps,pow_succ,mul_assoc,hh'] at hh ⊢
    omega

theorem unit_mul {x y : ℤ} (hx : ¬3 ∣ x) (hy : ¬3 ∣ y) : ¬3 ∣ x*y := by
  intro h
  have he := Int.emod_eq_zero_of_dvd h
  rw [Int.mul_emod] at he
  rcases (show x%3=1 ∨ x%3=2 by omega) with a|a <;> rw [a] at he <;> omega

theorem rem_units {h : ℤ} (hu : ¬3 ∣ h) (t : ℤ) (n : ℕ) {f g : Obs}
    (he : ∀ x, ¬3 ∣ x → f x = g x) : remOp h t n f = remOp h t n g := by
  have hh (k : ℕ) (x : ℤ) (hx : ¬3 ∣ x) : steps h t k f x = steps h t k g x := by
    induction k generalizing x with
    | zero => exact he x hx
    | succ k ih =>
      simp only [steps, ih _ (unit_mul hu hx), ih _ (unit_mul hu (by omega : ¬3 ∣ 3*x+1)), ih _ hu]
  induction n with
  | zero => funext x; simp [remOp,steps,rot]
  | succ n ih =>
    funext x
    have h₁ := congrFun ih (h*x)
    have h₂ := hh n (h*(3*x+1)) (unit_mul hu (by omega))
    have h₃ := hh n h hu
    simp only [remOp,Pi.sub_apply,steps,rot,pow_succ,mul_assoc,h₂,h₃] at h₁ ⊢
    omega

theorem power_lift {h : ℤ} (base : ∃ q : ℤ, h^2 = 1 + 3*q ∧ ¬3 ∣ q) (m : ℕ) :
    ∃ q : ℤ, h^(block m) = 1 + modulus m*q ∧ ¬3 ∣ q := by
  induction m with
  | zero => simpa [block,modulus] using base
  | succ m ih =>
    obtain ⟨q,hq,hu⟩ := ih
    have hM : modulus m = 3*3^m := by rw [modulus,pow_succ']
    refine ⟨q + 3*(3^m*q^2 + ((3:ℤ)^m)^2*q^3), ?_, by omega⟩
    rw [show block (m+1) = block m * 3 by simp [block,pow_succ,mul_assoc],
        pow_mul,hq, show modulus (m+1) = 3 * modulus m by rw [modulus,pow_succ']; rfl,hM]
    ring

def fiber (N : ℤ) (f : Obs) : Obs := fun x => f x + f (x+N) + f (x+2*N)

theorem fiber_level {N : ℤ} {f : Obs} (hf : Level (3*N) f) :
    Level N (fiber N f) := by
  have shift (x : ℤ) : fiber N f (x+N) = fiber N f x := by
    have h := hf (x+N+2*N) x ⟨1,by ring⟩
    unfold fiber
    rw [h,show x+N+N=x+2*N by ring]
    omega
  intro x y hd
  obtain ⟨k,hk⟩ := hd
  have h : fiber N f x = fiber N f (y+(k%3)*N) := by
    have he (u : ℤ) : f (x+u) = f (y+(k%3)*N+u) := by
      refine hf _ _ ⟨k/3,?_⟩
      rw [show x=y+N*k by omega, show k%3=k-3*(k/3) by omega]
      ring
    have h₀ := he 0
    simp only [add_zero] at h₀
    unfold fiber
    rw [h₀,he N,he (2*N)]
  rw [h]
  rcases (show k%3=0 ∨ k%3=1 ∨ k%3=2 by omega) with h|h|h
  · simp [h]
  · simpa [h] using shift y
  · rw [h,show y+2*N=y+N+N by ring,shift,shift]

theorem three_lifts {N q h : ℤ} {d : ℕ} {f : Obs}
    (hf : Level (3*N) f) (hN : 3 ∣ N)
    (hq : h^d = 1+N*q) (hu : ¬3 ∣ q) (x : ℤ) (hx : ¬3 ∣ x) :
    (f + rot h d f + rot h d (rot h d f)) x = fiber N f x := by
  have ht := unit_mul hu hx
  have h₂ : f (h^d * (h^d * x)) = f (x+N*(2*(q*x))) := by
    obtain ⟨l,hl⟩ := hN
    apply hf
    refine ⟨l*q^2*x,?_⟩
    rw [hq,hl]
    ring
  simp only [Pi.add_apply,rot,fiber,h₂]
  obtain ⟨k,hk⟩ : ∃ k, q*x = 1+3*k ∨ q*x = 2+3*k := ⟨(q*x)/3,by omega⟩
  rw [hq,show (1+N*q)*x = x+N*(q*x) by ring]
  rcases hk with hk|hk
  · rw [hk,hf (x+N*(1+3*k)) (x+N) ⟨k,by ring⟩,
      hf (x+N*(2*(1+3*k))) (x+2*N) ⟨2*k,by ring⟩]
  · rw [hk,hf (x+N*(2+3*k)) (x+2*N) ⟨k,by ring⟩,
      hf (x+N*(2*(2+3*k))) (x+N) ⟨1+2*k,by ring⟩]
    omega

theorem rot_id {h N : ℤ} {d : ℕ} {f : Obs}
    (hf : Level N f) {q : ℤ} (hq : h^d = 1+N*q) : rot h d f = f := by
  funext x
  exact hf _ _ ⟨q*x,by rw [hq];ring⟩

theorem rem_add (h t : ℤ) (n : ℕ) (f g : Obs) :
    remOp h t n (f+g) = remOp h t n f + remOp h t n g := by
  funext x
  simp only [remOp,steps_add,rot,Pi.add_apply,Pi.sub_apply]
  ring

theorem split (h t : ℤ) (n : ℕ) (f : Obs) :
    steps h t n f = rot h n f + remOp h t n f := by
  unfold remOp
  rw [add_sub_cancel]

theorem three_blocks {h t N : ℤ} {d : ℕ} {f : Obs}
    (hf : Level (3*N) f)
    (ih : ∀ g, Level N g → steps h t d g = g) :
    steps h t (d*3) f = rot h (d*3) f +
      remOp h t d (f + rot h d f + rot h d (rot h d f)) := by
  have hr : Level (3*N) (rot h d f) := by
    intro x y hd
    apply hf
    rw [← mul_sub]
    exact dvd_mul_of_dvd_right hd _
  have he : rot h d (rot h d (rot h d f)) = rot h (d*3) f := by
    funext x
    simp only [rot,pow_mul]
    ring_nf
  rw [show d*3 = d+d+d by omega, steps_comp,steps_comp h t d d, split h t d f,
    steps_add, ih _ (drops h t N d hf), split h t d (rot h d f), steps_add, steps_add,
    ih _ (drops h t N d hf), ih _ (drops h t N d hr), split h t d (rot h d (rot h d f)),
    he,rem_add,rem_add,show d+d+d=d*3 by omega]
  funext x
  simp only [Pi.add_apply]
  ring

/-- Exact return of the rooted (unnormalized) operator on any ternary level.
For h representing 1/2 and t = 1 this yields contraction by 2^(-block m)
on centered observations of the uniform scalar residue walk. -/
theorem block_return {h : ℤ} (hu : ¬3 ∣ h)
    (base : ∃ q : ℤ, h^2 = 1 + 3*q ∧ ¬3 ∣ q)
    (t : ℤ) (m : ℕ) (f : Obs) (hf : Level (modulus m) f) :
    steps h t (block m) f = f := by
  induction m generalizing f with
  | zero =>
    obtain ⟨q,hq,_⟩ := base
    change Level 3 f at hf
    have he (x : ℤ) := hf (h*(3*x+1)) h ⟨h*x,by ring⟩
    have hs (x : ℤ) := hf (h*(h*x)) x ⟨q*x,by rw [← mul_assoc,← sq,hq]; ring⟩
    funext x
    change steps h t 2 f x = f x
    simp only [steps,he,hs,sub_self,mul_zero,add_zero]
    rw [hf (3*x+1) 1 ⟨x,by ring⟩, hf (h*h) 1 ⟨q,by rw [← sq,hq];ring⟩]
    ring
  | succ m ih =>
    obtain ⟨q,hq,h3⟩ := power_lift base m
    obtain ⟨p,hp,_⟩ := power_lift base (m+1)
    have hm : modulus (m+1) = 3*modulus m := by unfold modulus; rw [pow_succ']
    have hd : block (m+1) = block m*3 := by simp [block,pow_succ,mul_assoc]
    have hh := hf
    rw [hm] at hh
    have hN : 3 ∣ modulus m := ⟨3^m,by rw [modulus,pow_succ']⟩
    have hs := fiber_level hh
    rw [hd,three_blocks hh ih,← hd,rot_id hf hp,
        rem_units hu t _ (three_lifts hh hN hq h3)]
    unfold remOp
    rw [ih _ hs, rot_id hs hq, sub_self,add_zero]

/-- Uncentered sum over the two formal branches, with weight t on the second. -/
def total (h t : ℤ) : ℕ → Obs → Obs
  | 0, f => f
  | n+1, f => fun x => total h t n f (h*x) + t*total h t n f (h*(3*x+1))

theorem contrast (h t : ℤ) (f : Obs) (x y : ℤ) (k : ℕ) :
    total h t k f x - total h t k f y = steps h t k f x - steps h t k f y := by
  induction k generalizing x y with
  | zero => rfl
  | succ k ih =>
    simp only [total,steps]
    conv_lhs =>
      rw [show ∀ a b c d : ℤ, (a+t*b)-(c+t*d) = (a-c)+t*(b-d) from
        fun a b c d => by ring, ih, ih]
    ring

def half (m : ℕ) : ℤ := 5+9*((3^m-1)/2)

theorem half_spec (m : ℕ) : 2*half m = 1+3*modulus m := by
  have hh : (3:ℤ)^m % 2 = 1 := by
    induction m with
    | zero => decide
    | succ m ih => rw [pow_succ]; omega
  rw [half,modulus,pow_succ]
  omega

/-- Exact return for differences of endpoint sums, at modulus 3^(m+1).
The evaluation t=1 counts paths. -/
theorem exact_contrast (m : ℕ) (t : ℤ) (f : Obs) (hf : Level (modulus m) f)
    (x y : ℤ) :
    total (half m) t (block m) f x - total (half m) t (block m) f y = f x - f y := by
  have hu : ¬3 ∣ half m := by unfold half; omega
  have hb : ∃ q : ℤ, half m ^ 2 = 1 + 3*q ∧ ¬3 ∣ q := by
    let z : ℤ := (3^m-1)/2
    refine ⟨8+3*(10*z+9*z^2), ?_, by omega⟩
    change (5+9*z)^2 = _
    ring
  rw [contrast, block_return hu hb t m f hf]

/-- A deterministic exclusion, without averaging. -/
theorem no_three_after_odd (x : ℤ) (ho : x%2 = 1) (k : ℕ) :
    ¬3 ∣ scalarOrbit 1 x (k+1) := by
  induction k with
  | zero =>
    change ¬3 ∣ scalarStep 1 x
    rw [scalarStep,ite_eq_right (by omega : x%2 ≠ 0)]
    omega
  | succ k ih =>
    rw [scalarOrbit,scalarStep]
    split <;> omega

/-- Once two distinct sites flow to the same nonreturning site in the same
number of steps, a single path cannot visit both. -/
theorem incompatible {α : Type*} (T : α → α) (x u v z : α) (k : ℕ)
    (hu : T^[k] u = z) (hv : T^[k] v = z) (hne : u ≠ v)
    (hz : ∀ n : ℕ, 0 < n → T^[n] z ≠ z) (i j : ℕ)
    (hi : T^[i] x = u) (hj : T^[j] x = v) : False := by
  have aux (a b : ℕ) (ha : T^[a] x = z) (hb : T^[b] x = z) (hlt : a < b) : False := by
    apply hz (b-a) (by omega)
    rw [← ha, ← Function.iterate_add_apply, show b-a+a=b by omega,hb,ha]
  have h₁ : T^[k+i] x = z := by rw [Function.iterate_add_apply,hi,hu]
  have h₂ : T^[k+j] x = z := by rw [Function.iterate_add_apply,hj,hv]
  rcases lt_trichotomy i j with h|h|h
  · exact aux _ _ h₁ h₂ (by omega)
  · exact hne (by rw [← hi,← hj,h])
  · exact aux _ _ h₂ h₁ (by omega)

#print axioms exact_contrast
#print axioms no_three_after_odd
#print axioms incompatible

end ColoredCarry.Residue
