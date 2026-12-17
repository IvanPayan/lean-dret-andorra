import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 14 de febrer del 2024, del registre de comptes financers i assimilats, dependent del ministeri encarregat de les finances (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20240214A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩]
  citas := [
    ⟨0, 12582912000, none, true⟩,
    ⟨1, 12582912000, none, true⟩,
    ⟨2, 12582912000, none, false⟩]

/-- Reglament, del 14 de febrer del 2024, del registre de comptes financers i assimilats, dependent del ministeri encarregat de les finances

3 remisiones internas, 0 no resuelven. -/
theorem «R20240214A».remisiones : bienFormada «R20240214A» = true ∧ fallos «R20240214A» = [] := by
  decide +kernel

end AdLaw.Normas
