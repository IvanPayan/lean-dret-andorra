import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei de regulació del règim disciplinari del sistema financer, del 27 de novembre de 1997 (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-16) -/
def «L19971127A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], true, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4], false, true⟩,
    ⟨20971520000, [], true, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [1, 3, 4, 5, 6], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [1, 2, 3, 4, 5], false, true⟩]
  citas := [
    ⟨3, 4194304000, none, false⟩,
    ⟨4, 4194304000, none, false⟩,
    ⟨5, 4194304000, none, true⟩,
    ⟨6, 4194304000, some 1, false⟩,
    ⟨7, 4194304000, some 2, false⟩,
    ⟨13, 4194304000, some 1, false⟩,
    ⟨14, 4194304000, some 2, false⟩,
    ⟨18, 4194304000, some 1, false⟩,
    ⟨19, 4194304000, some 2, false⟩,
    ⟨26, 4194304000, none, true⟩,
    ⟨1, 31457280000, none, false⟩,
    ⟨2, 33554432000, none, false⟩,
    ⟨0, 39845888000, none, false⟩,
    ⟨23, 67108864000, none, false⟩,
    ⟨8, 96468992000, none, false⟩,
    ⟨15, 96468992000, none, false⟩,
    ⟨24, 100663296000, none, false⟩,
    ⟨25, 113246208000, none, false⟩,
    ⟨9, 117440512000, none, false⟩,
    ⟨16, 117440512000, none, false⟩,
    ⟨22, 163577856000, none, false⟩,
    ⟨12, 169869312000, none, false⟩,
    ⟨21, 169869312000, none, false⟩,
    ⟨10, 203423744000, some 1, false⟩,
    ⟨17, 203423744000, some 1, false⟩,
    ⟨11, 205520896000, none, false⟩,
    ⟨20, 205520896000, none, false⟩]

/-- Llei de regulació del règim disciplinari del sistema financer, del 27 de novembre de 1997 (Text refós sense caràcter oficial)

27 remisiones internas, 14 no resuelven:
* cita 23: Article 16. Infraccions greus → «article 32» (implícita): `articuloNoExiste`
* cita 8: Article 15. Infraccions molt greus → «articles 46 i 56» (implícita): `articuloNoExiste`
* cita 15: Article 16. Infraccions greus → «articles 46 i 56» (implícita): `articuloNoExiste`
* cita 24: Article 16. Infraccions greus → «article 48» (implícita): `articuloNoExiste`
* cita 25: Article 16. Infraccions greus → «article 54» (implícita): `articuloNoExiste`
* cita 9: Article 15. Infraccions molt greus → «articles 46 i 56» (implícita): `articuloNoExiste`
* cita 16: Article 16. Infraccions greus → «articles 46 i 56» (implícita): `articuloNoExiste`
* cita 22: Article 16. Infraccions greus → «article 78» (implícita): `articuloNoExiste`
* cita 12: Article 15. Infraccions molt greus → «article 81» (implícita): `articuloNoExiste`
* cita 21: Article 16. Infraccions greus → «article 81» (implícita): `articuloNoExiste`
* cita 10: Article 15. Infraccions molt greus → «apartat 1 de l’article 97» (implícita): `articuloNoExiste`
* cita 17: Article 16. Infraccions greus → «apartat 1 de l’article 97» (implícita): `articuloNoExiste`
* cita 11: Article 15. Infraccions molt greus → «article 98» (implícita): `articuloNoExiste`
* cita 20: Article 16. Infraccions greus → «article 98» (implícita): `articuloNoExiste` -/
theorem «L19971127A».remisiones : bienFormada «L19971127A» = true ∧ fallos «L19971127A» = [
      ⟨23, .articuloNoExiste⟩,
      ⟨8, .articuloNoExiste⟩,
      ⟨15, .articuloNoExiste⟩,
      ⟨24, .articuloNoExiste⟩,
      ⟨25, .articuloNoExiste⟩,
      ⟨9, .articuloNoExiste⟩,
      ⟨16, .articuloNoExiste⟩,
      ⟨22, .articuloNoExiste⟩,
      ⟨12, .articuloNoExiste⟩,
      ⟨21, .articuloNoExiste⟩,
      ⟨10, .articuloNoExiste⟩,
      ⟨17, .articuloNoExiste⟩,
      ⟨11, .articuloNoExiste⟩,
      ⟨20, .articuloNoExiste⟩] := by
  decide +kernel

end AdLaw.Normas
