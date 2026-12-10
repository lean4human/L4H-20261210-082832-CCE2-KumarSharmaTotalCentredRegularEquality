import Mathlib

open Matrix
open scoped BigOperators Matrix

noncomputable def KumarSharmaEquality.averageDegree {V : Type} [Fintype V]
    [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] : ℝ :=
  (∑ u, (G.degree u : ℝ)) / Fintype.card V

noncomputable def KumarSharmaEquality.centredMatrix {V : Type} [Fintype V]
    [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (α : ℝ) : Matrix V V ℝ :=
  α • G.degMatrix ℝ + (1 - α) • G.adjMatrix ℝ -
    (α * KumarSharmaEquality.averageDegree G) • 1

private theorem KumarSharmaEquality.centredMatrix_hermitian {V : Type} [Fintype V]
    [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (α : ℝ) :
    (KumarSharmaEquality.centredMatrix G α).IsHermitian :=
  (((G.isHermitian_degMatrix ℝ).smul (IsSelfAdjoint.all α)).add
    ((G.isHermitian_adjMatrix ℝ).smul (IsSelfAdjoint.all (1 - α)))).sub
    (isHermitian_one.smul (IsSelfAdjoint.all (α * KumarSharmaEquality.averageDegree G)))

noncomputable def KumarSharmaEquality.centredEnergy {V : Type} [Fintype V]
    [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (α : ℝ) : ℝ :=
  ∑ i, |(KumarSharmaEquality.centredMatrix_hermitian G α).eigenvalues i|

def KumarSharmaEquality.deleteVertex {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) (v : V) : SimpleGraph {u : V // u ≠ v} :=
  G.induce {u | u ≠ v}

instance KumarSharmaEquality.decidableDeletion {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (v : V) :
    DecidableRel (KumarSharmaEquality.deleteVertex G v).Adj :=
  fun _ _ => inferInstanceAs (Decidable (G.Adj _ _))

noncomputable def KumarSharmaEquality.totalCentredDeletionEnergy {V : Type} [Fintype V]
    [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (α : ℝ) : ℝ :=
  ∑ v, (KumarSharmaEquality.centredEnergy G α -
    KumarSharmaEquality.centredEnergy (KumarSharmaEquality.deleteVertex G v) α)

/-- Classification of equality in the total centred bound for connected regular graphs. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (α : ℝ) (r : ℕ), 0 < α → α < 1 → G.Connected → G.IsRegularOfDegree r →
    2 ≤ Fintype.card V →
    (KumarSharmaEquality.totalCentredDeletionEnergy G α =
      2 * KumarSharmaEquality.centredEnergy G α ↔ Fintype.card V = 2)
