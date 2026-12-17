import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 24 de juliol del 2024, que regula les obligacions de facturació (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20240724A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4], false, true⟩,
    ⟨37748736000, [1, 2, 3], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4], false, true⟩,
    ⟨41943040000, [1, 2], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [1, 2], false, true⟩,
    ⟨48234496000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨50331648000, [1, 2], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, true⟩,
    ⟨1, 8388608000, none, true⟩,
    ⟨3, 12582912000, none, false⟩,
    ⟨4, 12582912000, none, false⟩,
    ⟨5, 14680064000, none, false⟩,
    ⟨6, 16777216000, none, false⟩,
    ⟨7, 23068672000, none, false⟩,
    ⟨2, 31457280128, none, true⟩,
    ⟨12, 33554432000, none, false⟩,
    ⟨8, 37748736000, none, false⟩,
    ⟨10, 46137344000, none, true⟩,
    ⟨11, 48234496000, none, true⟩,
    ⟨13, 48234496000, some 1, false⟩,
    ⟨14, 48234496000, some 3, false⟩,
    ⟨15, 48234496000, some 1, false⟩,
    ⟨16, 48234496000, some 4, false⟩,
    ⟨9, 109051904000, none, false⟩]

/-- Reglament, del 24 de juliol del 2024, que regula les obligacions de facturació (Text refós sense caràcter oficial)

17 remisiones internas, 2 no resuelven:
* cita 2: Article 6. Compliment de l’obligació d’expedir factura per part del client destinatari o d’un tercer → «article 15 ter» (explícita): `articuloNoExiste`
* cita 9: Article 21. Normativa aplicable → «article 52» (implícita): `articuloNoExiste` -/
theorem «R20240724A».remisiones : bienFormada «R20240724A» = true ∧ fallos «R20240724A» = [
      ⟨2, .articuloNoExiste⟩,
      ⟨9, .articuloNoExiste⟩] := by
  decide +kernel

end AdLaw.Normas
