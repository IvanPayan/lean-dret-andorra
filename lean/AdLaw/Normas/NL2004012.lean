import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 12/2004, del 30 de juny, de propietat horitzontal (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2004012» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [1, 2, 3], false, true⟩,
    ⟨27262976000, [1, 2, 3], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [1, 2], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨41943040000, [1, 2], false, true⟩,
    ⟨44040192000, [1, 2], false, true⟩,
    ⟨46137344000, [1, 2], false, true⟩,
    ⟨48234496000, [], false, true⟩,
    ⟨50331648000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨52428800000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨54525952000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨56623104000, [], false, true⟩,
    ⟨58720256000, [1, 2, 3, 4], false, true⟩,
    ⟨60817408000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨62914560000, [], false, true⟩,
    ⟨65011712000, [], false, true⟩,
    ⟨67108864000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨69206016000, [], false, true⟩,
    ⟨71303168000, [], true, true⟩,
    ⟨73400320000, [1, 2, 3, 4], false, true⟩]
  citas := [
    ⟨4, 2097152000, none, false⟩,
    ⟨15, 2097152000, none, true⟩,
    ⟨16, 2097152000, none, true⟩,
    ⟨0, 6291456000, some 3, false⟩,
    ⟨3, 6291456000, none, false⟩,
    ⟨5, 6291456000, none, false⟩,
    ⟨14, 6291456000, none, false⟩,
    ⟨1, 10485760000, none, false⟩,
    ⟨6, 18874368000, some 1, false⟩,
    ⟨9, 25165824000, none, false⟩,
    ⟨10, 25165824000, none, false⟩,
    ⟨11, 25165824000, none, false⟩,
    ⟨18, 25165824000, none, false⟩,
    ⟨12, 27262976000, none, false⟩,
    ⟨13, 29360128000, none, false⟩,
    ⟨2, 54525952000, some 1, false⟩,
    ⟨7, 54525952000, none, false⟩,
    ⟨8, 54525952000, none, false⟩,
    ⟨17, 54525952000, some 1, false⟩,
    ⟨19, 71303168000, none, true⟩]

/-- Llei 12/2004, del 30 de juny, de propietat horitzontal (Text refós sense caràcter oficial)

20 remisiones internas, 1 no resuelven:
* cita 19: Disposicions transitòries. Quarta → «article 34» (explícita): `sinContenido` -/
theorem «L2004012».remisiones : bienFormada «L2004012» = true ∧ fallos «L2004012» = [
      ⟨19, .sinContenido⟩] := by
  decide +kernel

end AdLaw.Normas
