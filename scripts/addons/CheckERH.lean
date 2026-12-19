import Theorems.Riemann
import Statements

/-!
The five theorems of `src/Theorems/Riemann.lean`, taken verbatim from `Check.lean` of lsernau/abc-lean
(commit 6b1a33c), for an independent check restricted to RH, GRH and ERH. Added by the checker; not part
of the repository.
-/

theorem Statements.riemannHypothesis.proof : Statements.riemannHypothesis :=
  @Theorems.riemannHypothesis
/-- info: 'Statements.riemannHypothesis.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.riemannHypothesis.proof

theorem Statements.generalizedRiemannHypothesis.proof : Statements.generalizedRiemannHypothesis :=
  @Theorems.generalizedRiemannHypothesis
/-- info: 'Statements.generalizedRiemannHypothesis.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.generalizedRiemannHypothesis.proof

theorem Statements.extendedRiemannHypothesis.proof : Statements.extendedRiemannHypothesis :=
  @Theorems.extendedRiemannHypothesis
/-- info: 'Statements.extendedRiemannHypothesis.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.extendedRiemannHypothesis.proof

theorem Statements.extendedRiemannHypothesis_entire.proof : Statements.extendedRiemannHypothesis_entire :=
  @Theorems.extendedRiemannHypothesis_entire
/-- info: 'Statements.extendedRiemannHypothesis_entire.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.extendedRiemannHypothesis_entire.proof

theorem Statements.exists_continuation_dedekindZeta.proof : Statements.exists_continuation_dedekindZeta :=
  @Theorems.exists_continuation_dedekindZeta
/-- info: 'Statements.exists_continuation_dedekindZeta.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.exists_continuation_dedekindZeta.proof

