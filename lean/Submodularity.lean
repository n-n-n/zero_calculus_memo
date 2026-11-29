import Mathlib.Data.Finset.Basic
import Mathlib.Data.Rat.Init
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

/-!
# Submodularity and Diminishing Marginal Returns (Modules 05, 10, 13)

This module formalizes the fundamental equivalence in discrete convex analysis:
a set function $f : 2^\Omega \to \mathbb{Q}$ is **submodular**
$$f(A \cup B) + f(A \cap B) \le f(A) + f(B)$$
if and only if it satisfies **diminishing marginal returns**
$$f(B \cup \{x\}) - f(B) \le f(A \cup \{x\}) - f(A) \quad (A \subseteq B,\; x \notin B).$$
-/

namespace ZeroCalculus

section Submodularity

variable {α : Type*} [DecidableEq α]

/-- Submodularity: `f (A ∪ B) + f (A ∩ B) ≤ f A + f B` for all finite sets `A, B`. -/
def IsSubmodular (f : Finset α → ℚ) : Prop :=
  ∀ A B : Finset α, f (A ∪ B) + f (A ∩ B) ≤ f A + f B

/-- Diminishing marginal returns: adding `x ∉ B` to a larger set `B ⊇ A` yields
a smaller (or equal) marginal gain than adding `x` to `A`. -/
def HasDiminishingReturns (f : Finset α → ℚ) : Prop :=
  ∀ (A B : Finset α) (x : α), A ⊆ B → x ∉ B →
    f (insert x B) - f B ≤ f (insert x A) - f A

/-- Helper: under `HasDiminishingReturns`, adding any finite set `D` disjoint from `T`
to `T ⊇ S` gives a smaller marginal gain than adding `D` to `S`. -/
private lemma marginal_gain_antitone (f : Finset α → ℚ) (hf : HasDiminishingReturns f) :
    ∀ (D S T : Finset α), S ⊆ T → Disjoint T D →
      f (T ∪ D) - f T ≤ f (S ∪ D) - f S := by
  intro D
  induction D using Finset.induction_on with
  | empty =>
    intro S T _ _
    simp
  | @insert x D hx ih =>
    intro S T hST hdisj
    have hxT : x ∉ T := Finset.disjoint_right.mp hdisj (Finset.mem_insert_self x D)
    have hdisjD : Disjoint T D :=
      Finset.disjoint_of_subset_right (Finset.subset_insert x D) hdisj
    have hST_D : S ∪ D ⊆ T ∪ D := Finset.union_subset_union_left hST
    have hxTD : x ∉ T ∪ D := by
      simp [hxT, hx]
    have hstep := hf (S ∪ D) (T ∪ D) x hST_D hxTD
    have hprev := ih S T hST hdisjD
    have h1 : T ∪ insert x D = insert x (T ∪ D) := by simp
    have h2 : S ∪ insert x D = insert x (S ∪ D) := by simp
    rw [h1, h2]
    linarith [hstep, hprev]

/-- **Main Theorem**: A set function is submodular if and only if it has
diminishing marginal returns. -/
theorem submodular_iff_diminishingReturns (f : Finset α → ℚ) :
    IsSubmodular f ↔ HasDiminishingReturns f := by
  constructor
  · intro hsub A B x hAB hxB
    have hxA : x ∉ A := fun h => hxB (hAB h)
    have h1 : insert x A ∪ B = insert x B := by
      ext y
      simp only [Finset.mem_union, Finset.mem_insert]
      constructor
      · rintro ((rfl | hyA) | hyB)
        · exact Or.inl rfl
        · exact Or.inr (hAB hyA)
        · exact Or.inr hyB
      · rintro (rfl | hyB)
        · exact Or.inl (Or.inl rfl)
        · exact Or.inr hyB
    have h2 : insert x A ∩ B = A := by
      ext y
      simp only [Finset.mem_inter, Finset.mem_insert]
      constructor
      · rintro ⟨rfl | hyA, hyB⟩
        · exact absurd hyB hxB
        · exact hyA
      · intro hyA
        exact ⟨Or.inr hyA, hAB hyA⟩
    have h := hsub (insert x A) B
    rw [h1, h2] at h
    linarith [h]
  · intro hdr A B
    have hsub : A ∩ B ⊆ B := Finset.inter_subset_right
    have hdisj : Disjoint B (A \ B) :=
      Finset.disjoint_right.mpr (fun _ h => (Finset.mem_sdiff.mp h).2)
    have hm := marginal_gain_antitone f hdr (A \ B) (A ∩ B) B hsub hdisj
    have hBU : B ∪ (A \ B) = A ∪ B := by
      rw [Finset.union_comm, Finset.sdiff_union_self_eq_union]
    have hAU : (A ∩ B) ∪ (A \ B) = A := by
      ext y
      by_cases hy : y ∈ B <;> simp [hy]
    rw [hBU, hAU] at hm
    linarith [hm]

end Submodularity

end ZeroCalculus
