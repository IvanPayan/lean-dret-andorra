import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 11/2026, del 4 de juny, d’aprovació del règim jurídic aplicable als contractes d’arrendament d’habitatge per a residència habitual i permanent per al període 2027-2030 (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2026011» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4], false, true⟩,
    ⟨12582912000, [], false, true⟩]
  citas := [
    ⟨10, 2097152000, none, true⟩,
    ⟨11, 2097152000, none, true⟩,
    ⟨18, 2097152000, some 3, false⟩,
    ⟨19, 2097152000, none, false⟩,
    ⟨21, 2097152000, none, true⟩,
    ⟨22, 2097152000, some 1, true⟩,
    ⟨0, 4194304000, none, false⟩,
    ⟨2, 4194304000, none, false⟩,
    ⟨4, 4194304000, none, false⟩,
    ⟨6, 4194304000, none, false⟩,
    ⟨8, 4194304000, none, true⟩,
    ⟨12, 4194304000, none, true⟩,
    ⟨13, 4194304000, none, true⟩,
    ⟨14, 4194304000, none, true⟩,
    ⟨16, 4194304000, none, true⟩,
    ⟨23, 4194304000, none, true⟩,
    ⟨1, 6291456000, none, false⟩,
    ⟨3, 6291456000, none, false⟩,
    ⟨5, 6291456000, none, false⟩,
    ⟨7, 6291456000, none, false⟩,
    ⟨9, 6291456000, none, true⟩,
    ⟨15, 6291456000, none, true⟩,
    ⟨17, 6291456000, none, true⟩,
    ⟨20, 6291456000, none, true⟩,
    ⟨24, 6291456000, none, true⟩]

/-- Llei 11/2026, del 4 de juny, d’aprovació del règim jurídic aplicable als contractes d’arrendament d’habitatge per a residència habitual i permanent per al període 2027-2030

25 remisiones internas, 0 no resuelven. -/
theorem «L2026011».remisiones : bienFormada «L2026011» = true ∧ fallos «L2026011» = [] := by
  decide +kernel

end AdLaw.Normas
