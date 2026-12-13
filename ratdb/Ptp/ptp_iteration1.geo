// Iteration 1: uniquement l'argon liquide et le revetement pTP existants.
// Les dimensions ci-dessous sont en mm. Pour les volumes "box", size contient
// les demi-longueurs (convention Geant4/RAT-PAC).

{
  name: "GEO",
  index: "world",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "",
  type: "box",
  size: [1000.0, 1000.0, 1000.0],
  material: "air",
  invisible: 1
}

// Grand volume de LAr qui contient la source et le film pTP.
// Le film couvre 450 x 495 mm dans le plan Y-Z, comme dans la configuration
// de reference; l'argon est assez epais en X pour laisser de la place aux photons.
{
  name: "GEO",
  index: "LAr_main",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "world",
  type: "box",
  size: [20.0, 250.0, 250.0],
  position: [0.0, 0.0, 0.0],
  material: "LAr",
  color: [0.35, 0.55, 0.8, 0.15],
  drawstyle: "solid"
}

// Film pTP de 2 um d'epaisseur.
// PTPCoatingFactory utilise des demi-longueurs: box_length=0.001 mm donne
// une epaisseur totale de 0.002 mm. Le plan du film est normal a l'axe X.
// On garde le materiau et les proprietes optiques PTP de la base existante.
{
  name: "GEO",
  index: "PTP",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "PTPCoating",
  box_length: 0.001,
  box_width: 225.0,
  box_thickness: 247.5,
  position: [-5.0, 0.0, 0.0],
  material: "PTP",
  coating_material: "PTP",
  finish: "polished",
  model: "unified",
  surfaceType: "dielectric_dielectric",
  polish: 1.0,
  sigma_alpha: 0.0,
  coating_color: [0.9, 0.15, 0.15, 0.8],
  drawstyle: "solid"
}

// Petit volume d'air qui marque la position de generation des photons.
// Le generateur utilise lui aussi cette position; ce volume aide a la reperer
// visuellement et n'ajoute aucun materiau optique specifique a cette iteration.
{
  name: "GEO",
  index: "genVol",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [0.001, 1.0, 1.0],
  position: [-5.201, 0.0, 0.0],
  material: "air",
  color: [1.0, 0.8, 0.1, 0.8],
  drawstyle: "solid"
}
