import Mathlib

open scoped symmDiff BigOperators

variable {V : Type*} [DecidableEq V]

def MVTreeCount.Visible (H : SimpleGraph V) (S : Finset V) : Prop :=
  ∀ u ∈ S, ∀ v ∈ S, u ≠ v →
    ∃ p : H.Walk u v, p.length = H.dist u v ∧
      ∀ z ∈ p.support, z ∈ S → z = u ∨ z = v

def MVTreeCount.MixedMove (H : SimpleGraph V) (S T : Finset V) : Prop :=
  S ≠ T ∧ ((S ∆ T).card = 1 ∨
    ∃ x y, S \ T = {x} ∧ T \ S = {y} ∧ H.Adj x y)

abbrev MVTreeCount.Configuration (H : SimpleGraph V) :=
  {S : Finset V // MVTreeCount.Visible H S}

private theorem MVTreeCount.mixedMove_symm {H : SimpleGraph V} {S T : Finset V}
    (h : MVTreeCount.MixedMove H S T) : MVTreeCount.MixedMove H T S := by
  refine ⟨h.1.symm, ?_⟩
  rcases h.2 with h | ⟨x, y, hxy, hyx, hAdj⟩
  · exact Or.inl (by simpa [symmDiff_comm] using h)
  · exact Or.inr ⟨y, x, hyx, hxy, hAdj.symm⟩

def MVTreeCount.reconfiguration (H : SimpleGraph V) :
    SimpleGraph (MVTreeCount.Configuration H) where
  Adj S T := MVTreeCount.MixedMove H S.val T.val
  symm := ⟨fun _ _ h => MVTreeCount.mixedMove_symm h⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

def MVTreeCount.Layer (H : SimpleGraph V) (k : ℕ) :
    SimpleGraph {S : MVTreeCount.Configuration H // S.val.card = k} :=
  (MVTreeCount.reconfiguration H).induce {S : MVTreeCount.Configuration H | S.val.card = k}

abbrev MVTreeCount.ConnectedCore (H : SimpleGraph V) :=
  {K : Set V // K.Nonempty ∧ (H.induce K).Preconnected}

noncomputable def MVTreeCount.coreDegree [Fintype V] (H : SimpleGraph V)
    (K : Set V) (v : K) : ℕ := by
  classical
  exact (Finset.univ.filter fun x => x ∈ K ∧ H.Adj v.val x).card

noncomputable def MVTreeCount.outsideNeighbors [Fintype V] (H : SimpleGraph V)
    {K : Set V} (v : K) : Finset V := by
  classical
  exact Finset.univ.filter fun x => x ∉ K ∧ H.Adj v.val x

def MVTreeCount.attachmentMinimum (d : ℕ) : ℕ :=
  if d ≤ 1 then 3 - d else 0

noncomputable def MVTreeCount.coreFactor [Fintype V] (H : SimpleGraph V)
    {K : Set V} (v : K) : Polynomial ℕ :=
  let m := (MVTreeCount.outsideNeighbors H v).card
  ∑ j ∈ (Finset.range (m + 1)).filter (fun j =>
    MVTreeCount.attachmentMinimum (MVTreeCount.coreDegree H K v) ≤ j),
    Polynomial.C (m.choose j) * Polynomial.X ^ j

noncomputable def MVTreeCount.corePolynomial [Fintype V] (H : SimpleGraph V) :
    Polynomial ℕ := by
  classical
  exact ∑ K : MVTreeCount.ConnectedCore H, ∏ v : K.val, MVTreeCount.coreFactor H v

noncomputable def MVTreeCount.smallLayerPolynomial (V : Type*) [Fintype V] :
    Polynomial ℕ :=
  1 + Polynomial.X + Polynomial.C (if 2 ≤ Fintype.card V then 1 else 0) * Polynomial.X ^ 2

def wishpool_target_prop : Prop :=
  ∀ (V : Type*) [Fintype V] [DecidableEq V] (H : SimpleGraph V), H.IsTree →
    ∀ k : ℕ, Nat.card (MVTreeCount.Layer H k).ConnectedComponent =
      (MVTreeCount.smallLayerPolynomial V + MVTreeCount.corePolynomial H).coeff k
