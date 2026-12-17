import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei reguladora de les mesures per garantir la transició cap a l'euro al Principat d'Andorra, de l'11 d'octubre del 2000 (Text refós sense caràcter oficial) — cuerpo 0: texto principal (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L20001011A_c0» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [], false, true⟩]
  citas := [
    ⟨0, 2097152000, none, false⟩,
    ⟨1, 2097152000, none, true⟩,
    ⟨4, 2097152000, none, false⟩,
    ⟨7, 2097152000, none, true⟩,
    ⟨2, 8388608000, none, false⟩,
    ⟨5, 8388608000, none, true⟩,
    ⟨3, 10485760000, none, false⟩,
    ⟨6, 10485760000, none, true⟩]

/-- Llei reguladora de les mesures per garantir la transició cap a l'euro al Principat d'Andorra, de l'11 d'octubre del 2000 (Text refós sense caràcter oficial) — cuerpo 0: texto principal

8 remisiones internas, 0 no resuelven. -/
theorem «L20001011A_c0».remisiones : bienFormada «L20001011A_c0» = true ∧ fallos «L20001011A_c0» = [] := by
  decide +kernel

/-- Llei reguladora de les mesures per garantir la transició cap a l'euro al Principat d'Andorra, de l'11 d'octubre del 2000 (Text refós sense caràcter oficial) — cuerpo 1: Reglament (CE) núm. 1103/97 del Consell del 17 de juny de 1997 sobre determinades disposicions relatives a la introducció de l’euro (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L20001011A_c1» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩]
  citas := [
    ⟨0, 8388608000, none, false⟩]

/-- Llei reguladora de les mesures per garantir la transició cap a l'euro al Principat d'Andorra, de l'11 d'octubre del 2000 (Text refós sense caràcter oficial) — cuerpo 1: Reglament (CE) núm. 1103/97 del Consell del 17 de juny de 1997 sobre determinades disposicions relatives a la introducció de l’euro

1 remisiones internas, 0 no resuelven. -/
theorem «L20001011A_c1».remisiones : bienFormada «L20001011A_c1» = true ∧ fallos «L20001011A_c1» = [] := by
  decide +kernel

/-- Llei reguladora de les mesures per garantir la transició cap a l'euro al Principat d'Andorra, de l'11 d'octubre del 2000 (Text refós sense caràcter oficial) — cuerpo 2: Reglament (CE) núm. 974/98 del Consell del 3 de maig de 1998 sobre la introducció de l’euro (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L20001011A_c2» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [1, 2], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [], false, true⟩]
  citas := [
    ⟨0, 12582912000, none, false⟩,
    ⟨9, 12582912000, some 1, false⟩,
    ⟨10, 12582912000, some 1, false⟩,
    ⟨1, 14680064000, none, false⟩,
    ⟨2, 16777216000, none, false⟩,
    ⟨3, 18874368000, none, false⟩,
    ⟨6, 29360128000, none, false⟩,
    ⟨4, 31457280000, none, false⟩,
    ⟨5, 31457280000, none, false⟩,
    ⟨7, 31457280000, none, false⟩,
    ⟨8, 33554432000, none, false⟩]

/-- Llei reguladora de les mesures per garantir la transició cap a l'euro al Principat d'Andorra, de l'11 d'octubre del 2000 (Text refós sense caràcter oficial) — cuerpo 2: Reglament (CE) núm. 974/98 del Consell del 3 de maig de 1998 sobre la introducció de l’euro

11 remisiones internas, 0 no resuelven. -/
theorem «L20001011A_c2».remisiones : bienFormada «L20001011A_c2» = true ∧ fallos «L20001011A_c2» = [] := by
  decide +kernel

/-- Llei reguladora de les mesures per garantir la transició cap a l'euro al Principat d'Andorra, de l'11 d'octubre del 2000 (Text refós sense caràcter oficial) — cuerpo 3: Reglament (CE) núm. 2866/98 del Consell del 31 de desembre de 1998 sobre els tipus de conversió entre l’euro i les monedes dels estats membres que adopten l’euro (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L20001011A_c3» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩]
  citas := []

/-- Llei reguladora de les mesures per garantir la transició cap a l'euro al Principat d'Andorra, de l'11 d'octubre del 2000 (Text refós sense caràcter oficial) — cuerpo 3: Reglament (CE) núm. 2866/98 del Consell del 31 de desembre de 1998 sobre els tipus de conversió entre l’euro i les monedes dels estats membres que adopten l’euro

0 remisiones internas, 0 no resuelven. -/
theorem «L20001011A_c3».remisiones : bienFormada «L20001011A_c3» = true ∧ fallos «L20001011A_c3» = [] := by
  decide +kernel

end AdLaw.Normas
