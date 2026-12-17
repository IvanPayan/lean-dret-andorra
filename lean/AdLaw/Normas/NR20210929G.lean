import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 29 de setembre del 2021, de grans esdeveniments en el medi natural (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20210929G» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨16777216000, [], false, true⟩]
  citas := [
    ⟨2, 6291456000, none, false⟩,
    ⟨3, 6291456000, none, false⟩,
    ⟨4, 8388608000, some 1, true⟩,
    ⟨5, 8388608000, some 2, true⟩,
    ⟨0, 10485760000, none, true⟩,
    ⟨1, 12582912000, none, true⟩]

/-- Reglament, del 29 de setembre del 2021, de grans esdeveniments en el medi natural

6 remisiones internas, 0 no resuelven. -/
theorem «R20210929G».remisiones : bienFormada «R20210929G» = true ∧ fallos «R20210929G» = [] := by
  decide +kernel

end AdLaw.Normas
