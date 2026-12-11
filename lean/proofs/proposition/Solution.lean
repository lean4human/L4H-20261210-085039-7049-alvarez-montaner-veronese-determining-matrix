-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.Veronese.Spectrum

theorem wishpool_solution : wishpool_target_prop := by
  intro p m r hp _hr hrm
  have hd : 1 ≤ m - r - 1 := by omega
  obtain ⟨roots, horder, _, _, hcomplex⟩ :=
    D5.S3.Combinatorics.Veronese.determiningMatrix_charpoly_eq_prod_X_sub_C
      p m r hp.two_le hd
  refine ⟨fun i => (roots i : ℂ), ?_, ?_⟩
  · intro i j hij
    exact horder.injective (Complex.ofReal_injective hij)
  · exact hcomplex
