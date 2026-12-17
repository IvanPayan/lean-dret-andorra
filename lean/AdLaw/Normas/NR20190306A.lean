import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 6 de març del 2019, de desenvolupament de la Llei 36/2018, del 20 de desembre, de conglomerats financers (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20190306A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4], false, true⟩]
  citas := [
    ⟨3, 4194304000, some 1, true⟩,
    ⟨0, 10485760000, some 1, false⟩,
    ⟨9, 12582912000, none, false⟩,
    ⟨7, 14680064000, some 4, false⟩,
    ⟨5, 16777216000, some 5, false⟩,
    ⟨1, 18874368000, some 4, false⟩,
    ⟨2, 18874368000, some 4, true⟩,
    ⟨4, 18874368000, some 1, false⟩,
    ⟨8, 18874368000, some 4, false⟩,
    ⟨6, 20971520000, some 4, false⟩]

/-- Reglament, del 6 de març del 2019, de desenvolupament de la Llei 36/2018, del 20 de desembre, de conglomerats financers

10 remisiones internas, 0 no resuelven. -/
theorem «R20190306A».remisiones : bienFormada «R20190306A» = true ∧ fallos «R20190306A» = [] := by
  decide +kernel

end AdLaw.Normas
