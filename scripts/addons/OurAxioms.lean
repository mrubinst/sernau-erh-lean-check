import Theorems.Riemann
import Statements
/-! Our own axiom check, independent of the repository's `Check.lean`: the axioms and types of the five
theorems of `src/Theorems/Riemann.lean` and of the `Statements.*.proof` wrappers. -/
#print axioms Theorems.riemannHypothesis
#print axioms Theorems.generalizedRiemannHypothesis
#print axioms Theorems.extendedRiemannHypothesis
#print axioms Theorems.extendedRiemannHypothesis_entire
#print axioms Theorems.exists_continuation_dedekindZeta
#check @Theorems.riemannHypothesis
#check @Theorems.generalizedRiemannHypothesis
#check @Theorems.extendedRiemannHypothesis
#check @Theorems.extendedRiemannHypothesis_entire
#check @Theorems.exists_continuation_dedekindZeta
#print Statements.extendedRiemannHypothesis
#print Statements.extendedRiemannHypothesis_entire
