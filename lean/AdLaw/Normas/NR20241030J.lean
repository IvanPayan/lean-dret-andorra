import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 30 d'octubre del 2024, de desenvolupament de la Llei 7/2024, del 27 de maig, sobre organització i funcionament de les entitats operatives del sistema financer i l’abús de mercats (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20241030J» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4], false, true⟩,
    ⟨33554432000, [1, 2], false, true⟩,
    ⟨35651584000, [1, 2, 3], false, true⟩,
    ⟨35651584064, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], false, true⟩,
    ⟨35651584128, [], false, true⟩,
    ⟨37748736000, [1, 2, 3, 4], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨41943040000, [1, 2, 3, 4], false, true⟩,
    ⟨44040192000, [1, 2], false, true⟩,
    ⟨46137344000, [1, 2, 3], false, true⟩,
    ⟨48234496000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨48234496064, [1, 2, 3, 4], false, true⟩,
    ⟨50331648000, [1, 2, 3], false, true⟩,
    ⟨52428800000, [1, 2, 3, 4], false, true⟩,
    ⟨54525952000, [1, 2], false, true⟩,
    ⟨56623104000, [1, 2], false, true⟩,
    ⟨58720256000, [], false, true⟩,
    ⟨60817408000, [1, 2], false, true⟩,
    ⟨62914560000, [], false, true⟩,
    ⟨65011712000, [1, 2], false, true⟩,
    ⟨67108864000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨69206016000, [], false, true⟩,
    ⟨71303168000, [], false, true⟩,
    ⟨73400320000, [], false, true⟩,
    ⟨75497472000, [1, 2], false, true⟩,
    ⟨77594624000, [1, 2, 3], false, true⟩,
    ⟨79691776000, [1, 2, 3, 4], false, true⟩,
    ⟨81788928000, [], false, true⟩,
    ⟨83886080000, [1, 2], false, true⟩,
    ⟨85983232000, [1, 2], false, true⟩,
    ⟨88080384000, [], false, true⟩,
    ⟨90177536000, [], false, true⟩,
    ⟨92274688000, [1, 2], false, true⟩]
  citas := [
    ⟨1, 6291456000, none, false⟩,
    ⟨0, 8388608000, none, true⟩,
    ⟨3, 14680064000, some 2, true⟩,
    ⟨2, 16777216000, none, true⟩,
    ⟨4, 23068672000, none, true⟩,
    ⟨5, 23068672000, none, true⟩,
    ⟨6, 25165824000, none, true⟩,
    ⟨8, 29360128000, some 4, true⟩,
    ⟨9, 29360128000, some 4, true⟩,
    ⟨10, 31457280000, some 1, true⟩,
    ⟨7, 37748736000, some 2, true⟩,
    ⟨11, 37748736000, some 1, true⟩,
    ⟨12, 37748736000, some 2, true⟩,
    ⟨13, 44040192000, some 1, true⟩,
    ⟨14, 44040192000, some 1, true⟩,
    ⟨15, 60817408000, none, false⟩,
    ⟨16, 85983232000, none, false⟩]

/-- Reglament, del 30 d'octubre del 2024, de desenvolupament de la Llei 7/2024, del 27 de maig, sobre organització i funcionament de les entitats operatives del sistema financer i l’abús de mercats

17 remisiones internas, 0 no resuelven. -/
theorem «R20241030J».remisiones : bienFormada «R20241030J» = true ∧ fallos «R20241030J» = [] := by
  decide +kernel

end AdLaw.Normas
