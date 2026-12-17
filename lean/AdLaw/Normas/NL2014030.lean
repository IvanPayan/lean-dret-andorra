import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 30/2014, del 27 de novembre, qualificada de protecció civil als drets a la intimitat, a l’honor i a la pròpia imatge (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2014030» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩,
    ⟨31457280000, [1, 2], false, true⟩,
    ⟨33554432000, [1, 2, 3, 4], false, true⟩,
    ⟨35651584000, [1, 2], false, true⟩,
    ⟨37748736000, [1, 2, 3, 4], false, true⟩,
    ⟨39845888000, [1, 2, 3], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [], false, true⟩,
    ⟨48234496000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨50331648000, [1, 2], false, true⟩,
    ⟨52428800000, [], false, true⟩,
    ⟨54525952000, [], false, true⟩,
    ⟨56623104000, [], false, true⟩,
    ⟨58720256000, [1, 2, 3, 4], false, true⟩,
    ⟨60817408000, [1, 2], false, true⟩,
    ⟨62914560000, [], false, true⟩,
    ⟨65011712000, [1, 2], false, true⟩,
    ⟨67108864000, [], false, true⟩,
    ⟨69206016000, [], false, true⟩,
    ⟨71303168000, [], false, true⟩,
    ⟨73400320000, [1, 2], false, true⟩,
    ⟨75497472000, [], false, true⟩]
  citas := [
    ⟨5, 10485760000, none, false⟩,
    ⟨6, 10485760000, none, false⟩,
    ⟨0, 12582912000, none, false⟩,
    ⟨1, 14680064000, none, false⟩,
    ⟨4, 16777216000, none, false⟩,
    ⟨2, 18874368000, none, false⟩,
    ⟨3, 18874368000, none, false⟩,
    ⟨7, 20971520000, none, false⟩,
    ⟨8, 23068672000, none, false⟩,
    ⟨9, 27262976000, some 2, false⟩,
    ⟨10, 27262976000, some 3, false⟩,
    ⟨16, 27262976000, some 4, false⟩,
    ⟨17, 27262976000, some 4, false⟩,
    ⟨18, 27262976000, some 4, false⟩,
    ⟨19, 27262976000, some 4, false⟩,
    ⟨20, 27262976000, none, false⟩,
    ⟨13, 41943040000, none, false⟩,
    ⟨21, 41943040000, none, false⟩,
    ⟨14, 46137344000, none, false⟩,
    ⟨15, 46137344000, none, false⟩,
    ⟨27, 54525952000, none, false⟩,
    ⟨25, 56623104000, none, false⟩,
    ⟨11, 58720256000, none, false⟩,
    ⟨22, 58720256000, none, false⟩,
    ⟨23, 58720256000, none, false⟩,
    ⟨12, 60817408000, none, false⟩,
    ⟨24, 60817408000, none, false⟩,
    ⟨26, 60817408000, none, false⟩,
    ⟨28, 60817408000, none, false⟩,
    ⟨30, 69206016000, none, false⟩,
    ⟨29, 71303168000, none, false⟩,
    ⟨31, 71303168000, none, false⟩,
    ⟨33, 71303168000, none, false⟩,
    ⟨32, 73400320000, none, false⟩]

/-- Llei 30/2014, del 27 de novembre, qualificada de protecció civil als drets a la intimitat, a l’honor i a la pròpia imatge (Text refós sense caràcter oficial)

34 remisiones internas, 0 no resuelven. -/
theorem «L2014030».remisiones : bienFormada «L2014030» = true ∧ fallos «L2014030» = [] := by
  decide +kernel

end AdLaw.Normas
