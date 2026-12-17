import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 20 de febrer del 2019, pel qual es regula la gestió dels residus de medicaments (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20190220B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩]
  citas := []

/-- Reglament, del 20 de febrer del 2019, pel qual es regula la gestió dels residus de medicaments

0 remisiones internas, 0 no resuelven. -/
theorem «R20190220B».remisiones : bienFormada «R20190220B» = true ∧ fallos «R20190220B» = [] := by
  decide +kernel

end AdLaw.Normas
