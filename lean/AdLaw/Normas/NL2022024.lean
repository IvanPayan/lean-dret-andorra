import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 24/2022, del 30 de juny, de la representació digital d’actius mitjançant l’ús de la criptografia i de la tecnologia de llibre registre distribuït i blockchain (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2022024» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4], false, true⟩,
    ⟨31457280000, [1, 2], false, true⟩,
    ⟨33554432000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨37748736000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨41943040000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12], false, true⟩,
    ⟨44040192000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25], false, true⟩,
    ⟨46137344000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨48234496000, [1, 2, 3], false, true⟩,
    ⟨50331648000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], false, true⟩,
    ⟨52428800000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨54525952000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17], false, true⟩,
    ⟨56623104000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨58720256000, [1, 2], false, true⟩,
    ⟨60817408000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨62914560000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], false, true⟩,
    ⟨65011712000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨67108864000, [1, 2, 3], false, true⟩,
    ⟨69206016000, [1, 2, 3], false, true⟩,
    ⟨71303168000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩]
  citas := [
    ⟨8, 12582912000, none, false⟩,
    ⟨4, 16777216000, none, false⟩,
    ⟨25, 16777216000, none, false⟩,
    ⟨3, 18874368000, some 4, false⟩,
    ⟨14, 18874368000, some 2, false⟩,
    ⟨0, 27262976000, some 1, false⟩,
    ⟨10, 27262976000, none, false⟩,
    ⟨11, 27262976000, none, false⟩,
    ⟨12, 27262976000, none, false⟩,
    ⟨1, 29360128000, none, false⟩,
    ⟨2, 29360128000, none, false⟩,
    ⟨6, 29360128000, none, false⟩,
    ⟨13, 29360128000, none, false⟩,
    ⟨26, 29360128000, none, false⟩,
    ⟨17, 31457280000, some 2, false⟩,
    ⟨24, 31457280000, some 2, false⟩,
    ⟨5, 33554432000, none, false⟩,
    ⟨7, 37748736000, some 6, false⟩,
    ⟨15, 37748736000, none, false⟩,
    ⟨22, 37748736000, some 6, false⟩,
    ⟨16, 39845888000, none, false⟩,
    ⟨21, 41943040000, none, false⟩,
    ⟨23, 41943040000, some 6, false⟩,
    ⟨9, 52428800000, none, false⟩,
    ⟨18, 52428800000, none, false⟩,
    ⟨19, 54525952000, none, false⟩,
    ⟨20, 58720256000, none, false⟩]

/-- Llei 24/2022, del 30 de juny, de la representació digital d’actius mitjançant l’ús de la criptografia i de la tecnologia de llibre registre distribuït i blockchain (Text refós sense caràcter oficial)

27 remisiones internas, 0 no resuelven. -/
theorem «L2022024».remisiones : bienFormada «L2022024» = true ∧ fallos «L2022024» = [] := by
  decide +kernel

end AdLaw.Normas
