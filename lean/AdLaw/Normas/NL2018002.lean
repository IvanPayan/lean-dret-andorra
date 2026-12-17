import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 2/2018, del 22 de març, de control de les mercaderies sensibles (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2018002» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [1, 2, 3], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [1, 2], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [], false, true⟩]
  citas := [
    ⟨0, 2097152000, some 2, false⟩,
    ⟨1, 2097152000, some 2, false⟩,
    ⟨3, 14680064000, none, false⟩,
    ⟨6, 14680064000, some 4, false⟩,
    ⟨4, 16777216000, none, false⟩,
    ⟨5, 18874368000, none, false⟩,
    ⟨2, 23068672000, none, false⟩,
    ⟨7, 29360128000, none, false⟩]

/-- Llei 2/2018, del 22 de març, de control de les mercaderies sensibles (Text refós sense caràcter oficial)

8 remisiones internas, 0 no resuelven. -/
theorem «L2018002».remisiones : bienFormada «L2018002» = true ∧ fallos «L2018002» = [] := by
  decide +kernel

end AdLaw.Normas
