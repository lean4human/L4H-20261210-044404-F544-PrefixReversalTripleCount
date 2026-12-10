-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S0.CayleyGrowth.PrefixReversalTripleCountRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  unfold wishpool_target_prop
  exact D5.S0.CayleyGrowth.PrefixReversalTripleCountRefutation.result
