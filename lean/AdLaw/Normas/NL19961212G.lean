import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei del Ministeri Fiscal, del 12 de desembre de 1996 (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-16) -/
def «L19961212G» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨20971520064, [1, 2, 3], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨25165824064, [1, 2], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩,
    ⟨31457280000, [1, 2], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [], false, true⟩,
    ⟨48234496000, [], false, true⟩,
    ⟨50331648000, [1, 2], false, true⟩,
    ⟨50331648064, [], false, true⟩,
    ⟨52428800000, [1, 2, 3, 4], false, true⟩,
    ⟨54525952000, [], false, true⟩,
    ⟨56623104000, [], false, true⟩,
    ⟨56623104064, [], false, true⟩,
    ⟨58720256000, [1, 2], false, true⟩,
    ⟨60817408000, [1, 2], false, true⟩,
    ⟨62914560000, [1, 2, 3], false, true⟩,
    ⟨62914560064, [1, 2, 3, 4], false, true⟩,
    ⟨62914560128, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨62914560192, [1, 2, 3], false, true⟩]
  citas := [
    ⟨2, 20971520064, some 2, false⟩,
    ⟨3, 20971520064, some 2, false⟩,
    ⟨0, 58720256000, some 1, false⟩,
    ⟨1, 58720256000, some 1, false⟩,
    ⟨8, 62914560000, some 3, false⟩,
    ⟨4, 62914560064, some 3, true⟩,
    ⟨5, 62914560064, some 3, false⟩,
    ⟨9, 62914560064, some 3, false⟩,
    ⟨6, 62914560128, some 5, false⟩,
    ⟨7, 62914560192, some 1, false⟩]

/-- Llei del Ministeri Fiscal, del 12 de desembre de 1996 (Text refós sense caràcter oficial)

10 remisiones internas, 0 no resuelven. -/
theorem «L19961212G».remisiones : bienFormada «L19961212G» = true ∧ fallos «L19961212G» = [] := by
  decide +kernel

end AdLaw.Normas
