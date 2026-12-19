import Theorems.Abc
import Theorems.AbcNumberField
import Theorems.AbcManyTerms
import Statements

/-!
The theorems of `src/Theorems/Abc.lean`, `AbcNumberField.lean` and `AbcManyTerms.lean`, taken verbatim
from `Check.lean` of lsernau/abc-lean (commit 6b1a33c), for an independent check restricted to abc. Added by
the checker; not part of the repository.
-/

theorem Statements.abc.proof : Statements.abc := @Theorems.abc
/-- info: 'Statements.abc.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.abc.proof

theorem Statements.abc_explicit.proof : Statements.abc_explicit := @Theorems.abc_explicit
/-- info: 'Statements.abc_explicit.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.abc_explicit.proof

theorem Statements.abc_finite.proof : Statements.abc_finite := @Theorems.abc_finite
/-- info: 'Statements.abc_finite.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.abc_finite.proof

theorem Statements.abc_int.proof : Statements.abc_int := @Theorems.abc_int
/-- info: 'Statements.abc_int.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.abc_int.proof

theorem Statements.abc_numberField.proof : Statements.abc_numberField := @Theorems.abc_numberField
/-- info: 'Statements.abc_numberField.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.abc_numberField.proof

theorem Statements.abc_numberField_of_finrank_le.proof : Statements.abc_numberField_of_finrank_le :=
  @Theorems.abc_numberField_of_finrank_le
/-- info: 'Statements.abc_numberField_of_finrank_le.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.abc_numberField_of_finrank_le.proof

theorem Statements.abc_numberField_explicit.proof : Statements.abc_numberField_explicit :=
  @Theorems.abc_numberField_explicit
/-- info: 'Statements.abc_numberField_explicit.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.abc_numberField_explicit.proof

theorem Statements.abc_numberField_relative.proof : Statements.abc_numberField_relative :=
  @Theorems.abc_numberField_relative
/-- info: 'Statements.abc_numberField_relative.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.abc_numberField_relative.proof

theorem Statements.abc_numberField_all_degrees.proof : Statements.abc_numberField_all_degrees :=
  @Theorems.abc_numberField_all_degrees
/-- info: 'Statements.abc_numberField_all_degrees.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.abc_numberField_all_degrees.proof

theorem Statements.abc_numberField_all_degrees_two.proof : Statements.abc_numberField_all_degrees_two :=
  @Theorems.abc_numberField_all_degrees_two
/-- info: 'Statements.abc_numberField_all_degrees_two.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.abc_numberField_all_degrees_two.proof

theorem Statements.unit_equation_finite.proof : Statements.unit_equation_finite :=
  @Theorems.unit_equation_finite
/-- info: 'Statements.unit_equation_finite.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.unit_equation_finite.proof

theorem Statements.abc_many_terms.proof : Statements.abc_many_terms := @Theorems.abc_many_terms
/-- info: 'Statements.abc_many_terms.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.abc_many_terms.proof

theorem Statements.abc_many_terms_numberField.proof : Statements.abc_many_terms_numberField :=
  @Theorems.abc_many_terms_numberField
/-- info: 'Statements.abc_many_terms_numberField.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.abc_many_terms_numberField.proof

theorem Statements.abc_many_terms_explicit.proof : Statements.abc_many_terms_explicit :=
  @Theorems.abc_many_terms_explicit
/-- info: 'Statements.abc_many_terms_explicit.proof' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms Statements.abc_many_terms_explicit.proof
