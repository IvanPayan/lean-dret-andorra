import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei sobre drets d’autor i drets veïns, del 10 de juny de 1999 (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L19990610E» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [], false, true⟩,
    ⟨48234496000, [], false, true⟩,
    ⟨50331648000, [], false, true⟩,
    ⟨52428800000, [], false, true⟩,
    ⟨54525952000, [], false, true⟩,
    ⟨56623104000, [], false, true⟩,
    ⟨58720256000, [], false, true⟩,
    ⟨60817408000, [], false, true⟩,
    ⟨62914560000, [], false, true⟩,
    ⟨65011712000, [], false, true⟩,
    ⟨67108864000, [1, 2], false, true⟩,
    ⟨69206016000, [], false, true⟩,
    ⟨71303168000, [], false, true⟩,
    ⟨73400320000, [], false, true⟩,
    ⟨75497472000, [], false, true⟩,
    ⟨77594624000, [], false, true⟩,
    ⟨79691776000, [], false, true⟩,
    ⟨81788928000, [], false, true⟩,
    ⟨83886080000, [], false, true⟩,
    ⟨85983232000, [], false, true⟩,
    ⟨88080384000, [], false, true⟩,
    ⟨90177536000, [1, 2], false, true⟩,
    ⟨92274688000, [], false, true⟩,
    ⟨94371840000, [], false, true⟩,
    ⟨96468992000, [], false, true⟩,
    ⟨98566144000, [], false, true⟩,
    ⟨100663296000, [], false, true⟩]
  citas := [
    ⟨2, 4194304000, some 1, false⟩,
    ⟨0, 10485760000, some 1, false⟩,
    ⟨8, 10485760000, some 1, false⟩,
    ⟨9, 10485760000, some 1, false⟩,
    ⟨10, 10485760000, some 1, false⟩,
    ⟨11, 10485760000, some 1, false⟩,
    ⟨12, 10485760000, some 1, false⟩,
    ⟨13, 10485760000, some 1, false⟩,
    ⟨14, 10485760000, some 1, false⟩,
    ⟨15, 10485760000, some 1, false⟩,
    ⟨16, 10485760000, some 1, false⟩,
    ⟨17, 10485760000, some 1, false⟩,
    ⟨18, 10485760000, some 1, false⟩,
    ⟨19, 10485760000, some 1, false⟩,
    ⟨1, 12582912000, some 1, false⟩,
    ⟨25, 12582912000, none, false⟩,
    ⟨3, 14680064000, none, false⟩,
    ⟨44, 14680064000, some 5, false⟩,
    ⟨45, 14680064000, some 6, false⟩,
    ⟨5, 25165824000, none, false⟩,
    ⟨6, 27262976000, none, false⟩,
    ⟨7, 29360128000, none, false⟩,
    ⟨4, 35651584000, none, false⟩,
    ⟨33, 35651584000, none, false⟩,
    ⟨34, 35651584000, none, false⟩,
    ⟨35, 46137344000, none, false⟩,
    ⟨22, 50331648000, none, false⟩,
    ⟨36, 52428800000, none, false⟩,
    ⟨26, 54525952000, some 3, false⟩,
    ⟨28, 54525952000, none, false⟩,
    ⟨31, 54525952000, none, false⟩,
    ⟨29, 58720256000, none, false⟩,
    ⟨32, 65011712000, none, false⟩,
    ⟨23, 67108864000, none, false⟩,
    ⟨24, 67108864000, some 1, false⟩,
    ⟨27, 67108864000, none, false⟩,
    ⟨30, 67108864000, none, false⟩,
    ⟨20, 71303168000, some 1, false⟩,
    ⟨21, 71303168000, some 1, false⟩,
    ⟨37, 73400320000, none, false⟩,
    ⟨38, 75497472000, none, false⟩,
    ⟨39, 75497472000, none, false⟩,
    ⟨41, 85983232000, none, false⟩,
    ⟨42, 85983232000, some 5, false⟩,
    ⟨43, 85983232000, some 4, false⟩,
    ⟨40, 92274688000, none, false⟩]

/-- Llei sobre drets d’autor i drets veïns, del 10 de juny de 1999 (Text refós sense caràcter oficial)

46 remisiones internas, 2 no resuelven:
* cita 44: Article 43. Jurisdicció → «apartats 5 i 6 de l’article 7» (implícita): `apartadoNoExiste`
* cita 45: Article 43. Jurisdicció → «apartats 5 i 6 de l’article 7» (implícita): `apartadoNoExiste` -/
theorem «L19990610E».remisiones : bienFormada «L19990610E» = true ∧ fallos «L19990610E» = [
      ⟨44, .apartadoNoExiste⟩,
      ⟨45, .apartadoNoExiste⟩] := by
  decide +kernel

end AdLaw.Normas
