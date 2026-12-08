{
  "format": "homecraft",
  "version": 2,
  "name": "Apartment",
  "author": "HomeCraft examples",
  "revision": "A",
  "created": "2026-12-08T20:27:10.059Z",
  "modified": "2026-12-08T20:27:10.829Z",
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
      "id": "pdmn4s35",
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
          "id": "i6l0saqd",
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
            "circuit": "cyk0mlhi"
          }
        },
        {
          "id": "i0wzy6ke",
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
            "circuit": "cc4hllj3"
          }
        },
        {
          "id": "iou540w4",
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
            "circuit": "c6jlsu8c"
          }
        },
        {
          "id": "i9jsfb1o",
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
            "circuit": "cwbfl998"
          }
        },
        {
          "id": "iyivwc2t",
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
            "circuit": "c2zyg342"
          }
        },
        {
          "id": "iokqrg9z",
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
            "circuit": "chw9bz7e"
          }
        },
        {
          "id": "i2f2r7wx",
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
            "circuit": "cwcz56c0"
          }
        },
        {
          "id": "ixlqimj8",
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
            "circuit": "cthqhftg"
          }
        },
        {
          "id": "iazphayg",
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
            "circuit": "cx05ic3r"
          }
        },
        {
          "id": "io5bs6fh",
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
            "circuit": "cep4hz2i"
          }
        },
        {
          "id": "i9v8g8ja",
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
            "circuit": "cg909owi"
          }
        },
        {
          "id": "i2ymdxwr",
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
            "circuit": "cwlymdu4"
          }
        },
        {
          "id": "izmntd1w",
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
          "note": "3x1.5 mm², 2 outlets, about 14.0 m, 3rd floor",
          "link": {
            "circuit": "cxdkfflh"
          }
        },
        {
          "id": "iauhjb21",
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
            "circuit": "cdvnhtq8"
          }
        },
        {
          "id": "iyn2s8bc",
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
          "note": "3x1.5 mm², 2 outlets, about 8.5 m, 3rd floor",
          "link": {
            "circuit": "ci2ki57g"
          }
        },
        {
          "id": "ibhvp455",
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
            "circuit": "plumb:dr7v48uo"
          }
        },
        {
          "id": "ink62256",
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
          "id": "itig3hzj",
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
          "id": "i91zqein",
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
          "id": "iyr5nxg0",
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
          "id": "id8w9mzv",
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
          "id": "iymgq5kr",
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
          "id": "i2rw7ln9",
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
          "id": "i4ruza29",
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
          "id": "ioan3wwz",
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
          "id": "iwcobeky",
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
          "id": "ix82gkzc",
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
          "id": "iomkcu0o",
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
          "id": "iipy6dz8",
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
          "id": "ijdqiw7r",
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
          "id": "i1tjomle",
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
          "id": "iwmuoqzb",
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
          "id": "irpolamv",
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
          "id": "i4v9vnu7",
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
          "id": "it4i7ymr",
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
          "id": "im4xijl8",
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
          "id": "i628fvv7",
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
          "id": "iy5cljo9",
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
          "id": "wzg0quuq",
          "from": {
            "item": "ink62256",
            "terminal": "L1"
          },
          "to": {
            "item": "itig3hzj",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wigrb1ew",
          "from": {
            "item": "ink62256",
            "terminal": "L2"
          },
          "to": {
            "item": "itig3hzj",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w63j7645",
          "from": {
            "item": "ink62256",
            "terminal": "L3"
          },
          "to": {
            "item": "itig3hzj",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wwljd1b4",
          "from": {
            "item": "ink62256",
            "terminal": "N"
          },
          "to": {
            "item": "itig3hzj",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w29h7kgn",
          "from": {
            "item": "ink62256",
            "terminal": "PE"
          },
          "to": {
            "item": "iyr5nxg0",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w2ysh56k",
          "from": {
            "item": "itig3hzj",
            "terminal": "B0"
          },
          "to": {
            "item": "id8w9mzv",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w8ag9yr5",
          "from": {
            "item": "itig3hzj",
            "terminal": "B1"
          },
          "to": {
            "item": "id8w9mzv",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wf6egc3d",
          "from": {
            "item": "itig3hzj",
            "terminal": "B2"
          },
          "to": {
            "item": "id8w9mzv",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wzwbgkyp",
          "from": {
            "item": "itig3hzj",
            "terminal": "B3"
          },
          "to": {
            "item": "id8w9mzv",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wru2rbsl",
          "from": {
            "item": "id8w9mzv",
            "terminal": "B3"
          },
          "to": {
            "item": "i91zqein",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w14gmx84",
          "from": {
            "item": "id8w9mzv",
            "terminal": "B0"
          },
          "to": {
            "item": "iymgq5kr",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "ww0revv7",
          "from": {
            "item": "iymgq5kr",
            "terminal": "B0"
          },
          "to": {
            "item": "i6l0saqd",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w2p9xj8e",
          "from": {
            "item": "i91zqein",
            "terminal": "B1"
          },
          "to": {
            "item": "i6l0saqd",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wb7p8q5t",
          "from": {
            "item": "iyr5nxg0",
            "terminal": "B1"
          },
          "to": {
            "item": "i6l0saqd",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wzvye4vw",
          "from": {
            "item": "id8w9mzv",
            "terminal": "B1"
          },
          "to": {
            "item": "i2rw7ln9",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "widde0yg",
          "from": {
            "item": "i2rw7ln9",
            "terminal": "B0"
          },
          "to": {
            "item": "i0wzy6ke",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w95x8wmt",
          "from": {
            "item": "i91zqein",
            "terminal": "B2"
          },
          "to": {
            "item": "i0wzy6ke",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wc6lrtc4",
          "from": {
            "item": "iyr5nxg0",
            "terminal": "B2"
          },
          "to": {
            "item": "i0wzy6ke",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wfqzvb9o",
          "from": {
            "item": "id8w9mzv",
            "terminal": "B2"
          },
          "to": {
            "item": "i4ruza29",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wsasycdo",
          "from": {
            "item": "i4ruza29",
            "terminal": "B0"
          },
          "to": {
            "item": "iou540w4",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w1ptwxyn",
          "from": {
            "item": "i91zqein",
            "terminal": "B3"
          },
          "to": {
            "item": "iou540w4",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w3fjs1g6",
          "from": {
            "item": "iyr5nxg0",
            "terminal": "B3"
          },
          "to": {
            "item": "iou540w4",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wkvnrq13",
          "from": {
            "item": "id8w9mzv",
            "terminal": "B0"
          },
          "to": {
            "item": "ioan3wwz",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wa3igtyf",
          "from": {
            "item": "ioan3wwz",
            "terminal": "B0"
          },
          "to": {
            "item": "i9jsfb1o",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wmhvn0i8",
          "from": {
            "item": "i91zqein",
            "terminal": "B4"
          },
          "to": {
            "item": "i9jsfb1o",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "woxwbrh7",
          "from": {
            "item": "iyr5nxg0",
            "terminal": "B4"
          },
          "to": {
            "item": "i9jsfb1o",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w05v59hf",
          "from": {
            "item": "id8w9mzv",
            "terminal": "B1"
          },
          "to": {
            "item": "iwcobeky",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wevg87yb",
          "from": {
            "item": "iwcobeky",
            "terminal": "B0"
          },
          "to": {
            "item": "iyivwc2t",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "ww2ykdk7",
          "from": {
            "item": "i91zqein",
            "terminal": "B5"
          },
          "to": {
            "item": "iyivwc2t",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wnlf16bx",
          "from": {
            "item": "iyr5nxg0",
            "terminal": "B5"
          },
          "to": {
            "item": "iyivwc2t",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wh0lg1fa",
          "from": {
            "item": "id8w9mzv",
            "terminal": "B2"
          },
          "to": {
            "item": "ix82gkzc",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wksc2gwy",
          "from": {
            "item": "ix82gkzc",
            "terminal": "B0"
          },
          "to": {
            "item": "iokqrg9z",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wm2h1swx",
          "from": {
            "item": "i91zqein",
            "terminal": "B6"
          },
          "to": {
            "item": "iokqrg9z",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wmknfjj3",
          "from": {
            "item": "iyr5nxg0",
            "terminal": "B6"
          },
          "to": {
            "item": "iokqrg9z",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wq3apkdc",
          "from": {
            "item": "id8w9mzv",
            "terminal": "B0"
          },
          "to": {
            "item": "iomkcu0o",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w0xd7rxt",
          "from": {
            "item": "iomkcu0o",
            "terminal": "B0"
          },
          "to": {
            "item": "i2f2r7wx",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wh66uerz",
          "from": {
            "item": "i91zqein",
            "terminal": "B7"
          },
          "to": {
            "item": "i2f2r7wx",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wb1yx2ei",
          "from": {
            "item": "iyr5nxg0",
            "terminal": "B7"
          },
          "to": {
            "item": "i2f2r7wx",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w2de6924",
          "from": {
            "item": "id8w9mzv",
            "terminal": "B1"
          },
          "to": {
            "item": "iipy6dz8",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w9v18tgk",
          "from": {
            "item": "iipy6dz8",
            "terminal": "B0"
          },
          "to": {
            "item": "ixlqimj8",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w0n49jx1",
          "from": {
            "item": "i91zqein",
            "terminal": "B8"
          },
          "to": {
            "item": "ixlqimj8",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wlbult1t",
          "from": {
            "item": "iyr5nxg0",
            "terminal": "B8"
          },
          "to": {
            "item": "ixlqimj8",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w3q56b9u",
          "from": {
            "item": "itig3hzj",
            "terminal": "B0"
          },
          "to": {
            "item": "ijdqiw7r",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wm6d7133",
          "from": {
            "item": "itig3hzj",
            "terminal": "B1"
          },
          "to": {
            "item": "ijdqiw7r",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wwzsmc7z",
          "from": {
            "item": "itig3hzj",
            "terminal": "B2"
          },
          "to": {
            "item": "ijdqiw7r",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wdrjnype",
          "from": {
            "item": "itig3hzj",
            "terminal": "B3"
          },
          "to": {
            "item": "ijdqiw7r",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wilsg3a4",
          "from": {
            "item": "ijdqiw7r",
            "terminal": "B3"
          },
          "to": {
            "item": "i91zqein",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wli7jana",
          "from": {
            "item": "ijdqiw7r",
            "terminal": "B2"
          },
          "to": {
            "item": "i1tjomle",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wgf6j5j2",
          "from": {
            "item": "i1tjomle",
            "terminal": "B0"
          },
          "to": {
            "item": "iazphayg",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wkqadwy7",
          "from": {
            "item": "i91zqein",
            "terminal": "B9"
          },
          "to": {
            "item": "iazphayg",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wpuecb2x",
          "from": {
            "item": "iyr5nxg0",
            "terminal": "B9"
          },
          "to": {
            "item": "iazphayg",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w5bwxq13",
          "from": {
            "item": "ijdqiw7r",
            "terminal": "B0"
          },
          "to": {
            "item": "iwmuoqzb",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wth7pnzs",
          "from": {
            "item": "iwmuoqzb",
            "terminal": "B0"
          },
          "to": {
            "item": "io5bs6fh",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "ww6mh1g2",
          "from": {
            "item": "i91zqein",
            "terminal": "B10"
          },
          "to": {
            "item": "io5bs6fh",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "ww87rwix",
          "from": {
            "item": "iyr5nxg0",
            "terminal": "B10"
          },
          "to": {
            "item": "io5bs6fh",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w9nn2sai",
          "from": {
            "item": "ijdqiw7r",
            "terminal": "B1"
          },
          "to": {
            "item": "irpolamv",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w7ocjbay",
          "from": {
            "item": "irpolamv",
            "terminal": "B0"
          },
          "to": {
            "item": "i9v8g8ja",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wfo4t406",
          "from": {
            "item": "i91zqein",
            "terminal": "B11"
          },
          "to": {
            "item": "i9v8g8ja",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wdczv20v",
          "from": {
            "item": "iyr5nxg0",
            "terminal": "B11"
          },
          "to": {
            "item": "i9v8g8ja",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wq52cdf6",
          "from": {
            "item": "ijdqiw7r",
            "terminal": "B2"
          },
          "to": {
            "item": "i4v9vnu7",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wc3sd5gy",
          "from": {
            "item": "i4v9vnu7",
            "terminal": "B0"
          },
          "to": {
            "item": "i2ymdxwr",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wlzrrjyf",
          "from": {
            "item": "i91zqein",
            "terminal": "B12"
          },
          "to": {
            "item": "i2ymdxwr",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w33o4ywl",
          "from": {
            "item": "iyr5nxg0",
            "terminal": "B12"
          },
          "to": {
            "item": "i2ymdxwr",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wdl9ld94",
          "from": {
            "item": "ijdqiw7r",
            "terminal": "B0"
          },
          "to": {
            "item": "it4i7ymr",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wqcdub9u",
          "from": {
            "item": "it4i7ymr",
            "terminal": "B0"
          },
          "to": {
            "item": "izmntd1w",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wgs91j0q",
          "from": {
            "item": "i91zqein",
            "terminal": "B13"
          },
          "to": {
            "item": "izmntd1w",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wcfcldpq",
          "from": {
            "item": "iyr5nxg0",
            "terminal": "B13"
          },
          "to": {
            "item": "izmntd1w",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wvxnjt00",
          "from": {
            "item": "ijdqiw7r",
            "terminal": "B1"
          },
          "to": {
            "item": "im4xijl8",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wuvbegki",
          "from": {
            "item": "im4xijl8",
            "terminal": "B0"
          },
          "to": {
            "item": "iauhjb21",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wk5ondu9",
          "from": {
            "item": "i91zqein",
            "terminal": "B14"
          },
          "to": {
            "item": "iauhjb21",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wavndtfr",
          "from": {
            "item": "iyr5nxg0",
            "terminal": "B14"
          },
          "to": {
            "item": "iauhjb21",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wntfy5gi",
          "from": {
            "item": "ijdqiw7r",
            "terminal": "B2"
          },
          "to": {
            "item": "i628fvv7",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "whrudofa",
          "from": {
            "item": "i628fvv7",
            "terminal": "B0"
          },
          "to": {
            "item": "iyn2s8bc",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w6lpal80",
          "from": {
            "item": "i91zqein",
            "terminal": "B15"
          },
          "to": {
            "item": "iyn2s8bc",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wam3ay0n",
          "from": {
            "item": "iyr5nxg0",
            "terminal": "B15"
          },
          "to": {
            "item": "iyn2s8bc",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wqeclywh",
          "from": {
            "item": "ijdqiw7r",
            "terminal": "B0"
          },
          "to": {
            "item": "iy5cljo9",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wlw3lcov",
          "from": {
            "item": "iy5cljo9",
            "terminal": "B0"
          },
          "to": {
            "item": "ibhvp455",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wg3133kq",
          "from": {
            "item": "i91zqein",
            "terminal": "B16"
          },
          "to": {
            "item": "ibhvp455",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wel3d97l",
          "from": {
            "item": "iyr5nxg0",
            "terminal": "B16"
          },
          "to": {
            "item": "ibhvp455",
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
      "id": "p6vg4rqo",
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
          "id": "iapohcl4",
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
          "id": "i0dda9f4",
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
            "circuit": "cszk62bt",
            "point": "pc7ca3bc",
            "port": 0
          }
        },
        {
          "id": "ijx5js97",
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
            "circuit": "cszk62bt",
            "point": "pvi7ixba",
            "port": 0
          }
        },
        {
          "id": "it7kx3ll",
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
            "circuit": "cszk62bt",
            "point": "p6cd033e",
            "port": 0
          }
        },
        {
          "id": "ih53ihgr",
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
            "circuit": "ccacbuto",
            "point": "p8shs3lt",
            "port": 0
          }
        }
      ],
      "wires": [
        {
          "id": "wz604jxh",
          "from": {
            "item": "i0dda9f4",
            "terminal": "port"
          },
          "to": {
            "item": "iapohcl4",
            "terminal": "P0_0"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ1"
        },
        {
          "id": "w5mpoy44",
          "from": {
            "item": "ijx5js97",
            "terminal": "port"
          },
          "to": {
            "item": "iapohcl4",
            "terminal": "P0_1"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ2"
        },
        {
          "id": "wovf7rg2",
          "from": {
            "item": "it7kx3ll",
            "terminal": "port"
          },
          "to": {
            "item": "iapohcl4",
            "terminal": "P0_2"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ3"
        },
        {
          "id": "wlsuesgw",
          "from": {
            "item": "ih53ihgr",
            "terminal": "port"
          },
          "to": {
            "item": "iapohcl4",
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
      "id": "fd5dyl1d",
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
          "id": "p8irz51p",
          "kind": "socket",
          "x": 450,
          "y": 28,
          "label": "S1",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "ojhuwpui",
            "need": "sockets"
          },
          "note": "beside the sofa"
        },
        {
          "id": "p0mzfcrk",
          "kind": "socket",
          "x": 150,
          "y": 355,
          "label": "S2",
          "layer": "walls",
          "count": 3,
          "watts": 150,
          "heightMm": 1000,
          "source": {
            "object": "orlyh08w",
            "need": "tv-power"
          },
          "note": "behind the TV"
        },
        {
          "id": "pc7ca3bc",
          "kind": "network",
          "x": 168,
          "y": 355,
          "label": "RJ1",
          "layer": "walls",
          "heightMm": 1000,
          "source": {
            "object": "orlyh08w",
            "need": "tv-net"
          },
          "note": "TV / media network"
        },
        {
          "id": "p8shs3lt",
          "kind": "tv",
          "x": 132,
          "y": 355,
          "label": "TV1",
          "layer": "walls",
          "heightMm": 1000,
          "source": {
            "object": "orlyh08w",
            "need": "tv-coax"
          },
          "note": "aerial"
        },
        {
          "id": "pohxahmh",
          "kind": "socket",
          "x": 90,
          "y": 355,
          "label": "S3",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "orlyh08w",
            "need": "unit-power"
          },
          "note": "for the media devices in the unit"
        },
        {
          "id": "p23hu646",
          "kind": "socket",
          "x": 28,
          "y": 330,
          "label": "S4",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "oe3uokem",
            "need": "lamp-power"
          },
          "note": "beside the lamp"
        },
        {
          "id": "pu8z6sn9",
          "kind": "socket",
          "x": 555,
          "y": 28,
          "label": "S5",
          "layer": "walls",
          "watts": 150,
          "heightMm": 400,
          "source": {
            "object": "ot04k3qy",
            "need": "fridge-power"
          },
          "note": "fridge socket (never switched off)"
        },
        {
          "id": "p0mxpuw8",
          "kind": "socket",
          "x": 602,
          "y": 28,
          "label": "S6",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 1100,
          "source": {
            "object": "outyb203",
            "need": "counter-power"
          },
          "note": "worktop sockets"
        },
        {
          "id": "pqx8lwi3",
          "kind": "socket",
          "x": 758,
          "y": 28,
          "label": "S7",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "olzl9t34",
            "need": "dw-power"
          },
          "note": "beside the dishwasher"
        },
        {
          "id": "pacyimhl",
          "kind": "socket",
          "x": 780,
          "y": 28,
          "label": "S8",
          "layer": "walls",
          "watts": 150,
          "heightMm": 600,
          "source": {
            "object": "ou4akj6c",
            "need": "hob-power"
          },
          "note": "cooker connection (three phase hobs: 5 x 2.5 mm²), behind the hob"
        },
        {
          "id": "p248n9w4",
          "kind": "socket",
          "x": 813,
          "y": 205,
          "label": "S9",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "o7oxt0o3",
            "need": "table-power"
          },
          "note": "floor or wall point for the table"
        },
        {
          "id": "pbw8mver",
          "kind": "light",
          "x": 700,
          "y": 240,
          "label": "L1",
          "layer": "ceiling",
          "watts": 60,
          "source": {
            "object": "o2hwxwhd",
            "need": "pendant-point"
          },
          "note": "ceiling light point"
        },
        {
          "id": "p4l6cmxm",
          "kind": "socket",
          "x": 53,
          "y": 365,
          "label": "S10",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 650,
          "source": {
            "object": "or5wzsgh",
            "need": "sockets"
          },
          "note": "bedside sockets"
        },
        {
          "id": "pwcn50rb",
          "kind": "switch",
          "x": 53,
          "y": 365,
          "label": "SW1",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "source": {
            "object": "or5wzsgh",
            "need": "switch"
          },
          "note": "light switch within reach of the bed"
        },
        {
          "id": "pvi7ixba",
          "kind": "network",
          "x": 67,
          "y": 365,
          "label": "RJ2",
          "layer": "walls",
          "heightMm": 650,
          "source": {
            "object": "or5wzsgh",
            "need": "usb"
          },
          "note": "optional data point for a bedside hub"
        },
        {
          "id": "pyyc85gt",
          "kind": "socket",
          "x": 258,
          "y": 365,
          "label": "S11",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 650,
          "source": {
            "object": "oo9vln36",
            "need": "sockets"
          },
          "note": "bedside sockets"
        },
        {
          "id": "pb9kv7s9",
          "kind": "switch",
          "x": 258,
          "y": 365,
          "label": "SW2",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "source": {
            "object": "oo9vln36",
            "need": "switch"
          },
          "note": "light switch within reach of the bed"
        },
        {
          "id": "p6cd033e",
          "kind": "network",
          "x": 272,
          "y": 365,
          "label": "RJ3",
          "layer": "walls",
          "heightMm": 650,
          "source": {
            "object": "oo9vln36",
            "need": "usb"
          },
          "note": "optional data point for a bedside hub"
        },
        {
          "id": "p9yo0yrl",
          "kind": "socket",
          "x": 813,
          "y": 528,
          "label": "S12",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "or6rmqfd",
            "need": "wm-power"
          },
          "note": "beside the washing machine"
        },
        {
          "id": "php5ut0o",
          "kind": "socket",
          "x": 595,
          "y": 673,
          "label": "S13",
          "layer": "walls",
          "watts": 150,
          "heightMm": 1100,
          "source": {
            "object": "ozoyiydb",
            "need": "wb-power"
          },
          "note": "shaver / hair dryer socket (not within 0.6 m of the basin)"
        },
        {
          "id": "p55emloy",
          "kind": "light",
          "x": 650,
          "y": 673,
          "label": "L2",
          "layer": "ceiling",
          "watts": 60,
          "heightMm": 1900,
          "source": {
            "object": "ozoyiydb",
            "need": "wb-light"
          },
          "note": "mirror light"
        },
        {
          "id": "pveykkhv",
          "kind": "socket",
          "x": 563,
          "y": 475,
          "label": "S14",
          "layer": "walls",
          "watts": 150,
          "heightMm": 2500,
          "source": {
            "object": "o1zpvwlw",
            "need": "dh-power"
          },
          "note": "controller and meter supply"
        },
        {
          "id": "p69t2rac",
          "kind": "socket",
          "x": 585,
          "y": 468,
          "label": "S15",
          "layer": "walls",
          "watts": 150,
          "heightMm": 400,
          "source": {
            "object": "ocbmkwp0",
            "need": "wh-power"
          },
          "note": "heater supply"
        },
        {
          "id": "ppd8dow9",
          "kind": "light",
          "x": 140,
          "y": 190,
          "label": "L3",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "p068bemd",
          "kind": "light",
          "x": 380,
          "y": 190,
          "label": "L4",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pmk0ytsz",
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
          "id": "pf9xqrpa",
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
          "id": "pcdhc1ds",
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
          "id": "pkx51tun",
          "kind": "socket",
          "x": 801,
          "y": 360,
          "label": "S17",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 1100,
          "note": "general purpose"
        },
        {
          "id": "p6letf96",
          "kind": "light",
          "x": 115,
          "y": 520,
          "label": "L5",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pc7jtgfa",
          "kind": "light",
          "x": 305,
          "y": 520,
          "label": "L6",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pagv63ut",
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
          "id": "pkvv7lku",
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
          "id": "pmyocp5u",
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
          "id": "p3zhciq9",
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
          "id": "pmcyk20w",
          "kind": "light",
          "x": 490,
          "y": 520,
          "label": "L7",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "p3yc8zqu",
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
          "id": "pq4g4bxv",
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
          "id": "peq3vwq0",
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
          "id": "pcvytoga",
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
          "id": "pscowgf1",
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
          "id": "mph6i25f",
          "panelId": "pdmn4s35",
          "x": 408,
          "y": 630
        },
        {
          "id": "mkkp14x4",
          "panelId": "p6vg4rqo",
          "x": 408,
          "y": 430
        }
      ],
      "circuits": [
        {
          "id": "cyk0mlhi",
          "name": "Lighting: Kitchen",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pbw8mver"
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
              "point": "pcdhc1ds"
            }
          ],
          "layer": "ceiling",
          "panel": "mph6i25f",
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
                "wall": "w5md6jx1",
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
                "wall": "w5md6jx1",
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
                "wall": "wr8gu05i",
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
          "id": "cc4hllj3",
          "name": "Lighting: Bedroom",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pwcn50rb"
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
              "point": "p6letf96"
            },
            {
              "point": "pc7jtgfa"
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
              "point": "pagv63ut"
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
              "point": "pkvv7lku"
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
              "point": "pb9kv7s9"
            }
          ],
          "layer": "walls",
          "panel": "mph6i25f",
          "feed": "pagv63ut",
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
                "wall": "w5md6jx1",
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
                "wall": "wr8gu05i",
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
                "wall": "wr8gu05i",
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
                "wall": "w5md6jx1",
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
                "wall": "w5md6jx1",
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
                "wall": "wr8gu05i",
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
          "id": "c6jlsu8c",
          "name": "Lighting: Bathroom",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pcvytoga"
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
              "point": "pscowgf1"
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
              "point": "p55emloy"
            }
          ],
          "layer": "walls",
          "panel": "mph6i25f",
          "feed": "pcvytoga",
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
                "wall": "w9mt8edy",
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
                "wall": "w5md6jx1",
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
                "wall": "w5md6jx1",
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
                "wall": "w9mt8edy",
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
                "wall": "wbkulas5",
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
                "wall": "w9mt8edy",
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
                "wall": "wbkulas5",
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
                "wall": "w9mt8edy",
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
                "wall": "wr8gu05i",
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
          "id": "cwbfl998",
          "name": "Lighting: Living room",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pmk0ytsz"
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
              "point": "p068bemd"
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
              "point": "ppd8dow9"
            }
          ],
          "layer": "walls",
          "panel": "mph6i25f",
          "feed": "pmk0ytsz",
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
                "wall": "w5md6jx1",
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
                "wall": "w5md6jx1",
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
                "wall": "wr8gu05i",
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
          "id": "c2zyg342",
          "name": "Lighting: Hall",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "p3yc8zqu"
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
              "point": "pq4g4bxv"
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
              "point": "pmcyk20w"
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
              "point": "peq3vwq0"
            }
          ],
          "layer": "walls",
          "panel": "mph6i25f",
          "feed": "pq4g4bxv",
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
                "wall": "wbkulas5",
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
                "wall": "wr8gu05i",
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
                "wall": "wbkulas5",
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
                "wall": "wr8gu05i",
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
                "wall": "wr8gu05i",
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
                "wall": "w9mt8edy",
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
                "wall": "wr8gu05i",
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
          "id": "chw9bz7e",
          "name": "Appliance: S5",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pu8z6sn9"
            }
          ],
          "layer": "walls",
          "panel": "mph6i25f",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wt6dhpy5",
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
                "wall": "w76s03zb",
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
                "wall": "wt6dhpy5",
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
                "wall": "w76s03zb",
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
                "wall": "wr8gu05i",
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
          "id": "cwcz56c0",
          "name": "Appliance: S7",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pqx8lwi3"
            }
          ],
          "layer": "walls",
          "panel": "mph6i25f",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wt6dhpy5",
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
                "wall": "w76s03zb",
                "p": [
                  [
                    0,
                    400
                  ],
                  [
                    0,
                    200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wt6dhpy5",
                "p": [
                  [
                    480,
                    200
                  ],
                  [
                    480,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w76s03zb",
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
                "wall": "wr8gu05i",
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
          "id": "cthqhftg",
          "name": "Appliance: S8",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pacyimhl"
            }
          ],
          "layer": "walls",
          "panel": "mph6i25f",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wt6dhpy5",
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
                "wall": "w76s03zb",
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
                "wall": "wt6dhpy5",
                "p": [
                  [
                    480,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w76s03zb",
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
                "wall": "wr8gu05i",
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
          "id": "cx05ic3r",
          "name": "Appliance: S12",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p9yo0yrl"
            }
          ],
          "layer": "walls",
          "panel": "mph6i25f",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wym0fmlw",
                "p": [
                  [
                    510,
                    300
                  ],
                  [
                    510,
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
                "wall": "wbkulas5",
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
                "wall": "wbkulas5",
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
                "wall": "wr8gu05i",
                "p": [
                  [
                    320,
                    0
                  ],
                  [
                    320,
                    900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wbkulas5",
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
                "wall": "wr8gu05i",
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
          "id": "cep4hz2i",
          "name": "Appliance: S14",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pveykkhv"
            }
          ],
          "layer": "walls",
          "panel": "mph6i25f",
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
                "wall": "wr8gu05i",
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
          "id": "cg909owi",
          "name": "Appliance: S15",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p69t2rac"
            }
          ],
          "layer": "walls",
          "panel": "mph6i25f",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w9mt8edy",
                "p": [
                  [
                    110,
                    400
                  ],
                  [
                    110,
                    0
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
                "wall": "wr8gu05i",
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
          "id": "cwlymdu4",
          "name": "Sockets: Living room",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p8irz51p"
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
              "point": "pf9xqrpa"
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
              "point": "p0mzfcrk"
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
              "point": "pohxahmh"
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
              "point": "p23hu646"
            }
          ],
          "layer": "walls",
          "panel": "mph6i25f",
          "feed": "p0mzfcrk",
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
                "wall": "wt6dhpy5",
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
                "wall": "wt6dhpy5",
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
                "wall": "wpuyol65",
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
                "wall": "w5md6jx1",
                "p": [
                  [
                    0,
                    300
                  ],
                  [
                    0,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wpuyol65",
                "p": [
                  [
                    320,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5md6jx1",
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
                "wall": "w5md6jx1",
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
                "wall": "w5md6jx1",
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
                "wall": "wpuyol65",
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
                "wall": "w5md6jx1",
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
                "wall": "wpuyol65",
                "p": [
                  [
                    320,
                    1000
                  ],
                  [
                    320,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5md6jx1",
                "p": [
                  [
                    0,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wpuyol65",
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
                "wall": "wbkulas5",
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
                "wall": "wr8gu05i",
                "p": [
                  [
                    320,
                    700
                  ],
                  [
                    320,
                    800
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wbkulas5",
                "p": [
                  [
                    420,
                    800
                  ],
                  [
                    420,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wr8gu05i",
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
          "id": "cxdkfflh",
          "name": "Sockets: Kitchen",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p0mxpuw8"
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
              "point": "p248n9w4"
            }
          ],
          "layer": "walls",
          "panel": "mph6i25f",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wt6dhpy5",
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
                "wall": "wym0fmlw",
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
                "wall": "wt6dhpy5",
                "p": [
                  [
                    800,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wym0fmlw",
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
                "wall": "wym0fmlw",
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
                "wall": "wbkulas5",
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
                "wall": "wbkulas5",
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
                "wall": "wr8gu05i",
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
                "wall": "wbkulas5",
                "p": [
                  [
                    420,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wr8gu05i",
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
          "id": "cdvnhtq8",
          "name": "Sockets: Bedroom",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p4l6cmxm"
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
              "point": "p3zhciq9"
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
              "point": "pmyocp5u"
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
              "point": "pyyc85gt"
            }
          ],
          "layer": "walls",
          "panel": "mph6i25f",
          "feed": "pmyocp5u",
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
                "wall": "w5md6jx1",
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
                "wall": "wpuyol65",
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
                "wall": "w5md6jx1",
                "p": [
                  [
                    0,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wpuyol65",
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
                "wall": "wpuyol65",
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
                "wall": "wbkulas5",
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
                "wall": "wbkulas5",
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
                "wall": "w5md6jx1",
                "p": [
                  [
                    200,
                    0
                  ],
                  [
                    240,
                    0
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
                "wall": "wbkulas5",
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
                "wall": "wr8gu05i",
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
                "wall": "wbkulas5",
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
                "wall": "wr8gu05i",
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
          "id": "ci2ki57g",
          "name": "Sockets: Bathroom",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "php5ut0o"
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
              "point": "pkx51tun"
            }
          ],
          "layer": "walls",
          "panel": "mph6i25f",
          "feed": "php5ut0o",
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
                "wall": "wbkulas5",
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
                "wall": "wym0fmlw",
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
                "wall": "w5md6jx1",
                "p": [
                  [
                    800,
                    1100
                  ],
                  [
                    780,
                    1100
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wbkulas5",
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
                "wall": "wr8gu05i",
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
          "id": "cszk62bt",
          "name": "Network cables",
          "medium": "network",
          "topology": "star",
          "cable": "Cat6",
          "color": "#2563eb",
          "nodes": [
            {
              "point": "pc7ca3bc"
            },
            {
              "point": "pvi7ixba"
            },
            {
              "point": "p6cd033e"
            }
          ],
          "layer": "walls",
          "panel": "mkkp14x4",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w5md6jx1",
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
                "wall": "wr8gu05i",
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
                "wall": "w5md6jx1",
                "p": [
                  [
                    50,
                    700
                  ],
                  [
                    370,
                    700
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
                "wall": "wr8gu05i",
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
                "wall": "w5md6jx1",
                "p": [
                  [
                    250,
                    700
                  ],
                  [
                    250,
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
                "wall": "wr8gu05i",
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
            "pc7ca3bc": [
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
            "pvi7ixba": [
              {
                "x": 70,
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
            "p6cd033e": [
              {
                "x": 270,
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
          "id": "ccacbuto",
          "name": "TV cables",
          "medium": "coax",
          "topology": "star",
          "cable": "RG6",
          "color": "#9333ea",
          "nodes": [
            {
              "point": "p8shs3lt"
            }
          ],
          "layer": "walls",
          "panel": "mkkp14x4",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w5md6jx1",
                "p": [
                  [
                    110,
                    1000
                  ],
                  [
                    110,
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
                "wall": "wr8gu05i",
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
            "p8shs3lt": [
              {
                "x": 130,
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
          "id": "wt6dhpy5",
          "x1": 20,
          "y1": 20,
          "x2": 820,
          "y2": 20,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wym0fmlw",
          "x1": 820,
          "y1": 20,
          "x2": 820,
          "y2": 680,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wbkulas5",
          "x1": 820,
          "y1": 680,
          "x2": 20,
          "y2": 680,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wpuyol65",
          "x1": 20,
          "y1": 680,
          "x2": 20,
          "y2": 20,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "w5md6jx1",
          "x1": 20,
          "y1": 360,
          "x2": 820,
          "y2": 360,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "w76s03zb",
          "x1": 500,
          "y1": 20,
          "x2": 500,
          "y2": 360,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "wr8gu05i",
          "x1": 400,
          "y1": 360,
          "x2": 400,
          "y2": 680,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "w9mt8edy",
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
          "id": "ouvbq9u0",
          "wallId": "wbkulas5",
          "kind": "door",
          "t": 0.4125,
          "widthMm": 900,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "oxhsftgy",
          "wallId": "wr8gu05i",
          "kind": "door",
          "t": 0.65625,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "left"
        },
        {
          "id": "opv2nulq",
          "wallId": "w9mt8edy",
          "kind": "door",
          "t": 0.65625,
          "widthMm": 700,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "osixdvyo",
          "wallId": "w5md6jx1",
          "kind": "door",
          "t": 0.5375,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "oqn0kec5",
          "wallId": "w5md6jx1",
          "kind": "door",
          "t": 0.65,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "left"
        },
        {
          "id": "ohfbjvmq",
          "wallId": "wt6dhpy5",
          "kind": "window",
          "t": 0.175,
          "widthMm": 1800,
          "heightMm": 1400,
          "sillMm": 900
        },
        {
          "id": "ofesrsxx",
          "wallId": "wpuyol65",
          "kind": "window",
          "t": 0.696969696969697,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "otuh35vm",
          "wallId": "wt6dhpy5",
          "kind": "window",
          "t": 0.825,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "oqz9cv2e",
          "wallId": "wym0fmlw",
          "kind": "window",
          "t": 0.25757575757575757,
          "widthMm": 1000,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "okc1yfop",
          "wallId": "wpuyol65",
          "kind": "window",
          "t": 0.21212121212121213,
          "widthMm": 1400,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "os73xtjo",
          "wallId": "wbkulas5",
          "kind": "window",
          "t": 0.775,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "ocect85q",
          "wallId": "wbkulas5",
          "kind": "window",
          "t": 0.15,
          "widthMm": 600,
          "heightMm": 600,
          "sillMm": 1300
        }
      ],
      "objects": [
        {
          "id": "ojhuwpui",
          "def": "sofa",
          "x": 320,
          "y": 72.5,
          "rot": 0,
          "label": "Sofa 1",
          "attach": {
            "wall": "wt6dhpy5",
            "side": -1
          }
        },
        {
          "id": "orlyh08w",
          "def": "tv-unit",
          "x": 150,
          "y": 335,
          "rot": 180,
          "label": "TV 1",
          "attach": {
            "wall": "w5md6jx1",
            "side": 1
          }
        },
        {
          "id": "o7i7ulez",
          "def": "coffee-table",
          "x": 320,
          "y": 200,
          "rot": 0,
          "label": "Coffee 1"
        },
        {
          "id": "o75uan8w",
          "def": "bookshelf",
          "x": 480,
          "y": 90,
          "rot": 90,
          "label": "Bookshelf 1",
          "attach": {
            "wall": "w76s03zb",
            "side": -1
          }
        },
        {
          "id": "oytehil8",
          "def": "hvac-radiator",
          "x": 32.5,
          "y": 220,
          "rot": 270,
          "label": "Panel 1",
          "params": {
            "width": 1000
          },
          "attach": {
            "wall": "wpuyol65",
            "side": -1
          }
        },
        {
          "id": "oe3uokem",
          "def": "lamp-floor",
          "x": 45,
          "y": 330,
          "rot": 270,
          "label": "Floor 1",
          "attach": {
            "wall": "wpuyol65",
            "side": -1
          }
        },
        {
          "id": "ot04k3qy",
          "def": "fridge",
          "x": 540,
          "y": 60,
          "rot": 0,
          "label": "Fridge-freez 1",
          "attach": {
            "wall": "wt6dhpy5",
            "side": -1
          }
        },
        {
          "id": "outyb203",
          "def": "kitchen-sink",
          "x": 630,
          "y": 57.5,
          "rot": 0,
          "label": "Kitchen 1",
          "attach": {
            "wall": "wt6dhpy5",
            "side": -1
          }
        },
        {
          "id": "olzl9t34",
          "def": "dishwasher",
          "x": 720,
          "y": 57.5,
          "rot": 0,
          "label": "Dishwasher 1",
          "attach": {
            "wall": "wt6dhpy5",
            "side": -1
          }
        },
        {
          "id": "ou4akj6c",
          "def": "hob",
          "x": 780,
          "y": 53.5,
          "rot": 0,
          "label": "Hob 1",
          "attach": {
            "wall": "wt6dhpy5",
            "side": -1
          }
        },
        {
          "id": "o7oxt0o3",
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
          "id": "oxh6lknh",
          "def": "chair",
          "x": 675,
          "y": 175,
          "rot": 0,
          "label": "Chair 1"
        },
        {
          "id": "oebl5duc",
          "def": "chair",
          "x": 725,
          "y": 175,
          "rot": 0,
          "label": "Chair 2"
        },
        {
          "id": "omb38j16",
          "def": "hvac-radiator",
          "x": 807.5,
          "y": 190,
          "rot": 90,
          "label": "Panel 2",
          "params": {
            "width": 800
          },
          "attach": {
            "wall": "wym0fmlw",
            "side": -1
          }
        },
        {
          "id": "o2hwxwhd",
          "def": "pendant",
          "x": 700,
          "y": 240,
          "rot": 0,
          "label": "Pendant 1"
        },
        {
          "id": "or5wzsgh",
          "def": "nightstand",
          "x": 53,
          "y": 385,
          "rot": 0,
          "label": "Nightstand 1",
          "attach": {
            "wall": "w5md6jx1",
            "side": -1
          }
        },
        {
          "id": "o9mzshvj",
          "def": "bed",
          "x": 155,
          "y": 465,
          "rot": 0,
          "label": "Bed 1",
          "attach": {
            "wall": "w5md6jx1",
            "side": -1
          }
        },
        {
          "id": "oo9vln36",
          "def": "nightstand",
          "x": 258,
          "y": 385,
          "rot": 0,
          "label": "Nightstand 2",
          "attach": {
            "wall": "w5md6jx1",
            "side": -1
          }
        },
        {
          "id": "o7c6vj8t",
          "def": "wardrobe",
          "x": 365,
          "y": 425,
          "rot": 90,
          "label": "Wardrobe 1",
          "params": {
            "width": 1000
          },
          "attach": {
            "wall": "wr8gu05i",
            "side": -1
          }
        },
        {
          "id": "oqxgr5fu",
          "def": "hvac-radiator",
          "x": 32.5,
          "y": 550,
          "rot": 270,
          "label": "Panel 3",
          "params": {
            "width": 1000
          },
          "attach": {
            "wall": "wpuyol65",
            "side": -1
          }
        },
        {
          "id": "oal5vb1p",
          "def": "bath",
          "x": 675,
          "y": 402.5,
          "rot": 0,
          "label": "Bath 1",
          "attach": {
            "wall": "w5md6jx1",
            "side": -1
          }
        },
        {
          "id": "or6rmqfd",
          "def": "washer",
          "x": 782.5,
          "y": 490,
          "rot": 90,
          "label": "Washing 1",
          "attach": {
            "wall": "wym0fmlw",
            "side": -1
          }
        },
        {
          "id": "ozoyiydb",
          "def": "basin",
          "x": 650,
          "y": 649.5,
          "rot": 180,
          "label": "Wash 1",
          "attach": {
            "wall": "wbkulas5",
            "side": -1
          }
        },
        {
          "id": "o1ew07w2",
          "def": "wc",
          "x": 719,
          "y": 640,
          "rot": 180,
          "label": "WC 1",
          "attach": {
            "wall": "wbkulas5",
            "side": -1
          }
        },
        {
          "id": "osdpp3ve",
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
            "wall": "wym0fmlw",
            "side": -1
          }
        },
        {
          "id": "ogbqw7ho",
          "def": "hvac-radiator",
          "x": 410,
          "y": 480,
          "rot": 270,
          "label": "Panel 4",
          "params": {
            "width": 600
          },
          "attach": {
            "wall": "wr8gu05i",
            "side": 1
          }
        },
        {
          "id": "o1zpvwlw",
          "def": "hvac-district-unit",
          "x": 562.5,
          "y": 475,
          "rot": 90,
          "label": "District 1",
          "attach": {
            "wall": "w9mt8edy",
            "side": -1
          }
        },
        {
          "id": "ocbmkwp0",
          "def": "water-heater",
          "x": 607.5,
          "y": 468,
          "rot": 270,
          "label": "Water 1",
          "attach": {
            "wall": "w9mt8edy",
            "side": 1
          }
        }
      ],
      "plumbing": {
        "fixtures": [
          {
            "id": "xfcuvy9v",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 175,
            "label": "RA1",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oytehil8",
              "need": "rad-flow"
            },
            "flowLpm": 0.8
          },
          {
            "id": "xb6skihu",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 265,
            "label": "RA2",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oytehil8",
              "need": "rad-return"
            },
            "flowLpm": 0.8
          },
          {
            "id": "xrv777ct",
            "kind": "faucet",
            "appliance": "kitchen-sink",
            "x": 611,
            "y": 28,
            "label": "KS1",
            "heightMm": 550,
            "source": {
              "object": "outyb203",
              "need": "sink-cold"
            }
          },
          {
            "id": "xkiel7u3",
            "kind": "siphon",
            "appliance": "kitchen-sink",
            "x": 611,
            "y": 28,
            "label": "KS2",
            "heightMm": 450,
            "source": {
              "object": "outyb203",
              "need": "sink-waste"
            }
          },
          {
            "id": "xxe0mze9",
            "kind": "valve",
            "appliance": "dishwasher",
            "x": 758,
            "y": 28,
            "label": "DW1",
            "heightMm": 300,
            "source": {
              "object": "olzl9t34",
              "need": "dw-cold"
            }
          },
          {
            "id": "xjoxxxpv",
            "kind": "siphon",
            "appliance": "dishwasher",
            "x": 758,
            "y": 28,
            "label": "DW2",
            "heightMm": 300,
            "source": {
              "object": "olzl9t34",
              "need": "dw-waste"
            }
          },
          {
            "id": "xbyi9jnq",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 226,
            "label": "RA3",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "omb38j16",
              "need": "rad-flow"
            },
            "flowLpm": 0.6
          },
          {
            "id": "x6bc4znn",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 154,
            "label": "RA4",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "omb38j16",
              "need": "rad-return"
            },
            "flowLpm": 0.6
          },
          {
            "id": "xedvt66k",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 505,
            "label": "RA5",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oqxgr5fu",
              "need": "rad-flow"
            },
            "flowLpm": 0.8
          },
          {
            "id": "xcit2xm1",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 595,
            "label": "RA6",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oqxgr5fu",
              "need": "rad-return"
            },
            "flowLpm": 0.8
          },
          {
            "id": "x5sb3ksb",
            "kind": "faucet",
            "appliance": "bath",
            "x": 745,
            "y": 365,
            "label": "BT1",
            "heightMm": 650,
            "source": {
              "object": "oal5vb1p",
              "need": "bath-cold"
            }
          },
          {
            "id": "xqanoi7n",
            "kind": "siphon",
            "appliance": "bath",
            "x": 745,
            "y": 365,
            "label": "BT2",
            "heightMm": 120,
            "source": {
              "object": "oal5vb1p",
              "need": "bath-waste"
            }
          },
          {
            "id": "x3zlklaw",
            "kind": "valve",
            "appliance": "washer",
            "x": 813,
            "y": 528,
            "label": "WM1",
            "heightMm": 600,
            "source": {
              "object": "or6rmqfd",
              "need": "wm-cold"
            }
          },
          {
            "id": "xmgwjg20",
            "kind": "siphon",
            "appliance": "washer",
            "x": 813,
            "y": 528,
            "label": "WM2",
            "heightMm": 600,
            "source": {
              "object": "or6rmqfd",
              "need": "wm-waste"
            }
          },
          {
            "id": "x7o55yej",
            "kind": "faucet",
            "appliance": "basin",
            "x": 650,
            "y": 673,
            "label": "WB1",
            "heightMm": 550,
            "source": {
              "object": "ozoyiydb",
              "need": "wb-cold"
            }
          },
          {
            "id": "xf1gk50b",
            "kind": "siphon",
            "appliance": "basin",
            "x": 650,
            "y": 673,
            "label": "WB2",
            "heightMm": 500,
            "source": {
              "object": "ozoyiydb",
              "need": "wb-waste"
            }
          },
          {
            "id": "xs62gplo",
            "kind": "valve",
            "appliance": "wc",
            "x": 719,
            "y": 673,
            "label": "WC1",
            "heightMm": 250,
            "source": {
              "object": "o1ew07w2",
              "need": "wc-cold"
            }
          },
          {
            "id": "xuumdver",
            "kind": "siphon",
            "appliance": "wc",
            "x": 719,
            "y": 673,
            "label": "WC2",
            "heightMm": 180,
            "source": {
              "object": "o1ew07w2",
              "need": "wc-waste"
            }
          },
          {
            "id": "x19pp6o7",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 585,
            "label": "RA7",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "osdpp3ve",
              "need": "tow-flow"
            },
            "flowLpm": 0.7
          },
          {
            "id": "xzfm6n1k",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 545,
            "label": "RA8",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "osdpp3ve",
              "need": "tow-return"
            },
            "flowLpm": 0.7
          },
          {
            "id": "xkkvkaaq",
            "kind": "valve",
            "appliance": "radiator",
            "x": 405,
            "y": 453,
            "label": "RA9",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "ogbqw7ho",
              "need": "rad-flow"
            },
            "flowLpm": 0.5
          },
          {
            "id": "xi97mvxn",
            "kind": "valve",
            "appliance": "radiator",
            "x": 405,
            "y": 507,
            "label": "RA10",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "ogbqw7ho",
              "need": "rad-return"
            },
            "flowLpm": 0.5
          },
          {
            "id": "xt839157",
            "kind": "valve",
            "appliance": "heat-interface",
            "x": 405,
            "y": 475,
            "label": "DH1",
            "service": "heat",
            "heightMm": 0,
            "source": {
              "object": "o1zpvwlw",
              "need": "dh-flow"
            },
            "flowLpm": 8.6
          },
          {
            "id": "xqwav7hg",
            "kind": "valve",
            "appliance": "heat-interface",
            "x": 405,
            "y": 475,
            "label": "DH2",
            "service": "heat",
            "heightMm": 0,
            "source": {
              "object": "o1zpvwlw",
              "need": "dh-return"
            },
            "flowLpm": 8.6
          },
          {
            "id": "xcte0jhk",
            "kind": "faucet",
            "appliance": "water-heater",
            "x": 585,
            "y": 468,
            "label": "WH1",
            "heightMm": 120,
            "source": {
              "object": "ocbmkwp0",
              "need": "wh-cold"
            }
          }
        ],
        "nodes": [
          {
            "id": "n8rafuhc",
            "kind": "exit",
            "service": "waste",
            "x": 760,
            "y": 680
          },
          {
            "id": "nqauk1gz",
            "kind": "junction",
            "service": "waste",
            "x": 709,
            "y": 671.3
          },
          {
            "id": "nq3dkmx1",
            "kind": "junction",
            "service": "waste",
            "x": 811.3,
            "y": 538
          },
          {
            "id": "n9su3f96",
            "kind": "junction",
            "service": "waste",
            "x": 750,
            "y": 370
          },
          {
            "id": "ntuabgrw",
            "kind": "junction",
            "service": "waste",
            "x": 767.27,
            "y": 39.35
          },
          {
            "id": "ni02nyda",
            "kind": "junction",
            "service": "cold",
            "x": 580,
            "y": 460
          },
          {
            "id": "nwwu18fk",
            "kind": "junction",
            "service": "cold",
            "x": 580,
            "y": 460
          },
          {
            "id": "n39r4ckr",
            "kind": "junction",
            "service": "cold",
            "x": 730,
            "y": 360
          },
          {
            "id": "nkg6v49r",
            "kind": "junction",
            "service": "cold",
            "x": 640,
            "y": 680
          },
          {
            "id": "n0m4yz4e",
            "kind": "junction",
            "service": "cold",
            "x": 750,
            "y": 360
          },
          {
            "id": "n0r2i5yb",
            "kind": "junction",
            "service": "cold",
            "x": 640,
            "y": 70
          },
          {
            "id": "nr51y9i6",
            "kind": "junction",
            "service": "hot",
            "x": 580,
            "y": 480
          },
          {
            "id": "nn3l6x8w",
            "kind": "junction",
            "service": "hot",
            "x": 710,
            "y": 360
          },
          {
            "id": "ne38f3h1",
            "kind": "junction",
            "service": "heat",
            "x": 400,
            "y": 470
          },
          {
            "id": "nvzplb78",
            "kind": "junction",
            "service": "heat",
            "x": 640,
            "y": 360
          },
          {
            "id": "niitnk9e",
            "kind": "junction",
            "service": "heat",
            "x": 630,
            "y": 430
          },
          {
            "id": "nxuxszvf",
            "kind": "junction",
            "service": "heat",
            "x": 400,
            "y": 480
          },
          {
            "id": "n6962zhj",
            "kind": "junction",
            "service": "heat",
            "x": 400,
            "y": 470
          },
          {
            "id": "n3vk1u67",
            "kind": "junction",
            "service": "heat",
            "x": 170,
            "y": 360
          },
          {
            "id": "n6qlqwbg",
            "kind": "junction",
            "service": "heat",
            "x": 20,
            "y": 500
          }
        ],
        "pipes": [
          {
            "id": "pp1k0cyx4",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "fixture": "xuumdver",
              "service": "waste"
            },
            "b": {
              "node": "nqauk1gz"
            },
            "route": [
              {
                "k": "w",
                "wall": "wbkulas5",
                "p": [
                  [
                    110,
                    200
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
                    710,
                    680
                  ],
                  [
                    710,
                    670
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 710,
                "y": 680
              },
              {
                "x": 710,
                "y": 670
              }
            ]
          },
          {
            "id": "pppz6lgq1",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "nqauk1gz"
            },
            "b": {
              "node": "n8rafuhc"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    710,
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
                "x": 710,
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
            "id": "ppdh9s9bl",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "xf1gk50b",
              "service": "waste"
            },
            "b": {
              "node": "nqauk1gz"
            },
            "route": [
              {
                "k": "w",
                "wall": "wbkulas5",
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
              }
            ]
          },
          {
            "id": "ppz6vqyyd",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xmgwjg20",
              "service": "waste"
            },
            "b": {
              "node": "nq3dkmx1"
            },
            "route": [
              {
                "k": "w",
                "wall": "wym0fmlw",
                "p": [
                  [
                    520,
                    600
                  ],
                  [
                    520,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    820,
                    540
                  ],
                  [
                    810,
                    540
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 820,
                "y": 538
              },
              {
                "x": 820,
                "y": 540
              },
              {
                "x": 811.3,
                "y": 540
              }
            ]
          },
          {
            "id": "ppdbiuge8",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 75,
            "a": {
              "node": "nq3dkmx1"
            },
            "b": {
              "node": "n8rafuhc"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    810,
                    540
                  ],
                  [
                    760,
                    590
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
                "y": 538
              },
              {
                "x": 810,
                "y": 540
              },
              {
                "x": 760,
                "y": 590
              },
              {
                "x": 760,
                "y": 680
              }
            ]
          },
          {
            "id": "pp9wmp46o",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xqanoi7n",
              "service": "waste"
            },
            "b": {
              "node": "n9su3f96"
            },
            "route": [
              {
                "k": "w",
                "wall": "w5md6jx1",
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
              }
            ]
          },
          {
            "id": "pp836qcxm",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 75,
            "a": {
              "node": "n9su3f96"
            },
            "b": {
              "node": "nq3dkmx1"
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
                    540
                  ]
                ]
              }
            ],
            "bends": [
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
                "y": 540
              },
              {
                "x": 811.3,
                "y": 540
              }
            ]
          },
          {
            "id": "ppavorw7e",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "xjoxxxpv",
              "service": "waste"
            },
            "b": {
              "node": "ntuabgrw"
            },
            "route": [
              {
                "k": "w",
                "wall": "wt6dhpy5",
                "p": [
                  [
                    750,
                    300
                  ],
                  [
                    750,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    770,
                    20
                  ],
                  [
                    770,
                    40
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 770,
                "y": 28.7
              },
              {
                "x": 770,
                "y": 40
              }
            ]
          },
          {
            "id": "ppbl4m2yo",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "node": "ntuabgrw"
            },
            "b": {
              "node": "n9su3f96"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    770,
                    40
                  ],
                  [
                    770,
                    350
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
                "x": 770,
                "y": 40
              },
              {
                "x": 770,
                "y": 350
              },
              {
                "x": 750,
                "y": 370
              }
            ]
          },
          {
            "id": "pp8sxof9g",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xkiel7u3",
              "service": "waste"
            },
            "b": {
              "node": "ntuabgrw"
            },
            "route": [
              {
                "k": "w",
                "wall": "wt6dhpy5",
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
                    680,
                    40
                  ],
                  [
                    770,
                    40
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
                "x": 680,
                "y": 40
              },
              {
                "x": 770,
                "y": 40
              }
            ]
          },
          {
            "id": "ppz6eyji3",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "xcte0jhk",
              "service": "cold"
            },
            "b": {
              "node": "nwwu18fk"
            },
            "route": [
              {
                "k": "w",
                "wall": "w9mt8edy",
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
            ],
            "bends": [
              {
                "x": 580,
                "y": 460
              }
            ]
          },
          {
            "id": "ppf6dr2yp",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "ni02nyda"
            },
            "b": {
              "marker": "pmco96qkb"
            },
            "route": [
              {
                "k": "w",
                "wall": "w9mt8edy",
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
            "id": "ppnv8lbhk",
            "service": "cold",
            "material": "pex",
            "dn": 25,
            "a": {
              "fixture": "x5sb3ksb",
              "service": "cold"
            },
            "b": {
              "node": "n0m4yz4e"
            },
            "route": [
              {
                "k": "w",
                "wall": "w5md6jx1",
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
              }
            ]
          },
          {
            "id": "pp8wpfr30",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "nwwu18fk"
            },
            "b": {
              "node": "ni02nyda"
            },
            "route": [
              {
                "k": "w",
                "wall": "w9mt8edy",
                "p": [
                  [
                    100,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 580,
                "y": 460
              }
            ]
          },
          {
            "id": "pp7i0qkkv",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "x7o55yej",
              "service": "cold"
            },
            "b": {
              "node": "nkg6v49r"
            },
            "route": [
              {
                "k": "w",
                "wall": "wbkulas5",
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
              }
            ]
          },
          {
            "id": "pppm2q9bo",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "n39r4ckr"
            },
            "b": {
              "node": "ni02nyda"
            },
            "route": [
              {
                "k": "w",
                "wall": "w5md6jx1",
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
                "wall": "w9mt8edy",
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
            "id": "ppis6yijt",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "x3zlklaw",
              "service": "cold"
            },
            "b": {
              "node": "n39r4ckr"
            },
            "route": [
              {
                "k": "w",
                "wall": "wym0fmlw",
                "p": [
                  [
                    500,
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
                "wall": "w5md6jx1",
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
                "wall": "wym0fmlw",
                "p": [
                  [
                    340,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5md6jx1",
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
                "y": 518
              },
              {
                "x": 820,
                "y": 360
              },
              {
                "x": 730,
                "y": 360
              }
            ]
          },
          {
            "id": "ppeo9d8vv",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "node": "nkg6v49r"
            },
            "b": {
              "node": "nwwu18fk"
            },
            "route": [
              {
                "k": "w",
                "wall": "wbkulas5",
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
                "wall": "w9mt8edy",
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
                "wall": "wbkulas5",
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
                "wall": "w9mt8edy",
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
                "wall": "w9mt8edy",
                "p": [
                  [
                    150,
                    0
                  ],
                  [
                    150,
                    400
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
            "id": "pp5ppk7v4",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xs62gplo",
              "service": "cold"
            },
            "b": {
              "node": "nkg6v49r"
            },
            "route": [
              {
                "k": "w",
                "wall": "wbkulas5",
                "p": [
                  [
                    90,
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
                "x": 730,
                "y": 680
              },
              {
                "x": 640,
                "y": 680
              }
            ]
          },
          {
            "id": "pp2vsph0k",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "n0m4yz4e"
            },
            "b": {
              "node": "n39r4ckr"
            },
            "route": [
              {
                "k": "w",
                "wall": "w5md6jx1",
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
                "y": 360
              },
              {
                "x": 730,
                "y": 360
              }
            ]
          },
          {
            "id": "pp3nrsneq",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xrv777ct",
              "service": "cold"
            },
            "b": {
              "node": "n0r2i5yb"
            },
            "route": [
              {
                "k": "w",
                "wall": "wt6dhpy5",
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
                    70
                  ],
                  [
                    640,
                    70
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
                "y": 70
              },
              {
                "x": 640,
                "y": 70
              }
            ]
          },
          {
            "id": "pp2mzill2",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "node": "n0r2i5yb"
            },
            "b": {
              "node": "n0m4yz4e"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    640,
                    70
                  ],
                  [
                    620,
                    70
                  ],
                  [
                    620,
                    360
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5md6jx1",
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
                "y": 70
              },
              {
                "x": 620,
                "y": 70
              },
              {
                "x": 620,
                "y": 360
              },
              {
                "x": 750,
                "y": 360
              }
            ]
          },
          {
            "id": "ppvkd429g",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xxe0mze9",
              "service": "cold"
            },
            "b": {
              "node": "n0r2i5yb"
            },
            "route": [
              {
                "k": "w",
                "wall": "wt6dhpy5",
                "p": [
                  [
                    730,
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
                    70
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 750,
                "y": 28.7
              },
              {
                "x": 750,
                "y": 20
              },
              {
                "x": 640,
                "y": 20
              },
              {
                "x": 640,
                "y": 70
              }
            ]
          },
          {
            "id": "pppk65eph",
            "service": "hot",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "xcte0jhk",
              "service": "hot"
            },
            "b": {
              "node": "nr51y9i6"
            },
            "route": [
              {
                "k": "w",
                "wall": "w9mt8edy",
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
              }
            ]
          },
          {
            "id": "pp39l5xla",
            "service": "hot",
            "material": "pex",
            "dn": 25,
            "a": {
              "fixture": "x5sb3ksb",
              "service": "hot"
            },
            "b": {
              "node": "nn3l6x8w"
            },
            "route": [
              {
                "k": "w",
                "wall": "w5md6jx1",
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
            "id": "pptlbegxl",
            "service": "hot",
            "material": "pex",
            "dn": 25,
            "a": {
              "node": "nr51y9i6"
            },
            "b": {
              "marker": "pmco96qkb"
            },
            "route": [
              {
                "k": "w",
                "wall": "w9mt8edy",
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
                "y": 480
              },
              {
                "x": 580,
                "y": 410
              }
            ]
          },
          {
            "id": "pp9jn8ydh",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "x7o55yej",
              "service": "hot"
            },
            "b": {
              "node": "nr51y9i6"
            },
            "route": [
              {
                "k": "w",
                "wall": "wbkulas5",
                "p": [
                  [
                    160,
                    600
                  ],
                  [
                    160,
                    0
                  ],
                  [
                    230,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    590,
                    680
                  ],
                  [
                    590,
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
                "wall": "w9mt8edy",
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
                "x": 590,
                "y": 680
              },
              {
                "x": 590,
                "y": 480
              },
              {
                "x": 580,
                "y": 480
              }
            ]
          },
          {
            "id": "pp23lf41x",
            "service": "hot",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "nn3l6x8w"
            },
            "b": {
              "marker": "pmco96qkb"
            },
            "route": [
              {
                "k": "w",
                "wall": "w5md6jx1",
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
                "wall": "w9mt8edy",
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
            "id": "ppaz6zhld",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xrv777ct",
              "service": "hot"
            },
            "b": {
              "node": "nn3l6x8w"
            },
            "route": [
              {
                "k": "w",
                "wall": "wt6dhpy5",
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
                "wall": "w5md6jx1",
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
            "id": "ppbc6guwg",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xkkvkaaq",
              "service": "heat"
            },
            "b": {
              "marker": "pmco96qkb"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wr8gu05i",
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
                    400,
                    450
                  ],
                  [
                    570,
                    450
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
                "wall": "w9mt8edy",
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
                "y": 453
              },
              {
                "x": 400,
                "y": 450
              },
              {
                "x": 570,
                "y": 450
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
            "id": "ppvzq7xu2",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "fixture": "xqwav7hg",
              "service": "heat"
            },
            "b": {
              "node": "n6962zhj"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wr8gu05i",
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
                "y": 467.5
              },
              {
                "x": 400,
                "y": 470
              }
            ]
          },
          {
            "id": "pphuhytx0",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "fixture": "xt839157",
              "service": "heat"
            },
            "b": {
              "node": "nxuxszvf"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wr8gu05i",
                "p": [
                  [
                    120,
                    0
                  ],
                  [
                    120,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 400,
                "y": 482.5
              },
              {
                "x": 400,
                "y": 480
              }
            ]
          },
          {
            "id": "pplc2o9yc",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "ne38f3h1"
            },
            "b": {
              "marker": "pmco96qkb"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wr8gu05i",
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
                "wall": "w9mt8edy",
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
            "id": "ppjwisr3w",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xi97mvxn",
              "service": "heat"
            },
            "b": {
              "node": "ne38f3h1"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wr8gu05i",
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
                "y": 507
              },
              {
                "x": 400,
                "y": 470
              }
            ]
          },
          {
            "id": "ppw0xirag",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xzfm6n1k",
              "service": "heat"
            },
            "b": {
              "node": "niitnk9e"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wym0fmlw",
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
              }
            ]
          },
          {
            "id": "ppo877l09",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xbyi9jnq",
              "service": "heat"
            },
            "b": {
              "node": "nvzplb78"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wym0fmlw",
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
                "wall": "w5md6jx1",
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
              }
            ]
          },
          {
            "id": "ppgjtsl8s",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nvzplb78"
            },
            "b": {
              "marker": "pmco96qkb"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w5md6jx1",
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
                "wall": "w9mt8edy",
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
                "y": 360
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
            "id": "pp9w97e9l",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x19pp6o7",
              "service": "heat"
            },
            "b": {
              "node": "nvzplb78"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wym0fmlw",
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
                "wall": "w5md6jx1",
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
              }
            ]
          },
          {
            "id": "pprz68bp2",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "niitnk9e"
            },
            "b": {
              "marker": "pmco96qkb"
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
                "wall": "w9mt8edy",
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
                "y": 430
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
            "id": "ppkpb2weh",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x6bc4znn",
              "service": "heat"
            },
            "b": {
              "node": "niitnk9e"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wym0fmlw",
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
              }
            ]
          },
          {
            "id": "pple3a7s6",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "nxuxszvf"
            },
            "b": {
              "marker": "pmco96qkb"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wr8gu05i",
                "p": [
                  [
                    120,
                    100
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
                    400,
                    480
                  ],
                  [
                    570,
                    480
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
                "wall": "w9mt8edy",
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
                "y": 480
              },
              {
                "x": 570,
                "y": 480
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
            "id": "pp0la879f",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xedvt66k",
              "service": "heat"
            },
            "b": {
              "node": "n6qlqwbg"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wpuyol65",
                "p": [
                  [
                    180,
                    100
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
              }
            ]
          },
          {
            "id": "pp0zkzdyy",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "n6962zhj"
            },
            "b": {
              "node": "ne38f3h1"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wr8gu05i",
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
                "y": 470
              }
            ]
          },
          {
            "id": "ppuqe21iw",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xb6skihu",
              "service": "heat"
            },
            "b": {
              "node": "n3vk1u67"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wpuyol65",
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
                "wall": "w5md6jx1",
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
              }
            ]
          },
          {
            "id": "ppfxcqndv",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n3vk1u67"
            },
            "b": {
              "node": "n6962zhj"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w5md6jx1",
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
                "wall": "wr8gu05i",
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
                "y": 360
              },
              {
                "x": 170,
                "y": 470
              },
              {
                "x": 400,
                "y": 470
              }
            ]
          },
          {
            "id": "ppzl0o6yh",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xcit2xm1",
              "service": "heat"
            },
            "b": {
              "node": "n3vk1u67"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wpuyol65",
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
                "wall": "w5md6jx1",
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
              }
            ]
          },
          {
            "id": "ppiw77bsh",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n6qlqwbg"
            },
            "b": {
              "node": "nxuxszvf"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wpuyol65",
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
                    400,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wr8gu05i",
                "p": [
                  [
                    140,
                    0
                  ],
                  [
                    140,
                    100
                  ],
                  [
                    120,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 20,
                "y": 500
              },
              {
                "x": 400,
                "y": 500
              },
              {
                "x": 400,
                "y": 480
              }
            ]
          },
          {
            "id": "ppw26q6qa",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xfcuvy9v",
              "service": "heat"
            },
            "b": {
              "node": "n6qlqwbg"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wpuyol65",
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
                    10,
                    170
                  ],
                  [
                    10,
                    500
                  ],
                  [
                    20,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wpuyol65",
                "p": [
                  [
                    180,
                    0
                  ],
                  [
                    180,
                    100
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
                "x": 10,
                "y": 170
              },
              {
                "x": 10,
                "y": 500
              },
              {
                "x": 20,
                "y": 500
              }
            ]
          }
        ],
        "markers": [
          {
            "id": "pmco96qkb",
            "panelId": "wpzxouy0f",
            "x": 572,
            "y": 410
          }
        ]
      },
      "suggestions": [
        {
          "id": "smxf5heo6026z",
          "key": "ojhuwpui:sockets",
          "kind": "power",
          "x": 450,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 2,
          "label": "Sofa 1: socket",
          "note": "beside the sofa",
          "object": "ojhuwpui",
          "need": "sockets",
          "wall": "wt6dhpy5",
          "status": "accepted",
          "made": {
            "point": "p8irz51p"
          }
        },
        {
          "id": "smxf5heo613p6",
          "key": "orlyh08w:tv-power",
          "kind": "power",
          "x": 150,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1000,
          "count": 3,
          "label": "TV 1: socket",
          "note": "behind the TV",
          "object": "orlyh08w",
          "need": "tv-power",
          "wall": "w5md6jx1",
          "status": "accepted",
          "made": {
            "point": "p0mzfcrk"
          }
        },
        {
          "id": "smxf5heo62m3x",
          "key": "orlyh08w:tv-net",
          "kind": "network",
          "x": 165,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1000,
          "count": 1,
          "label": "TV 1: network outlet",
          "note": "TV / media network",
          "object": "orlyh08w",
          "need": "tv-net",
          "wall": "w5md6jx1",
          "status": "accepted",
          "made": {
            "point": "pc7ca3bc"
          }
        },
        {
          "id": "smxf5heo63bcd",
          "key": "orlyh08w:tv-coax",
          "kind": "coax",
          "x": 135,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1000,
          "count": 1,
          "label": "TV 1: tv outlet",
          "note": "aerial",
          "object": "orlyh08w",
          "need": "tv-coax",
          "wall": "w5md6jx1",
          "status": "accepted",
          "made": {
            "point": "p8shs3lt"
          }
        },
        {
          "id": "smxf5heo643h4",
          "key": "orlyh08w:unit-power",
          "kind": "power",
          "x": 90,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 300,
          "count": 1,
          "label": "TV 1: socket",
          "note": "for the media devices in the unit",
          "object": "orlyh08w",
          "need": "unit-power",
          "wall": "w5md6jx1",
          "status": "accepted",
          "made": {
            "point": "pohxahmh"
          }
        },
        {
          "id": "smxf5heo65ipj",
          "key": "oytehil8:rad-flow",
          "kind": "heat",
          "x": 27.5,
          "y": 175,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 1: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oytehil8",
          "need": "rad-flow",
          "wall": "wpuyol65",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xfcuvy9v"
            ]
          }
        },
        {
          "id": "smxf5heo66wsu",
          "key": "oytehil8:rad-return",
          "kind": "heat",
          "x": 27.5,
          "y": 265,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 1: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oytehil8",
          "need": "rad-return",
          "wall": "wpuyol65",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xb6skihu"
            ]
          }
        },
        {
          "id": "smxf5heo67oly",
          "key": "oe3uokem:lamp-power",
          "kind": "power",
          "x": 27.5,
          "y": 330,
          "nx": 1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Floor 1: socket",
          "note": "beside the lamp",
          "object": "oe3uokem",
          "need": "lamp-power",
          "wall": "wpuyol65",
          "status": "accepted",
          "made": {
            "point": "p23hu646"
          }
        },
        {
          "id": "smxf5heo68666",
          "key": "ot04k3qy:fridge-power",
          "kind": "power",
          "x": 555,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 400,
          "count": 1,
          "label": "Fridge-freez 1: socket",
          "note": "fridge socket (never switched off)",
          "object": "ot04k3qy",
          "need": "fridge-power",
          "wall": "wt6dhpy5",
          "status": "accepted",
          "made": {
            "point": "pu8z6sn9"
          }
        },
        {
          "id": "smxf5heo69zq3",
          "key": "outyb203:sink-cold",
          "kind": "cold",
          "x": 618,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 550,
          "count": 1,
          "label": "Kitchen 1: cold water",
          "note": "tap, cold - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "outyb203",
          "need": "sink-cold",
          "wall": "wt6dhpy5",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xrv777ct"
            ]
          }
        },
        {
          "id": "smxf5heo6a94g",
          "key": "outyb203:sink-hot",
          "kind": "hot",
          "x": 603,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 550,
          "count": 1,
          "label": "Kitchen 1: hot water",
          "note": "tap, hot - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "outyb203",
          "need": "sink-hot",
          "wall": "wt6dhpy5",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xrv777ct"
            ]
          }
        },
        {
          "id": "smxf5heo6buqu",
          "key": "outyb203:sink-waste",
          "kind": "waste",
          "x": 610.5,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 450,
          "count": 1,
          "label": "Kitchen 1: waste",
          "note": "trap - fitting: waste socket (push-fit), Ø50",
          "object": "outyb203",
          "need": "sink-waste",
          "wall": "wt6dhpy5",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xkiel7u3"
            ]
          }
        },
        {
          "id": "smxf5heo6cb5g",
          "key": "outyb203:counter-power",
          "kind": "power",
          "x": 604,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 2,
          "label": "Kitchen 1: socket",
          "note": "worktop sockets",
          "object": "outyb203",
          "need": "counter-power",
          "wall": "wt6dhpy5",
          "status": "accepted",
          "made": {
            "point": "p0mxpuw8"
          }
        },
        {
          "id": "smxf5heo6dxaw",
          "key": "olzl9t34:dw-power",
          "kind": "power",
          "x": 758,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: socket",
          "note": "beside the dishwasher",
          "object": "olzl9t34",
          "need": "dw-power",
          "wall": "wt6dhpy5",
          "status": "accepted",
          "made": {
            "point": "pqx8lwi3"
          }
        },
        {
          "id": "smxf5heo6ewpu",
          "key": "olzl9t34:dw-cold",
          "kind": "cold",
          "x": 758,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: cold water",
          "note": "water inlet - fitting: wall elbow (female) G 3/4\", Ø16",
          "object": "olzl9t34",
          "need": "dw-cold",
          "wall": "wt6dhpy5",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xxe0mze9"
            ]
          }
        },
        {
          "id": "smxf5heo6f6id",
          "key": "olzl9t34:dw-waste",
          "kind": "waste",
          "x": 758,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: waste",
          "note": "drain hose connection - fitting: waste spigot for the hose connector, Ø40",
          "object": "olzl9t34",
          "need": "dw-waste",
          "wall": "wt6dhpy5",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xjoxxxpv"
            ]
          }
        },
        {
          "id": "smxf5heo6g07h",
          "key": "ou4akj6c:hob-power",
          "kind": "power",
          "x": 780,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 600,
          "count": 1,
          "label": "Hob 1: socket",
          "note": "cooker connection (three phase hobs: 5 x 2.5 mm²), behind the hob",
          "object": "ou4akj6c",
          "need": "hob-power",
          "wall": "wt6dhpy5",
          "status": "accepted",
          "made": {
            "point": "pacyimhl"
          }
        },
        {
          "id": "smxf5heo6hgj2",
          "key": "o7oxt0o3:table-power",
          "kind": "power",
          "x": 812.5,
          "y": 204.99999999999997,
          "nx": -1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Dining 1: socket",
          "note": "floor or wall point for the table",
          "object": "o7oxt0o3",
          "need": "table-power",
          "wall": "wym0fmlw",
          "status": "accepted",
          "made": {
            "point": "p248n9w4"
          }
        },
        {
          "id": "smxf5heo6ilhv",
          "key": "omb38j16:rad-flow",
          "kind": "heat",
          "x": 812.5,
          "y": 226,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 2: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "omb38j16",
          "need": "rad-flow",
          "wall": "wym0fmlw",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xbyi9jnq"
            ]
          }
        },
        {
          "id": "smxf5heo6jz78",
          "key": "omb38j16:rad-return",
          "kind": "heat",
          "x": 812.5,
          "y": 154,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 2: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "omb38j16",
          "need": "rad-return",
          "wall": "wym0fmlw",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x6bc4znn"
            ]
          }
        },
        {
          "id": "smxf5heo6kkd9",
          "key": "o2hwxwhd:pendant-point",
          "kind": "light",
          "x": 700,
          "y": 240,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Pendant 1: light",
          "note": "ceiling light point",
          "object": "o2hwxwhd",
          "need": "pendant-point",
          "status": "accepted",
          "made": {
            "point": "pbw8mver"
          }
        },
        {
          "id": "smxf5heo6l6y0",
          "key": "or5wzsgh:sockets",
          "kind": "power",
          "x": 53,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 2,
          "label": "Nightstand 1: socket",
          "note": "bedside sockets",
          "object": "or5wzsgh",
          "need": "sockets",
          "wall": "w5md6jx1",
          "status": "accepted",
          "made": {
            "point": "p4l6cmxm"
          }
        },
        {
          "id": "smxf5heo6mrt8",
          "key": "or5wzsgh:switch",
          "kind": "switch",
          "x": 53,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Nightstand 1: light switch",
          "note": "light switch within reach of the bed",
          "object": "or5wzsgh",
          "need": "switch",
          "wall": "w5md6jx1",
          "status": "accepted",
          "made": {
            "point": "pwcn50rb"
          }
        },
        {
          "id": "smxf5heo6nu9t",
          "key": "or5wzsgh:usb",
          "kind": "network",
          "x": 53,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Nightstand 1: network outlet",
          "note": "optional data point for a bedside hub",
          "object": "or5wzsgh",
          "need": "usb",
          "wall": "w5md6jx1",
          "status": "accepted",
          "made": {
            "point": "pvi7ixba"
          }
        },
        {
          "id": "smxf5heo6ogtl",
          "key": "oo9vln36:sockets",
          "kind": "power",
          "x": 258,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 2,
          "label": "Nightstand 2: socket",
          "note": "bedside sockets",
          "object": "oo9vln36",
          "need": "sockets",
          "wall": "w5md6jx1",
          "status": "accepted",
          "made": {
            "point": "pyyc85gt"
          }
        },
        {
          "id": "smxf5heo6pjqh",
          "key": "oo9vln36:switch",
          "kind": "switch",
          "x": 258,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Nightstand 2: light switch",
          "note": "light switch within reach of the bed",
          "object": "oo9vln36",
          "need": "switch",
          "wall": "w5md6jx1",
          "status": "accepted",
          "made": {
            "point": "pb9kv7s9"
          }
        },
        {
          "id": "smxf5heo6q0iz",
          "key": "oo9vln36:usb",
          "kind": "network",
          "x": 258,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Nightstand 2: network outlet",
          "note": "optional data point for a bedside hub",
          "object": "oo9vln36",
          "need": "usb",
          "wall": "w5md6jx1",
          "status": "accepted",
          "made": {
            "point": "p6cd033e"
          }
        },
        {
          "id": "smxf5heo6rllm",
          "key": "oqxgr5fu:rad-flow",
          "kind": "heat",
          "x": 27.5,
          "y": 505,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 3: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oqxgr5fu",
          "need": "rad-flow",
          "wall": "wpuyol65",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xedvt66k"
            ]
          }
        },
        {
          "id": "smxf5heo6sljq",
          "key": "oqxgr5fu:rad-return",
          "kind": "heat",
          "x": 27.5,
          "y": 595,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 3: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oqxgr5fu",
          "need": "rad-return",
          "wall": "wpuyol65",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xcit2xm1"
            ]
          }
        },
        {
          "id": "smxf5heo6ta4r",
          "key": "oal5vb1p:bath-cold",
          "kind": "cold",
          "x": 752.5,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Bath 1: cold water",
          "note": "bath tap, cold - fitting: wall elbow for the mixer eccentrics (female) G 3/4\", Ø20",
          "object": "oal5vb1p",
          "need": "bath-cold",
          "wall": "w5md6jx1",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x5sb3ksb"
            ]
          }
        },
        {
          "id": "smxf5heo6ua1j",
          "key": "oal5vb1p:bath-hot",
          "kind": "hot",
          "x": 737.5,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Bath 1: hot water",
          "note": "bath tap, hot - fitting: wall elbow for the mixer eccentrics (female) G 3/4\", Ø20",
          "object": "oal5vb1p",
          "need": "bath-hot",
          "wall": "w5md6jx1",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x5sb3ksb"
            ]
          }
        },
        {
          "id": "smxf5heo6vw2s",
          "key": "oal5vb1p:bath-waste",
          "kind": "waste",
          "x": 745,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 120,
          "count": 1,
          "label": "Bath 1: waste",
          "note": "waste and overflow - fitting: waste socket (push-fit), Ø50",
          "object": "oal5vb1p",
          "need": "bath-waste",
          "wall": "w5md6jx1",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xqanoi7n"
            ]
          }
        },
        {
          "id": "smxf5heo6we87",
          "key": "or6rmqfd:wm-power",
          "kind": "power",
          "x": 812.5,
          "y": 528,
          "nx": -1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Washing 1: socket",
          "note": "beside the washing machine",
          "object": "or6rmqfd",
          "need": "wm-power",
          "wall": "wym0fmlw",
          "status": "accepted",
          "made": {
            "point": "p9yo0yrl"
          }
        },
        {
          "id": "smxf5heo6xhar",
          "key": "or6rmqfd:wm-cold",
          "kind": "cold",
          "x": 812.5,
          "y": 528,
          "nx": -1,
          "ny": 0,
          "heightMm": 600,
          "count": 1,
          "label": "Washing 1: cold water",
          "note": "water inlet tap - fitting: wall elbow (female) G 3/4\", Ø16",
          "object": "or6rmqfd",
          "need": "wm-cold",
          "wall": "wym0fmlw",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x3zlklaw"
            ]
          }
        },
        {
          "id": "smxf5heo6yedh",
          "key": "or6rmqfd:wm-waste",
          "kind": "waste",
          "x": 812.5,
          "y": 528,
          "nx": -1,
          "ny": 0,
          "heightMm": 600,
          "count": 1,
          "label": "Washing 1: waste",
          "note": "standpipe / drain - fitting: waste spigot for the hose connector, Ø50",
          "object": "or6rmqfd",
          "need": "wm-waste",
          "wall": "wym0fmlw",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xmgwjg20"
            ]
          }
        },
        {
          "id": "smxf5heo6z788",
          "key": "ozoyiydb:wb-cold",
          "kind": "cold",
          "x": 642.5,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 550,
          "count": 1,
          "label": "Wash 1: cold water",
          "note": "basin tap, cold - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "ozoyiydb",
          "need": "wb-cold",
          "wall": "wbkulas5",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x7o55yej"
            ]
          }
        },
        {
          "id": "smxf5heo610gad",
          "key": "ozoyiydb:wb-hot",
          "kind": "hot",
          "x": 657.5,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 550,
          "count": 1,
          "label": "Wash 1: hot water",
          "note": "basin tap, hot - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "ozoyiydb",
          "need": "wb-hot",
          "wall": "wbkulas5",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x7o55yej"
            ]
          }
        },
        {
          "id": "smxf5heo611zyx",
          "key": "ozoyiydb:wb-waste",
          "kind": "waste",
          "x": 650,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 500,
          "count": 1,
          "label": "Wash 1: waste",
          "note": "trap - fitting: waste socket (push-fit), Ø40",
          "object": "ozoyiydb",
          "need": "wb-waste",
          "wall": "wbkulas5",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xf1gk50b"
            ]
          }
        },
        {
          "id": "smxf5heo612hob",
          "key": "ozoyiydb:wb-power",
          "kind": "power",
          "x": 595,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Wash 1: socket",
          "note": "shaver / hair dryer socket (not within 0.6 m of the basin)",
          "object": "ozoyiydb",
          "need": "wb-power",
          "wall": "wbkulas5",
          "status": "accepted",
          "made": {
            "point": "php5ut0o"
          }
        },
        {
          "id": "smxf5heo6130jw",
          "key": "ozoyiydb:wb-light",
          "kind": "light",
          "x": 650,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1900,
          "count": 1,
          "label": "Wash 1: light",
          "note": "mirror light",
          "object": "ozoyiydb",
          "need": "wb-light",
          "wall": "wbkulas5",
          "status": "accepted",
          "made": {
            "point": "p55emloy"
          }
        },
        {
          "id": "smxf5heo614drn",
          "key": "o1ew07w2:wc-cold",
          "kind": "cold",
          "x": 719,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 250,
          "count": 1,
          "label": "WC 1: cold water",
          "note": "angle valve for the cistern - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "o1ew07w2",
          "need": "wc-cold",
          "wall": "wbkulas5",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xs62gplo"
            ]
          }
        },
        {
          "id": "smxf5heo615t2s",
          "key": "o1ew07w2:wc-waste",
          "kind": "waste",
          "x": 719,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 180,
          "count": 1,
          "label": "WC 1: waste",
          "note": "110 mm outlet to the wall or floor - fitting: waste socket (push-fit), for the wc outlet, Ø110",
          "object": "o1ew07w2",
          "need": "wc-waste",
          "wall": "wbkulas5",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xuumdver"
            ]
          }
        },
        {
          "id": "smxf5heo6165dv",
          "key": "osdpp3ve:tow-flow",
          "kind": "heat",
          "x": 812.5,
          "y": 585,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Towel 1: heating water",
          "note": "towel radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "osdpp3ve",
          "need": "tow-flow",
          "wall": "wym0fmlw",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x19pp6o7"
            ]
          }
        },
        {
          "id": "smxf5heo6174vx",
          "key": "osdpp3ve:tow-return",
          "kind": "heat",
          "x": 812.5,
          "y": 545,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Towel 1: heating water",
          "note": "towel radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "osdpp3ve",
          "need": "tow-return",
          "wall": "wym0fmlw",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xzfm6n1k"
            ]
          }
        },
        {
          "id": "smxf5heo6188du",
          "key": "ogbqw7ho:rad-flow",
          "kind": "heat",
          "x": 405,
          "y": 453,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 4: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "ogbqw7ho",
          "need": "rad-flow",
          "wall": "wr8gu05i",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xkkvkaaq"
            ]
          }
        },
        {
          "id": "smxf5heo619wf2",
          "key": "ogbqw7ho:rad-return",
          "kind": "heat",
          "x": 405,
          "y": 507,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 4: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "ogbqw7ho",
          "need": "rad-return",
          "wall": "wr8gu05i",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xi97mvxn"
            ]
          }
        },
        {
          "id": "smxf5heo61a5hj",
          "key": "o1zpvwlw:dh-power",
          "kind": "power",
          "x": 562.5,
          "y": 475,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "District 1: socket",
          "note": "controller and meter supply",
          "object": "o1zpvwlw",
          "need": "dh-power",
          "status": "accepted",
          "made": {
            "point": "pveykkhv"
          }
        },
        {
          "id": "smxf5heo61bnwj",
          "key": "o1zpvwlw:dh-flow",
          "kind": "heat",
          "x": 405,
          "y": 475,
          "nx": 1,
          "ny": 0,
          "heightMm": 0,
          "count": 1,
          "label": "District 1: heating water",
          "note": "heating flow - fitting: male nipple G 1\", Ø25",
          "object": "o1zpvwlw",
          "need": "dh-flow",
          "wall": "wr8gu05i",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xt839157"
            ]
          }
        },
        {
          "id": "smxf5heo61c5h5",
          "key": "o1zpvwlw:dh-return",
          "kind": "heat",
          "x": 405,
          "y": 475,
          "nx": 1,
          "ny": 0,
          "heightMm": 0,
          "count": 1,
          "label": "District 1: heating water",
          "note": "heating return - fitting: male nipple G 1\", Ø25",
          "object": "o1zpvwlw",
          "need": "dh-return",
          "wall": "wr8gu05i",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xqwav7hg"
            ]
          }
        },
        {
          "id": "smxf5heo61d283",
          "key": "ocbmkwp0:wh-cold",
          "kind": "cold",
          "x": 585,
          "y": 460.5,
          "nx": 1,
          "ny": 0,
          "heightMm": 120,
          "count": 1,
          "label": "Water 1: cold water",
          "note": "cold in, with safety group - fitting: male nipple G 3/4\", Ø20",
          "object": "ocbmkwp0",
          "need": "wh-cold",
          "wall": "w9mt8edy",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xcte0jhk"
            ]
          }
        },
        {
          "id": "smxf5heo61ekpa",
          "key": "ocbmkwp0:wh-hot",
          "kind": "hot",
          "x": 585,
          "y": 475.5,
          "nx": 1,
          "ny": 0,
          "heightMm": 120,
          "count": 1,
          "label": "Water 1: hot water",
          "note": "hot out - fitting: male nipple G 3/4\", Ø20",
          "object": "ocbmkwp0",
          "need": "wh-hot",
          "wall": "w9mt8edy",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xcte0jhk"
            ]
          }
        },
        {
          "id": "smxf5heo61fsdy",
          "key": "ocbmkwp0:wh-power",
          "kind": "power",
          "x": 585,
          "y": 468,
          "nx": 1,
          "ny": 0,
          "heightMm": 400,
          "count": 1,
          "label": "Water 1: socket",
          "note": "heater supply",
          "object": "ocbmkwp0",
          "need": "wh-power",
          "wall": "w9mt8edy",
          "status": "accepted",
          "made": {
            "point": "p69t2rac"
          }
        },
        {
          "id": "smxf5heo61gghl",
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
            "point": "ppd8dow9"
          }
        },
        {
          "id": "smxf5heo61horm",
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
            "point": "p068bemd"
          }
        },
        {
          "id": "smxf5heo61itsc",
          "key": "room:r20,20|20,360|400,360|500,20|500,360:switch:osixdvyo",
          "kind": "switch",
          "x": 395,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Living room: light switch",
          "note": "at the door, on the latch side",
          "wall": "w5md6jx1",
          "status": "accepted",
          "made": {
            "point": "pmk0ytsz"
          }
        },
        {
          "id": "smxf5heo61jvt4",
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
          "wall": "wt6dhpy5",
          "status": "accepted",
          "made": {
            "point": "pf9xqrpa"
          }
        },
        {
          "id": "smxf5heo61kz1a",
          "key": "room:r500,20|500,360|580,360|820,20|820,360:switch:oqn0kec5",
          "kind": "switch",
          "x": 595,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Kitchen: light switch",
          "note": "at the door, on the latch side",
          "wall": "w5md6jx1",
          "status": "accepted",
          "made": {
            "point": "pcdhc1ds"
          }
        },
        {
          "id": "smxf5heo61lxr0",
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
          "wall": "wym0fmlw",
          "status": "accepted",
          "made": {
            "point": "pkx51tun"
          }
        },
        {
          "id": "smxf5heo61mr8f",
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
            "point": "p6letf96"
          }
        },
        {
          "id": "smxf5heo61nyiu",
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
            "point": "pc7jtgfa"
          }
        },
        {
          "id": "smxf5heo61oncp",
          "key": "room:r20,360|20,680|400,360|400,680:switch:oxhsftgy",
          "kind": "switch",
          "x": 395,
          "y": 625,
          "nx": -1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Bedroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "wr8gu05i",
          "status": "accepted",
          "made": {
            "point": "pagv63ut"
          }
        },
        {
          "id": "smxf5heo61ptr7",
          "key": "room:r20,360|20,680|400,360|400,680:switch:osixdvyo",
          "kind": "switch",
          "x": 395,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Bedroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "w5md6jx1",
          "status": "accepted",
          "made": {
            "point": "pkvv7lku"
          }
        },
        {
          "id": "smxf5heo61qg31",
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
          "wall": "wbkulas5",
          "status": "accepted",
          "made": {
            "point": "pmyocp5u"
          }
        },
        {
          "id": "smxf5heo61rwhc",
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
          "wall": "wpuyol65",
          "status": "accepted",
          "made": {
            "point": "p3zhciq9"
          }
        },
        {
          "id": "smxf5heo61sp37",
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
            "point": "pmcyk20w"
          }
        },
        {
          "id": "smxf5heo61tupi",
          "key": "room:r400,360|400,680|500,360|580,360|580,680:switch:ouvbq9u0",
          "kind": "switch",
          "x": 550,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "wbkulas5",
          "status": "accepted",
          "made": {
            "point": "p3yc8zqu"
          }
        },
        {
          "id": "smxf5heo61ul1y",
          "key": "room:r400,360|400,680|500,360|580,360|580,680:switch:oxhsftgy",
          "kind": "switch",
          "x": 405,
          "y": 625,
          "nx": 1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "wr8gu05i",
          "status": "accepted",
          "made": {
            "point": "pq4g4bxv"
          }
        },
        {
          "id": "smxf5heo61vgy7",
          "key": "room:r400,360|400,680|500,360|580,360|580,680:switch:opv2nulq",
          "kind": "switch",
          "x": 575,
          "y": 520,
          "nx": -1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "w9mt8edy",
          "status": "accepted",
          "made": {
            "point": "peq3vwq0"
          }
        },
        {
          "id": "smxf5heo61w8ot",
          "key": "room:r580,360|580,680|820,360|820,680:switch:opv2nulq",
          "kind": "switch",
          "x": 585,
          "y": 520,
          "nx": 1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Bathroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "w9mt8edy",
          "status": "accepted",
          "made": {
            "point": "pcvytoga"
          }
        },
        {
          "id": "smxf5heo61x0st",
          "key": "room:r580,360|580,680|820,360|820,680:switch:oqn0kec5",
          "kind": "switch",
          "x": 595,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Bathroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "w5md6jx1",
          "status": "accepted",
          "made": {
            "point": "pscowgf1"
          }
        }
      ]
    }
  ],
  "plumbingPanels": [
    {
      "id": "wpzxouy0f",
      "name": "Water panel",
      "code": "WP1",
      "floor": "3rd floor",
      "room": "Hall",
      "devices": [
        {
          "id": "dpoy8tbg",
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
            "pipe": "ppf6dr2yp"
          },
          "rot": 180
        },
        {
          "id": "d7wdiynl",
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
            "pipe": "pptlbegxl"
          },
          "rot": 180
        },
        {
          "id": "d48goqks",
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
            "pipe": "pp23lf41x"
          },
          "rot": 180
        },
        {
          "id": "djokgyhy",
          "kind": "pipe-end",
          "x": 1650,
          "y": 820,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to RA9 radiator",
          "link": {
            "pipe": "ppbc6guwg"
          },
          "rot": 180
        },
        {
          "id": "dx3y1ehd",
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
            "pipe": "pplc2o9yc"
          },
          "rot": 180
        },
        {
          "id": "d33z64ym",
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
            "pipe": "ppgjtsl8s"
          },
          "rot": 180
        },
        {
          "id": "d43kpvn7",
          "kind": "pipe-end",
          "x": 1650,
          "y": 1080,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to branch (2 more)",
          "link": {
            "pipe": "pprz68bp2"
          },
          "rot": 180
        },
        {
          "id": "dz9u2quk",
          "kind": "pipe-end",
          "x": 1650,
          "y": 920,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to branch (2 more)",
          "link": {
            "pipe": "pple3a7s6"
          },
          "rot": 180
        },
        {
          "id": "dv43cvdz",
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
          "id": "dveek5ks",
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
          "id": "dwgy8voq",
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
          "id": "dr7v48uo",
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
          "id": "d3bxjk8a",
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
          "id": "dpt70tyq",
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
          "id": "dtln82n2",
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
          "id": "d2cjf5bn",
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
          "id": "dfd64rfs",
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
          "id": "d5pquh8n",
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
          "id": "dwu8tqah",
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
          "id": "drh4j9ho",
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
          "id": "ddhm7c8g",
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
          "id": "dq18hihq",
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
          "id": "da6ye7um",
          "kind": "manifold",
          "x": 700,
          "y": 800,
          "params": {
            "outlets": 3,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "flow": false
          },
          "on": true,
          "label": "Heating flow"
        },
        {
          "id": "d4csh0va",
          "kind": "manifold",
          "x": 700,
          "y": 1010,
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
          "id": "d2dfc0sq",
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
          "id": "dqjagsj5",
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
          "id": "dzrconzr",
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
          "id": "d34da6y3",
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
          "id": "dv2ga6s4",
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
          "id": "d55myk94",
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
          "id": "dz7ljpdn",
          "kind": "adapter",
          "x": 647,
          "y": 865,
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
          "id": "dehosxrf",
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
          "id": "d9pe0h9v",
          "kind": "adapter",
          "x": 647,
          "y": 1050,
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
          "id": "ds97vlc9",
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
          "id": "dhh7rinw",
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
          "id": "d65o63vh",
          "kind": "adapter",
          "x": 810,
          "y": 919,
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
          "id": "dxxt46wx",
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
        },
        {
          "id": "dxslkcke",
          "kind": "adapter",
          "x": 810,
          "y": 1079,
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
          "id": "wqq8kh8l0",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dwgy8voq",
            "port": "a"
          },
          "to": {
            "device": "dveek5ks",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq13awcca",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dwgy8voq",
            "port": "b"
          },
          "to": {
            "device": "dr7v48uo",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wqtfo87al",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3bxjk8a",
            "port": "a"
          },
          "to": {
            "device": "dr7v48uo",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq6dkx8g4",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dpt70tyq",
            "port": "a"
          },
          "to": {
            "device": "d3bxjk8a",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq2jod2h4",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dtln82n2",
            "port": "a"
          },
          "to": {
            "device": "dpt70tyq",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wql8uuvrl",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dtln82n2",
            "port": "b"
          },
          "to": {
            "device": "d2cjf5bn",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wq8vzrizm",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dfd64rfs",
            "port": "a"
          },
          "to": {
            "device": "d2cjf5bn",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqw95go8g",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dfd64rfs",
            "port": "b"
          },
          "to": {
            "device": "d5pquh8n",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wq7e1duzm",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dwu8tqah",
            "port": "a"
          },
          "to": {
            "device": "d5pquh8n",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqq9giagi",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dwu8tqah",
            "port": "b"
          },
          "to": {
            "device": "drh4j9ho",
            "port": "in"
          },
          "rigid": true
        },
        {
          "id": "wq4rd8zmy",
          "service": "cold",
          "material": "copper",
          "dn": 35,
          "from": {
            "device": "dv43cvdz",
            "port": "out"
          },
          "to": {
            "device": "dqjagsj5",
            "port": "a"
          }
        },
        {
          "id": "wq08ie2le",
          "service": "cold",
          "material": "pex-al",
          "dn": 25,
          "from": {
            "device": "dzrconzr",
            "port": "a"
          },
          "to": {
            "device": "dpoy8tbg",
            "port": "p"
          }
        },
        {
          "id": "wq9g3z4iu",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dq18hihq",
            "port": "in"
          },
          "to": {
            "device": "ddhm7c8g",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq2p9yvta",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "d34da6y3",
            "port": "a"
          },
          "to": {
            "device": "d7wdiynl",
            "port": "p"
          }
        },
        {
          "id": "wqh92tvb0",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "dv2ga6s4",
            "port": "a"
          },
          "to": {
            "device": "d48goqks",
            "port": "p"
          }
        },
        {
          "id": "wqi6nq8vm",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d55myk94",
            "port": "a"
          },
          "to": {
            "device": "dz7ljpdn",
            "port": "a"
          }
        },
        {
          "id": "wqaxjp386",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dehosxrf",
            "port": "a"
          },
          "to": {
            "device": "d9pe0h9v",
            "port": "a"
          }
        },
        {
          "id": "wq88nuq87",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "ds97vlc9",
            "port": "a"
          },
          "to": {
            "device": "djokgyhy",
            "port": "p"
          }
        },
        {
          "id": "wq5vbojoc",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dhh7rinw",
            "port": "a"
          },
          "to": {
            "device": "d33z64ym",
            "port": "p"
          }
        },
        {
          "id": "wqjhtzk7p",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d65o63vh",
            "port": "a"
          },
          "to": {
            "device": "dz9u2quk",
            "port": "p"
          }
        },
        {
          "id": "wq64r6n75",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dxxt46wx",
            "port": "a"
          },
          "to": {
            "device": "dx3y1ehd",
            "port": "p"
          }
        },
        {
          "id": "wq0ao7mjm",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dxslkcke",
            "port": "a"
          },
          "to": {
            "device": "d43kpvn7",
            "port": "p"
          }
        },
        {
          "id": "wq6711pv4",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dveek5ks",
            "port": "a"
          },
          "to": {
            "device": "dqjagsj5",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqujn4yhg",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "drh4j9ho",
            "port": "o1"
          },
          "to": {
            "device": "dzrconzr",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqwcpreic",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dq18hihq",
            "port": "o1"
          },
          "to": {
            "device": "d34da6y3",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqyd9hy1i",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dq18hihq",
            "port": "o2"
          },
          "to": {
            "device": "dv2ga6s4",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq5sa79u1",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d2dfc0sq",
            "port": "flow"
          },
          "to": {
            "device": "d55myk94",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqnv4i2r5",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "da6ye7um",
            "port": "in"
          },
          "to": {
            "device": "dz7ljpdn",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqtwvjx8x",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d2dfc0sq",
            "port": "return"
          },
          "to": {
            "device": "dehosxrf",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqlcy3z1g",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d4csh0va",
            "port": "in"
          },
          "to": {
            "device": "d9pe0h9v",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wquvg2m1c",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "da6ye7um",
            "port": "o1"
          },
          "to": {
            "device": "ds97vlc9",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqzfenex3",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "da6ye7um",
            "port": "o2"
          },
          "to": {
            "device": "dhh7rinw",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqt7ko8o5",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "da6ye7um",
            "port": "o3"
          },
          "to": {
            "device": "d65o63vh",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqtckxz09",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d4csh0va",
            "port": "o1"
          },
          "to": {
            "device": "dxxt46wx",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqtzpw6tu",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d4csh0va",
            "port": "o2"
          },
          "to": {
            "device": "dxslkcke",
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
