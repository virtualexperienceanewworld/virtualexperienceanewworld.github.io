Models in this folder

Every model is stored gzipped (name.glb.gz); the game unpacks it in the browser (src/12-materials.js). gunzip a file
to open it in a 3D tool. Below, "name.glb" means name.glb.gz.

boulder.glb
  Poly Haven "boulder_01" (https://polyhaven.com/a/boulder_01), CC0 1.0 (public domain).
  Simplified to 5,000 triangles, meshopt-compressed, WebP textures (1024 px).

islander_scan.glb  (Creative Commons Attribution 4.0, https://creativecommons.org/licenses/by/4.0/)
  "Human 3D model scanned with iPhone X" by in3D_io  https://sketchfab.com/3d-models/human-3d-model-scanned-with-iphone-x-73e467dfc8a04914bb314a9410077858
  Changes: its own animation removed, WebP texture, meshopt geometry; texture retouched (collar smear, blurred crown,
  hand tone) and a roughness map added (derived from the texture). The game retargets the Quaternius animations
  below onto its 27-bone skeleton at load time.

islander.glb, islander_moves.glb
  Quaternius "Universal Base Characters" (Superhero Male, Standard version) and
  "Universal Animation Library" and "Universal Animation Library 2" (Standard versions), https://quaternius.com
  The downloaded packs (December 2025 releases) are licensed CC0 1.0, as stated in their bundled
  License files. Quaternius now publishes new releases under the Quaternius Asset License, which allows
  use in games but not redistribution of the assets on their own; please do not extract these files
  for use as standalone assets. islander_moves.glb holds only the 41 animations the game plays (24 from the
  first library, 17 from the second, merged by bone name; both rigs are the same).

goat.glb, hen.glb, rooster.glb  (Creative Commons Attribution 4.0, https://creativecommons.org/licenses/by/4.0/)
  "Goat" by GerardoA400            https://sketchfab.com/3d-models/goat-5d7431517b634f4e9e8c0f3729cd9c59
  "Chicken" by MAXDESIGN-3D        https://sketchfab.com/3d-models/chicken-4ab19d3a675343959815ae770f8b178e
  "Chicken walk" by LostBoyz2078   https://sketchfab.com/3d-models/chicken-walk-4f17286860b84c90b8e0671003a896a8
  Changes: textures resized to WebP (1024 px; the goat's and hen's to 512 px), geometry meshopt-compressed; scaled and turned in the game,
  with leg and neck motion added in code.

props/  (Poly Haven, CC0 1.0, https://polyhaven.com)
  binoculars, wooden_lantern_01, Rockingchair_01, lambis_shell, stone_01, bananas, wine_barrel_01,
  wooden_crate_01, planter_pot_clay, wicker_basket_02. 1K WebP textures, meshopt geometry.

trees/ (Sketchfab, Creative Commons Attribution 4.0, https://creativecommons.org/licenses/by/4.0/)
  palm_crown.glb                        "Coconut Palm" by evolveduk  https://sketchfab.com/3d-models/coconut-palm-26e787f2ff2e4c0fb004c3b0210805a3  (one crown of the pair, without trunk or nuts, on every coconut palm)
  koa.glb, koa_far.glb                  "Acacia tree" by evolveduk  https://sketchfab.com/3d-models/acacia-tree-bb14c2bb679b4d0bb1c578a27e2ddabf  (used as koa)
  banyan.glb, banyan_far.glb            "Chinese Banyan (Ficus Microcarpa)" by Valery.Li  https://sketchfab.com/3d-models/chinese-banyan-ficus-microcarpa-2a0dbcdf8f5d48f5ad79987c7a8170ce
  loulu_crown.glb, loulu_crown_far.glb  "[FREE] Livistona Chinensis - Fan Palm" by AllQuad  https://sketchfab.com/3d-models/free-livistona-chinensis-fan-palm-f59bab2a81244b869e1ca5aefd4ad94a  (the loulu's crown)
  ohia_shrub.glb, ohia_shrub_far.glb    "Realistic HD Bottlebrush laevis (1/20)" by PlantCatalog  https://sketchfab.com/3d-models/realistic-hd-bottlebrush-laevis-120-17859f7b38784420bdefe734533b0263  (young ʻōhiʻa)
  Changes: leaves thinned and simplified into near and far versions, WebP textures, meshopt geometry. Source and licence are also in each file's asset extras.

trees/  (Poly Haven, CC0 1.0, https://polyhaven.com)
  island_tree_01, island_tree_02, island_tree_03, tree_small_02, each as <name>.glb (near) and
  <name>_far.glb (distant). Stand-ins: island_tree_01 as ʻōhiʻa and kukui; island_tree_02 as ʻulu
  and ʻōhiʻa ʻai; island_tree_03 as milo; tree_small_02 as wiliwili. Leaf cards thinned, enlarged and simplified
  (about 30-45k triangles near, 5-9k far), trunks simplified, 1K/512 px WebP textures, meshopt geometry.

fern.glb, anthurium.glb  (Poly Haven "fern_02" and "anthurium_botany_01", CC0 1.0)
  The undergrowth. Anthuriums simplified to 4,000 triangles per plant; 1K WebP textures.

fauna/  (Creative Commons Attribution 4.0, https://creativecommons.org/licenses/by/4.0/)
  deer.glb         "Deer" by chemchamroeun1988  https://sketchfab.com/3d-models/deer-144b33ab9e3345cb92b41bf297a38b7d  (used as the axis deer (kia))
  boar.glb         "Wild Boar" by emptypen2477  https://sketchfab.com/3d-models/wild-boar-0a4b91157dac470a9551755bcad9b5b3  (used as the wild pig (puaʻa); 7 of its 84 animations kept, untextured, so its coat is shaded in code)
  bat.glb          "Bat" by matisosanimation  https://sketchfab.com/3d-models/bat-28af38de4d2c401d809148c7f63a73f9  (used as the ʻōpeʻapeʻa)
  butterfly.glb    "Animated Flying Fluttering Butterfly Loop" by LasquetiSpice  https://sketchfab.com/3d-models/animated-flying-fluttering-butterfly-loop-80f8d9a6dadc411e89ca366cb0cfb0d9  (used as the Kamehameha butterfly, tinted)
  chameleon.glb    "Chameleon" by nikohard  https://sketchfab.com/3d-models/chameleon-c91b9fad77fc4af998da3ea252037fad  (used as the Jackson's chameleon, recoloured green)
  owl.glb          "Common Barn Owl" by cmp_innovation_studio  https://sketchfab.com/3d-models/common-barn-owl-19c989a6681145bc999c332699eb852e  (used as the pueo, tinted brown)
  hawk.glb         "Red-tailed Hawk - in Flight" by OSU.Multimedia  https://sketchfab.com/3d-models/red-tailed-hawk-in-flight-4abcab5af9044a939fb5a55bff9e5000  (used as the ʻio)
  goose.glb        "Canada Goose" by cmp_innovation_studio  https://sketchfab.com/3d-models/canada-goose-50f4ace96846465f85f2e9a9f5c84453  (used as the nēnē)
  ferret.glb       "Ferret" by sdpm  https://sketchfab.com/3d-models/ferret-a5c717c20b08461aa1d9ce462f3e019e  (used as the mongoose, tinted)
  hummer.glb       "Animated Hovering Flying Hummingbird Loop" by LasquetiSpice  https://sketchfab.com/3d-models/animated-hovering-flying-hummingbird-loop-102884713a2742ce829e368d2a790c45  (used as the ʻiʻiwi and ʻapapane, recoloured)
  Changes: textures resized to 512-1024 px WebP, geometry and animation meshopt-compressed and some simplified, unused animations removed,
  display bases cut away; recoloured or tinted in the game, and legs swung in code where the model has no rig.

clutter/  (Poly Haven, CC0 1.0, https://polyhaven.com)
  dead_tree_trunk.glb, tree_stump_01.glb, rock_moss_set_01.glb, root_cluster_01.glb: the forest floor.
  Simplified to 2,500-3,500 triangles each (the rock set's rocks are separate variants), 1K WebP textures, meshopt geometry.
