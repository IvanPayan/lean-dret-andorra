import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 41/2022, de l’1 de desembre, de mesures de protecció, d’estímul del mercat i de governança en l’àmbit de l’habitatge (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2022041» : Norma where
  articulos := [
    ⟨2097152000, [], true, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [2], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [7], false, true⟩,
    ⟨14680064000, [1], false, true⟩,
    ⟨16777216000, [1], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [4], false, true⟩,
    ⟨23068672000, [4, 5, 6], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [1], false, true⟩,
    ⟨31457280000, [4], false, true⟩,
    ⟨33554432000, [2], false, true⟩,
    ⟨35651584000, [1], false, true⟩,
    ⟨37748736000, [1, 2, 3], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [], false, true⟩,
    ⟨48234496000, [1, 2], false, true⟩,
    ⟨50331648000, [1, 2, 3, 4], false, true⟩,
    ⟨52428800000, [2], false, true⟩,
    ⟨54525952000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨56623104000, [3], false, true⟩,
    ⟨58720256000, [], false, true⟩,
    ⟨60817408000, [1, 2], false, true⟩,
    ⟨62914560000, [], false, true⟩,
    ⟨65011712000, [4], false, true⟩]
  citas := [
    ⟨0, 37748736000, none, true⟩,
    ⟨1, 39845888000, none, false⟩,
    ⟨2, 41943040000, none, false⟩,
    ⟨3, 48234496000, none, true⟩,
    ⟨4, 50331648000, none, true⟩,
    ⟨5, 50331648000, none, false⟩,
    ⟨6, 50331648000, none, false⟩,
    ⟨7, 54525952000, none, true⟩]

/-- Llei 41/2022, de l’1 de desembre, de mesures de protecció, d’estímul del mercat i de governança en l’àmbit de l’habitatge (Text refós sense caràcter oficial)

8 remisiones internas, 0 no resuelven. -/
theorem «L2022041».remisiones : bienFormada «L2022041» = true ∧ fallos «L2022041» = [] := by
  decide +kernel

end AdLaw.Normas
