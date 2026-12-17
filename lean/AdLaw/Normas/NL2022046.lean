import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 46/2022, del 22 de desembre, de l’Estatut de l’Artista del Principat d’Andorra (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2022046» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [1, 2], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [1, 2, 3], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [1, 2], false, true⟩,
    ⟨44040192000, [1, 2], false, true⟩,
    ⟨46137344000, [1, 2, 3, 4], false, true⟩,
    ⟨48234496000, [1, 2], false, true⟩,
    ⟨50331648000, [1, 2, 3], false, true⟩,
    ⟨52428800000, [1, 2, 3], false, true⟩,
    ⟨54525952000, [1, 2, 3, 4], false, true⟩,
    ⟨56623104000, [1, 2, 3, 4], false, true⟩]
  citas := [
    ⟨0, 4194304000, none, true⟩,
    ⟨9, 4194304000, none, true⟩,
    ⟨1, 6291456000, some 2, true⟩,
    ⟨4, 6291456000, none, true⟩,
    ⟨5, 6291456000, some 2, true⟩,
    ⟨8, 6291456000, some 2, true⟩,
    ⟨10, 8388608000, none, true⟩,
    ⟨2, 16777216000, none, true⟩,
    ⟨6, 16777216000, none, true⟩,
    ⟨3, 37748736000, none, true⟩,
    ⟨7, 37748736000, none, true⟩]

/-- Llei 46/2022, del 22 de desembre, de l’Estatut de l’Artista del Principat d’Andorra

11 remisiones internas, 0 no resuelven. -/
theorem «L2022046».remisiones : bienFormada «L2022046» = true ∧ fallos «L2022046» = [] := by
  decide +kernel

end AdLaw.Normas
