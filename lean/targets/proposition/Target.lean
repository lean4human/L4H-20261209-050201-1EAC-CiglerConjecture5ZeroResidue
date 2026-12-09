import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-- The coefficient of degree `j` in the `power`th power of the Catalan generating function,
extended by zero at negative indices. -/
def CiglerConjecture5.catalanPowerCoeff (power : ℕ) (j : ℤ) : ℚ :=
  if j < 0 then 0
  else if j = 0 then 1
  else
    (power : ℚ) / (2 * (j.toNat : ℚ) + power) *
      ((2 * j.toNat + power).choose j.toNat : ℚ)

/-- The order-`size` Hankel determinant with integer shift `shift`. -/
def CiglerConjecture5.shiftedHankel (power : ℕ) (shift : ℤ) (size : ℕ) : ℚ :=
  (Matrix.of fun i j : Fin size => catalanPowerCoeff power ((i : ℤ) + j + shift)).det

/-- Johann Cigler, arXiv:2308.07642v2, §2.1, Conjecture 5, first identity in (18). -/
def wishpool_target_prop : Prop :=
  ∀ (n k : ℕ) (m : ℤ), 1 ≤ n → 1 ≤ k → -1 ≤ m →
    let halfPower := ((k : ℤ) + m).toNat
    (-1 : ℚ) ^ (n * halfPower.choose 2) *
        CiglerConjecture5.shiftedHankel (2 * halfPower) (-m) (halfPower * n) =
      ((n : ℚ) + 1) ^ (k - 1)
