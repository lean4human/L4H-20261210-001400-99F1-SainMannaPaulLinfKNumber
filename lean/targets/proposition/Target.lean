import Mathlib

/-- Birkhoff–James orthogonality `x ⊥_B y`. -/
def LinfKNumberTarget.BJOrth {E : Type*} [SeminormedAddCommGroup E] [NormedSpace ℝ E] (x y : E) : Prop :=
  ∀ t : ℝ, ‖x‖ ≤ ‖x + t • y‖

/-- `T` preserves Birkhoff–James orthogonality at `x`. -/
def LinfKNumberTarget.PreservesBJAt {E : Type*} [SeminormedAddCommGroup E] [NormedSpace ℝ E]
    (T : E →ₗ[ℝ] E) (x : E) : Prop :=
  ∀ y : E, LinfKNumberTarget.BJOrth x y → LinfKNumberTarget.BJOrth (T x) (T y)

/-- `T` is a scalar multiple of an isometry. -/
def LinfKNumberTarget.IsScalarMulIsometry {E : Type*} [SeminormedAddCommGroup E] [NormedSpace ℝ E]
    (T : E →ₗ[ℝ] E) : Prop :=
  ∃ c : ℝ, 0 ≤ c ∧ ∀ y : E, ‖T y‖ = c * ‖y‖

/-- Koldobsky set (K-set). -/
def LinfKNumberTarget.IsKSet {E : Type*} [SeminormedAddCommGroup E] [NormedSpace ℝ E] (A : Set E) : Prop :=
  A ⊆ Metric.sphere (0 : E) 1 ∧
    ∀ T : E →ₗ[ℝ] E, (∀ x ∈ A, LinfKNumberTarget.PreservesBJAt T x) → LinfKNumberTarget.IsScalarMulIsometry T

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    (∀ A : Set (Fin n → ℝ), A ⊆ (Metric.closedBall (0 : Fin n → ℝ) 1).extremePoints ℝ →
        (LinfKNumberTarget.IsKSet A ↔ Submodule.span ℝ A = ⊤)) ∧
    (∃ A : Finset (Fin n → ℝ), A.card = n ∧ LinfKNumberTarget.IsKSet (A : Set (Fin n → ℝ))) ∧
    (∀ A : Finset (Fin n → ℝ), LinfKNumberTarget.IsKSet (A : Set (Fin n → ℝ)) → n ≤ A.card)
