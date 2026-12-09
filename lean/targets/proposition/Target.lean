import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Tactic.NormNum

/-- The normalized number of weight `2*s+2`, evaluated by the source recurrence. -/
def KimotoWakayamaEven.normalizedEven (s j : ℕ) : ℚ :=
  (Nat.rec (motive := fun _ => List ℚ × List ℚ)
    ((List.replicate (s + 1) (0 : ℚ)),
      (List.range (s + 1)).map (fun t => if t = 0 then (1 : ℚ) else 0))
    (fun (k : ℕ) (rows : List ℚ × List ℚ) =>
      if k = 0 then
        (rows.2, (List.range (s + 1)).map
          (fun t => if t = 0 then (3 / 4 : ℚ) else if t = 1 then 1 else 0))
      else
        (rows.2, (List.range (s + 1)).map (fun t =>
          (((8 * ((k + 1 : ℕ) : ℚ) ^ 2 - 8 * ((k + 1 : ℕ) : ℚ) + 3) *
              rows.2.getD t 0 - 4 * (k : ℚ) ^ 2 * rows.1.getD t 0 +
              4 * (if t = 0 then 0 else rows.2.getD (t - 1) 0)) /
            (4 * ((k + 1 : ℕ) : ℚ) ^ 2))))) j).2.getD s 0

/-- Congruence in the localization of the integers away from `p`. -/
def KimotoWakayamaEven.RatCongr (p n : ℕ) (x y : ℚ) : Prop :=
  ∃ a b : ℤ, ¬ (p : ℤ) ∣ b ∧ (x - y) * b = (p : ℚ) ^ n * a

/-- The even assertion of Conjecture 3.6, restricted to odd primes. -/
def wishpool_target_prop : Prop :=
  ∀ p : ℕ, p.Prime → p ≠ 2 → ∀ m n s : ℕ,
    0 < m → 0 < n → 0 < s → s ≤ m * p → s ≤ m * p ^ (n - 1) →
    KimotoWakayamaEven.RatCongr p n
      ((p : ℚ) ^ (2 * s * n) * KimotoWakayamaEven.normalizedEven s (m * p ^ n) /
        ((p : ℚ) ^ (2 * s) * KimotoWakayamaEven.normalizedEven s (m * p)))
      ((p : ℚ) ^ (2 * s * (n - 1)) * KimotoWakayamaEven.normalizedEven s (m * p ^ (n - 1)) /
        ((p : ℚ) ^ (2 * s) * KimotoWakayamaEven.normalizedEven s (m * p))) ∧
    ¬ KimotoWakayamaEven.RatCongr p n
      ((p : ℚ) ^ (2 * s * (n - 1)) * KimotoWakayamaEven.normalizedEven s (m * p ^ (n - 1)) /
        ((p : ℚ) ^ (2 * s) * KimotoWakayamaEven.normalizedEven s (m * p))) 0
