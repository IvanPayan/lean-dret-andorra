import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 30 de setembre del 2020, de modificació del Reglament de funcionament intern i composició de la Comissió Nacional de l’Energia i del Canvi Climàtic (CNECC) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20200930A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25], false, true⟩]
  citas := []

/-- Reglament, del 30 de setembre del 2020, de modificació del Reglament de funcionament intern i composició de la Comissió Nacional de l’Energia i del Canvi Climàtic (CNECC)

0 remisiones internas, 0 no resuelven. -/
theorem «R20200930A».remisiones : bienFormada «R20200930A» = true ∧ fallos «R20200930A» = [] := by
  decide +kernel

end AdLaw.Normas
