import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 35/2010, del 3 de juny, de règim d’autorització per a la creació de noves entitats operatives del sistema financer andorrà (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2010035» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [1, 2], false, true⟩,
    ⟨44040192000, [], false, true⟩]
  citas := [
    ⟨7, 10485760000, some 1, false⟩,
    ⟨15, 10485760000, some 1, false⟩,
    ⟨6, 16777216000, none, false⟩,
    ⟨10, 20971520000, none, true⟩,
    ⟨0, 23068672000, none, true⟩,
    ⟨5, 23068672000, none, false⟩,
    ⟨8, 23068672000, none, true⟩,
    ⟨11, 23068672000, none, true⟩,
    ⟨1, 25165824000, none, true⟩,
    ⟨12, 25165824000, none, true⟩,
    ⟨14, 25165824000, none, true⟩,
    ⟨2, 27262976000, none, true⟩,
    ⟨13, 27262976000, none, true⟩,
    ⟨3, 29360128000, none, true⟩,
    ⟨9, 29360128000, none, true⟩,
    ⟨4, 31457280000, none, false⟩]

/-- Llei 35/2010, del 3 de juny, de règim d’autorització per a la creació de noves entitats operatives del sistema financer andorrà (Text refós sense caràcter oficial)

16 remisiones internas, 0 no resuelven. -/
theorem «L2010035».remisiones : bienFormada «L2010035» = true ∧ fallos «L2010035» = [] := by
  decide +kernel

end AdLaw.Normas
