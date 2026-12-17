import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 25 de maig del 2022, relatiu a les condicions tècniques dels vehicles (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20220525A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [1, 2], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15], false, true⟩,
    ⟨48234496000, [1, 2], false, true⟩,
    ⟨50331648000, [], false, true⟩,
    ⟨52428800000, [], false, true⟩,
    ⟨54525952000, [], false, true⟩,
    ⟨56623104000, [1, 2, 3, 4], false, true⟩,
    ⟨58720256000, [], false, true⟩,
    ⟨60817408000, [], false, true⟩,
    ⟨62914560000, [], false, true⟩,
    ⟨65011712000, [], false, true⟩,
    ⟨67108864000, [], false, true⟩,
    ⟨69206016000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨71303168000, [], false, true⟩,
    ⟨73400320000, [], false, true⟩,
    ⟨75497472000, [], false, true⟩,
    ⟨77594624000, [], false, true⟩,
    ⟨79691776000, [], false, true⟩,
    ⟨81788928000, [], false, true⟩,
    ⟨83886080000, [], false, true⟩]
  citas := [
    ⟨1, 8388608000, some 28, false⟩,
    ⟨0, 16777216000, none, false⟩,
    ⟨4, 23068672000, none, true⟩,
    ⟨5, 23068672000, none, true⟩,
    ⟨3, 25165824000, none, true⟩,
    ⟨16, 48234496000, some 1, false⟩,
    ⟨7, 50331648000, none, false⟩,
    ⟨18, 54525952000, none, false⟩,
    ⟨9, 56623104000, some 1, false⟩,
    ⟨10, 56623104000, some 1, false⟩,
    ⟨11, 56623104000, some 1, false⟩,
    ⟨17, 56623104000, some 1, false⟩,
    ⟨6, 69206016000, some 3, true⟩,
    ⟨8, 69206016000, some 6, true⟩,
    ⟨20, 69206016000, some 10, false⟩,
    ⟨2, 71303168000, none, false⟩,
    ⟨15, 71303168000, none, false⟩,
    ⟨13, 77594624000, none, true⟩,
    ⟨19, 77594624000, none, false⟩,
    ⟨14, 79691776000, none, true⟩,
    ⟨12, 81788928000, none, false⟩]

/-- Reglament, del 25 de maig del 2022, relatiu a les condicions tècniques dels vehicles (Text refós sense caràcter oficial)

21 remisiones internas, 1 no resuelven:
* cita 20: Article 39. Tarifes de les inspeccions tècniques → «punt 10 de l’article 33» (implícita): `apartadoNoExiste` -/
theorem «R20220525A».remisiones : bienFormada «R20220525A» = true ∧ fallos «R20220525A» = [
      ⟨20, .apartadoNoExiste⟩] := by
  decide +kernel

end AdLaw.Normas
