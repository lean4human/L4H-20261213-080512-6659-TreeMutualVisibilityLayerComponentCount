-- trureturing-ref: d0c8915c554a5623badd67533bcf3850785be683
import Target
import D5.S3.Combinatorics.Graph.MutualVisibility.TreeLayerCount

open D5.S3.Combinatorics.Graph.MutualVisibility.TreeLayer

private theorem coreDegree_eq_target {V : Type*} [Fintype V] [DecidableEq V]
    (H : SimpleGraph V) (K : Set V) (v : K) :
    coreDegree H K v = MVTreeCount.coreDegree H K v := by
  classical
  let neighbors : Finset V := Finset.univ.filter fun x => x ∈ K ∧ H.Adj v.val x
  change Nat.card ((H.induce K).neighborSet v) = neighbors.card
  have mem_neighbors (x : V) : x ∈ neighbors ↔ x ∈ K ∧ H.Adj v.val x := by
    simp only [neighbors, Finset.mem_filter, Finset.mem_univ, true_and]
  let e : ((H.induce K).neighborSet v) ≃ ↥neighbors :=
    { toFun := fun w =>
        ⟨w.val.val, (mem_neighbors w.val.val).2 ⟨w.val.property, w.property⟩⟩
      invFun := fun x => by
        obtain ⟨hxK, hxAdj⟩ := (mem_neighbors x.val).1 x.property
        exact ⟨⟨x.val, hxK⟩, hxAdj⟩
      left_inv := fun w => Subtype.ext (Subtype.ext rfl)
      right_inv := fun x => Subtype.ext rfl }
  calc
    _ = Nat.card ↥neighbors := Nat.card_congr e
    _ = neighbors.card := by rw [Nat.card_eq_fintype_card, Fintype.card_coe]

private theorem attachmentMinimum_eq_target (d : ℕ) :
    attachmentMinimum d = MVTreeCount.attachmentMinimum d := rfl

private theorem coreFactor_eq_target {V : Type*} [Fintype V] [DecidableEq V]
    (H : SimpleGraph V) {K : Set V} (v : K) :
    coreFactor H v = MVTreeCount.coreFactor H v := by
  unfold coreFactor MVTreeCount.coreFactor
  rw [coreDegree_eq_target, attachmentMinimum_eq_target] <;> rfl

private theorem corePolynomial_eq_target {V : Type*} [Fintype V] [DecidableEq V]
    (H : SimpleGraph V) :
    corePolynomial H = MVTreeCount.corePolynomial H := by
  unfold corePolynomial MVTreeCount.corePolynomial
  simp only [coreFactor_eq_target]

theorem wishpool_solution : wishpool_target_prop := by
  intro V _ _ H hTree k
  -- The layers are definitionally equal as graphs, including their vertex types.
  change Nat.card (Layer H k).ConnectedComponent =
    (smallLayerPolynomial V + MVTreeCount.corePolynomial H).coeff k
  simpa only [corePolynomial_eq_target] using layer_component_count_eq_coeff hTree k
