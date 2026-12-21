import ColoredCarry.WalshSwitch
import ColoredCarry.OppositePoints

/-! From a third mixed difference on an actual grid to the E8 parity code
and the exclusion of complementary masks. Two levels of the first axis
are fixed. Both remaining axes have at least three levels. Positivity,
distinctness, the scalar update and the mixed difference are assumed.
No affine masks or Walsh integrality are inputs to the final theorem. -/

namespace ColoredCarry.ParityGrid
open WalshStep E8Section
open OppositePoints (Three Additive)

variable {B C : Type}

def corners (x y : B → C → ℤ) (i k : B) (j l : C) : Grid :=
  ![x i j, x i l, x k j, x k l, y i j, y i l, y k j, y k l]

/-- Two levels of a grid of scalar trajectories. -/
structure Table (B C : Type) where
  q : ℤ
  positive : 0 < q
  odd : q % 2 = 1
  x : ℕ → B → C → ℤ
  y : ℕ → B → C → ℤ
  xstep : ∀ t i j, x (t+1) i j = scalarStep q (x t i j)
  ystep : ∀ t i j, y (t+1) i j = scalarStep q (y t i j)
  pos : ∀ t i k j l u, 0 < corners (x t) (y t) i k j l u
  distinct : ∀ t i k j l, i ≠ k → j ≠ l →
    Function.Injective (corners (x t) (y t) i k j l)
  mixed : ∀ t, Additive (fun i j => x t i j - y t i j)

def balanced (z : Grid) : Prop :=
  z 0 + z 3 + z 5 + z 6 = z 1 + z 2 + z 4 + z 7

private theorem transform {z : Grid} (h : balanced z) : W z 7 = 0 := by
  have row : ∀ u, χ 7 u = ![1,-1,-1,1,-1,1,1,-1] u := by decide
  simp [W, row, Fin.sum_univ_succ]
  unfold balanced at h
  omega

private theorem counts {q : ℤ} (hq : 0 < q) (ho : q % 2 = 1)
    {z : Grid} (hp : ∀ u, 0 < z u) (hd : Function.Injective z)
    (hx : balanced z) (hy : balanced (WalshStep.step q z)) :
    balanced (fun u => z u % 2) ∧
    4 ∣ z 0 % 2 + z 1 % 2 + z 2 % 2 + z 3 % 2 + z 4 % 2 + z 5 % 2 + z 6 % 2 + z 7 % 2 := by
  let a : Fin 4 → Corner := ![0,3,5,6]
  let b : Fin 4 → Corner := ![1,2,4,7]
  have dis : ∀ i j, a i ≠ b j := by unfold a b; decide
  have h (i j) : z (a i) ≠ z (b j) := fun e => dis i j (hd e)
  have h0 : (∑ i, z (a i)) = ∑ j, z (b j) := by
    simpa [a,b,Fin.sum_univ_four,add_assoc] using
      (show z 0 + z 3 + z 5 + z 6 = z 1 + z 2 + z 4 + z 7 from hx)
  have h1 : (∑ i, scalarStep q (z (a i))) = ∑ j, scalarStep q (z (b j)) := by
    unfold balanced WalshStep.step at hy
    simp [a,b,Fin.sum_univ_four,add_assoc]
    simpa only [add_assoc] using hy
  have e := CubeParity.cube hq ho (fun i => hp (a i)) (fun i => hp (b i)) h h0 h1
  simp [a,b,Fin.sum_univ_four] at e
  dsimp [balanced]
  constructor <;> omega

private theorem remaining {a b c d e f g h : ℤ}
    (h1 : 2 ∣ a+b+e+f) (h2 : 2 ∣ a+c+e+g) (h3 : 2 ∣ c+d+g+h)
    (bal : a%2+d%2+f%2+g%2 = b%2+c%2+e%2+h%2)
    (total : 4 ∣ a%2+b%2+c%2+d%2+e%2+f%2+g%2+h%2) :
    2 ∣ a+b+c+d ∧ 2 ∣ e+f+g+h := by
  by_cases he : a%2 = e%2
  · have hf : b%2 = f%2 := by omega
    have hg : c%2 = g%2 := by omega
    have hh : d%2 = h%2 := by omega
    omega
  · have ha : a%2+e%2 = 1 := by omega
    have hf : b%2+f%2 = 1 := by omega
    have hg : c%2+g%2 = 1 := by omega
    have hh : d%2+h%2 = 1 := by omega
    omega

namespace Table

variable (G : Table B C)

def block (i k : B) (j l : C) (t : ℕ) : Grid := corners (G.x t) (G.y t) i k j l

theorem advance (i k : B) (j l : C) (t : ℕ) :
    G.block i k j l (t+1) = WalshStep.step G.q (G.block i k j l t) := by
  funext u
  fin_cases u <;> simp [block,corners,WalshStep.step,G.xstep,G.ystep]

theorem balance (t : ℕ) (i k : B) (j l : C) : balanced (G.block i k j l t) := by
  simp [balanced,block,corners]
  have h := G.mixed t i k j l
  dsimp only at h
  omega

def pairs (t : ℕ) (i : B) (j : C) : ℤ := G.x t i j % 2 + G.y t i j % 2

theorem parity (t : ℕ) {i k : B} {j l : C} (hi : i ≠ k) (hj : j ≠ l) :
    balanced (fun u => G.block i k j l t u % 2) ∧
    4 ∣ G.pairs t i j + G.pairs t i l + G.pairs t k j + G.pairs t k l := by
  have hnext := G.balance (t+1) i k j l
  rw [G.advance] at hnext
  have e := counts G.positive G.odd (G.pos t i k j l) (G.distinct t i k j l hi hj)
    (G.balance t i k j l) hnext
  refine ⟨e.1, ?_⟩
  have h := e.2
  simp [corners] at h
  unfold pairs
  omega

