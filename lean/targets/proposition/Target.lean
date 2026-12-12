import Mathlib

def wishpool_target_prop : Prop :=
  let k := Polynomial ℤ
  let Word (m n : ℕ) := Fin n → Fin (m + 1)
  let Chain (m n : ℕ) := Word m n →₀ k
  let crossingWeights (m : ℕ) (a b : Fin (m + 1)) :
      (Fin (m + 1) × Fin (m + 1)) →₀ k :=
    if a ≥ b then
      Finsupp.single (b, a) 1
    else
      Finsupp.single (a, b) (1 - Polynomial.X) +
        Finsupp.single (b, a) Polynomial.X
  let crossing (m n : ℕ) (j : Fin n) : Chain m (n + 1) →ₗ[k] Chain m (n + 1) :=
    Finsupp.linearCombination k (fun w : Word m (n + 1) =>
      let left := j.castSucc
      let right := j.succ
      Finsupp.linearCombination k
        (fun ab : Fin (m + 1) × Fin (m + 1) =>
          Finsupp.single (Function.update (Function.update w left ab.1) right ab.2) (1 : k))
        (crossingWeights m (w left) (w right)))
  let leftWall (m n : ℕ) : Chain m (n + 1) →ₗ[k] Chain m n :=
    Finsupp.linearCombination k (fun w : Word m (n + 1) =>
      Finsupp.single (fun j : Fin n => w j.succ) (1 : k))
  let rightWall (m n : ℕ) : Chain m (n + 1) →ₗ[k] Chain m n :=
    Finsupp.linearCombination k (fun w : Word m (n + 1) =>
      Finsupp.single (fun j : Fin n => w j.castSucc) (1 : k))
  let leftFace (m n : ℕ) (i : Fin (n + 1)) (c : Chain m (n + 1)) : Chain m n :=
    let positions := ((List.finRange n).filter (fun j => decide (j.val < i.val))).reverse
    leftWall m n (positions.foldl (fun v j => crossing m n j v) c)
  let rightFace (m n : ℕ) (i : Fin (n + 1)) (c : Chain m (n + 1)) : Chain m n :=
    let positions := (List.finRange n).filter (fun j => decide (i.val ≤ j.val))
    rightWall m n (positions.foldl (fun v j => crossing m n j v) c)
  let boundary (m n : ℕ) (c : Chain m (n + 1)) : Chain m n :=
    ∑ i : Fin (n + 1), ((-1 : k) ^ (i.val + 1)) • (leftFace m n i c - rightFace m n i c)
  let prefixSubmodule (m n : ℕ) : Submodule k (Chain m n) :=
    Finsupp.supported k k {w : Word m n | ∃ i : Fin n, i.val = 0 ∧ w i = Fin.last m}
  ∀ m : ℕ, ∃ p : ∀ n : ℕ, Chain m n →ₗ[k] prefixSubmodule m n,
    (∀ n : ℕ, (p n).comp (prefixSubmodule m n).subtype = LinearMap.id) ∧
    ∀ (n : ℕ) (c : Chain m (n + 1)),
      (p n (boundary m n c) : Chain m n) =
        boundary m n (p (n + 1) c : Chain m (n + 1))
