import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament de desenvolupament de les mesures d’actuació primerenca i d’adopció d’altres mesures urgents de la Llei 7/2021, del 29 d’abril, de recuperació i de resolució d’entitats bancàries i d’empreses d’inversió i de resolució (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20220720A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4], false, true⟩,
    ⟨20971520000, [1], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨29360128000, [1, 2], false, true⟩,
    ⟨31457280000, [1, 2], false, true⟩,
    ⟨33554432000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨35651584000, [1, 2], false, true⟩,
    ⟨37748736000, [1, 2, 3], false, true⟩,
    ⟨39845888000, [1, 2], false, true⟩,
    ⟨41943040000, [1, 2, 3], false, true⟩,
    ⟨44040192000, [1, 2, 3], false, true⟩,
    ⟨46137344000, [1, 2], false, true⟩,
    ⟨48234496000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨50331648000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨52428800000, [1, 2, 3], false, true⟩,
    ⟨54525952000, [1, 2, 3], false, true⟩,
    ⟨56623104000, [1, 2, 3], false, true⟩,
    ⟨56623104064, [1, 2], false, true⟩,
    ⟨56623104128, [1, 2, 3, 4], false, true⟩,
    ⟨56623104192, [1, 2], false, true⟩,
    ⟨58720256000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨60817408000, [1, 2], false, true⟩,
    ⟨62914560000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨65011712000, [1, 2, 3, 4], false, true⟩,
    ⟨67108864000, [1, 2, 3, 4], false, true⟩,
    ⟨69206016000, [], false, true⟩,
    ⟨71303168000, [1, 2, 3], false, true⟩,
    ⟨73400320000, [1, 2, 3], false, true⟩,
    ⟨75497472000, [1, 2], false, true⟩]
  citas := [
    ⟨0, 8388608000, none, false⟩,
    ⟨1, 8388608000, none, false⟩,
    ⟨15, 10485760000, none, false⟩,
    ⟨2, 12582912000, some 3, false⟩,
    ⟨3, 12582912000, some 2, false⟩,
    ⟨4, 12582912000, some 1, false⟩,
    ⟨7, 12582912000, none, false⟩,
    ⟨10, 12582912000, some 1, false⟩,
    ⟨12, 12582912000, some 1, false⟩,
    ⟨13, 12582912000, none, false⟩,
    ⟨5, 14680064000, some 1, false⟩,
    ⟨6, 14680064000, some 3, false⟩,
    ⟨8, 14680064000, none, false⟩,
    ⟨9, 16777216000, some 3, false⟩,
    ⟨11, 16777216000, none, false⟩,
    ⟨14, 18874368000, none, false⟩,
    ⟨31, 20971520000, some 1, false⟩,
    ⟨32, 20971520000, some 1, false⟩,
    ⟨16, 23068672000, none, false⟩,
    ⟨18, 25165824000, none, false⟩,
    ⟨19, 27262976000, none, false⟩,
    ⟨20, 29360128000, none, false⟩,
    ⟨26, 31457280000, none, false⟩,
    ⟨27, 33554432000, none, false⟩,
    ⟨29, 35651584000, none, false⟩,
    ⟨21, 41943040000, none, false⟩,
    ⟨24, 41943040000, some 3, false⟩,
    ⟨28, 41943040000, none, false⟩,
    ⟨30, 41943040000, none, false⟩,
    ⟨22, 44040192000, none, false⟩,
    ⟨23, 46137344000, none, false⟩,
    ⟨17, 48234496000, none, false⟩,
    ⟨25, 48234496000, none, false⟩,
    ⟨33, 52428800000, some 3, false⟩,
    ⟨34, 56623104064, some 1, false⟩,
    ⟨35, 56623104064, some 2, false⟩,
    ⟨36, 56623104064, some 2, false⟩,
    ⟨37, 67108864000, none, false⟩,
    ⟨38, 69206016000, none, true⟩]

/-- Reglament de desenvolupament de les mesures d’actuació primerenca i d’adopció d’altres mesures urgents de la Llei 7/2021, del 29 d’abril, de recuperació i de resolució d’entitats bancàries i d’empreses d’inversió i de resolució (Text refós sense caràcter oficial)

39 remisiones internas, 0 no resuelven. -/
theorem «R20220720A».remisiones : bienFormada «R20220720A» = true ∧ fallos «R20220720A» = [] := by
  decide +kernel

end AdLaw.Normas
