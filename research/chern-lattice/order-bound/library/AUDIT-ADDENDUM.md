# Coordinator receipt-count addendum

`REPORT.md` is preserved as supplied by m6, but its aggregate wording "25
unconditional facts" should be counted more precisely against the current
raw logs.

The five-module replay creates exactly **25 project-module axiom reports**:

* 8 in `WeierstrassOrderFacts.lean`;
* 14 in `PeriodCell.lean`;
* 1 in `OrderCountReduction.lean`;
* 2 in `OrderCountOnCell.lean`.

The first 22 are unconditional order/cell facts. The finite-support theorem
`divisor_weierstrassP_sub_support_finite_translatedPeriodCell` is the 23rd
unconditional project result. The remaining two results are explicitly
conditional on a supplied divisor sum-zero hypothesis:

* `positive_divisor_sum_eq_two_of_divisor_sum_eq_zero`;
* `positive_divisor_sum_eq_two_on_translatedPeriodCell_of_divisor_sum_eq_zero`.

Hence the honest count is **23 unconditional project axiom reports and two
explicitly conditional count reports**. `LibraryProbe.lean` separately prints
nine permitted axiom reports for imported library declarations. All actual
statements, proofs, source hashes and permitted axioms passed; this is a
receipt-wording correction, not a mathematical gap in the conditional
reduction. The unlinking of that conditional reduction and m1's proven
unconditional ODE-based count remains essential.
