import Mathlib

/-!
# Finite probability: two fair six-sided dice

The sample space is constructed explicitly as `Fin 6 × Fin 6`.
Counts are computed by Lean's decidable finite arithmetic, which yields
kernel-checkable proofs rather than floating-point approximations.
-/

namespace LeanMathPortfolio
namespace Dice

abbrev Roll := Fin 6 × Fin 6

/-- Full, ordered sample space of two independent dice. -/
def outcomes : Finset Roll := Finset.univ

/-- Convert a zero-based `Fin 6` to a conventional face label 1..6. -/
def face (i : Fin 6) : ℕ := i.val + 1

/-- The sum of the two displayed face labels. -/
def total (r : Roll) : ℕ := face r.1 + face r.2

/-- The finite event in which the face labels total `n`. -/
def sumEvent (n : ℕ) : Finset Roll :=
  outcomes.filter (fun r => total r = n)

/-- Event: both dice show the same number. -/
def doubles : Finset Roll :=
  outcomes.filter (fun r => r.1 = r.2)

/-- Event: the first die shows a strictly larger number. -/
def firstWins : Finset Roll :=
  outcomes.filter (fun r => face r.2 < face r.1)

/-- Event: at least one six appears. -/
def atLeastOneSix : Finset Roll :=
  outcomes.filter (fun r => face r.1 = 6 ∨ face r.2 = 6)

/-- Event: both dice are odd. -/
def bothOdd : Finset Roll :=
  outcomes.filter (fun r => face r.1 % 2 = 1 ∧ face r.2 % 2 = 1)

/-- The full sample space has 36 equally likely outcomes. -/
theorem outcomes_card : outcomes.card = 36 := by
  decide

/-- Extreme sums occur in exactly one ordered outcome each. -/
theorem sum_two_card : (sumEvent 2).card = 1 := by
  decide

theorem sum_three_card : (sumEvent 3).card = 2 := by
  decide

theorem sum_four_card : (sumEvent 4).card = 3 := by
  decide

theorem sum_five_card : (sumEvent 5).card = 4 := by
  decide

theorem sum_six_card : (sumEvent 6).card = 5 := by
  decide

/-- The modal sum of two six-sided dice is 7. -/
theorem sum_seven_card : (sumEvent 7).card = 6 := by
  decide

theorem sum_eight_card : (sumEvent 8).card = 5 := by
  decide

theorem sum_nine_card : (sumEvent 9).card = 4 := by
  decide

theorem sum_ten_card : (sumEvent 10).card = 3 := by
  decide

theorem sum_eleven_card : (sumEvent 11).card = 2 := by
  decide

theorem sum_twelve_card : (sumEvent 12).card = 1 := by
  decide

/-- Check the familiar symmetry and normalization of the distribution. -/
theorem all_sum_counts_total :
    (sumEvent 2).card + (sumEvent 3).card + (sumEvent 4).card +
      (sumEvent 5).card + (sumEvent 6).card + (sumEvent 7).card +
      (sumEvent 8).card + (sumEvent 9).card + (sumEvent 10).card +
      (sumEvent 11).card + (sumEvent 12).card = 36 := by
  rw [sum_two_card, sum_three_card, sum_four_card, sum_five_card,
      sum_six_card, sum_seven_card, sum_eight_card, sum_nine_card,
      sum_ten_card, sum_eleven_card, sum_twelve_card]
  norm_num

/-- Counts for other meaningful events used by the evaluation tasks. -/
theorem doubles_card : doubles.card = 6 := by
  decide

theorem first_wins_card : firstWins.card = 15 := by
  decide

theorem at_least_one_six_card : atLeastOneSix.card = 11 := by
  decide

theorem both_odd_card : bothOdd.card = 9 := by
  decide

/-- A sum of seven and a double cannot occur together. -/
theorem sum_seven_doubles_disjoint :
    ((sumEvent 7) ∩ doubles).card = 0 := by
  decide

/-- Rational probability of an event in the uniform 36-outcome space. -/
def probability (E : Finset Roll) : ℚ := (E.card : ℚ) / (outcomes.card : ℚ)

/-- Probability of rolling a total of seven, exactly `1/6`. -/
theorem probability_seven : probability (sumEvent 7) = (1 : ℚ) / 6 := by
  unfold probability
  rw [sum_seven_card, outcomes_card]
  norm_num

/-- Probability of doubles is also `1/6`. -/
theorem probability_doubles : probability doubles = (1 : ℚ) / 6 := by
  unfold probability
  rw [doubles_card, outcomes_card]
  norm_num

/-- Probability that the first die is larger is `5/12`. -/
theorem probability_first_wins : probability firstWins = (5 : ℚ) / 12 := by
  unfold probability
  rw [first_wins_card, outcomes_card]
  norm_num

/-- Probability of observing at least one six is `11/36`. -/
theorem probability_at_least_one_six :
    probability atLeastOneSix = (11 : ℚ) / 36 := by
  unfold probability
  rw [at_least_one_six_card, outcomes_card]
  norm_num

/-- Probability that both displayed face labels are odd is `1/4`. -/
theorem probability_both_odd : probability bothOdd = (1 : ℚ) / 4 := by
  unfold probability
  rw [both_odd_card, outcomes_card]
  norm_num

end Dice
end LeanMathPortfolio
