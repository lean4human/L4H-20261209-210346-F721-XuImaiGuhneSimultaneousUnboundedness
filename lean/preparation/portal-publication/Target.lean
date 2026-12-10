import Mathlib

open Matrix
open scoped BigOperators ComplexOrder MatrixOrder

variable {A B C : Type} [Fintype A] [DecidableEq A] [Fintype B] [DecidableEq B]
  [Fintype C] [DecidableEq C]

/-- Partial transpose in the second tensor factor. -/
def XIGClassicalization.partialTranspose {a b : Type*}
    (ρ : Matrix (a × b) (a × b) ℂ) : Matrix (a × b) (a × b) ℂ :=
  fun p q => ρ (p.1, q.2) (q.1, p.2)

/-- Trace of the positive square root of the Gram matrix. -/
noncomputable def XIGClassicalization.traceNorm {m n R : Type*} [Fintype m] [Fintype n]
    [DecidableEq n] [RCLike R] (M : Matrix m n R) : ℝ :=
  RCLike.re (CFC.sqrt (Mᴴ * M)).trace

/-- Standard positive negativity on a bipartite density matrix. -/
noncomputable def XIGClassicalization.negativity {a b : Type}
    [Fintype a] [DecidableEq a] [Fintype b] [DecidableEq b]
    (ρ : Matrix (a × b) (a × b) ℂ) : ℝ :=
  (XIGClassicalization.traceNorm (XIGClassicalization.partialTranspose ρ) - 1) / 2

/-- Eq. (4): `N_ABC = N_{AB|C} + N_{BC|A} + N_{AC|B}`, where each term transposes the single subsystem on its right. -/
noncomputable def XIGClassicalization.tripartiteNegativity (ρ : Matrix (A × B × C) (A × B × C) ℂ) : ℝ :=
  XIGClassicalization.negativity (ρ.submatrix (Equiv.prodAssoc A B C) (Equiv.prodAssoc A B C)) +
    XIGClassicalization.negativity (ρ.submatrix (Equiv.prodComm (B × C) A) (Equiv.prodComm (B × C) A)) +
    XIGClassicalization.negativity (ρ.submatrix (fun p : (A × C) × B => (p.1.1, p.2, p.1.2))
      (fun p : (A × C) × B => (p.1.1, p.2, p.1.2)))

/-- `p_i σ_i = tr_C(ρ_ABC m_i)`. -/
noncomputable def XIGClassicalization.branch
    (ρ : Matrix (A × B × C) (A × B × C) ℂ) (m : Matrix C C ℂ) :
    Matrix (A × B) (A × B) ℂ :=
  fun p q => ∑ c, ∑ c', ρ (p.1, p.2, c) (q.1, q.2, c') * m c' c

/-- Eq. (1): `Φ_C(ρ_ABC) = Σ_i p_i σ_i ⊗ τ_i`, with the register states `τ_i` on a system `E`. -/
noncomputable def XIGClassicalization.classicalize {ι E : Type} [Fintype ι]
    (ρ : Matrix (A × B × C) (A × B × C) ℂ) (m : ι → Matrix C C ℂ)
    (τ : ι → Matrix E E ℂ) : Matrix (A × B × E) (A × B × E) ℂ :=
  fun p q => ∑ i, XIGClassicalization.branch ρ (m i) (p.1, p.2.1) (q.1, q.2.1) * τ i p.2.2 q.2.2

/-- Eq. (2) with `E = N_ABC`: `Δ_E(ρ_ABC) = min_{Φ_C ∈ N_C} {E[ρ_ABC] − E[Φ_C(ρ_ABC)]}`, over every finite measurement on `C`
and every assignment of register states. -/
noncomputable def XIGClassicalization.delta (ρ : Matrix (A × B × C) (A × B × C) ℂ) : ℝ :=
  sInf {x | ∃ (k e : ℕ) (m : Fin k → Matrix C C ℂ) (τ : Fin k → Matrix (Fin e) (Fin e) ℂ),
    ((∀ i, (m i).PosSemidef) ∧ ∑ i, m i = 1) ∧
      (∀ i, (τ i).PosSemidef ∧ (τ i).trace = 1) ∧
      x = XIGClassicalization.tripartiteNegativity ρ -
         XIGClassicalization.tripartiteNegativity (XIGClassicalization.classicalize ρ m τ)}

/-- Eq. (9) with `E = N_ABC`: `Δ̃_E(ρ_ABC) = E[ρ_ABC] − E[ρ_AB ⊗ |0⟩⟨0|]`, with `ρ_AB = tr_C(ρ_ABC)`. -/
noncomputable def XIGClassicalization.deltaTilde (ρ : Matrix (A × B × Fin 2) (A × B × Fin 2) ℂ) : ℝ :=
  XIGClassicalization.tripartiteNegativity ρ -
    XIGClassicalization.tripartiteNegativity (fun p q : A × B × Fin 2 =>
      XIGClassicalization.branch ρ 1 (p.1, p.2.1) (q.1, q.2.1) * (if p.2.2 = 0 ∧ q.2.2 = 0 then 1 else 0))

/-- Section V.B, for the fixed tripartite negativity `E = N_ABC`: with `C` a qubit, both `Δ_E` and `Δ̃_E − Δ_E` are
unbounded over finite-dimensional `A`, `B` and states `ρ_ABC`. -/
def wishpool_target_prop : Prop :=
  ∀ M : ℝ, ∃ (a b : ℕ) (ρ : Matrix (Fin a × Fin b × Fin 2) (Fin a × Fin b × Fin 2) ℂ),
    (ρ.PosSemidef ∧ ρ.trace = 1) ∧
      M < XIGClassicalization.delta ρ ∧
      M < XIGClassicalization.deltaTilde ρ - XIGClassicalization.delta ρ
