// Gallery of zoomable images. Tiles are served by STScI (NASA's Roman Space Telescope first images, Dec 2026).
// Credit: NASA, STScI, Caltech/IPAC.
// margins = [left, top, right, bottom] as fractions of image WIDTH: crops the black jagged mosaic edges.
// (STScI tiles have no CORS, so automatic edge detection falls back to these values.)
window.GALLERY = [
  {
    id: "orion",
    title: { uk: "Туманність Оріона", en: "Orion Nebula" },
    desc: {
      uk: "Найближча до нас велика «колиска» зірок. Мозаїка з 8 кадрів.",
      en: "The nearest massive star-forming region. An 8-field mosaic."
    },
    dzi: { url: "https://stsci-opo.org/STScI-01M8PTVR3M16AVNEX6S6D1HV45/manifest_files/",
           format: "jpg", overlap: 1, tileSize: 256, width: 55320, height: 57844 },
    margins: [0.025, 0.055, 0.035, 0.12]
  },
  {
    id: "carina",
    title: { uk: "Туманність Кіля", en: "Carina Nebula Complex" },
    desc: {
      uk: "Мозаїка на мільярд пікселів: зоряні скупчення серед кольорових хмар газу.",
      en: "A billion-pixel mosaic of star clusters among glowing gas clouds."
    },
    dzi: { url: "https://stsci-opo.org/STScI-01M8T3MQVVB82KNJ2RBHKEM0ND/manifest_files/",
           format: "jpg", overlap: 1, tileSize: 256, width: 45680, height: 28406 },
    margins: [0.075, 0.01, 0.075, 0.01]
  },
  {
    id: "milkyway",
    title: { uk: "Центр Чумацького Шляху", en: "Milky Way Core" },
    desc: {
      uk: "Серце нашої Галактики: 28 кадрів і близько 300 мільйонів зірок.",
      en: "The heart of our galaxy: 28 fields and about 300 million stars."
    },
    dzi: { url: "https://stsci-opo.org/STScI-01M8S7KHFSSGZG3Y26GBBRKDS8/manifest_files/",
           format: "jpg", overlap: 1, tileSize: 256, width: 97501, height: 107819 },
    margins: [0.055, 0.025, 0.06, 0.03]
  },
  {
    id: "lmc",
    title: { uk: "Велика Магелланова Хмара", en: "Large Magellanic Cloud" },
    desc: {
      uk: "Щільна центральна смуга галактики-супутника: 10–15 мільйонів зірок.",
      en: "The dense central bar of our satellite galaxy: 10–15 million stars."
    },
    dzi: { url: "https://stsci-opo.org/STScI-01M84PD57MCHYM3B4JF4878WPS/manifest_files/",
           format: "jpg", overlap: 1, tileSize: 256, width: 52205, height: 31171 },
    margins: [0.06, 0.06, 0.06, 0.14]
  },
  {
    id: "fornax",
    title: { uk: "Галактика-привид Fornax A", en: "Ghostly Galaxy Fornax A" },
    desc: {
      uk: "Fornax A і сусідня NGC 1317 з ледь помітними оболонками від злиття галактик.",
      en: "Fornax A and neighbouring NGC 1317, with faint shells left by galaxy mergers."
    },
    dzi: { url: "https://stsci-opo.org/STScI-01M89HW1PJ88FH3T7X9EATNR95/manifest_files/",
           format: "png", overlap: 1, tileSize: 256, width: 30237, height: 19976 },
    margins: [0.005, 0.105, 0.005, 0.115]
  }
];

// Helpers shared by the site and the viewer
window.DZI_UTIL = {
  maxLevel: function (d) { return Math.ceil(Math.log2(Math.max(d.width, d.height))); },
  // Level whose whole image fits in `px` pixels (on the longer side)
  levelFor: function (d, px) {
    var k = Math.max(0, Math.ceil(Math.log2(Math.max(d.width, d.height) / px)));
    var level = this.maxLevel(d) - k;
    return { level: level, w: Math.ceil(d.width / Math.pow(2, k)), h: Math.ceil(d.height / Math.pow(2, k)) };
  },
  tileUrl: function (d, level, x, y) { return d.url + level + "/" + x + "_" + y + "." + d.format; }
};
