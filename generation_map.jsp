<%@ page contentType="application/json; charset=UTF-8" pageEncoding="UTF-8" %>
<%
  // VoxelPrime 26.12.02.50 WEB GL - Générateur de carte (25 biomes, ~1 milliard de graines)
  String rawSeed = request.getParameter("seed");
  long seedVal;
  if (rawSeed == null || rawSeed.trim().isEmpty()) {
    seedVal = (long)(Math.random() * 999999999L) + 1L;
  } else {
    long h = 1469598103934665603L;
    for (int i = 0; i < rawSeed.length(); i++) {
      h ^= rawSeed.charAt(i);
      h *= 1099511628211L;
    }
    seedVal = (Math.abs(h) % 999999999L) + 1L;
  }

  String[] biomes25 = {
    "ocean_profond", "recif_corallien", "plage_douce", "plage_galets", "plaines_verdoyantes",
    "prairie_fleurie", "foret_temperee", "foret_bouleaux", "taiga_neigeuse", "sapiniere_alpine",
    "hautes_montagnes", "pics_enneiges", "desert_dunes", "oasis_aride", "canyon_mesa",
    "badlands_rouges", "savane_acacias", "marais_brumeux", "mangrove_tropicale", "jungle_dense",
    "toundra_glacee", "vallee_cristalline", "terres_etherees", "collines_volcaniques", "plateaux_anciens"
  };

  out.print("{");
  out.print("\"version\": \"26.12.02.50\",");
  out.print("\"seed\": " + seedVal + ",");
  out.print("\"max_seeds\": 1000000000,");
  out.print("\"water_level\": 42,");
  out.print("\"smooth_beaches\": true,");
  out.print("\"smooth_cliffs\": true,");
  out.print("\"biome_count\": " + biomes25.length + ",");
  out.print("\"biomes\": [");
  for (int i = 0; i < biomes25.length; i++) {
    out.print("\"" + biomes25[i] + "\"" + (i < biomes25.length - 1 ? ", " : ""));
  }
  out.print("]}");
%>
