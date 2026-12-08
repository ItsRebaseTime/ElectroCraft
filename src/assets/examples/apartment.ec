{
  "format": "homecraft",
  "version": 2,
  "name": "Apartment",
  "author": "HomeCraft examples",
  "revision": "A",
  "created": "2026-12-08T19:07:09.454Z",
  "modified": "2026-12-08T19:07:10.161Z",
  "settings": {
    "markingStandard": "iec81346",
    "phaseColors": {
      "L1": "brown",
      "L2": "black",
      "L3": "grey"
    },
    "usPhaseColors": {
      "L1": "black",
      "L2": "red",
      "L3": "blue"
    },
    "insulation": "standard"
  },
  "panels": [
    {
      "id": "ppjnw5k0",
      "name": "Apartment board",
      "floor": "3rd floor",
      "room": "Hall",
      "code": "DB1",
      "rails": [
        {
          "id": "main",
          "modules": 24
        },
        {
          "id": "g0",
          "modules": 24
        },
        {
          "id": "g1",
          "modules": 24
        }
      ],
      "items": [
        {
          "id": "irmb6jto",
          "defId": "load",
          "x": 30,
          "y": -218,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 60,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting: Kitchen",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 2 outlets, about 7.3 m, 3rd floor",
          "link": {
            "circuit": "cm1borvv"
          }
        },
        {
          "id": "ia545zd0",
          "defId": "load",
          "x": 156,
          "y": -218,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 120,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting: Bedroom",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 6 outlets, about 11.0 m, 3rd floor",
          "link": {
            "circuit": "ctldmvrp"
          }
        },
        {
          "id": "isw53uxs",
          "defId": "load",
          "x": 30,
          "y": -316,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 60,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting: Bathroom",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 3 outlets, about 9.4 m, 3rd floor",
          "link": {
            "circuit": "c1po9wpd"
          }
        },
        {
          "id": "iu9ez3e3",
          "defId": "load",
          "x": 156,
          "y": -316,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 120,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting: Living room",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 3 outlets, about 7.2 m, 3rd floor",
          "link": {
            "circuit": "c7wzgkl6"
          }
        },
        {
          "id": "ijni7w4w",
          "defId": "load",
          "x": 30,
          "y": -414,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 60,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting: Hall",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 4 outlets, about 5.8 m, 3rd floor",
          "link": {
            "circuit": "c93mzspa"
          }
        },
        {
          "id": "i9vlswz0",
          "defId": "load",
          "x": 24,
          "y": 396,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 150,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Appliance: S5",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 7.6 m, 3rd floor",
          "link": {
            "circuit": "c2sft2o4"
          }
        },
        {
          "id": "i15fctkk",
          "defId": "load",
          "x": 162,
          "y": 396,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 150,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Appliance: S7",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 9.6 m, 3rd floor",
          "link": {
            "circuit": "cf67kxok"
          }
        },
        {
          "id": "ijusxwyw",
          "defId": "load",
          "x": 24,
          "y": 494,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 150,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Appliance: S8",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 9.8 m, 3rd floor",
          "link": {
            "circuit": "cj1er2jq"
          }
        },
        {
          "id": "ihp2h8ca",
          "defId": "load",
          "x": 162,
          "y": 494,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 150,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Appliance: S12",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 6.5 m, 3rd floor",
          "link": {
            "circuit": "cejmj50r"
          }
        },
        {
          "id": "ibt424hv",
          "defId": "load",
          "x": 24,
          "y": 592,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 150,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Appliance: S14",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 3.6 m, 3rd floor",
          "link": {
            "circuit": "c2y2ft8a"
          }
        },
        {
          "id": "i79og2oe",
          "defId": "load",
          "x": 162,
          "y": 592,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 150,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Appliance: S15",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 3.5 m, 3rd floor",
          "link": {
            "circuit": "cwu161u7"
          }
        },
        {
          "id": "ibdr78e9",
          "defId": "load",
          "x": 24,
          "y": 690,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 1350,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Sockets: Living room",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 5 outlets, about 20.3 m, 3rd floor",
          "link": {
            "circuit": "cv1whocx"
          }
        },
        {
          "id": "iexgzoei",
          "defId": "load",
          "x": 162,
          "y": 690,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 450,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Sockets: Kitchen",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 2 outlets, about 14.1 m, 3rd floor",
          "link": {
            "circuit": "cr1y8nya"
          }
        },
        {
          "id": "iqwvr73o",
          "defId": "load",
          "x": 24,
          "y": 788,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 1200,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Sockets: Bedroom",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 4 outlets, about 12.4 m, 3rd floor",
          "link": {
            "circuit": "crceqyr1"
          }
        },
        {
          "id": "itrxudxv",
          "defId": "load",
          "x": 162,
          "y": 788,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 450,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Sockets: Bathroom",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 2 outlets, about 8.4 m, 3rd floor",
          "link": {
            "circuit": "cs8v88k6"
          }
        },
        {
          "id": "i309dbmh",
          "defId": "load",
          "x": 24,
          "y": 886,
          "poleConfig": "1P",
          "params": {
            "kind": "generic",
            "phases": 1,
            "P": 10,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Leak shut-off (Water panel)",
          "manufacturer": "",
          "model": "",
          "note": "Plumbing: Electric valve, 24 V",
          "link": {
            "circuit": "plumb:db3m5gzh"
          }
        },
        {
          "id": "ilgim3kw",
          "defId": "supply",
          "x": 60,
          "y": -300,
          "poleConfig": "1P",
          "params": {
            "phases": 3,
            "In": 40,
            "Un": 230,
            "feeder": "5x10 mm²"
          },
          "on": true,
          "description": "Incoming supply",
          "manufacturer": "",
          "model": ""
        },
        {
          "id": "ime1j6ii",
          "defId": "isolator",
          "x": 0,
          "y": 0,
          "poleConfig": "3P+N",
          "params": {
            "In": 40,
            "Un": 400
          },
          "on": true,
          "description": "Main switch",
          "manufacturer": "",
          "model": "",
          "railId": "main",
          "slot": 0
        },
        {
          "id": "ipyxt8zb",
          "defId": "bus",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "count": 20,
            "role": "N",
            "In": 100
          },
          "on": true,
          "description": "Neutral bar",
          "manufacturer": "",
          "model": "",
          "bar": {
            "section": "main",
            "edge": "top"
          }
        },
        {
          "id": "i6vf71sz",
          "defId": "bus",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "count": 20,
            "role": "PE",
            "In": 100
          },
          "on": true,
          "description": "Earth bar",
          "manufacturer": "",
          "model": "",
          "bar": {
            "section": "main",
            "edge": "top"
          }
        },
        {
          "id": "i70edsjg",
          "defId": "rcd",
          "x": 0,
          "y": 0,
          "poleConfig": "4P",
          "params": {
            "In": 40,
            "IdN": 30,
            "type": "A",
            "Un": 400
          },
          "on": true,
          "description": "RCD 30 mA 1",
          "manufacturer": "",
          "model": "",
          "railId": "g0",
          "slot": 0
        },
        {
          "id": "iz8dboo5",
          "defId": "mcb",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 10,
            "curve": "B",
            "Icn": 6000,
            "Un": 230
          },
          "on": true,
          "description": "Lighting: Kitchen",
          "manufacturer": "",
          "model": "",
          "railId": "g0",
          "slot": 4.5
        },
        {
          "id": "i41hm0g8",
          "defId": "mcb",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 10,
            "curve": "B",
            "Icn": 6000,
            "Un": 230
          },
          "on": true,
          "description": "Lighting: Bedroom",
          "manufacturer": "",
          "model": "",
          "railId": "g0",
          "slot": 5.5
        },
        {
          "id": "ikbulo0t",
          "defId": "mcb",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 10,
            "curve": "B",
            "Icn": 6000,
            "Un": 230
          },
          "on": true,
          "description": "Lighting: Bathroom",
          "manufacturer": "",
          "model": "",
          "railId": "g0",
          "slot": 6.5
        },
        {
          "id": "iotzvw4x",
          "defId": "mcb",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 10,
            "curve": "B",
            "Icn": 6000,
            "Un": 230
          },
          "on": true,
          "description": "Lighting: Living room",
          "manufacturer": "",
          "model": "",
          "railId": "g0",
          "slot": 7.5
        },
        {
          "id": "ihup6ee7",
          "defId": "mcb",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 10,
            "curve": "B",
            "Icn": 6000,
            "Un": 230
          },
          "on": true,
          "description": "Lighting: Hall",
          "manufacturer": "",
          "model": "",
          "railId": "g0",
          "slot": 8.5
        },
        {
          "id": "ik1lg72u",
          "defId": "mcb",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 16,
            "curve": "B",
            "Icn": 6000,
            "Un": 230
          },
          "on": true,
          "description": "Appliance: S5",
          "manufacturer": "",
          "model": "",
          "railId": "g0",
          "slot": 9.5
        },
        {
          "id": "ifyj27x1",
          "defId": "mcb",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 16,
            "curve": "B",
            "Icn": 6000,
            "Un": 230
          },
          "on": true,
          "description": "Appliance: S7",
          "manufacturer": "",
          "model": "",
          "railId": "g0",
          "slot": 10.5
        },
        {
          "id": "i7f0wc0z",
          "defId": "mcb",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 16,
            "curve": "B",
            "Icn": 6000,
            "Un": 230
          },
          "on": true,
          "description": "Appliance: S8",
          "manufacturer": "",
          "model": "",
          "railId": "g0",
          "slot": 11.5
        },
        {
          "id": "if27cw40",
          "defId": "rcd",
          "x": 0,
          "y": 0,
          "poleConfig": "4P",
          "params": {
            "In": 40,
            "IdN": 30,
            "type": "A",
            "Un": 400
          },
          "on": true,
          "description": "RCD 30 mA 2",
          "manufacturer": "",
          "model": "",
          "railId": "g1",
          "slot": 0
        },
        {
          "id": "i4y8qksa",
          "defId": "mcb",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 16,
            "curve": "B",
            "Icn": 6000,
            "Un": 230
          },
          "on": true,
          "description": "Appliance: S12",
          "manufacturer": "",
          "model": "",
          "railId": "g1",
          "slot": 4.5
        },
        {
          "id": "irvuggd4",
          "defId": "mcb",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 16,
            "curve": "B",
            "Icn": 6000,
            "Un": 230
          },
          "on": true,
          "description": "Appliance: S14",
          "manufacturer": "",
          "model": "",
          "railId": "g1",
          "slot": 5.5
        },
        {
          "id": "iczl938t",
          "defId": "mcb",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 16,
            "curve": "B",
            "Icn": 6000,
            "Un": 230
          },
          "on": true,
          "description": "Appliance: S15",
          "manufacturer": "",
          "model": "",
          "railId": "g1",
          "slot": 6.5
        },
        {
          "id": "i1su83jj",
          "defId": "mcb",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 16,
            "curve": "B",
            "Icn": 6000,
            "Un": 230
          },
          "on": true,
          "description": "Sockets: Living room",
          "manufacturer": "",
          "model": "",
          "railId": "g1",
          "slot": 7.5
        },
        {
          "id": "ip7gq3wq",
          "defId": "mcb",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 16,
            "curve": "B",
            "Icn": 6000,
            "Un": 230
          },
          "on": true,
          "description": "Sockets: Kitchen",
          "manufacturer": "",
          "model": "",
          "railId": "g1",
          "slot": 8.5
        },
        {
          "id": "iqyqz39b",
          "defId": "mcb",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 16,
            "curve": "B",
            "Icn": 6000,
            "Un": 230
          },
          "on": true,
          "description": "Sockets: Bedroom",
          "manufacturer": "",
          "model": "",
          "railId": "g1",
          "slot": 9.5
        },
        {
          "id": "icfkxr4j",
          "defId": "mcb",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 16,
            "curve": "B",
            "Icn": 6000,
            "Un": 230
          },
          "on": true,
          "description": "Sockets: Bathroom",
          "manufacturer": "",
          "model": "",
          "railId": "g1",
          "slot": 10.5
        },
        {
          "id": "i9iwh2hk",
          "defId": "mcb",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 16,
            "curve": "B",
            "Icn": 6000,
            "Un": 230
          },
          "on": true,
          "description": "Leak shut-off (Water panel)",
          "manufacturer": "",
          "model": "",
          "railId": "g1",
          "slot": 11.5
        }
      ],
      "wires": [
        {
          "id": "wy7zrejz",
          "from": {
            "item": "ilgim3kw",
            "terminal": "L1"
          },
          "to": {
            "item": "ime1j6ii",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wvoa030b",
          "from": {
            "item": "ilgim3kw",
            "terminal": "L2"
          },
          "to": {
            "item": "ime1j6ii",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wm976e6c",
          "from": {
            "item": "ilgim3kw",
            "terminal": "L3"
          },
          "to": {
            "item": "ime1j6ii",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wgnmqnib",
          "from": {
            "item": "ilgim3kw",
            "terminal": "N"
          },
          "to": {
            "item": "ime1j6ii",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wuou9qh3",
          "from": {
            "item": "ilgim3kw",
            "terminal": "PE"
          },
          "to": {
            "item": "i6vf71sz",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "whl7cout",
          "from": {
            "item": "ime1j6ii",
            "terminal": "B0"
          },
          "to": {
            "item": "i70edsjg",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w7h7cpxz",
          "from": {
            "item": "ime1j6ii",
            "terminal": "B1"
          },
          "to": {
            "item": "i70edsjg",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wo6qskyd",
          "from": {
            "item": "ime1j6ii",
            "terminal": "B2"
          },
          "to": {
            "item": "i70edsjg",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wb2bafkq",
          "from": {
            "item": "ime1j6ii",
            "terminal": "B3"
          },
          "to": {
            "item": "i70edsjg",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wxi4qkuz",
          "from": {
            "item": "i70edsjg",
            "terminal": "B3"
          },
          "to": {
            "item": "ipyxt8zb",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w1erf6x1",
          "from": {
            "item": "i70edsjg",
            "terminal": "B0"
          },
          "to": {
            "item": "iz8dboo5",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wd05rh3x",
          "from": {
            "item": "iz8dboo5",
            "terminal": "B0"
          },
          "to": {
            "item": "irmb6jto",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wzcu8vip",
          "from": {
            "item": "ipyxt8zb",
            "terminal": "B1"
          },
          "to": {
            "item": "irmb6jto",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wuy9jwc7",
          "from": {
            "item": "i6vf71sz",
            "terminal": "B1"
          },
          "to": {
            "item": "irmb6jto",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wczugoop",
          "from": {
            "item": "i70edsjg",
            "terminal": "B1"
          },
          "to": {
            "item": "i41hm0g8",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wvenbiw0",
          "from": {
            "item": "i41hm0g8",
            "terminal": "B0"
          },
          "to": {
            "item": "ia545zd0",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "waahcsjh",
          "from": {
            "item": "ipyxt8zb",
            "terminal": "B2"
          },
          "to": {
            "item": "ia545zd0",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wcy6qfas",
          "from": {
            "item": "i6vf71sz",
            "terminal": "B2"
          },
          "to": {
            "item": "ia545zd0",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w6mfgq6y",
          "from": {
            "item": "i70edsjg",
            "terminal": "B2"
          },
          "to": {
            "item": "ikbulo0t",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wtldlq6v",
          "from": {
            "item": "ikbulo0t",
            "terminal": "B0"
          },
          "to": {
            "item": "isw53uxs",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wbsrtxo3",
          "from": {
            "item": "ipyxt8zb",
            "terminal": "B3"
          },
          "to": {
            "item": "isw53uxs",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wp9r6jti",
          "from": {
            "item": "i6vf71sz",
            "terminal": "B3"
          },
          "to": {
            "item": "isw53uxs",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "we1twvpj",
          "from": {
            "item": "i70edsjg",
            "terminal": "B0"
          },
          "to": {
            "item": "iotzvw4x",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "whtqrpq2",
          "from": {
            "item": "iotzvw4x",
            "terminal": "B0"
          },
          "to": {
            "item": "iu9ez3e3",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wx2c6l72",
          "from": {
            "item": "ipyxt8zb",
            "terminal": "B4"
          },
          "to": {
            "item": "iu9ez3e3",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wnoj343i",
          "from": {
            "item": "i6vf71sz",
            "terminal": "B4"
          },
          "to": {
            "item": "iu9ez3e3",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wrpy65b6",
          "from": {
            "item": "i70edsjg",
            "terminal": "B1"
          },
          "to": {
            "item": "ihup6ee7",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wtpf8ow2",
          "from": {
            "item": "ihup6ee7",
            "terminal": "B0"
          },
          "to": {
            "item": "ijni7w4w",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w48p3rit",
          "from": {
            "item": "ipyxt8zb",
            "terminal": "B5"
          },
          "to": {
            "item": "ijni7w4w",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w98js9hd",
          "from": {
            "item": "i6vf71sz",
            "terminal": "B5"
          },
          "to": {
            "item": "ijni7w4w",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wxwok6n5",
          "from": {
            "item": "i70edsjg",
            "terminal": "B2"
          },
          "to": {
            "item": "ik1lg72u",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wuueu87v",
          "from": {
            "item": "ik1lg72u",
            "terminal": "B0"
          },
          "to": {
            "item": "i9vlswz0",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wo9cy5zn",
          "from": {
            "item": "ipyxt8zb",
            "terminal": "B6"
          },
          "to": {
            "item": "i9vlswz0",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w2ab6yt3",
          "from": {
            "item": "i6vf71sz",
            "terminal": "B6"
          },
          "to": {
            "item": "i9vlswz0",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wfbaqt4i",
          "from": {
            "item": "i70edsjg",
            "terminal": "B0"
          },
          "to": {
            "item": "ifyj27x1",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w16uwtb0",
          "from": {
            "item": "ifyj27x1",
            "terminal": "B0"
          },
          "to": {
            "item": "i15fctkk",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w8v1vae4",
          "from": {
            "item": "ipyxt8zb",
            "terminal": "B7"
          },
          "to": {
            "item": "i15fctkk",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wcbaff44",
          "from": {
            "item": "i6vf71sz",
            "terminal": "B7"
          },
          "to": {
            "item": "i15fctkk",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wqyzvv06",
          "from": {
            "item": "i70edsjg",
            "terminal": "B1"
          },
          "to": {
            "item": "i7f0wc0z",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w5dxgclx",
          "from": {
            "item": "i7f0wc0z",
            "terminal": "B0"
          },
          "to": {
            "item": "ijusxwyw",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wsq91g5l",
          "from": {
            "item": "ipyxt8zb",
            "terminal": "B8"
          },
          "to": {
            "item": "ijusxwyw",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "waepqzww",
          "from": {
            "item": "i6vf71sz",
            "terminal": "B8"
          },
          "to": {
            "item": "ijusxwyw",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wscpac1n",
          "from": {
            "item": "ime1j6ii",
            "terminal": "B0"
          },
          "to": {
            "item": "if27cw40",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wwfzgl00",
          "from": {
            "item": "ime1j6ii",
            "terminal": "B1"
          },
          "to": {
            "item": "if27cw40",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wcwyp774",
          "from": {
            "item": "ime1j6ii",
            "terminal": "B2"
          },
          "to": {
            "item": "if27cw40",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wpgk4b5p",
          "from": {
            "item": "ime1j6ii",
            "terminal": "B3"
          },
          "to": {
            "item": "if27cw40",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w10ytm5y",
          "from": {
            "item": "if27cw40",
            "terminal": "B3"
          },
          "to": {
            "item": "ipyxt8zb",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w89yecr3",
          "from": {
            "item": "if27cw40",
            "terminal": "B2"
          },
          "to": {
            "item": "i4y8qksa",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w6eucm9t",
          "from": {
            "item": "i4y8qksa",
            "terminal": "B0"
          },
          "to": {
            "item": "ihp2h8ca",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wq9tda5l",
          "from": {
            "item": "ipyxt8zb",
            "terminal": "B9"
          },
          "to": {
            "item": "ihp2h8ca",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w0h85zpu",
          "from": {
            "item": "i6vf71sz",
            "terminal": "B9"
          },
          "to": {
            "item": "ihp2h8ca",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wk0ow3km",
          "from": {
            "item": "if27cw40",
            "terminal": "B0"
          },
          "to": {
            "item": "irvuggd4",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w12t3z3n",
          "from": {
            "item": "irvuggd4",
            "terminal": "B0"
          },
          "to": {
            "item": "ibt424hv",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wr3sg300",
          "from": {
            "item": "ipyxt8zb",
            "terminal": "B10"
          },
          "to": {
            "item": "ibt424hv",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w44b8ppt",
          "from": {
            "item": "i6vf71sz",
            "terminal": "B10"
          },
          "to": {
            "item": "ibt424hv",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wltyatge",
          "from": {
            "item": "if27cw40",
            "terminal": "B1"
          },
          "to": {
            "item": "iczl938t",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w32kfnaq",
          "from": {
            "item": "iczl938t",
            "terminal": "B0"
          },
          "to": {
            "item": "i79og2oe",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wkqyx2ob",
          "from": {
            "item": "ipyxt8zb",
            "terminal": "B11"
          },
          "to": {
            "item": "i79og2oe",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wrs1cbqr",
          "from": {
            "item": "i6vf71sz",
            "terminal": "B11"
          },
          "to": {
            "item": "i79og2oe",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wi4r8adk",
          "from": {
            "item": "if27cw40",
            "terminal": "B2"
          },
          "to": {
            "item": "i1su83jj",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wb5i1wvi",
          "from": {
            "item": "i1su83jj",
            "terminal": "B0"
          },
          "to": {
            "item": "ibdr78e9",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w19ajym1",
          "from": {
            "item": "ipyxt8zb",
            "terminal": "B12"
          },
          "to": {
            "item": "ibdr78e9",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wkhyt2s9",
          "from": {
            "item": "i6vf71sz",
            "terminal": "B12"
          },
          "to": {
            "item": "ibdr78e9",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wd49yl4l",
          "from": {
            "item": "if27cw40",
            "terminal": "B0"
          },
          "to": {
            "item": "ip7gq3wq",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wcyb3s3g",
          "from": {
            "item": "ip7gq3wq",
            "terminal": "B0"
          },
          "to": {
            "item": "iexgzoei",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wkyzzjse",
          "from": {
            "item": "ipyxt8zb",
            "terminal": "B13"
          },
          "to": {
            "item": "iexgzoei",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wzjabmfl",
          "from": {
            "item": "i6vf71sz",
            "terminal": "B13"
          },
          "to": {
            "item": "iexgzoei",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wua4vv6f",
          "from": {
            "item": "if27cw40",
            "terminal": "B1"
          },
          "to": {
            "item": "iqyqz39b",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wv2i53fs",
          "from": {
            "item": "iqyqz39b",
            "terminal": "B0"
          },
          "to": {
            "item": "iqwvr73o",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w4z4s9me",
          "from": {
            "item": "ipyxt8zb",
            "terminal": "B14"
          },
          "to": {
            "item": "iqwvr73o",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w0tt3f5j",
          "from": {
            "item": "i6vf71sz",
            "terminal": "B14"
          },
          "to": {
            "item": "iqwvr73o",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w46mcipa",
          "from": {
            "item": "if27cw40",
            "terminal": "B2"
          },
          "to": {
            "item": "icfkxr4j",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wxu6yum0",
          "from": {
            "item": "icfkxr4j",
            "terminal": "B0"
          },
          "to": {
            "item": "itrxudxv",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w69bv4ij",
          "from": {
            "item": "ipyxt8zb",
            "terminal": "B15"
          },
          "to": {
            "item": "itrxudxv",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wjsozfd9",
          "from": {
            "item": "i6vf71sz",
            "terminal": "B15"
          },
          "to": {
            "item": "itrxudxv",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wbbygn14",
          "from": {
            "item": "if27cw40",
            "terminal": "B0"
          },
          "to": {
            "item": "i9iwh2hk",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w6krq2en",
          "from": {
            "item": "i9iwh2hk",
            "terminal": "B0"
          },
          "to": {
            "item": "i309dbmh",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wkcwryen",
          "from": {
            "item": "ipyxt8zb",
            "terminal": "B16"
          },
          "to": {
            "item": "i309dbmh",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wer1983l",
          "from": {
            "item": "i6vf71sz",
            "terminal": "B16"
          },
          "to": {
            "item": "i309dbmh",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        }
      ],
      "notes": ""
    },
    {
      "id": "pqkkm2sh",
      "name": "Media cabinet",
      "floor": "3rd floor",
      "room": "Hall",
      "code": "MC1",
      "rails": [
        {
          "id": "m1",
          "modules": 12
        }
      ],
      "items": [
        {
          "id": "iouttj82",
          "defId": "keystone",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "rows": 2,
            "cols": 12
          },
          "on": true,
          "description": "Patch panel",
          "manufacturer": "",
          "model": "",
          "bar": {
            "section": "main",
            "edge": "bottom"
          }
        },
        {
          "id": "ialgrf2j",
          "defId": "floor_port",
          "x": 44,
          "y": 320,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network cables: RJ1",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, 3rd floor",
          "link": {
            "circuit": "ck92g455",
            "point": "pmdwuzax",
            "port": 0
          }
        },
        {
          "id": "iirpl607",
          "defId": "floor_port",
          "x": 98,
          "y": 320,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network cables: RJ2",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, 3rd floor",
          "link": {
            "circuit": "ck92g455",
            "point": "pvkie3wi",
            "port": 0
          }
        },
        {
          "id": "io06vxcp",
          "defId": "floor_port",
          "x": 152,
          "y": 320,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network cables: RJ3",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, 3rd floor",
          "link": {
            "circuit": "ck92g455",
            "point": "pq53g9fm",
            "port": 0
          }
        },
        {
          "id": "i2prauv4",
          "defId": "floor_port",
          "x": 206,
          "y": 320,
          "poleConfig": "1P",
          "params": {
            "medium": "coax"
          },
          "on": true,
          "description": "TV cables: TV1",
          "manufacturer": "",
          "model": "",
          "note": "RG6, 3rd floor",
          "link": {
            "circuit": "c9t8qn8k",
            "point": "psuhuybs",
            "port": 0
          }
        }
      ],
      "wires": [
        {
          "id": "w1xr97aw",
          "from": {
            "item": "ialgrf2j",
            "terminal": "port"
          },
          "to": {
            "item": "iouttj82",
            "terminal": "P0_0"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ1"
        },
        {
          "id": "wnkdonvb",
          "from": {
            "item": "iirpl607",
            "terminal": "port"
          },
          "to": {
            "item": "iouttj82",
            "terminal": "P0_1"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ2"
        },
        {
          "id": "wn6dbfe8",
          "from": {
            "item": "io06vxcp",
            "terminal": "port"
          },
          "to": {
            "item": "iouttj82",
            "terminal": "P0_2"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ3"
        },
        {
          "id": "ws0fk3wp",
          "from": {
            "item": "i2prauv4",
            "terminal": "port"
          },
          "to": {
            "item": "iouttj82",
            "terminal": "P0_3"
          },
          "color": "black",
          "nodes": null,
          "section": 0.5,
          "label": "TV1"
        }
      ],
      "notes": ""
    }
  ],
  "modules": [],
  "connectors": [],
  "floorPlans": [
    {
      "id": "f275c7yd",
      "name": "3rd floor",
      "layers": [
        {
          "id": "floor",
          "name": "Floor"
        },
        {
          "id": "walls",
          "name": "Walls"
        },
        {
          "id": "ceiling",
          "name": "Ceiling"
        }
      ],
      "shapes": [],
      "w": 840,
      "h": 700,
      "pxPerM": 100,
      "points": [
        {
          "id": "p6h547np",
          "kind": "socket",
          "x": 450,
          "y": 28,
          "label": "S1",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "oumz94dw",
            "need": "sockets"
          },
          "note": "beside the sofa"
        },
        {
          "id": "pjmhir3x",
          "kind": "socket",
          "x": 150,
          "y": 355,
          "label": "S2",
          "layer": "walls",
          "count": 3,
          "watts": 150,
          "heightMm": 1000,
          "source": {
            "object": "osp2um3z",
            "need": "tv-power"
          },
          "note": "behind the TV"
        },
        {
          "id": "pmdwuzax",
          "kind": "network",
          "x": 165,
          "y": 355,
          "label": "RJ1",
          "layer": "walls",
          "heightMm": 1000,
          "source": {
            "object": "osp2um3z",
            "need": "tv-net"
          },
          "note": "TV / media network"
        },
        {
          "id": "psuhuybs",
          "kind": "tv",
          "x": 135,
          "y": 355,
          "label": "TV1",
          "layer": "walls",
          "heightMm": 1000,
          "source": {
            "object": "osp2um3z",
            "need": "tv-coax"
          },
          "note": "aerial"
        },
        {
          "id": "pcbhlszy",
          "kind": "socket",
          "x": 90,
          "y": 355,
          "label": "S3",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "osp2um3z",
            "need": "unit-power"
          },
          "note": "for the media devices in the unit"
        },
        {
          "id": "p4xnoxgf",
          "kind": "socket",
          "x": 28,
          "y": 330,
          "label": "S4",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "o8d5vdcb",
            "need": "lamp-power"
          },
          "note": "beside the lamp"
        },
        {
          "id": "pw9wxoaj",
          "kind": "socket",
          "x": 555,
          "y": 28,
          "label": "S5",
          "layer": "walls",
          "watts": 150,
          "heightMm": 400,
          "source": {
            "object": "olfivme0",
            "need": "fridge-power"
          },
          "note": "fridge socket (never switched off)"
        },
        {
          "id": "p96rna9q",
          "kind": "socket",
          "x": 604,
          "y": 28,
          "label": "S6",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 1100,
          "source": {
            "object": "o25yk4oo",
            "need": "counter-power"
          },
          "note": "worktop sockets"
        },
        {
          "id": "pc72137x",
          "kind": "socket",
          "x": 758,
          "y": 28,
          "label": "S7",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "ob9qh99z",
            "need": "dw-power"
          },
          "note": "beside the dishwasher"
        },
        {
          "id": "ptldyilw",
          "kind": "socket",
          "x": 780,
          "y": 28,
          "label": "S8",
          "layer": "walls",
          "watts": 150,
          "heightMm": 600,
          "source": {
            "object": "otu3yv8s",
            "need": "hob-power"
          },
          "note": "cooker connection (three phase hobs: 5 x 2.5 mm²), behind the hob"
        },
        {
          "id": "ppnkqiv7",
          "kind": "socket",
          "x": 813,
          "y": 205,
          "label": "S9",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "opnvyei5",
            "need": "table-power"
          },
          "note": "floor or wall point for the table"
        },
        {
          "id": "pra1rl1e",
          "kind": "light",
          "x": 700,
          "y": 240,
          "label": "L1",
          "layer": "ceiling",
          "watts": 60,
          "source": {
            "object": "oxjcyp41",
            "need": "pendant-point"
          },
          "note": "ceiling light point"
        },
        {
          "id": "p5oiwulv",
          "kind": "socket",
          "x": 53,
          "y": 365,
          "label": "S10",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 650,
          "source": {
            "object": "ov3s5a85",
            "need": "sockets"
          },
          "note": "bedside sockets"
        },
        {
          "id": "pucdcnsb",
          "kind": "switch",
          "x": 53,
          "y": 365,
          "label": "SW1",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "source": {
            "object": "ov3s5a85",
            "need": "switch"
          },
          "note": "light switch within reach of the bed"
        },
        {
          "id": "pvkie3wi",
          "kind": "network",
          "x": 53,
          "y": 365,
          "label": "RJ2",
          "layer": "walls",
          "heightMm": 650,
          "source": {
            "object": "ov3s5a85",
            "need": "usb"
          },
          "note": "optional data point for a bedside hub"
        },
        {
          "id": "pcrs6d2s",
          "kind": "socket",
          "x": 258,
          "y": 365,
          "label": "S11",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 650,
          "source": {
            "object": "omlyjsxv",
            "need": "sockets"
          },
          "note": "bedside sockets"
        },
        {
          "id": "pn8tcnl9",
          "kind": "switch",
          "x": 258,
          "y": 365,
          "label": "SW2",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "source": {
            "object": "omlyjsxv",
            "need": "switch"
          },
          "note": "light switch within reach of the bed"
        },
        {
          "id": "pq53g9fm",
          "kind": "network",
          "x": 258,
          "y": 365,
          "label": "RJ3",
          "layer": "walls",
          "heightMm": 650,
          "source": {
            "object": "omlyjsxv",
            "need": "usb"
          },
          "note": "optional data point for a bedside hub"
        },
        {
          "id": "pusr0oim",
          "kind": "socket",
          "x": 813,
          "y": 528,
          "label": "S12",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "o21yn0vm",
            "need": "wm-power"
          },
          "note": "beside the washing machine"
        },
        {
          "id": "p95ifrba",
          "kind": "socket",
          "x": 595,
          "y": 673,
          "label": "S13",
          "layer": "walls",
          "watts": 150,
          "heightMm": 1100,
          "source": {
            "object": "onxk83ud",
            "need": "wb-power"
          },
          "note": "shaver / hair dryer socket (not within 0.6 m of the basin)"
        },
        {
          "id": "plev9lgm",
          "kind": "light",
          "x": 650,
          "y": 673,
          "label": "L2",
          "layer": "ceiling",
          "watts": 60,
          "heightMm": 1900,
          "source": {
            "object": "onxk83ud",
            "need": "wb-light"
          },
          "note": "mirror light"
        },
        {
          "id": "pfc52v4p",
          "kind": "socket",
          "x": 563,
          "y": 475,
          "label": "S14",
          "layer": "walls",
          "watts": 150,
          "heightMm": 2500,
          "source": {
            "object": "o14mdb8c",
            "need": "dh-power"
          },
          "note": "controller and meter supply"
        },
        {
          "id": "p5270g9f",
          "kind": "socket",
          "x": 585,
          "y": 468,
          "label": "S15",
          "layer": "walls",
          "watts": 150,
          "heightMm": 400,
          "source": {
            "object": "of6u9daz",
            "need": "wh-power"
          },
          "note": "heater supply"
        },
        {
          "id": "pstvhb2u",
          "kind": "light",
          "x": 140,
          "y": 190,
          "label": "L3",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "p8tjt45e",
          "kind": "light",
          "x": 380,
          "y": 190,
          "label": "L4",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "p21t6y0s",
          "kind": "switch",
          "x": 395,
          "y": 355,
          "label": "SW3",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "po76yh48",
          "kind": "socket",
          "x": 225,
          "y": 28,
          "label": "S16",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "note": "general purpose"
        },
        {
          "id": "pvvu63hy",
          "kind": "switch",
          "x": 595,
          "y": 355,
          "label": "SW4",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "pzhx8txn",
          "kind": "socket",
          "x": 813,
          "y": 360,
          "label": "S17",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 1100,
          "note": "general purpose"
        },
        {
          "id": "pkklyh6m",
          "kind": "light",
          "x": 115,
          "y": 520,
          "label": "L5",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pp6v3ieu",
          "kind": "light",
          "x": 305,
          "y": 520,
          "label": "L6",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pqlo5xbo",
          "kind": "switch",
          "x": 395,
          "y": 625,
          "label": "SW5",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "p15cd8i6",
          "kind": "switch",
          "x": 395,
          "y": 365,
          "label": "SW6",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "pr5i54yf",
          "kind": "socket",
          "x": 225,
          "y": 673,
          "label": "S18",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "note": "general purpose"
        },
        {
          "id": "p871cyk1",
          "kind": "socket",
          "x": 28,
          "y": 535,
          "label": "S19",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "note": "general purpose"
        },
        {
          "id": "pz027yub",
          "kind": "light",
          "x": 490,
          "y": 520,
          "label": "L7",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pl6ko3ve",
          "kind": "switch",
          "x": 550,
          "y": 673,
          "label": "SW7",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "pdxl91k0",
          "kind": "switch",
          "x": 405,
          "y": 625,
          "label": "SW8",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "p5ehay4t",
          "kind": "switch",
          "x": 575,
          "y": 520,
          "label": "SW9",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "pvauiykk",
          "kind": "switch",
          "x": 585,
          "y": 520,
          "label": "SW10",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "pqd83i6x",
          "kind": "switch",
          "x": 595,
          "y": 365,
          "label": "SW11",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        }
      ],
      "panels": [
        {
          "id": "m7h9tsw1",
          "panelId": "ppjnw5k0",
          "x": 408,
          "y": 630
        },
        {
          "id": "m0xocccg",
          "panelId": "pqkkm2sh",
          "x": 408,
          "y": 430
        }
      ],
      "circuits": [
        {
          "id": "cm1borvv",
          "name": "Lighting: Kitchen",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pra1rl1e"
            },
            {
              "x": 700,
              "y": 240
            },
            {
              "x": 590,
              "y": 240
            },
            {
              "x": 590,
              "y": 360
            },
            {
              "x": 600,
              "y": 360
            },
            {
              "point": "pvvu63hy"
            }
          ],
          "layer": "ceiling",
          "panel": "m7h9tsw1",
          "legs": [
            [
              {
                "k": "c",
                "p": [
                  [
                    700,
                    240
                  ],
                  [
                    590,
                    240
                  ],
                  [
                    590,
                    360
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    570,
                    2500
                  ],
                  [
                    580,
                    2500
                  ],
                  [
                    580,
                    1100
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    580,
                    1100
                  ],
                  [
                    580,
                    2400
                  ],
                  [
                    380,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    0,
                    2400
                  ],
                  [
                    270,
                    2400
                  ],
                  [
                    270,
                    1500
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 600,
              "y": 360
            },
            {
              "x": 400,
              "y": 360
            },
            {
              "x": 400,
              "y": 630
            }
          ]
        },
        {
          "id": "ctldmvrp",
          "name": "Lighting: Bedroom",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pucdcnsb"
            },
            {
              "x": 50,
              "y": 360
            },
            {
              "x": 50,
              "y": 520
            },
            {
              "point": "pkklyh6m"
            },
            {
              "point": "pp6v3ieu"
            },
            {
              "x": 400,
              "y": 520
            },
            {
              "x": 400,
              "y": 630
            },
            {
              "point": "pqlo5xbo"
            },
            {
              "x": 400,
              "y": 630
            },
            {
              "x": 400,
              "y": 360
            },
            {
              "x": 390,
              "y": 360
            },
            {
              "point": "p15cd8i6"
            },
            {
              "x": 390,
              "y": 360
            },
            {
              "x": 260,
              "y": 360
            },
            {
              "point": "pn8tcnl9"
            }
          ],
          "layer": "walls",
          "panel": "m7h9tsw1",
          "feed": "pqlo5xbo",
          "run": [
            {
              "x": 400,
              "y": 630
            }
          ],
          "legs": [
            [
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    30,
                    1100
                  ],
                  [
                    30,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    50,
                    360
                  ],
                  [
                    50,
                    520
                  ],
                  [
                    120,
                    520
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    120,
                    520
                  ],
                  [
                    310,
                    520
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    310,
                    520
                  ],
                  [
                    400,
                    520
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    160,
                    2500
                  ],
                  [
                    270,
                    2500
                  ],
                  [
                    270,
                    1100
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    270,
                    1100
                  ],
                  [
                    270,
                    2300
                  ],
                  [
                    0,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    380,
                    2300
                  ],
                  [
                    370,
                    2300
                  ],
                  [
                    370,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    370,
                    1000
                  ],
                  [
                    240,
                    1000
                  ],
                  [
                    240,
                    1100
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    270,
                    1100
                  ],
                  [
                    270,
                    1500
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c1po9wpd",
          "name": "Lighting: Bathroom",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pvauiykk"
            },
            {
              "x": 580,
              "y": 510
            },
            {
              "x": 580,
              "y": 360
            },
            {
              "x": 600,
              "y": 360
            },
            {
              "point": "pqd83i6x"
            },
            {
              "x": 600,
              "y": 360
            },
            {
              "x": 580,
              "y": 360
            },
            {
              "x": 580,
              "y": 680
            },
            {
              "x": 650,
              "y": 680
            },
            {
              "point": "plev9lgm"
            }
          ],
          "layer": "walls",
          "panel": "m7h9tsw1",
          "feed": "pvauiykk",
          "run": [
            {
              "x": 580,
              "y": 510
            },
            {
              "x": 580,
              "y": 610
            },
            {
              "x": 400,
              "y": 610
            },
            {
              "x": 400,
              "y": 630
            }
          ],
          "legs": [
            [
              {
                "k": "w",
                "wall": "wmocy1cc",
                "p": [
                  [
                    150,
                    1000
                  ],
                  [
                    150,
                    2400
                  ],
                  [
                    0,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    560,
                    2400
                  ],
                  [
                    580,
                    2400
                  ],
                  [
                    580,
                    1100
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    580,
                    1100
                  ],
                  [
                    580,
                    2400
                  ],
                  [
                    560,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wmocy1cc",
                "p": [
                  [
                    0,
                    2400
                  ],
                  [
                    320,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    240,
                    2400
                  ],
                  [
                    240,
                    2100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wmocy1cc",
                "p": [
                  [
                    320,
                    2100
                  ],
                  [
                    320,
                    1900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    240,
                    1900
                  ],
                  [
                    170,
                    1900
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wmocy1cc",
                "p": [
                  [
                    150,
                    1000
                  ],
                  [
                    150,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    580,
                    510
                  ],
                  [
                    580,
                    610
                  ],
                  [
                    400,
                    610
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    250,
                    2500
                  ],
                  [
                    270,
                    2500
                  ],
                  [
                    270,
                    1500
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c7wzgkl6",
          "name": "Lighting: Living room",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "p21t6y0s"
            },
            {
              "x": 390,
              "y": 360
            },
            {
              "x": 390,
              "y": 190
            },
            {
              "x": 380,
              "y": 190
            },
            {
              "point": "p8tjt45e"
            },
            {
              "x": 380,
              "y": 190
            },
            {
              "x": 140,
              "y": 190
            },
            {
              "point": "pstvhb2u"
            }
          ],
          "layer": "walls",
          "panel": "m7h9tsw1",
          "feed": "p21t6y0s",
          "run": [
            {
              "x": 390,
              "y": 360
            },
            {
              "x": 400,
              "y": 360
            },
            {
              "x": 400,
              "y": 630
            }
          ],
          "legs": [
            [
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    370,
                    1000
                  ],
                  [
                    370,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    390,
                    360
                  ],
                  [
                    390,
                    190
                  ],
                  [
                    380,
                    190
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    380,
                    190
                  ],
                  [
                    140,
                    190
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    370,
                    1000
                  ],
                  [
                    370,
                    2300
                  ],
                  [
                    380,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    0,
                    2300
                  ],
                  [
                    270,
                    2300
                  ],
                  [
                    270,
                    1500
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c93mzspa",
          "name": "Lighting: Hall",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pl6ko3ve"
            },
            {
              "x": 560,
              "y": 680
            },
            {
              "x": 400,
              "y": 680
            },
            {
              "x": 400,
              "y": 630
            },
            {
              "point": "pdxl91k0"
            },
            {
              "x": 400,
              "y": 630
            },
            {
              "x": 400,
              "y": 520
            },
            {
              "x": 490,
              "y": 520
            },
            {
              "point": "pz027yub"
            },
            {
              "x": 490,
              "y": 520
            },
            {
              "x": 580,
              "y": 520
            },
            {
              "x": 580,
              "y": 510
            },
            {
              "point": "p5ehay4t"
            }
          ],
          "layer": "walls",
          "panel": "m7h9tsw1",
          "feed": "pdxl91k0",
          "run": [
            {
              "x": 400,
              "y": 630
            }
          ],
          "legs": [
            [
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    260,
                    1000
                  ],
                  [
                    260,
                    2300
                  ],
                  [
                    420,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    320,
                    2300
                  ],
                  [
                    320,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    420,
                    1500
                  ],
                  [
                    420,
                    1100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    320,
                    1100
                  ],
                  [
                    270,
                    1100
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    270,
                    1100
                  ],
                  [
                    270,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    400,
                    630
                  ],
                  [
                    400,
                    520
                  ],
                  [
                    490,
                    520
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    490,
                    520
                  ],
                  [
                    580,
                    520
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wmocy1cc",
                "p": [
                  [
                    160,
                    2500
                  ],
                  [
                    150,
                    2500
                  ],
                  [
                    150,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    270,
                    1100
                  ],
                  [
                    270,
                    1500
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c2sft2o4",
          "name": "Appliance: S5",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pw9wxoaj"
            }
          ],
          "layer": "walls",
          "panel": "m7h9tsw1",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wtnncsky",
                "p": [
                  [
                    540,
                    400
                  ],
                  [
                    480,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyzq3u8",
                "p": [
                  [
                    0,
                    400
                  ],
                  [
                    0,
                    100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wtnncsky",
                "p": [
                  [
                    480,
                    100
                  ],
                  [
                    480,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyzq3u8",
                "p": [
                  [
                    0,
                    0
                  ],
                  [
                    340,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    500,
                    360
                  ],
                  [
                    500,
                    630
                  ],
                  [
                    400,
                    630
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    270,
                    0
                  ],
                  [
                    270,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 560,
              "y": 20
            },
            {
              "x": 500,
              "y": 20
            },
            {
              "x": 500,
              "y": 630
            }
          ]
        },
        {
          "id": "cf67kxok",
          "name": "Appliance: S7",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pc72137x"
            }
          ],
          "layer": "walls",
          "panel": "m7h9tsw1",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wtnncsky",
                "p": [
                  [
                    740,
                    300
                  ],
                  [
                    740,
                    400
                  ],
                  [
                    480,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyzq3u8",
                "p": [
                  [
                    0,
                    400
                  ],
                  [
                    0,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wtnncsky",
                "p": [
                  [
                    480,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyzq3u8",
                "p": [
                  [
                    0,
                    0
                  ],
                  [
                    340,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    500,
                    360
                  ],
                  [
                    500,
                    630
                  ],
                  [
                    400,
                    630
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    270,
                    0
                  ],
                  [
                    270,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 760,
              "y": 20
            },
            {
              "x": 500,
              "y": 20
            },
            {
              "x": 500,
              "y": 630
            }
          ]
        },
        {
          "id": "cj1er2jq",
          "name": "Appliance: S8",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "ptldyilw"
            }
          ],
          "layer": "walls",
          "panel": "m7h9tsw1",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wtnncsky",
                "p": [
                  [
                    760,
                    600
                  ],
                  [
                    760,
                    700
                  ],
                  [
                    480,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyzq3u8",
                "p": [
                  [
                    0,
                    700
                  ],
                  [
                    0,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wtnncsky",
                "p": [
                  [
                    480,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyzq3u8",
                "p": [
                  [
                    0,
                    0
                  ],
                  [
                    340,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    500,
                    360
                  ],
                  [
                    500,
                    630
                  ],
                  [
                    400,
                    630
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    270,
                    0
                  ],
                  [
                    270,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 780,
              "y": 20
            },
            {
              "x": 500,
              "y": 20
            },
            {
              "x": 500,
              "y": 630
            }
          ]
        },
        {
          "id": "cejmj50r",
          "name": "Appliance: S12",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pusr0oim"
            }
          ],
          "layer": "walls",
          "panel": "m7h9tsw1",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wsv319lu",
                "p": [
                  [
                    510,
                    300
                  ],
                  [
                    660,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    0,
                    300
                  ],
                  [
                    0,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wsv319lu",
                "p": [
                  [
                    660,
                    500
                  ],
                  [
                    660,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    0,
                    700
                  ],
                  [
                    260,
                    700
                  ],
                  [
                    260,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    560,
                    680
                  ],
                  [
                    420,
                    680
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    400,
                    0
                  ],
                  [
                    420,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    320,
                    0
                  ],
                  [
                    320,
                    600
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    420,
                    600
                  ],
                  [
                    420,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    320,
                    1000
                  ],
                  [
                    270,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 820,
              "y": 530
            },
            {
              "x": 820,
              "y": 680
            },
            {
              "x": 400,
              "y": 680
            },
            {
              "x": 400,
              "y": 630
            }
          ]
        },
        {
          "id": "c2y2ft8a",
          "name": "Appliance: S14",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pfc52v4p"
            }
          ],
          "layer": "walls",
          "panel": "m7h9tsw1",
          "legs": [
            [
              {
                "k": "c",
                "p": [
                  [
                    560,
                    480
                  ],
                  [
                    560,
                    640
                  ],
                  [
                    400,
                    640
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    280,
                    2500
                  ],
                  [
                    280,
                    1000
                  ],
                  [
                    270,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 560,
              "y": 480
            },
            {
              "x": 560,
              "y": 640
            },
            {
              "x": 400,
              "y": 640
            },
            {
              "x": 400,
              "y": 630
            }
          ]
        },
        {
          "id": "cwu161u7",
          "name": "Appliance: S15",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p5270g9f"
            }
          ],
          "layer": "walls",
          "panel": "m7h9tsw1",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wmocy1cc",
                "p": [
                  [
                    110,
                    400
                  ],
                  [
                    140,
                    400
                  ],
                  [
                    140,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    580,
                    500
                  ],
                  [
                    410,
                    500
                  ],
                  [
                    410,
                    630
                  ],
                  [
                    400,
                    630
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    270,
                    0
                  ],
                  [
                    270,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 580,
              "y": 470
            },
            {
              "x": 580,
              "y": 500
            },
            {
              "x": 410,
              "y": 500
            },
            {
              "x": 410,
              "y": 630
            }
          ]
        },
        {
          "id": "cv1whocx",
          "name": "Sockets: Living room",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p6h547np"
            },
            {
              "x": 450,
              "y": 20
            },
            {
              "x": 230,
              "y": 20
            },
            {
              "point": "po76yh48"
            },
            {
              "x": 230,
              "y": 20
            },
            {
              "x": 20,
              "y": 20
            },
            {
              "x": 20,
              "y": 360
            },
            {
              "x": 150,
              "y": 360
            },
            {
              "point": "pjmhir3x"
            },
            {
              "x": 150,
              "y": 360
            },
            {
              "x": 90,
              "y": 360
            },
            {
              "point": "pcbhlszy"
            },
            {
              "x": 90,
              "y": 360
            },
            {
              "x": 20,
              "y": 360
            },
            {
              "x": 20,
              "y": 330
            },
            {
              "point": "p4xnoxgf"
            }
          ],
          "layer": "walls",
          "panel": "m7h9tsw1",
          "feed": "pjmhir3x",
          "run": [
            {
              "x": 150,
              "y": 360
            },
            {
              "x": 20,
              "y": 360
            },
            {
              "x": 20,
              "y": 680
            },
            {
              "x": 400,
              "y": 680
            },
            {
              "x": 400,
              "y": 630
            }
          ],
          "legs": [
            [
              {
                "k": "w",
                "wall": "wtnncsky",
                "p": [
                  [
                    430,
                    300
                  ],
                  [
                    210,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wtnncsky",
                "p": [
                  [
                    210,
                    300
                  ],
                  [
                    0,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wfjze69u",
                "p": [
                  [
                    660,
                    300
                  ],
                  [
                    320,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    0,
                    300
                  ],
                  [
                    0,
                    800
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wfjze69u",
                "p": [
                  [
                    320,
                    800
                  ],
                  [
                    320,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    0,
                    1000
                  ],
                  [
                    130,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    130,
                    1000
                  ],
                  [
                    130,
                    300
                  ],
                  [
                    70,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    70,
                    300
                  ],
                  [
                    0,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wfjze69u",
                "p": [
                  [
                    320,
                    300
                  ],
                  [
                    350,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    130,
                    1000
                  ],
                  [
                    0,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wfjze69u",
                "p": [
                  [
                    320,
                    1000
                  ],
                  [
                    320,
                    800
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    0,
                    800
                  ],
                  [
                    0,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wfjze69u",
                "p": [
                  [
                    320,
                    700
                  ],
                  [
                    0,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    800,
                    700
                  ],
                  [
                    420,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    320,
                    700
                  ],
                  [
                    320,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    420,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    320,
                    1000
                  ],
                  [
                    270,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cr1y8nya",
          "name": "Sockets: Kitchen",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p96rna9q"
            },
            {
              "x": 600,
              "y": 20
            },
            {
              "x": 820,
              "y": 20
            },
            {
              "x": 820,
              "y": 200
            },
            {
              "point": "ppnkqiv7"
            }
          ],
          "layer": "walls",
          "panel": "m7h9tsw1",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wtnncsky",
                "p": [
                  [
                    580,
                    1100
                  ],
                  [
                    580,
                    700
                  ],
                  [
                    800,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wsv319lu",
                "p": [
                  [
                    0,
                    700
                  ],
                  [
                    0,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wtnncsky",
                "p": [
                  [
                    800,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wsv319lu",
                "p": [
                  [
                    0,
                    300
                  ],
                  [
                    180,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wsv319lu",
                "p": [
                  [
                    180,
                    300
                  ],
                  [
                    180,
                    700
                  ],
                  [
                    660,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    0,
                    700
                  ],
                  [
                    260,
                    700
                  ],
                  [
                    260,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    560,
                    680
                  ],
                  [
                    420,
                    680
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    400,
                    0
                  ],
                  [
                    420,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    320,
                    0
                  ],
                  [
                    320,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    420,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    320,
                    1000
                  ],
                  [
                    270,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 820,
              "y": 200
            },
            {
              "x": 820,
              "y": 680
            },
            {
              "x": 400,
              "y": 680
            },
            {
              "x": 400,
              "y": 630
            }
          ]
        },
        {
          "id": "crceqyr1",
          "name": "Sockets: Bedroom",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p5oiwulv"
            },
            {
              "x": 50,
              "y": 360
            },
            {
              "x": 20,
              "y": 360
            },
            {
              "x": 20,
              "y": 530
            },
            {
              "point": "p871cyk1"
            },
            {
              "x": 20,
              "y": 530
            },
            {
              "x": 20,
              "y": 680
            },
            {
              "x": 220,
              "y": 680
            },
            {
              "point": "pr5i54yf"
            },
            {
              "x": 220,
              "y": 680
            },
            {
              "x": 220,
              "y": 360
            },
            {
              "x": 260,
              "y": 360
            },
            {
              "point": "pcrs6d2s"
            }
          ],
          "layer": "walls",
          "panel": "m7h9tsw1",
          "feed": "pr5i54yf",
          "run": [
            {
              "x": 220,
              "y": 680
            },
            {
              "x": 400,
              "y": 680
            },
            {
              "x": 400,
              "y": 630
            }
          ],
          "legs": [
            [
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    30,
                    700
                  ],
                  [
                    0,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wfjze69u",
                "p": [
                  [
                    320,
                    700
                  ],
                  [
                    320,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    0,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wfjze69u",
                "p": [
                  [
                    320,
                    300
                  ],
                  [
                    150,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wfjze69u",
                "p": [
                  [
                    150,
                    300
                  ],
                  [
                    0,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    800,
                    300
                  ],
                  [
                    600,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    600,
                    300
                  ],
                  [
                    600,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    220,
                    680
                  ],
                  [
                    220,
                    360
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    200,
                    0
                  ],
                  [
                    200,
                    700
                  ],
                  [
                    240,
                    700
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    600,
                    300
                  ],
                  [
                    420,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    320,
                    300
                  ],
                  [
                    320,
                    900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    420,
                    900
                  ],
                  [
                    420,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    320,
                    1000
                  ],
                  [
                    270,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cs8v88k6",
          "name": "Sockets: Bathroom",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p95ifrba"
            },
            {
              "x": 590,
              "y": 680
            },
            {
              "x": 820,
              "y": 680
            },
            {
              "x": 820,
              "y": 360
            },
            {
              "point": "pzhx8txn"
            }
          ],
          "layer": "walls",
          "panel": "m7h9tsw1",
          "feed": "p95ifrba",
          "run": [
            {
              "x": 590,
              "y": 680
            },
            {
              "x": 400,
              "y": 680
            },
            {
              "x": 400,
              "y": 630
            }
          ],
          "legs": [
            [
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    230,
                    1100
                  ],
                  [
                    0,
                    1100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wsv319lu",
                "p": [
                  [
                    660,
                    1100
                  ],
                  [
                    340,
                    1100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    800,
                    1100
                  ],
                  [
                    790,
                    1100
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    230,
                    1100
                  ],
                  [
                    250,
                    1100
                  ],
                  [
                    250,
                    2400
                  ],
                  [
                    430,
                    2400
                  ],
                  [
                    430,
                    1000
                  ],
                  [
                    420,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    320,
                    1000
                  ],
                  [
                    270,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "ck92g455",
          "name": "Network cables",
          "medium": "network",
          "topology": "star",
          "cable": "Cat6",
          "color": "#2563eb",
          "nodes": [
            {
              "point": "pmdwuzax"
            },
            {
              "point": "pvkie3wi"
            },
            {
              "point": "pq53g9fm"
            }
          ],
          "layer": "walls",
          "panel": "m0xocccg",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    150,
                    1000
                  ],
                  [
                    150,
                    800
                  ],
                  [
                    370,
                    800
                  ],
                  [
                    370,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    390,
                    360
                  ],
                  [
                    400,
                    360
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    0,
                    0
                  ],
                  [
                    70,
                    0
                  ],
                  [
                    70,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    30,
                    700
                  ],
                  [
                    30,
                    800
                  ],
                  [
                    370,
                    800
                  ],
                  [
                    370,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    390,
                    360
                  ],
                  [
                    400,
                    360
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    0,
                    0
                  ],
                  [
                    70,
                    0
                  ],
                  [
                    70,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    240,
                    700
                  ],
                  [
                    240,
                    0
                  ],
                  [
                    370,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    390,
                    360
                  ],
                  [
                    400,
                    360
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    0,
                    0
                  ],
                  [
                    70,
                    0
                  ],
                  [
                    70,
                    1000
                  ]
                ]
              }
            ]
          ],
          "bends": {
            "pmdwuzax": [
              {
                "x": 170,
                "y": 360
              },
              {
                "x": 400,
                "y": 360
              },
              {
                "x": 400,
                "y": 430
              }
            ],
            "pvkie3wi": [
              {
                "x": 50,
                "y": 360
              },
              {
                "x": 400,
                "y": 360
              },
              {
                "x": 400,
                "y": 430
              }
            ],
            "pq53g9fm": [
              {
                "x": 260,
                "y": 360
              },
              {
                "x": 400,
                "y": 360
              },
              {
                "x": 400,
                "y": 430
              }
            ]
          }
        },
        {
          "id": "c9t8qn8k",
          "name": "TV cables",
          "medium": "coax",
          "topology": "star",
          "cable": "RG6",
          "color": "#9333ea",
          "nodes": [
            {
              "point": "psuhuybs"
            }
          ],
          "layer": "walls",
          "panel": "m0xocccg",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    120,
                    1000
                  ],
                  [
                    120,
                    2300
                  ],
                  [
                    380,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    0,
                    2300
                  ],
                  [
                    0,
                    1000
                  ],
                  [
                    70,
                    1000
                  ]
                ]
              }
            ]
          ],
          "bends": {
            "psuhuybs": [
              {
                "x": 140,
                "y": 360
              },
              {
                "x": 400,
                "y": 360
              },
              {
                "x": 400,
                "y": 430
              }
            ]
          }
        }
      ],
      "ceilingHeightMm": 2500,
      "walls": [
        {
          "id": "wtnncsky",
          "x1": 20,
          "y1": 20,
          "x2": 820,
          "y2": 20,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wsv319lu",
          "x1": 820,
          "y1": 20,
          "x2": 820,
          "y2": 680,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wkvskn7h",
          "x1": 820,
          "y1": 680,
          "x2": 20,
          "y2": 680,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wfjze69u",
          "x1": 20,
          "y1": 680,
          "x2": 20,
          "y2": 20,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wqu4wg54",
          "x1": 20,
          "y1": 360,
          "x2": 820,
          "y2": 360,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "wuyzq3u8",
          "x1": 500,
          "y1": 20,
          "x2": 500,
          "y2": 360,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "wqivs3qf",
          "x1": 400,
          "y1": 360,
          "x2": 400,
          "y2": 680,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "wmocy1cc",
          "x1": 580,
          "y1": 360,
          "x2": 580,
          "y2": 680,
          "thicknessMm": 100,
          "heightMm": 2500
        }
      ],
      "rooms": [
        {
          "id": "r011",
          "x": 240,
          "y": 190,
          "name": "Living room"
        },
        {
          "id": "r17",
          "x": 660,
          "y": 190,
          "name": "Kitchen"
        },
        {
          "id": "r27",
          "x": 210,
          "y": 520,
          "name": "Bedroom"
        },
        {
          "id": "r34",
          "x": 490,
          "y": 520,
          "name": "Hall"
        },
        {
          "id": "r48",
          "x": 700,
          "y": 520,
          "name": "Bathroom"
        }
      ],
      "openings": [
        {
          "id": "o3q9y48m",
          "wallId": "wkvskn7h",
          "kind": "door",
          "t": 0.4125,
          "widthMm": 900,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "ok76wqnj",
          "wallId": "wqivs3qf",
          "kind": "door",
          "t": 0.65625,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "left"
        },
        {
          "id": "o6n1v30d",
          "wallId": "wmocy1cc",
          "kind": "door",
          "t": 0.65625,
          "widthMm": 700,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "opcksocv",
          "wallId": "wqu4wg54",
          "kind": "door",
          "t": 0.5375,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "omaqusmt",
          "wallId": "wqu4wg54",
          "kind": "door",
          "t": 0.65,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "left"
        },
        {
          "id": "ootx7f07",
          "wallId": "wtnncsky",
          "kind": "window",
          "t": 0.175,
          "widthMm": 1800,
          "heightMm": 1400,
          "sillMm": 900
        },
        {
          "id": "opwbcxmq",
          "wallId": "wfjze69u",
          "kind": "window",
          "t": 0.696969696969697,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "oricslgr",
          "wallId": "wtnncsky",
          "kind": "window",
          "t": 0.825,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "oek421dz",
          "wallId": "wsv319lu",
          "kind": "window",
          "t": 0.25757575757575757,
          "widthMm": 1000,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "oqui3zy8",
          "wallId": "wfjze69u",
          "kind": "window",
          "t": 0.21212121212121213,
          "widthMm": 1400,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "olomm48n",
          "wallId": "wkvskn7h",
          "kind": "window",
          "t": 0.775,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "olcgwj81",
          "wallId": "wkvskn7h",
          "kind": "window",
          "t": 0.15,
          "widthMm": 600,
          "heightMm": 600,
          "sillMm": 1300
        }
      ],
      "objects": [
        {
          "id": "oumz94dw",
          "def": "sofa",
          "x": 320,
          "y": 72.5,
          "rot": 0,
          "label": "Sofa 1",
          "attach": {
            "wall": "wtnncsky",
            "side": -1
          }
        },
        {
          "id": "osp2um3z",
          "def": "tv-unit",
          "x": 150,
          "y": 335,
          "rot": 180,
          "label": "TV 1",
          "attach": {
            "wall": "wqu4wg54",
            "side": 1
          }
        },
        {
          "id": "oudbq4m6",
          "def": "coffee-table",
          "x": 320,
          "y": 200,
          "rot": 0,
          "label": "Coffee 1"
        },
        {
          "id": "ocr5au6f",
          "def": "bookshelf",
          "x": 480,
          "y": 90,
          "rot": 90,
          "label": "Bookshelf 1",
          "attach": {
            "wall": "wuyzq3u8",
            "side": -1
          }
        },
        {
          "id": "otrrtbtj",
          "def": "hvac-radiator",
          "x": 32.5,
          "y": 220,
          "rot": 270,
          "label": "Panel 1",
          "params": {
            "width": 1000
          },
          "attach": {
            "wall": "wfjze69u",
            "side": -1
          }
        },
        {
          "id": "o8d5vdcb",
          "def": "lamp-floor",
          "x": 45,
          "y": 330,
          "rot": 270,
          "label": "Floor 1",
          "attach": {
            "wall": "wfjze69u",
            "side": -1
          }
        },
        {
          "id": "olfivme0",
          "def": "fridge",
          "x": 540,
          "y": 60,
          "rot": 0,
          "label": "Fridge-freez 1",
          "attach": {
            "wall": "wtnncsky",
            "side": -1
          }
        },
        {
          "id": "o25yk4oo",
          "def": "kitchen-sink",
          "x": 630,
          "y": 57.5,
          "rot": 0,
          "label": "Kitchen 1",
          "attach": {
            "wall": "wtnncsky",
            "side": -1
          }
        },
        {
          "id": "ob9qh99z",
          "def": "dishwasher",
          "x": 720,
          "y": 57.5,
          "rot": 0,
          "label": "Dishwasher 1",
          "attach": {
            "wall": "wtnncsky",
            "side": -1
          }
        },
        {
          "id": "otu3yv8s",
          "def": "hob",
          "x": 780,
          "y": 53.5,
          "rot": 0,
          "label": "Hob 1",
          "attach": {
            "wall": "wtnncsky",
            "side": -1
          }
        },
        {
          "id": "opnvyei5",
          "def": "dining-table",
          "x": 700,
          "y": 240,
          "rot": 0,
          "label": "Dining 1",
          "params": {
            "width": 1000,
            "depth": 700
          }
        },
        {
          "id": "oni2sa4x",
          "def": "chair",
          "x": 675,
          "y": 175,
          "rot": 0,
          "label": "Chair 1"
        },
        {
          "id": "ovxpb5sp",
          "def": "chair",
          "x": 725,
          "y": 175,
          "rot": 0,
          "label": "Chair 2"
        },
        {
          "id": "oca7k0f7",
          "def": "hvac-radiator",
          "x": 807.5,
          "y": 190,
          "rot": 90,
          "label": "Panel 2",
          "params": {
            "width": 800
          },
          "attach": {
            "wall": "wsv319lu",
            "side": -1
          }
        },
        {
          "id": "oxjcyp41",
          "def": "pendant",
          "x": 700,
          "y": 240,
          "rot": 0,
          "label": "Pendant 1"
        },
        {
          "id": "ov3s5a85",
          "def": "nightstand",
          "x": 53,
          "y": 385,
          "rot": 0,
          "label": "Nightstand 1",
          "attach": {
            "wall": "wqu4wg54",
            "side": -1
          }
        },
        {
          "id": "of0k6nm9",
          "def": "bed",
          "x": 155,
          "y": 465,
          "rot": 0,
          "label": "Bed 1",
          "attach": {
            "wall": "wqu4wg54",
            "side": -1
          }
        },
        {
          "id": "omlyjsxv",
          "def": "nightstand",
          "x": 258,
          "y": 385,
          "rot": 0,
          "label": "Nightstand 2",
          "attach": {
            "wall": "wqu4wg54",
            "side": -1
          }
        },
        {
          "id": "ovl3dabm",
          "def": "wardrobe",
          "x": 365,
          "y": 425,
          "rot": 90,
          "label": "Wardrobe 1",
          "params": {
            "width": 1000
          },
          "attach": {
            "wall": "wqivs3qf",
            "side": -1
          }
        },
        {
          "id": "oloceqfr",
          "def": "hvac-radiator",
          "x": 32.5,
          "y": 550,
          "rot": 270,
          "label": "Panel 3",
          "params": {
            "width": 1000
          },
          "attach": {
            "wall": "wfjze69u",
            "side": -1
          }
        },
        {
          "id": "o3chhzr5",
          "def": "bath",
          "x": 675,
          "y": 402.5,
          "rot": 0,
          "label": "Bath 1",
          "attach": {
            "wall": "wqu4wg54",
            "side": -1
          }
        },
        {
          "id": "o21yn0vm",
          "def": "washer",
          "x": 782.5,
          "y": 490,
          "rot": 90,
          "label": "Washing 1",
          "attach": {
            "wall": "wsv319lu",
            "side": -1
          }
        },
        {
          "id": "onxk83ud",
          "def": "basin",
          "x": 650,
          "y": 649.5,
          "rot": 180,
          "label": "Wash 1",
          "attach": {
            "wall": "wkvskn7h",
            "side": -1
          }
        },
        {
          "id": "odumtf9r",
          "def": "wc",
          "x": 719,
          "y": 640,
          "rot": 180,
          "label": "WC 1",
          "attach": {
            "wall": "wkvskn7h",
            "side": -1
          }
        },
        {
          "id": "ovnnmjds",
          "def": "hvac-radiator-towel",
          "x": 808.5,
          "y": 565,
          "rot": 90,
          "label": "Towel 1",
          "params": {
            "width": 500,
            "height": 1000
          },
          "attach": {
            "wall": "wsv319lu",
            "side": -1
          }
        },
        {
          "id": "of8oi8m1",
          "def": "hvac-radiator",
          "x": 410,
          "y": 500,
          "rot": 270,
          "label": "Panel 4",
          "params": {
            "width": 600
          },
          "attach": {
            "wall": "wqivs3qf",
            "side": 1
          }
        },
        {
          "id": "o14mdb8c",
          "def": "hvac-district-unit",
          "x": 562.5,
          "y": 475,
          "rot": 90,
          "label": "District 1",
          "attach": {
            "wall": "wmocy1cc",
            "side": -1
          }
        },
        {
          "id": "of6u9daz",
          "def": "water-heater",
          "x": 607.5,
          "y": 468,
          "rot": 270,
          "label": "Water 1",
          "attach": {
            "wall": "wmocy1cc",
            "side": 1
          }
        }
      ],
      "plumbing": {
        "fixtures": [
          {
            "id": "x9dsvn5m",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 175,
            "label": "RA1",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "otrrtbtj",
              "need": "rad-flow"
            },
            "flowLpm": 0.8
          },
          {
            "id": "xgzgr6k5",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 265,
            "label": "RA2",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "otrrtbtj",
              "need": "rad-return"
            },
            "flowLpm": 0.8
          },
          {
            "id": "x58xkg56",
            "kind": "faucet",
            "appliance": "kitchen-sink",
            "x": 611,
            "y": 28,
            "label": "KS1",
            "heightMm": 550,
            "source": {
              "object": "o25yk4oo",
              "need": "sink-cold"
            }
          },
          {
            "id": "xd2d0rhs",
            "kind": "siphon",
            "appliance": "kitchen-sink",
            "x": 611,
            "y": 28,
            "label": "KS2",
            "heightMm": 450,
            "source": {
              "object": "o25yk4oo",
              "need": "sink-waste"
            }
          },
          {
            "id": "xsv0wbd9",
            "kind": "valve",
            "appliance": "dishwasher",
            "x": 758,
            "y": 28,
            "label": "DW1",
            "heightMm": 300,
            "source": {
              "object": "ob9qh99z",
              "need": "dw-cold"
            }
          },
          {
            "id": "xkrpaxxa",
            "kind": "siphon",
            "appliance": "dishwasher",
            "x": 758,
            "y": 28,
            "label": "DW2",
            "heightMm": 300,
            "source": {
              "object": "ob9qh99z",
              "need": "dw-waste"
            }
          },
          {
            "id": "xvddjv48",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 226,
            "label": "RA3",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oca7k0f7",
              "need": "rad-flow"
            },
            "flowLpm": 0.6
          },
          {
            "id": "x4vgja10",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 154,
            "label": "RA4",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oca7k0f7",
              "need": "rad-return"
            },
            "flowLpm": 0.6
          },
          {
            "id": "xjs1lpzg",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 505,
            "label": "RA5",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oloceqfr",
              "need": "rad-flow"
            },
            "flowLpm": 0.8
          },
          {
            "id": "xmes3wpq",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 595,
            "label": "RA6",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oloceqfr",
              "need": "rad-return"
            },
            "flowLpm": 0.8
          },
          {
            "id": "xq4sw4a8",
            "kind": "faucet",
            "appliance": "bath",
            "x": 745,
            "y": 365,
            "label": "BT1",
            "heightMm": 650,
            "source": {
              "object": "o3chhzr5",
              "need": "bath-cold"
            }
          },
          {
            "id": "xid3zamn",
            "kind": "siphon",
            "appliance": "bath",
            "x": 745,
            "y": 365,
            "label": "BT2",
            "heightMm": 120,
            "source": {
              "object": "o3chhzr5",
              "need": "bath-waste"
            }
          },
          {
            "id": "xj193tct",
            "kind": "valve",
            "appliance": "washer",
            "x": 813,
            "y": 528,
            "label": "WM1",
            "heightMm": 600,
            "source": {
              "object": "o21yn0vm",
              "need": "wm-cold"
            }
          },
          {
            "id": "xlvylklr",
            "kind": "siphon",
            "appliance": "washer",
            "x": 813,
            "y": 528,
            "label": "WM2",
            "heightMm": 600,
            "source": {
              "object": "o21yn0vm",
              "need": "wm-waste"
            }
          },
          {
            "id": "xxvu823g",
            "kind": "faucet",
            "appliance": "basin",
            "x": 650,
            "y": 673,
            "label": "WB1",
            "heightMm": 550,
            "source": {
              "object": "onxk83ud",
              "need": "wb-cold"
            }
          },
          {
            "id": "xo7c9qsl",
            "kind": "siphon",
            "appliance": "basin",
            "x": 650,
            "y": 673,
            "label": "WB2",
            "heightMm": 500,
            "source": {
              "object": "onxk83ud",
              "need": "wb-waste"
            }
          },
          {
            "id": "xoe46fqa",
            "kind": "valve",
            "appliance": "wc",
            "x": 719,
            "y": 673,
            "label": "WC1",
            "heightMm": 250,
            "source": {
              "object": "odumtf9r",
              "need": "wc-cold"
            }
          },
          {
            "id": "xcmrbdpr",
            "kind": "siphon",
            "appliance": "wc",
            "x": 719,
            "y": 673,
            "label": "WC2",
            "heightMm": 180,
            "source": {
              "object": "odumtf9r",
              "need": "wc-waste"
            }
          },
          {
            "id": "xrn8oeig",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 585,
            "label": "RA7",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "ovnnmjds",
              "need": "tow-flow"
            },
            "flowLpm": 0.7
          },
          {
            "id": "xb8ycjg2",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 545,
            "label": "RA8",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "ovnnmjds",
              "need": "tow-return"
            },
            "flowLpm": 0.7
          },
          {
            "id": "x8iv73bf",
            "kind": "valve",
            "appliance": "radiator",
            "x": 405,
            "y": 473,
            "label": "RA9",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "of8oi8m1",
              "need": "rad-flow"
            },
            "flowLpm": 0.5
          },
          {
            "id": "xpmmlrxr",
            "kind": "valve",
            "appliance": "radiator",
            "x": 405,
            "y": 514,
            "label": "RA10",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "of8oi8m1",
              "need": "rad-return"
            },
            "flowLpm": 0.5
          },
          {
            "id": "x9ttih3m",
            "kind": "valve",
            "appliance": "heat-interface",
            "x": 405,
            "y": 465,
            "label": "DH1",
            "service": "heat",
            "heightMm": 0,
            "source": {
              "object": "o14mdb8c",
              "need": "dh-flow"
            },
            "flowLpm": 8.6
          },
          {
            "id": "xdf9ub0y",
            "kind": "valve",
            "appliance": "heat-interface",
            "x": 405,
            "y": 480,
            "label": "DH2",
            "service": "heat",
            "heightMm": 0,
            "source": {
              "object": "o14mdb8c",
              "need": "dh-return"
            },
            "flowLpm": 8.6
          },
          {
            "id": "xnr8knvh",
            "kind": "faucet",
            "appliance": "water-heater",
            "x": 585,
            "y": 468,
            "label": "WH1",
            "heightMm": 120,
            "source": {
              "object": "of6u9daz",
              "need": "wh-cold"
            }
          }
        ],
        "nodes": [
          {
            "id": "npkajv69",
            "kind": "exit",
            "service": "waste",
            "x": 760,
            "y": 675
          },
          {
            "id": "nx5msxin",
            "kind": "junction",
            "service": "waste",
            "x": 719,
            "y": 671.3
          },
          {
            "id": "nvklphea",
            "kind": "junction",
            "service": "waste",
            "x": 811.3,
            "y": 528
          },
          {
            "id": "nbhgyjhl",
            "kind": "junction",
            "service": "waste",
            "x": 745,
            "y": 366.2
          },
          {
            "id": "n781n5q6",
            "kind": "junction",
            "service": "waste",
            "x": 757.78,
            "y": 34.35
          },
          {
            "id": "ng29562s",
            "kind": "junction",
            "service": "cold",
            "x": 586.2,
            "y": 460.5
          },
          {
            "id": "n7xfrj2x",
            "kind": "junction",
            "service": "cold",
            "x": 586.2,
            "y": 460.5
          },
          {
            "id": "n56xgs8c",
            "kind": "junction",
            "service": "cold",
            "x": 727.57,
            "y": 380.34
          },
          {
            "id": "n9g4geb4",
            "kind": "junction",
            "service": "cold",
            "x": 642.5,
            "y": 671.3
          },
          {
            "id": "ncopy7nk",
            "kind": "junction",
            "service": "cold",
            "x": 752.5,
            "y": 366.2
          },
          {
            "id": "n4bz1kfq",
            "kind": "junction",
            "service": "cold",
            "x": 637.5,
            "y": 76.54
          },
          {
            "id": "nazzgr03",
            "kind": "junction",
            "service": "hot",
            "x": 586.2,
            "y": 475.5
          },
          {
            "id": "n03afjml",
            "kind": "junction",
            "service": "hot",
            "x": 709.04,
            "y": 374.88
          },
          {
            "id": "ntbc9e2n",
            "kind": "junction",
            "service": "heat",
            "x": 406.2,
            "y": 472.5
          },
          {
            "id": "n92v0sot",
            "kind": "junction",
            "service": "heat",
            "x": 406.2,
            "y": 472.5
          },
          {
            "id": "nztm7763",
            "kind": "junction",
            "service": "heat",
            "x": 642.75,
            "y": 343.77
          },
          {
            "id": "nv0l6b02",
            "kind": "junction",
            "service": "heat",
            "x": 634.44,
            "y": 432.81
          },
          {
            "id": "nekm0jo6",
            "kind": "junction",
            "service": "heat",
            "x": 406.2,
            "y": 472.5
          },
          {
            "id": "ntqfood2",
            "kind": "junction",
            "service": "heat",
            "x": 406.2,
            "y": 472.5
          },
          {
            "id": "npibx0vy",
            "kind": "junction",
            "service": "heat",
            "x": 168,
            "y": 341.57
          },
          {
            "id": "n256kq6s",
            "kind": "junction",
            "service": "heat",
            "x": 56.9,
            "y": 502.57
          }
        ],
        "pipes": [
          {
            "id": "pp0mfmx6u",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "fixture": "xcmrbdpr",
              "service": "waste"
            },
            "b": {
              "node": "nx5msxin"
            },
            "route": [
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    100,
                    200
                  ],
                  [
                    100,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    720,
                    680
                  ],
                  [
                    720,
                    670
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 720,
                "y": 680
              },
              {
                "x": 720,
                "y": 670
              }
            ]
          },
          {
            "id": "pp4ets5mb",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "nx5msxin"
            },
            "b": {
              "node": "npkajv69"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    720,
                    670
                  ],
                  [
                    750,
                    670
                  ],
                  [
                    760,
                    680
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 720,
                "y": 670
              },
              {
                "x": 750,
                "y": 670
              },
              {
                "x": 760,
                "y": 680
              }
            ]
          },
          {
            "id": "ppzuo0sqa",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "xo7c9qsl",
              "service": "waste"
            },
            "b": {
              "node": "nx5msxin"
            },
            "route": [
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    170,
                    500
                  ],
                  [
                    120,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    700,
                    680
                  ],
                  [
                    710,
                    670
                  ],
                  [
                    720,
                    670
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 650,
                "y": 680
              },
              {
                "x": 700,
                "y": 680
              },
              {
                "x": 710,
                "y": 670
              },
              {
                "x": 720,
                "y": 670
              }
            ]
          },
          {
            "id": "pp9ddsw3u",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xlvylklr",
              "service": "waste"
            },
            "b": {
              "node": "nvklphea"
            },
            "route": [
              {
                "k": "w",
                "wall": "wsv319lu",
                "p": [
                  [
                    510,
                    600
                  ],
                  [
                    510,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    820,
                    530
                  ],
                  [
                    810,
                    530
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 820,
                "y": 528
              },
              {
                "x": 820,
                "y": 530
              },
              {
                "x": 811.3,
                "y": 530
              }
            ]
          },
          {
            "id": "ppi2mqtjn",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 75,
            "a": {
              "node": "nvklphea"
            },
            "b": {
              "node": "npkajv69"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    810,
                    530
                  ],
                  [
                    760,
                    580
                  ],
                  [
                    760,
                    680
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 810,
                "y": 528
              },
              {
                "x": 810,
                "y": 530
              },
              {
                "x": 760,
                "y": 580
              }
            ]
          },
          {
            "id": "pp54wiz4w",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xid3zamn",
              "service": "waste"
            },
            "b": {
              "node": "nbhgyjhl"
            },
            "route": [
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    730,
                    100
                  ],
                  [
                    730,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    750,
                    360
                  ],
                  [
                    750,
                    370
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 750,
                "y": 366.2
              },
              {
                "x": 750,
                "y": 370
              },
              {
                "x": 745,
                "y": 370
              }
            ]
          },
          {
            "id": "ppq012if2",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 75,
            "a": {
              "node": "nbhgyjhl"
            },
            "b": {
              "node": "nvklphea"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    750,
                    370
                  ],
                  [
                    810,
                    430
                  ],
                  [
                    810,
                    530
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 750,
                "y": 366.2
              },
              {
                "x": 750,
                "y": 370
              },
              {
                "x": 810,
                "y": 430
              },
              {
                "x": 810,
                "y": 530
              },
              {
                "x": 811.3,
                "y": 530
              }
            ]
          },
          {
            "id": "pp4ycn8pa",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "xkrpaxxa",
              "service": "waste"
            },
            "b": {
              "node": "n781n5q6"
            },
            "route": [
              {
                "k": "w",
                "wall": "wtnncsky",
                "p": [
                  [
                    740,
                    300
                  ],
                  [
                    740,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    760,
                    20
                  ],
                  [
                    760,
                    30
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 760,
                "y": 28.7
              },
              {
                "x": 760,
                "y": 30
              },
              {
                "x": 757.78,
                "y": 30
              }
            ]
          },
          {
            "id": "pp7s0txot",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "node": "n781n5q6"
            },
            "b": {
              "node": "nbhgyjhl"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    760,
                    30
                  ],
                  [
                    760,
                    360
                  ],
                  [
                    750,
                    370
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 760,
                "y": 34.35
              },
              {
                "x": 760,
                "y": 360
              },
              {
                "x": 750,
                "y": 370
              },
              {
                "x": 745,
                "y": 370
              }
            ]
          },
          {
            "id": "pp5x1pfrg",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xd2d0rhs",
              "service": "waste"
            },
            "b": {
              "node": "n781n5q6"
            },
            "route": [
              {
                "k": "w",
                "wall": "wtnncsky",
                "p": [
                  [
                    590,
                    500
                  ],
                  [
                    640,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    660,
                    20
                  ],
                  [
                    670,
                    30
                  ],
                  [
                    760,
                    30
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 610,
                "y": 20
              },
              {
                "x": 660,
                "y": 20
              },
              {
                "x": 670,
                "y": 30
              },
              {
                "x": 757.78,
                "y": 30
              }
            ]
          },
          {
            "id": "pppbjqojx",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "xnr8knvh",
              "service": "cold"
            },
            "b": {
              "node": "n7xfrj2x"
            },
            "route": [
              {
                "k": "w",
                "wall": "wmocy1cc",
                "p": [
                  [
                    100,
                    100
                  ],
                  [
                    100,
                    400
                  ]
                ]
              }
            ]
          },
          {
            "id": "ppir0cqen",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "ng29562s"
            },
            "b": {
              "marker": "pmwftp8no"
            },
            "route": [
              {
                "k": "w",
                "wall": "wmocy1cc",
                "p": [
                  [
                    100,
                    400
                  ],
                  [
                    100,
                    1200
                  ],
                  [
                    50,
                    1200
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 580,
                "y": 460
              },
              {
                "x": 580,
                "y": 410
              }
            ]
          },
          {
            "id": "pp77w62jo",
            "service": "cold",
            "material": "pex",
            "dn": 25,
            "a": {
              "fixture": "xq4sw4a8",
              "service": "cold"
            },
            "b": {
              "node": "ncopy7nk"
            },
            "route": [
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    730,
                    700
                  ],
                  [
                    730,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 750,
                "y": 366.2
              },
              {
                "x": 750,
                "y": 360
              },
              {
                "x": 752.5,
                "y": 360
              }
            ]
          },
          {
            "id": "pp84bz5h0",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "n7xfrj2x"
            },
            "b": {
              "node": "ng29562s"
            },
            "route": [
              {
                "k": "w",
                "wall": "wmocy1cc",
                "p": [
                  [
                    100,
                    400
                  ]
                ]
              }
            ]
          },
          {
            "id": "pp0wspy34",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xxvu823g",
              "service": "cold"
            },
            "b": {
              "node": "n9g4geb4"
            },
            "route": [
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    180,
                    600
                  ],
                  [
                    180,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 640,
                "y": 671.3
              },
              {
                "x": 640,
                "y": 680
              },
              {
                "x": 642.5,
                "y": 680
              }
            ]
          },
          {
            "id": "pphhmu13s",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "n56xgs8c"
            },
            "b": {
              "node": "ng29562s"
            },
            "route": [
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    710,
                    400
                  ],
                  [
                    580,
                    400
                  ],
                  [
                    580,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    600,
                    360
                  ],
                  [
                    580,
                    360
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wmocy1cc",
                "p": [
                  [
                    0,
                    0
                  ],
                  [
                    100,
                    0
                  ],
                  [
                    100,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 730,
                "y": 380.34
              },
              {
                "x": 730,
                "y": 360
              },
              {
                "x": 580,
                "y": 360
              },
              {
                "x": 580,
                "y": 460
              }
            ]
          },
          {
            "id": "ppjhfc8xs",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "xj193tct",
              "service": "cold"
            },
            "b": {
              "node": "n56xgs8c"
            },
            "route": [
              {
                "k": "w",
                "wall": "wsv319lu",
                "p": [
                  [
                    510,
                    600
                  ],
                  [
                    340,
                    600
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    800,
                    600
                  ],
                  [
                    800,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wsv319lu",
                "p": [
                  [
                    340,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    800,
                    400
                  ],
                  [
                    710,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 820,
                "y": 528
              },
              {
                "x": 820,
                "y": 360
              },
              {
                "x": 727.57,
                "y": 360
              }
            ]
          },
          {
            "id": "ppb2vqts8",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "node": "n9g4geb4"
            },
            "b": {
              "node": "n7xfrj2x"
            },
            "route": [
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    180,
                    400
                  ],
                  [
                    240,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wmocy1cc",
                "p": [
                  [
                    320,
                    400
                  ],
                  [
                    320,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    240,
                    300
                  ],
                  [
                    240,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wmocy1cc",
                "p": [
                  [
                    320,
                    0
                  ],
                  [
                    270,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    580,
                    630
                  ],
                  [
                    580,
                    510
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wmocy1cc",
                "p": [
                  [
                    150,
                    0
                  ],
                  [
                    100,
                    0
                  ],
                  [
                    100,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 640,
                "y": 671.3
              },
              {
                "x": 640,
                "y": 680
              },
              {
                "x": 580,
                "y": 680
              },
              {
                "x": 580,
                "y": 460
              }
            ]
          },
          {
            "id": "pp8e8y8qx",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xoe46fqa",
              "service": "cold"
            },
            "b": {
              "node": "n9g4geb4"
            },
            "route": [
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    100,
                    300
                  ],
                  [
                    180,
                    300
                  ],
                  [
                    180,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 720,
                "y": 680
              },
              {
                "x": 642.5,
                "y": 680
              }
            ]
          },
          {
            "id": "pp8hmld98",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "ncopy7nk"
            },
            "b": {
              "node": "n56xgs8c"
            },
            "route": [
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    730,
                    400
                  ],
                  [
                    710,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 750,
                "y": 366.2
              },
              {
                "x": 750,
                "y": 360
              },
              {
                "x": 727.57,
                "y": 360
              }
            ]
          },
          {
            "id": "ppuyyorww",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "x58xkg56",
              "service": "cold"
            },
            "b": {
              "node": "n4bz1kfq"
            },
            "route": [
              {
                "k": "w",
                "wall": "wtnncsky",
                "p": [
                  [
                    600,
                    600
                  ],
                  [
                    600,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    620,
                    20
                  ],
                  [
                    620,
                    80
                  ],
                  [
                    640,
                    80
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 620,
                "y": 28.7
              },
              {
                "x": 620,
                "y": 80
              },
              {
                "x": 637.5,
                "y": 80
              }
            ]
          },
          {
            "id": "ppv9ug2ig",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "node": "n4bz1kfq"
            },
            "b": {
              "node": "ncopy7nk"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    640,
                    80
                  ],
                  [
                    620,
                    80
                  ],
                  [
                    620,
                    360
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    600,
                    0
                  ],
                  [
                    600,
                    400
                  ],
                  [
                    730,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 640,
                "y": 76.54
              },
              {
                "x": 640,
                "y": 80
              },
              {
                "x": 620,
                "y": 80
              },
              {
                "x": 620,
                "y": 360
              },
              {
                "x": 752.5,
                "y": 360
              }
            ]
          },
          {
            "id": "pp9ityguk",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xsv0wbd9",
              "service": "cold"
            },
            "b": {
              "node": "n4bz1kfq"
            },
            "route": [
              {
                "k": "w",
                "wall": "wtnncsky",
                "p": [
                  [
                    740,
                    300
                  ],
                  [
                    620,
                    300
                  ],
                  [
                    620,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    640,
                    20
                  ],
                  [
                    640,
                    80
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 760,
                "y": 28.7
              },
              {
                "x": 760,
                "y": 20
              },
              {
                "x": 640,
                "y": 20
              },
              {
                "x": 640,
                "y": 80
              },
              {
                "x": 637.5,
                "y": 80
              }
            ]
          },
          {
            "id": "pp3nbdvzz",
            "service": "hot",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "xnr8knvh",
              "service": "hot"
            },
            "b": {
              "node": "nazzgr03"
            },
            "route": [
              {
                "k": "w",
                "wall": "wmocy1cc",
                "p": [
                  [
                    120,
                    100
                  ],
                  [
                    120,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 580,
                "y": 475.5
              },
              {
                "x": 580,
                "y": 480
              },
              {
                "x": 586.2,
                "y": 480
              }
            ]
          },
          {
            "id": "pp1ujumxn",
            "service": "hot",
            "material": "pex",
            "dn": 25,
            "a": {
              "fixture": "xq4sw4a8",
              "service": "hot"
            },
            "b": {
              "node": "n03afjml"
            },
            "route": [
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    720,
                    700
                  ],
                  [
                    690,
                    700
                  ],
                  [
                    690,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 740,
                "y": 366.2
              },
              {
                "x": 740,
                "y": 360
              },
              {
                "x": 710,
                "y": 360
              }
            ]
          },
          {
            "id": "pp51djufs",
            "service": "hot",
            "material": "pex",
            "dn": 25,
            "a": {
              "node": "nazzgr03"
            },
            "b": {
              "marker": "pmwftp8no"
            },
            "route": [
              {
                "k": "w",
                "wall": "wmocy1cc",
                "p": [
                  [
                    120,
                    500
                  ],
                  [
                    120,
                    1500
                  ],
                  [
                    50,
                    1500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 580,
                "y": 475.5
              },
              {
                "x": 580,
                "y": 410
              }
            ]
          },
          {
            "id": "pp77pboxm",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xxvu823g",
              "service": "hot"
            },
            "b": {
              "node": "nazzgr03"
            },
            "route": [
              {
                "k": "w",
                "wall": "wkvskn7h",
                "p": [
                  [
                    160,
                    600
                  ],
                  [
                    250,
                    600
                  ],
                  [
                    250,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    570,
                    680
                  ],
                  [
                    570,
                    480
                  ],
                  [
                    580,
                    480
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wmocy1cc",
                "p": [
                  [
                    120,
                    0
                  ],
                  [
                    120,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 660,
                "y": 671.3
              },
              {
                "x": 660,
                "y": 680
              },
              {
                "x": 570,
                "y": 680
              },
              {
                "x": 570,
                "y": 480
              },
              {
                "x": 586.2,
                "y": 480
              }
            ]
          },
          {
            "id": "pptcu5elx",
            "service": "hot",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "n03afjml"
            },
            "b": {
              "marker": "pmwftp8no"
            },
            "route": [
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    690,
                    500
                  ],
                  [
                    690,
                    2300
                  ],
                  [
                    560,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wmocy1cc",
                "p": [
                  [
                    0,
                    2300
                  ],
                  [
                    0,
                    1500
                  ],
                  [
                    50,
                    1500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 710,
                "y": 360
              },
              {
                "x": 580,
                "y": 360
              },
              {
                "x": 580,
                "y": 410
              }
            ]
          },
          {
            "id": "pp8iw22xq",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "x58xkg56",
              "service": "hot"
            },
            "b": {
              "node": "n03afjml"
            },
            "route": [
              {
                "k": "w",
                "wall": "wtnncsky",
                "p": [
                  [
                    580,
                    600
                  ],
                  [
                    580,
                    0
                  ],
                  [
                    590,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    610,
                    20
                  ],
                  [
                    610,
                    360
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    590,
                    0
                  ],
                  [
                    590,
                    500
                  ],
                  [
                    690,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 600,
                "y": 28.7
              },
              {
                "x": 600,
                "y": 20
              },
              {
                "x": 610,
                "y": 20
              },
              {
                "x": 610,
                "y": 360
              },
              {
                "x": 710,
                "y": 360
              }
            ]
          },
          {
            "id": "ppyof6y2f",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "fixture": "x9ttih3m",
              "service": "heat"
            },
            "b": {
              "node": "nekm0jo6"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    110,
                    0
                  ],
                  [
                    110,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 400,
                "y": 472.5
              },
              {
                "x": 400,
                "y": 470
              },
              {
                "x": 406.2,
                "y": 470
              }
            ]
          },
          {
            "id": "pp4idbvck",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "fixture": "xdf9ub0y",
              "service": "heat"
            },
            "b": {
              "node": "ntqfood2"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    110,
                    0
                  ],
                  [
                    110,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 400,
                "y": 472.5
              },
              {
                "x": 400,
                "y": 470
              },
              {
                "x": 406.2,
                "y": 470
              }
            ]
          },
          {
            "id": "pp02qo62z",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "ntbc9e2n"
            },
            "b": {
              "marker": "pmwftp8no"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    110,
                    100
                  ],
                  [
                    110,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    400,
                    470
                  ],
                  [
                    570,
                    470
                  ],
                  [
                    570,
                    410
                  ],
                  [
                    580,
                    410
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wmocy1cc",
                "p": [
                  [
                    50,
                    0
                  ],
                  [
                    50,
                    1100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 400,
                "y": 472.5
              },
              {
                "x": 400,
                "y": 470
              },
              {
                "x": 570,
                "y": 470
              },
              {
                "x": 570,
                "y": 410
              },
              {
                "x": 572,
                "y": 410
              }
            ]
          },
          {
            "id": "ppo0thu28",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x8iv73bf",
              "service": "heat"
            },
            "b": {
              "node": "ntbc9e2n"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    110,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 400,
                "y": 473
              },
              {
                "x": 400,
                "y": 470
              },
              {
                "x": 406.2,
                "y": 470
              }
            ]
          },
          {
            "id": "ppwq23fna",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "n92v0sot"
            },
            "b": {
              "marker": "pmwftp8no"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    110,
                    100
                  ],
                  [
                    110,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    400,
                    470
                  ],
                  [
                    570,
                    470
                  ],
                  [
                    570,
                    410
                  ],
                  [
                    580,
                    410
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wmocy1cc",
                "p": [
                  [
                    50,
                    0
                  ],
                  [
                    50,
                    1100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 400,
                "y": 472.5
              },
              {
                "x": 400,
                "y": 470
              },
              {
                "x": 570,
                "y": 470
              },
              {
                "x": 570,
                "y": 410
              },
              {
                "x": 572,
                "y": 410
              }
            ]
          },
          {
            "id": "ppkxecqqw",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xpmmlrxr",
              "service": "heat"
            },
            "b": {
              "node": "n92v0sot"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    150,
                    100
                  ],
                  [
                    110,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 400,
                "y": 514
              },
              {
                "x": 400,
                "y": 470
              },
              {
                "x": 406.2,
                "y": 470
              }
            ]
          },
          {
            "id": "ppzh52zu3",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xb8ycjg2",
              "service": "heat"
            },
            "b": {
              "node": "nv0l6b02"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wsv319lu",
                "p": [
                  [
                    530,
                    100
                  ],
                  [
                    530,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    820,
                    550
                  ],
                  [
                    630,
                    550
                  ],
                  [
                    630,
                    430
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 820,
                "y": 545
              },
              {
                "x": 820,
                "y": 550
              },
              {
                "x": 630,
                "y": 550
              },
              {
                "x": 630,
                "y": 430
              },
              {
                "x": 634.44,
                "y": 430
              }
            ]
          },
          {
            "id": "ppm6q8kgw",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xvddjv48",
              "service": "heat"
            },
            "b": {
              "node": "nztm7763"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wsv319lu",
                "p": [
                  [
                    210,
                    100
                  ],
                  [
                    210,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    820,
                    230
                  ],
                  [
                    640,
                    230
                  ],
                  [
                    640,
                    360
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    620,
                    0
                  ],
                  [
                    620,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 820,
                "y": 226
              },
              {
                "x": 820,
                "y": 230
              },
              {
                "x": 640,
                "y": 230
              },
              {
                "x": 640,
                "y": 360
              },
              {
                "x": 642.75,
                "y": 360
              }
            ]
          },
          {
            "id": "pp8cnxbhu",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nztm7763"
            },
            "b": {
              "marker": "pmwftp8no"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    620,
                    100
                  ],
                  [
                    620,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    640,
                    360
                  ],
                  [
                    640,
                    410
                  ],
                  [
                    580,
                    410
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wmocy1cc",
                "p": [
                  [
                    50,
                    0
                  ],
                  [
                    50,
                    1100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 640,
                "y": 343.77
              },
              {
                "x": 640,
                "y": 410
              },
              {
                "x": 572,
                "y": 410
              }
            ]
          },
          {
            "id": "ppak2crhw",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xrn8oeig",
              "service": "heat"
            },
            "b": {
              "node": "nztm7763"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wsv319lu",
                "p": [
                  [
                    570,
                    100
                  ],
                  [
                    570,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    820,
                    590
                  ],
                  [
                    640,
                    590
                  ],
                  [
                    640,
                    360
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    620,
                    0
                  ],
                  [
                    620,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 820,
                "y": 585
              },
              {
                "x": 820,
                "y": 590
              },
              {
                "x": 640,
                "y": 590
              },
              {
                "x": 640,
                "y": 360
              },
              {
                "x": 642.75,
                "y": 360
              }
            ]
          },
          {
            "id": "ppo87vkg1",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nv0l6b02"
            },
            "b": {
              "marker": "pmwftp8no"
            },
            "label": "Return",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    630,
                    430
                  ],
                  [
                    630,
                    410
                  ],
                  [
                    580,
                    410
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wmocy1cc",
                "p": [
                  [
                    50,
                    0
                  ],
                  [
                    50,
                    1100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 630,
                "y": 432.81
              },
              {
                "x": 630,
                "y": 410
              },
              {
                "x": 572,
                "y": 410
              }
            ]
          },
          {
            "id": "ppjusewff",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x4vgja10",
              "service": "heat"
            },
            "b": {
              "node": "nv0l6b02"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wsv319lu",
                "p": [
                  [
                    130,
                    100
                  ],
                  [
                    130,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    820,
                    150
                  ],
                  [
                    630,
                    150
                  ],
                  [
                    630,
                    430
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 820,
                "y": 154
              },
              {
                "x": 820,
                "y": 150
              },
              {
                "x": 630,
                "y": 150
              },
              {
                "x": 630,
                "y": 430
              },
              {
                "x": 634.44,
                "y": 430
              }
            ]
          },
          {
            "id": "pph8i7j9g",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "nekm0jo6"
            },
            "b": {
              "node": "ntbc9e2n"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    110,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 400,
                "y": 472.5
              },
              {
                "x": 400,
                "y": 470
              },
              {
                "x": 406.2,
                "y": 470
              }
            ]
          },
          {
            "id": "pp97zo1ua",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xjs1lpzg",
              "service": "heat"
            },
            "b": {
              "node": "n256kq6s"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wfjze69u",
                "p": [
                  [
                    180,
                    100
                  ],
                  [
                    180,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    20,
                    500
                  ],
                  [
                    60,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 20,
                "y": 505
              },
              {
                "x": 20,
                "y": 500
              },
              {
                "x": 56.9,
                "y": 500
              }
            ]
          },
          {
            "id": "ppvuxcphl",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "ntqfood2"
            },
            "b": {
              "node": "n92v0sot"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    110,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 400,
                "y": 472.5
              },
              {
                "x": 400,
                "y": 470
              },
              {
                "x": 406.2,
                "y": 470
              }
            ]
          },
          {
            "id": "ppbeefcgb",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xgzgr6k5",
              "service": "heat"
            },
            "b": {
              "node": "npibx0vy"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wfjze69u",
                "p": [
                  [
                    420,
                    100
                  ],
                  [
                    420,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    20,
                    260
                  ],
                  [
                    170,
                    260
                  ],
                  [
                    170,
                    360
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    150,
                    0
                  ],
                  [
                    150,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 20,
                "y": 265
              },
              {
                "x": 20,
                "y": 260
              },
              {
                "x": 170,
                "y": 260
              },
              {
                "x": 170,
                "y": 360
              },
              {
                "x": 168,
                "y": 360
              }
            ]
          },
          {
            "id": "ppi7u4uqn",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "npibx0vy"
            },
            "b": {
              "node": "ntqfood2"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    150,
                    100
                  ],
                  [
                    150,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    170,
                    360
                  ],
                  [
                    170,
                    470
                  ],
                  [
                    400,
                    470
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    110,
                    0
                  ],
                  [
                    110,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 170,
                "y": 341.57
              },
              {
                "x": 170,
                "y": 470
              },
              {
                "x": 406.2,
                "y": 470
              }
            ]
          },
          {
            "id": "ppvyavt6h",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xmes3wpq",
              "service": "heat"
            },
            "b": {
              "node": "npibx0vy"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wfjze69u",
                "p": [
                  [
                    90,
                    100
                  ],
                  [
                    90,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    20,
                    590
                  ],
                  [
                    170,
                    590
                  ],
                  [
                    170,
                    360
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqu4wg54",
                "p": [
                  [
                    150,
                    0
                  ],
                  [
                    150,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 20,
                "y": 595
              },
              {
                "x": 20,
                "y": 590
              },
              {
                "x": 170,
                "y": 590
              },
              {
                "x": 170,
                "y": 360
              },
              {
                "x": 168,
                "y": 360
              }
            ]
          },
          {
            "id": "ppi0cjthc",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n256kq6s"
            },
            "b": {
              "node": "nekm0jo6"
            },
            "label": "Supply",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    60,
                    500
                  ],
                  [
                    60,
                    470
                  ],
                  [
                    400,
                    470
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wqivs3qf",
                "p": [
                  [
                    110,
                    0
                  ],
                  [
                    110,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 60,
                "y": 502.57
              },
              {
                "x": 60,
                "y": 470
              },
              {
                "x": 406.2,
                "y": 470
              }
            ]
          },
          {
            "id": "pp2j8q8ui",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x9dsvn5m",
              "service": "heat"
            },
            "b": {
              "node": "n256kq6s"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wfjze69u",
                "p": [
                  [
                    510,
                    100
                  ],
                  [
                    510,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    20,
                    170
                  ],
                  [
                    50,
                    170
                  ],
                  [
                    50,
                    500
                  ],
                  [
                    60,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 20,
                "y": 175
              },
              {
                "x": 20,
                "y": 170
              },
              {
                "x": 50,
                "y": 170
              },
              {
                "x": 50,
                "y": 500
              },
              {
                "x": 56.9,
                "y": 500
              }
            ]
          }
        ],
        "markers": [
          {
            "id": "pmwftp8no",
            "panelId": "wpxh5nfd1",
            "x": 572,
            "y": 410
          }
        ]
      },
      "suggestions": [
        {
          "id": "smxf2mii20jan",
          "key": "oumz94dw:sockets",
          "kind": "power",
          "x": 450,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 2,
          "label": "Sofa 1: socket",
          "note": "beside the sofa",
          "object": "oumz94dw",
          "need": "sockets",
          "wall": "wtnncsky",
          "status": "accepted",
          "made": {
            "point": "p6h547np"
          }
        },
        {
          "id": "smxf2mii21ioy",
          "key": "osp2um3z:tv-power",
          "kind": "power",
          "x": 150,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1000,
          "count": 3,
          "label": "TV 1: socket",
          "note": "behind the TV",
          "object": "osp2um3z",
          "need": "tv-power",
          "wall": "wqu4wg54",
          "status": "accepted",
          "made": {
            "point": "pjmhir3x"
          }
        },
        {
          "id": "smxf2mii22tzz",
          "key": "osp2um3z:tv-net",
          "kind": "network",
          "x": 165,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1000,
          "count": 1,
          "label": "TV 1: network outlet",
          "note": "TV / media network",
          "object": "osp2um3z",
          "need": "tv-net",
          "wall": "wqu4wg54",
          "status": "accepted",
          "made": {
            "point": "pmdwuzax"
          }
        },
        {
          "id": "smxf2mii23x10",
          "key": "osp2um3z:tv-coax",
          "kind": "coax",
          "x": 135,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1000,
          "count": 1,
          "label": "TV 1: tv outlet",
          "note": "aerial",
          "object": "osp2um3z",
          "need": "tv-coax",
          "wall": "wqu4wg54",
          "status": "accepted",
          "made": {
            "point": "psuhuybs"
          }
        },
        {
          "id": "smxf2mii24cxa",
          "key": "osp2um3z:unit-power",
          "kind": "power",
          "x": 90,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 300,
          "count": 1,
          "label": "TV 1: socket",
          "note": "for the media devices in the unit",
          "object": "osp2um3z",
          "need": "unit-power",
          "wall": "wqu4wg54",
          "status": "accepted",
          "made": {
            "point": "pcbhlszy"
          }
        },
        {
          "id": "smxf2mii258fe",
          "key": "otrrtbtj:rad-flow",
          "kind": "heat",
          "x": 27.5,
          "y": 175,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 1: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "otrrtbtj",
          "need": "rad-flow",
          "wall": "wfjze69u",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x9dsvn5m"
            ]
          }
        },
        {
          "id": "smxf2mii26or7",
          "key": "otrrtbtj:rad-return",
          "kind": "heat",
          "x": 27.5,
          "y": 265,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 1: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "otrrtbtj",
          "need": "rad-return",
          "wall": "wfjze69u",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xgzgr6k5"
            ]
          }
        },
        {
          "id": "smxf2mii275if",
          "key": "o8d5vdcb:lamp-power",
          "kind": "power",
          "x": 27.5,
          "y": 330,
          "nx": 1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Floor 1: socket",
          "note": "beside the lamp",
          "object": "o8d5vdcb",
          "need": "lamp-power",
          "wall": "wfjze69u",
          "status": "accepted",
          "made": {
            "point": "p4xnoxgf"
          }
        },
        {
          "id": "smxf2mii2809r",
          "key": "olfivme0:fridge-power",
          "kind": "power",
          "x": 555,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 400,
          "count": 1,
          "label": "Fridge-freez 1: socket",
          "note": "fridge socket (never switched off)",
          "object": "olfivme0",
          "need": "fridge-power",
          "wall": "wtnncsky",
          "status": "accepted",
          "made": {
            "point": "pw9wxoaj"
          }
        },
        {
          "id": "smxf2mii29qra",
          "key": "o25yk4oo:sink-cold",
          "kind": "cold",
          "x": 618,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 550,
          "count": 1,
          "label": "Kitchen 1: cold water",
          "note": "tap, cold - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "o25yk4oo",
          "need": "sink-cold",
          "wall": "wtnncsky",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x58xkg56"
            ]
          }
        },
        {
          "id": "smxf2mii2a7a5",
          "key": "o25yk4oo:sink-hot",
          "kind": "hot",
          "x": 603,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 550,
          "count": 1,
          "label": "Kitchen 1: hot water",
          "note": "tap, hot - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "o25yk4oo",
          "need": "sink-hot",
          "wall": "wtnncsky",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x58xkg56"
            ]
          }
        },
        {
          "id": "smxf2mii2bh6d",
          "key": "o25yk4oo:sink-waste",
          "kind": "waste",
          "x": 610.5,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 450,
          "count": 1,
          "label": "Kitchen 1: waste",
          "note": "trap - fitting: waste socket (push-fit), Ø50",
          "object": "o25yk4oo",
          "need": "sink-waste",
          "wall": "wtnncsky",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xd2d0rhs"
            ]
          }
        },
        {
          "id": "smxf2mii2cc9z",
          "key": "o25yk4oo:counter-power",
          "kind": "power",
          "x": 604,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 2,
          "label": "Kitchen 1: socket",
          "note": "worktop sockets",
          "object": "o25yk4oo",
          "need": "counter-power",
          "wall": "wtnncsky",
          "status": "accepted",
          "made": {
            "point": "p96rna9q"
          }
        },
        {
          "id": "smxf2mii2dwjs",
          "key": "ob9qh99z:dw-power",
          "kind": "power",
          "x": 758,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: socket",
          "note": "beside the dishwasher",
          "object": "ob9qh99z",
          "need": "dw-power",
          "wall": "wtnncsky",
          "status": "accepted",
          "made": {
            "point": "pc72137x"
          }
        },
        {
          "id": "smxf2mii2euux",
          "key": "ob9qh99z:dw-cold",
          "kind": "cold",
          "x": 758,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: cold water",
          "note": "water inlet - fitting: wall elbow (female) G 3/4\", Ø16",
          "object": "ob9qh99z",
          "need": "dw-cold",
          "wall": "wtnncsky",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xsv0wbd9"
            ]
          }
        },
        {
          "id": "smxf2mii2f79g",
          "key": "ob9qh99z:dw-waste",
          "kind": "waste",
          "x": 758,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: waste",
          "note": "drain hose connection - fitting: waste spigot for the hose connector, Ø40",
          "object": "ob9qh99z",
          "need": "dw-waste",
          "wall": "wtnncsky",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xkrpaxxa"
            ]
          }
        },
        {
          "id": "smxf2mii2gc61",
          "key": "otu3yv8s:hob-power",
          "kind": "power",
          "x": 780,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 600,
          "count": 1,
          "label": "Hob 1: socket",
          "note": "cooker connection (three phase hobs: 5 x 2.5 mm²), behind the hob",
          "object": "otu3yv8s",
          "need": "hob-power",
          "wall": "wtnncsky",
          "status": "accepted",
          "made": {
            "point": "ptldyilw"
          }
        },
        {
          "id": "smxf2mii2hh7d",
          "key": "opnvyei5:table-power",
          "kind": "power",
          "x": 812.5,
          "y": 204.99999999999997,
          "nx": -1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Dining 1: socket",
          "note": "floor or wall point for the table",
          "object": "opnvyei5",
          "need": "table-power",
          "wall": "wsv319lu",
          "status": "accepted",
          "made": {
            "point": "ppnkqiv7"
          }
        },
        {
          "id": "smxf2mii2isfc",
          "key": "oca7k0f7:rad-flow",
          "kind": "heat",
          "x": 812.5,
          "y": 226,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 2: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oca7k0f7",
          "need": "rad-flow",
          "wall": "wsv319lu",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xvddjv48"
            ]
          }
        },
        {
          "id": "smxf2mii2jd99",
          "key": "oca7k0f7:rad-return",
          "kind": "heat",
          "x": 812.5,
          "y": 154,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 2: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oca7k0f7",
          "need": "rad-return",
          "wall": "wsv319lu",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x4vgja10"
            ]
          }
        },
        {
          "id": "smxf2mii2k1iy",
          "key": "oxjcyp41:pendant-point",
          "kind": "light",
          "x": 700,
          "y": 240,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Pendant 1: light",
          "note": "ceiling light point",
          "object": "oxjcyp41",
          "need": "pendant-point",
          "status": "accepted",
          "made": {
            "point": "pra1rl1e"
          }
        },
        {
          "id": "smxf2mii2lmhw",
          "key": "ov3s5a85:sockets",
          "kind": "power",
          "x": 53,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 2,
          "label": "Nightstand 1: socket",
          "note": "bedside sockets",
          "object": "ov3s5a85",
          "need": "sockets",
          "wall": "wqu4wg54",
          "status": "accepted",
          "made": {
            "point": "p5oiwulv"
          }
        },
        {
          "id": "smxf2mii2m60q",
          "key": "ov3s5a85:switch",
          "kind": "switch",
          "x": 53,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Nightstand 1: light switch",
          "note": "light switch within reach of the bed",
          "object": "ov3s5a85",
          "need": "switch",
          "wall": "wqu4wg54",
          "status": "accepted",
          "made": {
            "point": "pucdcnsb"
          }
        },
        {
          "id": "smxf2mii2nz99",
          "key": "ov3s5a85:usb",
          "kind": "network",
          "x": 53,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Nightstand 1: network outlet",
          "note": "optional data point for a bedside hub",
          "object": "ov3s5a85",
          "need": "usb",
          "wall": "wqu4wg54",
          "status": "accepted",
          "made": {
            "point": "pvkie3wi"
          }
        },
        {
          "id": "smxf2mii2oi53",
          "key": "omlyjsxv:sockets",
          "kind": "power",
          "x": 258,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 2,
          "label": "Nightstand 2: socket",
          "note": "bedside sockets",
          "object": "omlyjsxv",
          "need": "sockets",
          "wall": "wqu4wg54",
          "status": "accepted",
          "made": {
            "point": "pcrs6d2s"
          }
        },
        {
          "id": "smxf2mii2pn7n",
          "key": "omlyjsxv:switch",
          "kind": "switch",
          "x": 258,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Nightstand 2: light switch",
          "note": "light switch within reach of the bed",
          "object": "omlyjsxv",
          "need": "switch",
          "wall": "wqu4wg54",
          "status": "accepted",
          "made": {
            "point": "pn8tcnl9"
          }
        },
        {
          "id": "smxf2mii2qmq3",
          "key": "omlyjsxv:usb",
          "kind": "network",
          "x": 258,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Nightstand 2: network outlet",
          "note": "optional data point for a bedside hub",
          "object": "omlyjsxv",
          "need": "usb",
          "wall": "wqu4wg54",
          "status": "accepted",
          "made": {
            "point": "pq53g9fm"
          }
        },
        {
          "id": "smxf2mii2rz8i",
          "key": "oloceqfr:rad-flow",
          "kind": "heat",
          "x": 27.5,
          "y": 505,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 3: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oloceqfr",
          "need": "rad-flow",
          "wall": "wfjze69u",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xjs1lpzg"
            ]
          }
        },
        {
          "id": "smxf2mii2swe4",
          "key": "oloceqfr:rad-return",
          "kind": "heat",
          "x": 27.5,
          "y": 595,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 3: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oloceqfr",
          "need": "rad-return",
          "wall": "wfjze69u",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xmes3wpq"
            ]
          }
        },
        {
          "id": "smxf2mii2tf78",
          "key": "o3chhzr5:bath-cold",
          "kind": "cold",
          "x": 752.5,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Bath 1: cold water",
          "note": "bath tap, cold - fitting: wall elbow for the mixer eccentrics (female) G 3/4\", Ø20",
          "object": "o3chhzr5",
          "need": "bath-cold",
          "wall": "wqu4wg54",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xq4sw4a8"
            ]
          }
        },
        {
          "id": "smxf2mii2umj7",
          "key": "o3chhzr5:bath-hot",
          "kind": "hot",
          "x": 737.5,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Bath 1: hot water",
          "note": "bath tap, hot - fitting: wall elbow for the mixer eccentrics (female) G 3/4\", Ø20",
          "object": "o3chhzr5",
          "need": "bath-hot",
          "wall": "wqu4wg54",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xq4sw4a8"
            ]
          }
        },
        {
          "id": "smxf2mii2voer",
          "key": "o3chhzr5:bath-waste",
          "kind": "waste",
          "x": 745,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 120,
          "count": 1,
          "label": "Bath 1: waste",
          "note": "waste and overflow - fitting: waste socket (push-fit), Ø50",
          "object": "o3chhzr5",
          "need": "bath-waste",
          "wall": "wqu4wg54",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xid3zamn"
            ]
          }
        },
        {
          "id": "smxf2mii2wz5b",
          "key": "o21yn0vm:wm-power",
          "kind": "power",
          "x": 812.5,
          "y": 528,
          "nx": -1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Washing 1: socket",
          "note": "beside the washing machine",
          "object": "o21yn0vm",
          "need": "wm-power",
          "wall": "wsv319lu",
          "status": "accepted",
          "made": {
            "point": "pusr0oim"
          }
        },
        {
          "id": "smxf2mii2xsfv",
          "key": "o21yn0vm:wm-cold",
          "kind": "cold",
          "x": 812.5,
          "y": 528,
          "nx": -1,
          "ny": 0,
          "heightMm": 600,
          "count": 1,
          "label": "Washing 1: cold water",
          "note": "water inlet tap - fitting: wall elbow (female) G 3/4\", Ø16",
          "object": "o21yn0vm",
          "need": "wm-cold",
          "wall": "wsv319lu",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xj193tct"
            ]
          }
        },
        {
          "id": "smxf2mii2y3st",
          "key": "o21yn0vm:wm-waste",
          "kind": "waste",
          "x": 812.5,
          "y": 528,
          "nx": -1,
          "ny": 0,
          "heightMm": 600,
          "count": 1,
          "label": "Washing 1: waste",
          "note": "standpipe / drain - fitting: waste spigot for the hose connector, Ø50",
          "object": "o21yn0vm",
          "need": "wm-waste",
          "wall": "wsv319lu",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xlvylklr"
            ]
          }
        },
        {
          "id": "smxf2mii2zvrp",
          "key": "onxk83ud:wb-cold",
          "kind": "cold",
          "x": 642.5,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 550,
          "count": 1,
          "label": "Wash 1: cold water",
          "note": "basin tap, cold - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "onxk83ud",
          "need": "wb-cold",
          "wall": "wkvskn7h",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xxvu823g"
            ]
          }
        },
        {
          "id": "smxf2mii210zh2",
          "key": "onxk83ud:wb-hot",
          "kind": "hot",
          "x": 657.5,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 550,
          "count": 1,
          "label": "Wash 1: hot water",
          "note": "basin tap, hot - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "onxk83ud",
          "need": "wb-hot",
          "wall": "wkvskn7h",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xxvu823g"
            ]
          }
        },
        {
          "id": "smxf2mii211cm6",
          "key": "onxk83ud:wb-waste",
          "kind": "waste",
          "x": 650,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 500,
          "count": 1,
          "label": "Wash 1: waste",
          "note": "trap - fitting: waste socket (push-fit), Ø40",
          "object": "onxk83ud",
          "need": "wb-waste",
          "wall": "wkvskn7h",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xo7c9qsl"
            ]
          }
        },
        {
          "id": "smxf2mii212lxs",
          "key": "onxk83ud:wb-power",
          "kind": "power",
          "x": 595,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Wash 1: socket",
          "note": "shaver / hair dryer socket (not within 0.6 m of the basin)",
          "object": "onxk83ud",
          "need": "wb-power",
          "wall": "wkvskn7h",
          "status": "accepted",
          "made": {
            "point": "p95ifrba"
          }
        },
        {
          "id": "smxf2mii213164",
          "key": "onxk83ud:wb-light",
          "kind": "light",
          "x": 650,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1900,
          "count": 1,
          "label": "Wash 1: light",
          "note": "mirror light",
          "object": "onxk83ud",
          "need": "wb-light",
          "wall": "wkvskn7h",
          "status": "accepted",
          "made": {
            "point": "plev9lgm"
          }
        },
        {
          "id": "smxf2mii214xe3",
          "key": "odumtf9r:wc-cold",
          "kind": "cold",
          "x": 719,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 250,
          "count": 1,
          "label": "WC 1: cold water",
          "note": "angle valve for the cistern - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "odumtf9r",
          "need": "wc-cold",
          "wall": "wkvskn7h",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xoe46fqa"
            ]
          }
        },
        {
          "id": "smxf2mii215ah7",
          "key": "odumtf9r:wc-waste",
          "kind": "waste",
          "x": 719,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 180,
          "count": 1,
          "label": "WC 1: waste",
          "note": "110 mm outlet to the wall or floor - fitting: waste socket (push-fit), for the wc outlet, Ø110",
          "object": "odumtf9r",
          "need": "wc-waste",
          "wall": "wkvskn7h",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xcmrbdpr"
            ]
          }
        },
        {
          "id": "smxf2mii2166dw",
          "key": "ovnnmjds:tow-flow",
          "kind": "heat",
          "x": 812.5,
          "y": 585,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Towel 1: heating water",
          "note": "towel radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "ovnnmjds",
          "need": "tow-flow",
          "wall": "wsv319lu",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xrn8oeig"
            ]
          }
        },
        {
          "id": "smxf2mii217t4j",
          "key": "ovnnmjds:tow-return",
          "kind": "heat",
          "x": 812.5,
          "y": 545,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Towel 1: heating water",
          "note": "towel radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "ovnnmjds",
          "need": "tow-return",
          "wall": "wsv319lu",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xb8ycjg2"
            ]
          }
        },
        {
          "id": "smxf2mii218g9r",
          "key": "of8oi8m1:rad-flow",
          "kind": "heat",
          "x": 405,
          "y": 473,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 4: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "of8oi8m1",
          "need": "rad-flow",
          "wall": "wqivs3qf",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x8iv73bf"
            ]
          }
        },
        {
          "id": "smxf2mii219jzy",
          "key": "of8oi8m1:rad-return",
          "kind": "heat",
          "x": 405,
          "y": 514,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 4: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "of8oi8m1",
          "need": "rad-return",
          "wall": "wqivs3qf",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xpmmlrxr"
            ]
          }
        },
        {
          "id": "smxf2mii21aw5g",
          "key": "o14mdb8c:dh-power",
          "kind": "power",
          "x": 562.5,
          "y": 475,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "District 1: socket",
          "note": "controller and meter supply",
          "object": "o14mdb8c",
          "need": "dh-power",
          "status": "accepted",
          "made": {
            "point": "pfc52v4p"
          }
        },
        {
          "id": "smxf2mii21bmx0",
          "key": "o14mdb8c:dh-flow",
          "kind": "heat",
          "x": 405,
          "y": 465,
          "nx": 1,
          "ny": 0,
          "heightMm": 0,
          "count": 1,
          "label": "District 1: heating water",
          "note": "heating flow - fitting: male nipple G 1\", Ø25",
          "object": "o14mdb8c",
          "need": "dh-flow",
          "wall": "wqivs3qf",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x9ttih3m"
            ]
          }
        },
        {
          "id": "smxf2mii21cya5",
          "key": "o14mdb8c:dh-return",
          "kind": "heat",
          "x": 405,
          "y": 480,
          "nx": 1,
          "ny": 0,
          "heightMm": 0,
          "count": 1,
          "label": "District 1: heating water",
          "note": "heating return - fitting: male nipple G 1\", Ø25",
          "object": "o14mdb8c",
          "need": "dh-return",
          "wall": "wqivs3qf",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xdf9ub0y"
            ]
          }
        },
        {
          "id": "smxf2mii21dvw6",
          "key": "of6u9daz:wh-cold",
          "kind": "cold",
          "x": 585,
          "y": 460.5,
          "nx": 1,
          "ny": 0,
          "heightMm": 120,
          "count": 1,
          "label": "Water 1: cold water",
          "note": "cold in, with safety group - fitting: male nipple G 3/4\", Ø20",
          "object": "of6u9daz",
          "need": "wh-cold",
          "wall": "wmocy1cc",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xnr8knvh"
            ]
          }
        },
        {
          "id": "smxf2mii21ehgt",
          "key": "of6u9daz:wh-hot",
          "kind": "hot",
          "x": 585,
          "y": 475.5,
          "nx": 1,
          "ny": 0,
          "heightMm": 120,
          "count": 1,
          "label": "Water 1: hot water",
          "note": "hot out - fitting: male nipple G 3/4\", Ø20",
          "object": "of6u9daz",
          "need": "wh-hot",
          "wall": "wmocy1cc",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xnr8knvh"
            ]
          }
        },
        {
          "id": "smxf2mii21fp8n",
          "key": "of6u9daz:wh-power",
          "kind": "power",
          "x": 585,
          "y": 468,
          "nx": 1,
          "ny": 0,
          "heightMm": 400,
          "count": 1,
          "label": "Water 1: socket",
          "note": "heater supply",
          "object": "of6u9daz",
          "need": "wh-power",
          "wall": "wmocy1cc",
          "status": "accepted",
          "made": {
            "point": "p5270g9f"
          }
        },
        {
          "id": "smxf2mii21gf20",
          "key": "room:r20,20|20,360|400,360|500,20|500,360:light:0",
          "kind": "light",
          "x": 140,
          "y": 190,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Living room: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "pstvhb2u"
          }
        },
        {
          "id": "smxf2mii21h2o6",
          "key": "room:r20,20|20,360|400,360|500,20|500,360:light:1",
          "kind": "light",
          "x": 380,
          "y": 190,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Living room: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "p8tjt45e"
          }
        },
        {
          "id": "smxf2mii21i5f7",
          "key": "room:r20,20|20,360|400,360|500,20|500,360:switch:opcksocv",
          "kind": "switch",
          "x": 395,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Living room: light switch",
          "note": "at the door, on the latch side",
          "wall": "wqu4wg54",
          "status": "accepted",
          "made": {
            "point": "p21t6y0s"
          }
        },
        {
          "id": "smxf2mii21jkqn",
          "key": "room:r20,20|20,360|400,360|500,20|500,360:socket:0",
          "kind": "power",
          "x": 225,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 2,
          "label": "Living room: sockets",
          "note": "general purpose",
          "wall": "wtnncsky",
          "status": "accepted",
          "made": {
            "point": "po76yh48"
          }
        },
        {
          "id": "smxf2mii21kevw",
          "key": "room:r500,20|500,360|580,360|820,20|820,360:switch:omaqusmt",
          "kind": "switch",
          "x": 595,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Kitchen: light switch",
          "note": "at the door, on the latch side",
          "wall": "wqu4wg54",
          "status": "accepted",
          "made": {
            "point": "pvvu63hy"
          }
        },
        {
          "id": "smxf2mii21lvt3",
          "key": "room:r500,20|500,360|580,360|820,20|820,360:socket:2",
          "kind": "power",
          "x": 812.5,
          "y": 360,
          "nx": -1,
          "ny": 0,
          "heightMm": 1100,
          "count": 2,
          "label": "Kitchen: sockets",
          "note": "general purpose",
          "wall": "wsv319lu",
          "status": "accepted",
          "made": {
            "point": "pzhx8txn"
          }
        },
        {
          "id": "smxf2mii21m0zl",
          "key": "room:r20,360|20,680|400,360|400,680:light:0",
          "kind": "light",
          "x": 115,
          "y": 520,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Bedroom: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "pkklyh6m"
          }
        },
        {
          "id": "smxf2mii21n0c2",
          "key": "room:r20,360|20,680|400,360|400,680:light:1",
          "kind": "light",
          "x": 305,
          "y": 520,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Bedroom: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "pp6v3ieu"
          }
        },
        {
          "id": "smxf2mii21oc52",
          "key": "room:r20,360|20,680|400,360|400,680:switch:ok76wqnj",
          "kind": "switch",
          "x": 395,
          "y": 625,
          "nx": -1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Bedroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "wqivs3qf",
          "status": "accepted",
          "made": {
            "point": "pqlo5xbo"
          }
        },
        {
          "id": "smxf2mii21p917",
          "key": "room:r20,360|20,680|400,360|400,680:switch:opcksocv",
          "kind": "switch",
          "x": 395,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Bedroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "wqu4wg54",
          "status": "accepted",
          "made": {
            "point": "p15cd8i6"
          }
        },
        {
          "id": "smxf2mii21quw3",
          "key": "room:r20,360|20,680|400,360|400,680:socket:0",
          "kind": "power",
          "x": 225,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 300,
          "count": 2,
          "label": "Bedroom: sockets",
          "note": "general purpose",
          "wall": "wkvskn7h",
          "status": "accepted",
          "made": {
            "point": "pr5i54yf"
          }
        },
        {
          "id": "smxf2mii21rvb1",
          "key": "room:r20,360|20,680|400,360|400,680:socket:1",
          "kind": "power",
          "x": 27.5,
          "y": 535,
          "nx": 1,
          "ny": 0,
          "heightMm": 300,
          "count": 2,
          "label": "Bedroom: sockets",
          "note": "general purpose",
          "wall": "wfjze69u",
          "status": "accepted",
          "made": {
            "point": "p871cyk1"
          }
        },
        {
          "id": "smxf2mii21smul",
          "key": "room:r400,360|400,680|500,360|580,360|580,680:light:0",
          "kind": "light",
          "x": 490,
          "y": 520.013,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Hall: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "pz027yub"
          }
        },
        {
          "id": "smxf2mii21tndl",
          "key": "room:r400,360|400,680|500,360|580,360|580,680:switch:o3q9y48m",
          "kind": "switch",
          "x": 550,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "wkvskn7h",
          "status": "accepted",
          "made": {
            "point": "pl6ko3ve"
          }
        },
        {
          "id": "smxf2mii21uv2u",
          "key": "room:r400,360|400,680|500,360|580,360|580,680:switch:ok76wqnj",
          "kind": "switch",
          "x": 405,
          "y": 625,
          "nx": 1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "wqivs3qf",
          "status": "accepted",
          "made": {
            "point": "pdxl91k0"
          }
        },
        {
          "id": "smxf2mii21v5mk",
          "key": "room:r400,360|400,680|500,360|580,360|580,680:switch:o6n1v30d",
          "kind": "switch",
          "x": 575,
          "y": 520,
          "nx": -1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "wmocy1cc",
          "status": "accepted",
          "made": {
            "point": "p5ehay4t"
          }
        },
        {
          "id": "smxf2mii21wff5",
          "key": "room:r580,360|580,680|820,360|820,680:switch:o6n1v30d",
          "kind": "switch",
          "x": 585,
          "y": 520,
          "nx": 1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Bathroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "wmocy1cc",
          "status": "accepted",
          "made": {
            "point": "pvauiykk"
          }
        },
        {
          "id": "smxf2mii21xgvv",
          "key": "room:r580,360|580,680|820,360|820,680:switch:omaqusmt",
          "kind": "switch",
          "x": 595,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Bathroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "wqu4wg54",
          "status": "accepted",
          "made": {
            "point": "pqd83i6x"
          }
        }
      ]
    }
  ],
  "plumbingPanels": [
    {
      "id": "wpxh5nfd1",
      "name": "Water panel",
      "code": "WP1",
      "floor": "3rd floor",
      "room": "Hall",
      "devices": [
        {
          "id": "d4y3hlz9",
          "kind": "pipe-end",
          "x": 1650,
          "y": 191,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Cold water: 3rd floor to branch (2 more)",
          "link": {
            "pipe": "ppir0cqen"
          },
          "rot": 180
        },
        {
          "id": "dj1eg81d",
          "kind": "pipe-end",
          "x": 1650,
          "y": 730,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Hot water: 3rd floor to branch (2 more)",
          "link": {
            "pipe": "pp51djufs"
          },
          "rot": 180
        },
        {
          "id": "dml3nvy6",
          "kind": "pipe-end",
          "x": 1650,
          "y": 780,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Hot water: 3rd floor to branch (2 more)",
          "link": {
            "pipe": "pptcu5elx"
          },
          "rot": 180
        },
        {
          "id": "dcqa8j6o",
          "kind": "pipe-end",
          "x": 1650,
          "y": 820,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to branch (2 more)",
          "link": {
            "pipe": "pp02qo62z"
          },
          "rot": 180
        },
        {
          "id": "dvb6mk93",
          "kind": "pipe-end",
          "x": 1650,
          "y": 980,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to branch (2 more)",
          "link": {
            "pipe": "ppwq23fna"
          },
          "rot": 180
        },
        {
          "id": "d04yhy5a",
          "kind": "pipe-end",
          "x": 1650,
          "y": 870,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to branch (2 more)",
          "link": {
            "pipe": "pp8cnxbhu"
          },
          "rot": 180
        },
        {
          "id": "dc07qqoj",
          "kind": "pipe-end",
          "x": 1650,
          "y": 1030,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to branch (2 more)",
          "link": {
            "pipe": "ppo87vkg1"
          },
          "rot": 180
        },
        {
          "id": "duqai03j",
          "kind": "inlet",
          "x": 20,
          "y": 195,
          "params": {
            "source": "Mains",
            "bar": 3,
            "dn": 32
          },
          "on": true,
          "label": "Mains"
        },
        {
          "id": "dmj19jga",
          "kind": "ball",
          "x": 200,
          "y": 179,
          "params": {
            "thread": "G 3/4\""
          },
          "on": true,
          "label": "Main valve"
        },
        {
          "id": "dw6m0eox",
          "kind": "nipple",
          "x": 266,
          "y": 214,
          "params": {
            "thread": "G 3/4\"",
            "length": 50
          },
          "on": true,
          "label": ""
        },
        {
          "id": "db3m5gzh",
          "kind": "evalve",
          "x": 287,
          "y": 185,
          "params": {
            "thread": "G 3/4\"",
            "type": "Motorised ball valve",
            "normal": "closed",
            "volts": 24,
            "watts": 10,
            "powerPanel": ""
          },
          "on": true,
          "label": "Leak shut-off"
        },
        {
          "id": "drawmh8t",
          "kind": "meter-cold",
          "x": 386,
          "y": 160,
          "params": {
            "class": "R160",
            "nominal": 1.5
          },
          "on": true,
          "label": "Cold meter"
        },
        {
          "id": "d7xooz2z",
          "kind": "backflow",
          "x": 496,
          "y": 195,
          "params": {
            "thread": "G 3/4\""
          },
          "on": true,
          "label": ""
        },
        {
          "id": "d7d9vat7",
          "kind": "nipple",
          "x": 615,
          "y": 214,
          "params": {
            "thread": "G 3/4\"",
            "length": 50
          },
          "on": true,
          "label": ""
        },
        {
          "id": "d1tsewzm",
          "kind": "filter-sediment",
          "x": 636,
          "y": 184,
          "params": {
            "micron": 20,
            "housing": "10\"",
            "thread": "G 3/4\""
          },
          "on": true,
          "label": ""
        },
        {
          "id": "dqw6dhx8",
          "kind": "nipple",
          "x": 746,
          "y": 214,
          "params": {
            "thread": "G 3/4\"",
            "length": 50
          },
          "on": true,
          "label": ""
        },
        {
          "id": "d8ps7wd4",
          "kind": "prv",
          "x": 767,
          "y": 192,
          "params": {
            "bar": 3
          },
          "on": true,
          "label": ""
        },
        {
          "id": "d3d5y9ny",
          "kind": "nipple",
          "x": 846,
          "y": 215,
          "params": {
            "thread": "G 3/4\"",
            "length": 50
          },
          "on": true,
          "label": ""
        },
        {
          "id": "dij9xif9",
          "kind": "manifold",
          "x": 867,
          "y": 171,
          "params": {
            "outlets": 2,
            "thread": "G 3/4\"",
            "inThread": "G 3/4\"",
            "flow": false
          },
          "on": true,
          "label": "Cold manifold"
        },
        {
          "id": "dkhmutoc",
          "kind": "meter-hot",
          "x": 400,
          "y": 700,
          "params": {
            "class": "R160",
            "nominal": 1.5
          },
          "on": true,
          "label": "Hot meter"
        },
        {
          "id": "dncx00vb",
          "kind": "manifold",
          "x": 510,
          "y": 710,
          "params": {
            "outlets": 2,
            "thread": "G 3/4\"",
            "inThread": "G 3/4\"",
            "flow": false
          },
          "on": true,
          "label": "Hot manifold"
        },
        {
          "id": "d3wdwhfi",
          "kind": "manifold",
          "x": 700,
          "y": 800,
          "params": {
            "outlets": 2,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "flow": false
          },
          "on": true,
          "label": "Heating flow"
        },
        {
          "id": "d0bo54g4",
          "kind": "manifold",
          "x": 700,
          "y": 960,
          "params": {
            "outlets": 2,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "flow": false
          },
          "on": true,
          "label": "Heating return"
        },
        {
          "id": "dezdn4eo",
          "kind": "heatsrc",
          "x": 40,
          "y": 1000,
          "params": {
            "source": "Heat pump",
            "kw": 6
          },
          "on": true,
          "label": "Heat pump"
        },
        {
          "id": "dhogcv53",
          "kind": "adapter",
          "x": 149,
          "y": 209,
          "params": {
            "mat": "Copper",
            "dn": 35,
            "thread": "G 3/4\"",
            "gender": "male"
          },
          "on": true,
          "label": ""
        },
        {
          "id": "dika0k8r",
          "kind": "adapter",
          "x": 977,
          "y": 190,
          "params": {
            "mat": "PEX / multilayer",
            "dn": 25,
            "thread": "G 3/4\"",
            "gender": "female"
          },
          "on": true,
          "label": "",
          "rot": 180
        },
        {
          "id": "djijsb6i",
          "kind": "adapter",
          "x": 620,
          "y": 729,
          "params": {
            "mat": "Copper",
            "dn": 22,
            "thread": "G 3/4\"",
            "gender": "female"
          },
          "on": true,
          "label": "",
          "rot": 180
        },
        {
          "id": "dabl07u2",
          "kind": "adapter",
          "x": 620,
          "y": 779,
          "params": {
            "mat": "Copper",
            "dn": 22,
            "thread": "G 3/4\"",
            "gender": "female"
          },
          "on": true,
          "label": "",
          "rot": 180
        },
        {
          "id": "dimt6rqh",
          "kind": "adapter",
          "x": 190,
          "y": 1016,
          "params": {
            "mat": "PEX / multilayer",
            "dn": 20,
            "thread": "G 1\"",
            "gender": "female"
          },
          "on": true,
          "label": "",
          "rot": 180
        },
        {
          "id": "d3xb1dhj",
          "kind": "adapter",
          "x": 647,
          "y": 840,
          "params": {
            "mat": "PEX / multilayer",
            "dn": 20,
            "thread": "G 1\"",
            "gender": "male"
          },
          "on": true,
          "label": ""
        },
        {
          "id": "drnipmld",
          "kind": "adapter",
          "x": 190,
          "y": 1064,
          "params": {
            "mat": "PEX / multilayer",
            "dn": 20,
            "thread": "G 1\"",
            "gender": "female"
          },
          "on": true,
          "label": "",
          "rot": 180
        },
        {
          "id": "dvfr1nm2",
          "kind": "adapter",
          "x": 647,
          "y": 1000,
          "params": {
            "mat": "PEX / multilayer",
            "dn": 20,
            "thread": "G 1\"",
            "gender": "male"
          },
          "on": true,
          "label": ""
        },
        {
          "id": "d75clo10",
          "kind": "adapter",
          "x": 810,
          "y": 819,
          "params": {
            "mat": "PEX / multilayer",
            "dn": 20,
            "thread": "G 3/4\"",
            "gender": "female"
          },
          "on": true,
          "label": "",
          "rot": 180
        },
        {
          "id": "daqelli4",
          "kind": "adapter",
          "x": 810,
          "y": 869,
          "params": {
            "mat": "PEX / multilayer",
            "dn": 20,
            "thread": "G 3/4\"",
            "gender": "female"
          },
          "on": true,
          "label": "",
          "rot": 180
        },
        {
          "id": "d6fry8hc",
          "kind": "adapter",
          "x": 810,
          "y": 979,
          "params": {
            "mat": "PEX / multilayer",
            "dn": 20,
            "thread": "G 3/4\"",
            "gender": "female"
          },
          "on": true,
          "label": "",
          "rot": 180
        },
        {
          "id": "dk2toecu",
          "kind": "adapter",
          "x": 810,
          "y": 1029,
          "params": {
            "mat": "PEX / multilayer",
            "dn": 20,
            "thread": "G 3/4\"",
            "gender": "female"
          },
          "on": true,
          "label": "",
          "rot": 180
        }
      ],
      "pipes": [
        {
          "id": "wq96rv9cy",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dw6m0eox",
            "port": "a"
          },
          "to": {
            "device": "dmj19jga",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq76auans",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dw6m0eox",
            "port": "b"
          },
          "to": {
            "device": "db3m5gzh",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wqg7qsu27",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "drawmh8t",
            "port": "a"
          },
          "to": {
            "device": "db3m5gzh",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqiqowng4",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d7xooz2z",
            "port": "a"
          },
          "to": {
            "device": "drawmh8t",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqhfy6fb0",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d7d9vat7",
            "port": "a"
          },
          "to": {
            "device": "d7xooz2z",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq1njhhib",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d7d9vat7",
            "port": "b"
          },
          "to": {
            "device": "d1tsewzm",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wqrmd4xux",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dqw6dhx8",
            "port": "a"
          },
          "to": {
            "device": "d1tsewzm",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqlnp73l2",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dqw6dhx8",
            "port": "b"
          },
          "to": {
            "device": "d8ps7wd4",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wq1wm50i4",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3d5y9ny",
            "port": "a"
          },
          "to": {
            "device": "d8ps7wd4",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqr2sqcy8",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3d5y9ny",
            "port": "b"
          },
          "to": {
            "device": "dij9xif9",
            "port": "in"
          },
          "rigid": true
        },
        {
          "id": "wqk0ojd9v",
          "service": "cold",
          "material": "copper",
          "dn": 35,
          "from": {
            "device": "duqai03j",
            "port": "out"
          },
          "to": {
            "device": "dhogcv53",
            "port": "a"
          }
        },
        {
          "id": "wq4ni65tb",
          "service": "cold",
          "material": "pex-al",
          "dn": 25,
          "from": {
            "device": "dika0k8r",
            "port": "a"
          },
          "to": {
            "device": "d4y3hlz9",
            "port": "p"
          }
        },
        {
          "id": "wq6rckbup",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dncx00vb",
            "port": "in"
          },
          "to": {
            "device": "dkhmutoc",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq786q1fz",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "djijsb6i",
            "port": "a"
          },
          "to": {
            "device": "dj1eg81d",
            "port": "p"
          }
        },
        {
          "id": "wqx4vlbya",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "dabl07u2",
            "port": "a"
          },
          "to": {
            "device": "dml3nvy6",
            "port": "p"
          }
        },
        {
          "id": "wqy3bdp0x",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dimt6rqh",
            "port": "a"
          },
          "to": {
            "device": "d3xb1dhj",
            "port": "a"
          }
        },
        {
          "id": "wq4imzr3s",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "drnipmld",
            "port": "a"
          },
          "to": {
            "device": "dvfr1nm2",
            "port": "a"
          }
        },
        {
          "id": "wq7mjgwau",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d75clo10",
            "port": "a"
          },
          "to": {
            "device": "dcqa8j6o",
            "port": "p"
          }
        },
        {
          "id": "wqsut711j",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "daqelli4",
            "port": "a"
          },
          "to": {
            "device": "d04yhy5a",
            "port": "p"
          }
        },
        {
          "id": "wq96xk9sx",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d6fry8hc",
            "port": "a"
          },
          "to": {
            "device": "dvb6mk93",
            "port": "p"
          }
        },
        {
          "id": "wqj8w5een",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dk2toecu",
            "port": "a"
          },
          "to": {
            "device": "dc07qqoj",
            "port": "p"
          }
        },
        {
          "id": "wqdbtkhd0",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dmj19jga",
            "port": "a"
          },
          "to": {
            "device": "dhogcv53",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq6i7djbs",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dij9xif9",
            "port": "o1"
          },
          "to": {
            "device": "dika0k8r",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqmsyprux",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dncx00vb",
            "port": "o1"
          },
          "to": {
            "device": "djijsb6i",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqxlzwfyx",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dncx00vb",
            "port": "o2"
          },
          "to": {
            "device": "dabl07u2",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq9hy9arf",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dezdn4eo",
            "port": "flow"
          },
          "to": {
            "device": "dimt6rqh",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq4satlkt",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3wdwhfi",
            "port": "in"
          },
          "to": {
            "device": "d3xb1dhj",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqd4upxhm",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dezdn4eo",
            "port": "return"
          },
          "to": {
            "device": "drnipmld",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqgyl1x0b",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d0bo54g4",
            "port": "in"
          },
          "to": {
            "device": "dvfr1nm2",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqmsw3kbc",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3wdwhfi",
            "port": "o1"
          },
          "to": {
            "device": "d75clo10",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqkecc19j",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3wdwhfi",
            "port": "o2"
          },
          "to": {
            "device": "daqelli4",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqlm1a2m6",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d0bo54g4",
            "port": "o1"
          },
          "to": {
            "device": "d6fry8hc",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq0fz66ef",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d0bo54g4",
            "port": "o2"
          },
          "to": {
            "device": "dk2toecu",
            "port": "b"
          },
          "rigid": true
        }
      ],
      "notes": "",
      "size": {
        "w": 1900,
        "h": 1400,
        "d": 500
      }
    }
  ],
  "stage": 12,
  "_report": {
    "circuits": 17,
    "pipes": 29,
    "failed": [],
    "warnings": []
  }
}
