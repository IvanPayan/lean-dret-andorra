import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 37/2022, del 24 de novembre, de mesures per respondre a les situacions de crisi energètica (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2022037» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [1, 2], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [1, 2], false, true⟩]
  citas := [
    ⟨7, 2097152000, none, false⟩,
    ⟨9, 2097152000, none, false⟩,
    ⟨0, 4194304000, none, false⟩,
    ⟨3, 6291456000, none, false⟩,
    ⟨5, 6291456000, none, false⟩,
    ⟨8, 6291456000, some 2, false⟩,
    ⟨1, 8388608000, none, false⟩,
    ⟨10, 8388608000, none, false⟩,
    ⟨11, 8388608000, none, false⟩,
    ⟨2, 16777216000, none, false⟩,
    ⟨4, 25165824000, some 2, false⟩,
    ⟨6, 25165824000, some 2, false⟩]

/-- Llei 37/2022, del 24 de novembre, de mesures per respondre a les situacions de crisi energètica

12 remisiones internas, 0 no resuelven. -/
theorem «L2022037».remisiones : bienFormada «L2022037» = true ∧ fallos «L2022037» = [] := by
  decide +kernel

end AdLaw.Normas
