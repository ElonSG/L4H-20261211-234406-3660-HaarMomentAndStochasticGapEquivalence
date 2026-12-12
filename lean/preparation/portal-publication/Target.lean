import Mathlib

open scoped BigOperators Interval

def wishpool_target_prop : Prop := by
  classical
  let Config (n k : ℕ) := {s : Finset (Fin n) // s.card = k}
  let Quad (n k : ℕ) := Config n k × Config n k × Config n k × Config n k
  let swapConfig {n k : ℕ} (a b : Fin n) (s : Config n k) : Config n k :=
    ⟨s.val.map (Equiv.swap a b).toEmbedding, by
      simpa only [Finset.card_map] using s.property⟩
  let gateEntry {n k : ℕ} (fermionic : Bool) (a b : Fin n) (θ : ℝ)
      (s t : Config n k) : ℝ :=
    let swapped := swapConfig a b t
    if swapped = t then
      if s = t then 1 else 0
    else if s = t then
      Real.cos θ
    else if s = swapped then
      let orientedSign : ℝ := if a ∈ t.val then 1 else -1
      let between := t.val.filter (fun q => min a b < q ∧ q < max a b)
      let paritySign : ℝ := if fermionic = true ∧ between.card % 2 = 1 then -1 else 1
      orientedSign * paritySign * Real.sin θ
    else 0
  let momentGate {n k : ℕ} (fermionic : Bool) (e : Fin n × Fin n) :
      Matrix (Quad n k) (Quad n k) ℂ :=
    fun p q =>
      let integrand (θ : ℝ) : ℝ :=
        let entry := gateEntry fermionic e.1 e.2 θ
        entry p.1 q.1 * entry p.2.1 q.2.1 *
          entry p.2.2.1 q.2.2.1 * entry p.2.2.2 q.2.2.2
      Complex.ofReal
        ((∫ θ in (0 : ℝ)..(2 * Real.pi), integrand θ ∂MeasureTheory.volume) /
          (2 * Real.pi))
  let haarMoment (n k : ℕ) : Matrix (Quad n k) (Quad n k) ℂ :=
    let d : ℂ := Fintype.card (Config n k)
    let straight (p : Quad n k) : ℂ :=
      if p.1 = p.2.2.1 ∧ p.2.1 = p.2.2.2 then 1 else 0
    let crossed (p : Quad n k) : ℂ :=
      if p.1 = p.2.2.2 ∧ p.2.1 = p.2.2.1 then 1 else 0
    fun p q =>
      (straight p * straight q + crossed p * crossed q -
        (straight p * crossed q + crossed p * straight q) / d) / (d ^ 2 - 1)
  let stochasticGate {n k : ℕ} (e : Fin n × Fin n) :
      Matrix (Config n k) (Config n k) ℂ :=
    fun s t => (if s = t then 1 / 2 else 0) +
      (if s = swapConfig e.1 e.2 t then 1 / 2 else 0)
  let inversePolynomial (bound : ℕ → ℝ → Prop) : Prop :=
    ∃ (c : ℝ) (b N : ℕ), 0 < c ∧ ∀ n ≥ N, bound n (c / (n : ℝ) ^ b)
  exact
    ∀ (pattern : (n : ℕ) → List (Fin n × Fin n)) (fermionic : ℕ → Bool) (k : ℕ),
      1 ≤ k →
      (∀ n, 2 ≤ n →
        (∀ e ∈ pattern n, e.1 ≠ e.2) ∧
        (SimpleGraph.fromRel (fun a b => (a, b) ∈ pattern n)).Connected) →
      (∃ (C : ℝ) (a N : ℕ), 0 < C ∧ ∀ n ≥ N,
        ((pattern n).length : ℝ) ≤ C * (n : ℝ) ^ a) →
      (inversePolynomial (fun n gap => 2 ≤ n → k < n →
          let moment : Matrix (Quad n k) (Quad n k) ℂ :=
            ((pattern n).map (momentGate (k := k) (fermionic n))).reverse.prod
          let difference := haarMoment n k - moment
          ∀ v : Quad n k → ℂ,
            (∑ p, ‖(Matrix.mulVec difference v) p‖ ^ 2) ≤
              (Real.exp (-gap)) ^ 2 * (∑ p, ‖v p‖ ^ 2))
        ↔
        inversePolynomial (fun n gap => 2 ≤ n → k < n →
          let stochastic : Matrix (Config n k) (Config n k) ℂ :=
            ((pattern n).map (stochasticGate (k := k))).reverse.prod
          ∀ (μ : ℂ) (v : Config n k → ℂ), v ≠ 0 → (∑ s, v s) = 0 →
            Matrix.mulVec stochastic v = μ • v → ‖μ‖ ≤ 1 - gap))
