import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 22 de juny del 2022, del Servei de Mediació i Orientació prop de l’Administració de Justícia (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20220622A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩]
  citas := []

/-- Reglament, del 22 de juny del 2022, del Servei de Mediació i Orientació prop de l’Administració de Justícia

0 remisiones internas, 0 no resuelven. -/
theorem «R20220622A».remisiones : bienFormada «R20220622A» = true ∧ fallos «R20220622A» = [] := by
  decide +kernel

end AdLaw.Normas
