// Iteration 2: LAr + pTP existant + silice fondue.
// Aucun PMMA-BBT, reflecteur ni SiPM n'est ajoute dans cette etape.
//
// Toutes les dimensions sont en mm. Pour les volumes de type "box", "size"
// contient les demi-longueurs, comme attendu par RAT-PAC/Geant4.
// La factory PTPCoating recoit egalement des demi-dimensions.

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

// Volume d'argon liquide commun a la source, au pTP et a la silice.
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

// Film pTP existant, epaisseur totale 0.002 mm (2 um).
// Il est normal a X et couvre 450 x 495 mm dans le plan Y-Z.
// Sa face +X est en contact avec la silice, comme dans la pile optique testee.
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

// Plaque de silice fondue de 1.75 mm d'epaisseur.
// Le materiau delta_fused_silica et ses proprietes optiques sont deja definis
// dans les bases RATDB du projet. Son indice nominal est n=1.46 dans la bande
// visible; le LAr a un indice plus faible, permettant le guidage par TIR.
// La plaque touche exactement la face +X du pTP:
// pTP:    x = [-5.001, -4.999] mm
// silice: x = [-4.999, -3.249] mm
{
  name: "GEO",
  index: "Fused_Silica_Substrate",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [0.875, 225.0, 247.5],
  position: [-4.124, 0.0, 0.0],
  material: "delta_fused_silica",
  color: [0.65, 0.8, 0.95, 0.45],
  drawstyle: "solid"
}

// Petit volume d'air qui repere le point de depart a 0.1 mm en amont du pTP.
// La source du macro utilise le meme centre; le volume n'est pas le generateur.
{
  name: "GEO",
  index: "genVol",
  valid_begin: [0, 0],
  valid_end: [0, 0],
  mother: "LAr_main",
  type: "box",
  size: [0.001, 1.0, 1.0],
  position: [-5.101, 0.0, 0.0],
  material: "air",
  color: [1.0, 0.8, 0.1, 0.8],
  drawstyle: "solid"
}
