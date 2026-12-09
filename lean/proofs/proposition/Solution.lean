-- trureturing-ref: 150fa8326d7ceb83d193426db10090878718f520
import Target
import D5.S0.Certificates.Combinatorics.LiangSaganPinnacle.Result

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  let σ := D5.S0.Certificates.Combinatorics.LiangSaganPinnacle.Result.sigma 6 (by decide)
  obtain ⟨A, B, hNoUpper⟩ :=
    D5.S0.Certificates.Combinatorics.LiangSaganPinnacle.Result.no_common_upper_bound 6 (by decide)
  obtain ⟨L, hOrder⟩ := h 6 σ ⟨A⟩
  let a : orderedPinnacleFibre 6 σ := A
  let b : orderedPinnacleFibre 6 σ := B
  let _ : DistribLattice (orderedPinnacleFibre 6 σ) := L
  let u : orderedPinnacleFibre 6 σ := a ⊔ b
  exact hNoUpper u ⟨(hOrder a u).mp le_sup_left, (hOrder b u).mp le_sup_right⟩
