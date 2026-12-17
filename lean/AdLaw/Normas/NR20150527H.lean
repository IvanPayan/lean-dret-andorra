import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 27 de maig del 2015, de les pensions de viduïtat de la seguretat social (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20150527H» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩]
  citas := [
    ⟨0, 10485760000, some 2, true⟩,
    ⟨1, 14680064000, some 2, false⟩,
    ⟨2, 18874368000, none, true⟩]

/-- Reglament, del 27 de maig del 2015, de les pensions de viduïtat de la seguretat social

3 remisiones internas, 0 no resuelven. -/
theorem «R20150527H».remisiones : bienFormada «R20150527H» = true ∧ fallos «R20150527H» = [] := by
  decide +kernel

end AdLaw.Normas
