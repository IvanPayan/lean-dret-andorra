import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei de garantia dels drets de les persones amb discapacitat, del 17 d'octubre del 2002 (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L20021017B» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨6291456064, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨31457280000, [1, 2, 3], false, true⟩,
    ⟨33554432000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨35651584000, [1, 2], false, true⟩,
    ⟨37748736000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4], false, true⟩,
    ⟨41943040000, [1, 2], false, true⟩,
    ⟨44040192000, [1, 2], false, true⟩,
    ⟨46137344000, [], true, true⟩,
    ⟨48234496000, [1, 2, 3], false, true⟩,
    ⟨50331648000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨52428800000, [], false, true⟩,
    ⟨54525952000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨56623104000, [1, 2, 3, 4], false, true⟩,
    ⟨58720256000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨60817408000, [1, 2], false, true⟩,
    ⟨62914560000, [1, 2, 3, 4], false, true⟩]
  citas := [
    ⟨2, 4194304000, some 1, false⟩,
    ⟨0, 25165824000, none, true⟩,
    ⟨8, 33554432000, none, false⟩,
    ⟨6, 35651584000, none, false⟩,
    ⟨7, 35651584000, none, false⟩,
    ⟨5, 37748736000, some 3, false⟩,
    ⟨9, 37748736000, none, false⟩,
    ⟨12, 41943040000, none, true⟩,
    ⟨10, 50331648000, none, true⟩,
    ⟨3, 58720256000, none, true⟩,
    ⟨1, 62914560000, none, true⟩,
    ⟨4, 62914560000, none, true⟩,
    ⟨11, 75497472000, none, true⟩]

/-- Llei de garantia dels drets de les persones amb discapacitat, del 17 d'octubre del 2002 (Text refós sense caràcter oficial)

13 remisiones internas, 1 no resuelven:
* cita 11: Disposicions addicionals. Segona → «article 36» (explícita): `articuloNoExiste` -/
theorem «L20021017B».remisiones : bienFormada «L20021017B» = true ∧ fallos «L20021017B» = [
      ⟨11, .articuloNoExiste⟩] := by
  decide +kernel

end AdLaw.Normas
