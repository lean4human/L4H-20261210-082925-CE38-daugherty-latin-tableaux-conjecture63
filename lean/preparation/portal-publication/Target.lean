import Mathlib

/-- The cells of a fixed left-aligned Young diagram. -/
abbrev DaughertyLatinTableaux.Cells (lam : List ℕ) := (i : Fin lam.length) × Fin lam[i]

/-- A filling assigns an integer to each cell. -/
abbrev DaughertyLatinTableaux.Filling (lam : List ℕ) :=
  DaughertyLatinTableaux.Cells lam → ℤ

/-- Rows of lengths k down to 4, followed by two rows of length 3. -/
def DaughertyLatinTableaux.shape (k : ℕ) : List ℕ :=
  ((List.range (k - 3)).map (· + 4)).reverse ++ [3, 3]

/-- The required multiplicity of each integer symbol in the conjugate type. -/
def DaughertyLatinTableaux.conjugate (lam : List ℕ) (s : ℤ) : ℕ :=
  (Finset.univ.filter (fun i : Fin lam.length => 1 ≤ s ∧ s ≤ (lam[i] : ℤ))).card

/-- No repetitions in rows or columns, with all conjugate multiplicities prescribed. -/
def DaughertyLatinTableaux.IsLatin (lam : List ℕ)
    (T : DaughertyLatinTableaux.Filling lam) : Prop :=
  (∀ i, Function.Injective (fun j => T ⟨i, j⟩)) ∧
  (∀ (i i' : Fin lam.length) (j : Fin lam[i]) (j' : Fin lam[i']),
    j.val = j'.val → T ⟨i, j⟩ = T ⟨i', j'⟩ → i = i') ∧
  (∀ s : ℤ, (Finset.univ.filter (fun c : DaughertyLatinTableaux.Cells lam => T c = s)).card =
    DaughertyLatinTableaux.conjugate lam s)

/-- The full count of fillings, with each cell in its fixed position. -/
noncomputable def DaughertyLatinTableaux.LT (k : ℕ) : ℕ :=
  Nat.card {T : DaughertyLatinTableaux.Filling (DaughertyLatinTableaux.shape k) //
    DaughertyLatinTableaux.IsLatin (DaughertyLatinTableaux.shape k) T}

/-- Counting and Constructing Latin Tableaux, Conjecture 6.3. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℤ, 5 ≤ k → DaughertyLatinTableaux.LT k.toNat = 9 * 4 ^ (k.toNat - 3)