theorem face_row (sB : Three B) (t : ℕ) (i : B) {j l : C} (hj : j ≠ l) :
    2 ∣ G.x t i j + G.x t i l + G.y t i j + G.y t i l := by
  obtain ⟨k,hk,_⟩ := sB i i
  obtain ⟨r,ri,rk⟩ := sB i k
  have a := (G.parity t hk.symm hj).2
  have b := (G.parity t ri.symm hj).2
  have c := (G.parity t rk.symm hj).2
  unfold pairs at *
  omega

theorem face_column (sC : Three C) (t : ℕ) {i k : B} (hi : i ≠ k) (j : C) :
    2 ∣ G.x t i j + G.x t k j + G.y t i j + G.y t k j := by
  obtain ⟨l,hl,_⟩ := sC j j
  obtain ⟨r,rj,rl⟩ := sC j l
  have a := (G.parity t hi hl.symm).2
  have b := (G.parity t hi rj.symm).2
  have c := (G.parity t hi rl.symm).2
  unfold pairs at *
  omega

theorem faces (sB : Three B) (sC : Three C) (t : ℕ)
    {i k : B} {j l : C} (hi : i ≠ k) (hj : j ≠ l) : Faces (G.block i k j l t) := by
  obtain ⟨bal,total⟩ := G.parity t hi hj
  have a := G.face_row sB t i hj
  have b := G.face_column sC t hi j
  have c := G.face_row sB t k hj
  simp [balanced,block,corners] at bal
  unfold pairs at total
  obtain ⟨f,g⟩ := remaining a b c bal (by omega)
  exact ⟨f,a,b,g⟩

/-- A parity mask follows from the mixed differences at two successive times. -/
theorem profile (sB : Three B) (sC : Three C) (t : ℕ)
    {i k : B} {j l : C} (hi : i ≠ k) (hj : j ≠ l) :
    ∃ s ε, Profile 7 (G.block i k j l t) s ε := by
  obtain ⟨s,ε,he,hm⟩ := code_of_faces (G.faces sB sC t hi hj)
  exact ⟨s,ε,of_balance he hm (by decide) (transform (G.balance t i k j l))
    (transform (G.parity t hi hj).1)⟩

/-- The lattice and the transition test on any selected cube. The symbols
s, ε are *outputs*. The gaps in the last clause permit constant masks. -/
theorem trajectory (sB : Three B) (sC : Three C)
    {i k : B} {j l : C} (hi : i ≠ k) (hj : j ≠ l) :
    let z := G.block i k j l
    ∃ (s : ℕ → Corner) (ε : ℕ → ℤ), ∀ t,
      Profile 7 (z t) (s t) (ε t) ∧ D8Plus (forward (z t)) ∧
      (∀ u, 2 * v G.q (z (t+1)) u =
        2 * v G.q (z t) u - ε t * v G.q (z t) (u ^^^ s t) + unit G.q u) ∧
      (∀ u, v G.q (z t) u % 2 = if u = s t then 1 else 0) ∧
      v G.q (z t) (7 ^^^ s t) = 0 ∧ v G.q (z (t+1)) (7 ^^^ s t) = 0 ∧
      ∀ n : ℕ, (∀ r, 0 < r → r ≤ n → s (t+r) = 0) →
        s (t+(n+1)) ≠ 7 ^^^ s t ∧
        (s t ≠ 0 → s (t+(n+1)) ≠ 0 → s t ≠ s (t+(n+1)) →
          let d := v G.q (z (t+(n+1))) (WalshSwitch.fourth 7 (s t) (s (t+(n+1))))
          d ≠ 0 ∧ ∀ m : ℕ, (∀ r < m, s (t+(n+1+r)) = 0 ∨ s (t+(n+1+r)) = s t ∨
            s (t+(n+1+r)) = s (t+(n+1))) ↔ (2:ℤ)^m ∣ d) := by
  dsimp only
  choose s ε p using fun t => G.profile sB sC t hi hj
  refine ⟨s, ε, fun t => ?_⟩
  have c : Code (G.block i k j l t) := ⟨s t, ε t, (p t).polarity, (p t).mask⟩
  have pn := p (t+1)
  rw [G.advance] at pn
  have zero := second_zero G.odd (p t) pn
  refine ⟨p t, (code_map c).1, ?_, odd_coordinate G.odd (p t) pn, zero.1, ?_, ?_⟩
  · rw [G.advance]
    exact update G.odd (p t) pn
  · rw [G.advance]
    exact zero.2
  · intro n gaps
    refine ⟨?_, fun hs ht hst => ?_⟩
    · exact across_constants G.odd (fun r => G.block i k j l (t+r))
        (fun r => G.advance i k j l (t+r)) (fun r => s (t+r))
        (fun r => ε (t+r)) (fun r => p (t+r)) n gaps
    · have sw := WalshSwitch.after_switch G.odd (fun r => G.block i k j l (t+r))
        (fun r => G.advance i k j l (t+r)) (fun r => s (t+r))
        (fun r => ε (t+r)) (fun r => p (t+r)) n gaps
        (G.distinct (t+(n+1)) i k j l hi hj) hs ht hst
      exact ⟨sw.1, fun m => (sw.2 m).2⟩

#print axioms profile
#print axioms trajectory
end Table
end ColoredCarry.ParityGrid
