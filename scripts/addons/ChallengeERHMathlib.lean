import Mathlib

/-!
The statements of RH, GRH and ERH on Mathlib alone: the section of `Statements.lean` for
`src/Theorems/Riemann.lean`, verbatim, and the five theorems of `Challenge.lean` for it. Added by the
checker; not part of the repository.
-/

set_option linter.unusedVariables false

section
/-! ### From `src/Theorems/Riemann.lean` -/

open NumberField

namespace Statements

/-- **The Riemann hypothesis** (Riemann, 1859), as stated in Mathlib: every zero `s ≠ 1` of
`riemannZeta` other than `-2, -4, …` has real part `1 / 2`. -/
def riemannHypothesis : Prop :=
  _root_.RiemannHypothesis

/-- **The generalized Riemann hypothesis** (Piltz, 1884). Every zero of a Dirichlet L-function in
the strip `0 < Re s < 1` has real part `1 / 2`. The character need not be primitive. Nothing is
claimed on zeros with `Re s ≤ 0`, nor on the value at `s = 1 / 2`. -/
def generalizedRiemannHypothesis : Prop :=
  ∀ {N : ℕ} [NeZero N] (χ : DirichletCharacter ℂ N) {s : ℂ}
    (zero : χ.LFunction s = 0) (pos : 0 < s.re) (lt_one : s.re < 1),
    s.re = 1 / 2

/-- **The extended Riemann hypothesis.** Let `ζ` be the continuation of the Dedekind zeta function
of `K` to `ℂ \ {1}`. Every zero of `ζ` in the strip `0 < Re s < 1` has real part `1 / 2`. The
continuation exists (`exists_continuation_dedekindZeta`). -/
def extendedRiemannHypothesis : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] {ζ : ℂ → ℂ}
    (differentiable : DifferentiableOn ℂ ζ {1}ᶜ)
    (eq : ∀ s : ℂ, 1 < s.re → ζ s = dedekindZeta K s) {s : ℂ}
    (zero : ζ s = 0) (pos : 0 < s.re) (lt_one : s.re < 1),
    s.re = 1 / 2

/-- **The extended Riemann hypothesis, with the continuation.** The function `(s - 1) ζ_K(s)`
extends from `Re s > 1` to an entire function `Z` (Hecke, 1917), and every zero of `Z` with
positive real part has real part `1 / 2`. So the continuation `Z s / (s - 1)` of `ζ_K` has a
simple pole at `s = 1` and no zero on the line `Re s = 1`; Mathlib's `dedekindZeta K s` itself is
only the Dirichlet series, and a junk value where it does not converge. Nothing is claimed on zeros
with `Re s ≤ 0`. -/
def extendedRiemannHypothesis_entire : Prop :=
  ∀ (K : Type) [Field K] [NumberField K],
    ∃ Z : ℂ → ℂ, Differentiable ℂ Z ∧ (∀ s : ℂ, 1 < s.re → Z s = (s - 1) * dedekindZeta K s) ∧
      ∀ s : ℂ, 0 < s.re → Z s = 0 → s.re = 1 / 2

/-- The Dedekind zeta function of a number field extends to a holomorphic function on `ℂ \ {1}`
(Hecke, 1917), so `extendedRiemannHypothesis` applies. -/
def exists_continuation_dedekindZeta : Prop :=
  ∀ (K : Type) [Field K] [NumberField K],
    ∃ ζ : ℂ → ℂ, DifferentiableOn ℂ ζ {1}ᶜ ∧ ∀ s : ℂ, 1 < s.re → ζ s = dedekindZeta K s

end Statements
end


theorem Statements.riemannHypothesis.proof : Statements.riemannHypothesis := sorry
theorem Statements.generalizedRiemannHypothesis.proof : Statements.generalizedRiemannHypothesis :=
  sorry
theorem Statements.extendedRiemannHypothesis.proof : Statements.extendedRiemannHypothesis := sorry
theorem Statements.extendedRiemannHypothesis_entire.proof : Statements.extendedRiemannHypothesis_entire :=
  sorry
theorem Statements.exists_continuation_dedekindZeta.proof : Statements.exists_continuation_dedekindZeta :=
  sorry
