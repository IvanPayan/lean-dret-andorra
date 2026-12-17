import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 9 de març del 2016, de classificació i utilització del terreny segons la perillositat d’allaus, i de la cartografia de zonificació reglamentària de la perillositat d’allaus (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20160309D» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨33554432000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4], false, true⟩,
    ⟨37748736000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨46137344000, [1, 2], false, true⟩,
    ⟨48234496000, [1, 2], false, true⟩,
    ⟨50331648000, [1, 2], false, true⟩,
    ⟨52428800000, [1, 2, 3], false, true⟩,
    ⟨54525952000, [1, 2, 3], false, true⟩,
    ⟨56623104000, [1, 2, 3], false, true⟩,
    ⟨58720256000, [1, 2, 3, 4], false, true⟩,
    ⟨60817408000, [1, 2], false, true⟩,
    ⟨62914560000, [1, 2, 3], false, true⟩,
    ⟨65011712000, [1, 2, 3, 4], false, true⟩,
    ⟨67108864000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨69206016000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨71303168000, [1, 2, 3], false, true⟩,
    ⟨73400320000, [1, 2, 3], false, true⟩]
  citas := [
    ⟨1, 4194304000, some 1, false⟩,
    ⟨7, 4194304000, some 1, false⟩,
    ⟨11, 4194304000, some 1, false⟩,
    ⟨18, 4194304000, some 1, false⟩,
    ⟨25, 14680064000, none, false⟩,
    ⟨29, 25165824000, none, false⟩,
    ⟨4, 27262976000, none, false⟩,
    ⟨10, 27262976000, none, false⟩,
    ⟨14, 27262976000, none, false⟩,
    ⟨15, 27262976000, none, false⟩,
    ⟨16, 27262976000, none, false⟩,
    ⟨23, 27262976000, none, false⟩,
    ⟨6, 29360128000, none, true⟩,
    ⟨30, 29360128000, none, false⟩,
    ⟨5, 31457280000, none, false⟩,
    ⟨17, 35651584000, none, false⟩,
    ⟨21, 35651584000, none, false⟩,
    ⟨22, 39845888000, none, false⟩,
    ⟨27, 44040192000, some 2, false⟩,
    ⟨2, 58720256000, none, true⟩,
    ⟨8, 58720256000, none, true⟩,
    ⟨12, 58720256000, none, true⟩,
    ⟨19, 58720256000, none, true⟩,
    ⟨26, 58720256000, none, false⟩,
    ⟨28, 58720256000, none, false⟩,
    ⟨24, 65011712000, some 4, false⟩,
    ⟨3, 69206016000, none, true⟩,
    ⟨9, 69206016000, none, true⟩,
    ⟨13, 69206016000, none, true⟩,
    ⟨20, 69206016000, none, true⟩,
    ⟨0, 73400320000, none, false⟩]

/-- Reglament, del 9 de març del 2016, de classificació i utilització del terreny segons la perillositat d’allaus, i de la cartografia de zonificació reglamentària de la perillositat d’allaus (Text refós sense caràcter oficial)

31 remisiones internas, 0 no resuelven. -/
theorem «R20160309D».remisiones : bienFormada «R20160309D» = true ∧ fallos «R20160309D» = [] := by
  decide +kernel

end AdLaw.Normas
