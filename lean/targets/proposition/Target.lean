import Mathlib

/-- Reflect the first L zero-based positions and fix the remaining positions. -/
def prefixReversalTripleCountIndex {n : ℕ} (L : ℕ) (hL : L ≤ n) (i : Fin n) : Fin n :=
  if hi : i.val < L then ⟨L - 1 - i.val, by omega⟩ else i

theorem prefixReversalTripleCountIndex_involutive {n L : ℕ} (hL : L ≤ n) :
    Function.Involutive (prefixReversalTripleCountIndex L hL) := by
  intro i
  by_cases hi : i.val < L
  · have hj : L - 1 - i.val < L := by omega
    apply Fin.ext
    simp only [prefixReversalTripleCountIndex, dif_pos hi, dif_pos hj]
    omega
  · simp only [prefixReversalTripleCountIndex, dif_neg hi]

def prefixReversalTripleCountPerm {n : ℕ} (L : ℕ) (hL : L ≤ n) : Equiv.Perm (Fin n) :=
  (prefixReversalTripleCountIndex_involutive hL).toPerm (prefixReversalTripleCountIndex L hL)

def prefixReversalTripleCountSubgroup (n m k : ℕ) (hm : m ≤ n) (hk : k ≤ n) :
    Subgroup (Equiv.Perm (Fin n)) :=
  Subgroup.closure {
    prefixReversalTripleCountPerm n le_rfl,
    prefixReversalTripleCountPerm m hm,
    prefixReversalTripleCountPerm k hk}

/-- Count the pairs (m, k) with 2 ≤ k < m < n whose reversals with the full flip generate. -/
noncomputable def prefixReversalTripleCount (n : ℕ) : ℕ :=
  Nat.card {p : Fin n × Fin n //
    2 ≤ p.2.val ∧ p.2.val < p.1.val ∧
      prefixReversalTripleCountSubgroup n p.1.val p.2.val
        (Nat.le_of_lt p.1.isLt) (Nat.le_of_lt p.2.isLt) = ⊤}

noncomputable def prefixReversalTripleCountCoefficient (q : Fin 4) : ℝ :=
  match q.val with
  | 0 => 1 / 13
  | 1 => 1 / 9
  | 2 => 1 / 10
  | _ => 1 / 7

/-- Conjecture 1 with the error bound quantified separately in each residue class. -/
def wishpool_target_prop : Prop :=
  ∀ q : Fin 4, ∃ C : ℝ, 0 ≤ C ∧ ∃ N : ℕ,
    ∀ n : ℕ, N ≤ n → n % 4 = q.val →
      |(prefixReversalTripleCount n : ℝ) -
        prefixReversalTripleCountCoefficient q * (n : ℝ) ^ 2| ≤ C * (n : ℝ)
