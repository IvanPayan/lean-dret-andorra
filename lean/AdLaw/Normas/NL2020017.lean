import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 17/2020, del 4 de desembre, de text consolidat del Codi de Duana (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2020017» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], false, true⟩,
    ⟨6291456064, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨25165824000, [1, 2, 3], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨195035136000, [], false, true⟩,
    ⟨195035136064, [1, 2, 3], false, true⟩,
    ⟨195035136128, [], false, true⟩,
    ⟨195035136192, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨195035136256, [], false, true⟩,
    ⟨195035136384, [1, 2], false, true⟩,
    ⟨195035136448, [1, 2], false, true⟩,
    ⟨195035136512, [1, 2, 3], false, true⟩,
    ⟨195035136576, [1, 2], false, true⟩,
    ⟨195035136640, [], false, true⟩]
  citas := [
    ⟨6, 195035136000, none, false⟩,
    ⟨0, 195035136064, some 1, false⟩,
    ⟨1, 195035136064, some 1, false⟩,
    ⟨4, 195035136064, none, false⟩,
    ⟨7, 195035136064, some 1, false⟩,
    ⟨9, 195035136064, some 1, false⟩,
    ⟨10, 195035136064, some 1, false⟩,
    ⟨17, 195035136064, none, false⟩,
    ⟨5, 195035136192, none, false⟩,
    ⟨8, 195035136192, none, false⟩,
    ⟨15, 195035136192, some 2, false⟩,
    ⟨18, 195035136256, none, false⟩,
    ⟨2, 195035136384, some 1, false⟩,
    ⟨3, 195035136384, none, false⟩,
    ⟨11, 195035136384, none, false⟩,
    ⟨12, 195035136384, some 2, false⟩,
    ⟨13, 195035136384, none, false⟩,
    ⟨14, 195035136384, some 1, false⟩,
    ⟨16, 195035136384, none, false⟩]

/-- Llei 17/2020, del 4 de desembre, de text consolidat del Codi de Duana (Text refós sense caràcter oficial)

19 remisiones internas, 0 no resuelven. -/
theorem «L2020017».remisiones : bienFormada «L2020017» = true ∧ fallos «L2020017» = [] := by
  decide +kernel

end AdLaw.Normas
