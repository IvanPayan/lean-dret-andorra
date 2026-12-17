import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 22 de setembre del 2021, del mercat nacional de compensació d’emissions de gasos amb efecte d’hivernacle (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20210922C» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [], false, true⟩]
  citas := [
    ⟨0, 8388608000, none, true⟩,
    ⟨1, 10485760000, none, false⟩,
    ⟨2, 14680064000, none, false⟩,
    ⟨3, 14680064000, none, true⟩,
    ⟨4, 16777216000, some 7, false⟩,
    ⟨5, 16777216000, none, true⟩]

/-- Reglament, del 22 de setembre del 2021, del mercat nacional de compensació d’emissions de gasos amb efecte d’hivernacle

6 remisiones internas, 1 no resuelven:
* cita 4: Article 12. Drets i obligacions dels promotors dels projectes de compensació → «punt 7 de l’article 8» (implícita): `apartadoNoExiste` -/
theorem «R20210922C».remisiones : bienFormada «R20210922C» = true ∧ fallos «R20210922C» = [
      ⟨4, .apartadoNoExiste⟩] := by
  decide +kernel

end AdLaw.Normas
