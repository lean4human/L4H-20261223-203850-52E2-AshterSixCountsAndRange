import Mathlib.Data.Nat.Prime.Defs

def ashterSixPair (n p q : ℕ) : Prop :=
  p.Prime ∧ q.Prime ∧ (2 * p + 1).Prime ∧ (4 * q + 1).Prime ∧ p + q = 6 * n

open scoped Classical

noncomputable def ashterSixCount (n : ℕ) : ℕ :=
  ((List.range (6 * n + 1)).filter (fun q => decide (ashterSixPair n (6 * n - q) q))).length

def ashterSixTable : List ℕ :=
  [1,1,2,1,1,2,2,3,2,2,3,2,3,3,4,5,4,3,1,5,5,3,3,2,5,4,3,5,2,5,5,4,3,5,
   5,5,4,4,2,4,6,6,4,2,4,5,4,5,3,4,6,5,7,3,7,4,1,3,2,5,5,5,5,2,5,4,3,2,
   3,4,4,6,6,4,4,7,4,2,3,3,7,4,7,4,5,6,6]

def wishpool_target_prop : Prop :=
  (∀ i : ℕ, i < 87 → ashterSixTable[i]? = some (ashterSixCount (i + 1))) ∧
  (∀ p q : ℕ, ashterSixPair 1 p q ↔ p = 3 ∧ q = 3) ∧
  (∀ p q : ℕ, ashterSixPair 3 p q ↔ (p,q) ∈ [(11,7),(5,13)]) ∧
  (∀ n : ℕ, 0 < n → ashterSixCount n =
    (((List.range (6 * n + 1)).product (List.range (6 * n + 1))).filter
      (fun x => decide (x.1.Prime ∧ x.2.Prime ∧ x.1 + x.2 = 6 * n ∧
        (2 * x.1 + 1).Prime ∧ (4 * x.2 + 1).Prime))).length) ∧
  (∀ n : ℕ, 0 < n → n ≤ 22906492166 → ∃ p q : ℕ, ashterSixPair n p q)
