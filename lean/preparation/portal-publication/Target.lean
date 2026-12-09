import Mathlib

/-- For values at least two, `block v` is the index of the dyadic block containing `v`. -/
def KaselDisplacementTarget.block (v : ℕ) : ℕ := Nat.clog 2 v

open KaselDisplacementTarget

/-- The even dyadic blocks of `S_A` up to and including the horizon `4 ^ m`. -/
def KaselDisplacementTarget.SA (m : ℕ) : Finset ℕ :=
  (Finset.Icc 1 (4 ^ m)).filter (fun v => 2 ≤ block v ∧ Even (block v))

/-- The concatenation orders by stage first, then by position within that stage. -/
def KaselDisplacementTarget.lexLess (s r : ℕ → ℕ) (a b : ℕ) : Prop :=
  s a < s b ∨ (s a = s b ∧ r a < r b)

/-- A valid scheme has injective positions within each stage and forbids both AP directions. -/
def KaselDisplacementTarget.Valid (X : Finset ℕ) (s r : ℕ → ℕ) : Prop :=
  (∀ a ∈ X, ∀ b ∈ X, s a = s b → r a = r b → a = b) ∧
  ∀ x ∈ X, ∀ y ∈ X, ∀ z ∈ X, x < y → y < z → x + z = 2 * y →
    ¬ (lexLess s r x y ∧ lexLess s r y z) ∧ ¬ (lexLess s r z y ∧ lexLess s r y x)

/-- Normalization imposes nonnegative displacement at every value in the horizon. -/
def KaselDisplacementTarget.Normalized (X : Finset ℕ) (s : ℕ → ℕ) : Prop :=
  ∀ v ∈ X, block v / 2 ≤ s v

/-- The ten values over which the maximum displacement is taken. -/
def KaselDisplacementTarget.distinguished : Finset ℕ := {3, 4, 9, 10, 11, 12, 13, 14, 15, 16}

/-- Kasel's conjecture `L(m) = m - 2`, expressed by an attained upper bound and a universal lower bound. -/
def wishpool_target_prop : Prop := ∀ m : ℕ, 2 ≤ m →
  (∃ s r : ℕ → ℕ, Valid (SA m) s r ∧ Normalized (SA m) s ∧
      ∀ v ∈ distinguished, s v ≤ block v / 2 + (m - 2)) ∧
  (∀ s r : ℕ → ℕ, Valid (SA m) s r → Normalized (SA m) s →
      ∃ v ∈ distinguished, block v / 2 + (m - 2) ≤ s v)
