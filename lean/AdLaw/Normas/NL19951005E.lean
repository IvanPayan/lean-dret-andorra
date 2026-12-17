import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei d’ordenació de la cartografia, del 5 d’octubre de 1995 (texto servido por el Portal Jurídic el 2026-12-16) -/
def «L19951005E» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩]
  citas := [
    ⟨0, 6291456000, some 2, false⟩]

/-- Llei d’ordenació de la cartografia, del 5 d’octubre de 1995

1 remisiones internas, 0 no resuelven. -/
theorem «L19951005E».remisiones : bienFormada «L19951005E» = true ∧ fallos «L19951005E» = [] := by
  decide +kernel

end AdLaw.Normas
