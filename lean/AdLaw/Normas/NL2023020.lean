import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 20/2023, del 23 d’octubre, de text consolidat qualificada d’associacions (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2023020» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3, 4], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [1, 2, 3], false, true⟩,
    ⟨29360128000, [1, 2], false, true⟩,
    ⟨31457280000, [1, 2, 3], false, true⟩,
    ⟨33554432000, [1, 2], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12], false, true⟩,
    ⟨41943040000, [1, 2], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨48234496000, [1, 2, 3], false, true⟩,
    ⟨50331648000, [1, 2], false, true⟩,
    ⟨52428800000, [1, 2], false, true⟩,
    ⟨54525952000, [], false, true⟩,
    ⟨56623104000, [1, 2], false, true⟩,
    ⟨58720256000, [1, 2, 3], false, true⟩,
    ⟨58720256064, [1, 2, 3, 4], false, true⟩,
    ⟨60817408000, [1, 2, 3, 4], false, true⟩,
    ⟨62914560000, [1, 2, 3, 4], false, true⟩,
    ⟨65011712000, [1, 2], false, true⟩,
    ⟨67108864000, [], false, true⟩,
    ⟨69206016000, [1, 2], false, true⟩,
    ⟨71303168000, [1, 2], false, true⟩]
  citas := [
    ⟨10, 2097152000, some 4, false⟩,
    ⟨13, 10485760000, some 2, false⟩,
    ⟨1, 12582912000, none, false⟩,
    ⟨2, 14680064000, none, false⟩,
    ⟨12, 18874368000, none, false⟩,
    ⟨7, 20971520000, some 4, false⟩,
    ⟨8, 20971520000, some 5, false⟩,
    ⟨11, 20971520000, none, false⟩,
    ⟨6, 25165824000, none, false⟩,
    ⟨4, 33554432000, none, true⟩,
    ⟨5, 33554432000, none, false⟩,
    ⟨3, 37748736000, some 2, false⟩,
    ⟨9, 37748736000, some 2, false⟩,
    ⟨0, 69206016000, none, false⟩]

/-- Llei 20/2023, del 23 d’octubre, de text consolidat qualificada d’associacions

14 remisiones internas, 0 no resuelven. -/
theorem «L2023020».remisiones : bienFormada «L2023020» = true ∧ fallos «L2023020» = [] := by
  decide +kernel

end AdLaw.Normas
