-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.QuadraticForms.EvolutionAlgebras.RepresentationAutomorphismRefutation

open D5.S3.QuadraticForms.EvolutionAlgebras

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply RepresentationAutomorphismRefutation.result
  intro K V _ _ _ _ mul evolution perfect
  have equivalence := h K V mul evolution perfect
  constructor
  · intro trivial B _ _ _ _ p star ρ injective represents
    exact equivalence.mp trivial B p star.hom star.involutive ρ injective represents
  · intro noRepresentation
    apply equivalence.mpr
    intro B _ _ _ _ p star involutive ρ injective represents
    exact noRepresentation B p ⟨star, involutive⟩ ρ injective represents
