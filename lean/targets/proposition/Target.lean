import Mathlib

open Matrix
open scoped BigOperators Kronecker ComplexOrder MatrixOrder

/-- Trace out the left tensor factor in a product basis. -/
noncomputable def RenyiCMILocalChannel.partialTraceLeft {A B : Type*} [Fintype A]
    (joint : Matrix (A × B) (A × B) ℂ) : Matrix B B ℂ :=
  fun b d => ∑ a, joint (a, b) (a, d)

variable {A B E : Type*} [Fintype A] [DecidableEq A] [Fintype B] [DecidableEq B]
  [Fintype E] [DecidableEq E]

/-- Real matrix power through the continuous functional calculus. Since `0 ^ p = 0` for
`p ≠ 0`, negative powers are generalized inverses on the support, as in the source. -/
noncomputable def RenyiCMILocalChannel.mpow {n : Type*} [Fintype n] [DecidableEq n] (X : Matrix n n ℂ) (p : ℝ) : Matrix n n ℂ :=
  cfc (fun t : ℝ => t ^ p) X

/-- The marginal on `A E`. -/
noncomputable def RenyiCMILocalChannel.margAE (ρ : Matrix ((A × B) × E) ((A × B) × E) ℂ) : Matrix (A × E) (A × E) ℂ :=
  RenyiCMILocalChannel.partialTraceLeft (ρ.submatrix (fun x : B × (A × E) => ((x.2.1, x.1), x.2.2))
    (fun x : B × (A × E) => ((x.2.1, x.1), x.2.2)))

/-- The marginal on `E`. -/
noncomputable def RenyiCMILocalChannel.margE (ρ : Matrix ((A × B) × E) ((A × B) × E) ℂ) : Matrix E E ℂ :=
  RenyiCMILocalChannel.partialTraceLeft ρ

/-- The partial trace over `A`. -/
noncomputable def RenyiCMILocalChannel.traceA (X : Matrix ((A × B) × E) ((A × B) × E) ℂ) : Matrix (B × E) (B × E) ℂ :=
  RenyiCMILocalChannel.partialTraceLeft (X.submatrix (fun x : A × (B × E) => ((x.1, x.2.1), x.2.2))
    (fun x : A × (B × E) => ((x.1, x.2.1), x.2.2)))

/-- The identity extension `S_{AE} ⊗ 1_B`. -/
def RenyiCMILocalChannel.extAE (S : Matrix (A × E) (A × E) ℂ) : Matrix ((A × B) × E) ((A × B) × E) ℂ :=
  Matrix.of fun x y => if x.1.2 = y.1.2 then S (x.1.1, x.2) (y.1.1, y.2) else 0

/-- The identity extension `1_B ⊗ W_E`. -/
def RenyiCMILocalChannel.extE (W : Matrix E E ℂ) : Matrix (B × E) (B × E) ℂ := (1 : Matrix B B ℂ) ⊗ₖ W

/-- The Rényi conditional mutual information, equation (3.18). -/
noncomputable def RenyiCMILocalChannel.renyiCMI (α : ℝ) (ρ : Matrix ((A × B) × E) ((A × B) × E) ℂ) : ℝ :=
  α / (α - 1) * Real.log (Matrix.trace (RenyiCMILocalChannel.mpow
    (RenyiCMILocalChannel.mpow (RenyiCMILocalChannel.extE (B := B) (RenyiCMILocalChannel.margE ρ)) ((α - 1) / 2) *
      RenyiCMILocalChannel.traceA (RenyiCMILocalChannel.mpow (RenyiCMILocalChannel.extAE (B := B) (RenyiCMILocalChannel.margAE ρ)) ((1 - α) / 2) * RenyiCMILocalChannel.mpow ρ α *
        RenyiCMILocalChannel.mpow (RenyiCMILocalChannel.extAE (B := B) (RenyiCMILocalChannel.margAE ρ)) ((1 - α) / 2)) *
      RenyiCMILocalChannel.mpow (RenyiCMILocalChannel.extE (B := B) (RenyiCMILocalChannel.margE ρ)) ((α - 1) / 2)) (1 / α))).re

/-- A quantum channel on `A` with Kraus operators `K`, tensored with the identity on `B E`. -/
def RenyiCMILocalChannel.applyA {A' : Type*} [Fintype A'] [DecidableEq A'] {r : ℕ} (K : Fin r → Matrix A' A ℂ)
    (ρ : Matrix ((A × B) × E) ((A × B) × E) ℂ) : Matrix ((A' × B) × E) ((A' × B) × E) ℂ :=
  ∑ j, ((K j ⊗ₖ (1 : Matrix B B ℂ)) ⊗ₖ (1 : Matrix E E ℂ)) * ρ *
    ((K j ⊗ₖ (1 : Matrix B B ℂ)) ⊗ₖ (1 : Matrix E E ℂ))ᴴ

/-- Conjecture 1 of arXiv:1410.1443 for finite-dimensional systems and Kraus channels
(every CPTP map has a finite Kraus representation). -/
def wishpool_target_prop : Prop :=
  ∀ (dA dA' dB dE r : ℕ)
    (ρ : Matrix ((Fin dA × Fin dB) × Fin dE) ((Fin dA × Fin dB) × Fin dE) ℂ)
    (K : Fin r → Matrix (Fin dA') (Fin dA) ℂ) (α : ℝ),
    ρ.PosSemidef → ρ.trace = 1 → ∑ j, (K j)ᴴ * K j = 1 →
    ((0 < α ∧ α < 1) ∨ (1 < α ∧ α ≤ 2)) →
    RenyiCMILocalChannel.renyiCMI α (RenyiCMILocalChannel.applyA K ρ) ≤ RenyiCMILocalChannel.renyiCMI α ρ
