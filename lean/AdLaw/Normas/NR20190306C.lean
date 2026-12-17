import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 6 de març del 2019, que regula el funcionament del Registre Nacional de Voluntats Anticipades (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20190306C» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩]
  citas := [
    ⟨0, 14680064000, none, true⟩]

/-- Reglament, del 6 de març del 2019, que regula el funcionament del Registre Nacional de Voluntats Anticipades

1 remisiones internas, 1 no resuelven:
* cita 0: Article 3. Inscripció al Registre → «article 7» (explícita): `articuloNoExiste` -/
theorem «R20190306C».remisiones : bienFormada «R20190306C» = true ∧ fallos «R20190306C» = [
      ⟨0, .articuloNoExiste⟩] := by
  decide +kernel

end AdLaw.Normas
