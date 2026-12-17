import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 14 de maig del 2019, de l’impost sobre transmissions patrimonials immobiliàries (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20190514A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, false⟩,
    ⟨3, 8388608000, some 11, false⟩,
    ⟨1, 12582912000, none, true⟩,
    ⟨5, 18874368000, none, false⟩,
    ⟨2, 20971520000, none, true⟩,
    ⟨4, 25165824000, none, false⟩]

/-- Reglament, del 14 de maig del 2019, de l’impost sobre transmissions patrimonials immobiliàries (Text refós sense caràcter oficial)

6 remisiones internas, 1 no resuelven:
* cita 3: Article 10. Comprovació de valors → «apartat 11 de l’article 4» (implícita): `apartadoNoExiste` -/
theorem «R20190514A».remisiones : bienFormada «R20190514A» = true ∧ fallos «R20190514A» = [
      ⟨3, .apartadoNoExiste⟩] := by
  decide +kernel

end AdLaw.Normas
