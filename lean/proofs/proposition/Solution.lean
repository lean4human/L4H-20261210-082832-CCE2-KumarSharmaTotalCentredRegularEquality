-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.SpectralGraph.KumarSharmaCentredEnergy

open scoped BigOperators Matrix
open D5.S3.Combinatorics.SpectralGraph
open D5.S3.Combinatorics.Graph.SubgroupGenerating.CyclicExtensionRefutation (averageDegree)

private theorem archivedAverageDegree_eq {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] :
    averageDegree G = KumarSharmaEquality.averageDegree G := by
  unfold averageDegree KumarSharmaEquality.averageDegree
  congr 1
  have h := G.sum_degrees_eq_twice_card_edges.symm
  have hEdgeFintype :
      @SimpleGraph.fintypeEdgeSet _ G _ (fun a b => Classical.propDecidable (G.Adj a b)) =
        inferInstanceAs (Fintype G.edgeSet) := Subsingleton.elim _ _
  rw [hEdgeFintype]
  exact_mod_cast h

private theorem sumAbsEigenvalues_eq {V : Type} [Fintype V] [DecidableEq V]
    {A B : Matrix V V ℝ} (hA : A.IsHermitian) (hB : B.IsHermitian) (hAB : A = B) :
    (∑ i, |hA.eigenvalues i|) = ∑ i, |hB.eigenvalues i| := by
  subst B
  rfl

private theorem archivedCentredEnergy_eq {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (α : ℝ) :
    KumarSharmaEquality.centredEnergy G α = KumarSharmaCentredEnergy.centredEnergy G α := by
  unfold KumarSharmaEquality.centredEnergy KumarSharmaCentredEnergy.centredEnergy
    KumarSharmaCentredEnergy.nuclearNorm
  apply sumAbsEigenvalues_eq
  unfold KumarSharmaEquality.centredMatrix KumarSharmaCentredEnergy.centredMatrix
  rw [archivedAverageDegree_eq G]

private theorem archivedTotalCentredDeletionEnergy_eq {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (α : ℝ) :
    KumarSharmaEquality.totalCentredDeletionEnergy G α =
      KumarSharmaCentredEnergy.totalCentredDeletionEnergy G α := by
  unfold KumarSharmaEquality.totalCentredDeletionEnergy
    KumarSharmaCentredEnergy.totalCentredDeletionEnergy
  apply Finset.sum_congr rfl
  intro v hv
  rw [archivedCentredEnergy_eq G α]
  exact congrArg (fun energy : ℝ => KumarSharmaCentredEnergy.centredEnergy G α - energy)
    (archivedCentredEnergy_eq (KumarSharmaEquality.deleteVertex G v) α)

/-- The archived target follows from the Trureturing result at
commit 5f1bb01d92f79c036c93b564d2a7931573620ef4. -/
theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro V hV hDecEq G hDecAdj α r hα0 hα1 hConnected hRegular hOrder
  rw [archivedTotalCentredDeletionEnergy_eq G α, archivedCentredEnergy_eq G α]
  exact KumarSharmaCentredEnergy.result G α hα0 hα1 hConnected hRegular hOrder
