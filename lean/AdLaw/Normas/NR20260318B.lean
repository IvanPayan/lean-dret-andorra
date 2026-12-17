import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 18 de març del 2026. regulador del procediment per a la cancel·lació d’ofici de la inscripció de l’HUT al Registre d’habitatges d’ús turístic (HUT) i d’empreses de gestió d’habitatges d’ús turístic (EGHUT) per inactivitat (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20260318B» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [], false, true⟩]
  citas := []

/-- Reglament, del 18 de març del 2026. regulador del procediment per a la cancel·lació d’ofici de la inscripció de l’HUT al Registre d’habitatges d’ús turístic (HUT) i d’empreses de gestió d’habitatges d’ús turístic (EGHUT) per inactivitat

0 remisiones internas, 0 no resuelven. -/
theorem «R20260318B».remisiones : bienFormada «R20260318B» = true ∧ fallos «R20260318B» = [] := by
  decide +kernel

end AdLaw.Normas
