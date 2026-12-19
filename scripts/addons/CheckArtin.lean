import Theorems.Artin
import Statements

/-!
The five theorems of `src/Theorems/Artin.lean`, taken verbatim from `Check.lean` of lsernau/abc-lean
(commit 6b1a33c), for an independent check restricted to Artin and Dedekind. Added by the checker; not
part of the repository.
-/

theorem Statements.artin_holomorphy.proof : Statements.artin_holomorphy :=
  @Theorems.artin_holomorphy
/-- info: 'Statements.artin_holomorphy.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.artin_holomorphy.proof

theorem Statements.artin_holomorphy_riemannHypothesis.proof : Statements.artin_holomorphy_riemannHypothesis :=
  @Theorems.artin_holomorphy_riemannHypothesis
/-- info: 'Statements.artin_holomorphy_riemannHypothesis.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.artin_holomorphy_riemannHypothesis.proof

theorem Statements.exists_isArtinEulerFactor.proof : Statements.exists_isArtinEulerFactor :=
  @Theorems.exists_isArtinEulerFactor
/-- info: 'Statements.exists_isArtinEulerFactor.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.exists_isArtinEulerFactor.proof

theorem Statements.dedekind_conjecture.proof : Statements.dedekind_conjecture :=
  @Theorems.dedekind_conjecture
/-- info: 'Statements.dedekind_conjecture.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.dedekind_conjecture.proof

theorem Statements.brauer_conjecture.proof : Statements.brauer_conjecture :=
  @Theorems.brauer_conjecture
/-- info: 'Statements.brauer_conjecture.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.brauer_conjecture.proof

