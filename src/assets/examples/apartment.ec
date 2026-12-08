{
  "format": "homecraft",
  "version": 2,
  "name": "Apartment",
  "author": "HomeCraft examples",
  "revision": "A",
  "created": "2026-11-20T20:44:49.427Z",
  "modified": "2026-12-08T15:36:28.897Z",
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
    }
  },
  "panels": [
    {
      "id": "pbk6qb0m",
      "name": "Apartment board",
      "floor": "3rd floor",
      "room": "Hall",
      "code": "DB1",
      "rails": [
        {
          "id": "a1",
          "modules": 16
        },
        {
          "id": "a2",
          "modules": 16
        },
        {
          "id": "a3",
          "modules": 16
        },
        {
          "id": "r8q97eut",
          "modules": 15
        }
      ],
      "items": [
        {
          "id": "iyt6i52f",
          "defId": "bus",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "role": "N",
            "In": 100,
            "count": 25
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
          "id": "ip7968kw",
          "defId": "bus",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "role": "PE",
            "In": 100,
            "count": 19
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
          "id": "ireum3m5",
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
          "description": "Incoming supply 3 x 230/400 V",
          "manufacturer": "",
          "model": ""
        },
        {
          "id": "iqtdshmi",
          "defId": "isolator",
          "x": 0,
          "y": 0,
          "poleConfig": "3P+N",
          "params": {
            "In": 63,
            "Un": 400
          },
          "on": true,
          "description": "Main switch",
          "manufacturer": "",
          "model": "",
          "railId": "a1",
          "slot": 0
        },
        {
          "id": "iz8hwlim",
          "defId": "rcd",
          "x": 0,
          "y": 0,
          "poleConfig": "4P",
          "params": {
            "In": 63,
            "IdN": 30,
            "type": "A",
            "Un": 400
          },
          "on": true,
          "description": "RCD 30 mA",
          "manufacturer": "",
          "model": "",
          "railId": "a2",
          "slot": 0
        },
        {
          "id": "imqna7gz",
          "defId": "load",
          "x": 42,
          "y": 792,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 1050,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Sockets living room",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 4 outlets, about 20.7 m, 3rd floor",
          "link": {
            "circuit": "cvx3c65i"
          }
        },
        {
          "id": "iqc2fr26",
          "defId": "load",
          "x": 216,
          "y": 792,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 1200,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Sockets bedroom and office",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 4 outlets, about 23.5 m, 3rd floor",
          "link": {
            "circuit": "c7wthf87"
          }
        },
        {
          "id": "iz410zoy",
          "defId": "load",
          "x": 42,
          "y": 890,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 1050,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Sockets kitchen",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 4 outlets, about 9.6 m, 3rd floor",
          "link": {
            "circuit": "c7dlt998"
          }
        },
        {
          "id": "ijwi2gz3",
          "defId": "load",
          "x": 216,
          "y": 890,
          "poleConfig": "1P",
          "params": {
            "kind": "heater",
            "phases": 2,
            "P": 5000,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Hob (2 phases)",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 5.5 m, 3rd floor",
          "link": {
            "circuit": "cfnz3390"
          }
        },
        {
          "id": "iuyfd3gh",
          "defId": "load",
          "x": 42,
          "y": 988,
          "poleConfig": "1P",
          "params": {
            "kind": "heater",
            "phases": 1,
            "P": 3000,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Oven",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 2.2 m, 3rd floor",
          "link": {
            "circuit": "crgrpp9y"
          }
        },
        {
          "id": "ioyqeofc",
          "defId": "load",
          "x": 216,
          "y": 988,
          "poleConfig": "1P",
          "params": {
            "kind": "heater",
            "phases": 1,
            "P": 2000,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Dishwasher",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 5.4 m, 3rd floor",
          "link": {
            "circuit": "cdndj005"
          }
        },
        {
          "id": "inzaf1zx",
          "defId": "load",
          "x": 42,
          "y": 1086,
          "poleConfig": "1P",
          "params": {
            "kind": "heater",
            "phases": 1,
            "P": 2300,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Washing machine",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 4.9 m, 3rd floor",
          "link": {
            "circuit": "c3tk630d"
          }
        },
        {
          "id": "iq3zcg85",
          "defId": "load",
          "x": 216,
          "y": 1086,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 150,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Bathroom socket",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 6.8 m, 3rd floor",
          "link": {
            "circuit": "c02crykq"
          }
        },
        {
          "id": "is5x8iyh",
          "defId": "load",
          "x": 42,
          "y": 1184,
          "poleConfig": "1P",
          "params": {
            "kind": "heater",
            "phases": 1,
            "P": 2000,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Water heater",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 4.5 m, 3rd floor",
          "link": {
            "circuit": "cqmnavq3"
          }
        },
        {
          "id": "i8fhbdw8",
          "defId": "load",
          "x": 216,
          "y": 1184,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 300,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Utility sockets",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 2.8 m, 3rd floor",
          "link": {
            "circuit": "cpnl6p4o"
          }
        },
        {
          "id": "ijhl8w3d",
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
          "description": "Lighting hall",
          "manufacturer": "",
          "model": "",
          "railId": "a3",
          "slot": 0
        },
        {
          "id": "izep0lvl",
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
          "description": "Lighting living room",
          "manufacturer": "",
          "model": "",
          "railId": "a3",
          "slot": 1
        },
        {
          "id": "imfuavgt",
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
          "description": "Lighting bedrooms and bath",
          "manufacturer": "",
          "model": "",
          "railId": "a3",
          "slot": 2
        },
        {
          "id": "igv5ubkc",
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
          "description": "Lighting kitchen and utility",
          "manufacturer": "",
          "model": "",
          "railId": "a3",
          "slot": 3
        },
        {
          "id": "ic72o8yl",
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
          "description": "Sockets living room",
          "manufacturer": "",
          "model": "",
          "railId": "a3",
          "slot": 4
        },
        {
          "id": "iacthvg2",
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
          "description": "Sockets bedroom and office",
          "manufacturer": "",
          "model": "",
          "railId": "a3",
          "slot": 5
        },
        {
          "id": "i1pzd934",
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
          "description": "Sockets kitchen",
          "manufacturer": "",
          "model": "",
          "railId": "a3",
          "slot": 6
        },
        {
          "id": "idnee694",
          "defId": "mcb",
          "x": 0,
          "y": 0,
          "poleConfig": "2P",
          "params": {
            "In": 16,
            "curve": "B",
            "Icn": 6000,
            "Un": 230
          },
          "on": true,
          "description": "Hob (2 phases)",
          "manufacturer": "",
          "model": "",
          "railId": "a3",
          "slot": 7
        },
        {
          "id": "i7gj41i7",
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
          "description": "Oven",
          "manufacturer": "",
          "model": "",
          "railId": "a3",
          "slot": 9
        },
        {
          "id": "ixf44myx",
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
          "description": "Dishwasher",
          "manufacturer": "",
          "model": "",
          "railId": "a3",
          "slot": 10
        },
        {
          "id": "iztoiith",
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
          "description": "Washing machine",
          "manufacturer": "",
          "model": "",
          "railId": "a3",
          "slot": 11
        },
        {
          "id": "ititqz1t",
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
          "description": "Bathroom socket",
          "manufacturer": "",
          "model": "",
          "railId": "a3",
          "slot": 12
        },
        {
          "id": "ife145l7",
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
          "description": "Water heater",
          "manufacturer": "",
          "model": "",
          "railId": "a3",
          "slot": 13
        },
        {
          "id": "iagd03gv",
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
          "description": "Utility sockets",
          "manufacturer": "",
          "model": "",
          "railId": "a3",
          "slot": 14
        },
        {
          "id": "iybkm2tg",
          "defId": "load",
          "x": 3,
          "y": -408,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 60,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting Bedroom 1",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 11.6 m, 3rd floor",
          "link": {
            "circuit": "ca139wsv"
          }
        },
        {
          "id": "irs4tem5",
          "defId": "load",
          "x": 129,
          "y": -408,
          "poleConfig": "1P",
          "params": {
            "kind": "switch",
            "phases": 1,
            "P": 0,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Switch Bedroom 1",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 9.7 m, 3rd floor",
          "link": {
            "circuit": "cs6hkxn6"
          }
        },
        {
          "id": "iomgsi95",
          "defId": "load",
          "x": 255,
          "y": -408,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 60,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting Office",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 8.4 m, 3rd floor",
          "link": {
            "circuit": "c47urfwq"
          }
        },
        {
          "id": "isruzxak",
          "defId": "load",
          "x": 42,
          "y": 1282,
          "poleConfig": "1P",
          "params": {
            "kind": "switch",
            "phases": 1,
            "P": 0,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Switch Office",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 6.9 m, 3rd floor",
          "link": {
            "circuit": "crib913g"
          }
        },
        {
          "id": "i8i8ae7v",
          "defId": "load",
          "x": 3,
          "y": -506,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 120,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting Bathroom",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 6.0 m, 3rd floor",
          "link": {
            "circuit": "cyg7c3jt"
          }
        },
        {
          "id": "inm0mc64",
          "defId": "load",
          "x": 216,
          "y": 1282,
          "poleConfig": "1P",
          "params": {
            "kind": "switch",
            "phases": 1,
            "P": 0,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Switch Bathroom",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 3.7 m, 3rd floor",
          "link": {
            "circuit": "c0ia344x"
          }
        },
        {
          "id": "ik87kptw",
          "defId": "load",
          "x": 129,
          "y": -506,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 240,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting Kitchen",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 3.0 m, 3rd floor",
          "link": {
            "circuit": "cmz9611i"
          }
        },
        {
          "id": "icq7d1zt",
          "defId": "load",
          "x": 42,
          "y": 1380,
          "poleConfig": "1P",
          "params": {
            "kind": "switch",
            "phases": 1,
            "P": 0,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Switch Kitchen",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 2.3 m, 3rd floor",
          "link": {
            "circuit": "cugroldw"
          }
        },
        {
          "id": "i4fd6tdk",
          "defId": "load",
          "x": 255,
          "y": -506,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 300,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting Living room",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 2 outlets, about 11.4 m, 3rd floor",
          "link": {
            "circuit": "c44q07mj"
          }
        },
        {
          "id": "igu9kcsi",
          "defId": "load",
          "x": 216,
          "y": 1380,
          "poleConfig": "1P",
          "params": {
            "kind": "switch",
            "phases": 1,
            "P": 0,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Switch Living room",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 8.1 m, 3rd floor",
          "link": {
            "circuit": "c5iqtdwp"
          }
        },
        {
          "id": "i77ttn1d",
          "defId": "load",
          "x": 42,
          "y": 1478,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 120,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting Utility room",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 4.4 m, 3rd floor",
          "link": {
            "circuit": "c9agw6tp"
          }
        },
        {
          "id": "igjgwrlb",
          "defId": "load",
          "x": 216,
          "y": 1478,
          "poleConfig": "1P",
          "params": {
            "kind": "switch",
            "phases": 1,
            "P": 0,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Switch Utility room",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 3.5 m, 3rd floor",
          "link": {
            "circuit": "c8io8q6z"
          }
        },
        {
          "id": "ib4zdorl",
          "defId": "load",
          "x": 3,
          "y": -604,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 480,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting Hall",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 4 outlets, about 11.0 m, 3rd floor",
          "link": {
            "circuit": "c3zsdthx"
          }
        },
        {
          "id": "ie98fi79",
          "defId": "load",
          "x": 42,
          "y": 1576,
          "poleConfig": "1P",
          "params": {
            "kind": "switch",
            "phases": 1,
            "P": 0,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Switch Hall",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 2.5 m, 3rd floor",
          "link": {
            "circuit": "clwqnc2a"
          }
        },
        {
          "id": "iea35jfr",
          "defId": "lib-impulse-relay",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 10,
            "Un": 230
          },
          "on": true,
          "description": "Impulse relay Bedroom 1",
          "manufacturer": "",
          "model": "",
          "railId": "r8q97eut",
          "slot": 0
        },
        {
          "id": "i2wn85zq",
          "defId": "lib-impulse-relay",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 10,
            "Un": 230
          },
          "on": true,
          "description": "Impulse relay Office",
          "manufacturer": "",
          "model": "",
          "railId": "r8q97eut",
          "slot": 2
        },
        {
          "id": "izlakat8",
          "defId": "lib-impulse-relay",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 10,
            "Un": 230
          },
          "on": true,
          "description": "Impulse relay Bathroom",
          "manufacturer": "",
          "model": "",
          "railId": "r8q97eut",
          "slot": 4
        },
        {
          "id": "iz0e9562",
          "defId": "lib-impulse-relay",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 10,
            "Un": 230
          },
          "on": true,
          "description": "Impulse relay Kitchen",
          "manufacturer": "",
          "model": "",
          "railId": "r8q97eut",
          "slot": 6
        },
        {
          "id": "ip7ulfol",
          "defId": "lib-impulse-relay",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 10,
            "Un": 230
          },
          "on": true,
          "description": "Impulse relay Living room",
          "manufacturer": "",
          "model": "",
          "railId": "r8q97eut",
          "slot": 8
        },
        {
          "id": "iy8hy06c",
          "defId": "lib-impulse-relay",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 10,
            "Un": 230
          },
          "on": true,
          "description": "Impulse relay Utility room",
          "manufacturer": "",
          "model": "",
          "railId": "r8q97eut",
          "slot": 10
        },
        {
          "id": "i5gfrrkb",
          "defId": "lib-impulse-relay",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 10,
            "Un": 230
          },
          "on": true,
          "description": "Impulse relay Hall",
          "manufacturer": "",
          "model": "",
          "railId": "r8q97eut",
          "slot": 12
        },
        {
          "id": "iebtmg1k",
          "defId": "load",
          "x": 216,
          "y": 1576,
          "poleConfig": "1P",
          "params": {
            "kind": "generic",
            "phases": 1,
            "P": 5,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Thermostat: TH1",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 8.5 m, 3rd floor",
          "link": {
            "circuit": "ccnzxtly"
          }
        },
        {
          "id": "iuowl1u8",
          "defId": "load",
          "x": 42,
          "y": 1674,
          "poleConfig": "1P",
          "params": {
            "kind": "generic",
            "phases": 1,
            "P": 5,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Thermostat: TH2",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 8.5 m, 3rd floor",
          "link": {
            "circuit": "c7wz6ami"
          }
        },
        {
          "id": "i5tusbjv",
          "defId": "load",
          "x": 216,
          "y": 1674,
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
            "circuit": "plumb:d4uvxq8k"
          }
        },
        {
          "id": "iavcidzy",
          "defId": "load",
          "x": 42,
          "y": 1772,
          "poleConfig": "1P",
          "params": {
            "kind": "generic",
            "phases": 1,
            "P": 5,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Thermostat: TH3",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 8.5 m, 3rd floor",
          "link": {
            "circuit": "c4pkzqk8"
          }
        },
        {
          "id": "i5vksho8",
          "defId": "load",
          "x": 216,
          "y": 1772,
          "poleConfig": "1P",
          "params": {
            "kind": "generic",
            "phases": 1,
            "P": 5,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Thermostat: TH4",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 8.5 m, 3rd floor",
          "link": {
            "circuit": "ch8s8z8t"
          }
        },
        {
          "id": "i9jk78lq",
          "defId": "load",
          "x": 42,
          "y": 1870,
          "poleConfig": "1P",
          "params": {
            "kind": "generic",
            "phases": 1,
            "P": 5,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Thermostat: TH5",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 8.5 m, 3rd floor",
          "link": {
            "circuit": "cend9s9k"
          }
        },
        {
          "id": "ifgc4b2b",
          "defId": "load",
          "x": 216,
          "y": 1870,
          "poleConfig": "1P",
          "params": {
            "kind": "generic",
            "phases": 1,
            "P": 5,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Thermostat: TH6",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 8.5 m, 3rd floor",
          "link": {
            "circuit": "cfrhzdbc"
          }
        },
        {
          "id": "ixx9zmcy",
          "defId": "load",
          "x": 42,
          "y": 1968,
          "poleConfig": "1P",
          "params": {
            "kind": "generic",
            "phases": 1,
            "P": 5,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Thermostat: TH7",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 8.5 m, 3rd floor",
          "link": {
            "circuit": "chnnywrg"
          }
        },
        {
          "id": "ie1mrb8x",
          "defId": "load",
          "x": 216,
          "y": 1968,
          "poleConfig": "1P",
          "params": {
            "kind": "generic",
            "phases": 1,
            "P": 5,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Thermostat: TH8",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 8.5 m, 3rd floor",
          "link": {
            "circuit": "cnmnj8o5"
          }
        },
        {
          "id": "ihd0ne3k",
          "defId": "load",
          "x": 42,
          "y": 2066,
          "poleConfig": "1P",
          "params": {
            "kind": "generic",
            "phases": 1,
            "P": 5,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Thermostat: TH9",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 8.5 m, 3rd floor",
          "link": {
            "circuit": "coeorxez"
          }
        },
        {
          "id": "i0ktchs6",
          "defId": "load",
          "x": 216,
          "y": 2066,
          "poleConfig": "1P",
          "params": {
            "kind": "generic",
            "phases": 1,
            "P": 5,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Thermostat: TH10",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 8.5 m, 3rd floor",
          "link": {
            "circuit": "cdyaox1g"
          }
        },
        {
          "id": "itu4szvf",
          "defId": "load",
          "x": 42,
          "y": 2164,
          "poleConfig": "1P",
          "params": {
            "kind": "generic",
            "phases": 1,
            "P": 5,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Thermostat: TH11",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 8.5 m, 3rd floor",
          "link": {
            "circuit": "ckyr2ccv"
          }
        },
        {
          "id": "ixq0zw4x",
          "defId": "load",
          "x": 216,
          "y": 2164,
          "poleConfig": "1P",
          "params": {
            "kind": "generic",
            "phases": 1,
            "P": 5,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Thermostat: TH12",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 8.5 m, 3rd floor",
          "link": {
            "circuit": "cey0oggc"
          }
        }
      ],
      "wires": [
        {
          "id": "wej5cacs",
          "from": {
            "item": "ireum3m5",
            "terminal": "L1"
          },
          "to": {
            "item": "iqtdshmi",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wemjjq5h",
          "from": {
            "item": "ireum3m5",
            "terminal": "L2"
          },
          "to": {
            "item": "iqtdshmi",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wtzp4s8k",
          "from": {
            "item": "ireum3m5",
            "terminal": "L3"
          },
          "to": {
            "item": "iqtdshmi",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w2lcz6sy",
          "from": {
            "item": "ireum3m5",
            "terminal": "N"
          },
          "to": {
            "item": "iqtdshmi",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wxmn6a7t",
          "from": {
            "item": "ireum3m5",
            "terminal": "PE"
          },
          "to": {
            "item": "ip7968kw",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wnvf9v05",
          "from": {
            "item": "iqtdshmi",
            "terminal": "B0"
          },
          "to": {
            "item": "iz8hwlim",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w502in8g",
          "from": {
            "item": "iqtdshmi",
            "terminal": "B1"
          },
          "to": {
            "item": "iz8hwlim",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wkecjjqh",
          "from": {
            "item": "iqtdshmi",
            "terminal": "B2"
          },
          "to": {
            "item": "iz8hwlim",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w3rtul42",
          "from": {
            "item": "iqtdshmi",
            "terminal": "B3"
          },
          "to": {
            "item": "iz8hwlim",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wh6retnr",
          "from": {
            "item": "iz8hwlim",
            "terminal": "B3"
          },
          "to": {
            "item": "iyt6i52f",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w5gqoy5d",
          "from": {
            "item": "iz8hwlim",
            "terminal": "B0"
          },
          "to": {
            "item": "ijhl8w3d",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wl3dwxyj",
          "from": {
            "item": "iz8hwlim",
            "terminal": "B1"
          },
          "to": {
            "item": "izep0lvl",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wut3q4ui",
          "from": {
            "item": "iz8hwlim",
            "terminal": "B2"
          },
          "to": {
            "item": "imfuavgt",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wwjw2mmh",
          "from": {
            "item": "iz8hwlim",
            "terminal": "B0"
          },
          "to": {
            "item": "igv5ubkc",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wrwltucm",
          "from": {
            "item": "iz8hwlim",
            "terminal": "B1"
          },
          "to": {
            "item": "ic72o8yl",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w809gpwq",
          "from": {
            "item": "ic72o8yl",
            "terminal": "B0"
          },
          "to": {
            "item": "imqna7gz",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "woxkduie",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B5"
          },
          "to": {
            "item": "imqna7gz",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wnywmd7y",
          "from": {
            "item": "ip7968kw",
            "terminal": "B5"
          },
          "to": {
            "item": "imqna7gz",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w7690t38",
          "from": {
            "item": "iz8hwlim",
            "terminal": "B2"
          },
          "to": {
            "item": "iacthvg2",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wq4s9sb4",
          "from": {
            "item": "iacthvg2",
            "terminal": "B0"
          },
          "to": {
            "item": "iqc2fr26",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w008emu9",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B6"
          },
          "to": {
            "item": "iqc2fr26",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wp6m3c5x",
          "from": {
            "item": "ip7968kw",
            "terminal": "B6"
          },
          "to": {
            "item": "iqc2fr26",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w88y2a0z",
          "from": {
            "item": "iz8hwlim",
            "terminal": "B0"
          },
          "to": {
            "item": "i1pzd934",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wm21oijz",
          "from": {
            "item": "i1pzd934",
            "terminal": "B0"
          },
          "to": {
            "item": "iz410zoy",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wqc7tb3w",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B7"
          },
          "to": {
            "item": "iz410zoy",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wghbuwls",
          "from": {
            "item": "ip7968kw",
            "terminal": "B7"
          },
          "to": {
            "item": "iz410zoy",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wteni1ie",
          "from": {
            "item": "iz8hwlim",
            "terminal": "B0"
          },
          "to": {
            "item": "idnee694",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wvjm1n5a",
          "from": {
            "item": "iz8hwlim",
            "terminal": "B1"
          },
          "to": {
            "item": "idnee694",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wf3colx0",
          "from": {
            "item": "idnee694",
            "terminal": "B0"
          },
          "to": {
            "item": "ijwi2gz3",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wei4j863",
          "from": {
            "item": "idnee694",
            "terminal": "B1"
          },
          "to": {
            "item": "ijwi2gz3",
            "terminal": "L2"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w8qjcbr6",
          "from": {
            "item": "ip7968kw",
            "terminal": "B8"
          },
          "to": {
            "item": "ijwi2gz3",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "whx8yonb",
          "from": {
            "item": "iz8hwlim",
            "terminal": "B2"
          },
          "to": {
            "item": "i7gj41i7",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wpwrryx2",
          "from": {
            "item": "i7gj41i7",
            "terminal": "B0"
          },
          "to": {
            "item": "iuyfd3gh",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w08zi39q",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B9"
          },
          "to": {
            "item": "iuyfd3gh",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w09pquua",
          "from": {
            "item": "ip7968kw",
            "terminal": "B9"
          },
          "to": {
            "item": "iuyfd3gh",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wgeofqby",
          "from": {
            "item": "iz8hwlim",
            "terminal": "B0"
          },
          "to": {
            "item": "ixf44myx",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wfs64jpc",
          "from": {
            "item": "ixf44myx",
            "terminal": "B0"
          },
          "to": {
            "item": "ioyqeofc",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wyefb1oe",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B10"
          },
          "to": {
            "item": "ioyqeofc",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w886fdpf",
          "from": {
            "item": "ip7968kw",
            "terminal": "B10"
          },
          "to": {
            "item": "ioyqeofc",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wy1bwv4t",
          "from": {
            "item": "iz8hwlim",
            "terminal": "B1"
          },
          "to": {
            "item": "iztoiith",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wo38wc3k",
          "from": {
            "item": "iztoiith",
            "terminal": "B0"
          },
          "to": {
            "item": "inzaf1zx",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w2lofcok",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B11"
          },
          "to": {
            "item": "inzaf1zx",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wt65tquf",
          "from": {
            "item": "ip7968kw",
            "terminal": "B11"
          },
          "to": {
            "item": "inzaf1zx",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wrpyhvzs",
          "from": {
            "item": "iz8hwlim",
            "terminal": "B2"
          },
          "to": {
            "item": "ititqz1t",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wfmdzk0x",
          "from": {
            "item": "ititqz1t",
            "terminal": "B0"
          },
          "to": {
            "item": "iq3zcg85",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wprmg4if",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B12"
          },
          "to": {
            "item": "iq3zcg85",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wkxrwgtn",
          "from": {
            "item": "ip7968kw",
            "terminal": "B12"
          },
          "to": {
            "item": "iq3zcg85",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w6nblw3s",
          "from": {
            "item": "iz8hwlim",
            "terminal": "B0"
          },
          "to": {
            "item": "ife145l7",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w35bjlqn",
          "from": {
            "item": "ife145l7",
            "terminal": "B0"
          },
          "to": {
            "item": "is5x8iyh",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wv93w74c",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B13"
          },
          "to": {
            "item": "is5x8iyh",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wyiu8pg9",
          "from": {
            "item": "ip7968kw",
            "terminal": "B13"
          },
          "to": {
            "item": "is5x8iyh",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wmg0qezi",
          "from": {
            "item": "iz8hwlim",
            "terminal": "B1"
          },
          "to": {
            "item": "iagd03gv",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wr70rbtw",
          "from": {
            "item": "iagd03gv",
            "terminal": "B0"
          },
          "to": {
            "item": "i8fhbdw8",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "weig8xf2",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B14"
          },
          "to": {
            "item": "i8fhbdw8",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wgpbxrs9",
          "from": {
            "item": "ip7968kw",
            "terminal": "B14"
          },
          "to": {
            "item": "i8fhbdw8",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wayj92zb",
          "from": {
            "item": "imfuavgt",
            "terminal": "B0"
          },
          "to": {
            "item": "iea35jfr",
            "terminal": "T0_1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w50qempa",
          "from": {
            "item": "iea35jfr",
            "terminal": "B0_1"
          },
          "to": {
            "item": "iybkm2tg",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wddqrb35",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B1"
          },
          "to": {
            "item": "iybkm2tg",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w6rzugp5",
          "from": {
            "item": "ip7968kw",
            "terminal": "B1"
          },
          "to": {
            "item": "iybkm2tg",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wo9qrawv",
          "from": {
            "item": "imfuavgt",
            "terminal": "B0"
          },
          "to": {
            "item": "irs4tem5",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w6s2ux1y",
          "from": {
            "item": "irs4tem5",
            "terminal": "N"
          },
          "to": {
            "item": "iea35jfr",
            "terminal": "T0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wa77lwqj",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B2"
          },
          "to": {
            "item": "iea35jfr",
            "terminal": "B0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wiq4n8in",
          "from": {
            "item": "imfuavgt",
            "terminal": "B0"
          },
          "to": {
            "item": "i2wn85zq",
            "terminal": "T0_1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w8sy44h1",
          "from": {
            "item": "i2wn85zq",
            "terminal": "B0_1"
          },
          "to": {
            "item": "iomgsi95",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wvdepyex",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B3"
          },
          "to": {
            "item": "iomgsi95",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w094gb9x",
          "from": {
            "item": "ip7968kw",
            "terminal": "B2"
          },
          "to": {
            "item": "iomgsi95",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "weedn2qr",
          "from": {
            "item": "imfuavgt",
            "terminal": "B0"
          },
          "to": {
            "item": "isruzxak",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wqu4dvhl",
          "from": {
            "item": "isruzxak",
            "terminal": "N"
          },
          "to": {
            "item": "i2wn85zq",
            "terminal": "T0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "ws6a1eux",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B4"
          },
          "to": {
            "item": "i2wn85zq",
            "terminal": "B0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wlb56vtm",
          "from": {
            "item": "imfuavgt",
            "terminal": "B0"
          },
          "to": {
            "item": "izlakat8",
            "terminal": "T0_1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wdm5zg3v",
          "from": {
            "item": "izlakat8",
            "terminal": "B0_1"
          },
          "to": {
            "item": "i8i8ae7v",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wveshu87",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B8"
          },
          "to": {
            "item": "i8i8ae7v",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w0uyojy5",
          "from": {
            "item": "ip7968kw",
            "terminal": "B3"
          },
          "to": {
            "item": "i8i8ae7v",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wcxiwtbo",
          "from": {
            "item": "imfuavgt",
            "terminal": "B0"
          },
          "to": {
            "item": "inm0mc64",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wl7ktzs2",
          "from": {
            "item": "inm0mc64",
            "terminal": "N"
          },
          "to": {
            "item": "izlakat8",
            "terminal": "T0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wi4jczo5",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B15"
          },
          "to": {
            "item": "izlakat8",
            "terminal": "B0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wyjzui1u",
          "from": {
            "item": "igv5ubkc",
            "terminal": "B0"
          },
          "to": {
            "item": "iz0e9562",
            "terminal": "T0_1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wl26wr5k",
          "from": {
            "item": "iz0e9562",
            "terminal": "B0_1"
          },
          "to": {
            "item": "ik87kptw",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wbj2dnib",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B16"
          },
          "to": {
            "item": "ik87kptw",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wcboyrkx",
          "from": {
            "item": "ip7968kw",
            "terminal": "B4"
          },
          "to": {
            "item": "ik87kptw",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wi3xlugb",
          "from": {
            "item": "igv5ubkc",
            "terminal": "B0"
          },
          "to": {
            "item": "icq7d1zt",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wpcmn3v3",
          "from": {
            "item": "icq7d1zt",
            "terminal": "N"
          },
          "to": {
            "item": "iz0e9562",
            "terminal": "T0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wdcd62w8",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B17"
          },
          "to": {
            "item": "iz0e9562",
            "terminal": "B0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wvtj257b",
          "from": {
            "item": "izep0lvl",
            "terminal": "B0"
          },
          "to": {
            "item": "ip7ulfol",
            "terminal": "T0_1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w0ebrryj",
          "from": {
            "item": "ip7ulfol",
            "terminal": "B0_1"
          },
          "to": {
            "item": "i4fd6tdk",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wmp7gfoq",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B18"
          },
          "to": {
            "item": "i4fd6tdk",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wpks449a",
          "from": {
            "item": "ip7968kw",
            "terminal": "B15"
          },
          "to": {
            "item": "i4fd6tdk",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wdzevp80",
          "from": {
            "item": "izep0lvl",
            "terminal": "B0"
          },
          "to": {
            "item": "igu9kcsi",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wck8gz99",
          "from": {
            "item": "igu9kcsi",
            "terminal": "N"
          },
          "to": {
            "item": "ip7ulfol",
            "terminal": "T0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w6wl7med",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B19"
          },
          "to": {
            "item": "ip7ulfol",
            "terminal": "B0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w2qbx2gt",
          "from": {
            "item": "igv5ubkc",
            "terminal": "B0"
          },
          "to": {
            "item": "iy8hy06c",
            "terminal": "T0_1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wyyq3hb7",
          "from": {
            "item": "iy8hy06c",
            "terminal": "B0_1"
          },
          "to": {
            "item": "i77ttn1d",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w49cj3qr",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B20"
          },
          "to": {
            "item": "i77ttn1d",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wjbs6beo",
          "from": {
            "item": "ip7968kw",
            "terminal": "B16"
          },
          "to": {
            "item": "i77ttn1d",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w2dmkud9",
          "from": {
            "item": "igv5ubkc",
            "terminal": "B0"
          },
          "to": {
            "item": "igjgwrlb",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wbbis5hm",
          "from": {
            "item": "igjgwrlb",
            "terminal": "N"
          },
          "to": {
            "item": "iy8hy06c",
            "terminal": "T0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wbzy3kky",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B21"
          },
          "to": {
            "item": "iy8hy06c",
            "terminal": "B0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wmmpj8ug",
          "from": {
            "item": "ijhl8w3d",
            "terminal": "B0"
          },
          "to": {
            "item": "i5gfrrkb",
            "terminal": "T0_1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "we16nno3",
          "from": {
            "item": "i5gfrrkb",
            "terminal": "B0_1"
          },
          "to": {
            "item": "ib4zdorl",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wj47udl2",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B22"
          },
          "to": {
            "item": "ib4zdorl",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wnquw9l8",
          "from": {
            "item": "ip7968kw",
            "terminal": "B17"
          },
          "to": {
            "item": "ib4zdorl",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w1j7lvoy",
          "from": {
            "item": "ijhl8w3d",
            "terminal": "B0"
          },
          "to": {
            "item": "ie98fi79",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "waqqvp4b",
          "from": {
            "item": "ie98fi79",
            "terminal": "N"
          },
          "to": {
            "item": "i5gfrrkb",
            "terminal": "T0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wfrbwirm",
          "from": {
            "item": "iyt6i52f",
            "terminal": "B23"
          },
          "to": {
            "item": "i5gfrrkb",
            "terminal": "B0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        }
      ],
      "notes": "",
      "region": "eu",
      "usPhases": 2
    },
    {
      "id": "p4cpocox",
      "name": "Media cabinet",
      "floor": "3rd floor",
      "room": "Utility room",
      "code": "MC",
      "rails": [
        {
          "id": "m1",
          "modules": 12
        }
      ],
      "items": [
        {
          "id": "ie8fmkq9",
          "defId": "floor_port",
          "x": 9,
          "y": 332,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network: RJ1",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, 3rd floor",
          "link": {
            "circuit": "ckfoxkxj",
            "point": "pwey6nkp",
            "port": 0
          }
        },
        {
          "id": "ia408i4f",
          "defId": "floor_port",
          "x": 67,
          "y": 332,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network: RJ2.1",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, port 1 of 2, 3rd floor",
          "link": {
            "circuit": "ckfoxkxj",
            "point": "pd69fyti",
            "port": 0
          }
        },
        {
          "id": "ircxwn4i",
          "defId": "floor_port",
          "x": 125,
          "y": 332,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network: RJ2.2",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, port 2 of 2, 3rd floor",
          "link": {
            "circuit": "ckfoxkxj",
            "point": "pd69fyti",
            "port": 1
          }
        },
        {
          "id": "iadh9hfp",
          "defId": "floor_port",
          "x": 183,
          "y": 332,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network: RJ3.1",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, port 1 of 2, 3rd floor",
          "link": {
            "circuit": "ckfoxkxj",
            "point": "ppb9nz31",
            "port": 0
          }
        },
        {
          "id": "ilyexfuk",
          "defId": "floor_port",
          "x": 241,
          "y": 332,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network: RJ3.2",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, port 2 of 2, 3rd floor",
          "link": {
            "circuit": "ckfoxkxj",
            "point": "ppb9nz31",
            "port": 1
          }
        },
        {
          "id": "i0eg9u4t",
          "defId": "floor_port",
          "x": 9,
          "y": 368,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network: AP1",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, 3rd floor",
          "link": {
            "circuit": "ckfoxkxj",
            "point": "pckuocme",
            "port": 0
          }
        },
        {
          "id": "iubkwwou",
          "defId": "floor_port",
          "x": 67,
          "y": 368,
          "poleConfig": "1P",
          "params": {
            "medium": "coax"
          },
          "on": true,
          "description": "TV antenna: TV1",
          "manufacturer": "",
          "model": "",
          "note": "RG6, 3rd floor",
          "link": {
            "circuit": "c8ca4kj0",
            "point": "p0873og0",
            "port": 0
          }
        },
        {
          "id": "i1ddmmgn",
          "defId": "floor_port",
          "x": 125,
          "y": 368,
          "poleConfig": "1P",
          "params": {
            "medium": "coax"
          },
          "on": true,
          "description": "TV antenna: TV2",
          "manufacturer": "",
          "model": "",
          "note": "RG6, 3rd floor",
          "link": {
            "circuit": "c8ca4kj0",
            "point": "pi4ffxwy",
            "port": 0
          }
        },
        {
          "id": "idhxzhou",
          "defId": "floor_port",
          "x": 183,
          "y": 368,
          "poleConfig": "1P",
          "params": {
            "medium": "fiber"
          },
          "on": true,
          "description": "Fibre: FO1",
          "manufacturer": "",
          "model": "",
          "note": "OS2 single-mode, 3rd floor",
          "link": {
            "circuit": "cmdeo5fm",
            "point": "ps801lbz",
            "port": 0
          }
        },
        {
          "id": "ivelfooq",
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
        }
      ],
      "wires": [
        {
          "id": "wo6xzmsw",
          "from": {
            "item": "idhxzhou",
            "terminal": "port"
          },
          "to": {
            "item": "ivelfooq",
            "terminal": "P0_0"
          },
          "color": "green",
          "nodes": null,
          "section": 0.5,
          "label": "FO1"
        },
        {
          "id": "whgyo40y",
          "from": {
            "item": "i0eg9u4t",
            "terminal": "port"
          },
          "to": {
            "item": "ivelfooq",
            "terminal": "P0_1"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "AP1"
        },
        {
          "id": "w12rvfni",
          "from": {
            "item": "ie8fmkq9",
            "terminal": "port"
          },
          "to": {
            "item": "ivelfooq",
            "terminal": "P0_2"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ1"
        },
        {
          "id": "wmbpt03h",
          "from": {
            "item": "ia408i4f",
            "terminal": "port"
          },
          "to": {
            "item": "ivelfooq",
            "terminal": "P0_3"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ2.1"
        },
        {
          "id": "weg1dkgg",
          "from": {
            "item": "ircxwn4i",
            "terminal": "port"
          },
          "to": {
            "item": "ivelfooq",
            "terminal": "P0_4"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ2.2"
        },
        {
          "id": "w5xfgupg",
          "from": {
            "item": "iadh9hfp",
            "terminal": "port"
          },
          "to": {
            "item": "ivelfooq",
            "terminal": "P0_5"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ3.1"
        },
        {
          "id": "wyjv9scj",
          "from": {
            "item": "ilyexfuk",
            "terminal": "port"
          },
          "to": {
            "item": "ivelfooq",
            "terminal": "P0_6"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ3.2"
        },
        {
          "id": "wjli4q5g",
          "from": {
            "item": "iubkwwou",
            "terminal": "port"
          },
          "to": {
            "item": "ivelfooq",
            "terminal": "P0_7"
          },
          "color": "violet",
          "nodes": null,
          "section": 0.5,
          "label": "TV1"
        },
        {
          "id": "wkc8rjzg",
          "from": {
            "item": "i1ddmmgn",
            "terminal": "port"
          },
          "to": {
            "item": "ivelfooq",
            "terminal": "P0_8"
          },
          "color": "violet",
          "nodes": null,
          "section": 0.5,
          "label": "TV2"
        }
      ],
      "notes": "",
      "region": "eu",
      "usPhases": 2
    }
  ],
  "modules": [],
  "connectors": [],
  "floorPlans": [
    {
      "id": "fkx9wzvm",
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
      "shapes": [
        {
          "id": "s72sv8vg",
          "type": "rect",
          "x": 725,
          "y": 65,
          "w": 230,
          "h": 330,
          "stroke": "#2563eb",
          "strokeWidth": 4,
          "fill": "#3b82f6",
          "fillOpacity": 0.14,
          "layer": "floor"
        },
        {
          "id": "sgyyxrq7",
          "type": "text",
          "x": 742,
          "y": 175,
          "w": 0,
          "h": 0,
          "stroke": "#1d4ed8",
          "strokeWidth": 3,
          "fill": "none",
          "fillOpacity": 0.25,
          "layer": "ceiling",
          "text": "Wet area: IP44",
          "fontSize": 20
        }
      ],
      "w": 1400,
      "h": 900,
      "pxPerM": 100,
      "points": [
        {
          "id": "pqrni8uj",
          "kind": "light",
          "x": 200,
          "y": 460,
          "label": "L1",
          "count": 2,
          "watts": 60,
          "layer": "ceiling"
        },
        {
          "id": "phlt1hhr",
          "kind": "light",
          "x": 470,
          "y": 460,
          "label": "L2",
          "count": 2,
          "watts": 60,
          "layer": "ceiling"
        },
        {
          "id": "phj6wh9u",
          "kind": "light",
          "x": 740,
          "y": 460,
          "label": "L3",
          "count": 2,
          "watts": 60,
          "layer": "ceiling"
        },
        {
          "id": "p6pjs8qd",
          "kind": "light",
          "x": 1000,
          "y": 460,
          "label": "L4",
          "count": 2,
          "watts": 60,
          "layer": "ceiling"
        },
        {
          "id": "pliv5r6d",
          "kind": "light",
          "x": 720,
          "y": 670,
          "label": "L5",
          "watts": 60,
          "layer": "ceiling"
        },
        {
          "id": "pjvmg3vu",
          "kind": "light",
          "x": 400,
          "y": 640,
          "label": "L6",
          "count": 4,
          "watts": 60,
          "layer": "ceiling"
        },
        {
          "id": "pcolsp43",
          "kind": "light",
          "x": 240,
          "y": 240,
          "label": "L7",
          "watts": 60,
          "layer": "ceiling"
        },
        {
          "id": "pnuimcsf",
          "kind": "light",
          "x": 570,
          "y": 230,
          "label": "L8",
          "watts": 60,
          "layer": "ceiling"
        },
        {
          "id": "po7tfze1",
          "kind": "light",
          "x": 840,
          "y": 200,
          "label": "L9",
          "count": 2,
          "watts": 60,
          "layer": "ceiling"
        },
        {
          "id": "phcilj6k",
          "kind": "light",
          "x": 1100,
          "y": 240,
          "label": "L10",
          "count": 4,
          "watts": 60,
          "layer": "ceiling"
        },
        {
          "id": "plo8r3bg",
          "kind": "light",
          "x": 1100,
          "y": 680,
          "label": "L11",
          "count": 2,
          "watts": 60,
          "layer": "ceiling"
        },
        {
          "id": "ppiq5tsa",
          "kind": "socket",
          "x": 70,
          "y": 546,
          "label": "S1",
          "count": 2,
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "paqbnsed",
          "kind": "socket",
          "x": 70,
          "y": 740,
          "label": "S2",
          "count": 2,
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "p4qk05sk",
          "kind": "socket",
          "x": 900,
          "y": 830,
          "label": "S3",
          "watts": 150,
          "layer": "floor"
        },
        {
          "id": "pkd36iap",
          "kind": "socket",
          "x": 855,
          "y": 690,
          "label": "S4",
          "count": 2,
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "pbdnveyn",
          "kind": "socket",
          "x": 70,
          "y": 180,
          "label": "S5",
          "count": 2,
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "pxl36nr5",
          "kind": "socket",
          "x": 415,
          "y": 180,
          "label": "S6",
          "count": 2,
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "pi7qc5k0",
          "kind": "socket",
          "x": 240,
          "y": 395,
          "label": "S7",
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "p6rmp010",
          "kind": "socket",
          "x": 486,
          "y": 70,
          "label": "S8",
          "count": 3,
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "pjqaxs41",
          "kind": "socket",
          "x": 1000,
          "y": 70,
          "label": "S9",
          "count": 2,
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "pd26pvo3",
          "kind": "socket",
          "x": 1030,
          "y": 70,
          "label": "S10",
          "count": 2,
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "pdzgq7f9",
          "kind": "socket",
          "x": 1330,
          "y": 136,
          "label": "FRIDGE",
          "watts": 150,
          "layer": "walls",
          "note": "Fridge, 150 W"
        },
        {
          "id": "pn7xr4yb",
          "kind": "socket",
          "x": 1190,
          "y": 395,
          "label": "S11",
          "count": 2,
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "pkta58q2",
          "kind": "socket",
          "x": 1264,
          "y": 70,
          "label": "HOB",
          "watts": 5000,
          "phases": 2,
          "layer": "walls",
          "note": "Hob, 5 kW on two phases"
        },
        {
          "id": "p9pwzdiy",
          "kind": "socket",
          "x": 1330,
          "y": 314,
          "label": "OVEN",
          "watts": 3000,
          "layer": "walls",
          "note": "Oven, 3 kW"
        },
        {
          "id": "pm9q4mp5",
          "kind": "socket",
          "x": 965,
          "y": 165,
          "label": "DISHW",
          "watts": 2000,
          "layer": "walls",
          "note": "Dishwasher, 2 kW"
        },
        {
          "id": "pgneg7qn",
          "kind": "socket",
          "x": 770,
          "y": 395,
          "label": "WASHER",
          "watts": 2300,
          "layer": "walls",
          "note": "Washing machine, 2.3 kW"
        },
        {
          "id": "p9p0lsjo",
          "kind": "socket",
          "x": 725,
          "y": 260,
          "label": "S12",
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "pql07a3c",
          "kind": "socket",
          "x": 935,
          "y": 525,
          "label": "BOILER",
          "watts": 2000,
          "layer": "walls",
          "note": "Water heater, 2 kW"
        },
        {
          "id": "p9j3h5r0",
          "kind": "socket",
          "x": 1100,
          "y": 525,
          "label": "S13",
          "count": 2,
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "pwey6nkp",
          "kind": "network",
          "x": 120,
          "y": 395,
          "label": "RJ1",
          "layer": "walls"
        },
        {
          "id": "pd69fyti",
          "kind": "network",
          "x": 654,
          "y": 70,
          "label": "RJ2",
          "count": 2,
          "layer": "walls"
        },
        {
          "id": "ppb9nz31",
          "kind": "network",
          "x": 520,
          "y": 830,
          "label": "RJ3",
          "count": 2,
          "layer": "walls"
        },
        {
          "id": "pckuocme",
          "kind": "wifi",
          "x": 700,
          "y": 440,
          "label": "AP1",
          "layer": "ceiling"
        },
        {
          "id": "p0873og0",
          "kind": "tv",
          "x": 180,
          "y": 395,
          "label": "TV1",
          "layer": "walls"
        },
        {
          "id": "pi4ffxwy",
          "kind": "tv",
          "x": 470,
          "y": 830,
          "label": "TV2",
          "layer": "walls"
        },
        {
          "id": "ps801lbz",
          "kind": "fiber",
          "x": 1330,
          "y": 720,
          "label": "FO1",
          "layer": "walls"
        },
        {
          "id": "pu4jtpw9",
          "kind": "speaker",
          "x": 364,
          "y": 830,
          "label": "SP1",
          "layer": "walls"
        },
        {
          "id": "ppt4q1wg",
          "kind": "speaker",
          "x": 800,
          "y": 830,
          "label": "SP2",
          "layer": "walls"
        },
        {
          "id": "p1n3c22l",
          "kind": "speaker",
          "x": 110,
          "y": 525,
          "label": "SP3",
          "layer": "walls"
        },
        {
          "id": "pfu12m25",
          "kind": "speaker",
          "x": 810,
          "y": 525,
          "label": "SP4",
          "layer": "walls"
        },
        {
          "id": "p4wl8tr1",
          "kind": "switch",
          "x": 285,
          "y": 395,
          "label": "SW1",
          "watts": 0,
          "layer": "walls",
          "note": "Momentary switch, controls the lighting of the Bedroom 1 through an impulse relay"
        },
        {
          "id": "pjgcc0mo",
          "kind": "switch",
          "x": 585,
          "y": 395,
          "label": "SW2",
          "watts": 0,
          "layer": "walls",
          "note": "Momentary switch, controls the lighting of the Office through an impulse relay"
        },
        {
          "id": "pxkdxgqz",
          "kind": "switch",
          "x": 895,
          "y": 395,
          "label": "SW3",
          "watts": 0,
          "layer": "walls",
          "note": "Momentary switch, controls the lighting of the Bathroom through an impulse relay"
        },
        {
          "id": "pors2tbs",
          "kind": "switch",
          "x": 1045,
          "y": 395,
          "label": "SW4",
          "watts": 0,
          "layer": "walls",
          "note": "Momentary switch, controls the lighting of the Kitchen through an impulse relay"
        },
        {
          "id": "pbuizczb",
          "kind": "switch",
          "x": 575,
          "y": 525,
          "label": "SW5",
          "watts": 0,
          "layer": "walls",
          "note": "Momentary switch, controls the lighting of the Living room through an impulse relay"
        },
        {
          "id": "p7upe3or",
          "kind": "switch",
          "x": 1055,
          "y": 525,
          "label": "SW6",
          "watts": 0,
          "layer": "walls",
          "note": "Momentary switch, controls the lighting of the Utility room through an impulse relay"
        },
        {
          "id": "pfijmcmj",
          "kind": "switch",
          "x": 1015,
          "y": 405,
          "label": "SW7",
          "watts": 0,
          "layer": "walls",
          "note": "Momentary switch, controls the lighting of the Hall through an impulse relay"
        },
        {
          "id": "pb51loui",
          "kind": "speaker",
          "x": 304,
          "y": 830,
          "label": "SP5",
          "layer": "walls",
          "heightMm": 300,
          "note": "Speaker cable to SP3"
        },
        {
          "id": "p29g3kyn",
          "kind": "speaker",
          "x": 336,
          "y": 830,
          "label": "SP6",
          "layer": "walls",
          "heightMm": 300,
          "note": "Speaker cable to SP1"
        },
        {
          "id": "pwclndx6",
          "kind": "speaker",
          "x": 400,
          "y": 830,
          "label": "SP7",
          "layer": "walls",
          "heightMm": 300,
          "note": "Speaker cable to SP2"
        },
        {
          "id": "p1xqpgj8",
          "kind": "speaker",
          "x": 432,
          "y": 830,
          "label": "SP8",
          "layer": "walls",
          "heightMm": 300,
          "note": "Speaker cable to SP4"
        },
        {
          "id": "pcc6hubn",
          "kind": "combo",
          "x": 715,
          "y": 91,
          "label": "TH1",
          "watts": 5,
          "combo": {
            "power": 1,
            "network": 0,
            "fiber": 0,
            "coax": 0
          },
          "layer": "walls",
          "heightMm": 1500,
          "zone": "zh98jqqk"
        },
        {
          "id": "piaohy6p",
          "kind": "combo",
          "x": 715,
          "y": 91,
          "label": "TH2",
          "watts": 5,
          "combo": {
            "power": 1,
            "network": 0,
            "fiber": 0,
            "coax": 0
          },
          "layer": "walls",
          "heightMm": 1500,
          "zone": "z29o775b"
        },
        {
          "id": "puum5mha",
          "kind": "combo",
          "x": 715,
          "y": 91,
          "label": "TH3",
          "watts": 5,
          "combo": {
            "power": 1,
            "network": 0,
            "fiber": 0,
            "coax": 0
          },
          "layer": "walls",
          "heightMm": 1500,
          "zone": "zwe0i36h"
        },
        {
          "id": "pasas8st",
          "kind": "combo",
          "x": 715,
          "y": 91,
          "label": "TH4",
          "watts": 5,
          "combo": {
            "power": 1,
            "network": 0,
            "fiber": 0,
            "coax": 0
          },
          "layer": "walls",
          "heightMm": 1500,
          "zone": "za5d819l"
        },
        {
          "id": "pygqfz3u",
          "kind": "combo",
          "x": 715,
          "y": 91,
          "label": "TH5",
          "watts": 5,
          "combo": {
            "power": 1,
            "network": 0,
            "fiber": 0,
            "coax": 0
          },
          "layer": "walls",
          "heightMm": 1500,
          "zone": "zujigbn0"
        },
        {
          "id": "pwmj1aao",
          "kind": "combo",
          "x": 715,
          "y": 91,
          "label": "TH6",
          "watts": 5,
          "combo": {
            "power": 1,
            "network": 0,
            "fiber": 0,
            "coax": 0
          },
          "layer": "walls",
          "heightMm": 1500,
          "zone": "zuo24pn1"
        },
        {
          "id": "phcei2kb",
          "kind": "combo",
          "x": 715,
          "y": 91,
          "label": "TH7",
          "watts": 5,
          "combo": {
            "power": 1,
            "network": 0,
            "fiber": 0,
            "coax": 0
          },
          "layer": "walls",
          "heightMm": 1500,
          "zone": "zye7yvjv"
        },
        {
          "id": "pckmnn9q",
          "kind": "combo",
          "x": 715,
          "y": 91,
          "label": "TH8",
          "watts": 5,
          "combo": {
            "power": 1,
            "network": 0,
            "fiber": 0,
            "coax": 0
          },
          "layer": "walls",
          "heightMm": 1500,
          "zone": "z1y12xv4"
        },
        {
          "id": "pfle32zx",
          "kind": "combo",
          "x": 715,
          "y": 91,
          "label": "TH9",
          "watts": 5,
          "combo": {
            "power": 1,
            "network": 0,
            "fiber": 0,
            "coax": 0
          },
          "layer": "walls",
          "heightMm": 1500,
          "zone": "zu2zxrm4"
        },
        {
          "id": "pynlekk1",
          "kind": "combo",
          "x": 715,
          "y": 91,
          "label": "TH10",
          "watts": 5,
          "combo": {
            "power": 1,
            "network": 0,
            "fiber": 0,
            "coax": 0
          },
          "layer": "walls",
          "heightMm": 1500,
          "zone": "z507cw29"
        },
        {
          "id": "pjgutz6u",
          "kind": "combo",
          "x": 715,
          "y": 91,
          "label": "TH11",
          "watts": 5,
          "combo": {
            "power": 1,
            "network": 0,
            "fiber": 0,
            "coax": 0
          },
          "layer": "walls",
          "heightMm": 1500,
          "zone": "zf5gqm9m"
        },
        {
          "id": "p355jfcv",
          "kind": "combo",
          "x": 715,
          "y": 91,
          "label": "TH12",
          "layer": "walls",
          "watts": 5,
          "combo": {
            "power": 1,
            "network": 0
          },
          "heightMm": 1500,
          "zone": "zdmvpq23"
        }
      ],
      "panels": [
        {
          "id": "modu8ylc",
          "panelId": "pbk6qb0m",
          "x": 1230,
          "y": 415
        },
        {
          "id": "m3cqdh4k",
          "panelId": "p4cpocox",
          "x": 1320,
          "y": 640,
          "rot": 90
        }
      ],
      "circuits": [
        {
          "id": "cvx3c65i",
          "name": "Sockets living room",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "ppiq5tsa"
            },
            {
              "x": 60,
              "y": 550
            },
            {
              "x": 60,
              "y": 740
            },
            {
              "point": "paqbnsed"
            },
            {
              "x": 60,
              "y": 740
            },
            {
              "x": 60,
              "y": 840
            },
            {
              "x": 900,
              "y": 840
            },
            {
              "point": "p4qk05sk"
            },
            {
              "x": 900,
              "y": 840
            },
            {
              "x": 860,
              "y": 840
            },
            {
              "x": 860,
              "y": 690
            },
            {
              "point": "pkd36iap"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 860,
              "y": 690
            },
            {
              "x": 860,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w4",
                "p": [
                  [
                    290,
                    300
                  ],
                  [
                    100,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w4",
                "p": [
                  [
                    100,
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
                "wall": "w3",
                "p": [
                  [
                    1280,
                    300
                  ],
                  [
                    440,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    440,
                    300
                  ],
                  [
                    480,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w10",
                "p": [
                  [
                    320,
                    300
                  ],
                  [
                    170,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w10",
                "p": [
                  [
                    170,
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
                "wall": "w6",
                "p": [
                  [
                    800,
                    300
                  ],
                  [
                    800,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    860,
                    520
                  ],
                  [
                    860,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    800,
                    2500
                  ],
                  [
                    1180,
                    2500
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c7wthf87",
          "name": "Sockets bedroom and office",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pbdnveyn"
            },
            {
              "x": 60,
              "y": 180
            },
            {
              "x": 60,
              "y": 400
            },
            {
              "x": 240,
              "y": 400
            },
            {
              "point": "pi7qc5k0"
            },
            {
              "x": 240,
              "y": 400
            },
            {
              "x": 420,
              "y": 400
            },
            {
              "x": 420,
              "y": 180
            },
            {
              "point": "pxl36nr5"
            },
            {
              "x": 420,
              "y": 180
            },
            {
              "x": 420,
              "y": 60
            },
            {
              "x": 490,
              "y": 60
            },
            {
              "point": "p6rmp010"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 490,
              "y": 60
            },
            {
              "x": 1340,
              "y": 60
            },
            {
              "x": 1340,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w4",
                "p": [
                  [
                    660,
                    300
                  ],
                  [
                    440,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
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
                "wall": "w5",
                "p": [
                  [
                    180,
                    300
                  ],
                  [
                    220,
                    300
                  ],
                  [
                    220,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    280,
                    400
                  ],
                  [
                    400,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    340,
                    0
                  ],
                  [
                    360,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w7",
                "p": [
                  [
                    340,
                    0
                  ],
                  [
                    340,
                    200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    360,
                    200
                  ],
                  [
                    360,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w7",
                "p": [
                  [
                    340,
                    300
                  ],
                  [
                    120,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w7",
                "p": [
                  [
                    120,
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
                "wall": "w1",
                "p": [
                  [
                    360,
                    300
                  ],
                  [
                    430,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w1",
                "p": [
                  [
                    430,
                    300
                  ],
                  [
                    1280,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2",
                "p": [
                  [
                    0,
                    300
                  ],
                  [
                    340,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    1280,
                    300
                  ],
                  [
                    1280,
                    900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2",
                "p": [
                  [
                    340,
                    900
                  ],
                  [
                    340,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    1280,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c7dlt998",
          "name": "Sockets kitchen",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pjqaxs41"
            },
            {
              "x": 1000,
              "y": 60
            },
            {
              "x": 1030,
              "y": 60
            },
            {
              "point": "pd26pvo3"
            },
            {
              "x": 1030,
              "y": 60
            },
            {
              "x": 1340,
              "y": 60
            },
            {
              "x": 1340,
              "y": 140
            },
            {
              "point": "pdzgq7f9"
            },
            {
              "x": 1340,
              "y": 140
            },
            {
              "x": 1340,
              "y": 400
            },
            {
              "x": 1190,
              "y": 400
            },
            {
              "point": "pn7xr4yb"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 1190,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w1",
                "p": [
                  [
                    940,
                    300
                  ],
                  [
                    970,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w1",
                "p": [
                  [
                    970,
                    300
                  ],
                  [
                    1280,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2",
                "p": [
                  [
                    0,
                    300
                  ],
                  [
                    80,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w2",
                "p": [
                  [
                    80,
                    300
                  ],
                  [
                    340,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    1280,
                    300
                  ],
                  [
                    1130,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    1130,
                    300
                  ],
                  [
                    1130,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cfnz3390",
          "name": "Hob (2 phases)",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pkta58q2"
            }
          ],
          "layer": "floor",
          "run": [
            {
              "x": 1260,
              "y": 60
            },
            {
              "x": 1340,
              "y": 60
            },
            {
              "x": 1340,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w1",
                "p": [
                  [
                    1200,
                    300
                  ],
                  [
                    1280,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2",
                "p": [
                  [
                    0,
                    300
                  ],
                  [
                    340,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    1280,
                    300
                  ],
                  [
                    1280,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2",
                "p": [
                  [
                    340,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    1280,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "crgrpp9y",
          "name": "Oven",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p9pwzdiy"
            }
          ],
          "layer": "floor",
          "run": [
            {
              "x": 1340,
              "y": 310
            },
            {
              "x": 1340,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w2",
                "p": [
                  [
                    250,
                    300
                  ],
                  [
                    340,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    1280,
                    300
                  ],
                  [
                    1280,
                    900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2",
                "p": [
                  [
                    340,
                    900
                  ],
                  [
                    340,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    1280,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cdndj005",
          "name": "Dishwasher",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pm9q4mp5"
            }
          ],
          "layer": "floor",
          "run": [
            {
              "x": 960,
              "y": 170
            },
            {
              "x": 960,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    110,
                    300
                  ],
                  [
                    110,
                    2300
                  ],
                  [
                    340,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    900,
                    2300
                  ],
                  [
                    1180,
                    2300
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c3tk630d",
          "name": "Washing machine",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pgneg7qn"
            }
          ],
          "layer": "floor",
          "run": [
            {
              "x": 770,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    710,
                    300
                  ],
                  [
                    710,
                    2300
                  ],
                  [
                    1180,
                    2300
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c02crykq",
          "name": "Bathroom socket",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p9p0lsjo"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 720,
              "y": 260
            },
            {
              "x": 720,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    200,
                    300
                  ],
                  [
                    340,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    300
                  ],
                  [
                    660,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    340,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    2300
                  ],
                  [
                    1180,
                    2300
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cqmnavq3",
          "name": "Water heater",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pql07a3c"
            }
          ],
          "layer": "floor",
          "run": [
            {
              "x": 940,
              "y": 520
            },
            {
              "x": 1150,
              "y": 520
            },
            {
              "x": 1150,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w6",
                "p": [
                  [
                    880,
                    300
                  ],
                  [
                    880,
                    2500
                  ],
                  [
                    1090,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    1150,
                    520
                  ],
                  [
                    1150,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    1090,
                    2500
                  ],
                  [
                    1180,
                    2500
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cpnl6p4o",
          "name": "Utility sockets",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p9j3h5r0"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 1100,
              "y": 520
            },
            {
              "x": 1240,
              "y": 520
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w6",
                "p": [
                  [
                    1040,
                    300
                  ],
                  [
                    1180,
                    300
                  ],
                  [
                    1180,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    1240,
                    520
                  ],
                  [
                    1240,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    1180,
                    0
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "ckfoxkxj",
          "name": "Network",
          "medium": "network",
          "topology": "star",
          "cable": "Cat6",
          "color": "#2563eb",
          "nodes": [
            {
              "point": "pwey6nkp"
            },
            {
              "point": "pd69fyti"
            },
            {
              "point": "ppb9nz31"
            },
            {
              "point": "pckuocme"
            }
          ],
          "layer": "walls",
          "bends": {
            "pwey6nkp": [
              {
                "x": 120,
                "y": 500
              },
              {
                "x": 1050,
                "y": 500
              },
              {
                "x": 1050,
                "y": 520
              },
              {
                "x": 1340,
                "y": 520
              },
              {
                "x": 1340,
                "y": 650
              }
            ],
            "pd69fyti": [
              {
                "x": 650,
                "y": 60
              },
              {
                "x": 1340,
                "y": 60
              },
              {
                "x": 1340,
                "y": 650
              }
            ],
            "ppb9nz31": [
              {
                "x": 520,
                "y": 840
              },
              {
                "x": 1340,
                "y": 840
              },
              {
                "x": 1340,
                "y": 650
              }
            ],
            "pckuocme": [
              {
                "x": 700,
                "y": 440
              },
              {
                "x": 1050,
                "y": 440
              },
              {
                "x": 1050,
                "y": 520
              },
              {
                "x": 1340,
                "y": 520
              },
              {
                "x": 1340,
                "y": 650
              }
            ]
          },
          "panel": "m3cqdh4k",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    60,
                    300
                  ],
                  [
                    60,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    120,
                    400
                  ],
                  [
                    120,
                    500
                  ],
                  [
                    1050,
                    500
                  ],
                  [
                    1050,
                    520
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6",
                "p": [
                  [
                    990,
                    2500
                  ],
                  [
                    990,
                    2400
                  ],
                  [
                    1280,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2",
                "p": [
                  [
                    460,
                    2400
                  ],
                  [
                    590,
                    2400
                  ],
                  [
                    590,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w1",
                "p": [
                  [
                    590,
                    300
                  ],
                  [
                    590,
                    0
                  ],
                  [
                    1280,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2",
                "p": [
                  [
                    0,
                    0
                  ],
                  [
                    350,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    1340,
                    410
                  ],
                  [
                    1340,
                    510
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2",
                "p": [
                  [
                    450,
                    0
                  ],
                  [
                    590,
                    0
                  ],
                  [
                    590,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    820,
                    300
                  ],
                  [
                    820,
                    100
                  ],
                  [
                    0,
                    100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2",
                "p": [
                  [
                    780,
                    100
                  ],
                  [
                    590,
                    100
                  ],
                  [
                    590,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    700,
                    440
                  ],
                  [
                    1050,
                    440
                  ],
                  [
                    1050,
                    520
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6",
                "p": [
                  [
                    990,
                    2500
                  ],
                  [
                    990,
                    2400
                  ],
                  [
                    1280,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2",
                "p": [
                  [
                    460,
                    2400
                  ],
                  [
                    590,
                    2400
                  ],
                  [
                    590,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c8ca4kj0",
          "name": "TV antenna",
          "medium": "coax",
          "topology": "star",
          "cable": "RG6",
          "color": "#9333ea",
          "nodes": [
            {
              "point": "p0873og0"
            },
            {
              "point": "pi4ffxwy"
            }
          ],
          "layer": "walls",
          "bends": {
            "p0873og0": [
              {
                "x": 180,
                "y": 510
              },
              {
                "x": 570,
                "y": 510
              },
              {
                "x": 570,
                "y": 520
              },
              {
                "x": 1340,
                "y": 520
              },
              {
                "x": 1340,
                "y": 650
              }
            ],
            "pi4ffxwy": [
              {
                "x": 470,
                "y": 840
              },
              {
                "x": 1340,
                "y": 840
              },
              {
                "x": 1340,
                "y": 650
              }
            ]
          },
          "panel": "m3cqdh4k",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    120,
                    300
                  ],
                  [
                    120,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    180,
                    400
                  ],
                  [
                    180,
                    510
                  ],
                  [
                    570,
                    510
                  ],
                  [
                    570,
                    520
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6",
                "p": [
                  [
                    510,
                    2500
                  ],
                  [
                    510,
                    2300
                  ],
                  [
                    1280,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2",
                "p": [
                  [
                    460,
                    2300
                  ],
                  [
                    460,
                    1300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6",
                "p": [
                  [
                    1280,
                    1300
                  ],
                  [
                    1280,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2",
                "p": [
                  [
                    460,
                    1000
                  ],
                  [
                    590,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    870,
                    300
                  ],
                  [
                    870,
                    500
                  ],
                  [
                    0,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2",
                "p": [
                  [
                    780,
                    500
                  ],
                  [
                    780,
                    900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    0,
                    900
                  ],
                  [
                    0,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2",
                "p": [
                  [
                    780,
                    1000
                  ],
                  [
                    590,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cmdeo5fm",
          "name": "Fibre",
          "medium": "fiber",
          "topology": "star",
          "cable": "OS2 single-mode",
          "color": "#0f9d58",
          "nodes": [
            {
              "point": "ps801lbz"
            }
          ],
          "layer": "walls",
          "bends": {
            "ps801lbz": [
              {
                "x": 1340,
                "y": 720
              },
              {
                "x": 1340,
                "y": 650
              }
            ]
          },
          "panel": "m3cqdh4k",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w2",
                "p": [
                  [
                    660,
                    300
                  ],
                  [
                    600,
                    300
                  ],
                  [
                    600,
                    1000
                  ],
                  [
                    590,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "ca139wsv",
          "name": "Lighting Bedroom 1",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pcolsp43"
            }
          ],
          "layer": "ceiling",
          "run": [
            {
              "x": 240,
              "y": 240
            },
            {
              "x": 390,
              "y": 240
            },
            {
              "x": 390,
              "y": 400
            },
            {
              "x": 1220,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "top",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "c",
                "p": [
                  [
                    240,
                    240
                  ],
                  [
                    390,
                    240
                  ],
                  [
                    390,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    330,
                    2500
                  ],
                  [
                    660,
                    2500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    340,
                    2500
                  ],
                  [
                    340,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    2400
                  ],
                  [
                    1160,
                    2400
                  ],
                  [
                    1160,
                    1900
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cs6hkxn6",
          "name": "Switch Bedroom 1",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "p4wl8tr1"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 280,
              "y": 400
            },
            {
              "x": 1220,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "top",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    220,
                    1000
                  ],
                  [
                    220,
                    2400
                  ],
                  [
                    1160,
                    2400
                  ],
                  [
                    1160,
                    1900
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c47urfwq",
          "name": "Lighting Office",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pnuimcsf"
            }
          ],
          "layer": "ceiling",
          "run": [
            {
              "x": 570,
              "y": 230
            },
            {
              "x": 690,
              "y": 230
            },
            {
              "x": 690,
              "y": 400
            },
            {
              "x": 1220,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "top",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "c",
                "p": [
                  [
                    570,
                    230
                  ],
                  [
                    690,
                    230
                  ],
                  [
                    690,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    630,
                    2500
                  ],
                  [
                    660,
                    2500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    340,
                    2500
                  ],
                  [
                    340,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    2400
                  ],
                  [
                    1160,
                    2400
                  ],
                  [
                    1160,
                    1900
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "crib913g",
          "name": "Switch Office",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pjgcc0mo"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 580,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    520,
                    1000
                  ],
                  [
                    520,
                    2400
                  ],
                  [
                    1170,
                    2400
                  ],
                  [
                    1170,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cyg7c3jt",
          "name": "Lighting Bathroom",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "po7tfze1"
            }
          ],
          "layer": "ceiling",
          "run": [
            {
              "x": 840,
              "y": 200
            },
            {
              "x": 840,
              "y": 400
            },
            {
              "x": 1220,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "top",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "c",
                "p": [
                  [
                    840,
                    200
                  ],
                  [
                    840,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    780,
                    2500
                  ],
                  [
                    780,
                    2400
                  ],
                  [
                    1160,
                    2400
                  ],
                  [
                    1160,
                    1900
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c0ia344x",
          "name": "Switch Bathroom",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pxkdxgqz"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 900,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    840,
                    1100
                  ],
                  [
                    900,
                    1100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    340,
                    1100
                  ],
                  [
                    340,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    900,
                    2400
                  ],
                  [
                    1170,
                    2400
                  ],
                  [
                    1170,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cmz9611i",
          "name": "Lighting Kitchen",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "phcilj6k"
            }
          ],
          "layer": "ceiling",
          "run": [
            {
              "x": 1100,
              "y": 240
            },
            {
              "x": 1100,
              "y": 400
            },
            {
              "x": 1220,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "top",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "c",
                "p": [
                  [
                    1100,
                    240
                  ],
                  [
                    1100,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    1040,
                    2500
                  ],
                  [
                    1040,
                    2400
                  ],
                  [
                    1160,
                    2400
                  ],
                  [
                    1160,
                    1900
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cugroldw",
          "name": "Switch Kitchen",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pors2tbs"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 1040,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    980,
                    1000
                  ],
                  [
                    980,
                    2400
                  ],
                  [
                    1170,
                    2400
                  ],
                  [
                    1170,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c44q07mj",
          "name": "Lighting Living room",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pliv5r6d"
            },
            {
              "x": 720,
              "y": 670
            },
            {
              "x": 400,
              "y": 670
            },
            {
              "x": 400,
              "y": 640
            },
            {
              "point": "pjvmg3vu"
            }
          ],
          "layer": "ceiling",
          "run": [
            {
              "x": 720,
              "y": 670
            },
            {
              "x": 850,
              "y": 670
            },
            {
              "x": 850,
              "y": 400
            },
            {
              "x": 1220,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "top",
          "entryAuto": true,
          "feed": "pliv5r6d",
          "legs": [
            [
              {
                "k": "c",
                "p": [
                  [
                    720,
                    670
                  ],
                  [
                    400,
                    670
                  ],
                  [
                    400,
                    640
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    720,
                    670
                  ],
                  [
                    850,
                    670
                  ],
                  [
                    850,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    790,
                    2500
                  ],
                  [
                    790,
                    2400
                  ],
                  [
                    1160,
                    2400
                  ],
                  [
                    1160,
                    1900
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c5iqtdwp",
          "name": "Switch Living room",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pbuizczb"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 580,
              "y": 520
            },
            {
              "x": 690,
              "y": 520
            },
            {
              "x": 690,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w6",
                "p": [
                  [
                    520,
                    1100
                  ],
                  [
                    520,
                    2500
                  ],
                  [
                    630,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    690,
                    520
                  ],
                  [
                    690,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    630,
                    2500
                  ],
                  [
                    660,
                    2500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    340,
                    2500
                  ],
                  [
                    340,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    2400
                  ],
                  [
                    1170,
                    2400
                  ],
                  [
                    1170,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c9agw6tp",
          "name": "Lighting Utility room",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "plo8r3bg"
            }
          ],
          "layer": "ceiling",
          "run": [
            {
              "x": 1100,
              "y": 680
            },
            {
              "x": 1100,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "c",
                "p": [
                  [
                    1100,
                    680
                  ],
                  [
                    1100,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    1040,
                    2500
                  ],
                  [
                    1040,
                    2400
                  ],
                  [
                    1170,
                    2400
                  ],
                  [
                    1170,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c8io8q6z",
          "name": "Switch Utility room",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "p7upe3or"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 1060,
              "y": 520
            },
            {
              "x": 1250,
              "y": 520
            },
            {
              "x": 1250,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w6",
                "p": [
                  [
                    1000,
                    1100
                  ],
                  [
                    1190,
                    1100
                  ],
                  [
                    1190,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    1250,
                    520
                  ],
                  [
                    1250,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    1190,
                    2500
                  ],
                  [
                    1190,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c3zsdthx",
          "name": "Lighting Hall",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pqrni8uj"
            },
            {
              "x": 200,
              "y": 460
            },
            {
              "x": 470,
              "y": 460
            },
            {
              "point": "phlt1hhr"
            },
            {
              "x": 470,
              "y": 460
            },
            {
              "x": 740,
              "y": 460
            },
            {
              "point": "phj6wh9u"
            },
            {
              "x": 740,
              "y": 460
            },
            {
              "x": 1000,
              "y": 460
            },
            {
              "point": "p6pjs8qd"
            }
          ],
          "layer": "ceiling",
          "run": [
            {
              "x": 1000,
              "y": 460
            },
            {
              "x": 1140,
              "y": 460
            },
            {
              "x": 1140,
              "y": 400
            },
            {
              "x": 1220,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "top",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "c",
                "p": [
                  [
                    200,
                    460
                  ],
                  [
                    470,
                    460
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    470,
                    460
                  ],
                  [
                    740,
                    460
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    740,
                    460
                  ],
                  [
                    1000,
                    460
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    1000,
                    460
                  ],
                  [
                    1140,
                    460
                  ],
                  [
                    1140,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    1080,
                    2500
                  ],
                  [
                    1080,
                    2400
                  ],
                  [
                    1160,
                    2400
                  ],
                  [
                    1160,
                    1900
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "clwqnc2a",
          "name": "Switch Hall",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pfijmcmj"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 1020,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    960,
                    1100
                  ],
                  [
                    960,
                    2400
                  ],
                  [
                    1170,
                    2400
                  ],
                  [
                    1170,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cpb2hsb4",
          "name": "Speaker SP3",
          "medium": "audio",
          "topology": "star",
          "cable": "2x1.5 mm² speaker cable",
          "color": "#0d9488",
          "nodes": [
            {
              "point": "p1n3c22l"
            }
          ],
          "layer": "walls",
          "bends": {
            "p1n3c22l": [
              {
                "x": 110,
                "y": 520
              },
              {
                "x": 60,
                "y": 520
              },
              {
                "x": 60,
                "y": 840
              },
              {
                "x": 300,
                "y": 840
              }
            ]
          },
          "hub": "pb51loui",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w6",
                "p": [
                  [
                    50,
                    2000
                  ],
                  [
                    0,
                    2000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w4",
                "p": [
                  [
                    320,
                    2000
                  ],
                  [
                    320,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6",
                "p": [
                  [
                    0,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w4",
                "p": [
                  [
                    320,
                    400
                  ],
                  [
                    0,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    1280,
                    400
                  ],
                  [
                    1040,
                    400
                  ],
                  [
                    1040,
                    300
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cojtfrfi",
          "name": "Speaker SP1",
          "medium": "audio",
          "topology": "star",
          "cable": "2x1.5 mm² speaker cable",
          "color": "#0d9488",
          "nodes": [
            {
              "point": "pu4jtpw9"
            }
          ],
          "layer": "walls",
          "bends": {
            "pu4jtpw9": [
              {
                "x": 370,
                "y": 840
              },
              {
                "x": 340,
                "y": 840
              }
            ]
          },
          "hub": "p29g3kyn",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    970,
                    1900
                  ],
                  [
                    970,
                    400
                  ],
                  [
                    1000,
                    400
                  ],
                  [
                    1000,
                    300
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "clcki7qb",
          "name": "Speaker SP2",
          "medium": "audio",
          "topology": "star",
          "cable": "2x1.5 mm² speaker cable",
          "color": "#0d9488",
          "nodes": [
            {
              "point": "ppt4q1wg"
            }
          ],
          "layer": "walls",
          "bends": {
            "ppt4q1wg": [
              {
                "x": 800,
                "y": 840
              },
              {
                "x": 400,
                "y": 840
              }
            ]
          },
          "hub": "pwclndx6",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    540,
                    2000
                  ],
                  [
                    540,
                    400
                  ],
                  [
                    940,
                    400
                  ],
                  [
                    940,
                    300
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "coce3ttj",
          "name": "Speaker SP4",
          "medium": "audio",
          "topology": "star",
          "cable": "2x1.5 mm² speaker cable",
          "color": "#0d9488",
          "nodes": [
            {
              "point": "pfu12m25"
            }
          ],
          "layer": "walls",
          "bends": {
            "pfu12m25": [
              {
                "x": 810,
                "y": 520
              },
              {
                "x": 860,
                "y": 520
              },
              {
                "x": 860,
                "y": 840
              },
              {
                "x": 430,
                "y": 840
              }
            ]
          },
          "hub": "p1xqpgj8",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w6",
                "p": [
                  [
                    750,
                    2000
                  ],
                  [
                    750,
                    200
                  ],
                  [
                    800,
                    200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w10",
                "p": [
                  [
                    0,
                    200
                  ],
                  [
                    320,
                    200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    480,
                    200
                  ],
                  [
                    910,
                    200
                  ],
                  [
                    910,
                    300
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "ccnzxtly",
          "name": "Thermostat: TH1",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pcc6hubn"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 720,
              "y": 90
            },
            {
              "x": 720,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    30,
                    1500
                  ],
                  [
                    340,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    1500
                  ],
                  [
                    660,
                    2200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    340,
                    2200
                  ],
                  [
                    340,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    2300
                  ],
                  [
                    1150,
                    2300
                  ],
                  [
                    1150,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c7wz6ami",
          "name": "Thermostat: TH2",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "piaohy6p"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 720,
              "y": 90
            },
            {
              "x": 720,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    30,
                    1500
                  ],
                  [
                    340,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    1500
                  ],
                  [
                    660,
                    2200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    340,
                    2200
                  ],
                  [
                    340,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    2300
                  ],
                  [
                    1150,
                    2300
                  ],
                  [
                    1150,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c4pkzqk8",
          "name": "Thermostat: TH3",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "puum5mha"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 720,
              "y": 90
            },
            {
              "x": 720,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    30,
                    1500
                  ],
                  [
                    340,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    1500
                  ],
                  [
                    660,
                    2200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    340,
                    2200
                  ],
                  [
                    340,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    2300
                  ],
                  [
                    1150,
                    2300
                  ],
                  [
                    1150,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "ch8s8z8t",
          "name": "Thermostat: TH4",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pasas8st"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 720,
              "y": 90
            },
            {
              "x": 720,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    30,
                    1500
                  ],
                  [
                    340,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    1500
                  ],
                  [
                    660,
                    2200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    340,
                    2200
                  ],
                  [
                    340,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    2300
                  ],
                  [
                    1150,
                    2300
                  ],
                  [
                    1150,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cend9s9k",
          "name": "Thermostat: TH5",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pygqfz3u"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 720,
              "y": 90
            },
            {
              "x": 720,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    30,
                    1500
                  ],
                  [
                    340,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    1500
                  ],
                  [
                    660,
                    2200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    340,
                    2200
                  ],
                  [
                    340,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    2300
                  ],
                  [
                    1150,
                    2300
                  ],
                  [
                    1150,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cfrhzdbc",
          "name": "Thermostat: TH6",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pwmj1aao"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 720,
              "y": 90
            },
            {
              "x": 720,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    30,
                    1500
                  ],
                  [
                    340,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    1500
                  ],
                  [
                    660,
                    2200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    340,
                    2200
                  ],
                  [
                    340,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    2300
                  ],
                  [
                    1150,
                    2300
                  ],
                  [
                    1150,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "chnnywrg",
          "name": "Thermostat: TH7",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "phcei2kb"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 720,
              "y": 90
            },
            {
              "x": 720,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    30,
                    1500
                  ],
                  [
                    340,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    1500
                  ],
                  [
                    660,
                    2200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    340,
                    2200
                  ],
                  [
                    340,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    2300
                  ],
                  [
                    1150,
                    2300
                  ],
                  [
                    1150,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cnmnj8o5",
          "name": "Thermostat: TH8",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pckmnn9q"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 720,
              "y": 90
            },
            {
              "x": 720,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    30,
                    1500
                  ],
                  [
                    340,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    1500
                  ],
                  [
                    660,
                    2200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    340,
                    2200
                  ],
                  [
                    340,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    2300
                  ],
                  [
                    1150,
                    2300
                  ],
                  [
                    1150,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "coeorxez",
          "name": "Thermostat: TH9",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pfle32zx"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 720,
              "y": 90
            },
            {
              "x": 720,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    30,
                    1500
                  ],
                  [
                    340,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    1500
                  ],
                  [
                    660,
                    2200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    340,
                    2200
                  ],
                  [
                    340,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    2300
                  ],
                  [
                    1150,
                    2300
                  ],
                  [
                    1150,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cdyaox1g",
          "name": "Thermostat: TH10",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pynlekk1"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 720,
              "y": 90
            },
            {
              "x": 720,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    30,
                    1500
                  ],
                  [
                    340,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    1500
                  ],
                  [
                    660,
                    2200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    340,
                    2200
                  ],
                  [
                    340,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    2300
                  ],
                  [
                    1150,
                    2300
                  ],
                  [
                    1150,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "ckyr2ccv",
          "name": "Thermostat: TH11",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pjgutz6u"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 720,
              "y": 90
            },
            {
              "x": 720,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ],
          "panel": "modu8ylc",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    30,
                    1500
                  ],
                  [
                    340,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    1500
                  ],
                  [
                    660,
                    2200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    340,
                    2200
                  ],
                  [
                    340,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    2300
                  ],
                  [
                    1150,
                    2300
                  ],
                  [
                    1150,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cey0oggc",
          "name": "Thermostat: TH12",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p355jfcv"
            }
          ],
          "layer": "walls",
          "panel": "modu8ylc",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    30,
                    1500
                  ],
                  [
                    340,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    1500
                  ],
                  [
                    660,
                    2200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    340,
                    2200
                  ],
                  [
                    340,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    660,
                    2300
                  ],
                  [
                    1150,
                    2300
                  ],
                  [
                    1150,
                    1000
                  ],
                  [
                    1180,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 720,
              "y": 90
            },
            {
              "x": 720,
              "y": 400
            },
            {
              "x": 1240,
              "y": 400
            }
          ]
        }
      ],
      "image": {
        "data": "data:image/png;base64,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",
        "w": 1400,
        "h": 900
      },
      "ceilingHeightMm": 2500,
      "walls": [
        {
          "id": "w1",
          "x1": 60,
          "y1": 60,
          "x2": 1340,
          "y2": 60,
          "thicknessMm": 200,
          "heightMm": 2500
        },
        {
          "id": "w2",
          "x1": 1340,
          "y1": 60,
          "x2": 1340,
          "y2": 840,
          "thicknessMm": 200,
          "heightMm": 2500
        },
        {
          "id": "w3",
          "x1": 1340,
          "y1": 840,
          "x2": 60,
          "y2": 840,
          "thicknessMm": 200,
          "heightMm": 2500
        },
        {
          "id": "w4",
          "x1": 60,
          "y1": 840,
          "x2": 60,
          "y2": 60,
          "thicknessMm": 200,
          "heightMm": 2500
        },
        {
          "id": "w5",
          "x1": 60,
          "y1": 400,
          "x2": 1340,
          "y2": 400,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "w6",
          "x1": 60,
          "y1": 520,
          "x2": 1340,
          "y2": 520,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "w7",
          "x1": 420,
          "y1": 60,
          "x2": 420,
          "y2": 400,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "w8",
          "x1": 720,
          "y1": 60,
          "x2": 720,
          "y2": 400,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "w9",
          "x1": 960,
          "y1": 60,
          "x2": 960,
          "y2": 400,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "w10",
          "x1": 860,
          "y1": 520,
          "x2": 860,
          "y2": 840,
          "thicknessMm": 100,
          "heightMm": 2500
        }
      ],
      "openings": [
        {
          "id": "ow10",
          "wallId": "w1",
          "kind": "window",
          "t": 0.1406,
          "widthMm": 1800,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "ow11",
          "wallId": "w1",
          "kind": "window",
          "t": 0.3984,
          "widthMm": 1400,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "ow12",
          "wallId": "w1",
          "kind": "window",
          "t": 0.6094,
          "widthMm": 800,
          "heightMm": 1200,
          "sillMm": 1000
        },
        {
          "id": "ow13",
          "wallId": "w1",
          "kind": "window",
          "t": 0.8516,
          "widthMm": 2000,
          "heightMm": 1400,
          "sillMm": 800
        },
        {
          "id": "ow20",
          "wallId": "w2",
          "kind": "window",
          "t": 0.2115,
          "widthMm": 1500,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "ow21",
          "wallId": "w2",
          "kind": "opening",
          "t": 0.5128,
          "widthMm": 600,
          "heightMm": 2100,
          "sillMm": 0
        },
        {
          "id": "ow30",
          "wallId": "w3",
          "kind": "window",
          "t": 0.1875,
          "widthMm": 1000,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "ow31",
          "wallId": "w3",
          "kind": "window",
          "t": 0.5312,
          "widthMm": 2000,
          "heightMm": 1400,
          "sillMm": 800
        },
        {
          "id": "ow32",
          "wallId": "w3",
          "kind": "window",
          "t": 0.8516,
          "widthMm": 2000,
          "heightMm": 1400,
          "sillMm": 800
        },
        {
          "id": "ow40",
          "wallId": "w4",
          "kind": "window",
          "t": 0.2692,
          "widthMm": 1400,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "ow50",
          "wallId": "w5",
          "kind": "door",
          "t": 0.2188,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "ow51",
          "wallId": "w5",
          "kind": "door",
          "t": 0.4531,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "ow52",
          "wallId": "w5",
          "kind": "door",
          "t": 0.6094,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "left"
        },
        {
          "id": "ow53",
          "wallId": "w5",
          "kind": "door",
          "t": 0.8125,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "ow60",
          "wallId": "w6",
          "kind": "opening",
          "t": 0.3203,
          "widthMm": 1800,
          "heightMm": 2100,
          "sillMm": 0
        },
        {
          "id": "ow61",
          "wallId": "w6",
          "kind": "door",
          "t": 0.7344,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "left"
        }
      ],
      "rooms": [
        {
          "id": "rm0",
          "x": 240,
          "y": 320,
          "name": "Bedroom 1"
        },
        {
          "id": "rm1",
          "x": 570,
          "y": 250,
          "name": "Office"
        },
        {
          "id": "rm2",
          "x": 840,
          "y": 230,
          "name": "Bathroom"
        },
        {
          "id": "rm3",
          "x": 1150,
          "y": 205,
          "name": "Kitchen"
        },
        {
          "id": "rm4",
          "x": 700,
          "y": 460,
          "name": "Hall"
        },
        {
          "id": "rm5",
          "x": 460,
          "y": 580,
          "name": "Living room"
        },
        {
          "id": "rm6",
          "x": 1110,
          "y": 650,
          "name": "Utility room"
        }
      ],
      "objects": [
        {
          "id": "oma70g4f",
          "def": "sofa",
          "x": 660.58,
          "y": 785,
          "rot": 180,
          "label": "Sofa 1",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o659dzm5",
          "def": "tv-unit",
          "x": 496.71,
          "y": 810,
          "rot": 180,
          "label": "TV 1",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ofuw67hz",
          "def": "bookshelf",
          "x": 387.94,
          "y": 815,
          "rot": 180,
          "label": "Bookshelf 1",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "owgbp1td",
          "def": "armchair",
          "x": 467.5,
          "y": 400,
          "rot": 270,
          "label": "Armchair 1",
          "attach": {
            "wall": "w7",
            "side": 1
          }
        },
        {
          "id": "ocuhpmc8",
          "def": "fridge",
          "x": 1230.68,
          "y": 482.5,
          "rot": 180,
          "label": "Fridge-freez 1",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "oovh56uk",
          "def": "kitchen-sink",
          "x": 995,
          "y": 400,
          "rot": 270,
          "label": "Kitchen 1",
          "attach": {
            "wall": "w9",
            "side": 1
          }
        },
        {
          "id": "oxdg03ba",
          "def": "hob",
          "x": 1163.22,
          "y": 489,
          "rot": 180,
          "label": "Hob 1",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "o4tp9vj3",
          "def": "dishwasher",
          "x": 895,
          "y": 520,
          "rot": 270,
          "label": "Dishwasher 1",
          "attach": {
            "wall": "w10",
            "side": 1
          }
        },
        {
          "id": "ow2iwb8t",
          "def": "base-cabinet",
          "x": 777.08,
          "y": 485,
          "rot": 180,
          "label": "Base 1",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "onnf0q1e",
          "def": "bed",
          "x": 1230,
          "y": 651.62,
          "rot": 90,
          "label": "Bed 1",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ovrntqz4",
          "def": "nightstand",
          "x": 1310,
          "y": 564.93,
          "rot": 90,
          "label": "Nightstand 1",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "obomtfof",
          "def": "nightstand",
          "x": 1310,
          "y": 719.26,
          "rot": 90,
          "label": "Nightstand 2",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "oe3999hm",
          "def": "wardrobe",
          "x": 1147.77,
          "y": 800,
          "rot": 180,
          "label": "Wardrobe 1",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "owbe7ian",
          "def": "bed",
          "x": 1113.7,
          "y": 170,
          "rot": 0,
          "label": "Bed 2",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o19g7xht",
          "def": "nightstand",
          "x": 1009.69,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 3",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oso8tps3",
          "def": "nightstand",
          "x": 1181.12,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 4",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ou48thc6",
          "def": "wardrobe",
          "x": 1300,
          "y": 192.33,
          "rot": 90,
          "label": "Wardrobe 2",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ozar9ba4",
          "def": "bed",
          "x": 209.14,
          "y": 170,
          "rot": 0,
          "label": "Bed 3",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o4dx78ft",
          "def": "nightstand",
          "x": 109.13,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 5",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "os9o75wn",
          "def": "nightstand",
          "x": 279.9,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 6",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o9inqqq6",
          "def": "wardrobe",
          "x": 385,
          "y": 193.81,
          "rot": 90,
          "label": "Wardrobe 3",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "obz7nmsv",
          "def": "bed",
          "x": 553.81,
          "y": 170,
          "rot": 0,
          "label": "Bed 4",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "obv5ntcy",
          "def": "nightstand",
          "x": 467.14,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 7",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ohf5ptxr",
          "def": "nightstand",
          "x": 626.52,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 8",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oapt0wqd",
          "def": "wc",
          "x": 777.69,
          "y": 102.5,
          "rot": 0,
          "label": "WC 1",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "osgeelcw",
          "def": "basin",
          "x": 837.53,
          "y": 93,
          "rot": 0,
          "label": "Wash 1",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "on0azy1i",
          "def": "sofa",
          "x": 660.58,
          "y": 785,
          "rot": 180,
          "label": "Sofa 2",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ovr6sarl",
          "def": "tv-unit",
          "x": 496.71,
          "y": 810,
          "rot": 180,
          "label": "TV 2",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "odbv5uve",
          "def": "bookshelf",
          "x": 387.94,
          "y": 815,
          "rot": 180,
          "label": "Bookshelf 2",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "opd99e09",
          "def": "armchair",
          "x": 306.45,
          "y": 787.5,
          "rot": 180,
          "label": "Armchair 2",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oahlag8c",
          "def": "fridge",
          "x": 1230.68,
          "y": 482.5,
          "rot": 180,
          "label": "Fridge-freez 2",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "ovkftkw0",
          "def": "kitchen-sink",
          "x": 895,
          "y": 520,
          "rot": 270,
          "label": "Kitchen 2",
          "attach": {
            "wall": "w10",
            "side": 1
          }
        },
        {
          "id": "ocv08c3k",
          "def": "hob",
          "x": 1163.22,
          "y": 489,
          "rot": 180,
          "label": "Hob 2",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "oo9xuvkw",
          "def": "dishwasher",
          "x": 777.08,
          "y": 485,
          "rot": 180,
          "label": "Dishwasher 2",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "o3i39cqv",
          "def": "base-cabinet",
          "x": 725.52,
          "y": 485,
          "rot": 180,
          "label": "Base 2",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "o37pyfjx",
          "def": "bed",
          "x": 1230,
          "y": 651.62,
          "rot": 90,
          "label": "Bed 5",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ob3k3lxb",
          "def": "nightstand",
          "x": 1310,
          "y": 564.93,
          "rot": 90,
          "label": "Nightstand 9",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ohcj4jrc",
          "def": "nightstand",
          "x": 1310,
          "y": 719.26,
          "rot": 90,
          "label": "Nightstand 10",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "oapdowa0",
          "def": "wardrobe",
          "x": 1147.77,
          "y": 800,
          "rot": 180,
          "label": "Wardrobe 4",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o6975992",
          "def": "bed",
          "x": 1113.7,
          "y": 170,
          "rot": 0,
          "label": "Bed 6",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o828eo28",
          "def": "nightstand",
          "x": 1009.69,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 11",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o20amh78",
          "def": "nightstand",
          "x": 1181.12,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 12",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "osqnhdyw",
          "def": "wardrobe",
          "x": 1300,
          "y": 192.33,
          "rot": 90,
          "label": "Wardrobe 5",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "oyhvxrbm",
          "def": "bed",
          "x": 209.14,
          "y": 170,
          "rot": 0,
          "label": "Bed 7",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o9u2sxs3",
          "def": "nightstand",
          "x": 109.13,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 13",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "obuerarp",
          "def": "nightstand",
          "x": 279.9,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 14",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oigcbksw",
          "def": "wardrobe",
          "x": 385,
          "y": 193.81,
          "rot": 90,
          "label": "Wardrobe 6",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "o1m641tp",
          "def": "bed",
          "x": 553.81,
          "y": 170,
          "rot": 0,
          "label": "Bed 8",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oyzgoj4h",
          "def": "nightstand",
          "x": 467.14,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 15",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "odx7wqpv",
          "def": "nightstand",
          "x": 626.52,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 16",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oglzjhhe",
          "def": "wc",
          "x": 777.69,
          "y": 102.5,
          "rot": 0,
          "label": "WC 2",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o1t6payr",
          "def": "basin",
          "x": 837.53,
          "y": 93,
          "rot": 0,
          "label": "Wash 2",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o31cjxmw",
          "def": "bath",
          "x": 917.5,
          "y": 201.18,
          "rot": 90,
          "label": "Bath 1",
          "attach": {
            "wall": "w9",
            "side": -1
          }
        },
        {
          "id": "odoy6984",
          "def": "sofa",
          "x": 660.58,
          "y": 785,
          "rot": 180,
          "label": "Sofa 3",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "odxcbk5e",
          "def": "tv-unit",
          "x": 496.71,
          "y": 810,
          "rot": 180,
          "label": "TV 3",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o1qxich6",
          "def": "bookshelf",
          "x": 387.94,
          "y": 815,
          "rot": 180,
          "label": "Bookshelf 3",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oqeqinaw",
          "def": "armchair",
          "x": 306.45,
          "y": 787.5,
          "rot": 180,
          "label": "Armchair 3",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oyfw20t4",
          "def": "fridge",
          "x": 1230.68,
          "y": 482.5,
          "rot": 180,
          "label": "Fridge-freez 3",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "orx770e1",
          "def": "kitchen-sink",
          "x": 895,
          "y": 520,
          "rot": 270,
          "label": "Kitchen 3",
          "attach": {
            "wall": "w10",
            "side": 1
          }
        },
        {
          "id": "ob9cd76r",
          "def": "hob",
          "x": 1163.22,
          "y": 489,
          "rot": 180,
          "label": "Hob 3",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "orvmsw40",
          "def": "dishwasher",
          "x": 777.08,
          "y": 485,
          "rot": 180,
          "label": "Dishwasher 3",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "oc02zpnk",
          "def": "base-cabinet",
          "x": 725.52,
          "y": 485,
          "rot": 180,
          "label": "Base 3",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "o1sjdfo9",
          "def": "bed",
          "x": 1230,
          "y": 651.62,
          "rot": 90,
          "label": "Bed 9",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ossu46ef",
          "def": "nightstand",
          "x": 1310,
          "y": 564.93,
          "rot": 90,
          "label": "Nightstand 17",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "oacvebrk",
          "def": "nightstand",
          "x": 1310,
          "y": 719.26,
          "rot": 90,
          "label": "Nightstand 18",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "or5p4k25",
          "def": "wardrobe",
          "x": 1147.77,
          "y": 800,
          "rot": 180,
          "label": "Wardrobe 7",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "orzb7zs8",
          "def": "bed",
          "x": 1113.7,
          "y": 170,
          "rot": 0,
          "label": "Bed 10",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oa0m8pkg",
          "def": "nightstand",
          "x": 1009.69,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 19",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "obrxfsyh",
          "def": "nightstand",
          "x": 1181.12,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 20",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o79ir3b6",
          "def": "wardrobe",
          "x": 1300,
          "y": 192.33,
          "rot": 90,
          "label": "Wardrobe 8",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "odpthxj7",
          "def": "bed",
          "x": 209.14,
          "y": 170,
          "rot": 0,
          "label": "Bed 11",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "os67kfhb",
          "def": "nightstand",
          "x": 109.13,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 21",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o4u401m6",
          "def": "nightstand",
          "x": 279.9,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 22",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "orx3h1d0",
          "def": "wardrobe",
          "x": 385,
          "y": 193.81,
          "rot": 90,
          "label": "Wardrobe 9",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "oap8jror",
          "def": "bed",
          "x": 553.81,
          "y": 170,
          "rot": 0,
          "label": "Bed 12",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o6pdrpj3",
          "def": "nightstand",
          "x": 467.14,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 23",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oz4iarwu",
          "def": "nightstand",
          "x": 626.52,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 24",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ourulscn",
          "def": "wc",
          "x": 777.69,
          "y": 102.5,
          "rot": 0,
          "label": "WC 3",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o82grumo",
          "def": "basin",
          "x": 837.53,
          "y": 93,
          "rot": 0,
          "label": "Wash 3",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "onnpm83t",
          "def": "bath",
          "x": 917.5,
          "y": 201.18,
          "rot": 90,
          "label": "Bath 2",
          "attach": {
            "wall": "w9",
            "side": -1
          }
        },
        {
          "id": "ox9piq49",
          "def": "sofa",
          "x": 660.58,
          "y": 785,
          "rot": 180,
          "label": "Sofa 4",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ozd12csm",
          "def": "tv-unit",
          "x": 496.71,
          "y": 810,
          "rot": 180,
          "label": "TV 4",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o04k42ok",
          "def": "bookshelf",
          "x": 387.94,
          "y": 815,
          "rot": 180,
          "label": "Bookshelf 4",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o9rox10u",
          "def": "armchair",
          "x": 306.45,
          "y": 787.5,
          "rot": 180,
          "label": "Armchair 4",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "odhxbv4m",
          "def": "fridge",
          "x": 1230.68,
          "y": 482.5,
          "rot": 180,
          "label": "Fridge-freez 4",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "omv3h1c8",
          "def": "kitchen-sink",
          "x": 895,
          "y": 520,
          "rot": 270,
          "label": "Kitchen 4",
          "attach": {
            "wall": "w10",
            "side": 1
          }
        },
        {
          "id": "o9b0w45g",
          "def": "hob",
          "x": 1163.22,
          "y": 489,
          "rot": 180,
          "label": "Hob 4",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "odz9wlt9",
          "def": "dishwasher",
          "x": 777.08,
          "y": 485,
          "rot": 180,
          "label": "Dishwasher 4",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "o5btrloe",
          "def": "base-cabinet",
          "x": 725.52,
          "y": 485,
          "rot": 180,
          "label": "Base 4",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "ow0b6la5",
          "def": "bed",
          "x": 1230,
          "y": 651.62,
          "rot": 90,
          "label": "Bed 13",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "o0q4n5dl",
          "def": "nightstand",
          "x": 1310,
          "y": 564.93,
          "rot": 90,
          "label": "Nightstand 25",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "oakeo8gn",
          "def": "nightstand",
          "x": 1310,
          "y": 719.26,
          "rot": 90,
          "label": "Nightstand 26",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ocdnumob",
          "def": "wardrobe",
          "x": 1147.77,
          "y": 800,
          "rot": 180,
          "label": "Wardrobe 10",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ofiltydd",
          "def": "bed",
          "x": 1113.7,
          "y": 170,
          "rot": 0,
          "label": "Bed 14",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "opfc9vtv",
          "def": "nightstand",
          "x": 1009.69,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 27",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oms7n3kf",
          "def": "nightstand",
          "x": 1181.12,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 28",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oyic1jrp",
          "def": "wardrobe",
          "x": 1300,
          "y": 192.33,
          "rot": 90,
          "label": "Wardrobe 11",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ovk0eujs",
          "def": "bed",
          "x": 209.14,
          "y": 170,
          "rot": 0,
          "label": "Bed 15",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o3yprde7",
          "def": "nightstand",
          "x": 109.13,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 29",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "otm7jf8u",
          "def": "nightstand",
          "x": 279.9,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 30",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o85ngqij",
          "def": "wardrobe",
          "x": 385,
          "y": 193.81,
          "rot": 90,
          "label": "Wardrobe 12",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "oswzgk6k",
          "def": "bed",
          "x": 553.81,
          "y": 170,
          "rot": 0,
          "label": "Bed 16",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ox5t1c94",
          "def": "nightstand",
          "x": 467.14,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 31",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "om0q6nbh",
          "def": "nightstand",
          "x": 626.52,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 32",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oxp1r6xr",
          "def": "wc",
          "x": 777.69,
          "y": 102.5,
          "rot": 0,
          "label": "WC 4",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ob9zcu0r",
          "def": "basin",
          "x": 837.53,
          "y": 93,
          "rot": 0,
          "label": "Wash 4",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oqn3pfcx",
          "def": "bath",
          "x": 917.5,
          "y": 201.18,
          "rot": 90,
          "label": "Bath 3",
          "attach": {
            "wall": "w9",
            "side": -1
          }
        },
        {
          "id": "o3blz4it",
          "def": "sofa",
          "x": 660.58,
          "y": 785,
          "rot": 180,
          "label": "Sofa 5",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ojkv4qu1",
          "def": "tv-unit",
          "x": 496.71,
          "y": 810,
          "rot": 180,
          "label": "TV 5",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ogbja0kz",
          "def": "bookshelf",
          "x": 387.94,
          "y": 815,
          "rot": 180,
          "label": "Bookshelf 5",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o8k0wrjf",
          "def": "armchair",
          "x": 306.45,
          "y": 787.5,
          "rot": 180,
          "label": "Armchair 5",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oq42qbnn",
          "def": "fridge",
          "x": 1230.68,
          "y": 482.5,
          "rot": 180,
          "label": "Fridge-freez 5",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "okf82cvc",
          "def": "kitchen-sink",
          "x": 895,
          "y": 520,
          "rot": 270,
          "label": "Kitchen 5",
          "attach": {
            "wall": "w10",
            "side": 1
          }
        },
        {
          "id": "oxt3av4c",
          "def": "hob",
          "x": 1163.22,
          "y": 489,
          "rot": 180,
          "label": "Hob 5",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "oiwnlwgj",
          "def": "dishwasher",
          "x": 777.08,
          "y": 485,
          "rot": 180,
          "label": "Dishwasher 5",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "ot5tz40e",
          "def": "base-cabinet",
          "x": 725.52,
          "y": 485,
          "rot": 180,
          "label": "Base 5",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "ofg2jzsf",
          "def": "bed",
          "x": 1230,
          "y": 651.62,
          "rot": 90,
          "label": "Bed 17",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ojnl6abt",
          "def": "nightstand",
          "x": 1310,
          "y": 564.93,
          "rot": 90,
          "label": "Nightstand 33",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "oy4zy39i",
          "def": "nightstand",
          "x": 1310,
          "y": 719.26,
          "rot": 90,
          "label": "Nightstand 34",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ocw9quqq",
          "def": "wardrobe",
          "x": 1147.77,
          "y": 800,
          "rot": 180,
          "label": "Wardrobe 13",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "onv978yn",
          "def": "bed",
          "x": 1113.7,
          "y": 170,
          "rot": 0,
          "label": "Bed 18",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oml79njp",
          "def": "nightstand",
          "x": 1009.69,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 35",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o5u86b0i",
          "def": "nightstand",
          "x": 1181.12,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 36",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o6iz3zz5",
          "def": "wardrobe",
          "x": 1300,
          "y": 192.33,
          "rot": 90,
          "label": "Wardrobe 14",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ovrijdrx",
          "def": "bed",
          "x": 209.14,
          "y": 170,
          "rot": 0,
          "label": "Bed 19",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "onr1eqik",
          "def": "nightstand",
          "x": 109.13,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 37",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oscnkb8f",
          "def": "nightstand",
          "x": 279.9,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 38",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ok1hzka2",
          "def": "wardrobe",
          "x": 385,
          "y": 193.81,
          "rot": 90,
          "label": "Wardrobe 15",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "on61a5pm",
          "def": "bed",
          "x": 553.81,
          "y": 170,
          "rot": 0,
          "label": "Bed 20",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oeg809e8",
          "def": "nightstand",
          "x": 467.14,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 39",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "obk6o1bg",
          "def": "nightstand",
          "x": 626.52,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 40",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oz3gpnhh",
          "def": "wc",
          "x": 777.69,
          "y": 102.5,
          "rot": 0,
          "label": "WC 5",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o1vxzecg",
          "def": "basin",
          "x": 837.53,
          "y": 93,
          "rot": 0,
          "label": "Wash 5",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "okcvi5u0",
          "def": "bath",
          "x": 917.5,
          "y": 201.18,
          "rot": 90,
          "label": "Bath 4",
          "attach": {
            "wall": "w9",
            "side": -1
          }
        },
        {
          "id": "o3kfvroj",
          "def": "sofa",
          "x": 660.58,
          "y": 785,
          "rot": 180,
          "label": "Sofa 6",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ouwyq5gr",
          "def": "tv-unit",
          "x": 496.71,
          "y": 810,
          "rot": 180,
          "label": "TV 6",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o9dxsh39",
          "def": "bookshelf",
          "x": 387.94,
          "y": 815,
          "rot": 180,
          "label": "Bookshelf 6",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "obcxe9qp",
          "def": "armchair",
          "x": 306.45,
          "y": 787.5,
          "rot": 180,
          "label": "Armchair 6",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "obycuxlk",
          "def": "fridge",
          "x": 1230.68,
          "y": 482.5,
          "rot": 180,
          "label": "Fridge-freez 6",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "ox3t1jgm",
          "def": "kitchen-sink",
          "x": 895,
          "y": 520,
          "rot": 270,
          "label": "Kitchen 6",
          "attach": {
            "wall": "w10",
            "side": 1
          }
        },
        {
          "id": "okj1vsg8",
          "def": "hob",
          "x": 1163.22,
          "y": 489,
          "rot": 180,
          "label": "Hob 6",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "oym2ol2m",
          "def": "dishwasher",
          "x": 777.08,
          "y": 485,
          "rot": 180,
          "label": "Dishwasher 6",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "ofx5zf8x",
          "def": "base-cabinet",
          "x": 725.52,
          "y": 485,
          "rot": 180,
          "label": "Base 6",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "o5r821gk",
          "def": "bed",
          "x": 1230,
          "y": 651.62,
          "rot": 90,
          "label": "Bed 21",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ogh1hwx8",
          "def": "nightstand",
          "x": 1310,
          "y": 564.93,
          "rot": 90,
          "label": "Nightstand 41",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "om6h0an1",
          "def": "nightstand",
          "x": 1310,
          "y": 719.26,
          "rot": 90,
          "label": "Nightstand 42",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "orqrw2df",
          "def": "wardrobe",
          "x": 1147.77,
          "y": 800,
          "rot": 180,
          "label": "Wardrobe 16",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ol5jbgzm",
          "def": "bed",
          "x": 1113.7,
          "y": 170,
          "rot": 0,
          "label": "Bed 22",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "otzqd2tv",
          "def": "nightstand",
          "x": 1009.69,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 43",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "osqxpqav",
          "def": "nightstand",
          "x": 1181.12,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 44",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oiiel2h2",
          "def": "wardrobe",
          "x": 1300,
          "y": 192.33,
          "rot": 90,
          "label": "Wardrobe 17",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "odm3bfsl",
          "def": "bed",
          "x": 209.14,
          "y": 170,
          "rot": 0,
          "label": "Bed 23",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ojojf7e1",
          "def": "nightstand",
          "x": 109.13,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 45",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oz7uya2k",
          "def": "nightstand",
          "x": 279.9,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 46",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "owhmnz3m",
          "def": "wardrobe",
          "x": 385,
          "y": 193.81,
          "rot": 90,
          "label": "Wardrobe 18",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "o5mndrcg",
          "def": "bed",
          "x": 553.81,
          "y": 170,
          "rot": 0,
          "label": "Bed 24",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o6168tto",
          "def": "nightstand",
          "x": 467.14,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 47",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oiv3vj22",
          "def": "nightstand",
          "x": 626.52,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 48",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oo51jysk",
          "def": "wc",
          "x": 777.69,
          "y": 102.5,
          "rot": 0,
          "label": "WC 6",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o2562law",
          "def": "basin",
          "x": 837.53,
          "y": 93,
          "rot": 0,
          "label": "Wash 6",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "op6pgf8f",
          "def": "bath",
          "x": 917.5,
          "y": 201.18,
          "rot": 90,
          "label": "Bath 5",
          "attach": {
            "wall": "w9",
            "side": -1
          }
        },
        {
          "id": "osjs54w7",
          "def": "sofa",
          "x": 660.58,
          "y": 785,
          "rot": 180,
          "label": "Sofa 7",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oidene3e",
          "def": "tv-unit",
          "x": 496.71,
          "y": 810,
          "rot": 180,
          "label": "TV 7",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "orlg3qdc",
          "def": "bookshelf",
          "x": 387.94,
          "y": 815,
          "rot": 180,
          "label": "Bookshelf 7",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o1quglia",
          "def": "armchair",
          "x": 306.45,
          "y": 787.5,
          "rot": 180,
          "label": "Armchair 7",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ofqtwx6r",
          "def": "fridge",
          "x": 1230.68,
          "y": 482.5,
          "rot": 180,
          "label": "Fridge-freez 7",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "oy11rlpa",
          "def": "kitchen-sink",
          "x": 895,
          "y": 520,
          "rot": 270,
          "label": "Kitchen 7",
          "attach": {
            "wall": "w10",
            "side": 1
          }
        },
        {
          "id": "ozvr3ovf",
          "def": "hob",
          "x": 1163.22,
          "y": 489,
          "rot": 180,
          "label": "Hob 7",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "oeqk6gre",
          "def": "dishwasher",
          "x": 777.08,
          "y": 485,
          "rot": 180,
          "label": "Dishwasher 7",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "ohucer67",
          "def": "base-cabinet",
          "x": 725.52,
          "y": 485,
          "rot": 180,
          "label": "Base 7",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "omefvozf",
          "def": "bed",
          "x": 1230,
          "y": 651.62,
          "rot": 90,
          "label": "Bed 25",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "or7u8l2x",
          "def": "nightstand",
          "x": 1310,
          "y": 564.93,
          "rot": 90,
          "label": "Nightstand 49",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "oug253g3",
          "def": "nightstand",
          "x": 1310,
          "y": 719.26,
          "rot": 90,
          "label": "Nightstand 50",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ozle6ec7",
          "def": "wardrobe",
          "x": 1147.77,
          "y": 800,
          "rot": 180,
          "label": "Wardrobe 19",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "obtwr697",
          "def": "bed",
          "x": 1113.7,
          "y": 170,
          "rot": 0,
          "label": "Bed 26",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oa7pbvim",
          "def": "nightstand",
          "x": 1009.69,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 51",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o6x1zwdl",
          "def": "nightstand",
          "x": 1181.12,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 52",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "otnhu0bi",
          "def": "wardrobe",
          "x": 1300,
          "y": 192.33,
          "rot": 90,
          "label": "Wardrobe 20",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "o9ag2e9e",
          "def": "bed",
          "x": 209.14,
          "y": 170,
          "rot": 0,
          "label": "Bed 27",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o3t7w5d9",
          "def": "nightstand",
          "x": 109.13,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 53",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "osf464pf",
          "def": "nightstand",
          "x": 279.9,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 54",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "op45jmhz",
          "def": "wardrobe",
          "x": 385,
          "y": 193.81,
          "rot": 90,
          "label": "Wardrobe 21",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "ow9ry06s",
          "def": "bed",
          "x": 553.81,
          "y": 170,
          "rot": 0,
          "label": "Bed 28",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "okmr62wp",
          "def": "nightstand",
          "x": 467.14,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 55",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oaslh3iz",
          "def": "nightstand",
          "x": 626.52,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 56",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oxu0eggn",
          "def": "wc",
          "x": 777.69,
          "y": 102.5,
          "rot": 0,
          "label": "WC 7",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ogt82wx7",
          "def": "basin",
          "x": 837.53,
          "y": 93,
          "rot": 0,
          "label": "Wash 7",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o57oaltj",
          "def": "bath",
          "x": 917.5,
          "y": 201.18,
          "rot": 90,
          "label": "Bath 6",
          "attach": {
            "wall": "w9",
            "side": -1
          }
        },
        {
          "id": "oagmmaij",
          "def": "sofa",
          "x": 660.58,
          "y": 785,
          "rot": 180,
          "label": "Sofa 8",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ogtemxo0",
          "def": "tv-unit",
          "x": 496.71,
          "y": 810,
          "rot": 180,
          "label": "TV 8",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o7pi82ae",
          "def": "bookshelf",
          "x": 387.94,
          "y": 815,
          "rot": 180,
          "label": "Bookshelf 8",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ofmcydoh",
          "def": "armchair",
          "x": 306.45,
          "y": 787.5,
          "rot": 180,
          "label": "Armchair 8",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oraqelud",
          "def": "fridge",
          "x": 1230.68,
          "y": 482.5,
          "rot": 180,
          "label": "Fridge-freez 8",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "oihrz8xo",
          "def": "kitchen-sink",
          "x": 895,
          "y": 520,
          "rot": 270,
          "label": "Kitchen 8",
          "attach": {
            "wall": "w10",
            "side": 1
          }
        },
        {
          "id": "ol74pq0o",
          "def": "hob",
          "x": 1163.22,
          "y": 489,
          "rot": 180,
          "label": "Hob 8",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "o2e6h5wi",
          "def": "dishwasher",
          "x": 777.08,
          "y": 485,
          "rot": 180,
          "label": "Dishwasher 8",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "oisijvhw",
          "def": "base-cabinet",
          "x": 725.52,
          "y": 485,
          "rot": 180,
          "label": "Base 8",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "or9e52cc",
          "def": "bed",
          "x": 1230,
          "y": 651.62,
          "rot": 90,
          "label": "Bed 29",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "o4bomsim",
          "def": "nightstand",
          "x": 1310,
          "y": 564.93,
          "rot": 90,
          "label": "Nightstand 57",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "o0z9bnqi",
          "def": "nightstand",
          "x": 1310,
          "y": 719.26,
          "rot": 90,
          "label": "Nightstand 58",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "o10y1zd2",
          "def": "wardrobe",
          "x": 1147.77,
          "y": 800,
          "rot": 180,
          "label": "Wardrobe 22",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "of1vbzwt",
          "def": "bed",
          "x": 1113.7,
          "y": 170,
          "rot": 0,
          "label": "Bed 30",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ox5y3byr",
          "def": "nightstand",
          "x": 1009.69,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 59",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oxso6cso",
          "def": "nightstand",
          "x": 1181.12,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 60",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ow1v5adz",
          "def": "wardrobe",
          "x": 1300,
          "y": 192.33,
          "rot": 90,
          "label": "Wardrobe 23",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "o6ih0sgx",
          "def": "bed",
          "x": 209.14,
          "y": 170,
          "rot": 0,
          "label": "Bed 31",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oy7jqujm",
          "def": "nightstand",
          "x": 109.13,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 61",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oebapi1r",
          "def": "nightstand",
          "x": 279.9,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 62",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ofnx3afj",
          "def": "wardrobe",
          "x": 385,
          "y": 193.81,
          "rot": 90,
          "label": "Wardrobe 24",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "o5ispkb7",
          "def": "bed",
          "x": 553.81,
          "y": 170,
          "rot": 0,
          "label": "Bed 32",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ozynhwty",
          "def": "nightstand",
          "x": 467.14,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 63",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o5fntjjf",
          "def": "nightstand",
          "x": 626.52,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 64",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oedbhmov",
          "def": "wc",
          "x": 777.69,
          "y": 102.5,
          "rot": 0,
          "label": "WC 8",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o5943gbi",
          "def": "basin",
          "x": 837.53,
          "y": 93,
          "rot": 0,
          "label": "Wash 8",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oq0l7u1z",
          "def": "bath",
          "x": 917.5,
          "y": 201.18,
          "rot": 90,
          "label": "Bath 7",
          "attach": {
            "wall": "w9",
            "side": -1
          }
        },
        {
          "id": "o15zub8b",
          "def": "sofa",
          "x": 660.58,
          "y": 785,
          "rot": 180,
          "label": "Sofa 9",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oa87j0lz",
          "def": "tv-unit",
          "x": 496.71,
          "y": 810,
          "rot": 180,
          "label": "TV 9",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "od7y9kqj",
          "def": "bookshelf",
          "x": 387.94,
          "y": 815,
          "rot": 180,
          "label": "Bookshelf 9",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o8umwyuq",
          "def": "armchair",
          "x": 306.45,
          "y": 787.5,
          "rot": 180,
          "label": "Armchair 9",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oqmqf8ib",
          "def": "fridge",
          "x": 1230.68,
          "y": 482.5,
          "rot": 180,
          "label": "Fridge-freez 9",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "okkn6i5u",
          "def": "kitchen-sink",
          "x": 895,
          "y": 520,
          "rot": 270,
          "label": "Kitchen 9",
          "attach": {
            "wall": "w10",
            "side": 1
          }
        },
        {
          "id": "o0etzpug",
          "def": "hob",
          "x": 1163.22,
          "y": 489,
          "rot": 180,
          "label": "Hob 9",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "oa7073df",
          "def": "dishwasher",
          "x": 777.08,
          "y": 485,
          "rot": 180,
          "label": "Dishwasher 9",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "ofn0vva7",
          "def": "base-cabinet",
          "x": 725.52,
          "y": 485,
          "rot": 180,
          "label": "Base 9",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "obuwp9gy",
          "def": "bed",
          "x": 1230,
          "y": 651.62,
          "rot": 90,
          "label": "Bed 33",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "okcx9xct",
          "def": "nightstand",
          "x": 1310,
          "y": 564.93,
          "rot": 90,
          "label": "Nightstand 65",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "o2bt6rvr",
          "def": "nightstand",
          "x": 1310,
          "y": 719.26,
          "rot": 90,
          "label": "Nightstand 66",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "otdvjho4",
          "def": "wardrobe",
          "x": 1147.77,
          "y": 800,
          "rot": 180,
          "label": "Wardrobe 25",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o6xpiqts",
          "def": "bed",
          "x": 1113.7,
          "y": 170,
          "rot": 0,
          "label": "Bed 34",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o94t3057",
          "def": "nightstand",
          "x": 1009.69,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 67",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o53lk5v0",
          "def": "nightstand",
          "x": 1181.12,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 68",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o9qyqp11",
          "def": "wardrobe",
          "x": 1300,
          "y": 192.33,
          "rot": 90,
          "label": "Wardrobe 26",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "o46mdd94",
          "def": "bed",
          "x": 209.14,
          "y": 170,
          "rot": 0,
          "label": "Bed 35",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ozf7ffi8",
          "def": "nightstand",
          "x": 109.13,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 69",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oqd0otu9",
          "def": "nightstand",
          "x": 279.9,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 70",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o8s2owxk",
          "def": "wardrobe",
          "x": 385,
          "y": 193.81,
          "rot": 90,
          "label": "Wardrobe 27",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "oojz3efm",
          "def": "bed",
          "x": 553.81,
          "y": 170,
          "rot": 0,
          "label": "Bed 36",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o8idsepd",
          "def": "nightstand",
          "x": 467.14,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 71",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o8d73865",
          "def": "nightstand",
          "x": 626.52,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 72",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ooa8jgh9",
          "def": "wc",
          "x": 777.69,
          "y": 102.5,
          "rot": 0,
          "label": "WC 9",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "osnyp2n4",
          "def": "basin",
          "x": 837.53,
          "y": 93,
          "rot": 0,
          "label": "Wash 9",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oqj8yu2r",
          "def": "bath",
          "x": 917.5,
          "y": 201.18,
          "rot": 90,
          "label": "Bath 8",
          "attach": {
            "wall": "w9",
            "side": -1
          }
        },
        {
          "id": "oavuo1u4",
          "def": "sofa",
          "x": 660.58,
          "y": 785,
          "rot": 180,
          "label": "Sofa 10",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oykm4t75",
          "def": "tv-unit",
          "x": 496.71,
          "y": 810,
          "rot": 180,
          "label": "TV 10",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ogdutney",
          "def": "bookshelf",
          "x": 387.94,
          "y": 815,
          "rot": 180,
          "label": "Bookshelf 10",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ozehj983",
          "def": "armchair",
          "x": 306.45,
          "y": 787.5,
          "rot": 180,
          "label": "Armchair 10",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ox8yjy2k",
          "def": "fridge",
          "x": 1230.68,
          "y": 482.5,
          "rot": 180,
          "label": "Fridge-freez 10",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "of67vpz1",
          "def": "kitchen-sink",
          "x": 895,
          "y": 520,
          "rot": 270,
          "label": "Kitchen 10",
          "attach": {
            "wall": "w10",
            "side": 1
          }
        },
        {
          "id": "okta3uji",
          "def": "hob",
          "x": 1163.22,
          "y": 489,
          "rot": 180,
          "label": "Hob 10",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "of95toez",
          "def": "dishwasher",
          "x": 777.08,
          "y": 485,
          "rot": 180,
          "label": "Dishwasher 10",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "oclqebsp",
          "def": "base-cabinet",
          "x": 725.52,
          "y": 485,
          "rot": 180,
          "label": "Base 10",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "obrfm7ns",
          "def": "bed",
          "x": 1230,
          "y": 651.62,
          "rot": 90,
          "label": "Bed 37",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "omp0ka9s",
          "def": "nightstand",
          "x": 1310,
          "y": 564.93,
          "rot": 90,
          "label": "Nightstand 73",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ole6oage",
          "def": "nightstand",
          "x": 1310,
          "y": 719.26,
          "rot": 90,
          "label": "Nightstand 74",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "o4ufcmoc",
          "def": "wardrobe",
          "x": 1147.77,
          "y": 800,
          "rot": 180,
          "label": "Wardrobe 28",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o8lsm85v",
          "def": "bed",
          "x": 1113.7,
          "y": 170,
          "rot": 0,
          "label": "Bed 38",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ouncfxuj",
          "def": "nightstand",
          "x": 1009.69,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 75",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "otnpvk1s",
          "def": "nightstand",
          "x": 1181.12,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 76",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o5zxuqh6",
          "def": "wardrobe",
          "x": 1300,
          "y": 192.33,
          "rot": 90,
          "label": "Wardrobe 29",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "oegl3rms",
          "def": "bed",
          "x": 209.14,
          "y": 170,
          "rot": 0,
          "label": "Bed 39",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ox0823ik",
          "def": "nightstand",
          "x": 109.13,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 77",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ou4inu49",
          "def": "nightstand",
          "x": 279.9,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 78",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ol8322oy",
          "def": "wardrobe",
          "x": 385,
          "y": 193.81,
          "rot": 90,
          "label": "Wardrobe 30",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "obc5z51y",
          "def": "bed",
          "x": 553.81,
          "y": 170,
          "rot": 0,
          "label": "Bed 40",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ohm5di1d",
          "def": "nightstand",
          "x": 467.14,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 79",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ocdbhhsi",
          "def": "nightstand",
          "x": 626.52,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 80",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oujnaz2u",
          "def": "wc",
          "x": 777.69,
          "y": 102.5,
          "rot": 0,
          "label": "WC 10",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oyusdup6",
          "def": "basin",
          "x": 837.53,
          "y": 93,
          "rot": 0,
          "label": "Wash 10",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "orxzoqq4",
          "def": "bath",
          "x": 917.5,
          "y": 201.18,
          "rot": 90,
          "label": "Bath 9",
          "attach": {
            "wall": "w9",
            "side": -1
          }
        },
        {
          "id": "ockwzk02",
          "def": "sofa",
          "x": 660.58,
          "y": 785,
          "rot": 180,
          "label": "Sofa 11",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o3ncuwap",
          "def": "tv-unit",
          "x": 496.71,
          "y": 810,
          "rot": 180,
          "label": "TV 11",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "om1xvsq5",
          "def": "bookshelf",
          "x": 387.94,
          "y": 815,
          "rot": 180,
          "label": "Bookshelf 11",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o1w4e26k",
          "def": "armchair",
          "x": 306.45,
          "y": 787.5,
          "rot": 180,
          "label": "Armchair 11",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ozti8rp8",
          "def": "fridge",
          "x": 1230.68,
          "y": 482.5,
          "rot": 180,
          "label": "Fridge-freez 11",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "o5kf4x1y",
          "def": "kitchen-sink",
          "x": 895,
          "y": 520,
          "rot": 270,
          "label": "Kitchen 11",
          "attach": {
            "wall": "w10",
            "side": 1
          }
        },
        {
          "id": "os3hbxq1",
          "def": "hob",
          "x": 1163.22,
          "y": 489,
          "rot": 180,
          "label": "Hob 11",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "oen1nr5t",
          "def": "dishwasher",
          "x": 777.08,
          "y": 485,
          "rot": 180,
          "label": "Dishwasher 11",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "onuok5yw",
          "def": "base-cabinet",
          "x": 725.52,
          "y": 485,
          "rot": 180,
          "label": "Base 11",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "o7yjigq0",
          "def": "bed",
          "x": 1230,
          "y": 651.62,
          "rot": 90,
          "label": "Bed 41",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ocizfyz1",
          "def": "nightstand",
          "x": 1310,
          "y": 564.93,
          "rot": 90,
          "label": "Nightstand 81",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "oozzf8ts",
          "def": "nightstand",
          "x": 1310,
          "y": 719.26,
          "rot": 90,
          "label": "Nightstand 82",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "o3picb24",
          "def": "wardrobe",
          "x": 1147.77,
          "y": 800,
          "rot": 180,
          "label": "Wardrobe 31",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oyjwtytc",
          "def": "bed",
          "x": 1113.7,
          "y": 170,
          "rot": 0,
          "label": "Bed 42",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o7aj1fe3",
          "def": "nightstand",
          "x": 1009.69,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 83",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o220g5c3",
          "def": "nightstand",
          "x": 1181.12,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 84",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oqu0h2jw",
          "def": "wardrobe",
          "x": 1300,
          "y": 192.33,
          "rot": 90,
          "label": "Wardrobe 32",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "oajufeoy",
          "def": "bed",
          "x": 209.14,
          "y": 170,
          "rot": 0,
          "label": "Bed 43",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oslnkfa6",
          "def": "nightstand",
          "x": 109.13,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 85",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o8fl87n0",
          "def": "nightstand",
          "x": 279.9,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 86",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o67t5p2o",
          "def": "wardrobe",
          "x": 385,
          "y": 193.81,
          "rot": 90,
          "label": "Wardrobe 33",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "o2mfydnz",
          "def": "bed",
          "x": 553.81,
          "y": 170,
          "rot": 0,
          "label": "Bed 44",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "obvhq85a",
          "def": "nightstand",
          "x": 467.14,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 87",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ol745j5u",
          "def": "nightstand",
          "x": 626.52,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 88",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oet81so5",
          "def": "wc",
          "x": 777.69,
          "y": 102.5,
          "rot": 0,
          "label": "WC 11",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ocuhgphy",
          "def": "basin",
          "x": 837.53,
          "y": 93,
          "rot": 0,
          "label": "Wash 11",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o8mvlrjz",
          "def": "bath",
          "x": 917.5,
          "y": 201.18,
          "rot": 90,
          "label": "Bath 10",
          "attach": {
            "wall": "w9",
            "side": -1
          }
        },
        {
          "id": "old5ie24",
          "def": "sofa",
          "x": 660.58,
          "y": 785,
          "rot": 180,
          "label": "Sofa 12",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oystux6k",
          "def": "tv-unit",
          "x": 496.71,
          "y": 810,
          "rot": 180,
          "label": "TV 12",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ogpzjws5",
          "def": "bookshelf",
          "x": 387.94,
          "y": 815,
          "rot": 180,
          "label": "Bookshelf 12",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ow5p3jn6",
          "def": "armchair",
          "x": 306.45,
          "y": 787.5,
          "rot": 180,
          "label": "Armchair 12",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oajz4lm6",
          "def": "fridge",
          "x": 1230.68,
          "y": 482.5,
          "rot": 180,
          "label": "Fridge-freez 12",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "ogd5izvi",
          "def": "kitchen-sink",
          "x": 895,
          "y": 520,
          "rot": 270,
          "label": "Kitchen 12",
          "attach": {
            "wall": "w10",
            "side": 1
          }
        },
        {
          "id": "o59qabx6",
          "def": "hob",
          "x": 1163.22,
          "y": 489,
          "rot": 180,
          "label": "Hob 12",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "ot1k3jip",
          "def": "dishwasher",
          "x": 777.08,
          "y": 485,
          "rot": 180,
          "label": "Dishwasher 12",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "ofupr9ts",
          "def": "base-cabinet",
          "x": 725.52,
          "y": 485,
          "rot": 180,
          "label": "Base 12",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "ofn71url",
          "def": "bed",
          "x": 1230,
          "y": 651.62,
          "rot": 90,
          "label": "Bed 45",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ofh9h1y1",
          "def": "nightstand",
          "x": 1310,
          "y": 564.93,
          "rot": 90,
          "label": "Nightstand 89",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "oi0ttpkp",
          "def": "nightstand",
          "x": 1310,
          "y": 719.26,
          "rot": 90,
          "label": "Nightstand 90",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "o37fv50w",
          "def": "wardrobe",
          "x": 1147.77,
          "y": 800,
          "rot": 180,
          "label": "Wardrobe 34",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ohwydj3s",
          "def": "bed",
          "x": 1113.7,
          "y": 170,
          "rot": 0,
          "label": "Bed 46",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oih9ufln",
          "def": "nightstand",
          "x": 1009.69,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 91",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oxg5qkp5",
          "def": "nightstand",
          "x": 1181.12,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 92",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "obz7bc2k",
          "def": "wardrobe",
          "x": 1300,
          "y": 192.33,
          "rot": 90,
          "label": "Wardrobe 35",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "o27o8ek3",
          "def": "bed",
          "x": 209.14,
          "y": 170,
          "rot": 0,
          "label": "Bed 47",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oy8vmac3",
          "def": "nightstand",
          "x": 109.13,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 93",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ou25d0o7",
          "def": "nightstand",
          "x": 279.9,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 94",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o9ulcmen",
          "def": "wardrobe",
          "x": 385,
          "y": 193.81,
          "rot": 90,
          "label": "Wardrobe 36",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "ondimm1e",
          "def": "bed",
          "x": 553.81,
          "y": 170,
          "rot": 0,
          "label": "Bed 48",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o6ekcmv0",
          "def": "nightstand",
          "x": 467.14,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 95",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ot9wdu3k",
          "def": "nightstand",
          "x": 626.52,
          "y": 90,
          "rot": 0,
          "label": "Nightstand 96",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oxuk463a",
          "def": "wc",
          "x": 777.69,
          "y": 102.5,
          "rot": 0,
          "label": "WC 12",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ofg6cane",
          "def": "basin",
          "x": 837.53,
          "y": 93,
          "rot": 0,
          "label": "Wash 12",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ozpo8lva",
          "def": "bath",
          "x": 917.5,
          "y": 201.18,
          "rot": 90,
          "label": "Bath 11",
          "attach": {
            "wall": "w9",
            "side": -1
          }
        }
      ],
      "zones": [
        {
          "id": "z7ctbili",
          "kind": "heat-water",
          "name": "Living room floor heating",
          "nodes": [
            {
              "x": 788,
              "y": 811
            },
            {
              "x": 132,
              "y": 811
            },
            {
              "x": 132,
              "y": 549
            },
            {
              "x": 788,
              "y": 549
            }
          ],
          "pitchMm": 150,
          "ports": {
            "in": {
              "edge": 0,
              "t": 0.25
            },
            "out": {
              "edge": 0,
              "t": 0.75
            }
          }
        },
        {
          "id": "zh98jqqk",
          "kind": "heat-film",
          "name": "Bathroom floor heating",
          "nodes": [
            {
              "x": 742,
              "y": 91
            },
            {
              "x": 938,
              "y": 91
            },
            {
              "x": 938,
              "y": 369
            },
            {
              "x": 742,
              "y": 369
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "pcc6hubn"
        },
        {
          "id": "z8qjrx9v",
          "kind": "heat-water",
          "name": "Living room floor heating",
          "nodes": [
            {
              "x": 788,
              "y": 811
            },
            {
              "x": 132,
              "y": 811
            },
            {
              "x": 132,
              "y": 549
            },
            {
              "x": 788,
              "y": 549
            }
          ],
          "pitchMm": 150,
          "ports": {
            "in": {
              "edge": 0,
              "t": 0.25
            },
            "out": {
              "edge": 0,
              "t": 0.75
            }
          }
        },
        {
          "id": "z29o775b",
          "kind": "heat-film",
          "name": "Bathroom floor heating",
          "nodes": [
            {
              "x": 742,
              "y": 91
            },
            {
              "x": 938,
              "y": 91
            },
            {
              "x": 938,
              "y": 369
            },
            {
              "x": 742,
              "y": 369
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "piaohy6p"
        },
        {
          "id": "z0f8sd75",
          "kind": "heat-water",
          "name": "Living room floor heating",
          "nodes": [
            {
              "x": 788,
              "y": 811
            },
            {
              "x": 132,
              "y": 811
            },
            {
              "x": 132,
              "y": 549
            },
            {
              "x": 788,
              "y": 549
            }
          ],
          "pitchMm": 150,
          "ports": {
            "in": {
              "edge": 0,
              "t": 0.25
            },
            "out": {
              "edge": 0,
              "t": 0.75
            }
          }
        },
        {
          "id": "zwe0i36h",
          "kind": "heat-film",
          "name": "Bathroom floor heating",
          "nodes": [
            {
              "x": 742,
              "y": 91
            },
            {
              "x": 938,
              "y": 91
            },
            {
              "x": 938,
              "y": 369
            },
            {
              "x": 742,
              "y": 369
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "puum5mha"
        },
        {
          "id": "z53z430a",
          "kind": "heat-water",
          "name": "Living room floor heating",
          "nodes": [
            {
              "x": 788,
              "y": 811
            },
            {
              "x": 132,
              "y": 811
            },
            {
              "x": 132,
              "y": 549
            },
            {
              "x": 788,
              "y": 549
            }
          ],
          "pitchMm": 150,
          "ports": {
            "in": {
              "edge": 0,
              "t": 0.25
            },
            "out": {
              "edge": 0,
              "t": 0.75
            }
          }
        },
        {
          "id": "za5d819l",
          "kind": "heat-film",
          "name": "Bathroom floor heating",
          "nodes": [
            {
              "x": 742,
              "y": 91
            },
            {
              "x": 938,
              "y": 91
            },
            {
              "x": 938,
              "y": 369
            },
            {
              "x": 742,
              "y": 369
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "pasas8st"
        },
        {
          "id": "zof20yir",
          "kind": "heat-water",
          "name": "Living room floor heating",
          "nodes": [
            {
              "x": 788,
              "y": 811
            },
            {
              "x": 132,
              "y": 811
            },
            {
              "x": 132,
              "y": 549
            },
            {
              "x": 788,
              "y": 549
            }
          ],
          "pitchMm": 150,
          "ports": {
            "in": {
              "edge": 0,
              "t": 0.25
            },
            "out": {
              "edge": 0,
              "t": 0.75
            }
          }
        },
        {
          "id": "zujigbn0",
          "kind": "heat-film",
          "name": "Bathroom floor heating",
          "nodes": [
            {
              "x": 742,
              "y": 91
            },
            {
              "x": 938,
              "y": 91
            },
            {
              "x": 938,
              "y": 369
            },
            {
              "x": 742,
              "y": 369
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "pygqfz3u"
        },
        {
          "id": "z5w7xpc5",
          "kind": "heat-water",
          "name": "Living room floor heating",
          "nodes": [
            {
              "x": 788,
              "y": 811
            },
            {
              "x": 132,
              "y": 811
            },
            {
              "x": 132,
              "y": 549
            },
            {
              "x": 788,
              "y": 549
            }
          ],
          "pitchMm": 150,
          "ports": {
            "in": {
              "edge": 0,
              "t": 0.25
            },
            "out": {
              "edge": 0,
              "t": 0.75
            }
          }
        },
        {
          "id": "zuo24pn1",
          "kind": "heat-film",
          "name": "Bathroom floor heating",
          "nodes": [
            {
              "x": 742,
              "y": 91
            },
            {
              "x": 938,
              "y": 91
            },
            {
              "x": 938,
              "y": 369
            },
            {
              "x": 742,
              "y": 369
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "pwmj1aao"
        },
        {
          "id": "zaouyhgy",
          "kind": "heat-water",
          "name": "Living room floor heating",
          "nodes": [
            {
              "x": 788,
              "y": 811
            },
            {
              "x": 132,
              "y": 811
            },
            {
              "x": 132,
              "y": 549
            },
            {
              "x": 788,
              "y": 549
            }
          ],
          "pitchMm": 150,
          "ports": {
            "in": {
              "edge": 0,
              "t": 0.25
            },
            "out": {
              "edge": 0,
              "t": 0.75
            }
          }
        },
        {
          "id": "zye7yvjv",
          "kind": "heat-film",
          "name": "Bathroom floor heating",
          "nodes": [
            {
              "x": 742,
              "y": 91
            },
            {
              "x": 938,
              "y": 91
            },
            {
              "x": 938,
              "y": 369
            },
            {
              "x": 742,
              "y": 369
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "phcei2kb"
        },
        {
          "id": "zlcpf18v",
          "kind": "heat-water",
          "name": "Living room floor heating",
          "nodes": [
            {
              "x": 788,
              "y": 811
            },
            {
              "x": 132,
              "y": 811
            },
            {
              "x": 132,
              "y": 549
            },
            {
              "x": 788,
              "y": 549
            }
          ],
          "pitchMm": 150,
          "ports": {
            "in": {
              "edge": 0,
              "t": 0.25
            },
            "out": {
              "edge": 0,
              "t": 0.75
            }
          }
        },
        {
          "id": "z1y12xv4",
          "kind": "heat-film",
          "name": "Bathroom floor heating",
          "nodes": [
            {
              "x": 742,
              "y": 91
            },
            {
              "x": 938,
              "y": 91
            },
            {
              "x": 938,
              "y": 369
            },
            {
              "x": 742,
              "y": 369
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "pckmnn9q"
        },
        {
          "id": "zt0v0tr1",
          "kind": "heat-water",
          "name": "Living room floor heating",
          "nodes": [
            {
              "x": 788,
              "y": 811
            },
            {
              "x": 132,
              "y": 811
            },
            {
              "x": 132,
              "y": 549
            },
            {
              "x": 788,
              "y": 549
            }
          ],
          "pitchMm": 150,
          "ports": {
            "in": {
              "edge": 0,
              "t": 0.25
            },
            "out": {
              "edge": 0,
              "t": 0.75
            }
          }
        },
        {
          "id": "zu2zxrm4",
          "kind": "heat-film",
          "name": "Bathroom floor heating",
          "nodes": [
            {
              "x": 742,
              "y": 91
            },
            {
              "x": 938,
              "y": 91
            },
            {
              "x": 938,
              "y": 369
            },
            {
              "x": 742,
              "y": 369
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "pfle32zx"
        },
        {
          "id": "zbp3k116",
          "kind": "heat-water",
          "name": "Living room floor heating",
          "nodes": [
            {
              "x": 788,
              "y": 811
            },
            {
              "x": 132,
              "y": 811
            },
            {
              "x": 132,
              "y": 549
            },
            {
              "x": 788,
              "y": 549
            }
          ],
          "pitchMm": 150,
          "ports": {
            "in": {
              "edge": 0,
              "t": 0.25
            },
            "out": {
              "edge": 0,
              "t": 0.75
            }
          }
        },
        {
          "id": "z507cw29",
          "kind": "heat-film",
          "name": "Bathroom floor heating",
          "nodes": [
            {
              "x": 742,
              "y": 91
            },
            {
              "x": 938,
              "y": 91
            },
            {
              "x": 938,
              "y": 369
            },
            {
              "x": 742,
              "y": 369
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "pynlekk1"
        },
        {
          "id": "z7h37gx7",
          "kind": "heat-water",
          "name": "Living room floor heating",
          "nodes": [
            {
              "x": 788,
              "y": 811
            },
            {
              "x": 132,
              "y": 811
            },
            {
              "x": 132,
              "y": 549
            },
            {
              "x": 788,
              "y": 549
            }
          ],
          "pitchMm": 150,
          "ports": {
            "in": {
              "edge": 0,
              "t": 0.25
            },
            "out": {
              "edge": 0,
              "t": 0.75
            }
          }
        },
        {
          "id": "zf5gqm9m",
          "kind": "heat-film",
          "name": "Bathroom floor heating",
          "nodes": [
            {
              "x": 742,
              "y": 91
            },
            {
              "x": 938,
              "y": 91
            },
            {
              "x": 938,
              "y": 369
            },
            {
              "x": 742,
              "y": 369
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "pjgutz6u"
        },
        {
          "id": "zfb7d4w1",
          "kind": "heat-water",
          "name": "Living room floor heating",
          "nodes": [
            {
              "x": 788,
              "y": 811
            },
            {
              "x": 132,
              "y": 811
            },
            {
              "x": 132,
              "y": 549
            },
            {
              "x": 788,
              "y": 549
            }
          ],
          "pitchMm": 150,
          "ports": {
            "in": {
              "edge": 0,
              "t": 0.25
            },
            "out": {
              "edge": 0,
              "t": 0.75
            }
          }
        },
        {
          "id": "zdmvpq23",
          "kind": "heat-film",
          "name": "Bathroom floor heating",
          "nodes": [
            {
              "x": 742,
              "y": 91
            },
            {
              "x": 938,
              "y": 91
            },
            {
              "x": 938,
              "y": 369
            },
            {
              "x": 742,
              "y": 369
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "p355jfcv"
        }
      ],
      "plumbing": {
        "fixtures": [
          {
            "id": "xbdoc0xg",
            "kind": "faucet",
            "appliance": "bath",
            "x": 850,
            "y": 110,
            "label": "BT1"
          },
          {
            "id": "x77s4zf7",
            "kind": "siphon",
            "appliance": "bath",
            "x": 850,
            "y": 146,
            "label": "BT1"
          },
          {
            "id": "xbay0xc8",
            "kind": "faucet",
            "appliance": "basin",
            "x": 763,
            "y": 322,
            "label": "WB1"
          },
          {
            "id": "x3ujawjl",
            "kind": "siphon",
            "appliance": "basin",
            "x": 763,
            "y": 358,
            "label": "WB1"
          },
          {
            "id": "xdm2hn0d",
            "kind": "valve",
            "appliance": "wc",
            "x": 926,
            "y": 322,
            "label": "WC1"
          },
          {
            "id": "xykipd1c",
            "kind": "siphon",
            "appliance": "wc",
            "x": 926,
            "y": 358,
            "label": "WC1"
          },
          {
            "id": "x1rm4vxy",
            "kind": "faucet",
            "appliance": "kitchen-sink",
            "x": 1110,
            "y": 97,
            "label": "KS1"
          },
          {
            "id": "xweud9sc",
            "kind": "siphon",
            "appliance": "kitchen-sink",
            "x": 1110,
            "y": 133,
            "label": "KS1"
          },
          {
            "id": "xcn4cyom",
            "kind": "valve",
            "appliance": "dishwasher",
            "x": 1050,
            "y": 97,
            "label": "DW1"
          },
          {
            "id": "xhdnrq5m",
            "kind": "siphon",
            "appliance": "dishwasher",
            "x": 1050,
            "y": 133,
            "label": "DW1"
          },
          {
            "id": "xg3b2q76",
            "kind": "valve",
            "appliance": "washer",
            "x": 1200,
            "y": 575,
            "label": "WM1"
          },
          {
            "id": "xieaufcn",
            "kind": "siphon",
            "appliance": "washer",
            "x": 1200,
            "y": 611,
            "label": "WM1"
          },
          {
            "id": "x8u66n4b",
            "kind": "faucet",
            "appliance": "utility-sink",
            "x": 1290,
            "y": 575,
            "label": "US1"
          },
          {
            "id": "x78eoy7r",
            "kind": "siphon",
            "appliance": "utility-sink",
            "x": 1290,
            "y": 611,
            "label": "US1"
          },
          {
            "id": "xaqeqhrs",
            "kind": "faucet",
            "appliance": "water-heater",
            "x": 1110,
            "y": 660,
            "label": "WH1"
          }
        ],
        "nodes": [
          {
            "id": "nzvj46no",
            "kind": "junction",
            "service": "cold",
            "x": 1100.2,
            "y": 470
          },
          {
            "id": "n2qwmbbc",
            "kind": "junction",
            "service": "cold",
            "x": 1040.2,
            "y": 470
          },
          {
            "id": "nwdss9qk",
            "kind": "junction",
            "service": "cold",
            "x": 1190.2,
            "y": 470
          },
          {
            "id": "nlqqn1co",
            "kind": "junction",
            "service": "cold",
            "x": 1100.2,
            "y": 470
          },
          {
            "id": "nlqwwpag",
            "kind": "junction",
            "service": "cold",
            "x": 1008.16,
            "y": 470
          },
          {
            "id": "nbsdlyww",
            "kind": "junction",
            "service": "cold",
            "x": 840.2,
            "y": 470
          },
          {
            "id": "nedai1w1",
            "kind": "junction",
            "service": "cold",
            "x": 916.2,
            "y": 470
          },
          {
            "id": "nj00j166",
            "kind": "junction",
            "service": "hot",
            "x": 1119.8,
            "y": 430
          },
          {
            "id": "natirvx4",
            "kind": "junction",
            "service": "hot",
            "x": 1051.84,
            "y": 430
          },
          {
            "id": "nm8rzow0",
            "kind": "junction",
            "service": "hot",
            "x": 859.8,
            "y": 430
          },
          {
            "id": "n4ad4smp",
            "kind": "exit",
            "service": "waste",
            "x": 1335,
            "y": 500,
            "label": "Sewer exit",
            "dn": 110
          },
          {
            "id": "n9liybsa",
            "kind": "junction",
            "service": "waste",
            "x": 850,
            "y": 500
          },
          {
            "id": "n2euia4k",
            "kind": "junction",
            "service": "waste",
            "x": 926,
            "y": 500
          },
          {
            "id": "n47laae7",
            "kind": "junction",
            "service": "waste",
            "x": 1110,
            "y": 500
          },
          {
            "id": "npsa4zgr",
            "kind": "junction",
            "service": "waste",
            "x": 1050,
            "y": 500
          },
          {
            "id": "nll4wo2i",
            "kind": "junction",
            "service": "waste",
            "x": 1200,
            "y": 500
          },
          {
            "id": "nc4qc8di",
            "kind": "junction",
            "service": "waste",
            "x": 1290,
            "y": 500
          },
          {
            "id": "n9d7f427",
            "kind": "port",
            "service": "heat",
            "x": 624,
            "y": 811,
            "label": "Living room floor heating supply",
            "zone": "z7ctbili",
            "port": "in"
          },
          {
            "id": "n3hrpjw1",
            "kind": "port",
            "service": "heat",
            "x": 296,
            "y": 811,
            "label": "Living room floor heating return",
            "zone": "z7ctbili",
            "port": "out"
          },
          {
            "id": "ncxkcfqu",
            "kind": "port",
            "service": "heat",
            "x": 624,
            "y": 811,
            "label": "Living room floor heating supply",
            "zone": "z8qjrx9v",
            "port": "in"
          },
          {
            "id": "nw2c95mr",
            "kind": "port",
            "service": "heat",
            "x": 296,
            "y": 811,
            "label": "Living room floor heating return",
            "zone": "z8qjrx9v",
            "port": "out"
          },
          {
            "id": "n6v7xeqe",
            "kind": "port",
            "service": "heat",
            "x": 624,
            "y": 811,
            "label": "Living room floor heating supply",
            "zone": "z0f8sd75",
            "port": "in"
          },
          {
            "id": "n36jk6k0",
            "kind": "port",
            "service": "heat",
            "x": 296,
            "y": 811,
            "label": "Living room floor heating return",
            "zone": "z0f8sd75",
            "port": "out"
          },
          {
            "id": "n9gxgz85",
            "kind": "port",
            "service": "heat",
            "x": 624,
            "y": 811,
            "label": "Living room floor heating supply",
            "zone": "z53z430a",
            "port": "in"
          },
          {
            "id": "ngzcdbal",
            "kind": "port",
            "service": "heat",
            "x": 296,
            "y": 811,
            "label": "Living room floor heating return",
            "zone": "z53z430a",
            "port": "out"
          },
          {
            "id": "nia4i480",
            "kind": "port",
            "service": "heat",
            "x": 624,
            "y": 811,
            "label": "Living room floor heating supply",
            "zone": "zof20yir",
            "port": "in"
          },
          {
            "id": "nl5q8u49",
            "kind": "port",
            "service": "heat",
            "x": 296,
            "y": 811,
            "label": "Living room floor heating return",
            "zone": "zof20yir",
            "port": "out"
          },
          {
            "id": "n17qb6ta",
            "kind": "port",
            "service": "heat",
            "x": 624,
            "y": 811,
            "label": "Living room floor heating supply",
            "zone": "z5w7xpc5",
            "port": "in"
          },
          {
            "id": "npai4zr1",
            "kind": "port",
            "service": "heat",
            "x": 296,
            "y": 811,
            "label": "Living room floor heating return",
            "zone": "z5w7xpc5",
            "port": "out"
          },
          {
            "id": "nbbwrb3a",
            "kind": "port",
            "service": "heat",
            "x": 624,
            "y": 811,
            "label": "Living room floor heating supply",
            "zone": "zaouyhgy",
            "port": "in"
          },
          {
            "id": "nih03e4i",
            "kind": "port",
            "service": "heat",
            "x": 296,
            "y": 811,
            "label": "Living room floor heating return",
            "zone": "zaouyhgy",
            "port": "out"
          },
          {
            "id": "ncqh1di6",
            "kind": "port",
            "service": "heat",
            "x": 624,
            "y": 811,
            "label": "Living room floor heating supply",
            "zone": "zlcpf18v",
            "port": "in"
          },
          {
            "id": "n32345o7",
            "kind": "port",
            "service": "heat",
            "x": 296,
            "y": 811,
            "label": "Living room floor heating return",
            "zone": "zlcpf18v",
            "port": "out"
          },
          {
            "id": "ni57mv1h",
            "kind": "port",
            "service": "heat",
            "x": 624,
            "y": 811,
            "label": "Living room floor heating supply",
            "zone": "zt0v0tr1",
            "port": "in"
          },
          {
            "id": "nszzyou4",
            "kind": "port",
            "service": "heat",
            "x": 296,
            "y": 811,
            "label": "Living room floor heating return",
            "zone": "zt0v0tr1",
            "port": "out"
          },
          {
            "id": "nqbyfh29",
            "kind": "port",
            "service": "heat",
            "x": 624,
            "y": 811,
            "label": "Living room floor heating supply",
            "zone": "zbp3k116",
            "port": "in"
          },
          {
            "id": "nkrkquxc",
            "kind": "port",
            "service": "heat",
            "x": 296,
            "y": 811,
            "label": "Living room floor heating return",
            "zone": "zbp3k116",
            "port": "out"
          },
          {
            "id": "n21vmksz",
            "kind": "port",
            "service": "heat",
            "x": 624,
            "y": 811,
            "label": "Living room floor heating supply",
            "zone": "z7h37gx7",
            "port": "in"
          },
          {
            "id": "n4u3llz8",
            "kind": "port",
            "service": "heat",
            "x": 296,
            "y": 811,
            "label": "Living room floor heating return",
            "zone": "z7h37gx7",
            "port": "out"
          },
          {
            "id": "nwfjsa2f",
            "kind": "port",
            "service": "heat",
            "x": 624,
            "y": 811,
            "zone": "zfb7d4w1",
            "port": "in",
            "label": "Living room floor heating supply"
          },
          {
            "id": "necammi1",
            "kind": "port",
            "service": "heat",
            "x": 296,
            "y": 811,
            "zone": "zfb7d4w1",
            "port": "out",
            "label": "Living room floor heating return"
          }
        ],
        "pipes": [
          {
            "id": "pp4t8g0iy",
            "service": "cold",
            "material": "pex-al",
            "dn": 26,
            "a": {
              "marker": "pmg5pxhaj"
            },
            "b": {
              "node": "nlqwwpag"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1010,
                    590
                  ],
                  [
                    1010,
                    470
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1010,
                "y": 585
              },
              {
                "x": 1010,
                "y": 470
              }
            ]
          },
          {
            "id": "pp300jmrc",
            "service": "cold",
            "material": "pex-al",
            "dn": 26,
            "a": {
              "node": "nzvj46no"
            },
            "b": {
              "node": "nlqqn1co"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1100,
                    470
                  ]
                ]
              }
            ]
          },
          {
            "id": "ppwujsj13",
            "service": "cold",
            "material": "pex-al",
            "dn": 16,
            "a": {
              "fixture": "x1rm4vxy",
              "service": "cold"
            },
            "b": {
              "node": "nzvj46no"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1100,
                    80
                  ],
                  [
                    1100,
                    470
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1100,
                "y": 80
              },
              {
                "x": 1100,
                "y": 470
              }
            ]
          },
          {
            "id": "ppjd3xgjf",
            "service": "cold",
            "material": "pex-al",
            "dn": 26,
            "a": {
              "node": "n2qwmbbc"
            },
            "b": {
              "node": "nzvj46no"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1040,
                    470
                  ],
                  [
                    1100,
                    470
                  ]
                ]
              }
            ]
          },
          {
            "id": "ppm3j57m7",
            "service": "cold",
            "material": "pex-al",
            "dn": 16,
            "a": {
              "fixture": "xcn4cyom",
              "service": "cold"
            },
            "b": {
              "node": "n2qwmbbc"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1040,
                    80
                  ],
                  [
                    1040,
                    470
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1040,
                "y": 80
              },
              {
                "x": 1040,
                "y": 470
              }
            ]
          },
          {
            "id": "pp08p2t18",
            "service": "cold",
            "material": "pex-al",
            "dn": 26,
            "a": {
              "node": "nwdss9qk"
            },
            "b": {
              "fixture": "x8u66n4b",
              "service": "cold"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1190,
                    470
                  ],
                  [
                    1280,
                    470
                  ],
                  [
                    1280,
                    560
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1280,
                "y": 470
              },
              {
                "x": 1280,
                "y": 560
              }
            ]
          },
          {
            "id": "pp7w9a31w",
            "service": "cold",
            "material": "pex-al",
            "dn": 16,
            "a": {
              "fixture": "xg3b2q76",
              "service": "cold"
            },
            "b": {
              "node": "nwdss9qk"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1190,
                    560
                  ],
                  [
                    1190,
                    470
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1190,
                "y": 560
              },
              {
                "x": 1190,
                "y": 470
              }
            ]
          },
          {
            "id": "pp2u6tor6",
            "service": "cold",
            "material": "pex-al",
            "dn": 26,
            "a": {
              "node": "nlqqn1co"
            },
            "b": {
              "node": "nwdss9qk"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1100,
                    470
                  ],
                  [
                    1190,
                    470
                  ]
                ]
              }
            ]
          },
          {
            "id": "pp7vsiz8a",
            "service": "cold",
            "material": "pex-al",
            "dn": 20,
            "a": {
              "fixture": "xaqeqhrs",
              "service": "cold"
            },
            "b": {
              "node": "nlqqn1co"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1100,
                    650
                  ],
                  [
                    1100,
                    470
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1100,
                "y": 650
              },
              {
                "x": 1100,
                "y": 470
              }
            ]
          },
          {
            "id": "ppg9q0cqs",
            "service": "cold",
            "material": "pex-al",
            "dn": 26,
            "a": {
              "node": "nlqwwpag"
            },
            "b": {
              "node": "n2qwmbbc"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1010,
                    470
                  ],
                  [
                    1040,
                    470
                  ]
                ]
              }
            ]
          },
          {
            "id": "ppzu21jyt",
            "service": "cold",
            "material": "pex-al",
            "dn": 26,
            "a": {
              "node": "nlqwwpag"
            },
            "b": {
              "node": "nedai1w1"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1010,
                    470
                  ],
                  [
                    920,
                    470
                  ]
                ]
              }
            ]
          },
          {
            "id": "pp0ofa0mj",
            "service": "cold",
            "material": "pex-al",
            "dn": 26,
            "a": {
              "node": "nbsdlyww"
            },
            "b": {
              "fixture": "xbay0xc8",
              "service": "cold"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    840,
                    470
                  ],
                  [
                    840,
                    310
                  ],
                  [
                    750,
                    310
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 840,
                "y": 470
              },
              {
                "x": 840,
                "y": 310
              },
              {
                "x": 753.2,
                "y": 310
              }
            ]
          },
          {
            "id": "ppzattx0u",
            "service": "cold",
            "material": "pex-al",
            "dn": 20,
            "a": {
              "fixture": "xbdoc0xg",
              "service": "cold"
            },
            "b": {
              "node": "nbsdlyww"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    840,
                    100
                  ],
                  [
                    840,
                    470
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 840,
                "y": 100
              },
              {
                "x": 840,
                "y": 470
              }
            ]
          },
          {
            "id": "ppwh856zm",
            "service": "cold",
            "material": "pex-al",
            "dn": 26,
            "a": {
              "node": "nedai1w1"
            },
            "b": {
              "node": "nbsdlyww"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    920,
                    470
                  ],
                  [
                    840,
                    470
                  ]
                ]
              }
            ]
          },
          {
            "id": "ppibapisi",
            "service": "cold",
            "material": "pex-al",
            "dn": 16,
            "a": {
              "fixture": "xdm2hn0d",
              "service": "cold"
            },
            "b": {
              "node": "nedai1w1"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    920,
                    310
                  ],
                  [
                    920,
                    470
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 920,
                "y": 307.3
              },
              {
                "x": 920,
                "y": 470
              }
            ]
          },
          {
            "id": "ppzp5shd4",
            "service": "hot",
            "material": "copper",
            "dn": 22,
            "a": {
              "marker": "pmg5pxhaj"
            },
            "b": {
              "node": "natirvx4"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1050,
                    590
                  ],
                  [
                    1050,
                    520
                  ],
                  [
                    1030,
                    520
                  ],
                  [
                    1030,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    970,
                    0
                  ],
                  [
                    970,
                    400
                  ],
                  [
                    980,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1050,
                "y": 585
              },
              {
                "x": 1050,
                "y": 520
              },
              {
                "x": 1030,
                "y": 520
              },
              {
                "x": 1030,
                "y": 400
              },
              {
                "x": 1051.84,
                "y": 400
              }
            ]
          },
          {
            "id": "pppixcnt2",
            "service": "hot",
            "material": "copper",
            "dn": 22,
            "a": {
              "node": "nj00j166"
            },
            "b": {
              "fixture": "x8u66n4b",
              "service": "hot"
            },
            "route": [
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    1100,
                    100
                  ],
                  [
                    1100,
                    0
                  ],
                  [
                    1240,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    1300,
                    400
                  ],
                  [
                    1300,
                    560
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1160,
                "y": 430
              },
              {
                "x": 1160,
                "y": 400
              },
              {
                "x": 1300,
                "y": 400
              },
              {
                "x": 1300,
                "y": 560
              }
            ]
          },
          {
            "id": "ppg1jwa00",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "x1rm4vxy",
              "service": "hot"
            },
            "b": {
              "node": "nj00j166"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1120,
                    80
                  ],
                  [
                    1160,
                    80
                  ],
                  [
                    1160,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    1100,
                    0
                  ],
                  [
                    1100,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1120,
                "y": 80
              },
              {
                "x": 1160,
                "y": 80
              },
              {
                "x": 1160,
                "y": 400
              },
              {
                "x": 1119.8,
                "y": 400
              }
            ]
          },
          {
            "id": "ppa7kgw7y",
            "service": "hot",
            "material": "copper",
            "dn": 22,
            "a": {
              "node": "natirvx4"
            },
            "b": {
              "node": "nj00j166"
            },
            "route": [
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    980,
                    400
                  ],
                  [
                    980,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    1040,
                    400
                  ],
                  [
                    1160,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    1100,
                    0
                  ],
                  [
                    1100,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1040,
                "y": 430
              },
              {
                "x": 1040,
                "y": 400
              },
              {
                "x": 1119.8,
                "y": 400
              }
            ]
          },
          {
            "id": "pp88q4s7g",
            "service": "hot",
            "material": "copper",
            "dn": 22,
            "a": {
              "node": "natirvx4"
            },
            "b": {
              "node": "nm8rzow0"
            },
            "route": [
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    980,
                    400
                  ],
                  [
                    900,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    340,
                    400
                  ],
                  [
                    340,
                    100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    900,
                    100
                  ],
                  [
                    840,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1040,
                "y": 430
              },
              {
                "x": 1040,
                "y": 400
              },
              {
                "x": 859.8,
                "y": 400
              }
            ]
          },
          {
            "id": "ppkxc7sf3",
            "service": "hot",
            "material": "copper",
            "dn": 22,
            "a": {
              "node": "nm8rzow0"
            },
            "b": {
              "fixture": "xbay0xc8",
              "service": "hot"
            },
            "route": [
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    840,
                    100
                  ],
                  [
                    840,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    900,
                    400
                  ],
                  [
                    900,
                    320
                  ],
                  [
                    770,
                    320
                  ],
                  [
                    770,
                    310
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 900,
                "y": 430
              },
              {
                "x": 900,
                "y": 320
              },
              {
                "x": 770,
                "y": 320
              },
              {
                "x": 770,
                "y": 310
              },
              {
                "x": 772.8,
                "y": 310
              }
            ]
          },
          {
            "id": "ppx5t187j",
            "service": "hot",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "xbdoc0xg",
              "service": "hot"
            },
            "b": {
              "node": "nm8rzow0"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    860,
                    100
                  ],
                  [
                    900,
                    100
                  ],
                  [
                    900,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    840,
                    0
                  ],
                  [
                    840,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 860,
                "y": 100
              },
              {
                "x": 900,
                "y": 100
              },
              {
                "x": 900,
                "y": 400
              },
              {
                "x": 859.8,
                "y": 400
              }
            ]
          },
          {
            "id": "ppl0vz4zk",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "n4ad4smp"
            },
            "b": {
              "node": "nc4qc8di"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1340,
                    500
                  ],
                  [
                    1290,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1290,
                "y": 500
              }
            ]
          },
          {
            "id": "pp6ul2c78",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "n9liybsa"
            },
            "b": {
              "fixture": "x3ujawjl",
              "service": "waste"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    850,
                    500
                  ],
                  [
                    850,
                    460
                  ],
                  [
                    760,
                    370
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 850,
                "y": 500
              },
              {
                "x": 850,
                "y": 460
              },
              {
                "x": 760,
                "y": 370
              },
              {
                "x": 763,
                "y": 370
              }
            ]
          },
          {
            "id": "ppm160xl5",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "x77s4zf7",
              "service": "waste"
            },
            "b": {
              "node": "n9liybsa"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    850,
                    160
                  ],
                  [
                    850,
                    520
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6",
                "p": [
                  [
                    790,
                    0
                  ],
                  [
                    790,
                    100
                  ]
                ]
              }
            ]
          },
          {
            "id": "ppombblwq",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "n2euia4k"
            },
            "b": {
              "node": "n9liybsa"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    930,
                    500
                  ],
                  [
                    850,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 850,
                "y": 500
              }
            ]
          },
          {
            "id": "ppn54lg1v",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "fixture": "xykipd1c",
              "service": "waste"
            },
            "b": {
              "node": "n2euia4k"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    930,
                    370
                  ],
                  [
                    920,
                    370
                  ],
                  [
                    890,
                    400
                  ],
                  [
                    890,
                    460
                  ],
                  [
                    930,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 930,
                "y": 373.4
              },
              {
                "x": 930,
                "y": 370
              },
              {
                "x": 920,
                "y": 370
              },
              {
                "x": 890,
                "y": 400
              },
              {
                "x": 890,
                "y": 460
              },
              {
                "x": 930,
                "y": 500
              }
            ]
          },
          {
            "id": "ppx9yjlro",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "n47laae7"
            },
            "b": {
              "node": "npsa4zgr"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1110,
                    500
                  ],
                  [
                    1050,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1110,
                "y": 500
              },
              {
                "x": 1050,
                "y": 500
              }
            ]
          },
          {
            "id": "ppcs5tcpr",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xweud9sc",
              "service": "waste"
            },
            "b": {
              "node": "n47laae7"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1110,
                    150
                  ],
                  [
                    1110,
                    520
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6",
                "p": [
                  [
                    1050,
                    0
                  ],
                  [
                    1050,
                    100
                  ]
                ]
              }
            ]
          },
          {
            "id": "ppbn5sp10",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "npsa4zgr"
            },
            "b": {
              "node": "n2euia4k"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1050,
                    500
                  ],
                  [
                    930,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1050,
                "y": 500
              }
            ]
          },
          {
            "id": "ppw4bdyae",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "xhdnrq5m",
              "service": "waste"
            },
            "b": {
              "node": "npsa4zgr"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1050,
                    150
                  ],
                  [
                    1050,
                    510
                  ],
                  [
                    1060,
                    520
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6",
                "p": [
                  [
                    1000,
                    0
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1050,
                "y": 510
              },
              {
                "x": 1060,
                "y": 520
              },
              {
                "x": 1050,
                "y": 520
              }
            ]
          },
          {
            "id": "ppk2y9bpx",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "nll4wo2i"
            },
            "b": {
              "node": "n47laae7"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1200,
                    500
                  ],
                  [
                    1110,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1200,
                "y": 500
              },
              {
                "x": 1110,
                "y": 500
              }
            ]
          },
          {
            "id": "pppj3pmnk",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xieaufcn",
              "service": "waste"
            },
            "b": {
              "node": "nll4wo2i"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1200,
                    630
                  ],
                  [
                    1200,
                    520
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6",
                "p": [
                  [
                    1140,
                    0
                  ],
                  [
                    1140,
                    100
                  ]
                ]
              }
            ]
          },
          {
            "id": "ppdsnuxs7",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "nc4qc8di"
            },
            "b": {
              "node": "nll4wo2i"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1290,
                    500
                  ],
                  [
                    1200,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1290,
                "y": 500
              },
              {
                "x": 1200,
                "y": 500
              }
            ]
          },
          {
            "id": "pph3dekoi",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "x78eoy7r",
              "service": "waste"
            },
            "b": {
              "node": "nc4qc8di"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1290,
                    630
                  ],
                  [
                    1290,
                    520
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6",
                "p": [
                  [
                    1230,
                    0
                  ],
                  [
                    1230,
                    100
                  ]
                ]
              }
            ]
          },
          {
            "id": "pppwxwmqu",
            "service": "hot",
            "material": "copper",
            "dn": 22,
            "a": {
              "marker": "pmg5pxhaj"
            },
            "b": {
              "fixture": "xaqeqhrs",
              "service": "hot"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1050,
                    590
                  ],
                  [
                    1050,
                    650
                  ],
                  [
                    1120,
                    650
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1050,
                "y": 585
              },
              {
                "x": 1050,
                "y": 650
              },
              {
                "x": 1120,
                "y": 650
              }
            ]
          },
          {
            "id": "ppf2eb40v",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n9d7f427"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Supply",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    620,
                    810
                  ],
                  [
                    620,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 620,
                "y": 810
              },
              {
                "x": 620,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "ppe1oaa65",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n3hrpjw1"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Return",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    300,
                    810
                  ],
                  [
                    300,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 300,
                "y": 810
              },
              {
                "x": 300,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "pp5kmozag",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "ncxkcfqu"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Supply",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    620,
                    810
                  ],
                  [
                    620,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 620,
                "y": 810
              },
              {
                "x": 620,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "pp289ld9d",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nw2c95mr"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Return",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    300,
                    810
                  ],
                  [
                    300,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 300,
                "y": 810
              },
              {
                "x": 300,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "ppnq5zt5k",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n6v7xeqe"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Supply",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    620,
                    810
                  ],
                  [
                    620,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 620,
                "y": 810
              },
              {
                "x": 620,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "ppkr7bsu4",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n36jk6k0"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Return",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    300,
                    810
                  ],
                  [
                    300,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 300,
                "y": 810
              },
              {
                "x": 300,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "pptqbzrwn",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n9gxgz85"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Supply",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    620,
                    810
                  ],
                  [
                    620,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 620,
                "y": 810
              },
              {
                "x": 620,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "ppnpryvkg",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "ngzcdbal"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Return",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    300,
                    810
                  ],
                  [
                    300,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 300,
                "y": 810
              },
              {
                "x": 300,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "pptfviumn",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nia4i480"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Supply",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    620,
                    810
                  ],
                  [
                    620,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 620,
                "y": 810
              },
              {
                "x": 620,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "ppb8zk5e7",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nl5q8u49"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Return",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    300,
                    810
                  ],
                  [
                    300,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 300,
                "y": 810
              },
              {
                "x": 300,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "ppmipv0sa",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n17qb6ta"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Supply",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    620,
                    810
                  ],
                  [
                    620,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 620,
                "y": 810
              },
              {
                "x": 620,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "ppgpw1qqt",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "npai4zr1"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Return",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    300,
                    810
                  ],
                  [
                    300,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 300,
                "y": 810
              },
              {
                "x": 300,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "ppxltdu6r",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nbbwrb3a"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Supply",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    620,
                    810
                  ],
                  [
                    620,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 620,
                "y": 810
              },
              {
                "x": 620,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "pp459727u",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nih03e4i"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Return",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    300,
                    810
                  ],
                  [
                    300,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 300,
                "y": 810
              },
              {
                "x": 300,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "ppj948jlm",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "ncqh1di6"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Supply",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    620,
                    810
                  ],
                  [
                    620,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 620,
                "y": 810
              },
              {
                "x": 620,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "pp03kdfow",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n32345o7"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Return",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    300,
                    810
                  ],
                  [
                    300,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 300,
                "y": 810
              },
              {
                "x": 300,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "ppxt7u9aj",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "ni57mv1h"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Supply",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    620,
                    810
                  ],
                  [
                    620,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 620,
                "y": 810
              },
              {
                "x": 620,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "ppek509rr",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nszzyou4"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Return",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    300,
                    810
                  ],
                  [
                    300,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 300,
                "y": 810
              },
              {
                "x": 300,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "ppn89a60c",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nqbyfh29"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Supply",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    620,
                    810
                  ],
                  [
                    620,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 620,
                "y": 810
              },
              {
                "x": 620,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "pp012h09w",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nkrkquxc"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Return",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    300,
                    810
                  ],
                  [
                    300,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 300,
                "y": 810
              },
              {
                "x": 300,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "ppgd6hmb9",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n21vmksz"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Supply",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    620,
                    810
                  ],
                  [
                    620,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 620,
                "y": 810
              },
              {
                "x": 620,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "ppvoqy29l",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n4u3llz8"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Return",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    300,
                    810
                  ],
                  [
                    300,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 300,
                "y": 810
              },
              {
                "x": 300,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "ppdxqfyrj",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nwfjsa2f"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Supply",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    620,
                    810
                  ],
                  [
                    620,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 620,
                "y": 810
              },
              {
                "x": 620,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          },
          {
            "id": "ppqjjpzxl",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "necammi1"
            },
            "b": {
              "marker": "pmg5pxhaj"
            },
            "label": "Return",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    300,
                    810
                  ],
                  [
                    300,
                    820
                  ],
                  [
                    990,
                    820
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    1030,
                    570
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 300,
                "y": 810
              },
              {
                "x": 300,
                "y": 820
              },
              {
                "x": 990,
                "y": 820
              },
              {
                "x": 990,
                "y": 570
              },
              {
                "x": 1030,
                "y": 570
              }
            ]
          }
        ],
        "markers": [
          {
            "id": "pmg5pxhaj",
            "panelId": "wp5b64iha",
            "x": 1030,
            "y": 585
          }
        ]
      }
    }
  ],
  "plumbingPanels": [
    {
      "id": "wp5b64iha",
      "name": "Water panel",
      "code": "WP1",
      "floor": "Ground floor",
      "room": "Utility room",
      "devices": [
        {
          "id": "d1jk7429",
          "kind": "pipe-end",
          "x": 1650,
          "y": 191,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Cold water: 3rd floor to branch (2 more)",
          "rot": 180,
          "link": {
            "pipe": "pp4t8g0iy"
          }
        },
        {
          "id": "detbuq6v",
          "kind": "pipe-end",
          "x": 1650,
          "y": 730,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Hot water: 3rd floor to branch (2 more)",
          "rot": 180,
          "link": {
            "pipe": "ppzp5shd4"
          }
        },
        {
          "id": "dq692kxn",
          "kind": "pipe-end",
          "x": 20,
          "y": 755,
          "params": {
            "out": false,
            "src": true
          },
          "on": true,
          "label": "Hot water: 3rd floor to WH1 water heater",
          "link": {
            "pipe": "pppwxwmqu"
          }
        },
        {
          "id": "dnkdnil9",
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
          "id": "dr4wuc9x",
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
          "id": "d15gqdjj",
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
          "id": "d4uvxq8k",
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
          "id": "d31m6kvf",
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
          "id": "dum45rp3",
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
          "id": "d869lny9",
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
          "id": "dfg2x0zf",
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
          "id": "drlprpiw",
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
          "id": "dyz0hks0",
          "kind": "prv",
          "x": 767,
          "y": 192,
          "params": {
            "thread": "G 3/4\"",
            "bar": 3
          },
          "on": true,
          "label": ""
        },
        {
          "id": "dj7xdez2",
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
          "id": "d7zq1b7f",
          "kind": "manifold",
          "x": 867,
          "y": 171,
          "params": {
            "outlets": 2,
            "thread": "G 3/4\"",
            "inThread": "G 3/4\"",
            "valves": "None",
            "closed": "",
            "volts": 24,
            "powerPanel": "",
            "flow": false
          },
          "on": true,
          "label": "Cold manifold"
        },
        {
          "id": "dqarvksk",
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
          "id": "dd4gyz9y",
          "kind": "manifold",
          "x": 510,
          "y": 710,
          "params": {
            "outlets": 2,
            "thread": "G 3/4\"",
            "inThread": "G 3/4\"",
            "valves": "None",
            "closed": "",
            "volts": 24,
            "powerPanel": "",
            "flow": false
          },
          "on": true,
          "label": "Hot manifold"
        },
        {
          "id": "dg5o60cm",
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
          "id": "dpo5mae0",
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
          "id": "di87aduz",
          "kind": "adapter",
          "x": 349,
          "y": 754,
          "params": {
            "mat": "Copper",
            "dn": 22,
            "thread": "G 3/4\"",
            "gender": "female"
          },
          "on": true,
          "label": ""
        },
        {
          "id": "dos3ilu2",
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
          "id": "d6do5ybd",
          "kind": "pipe-end",
          "x": 1650,
          "y": 820,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating supply (0 more)",
          "rot": 180,
          "link": {
            "pipe": "ppf2eb40v"
          }
        },
        {
          "id": "drosf78c",
          "kind": "pipe-end",
          "x": 1650,
          "y": 1030,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating return (0 more)",
          "rot": 180,
          "link": {
            "pipe": "ppe1oaa65"
          }
        },
        {
          "id": "dfdbq4r1",
          "kind": "pipe-end",
          "x": 1650,
          "y": 870,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating supply (0 more)",
          "rot": 180,
          "link": {
            "pipe": "pp5kmozag"
          }
        },
        {
          "id": "djd9btus",
          "kind": "pipe-end",
          "x": 1650,
          "y": 1080,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating return (0 more)",
          "rot": 180,
          "link": {
            "pipe": "pp289ld9d"
          }
        },
        {
          "id": "de3kywlb",
          "kind": "pipe-end",
          "x": 1650,
          "y": 920,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating supply (0 more)",
          "rot": 180,
          "link": {
            "pipe": "ppnq5zt5k"
          }
        },
        {
          "id": "dt30iv78",
          "kind": "pipe-end",
          "x": 1650,
          "y": 1130,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating return (0 more)",
          "rot": 180,
          "link": {
            "pipe": "ppkr7bsu4"
          }
        },
        {
          "id": "d3v8dhcl",
          "kind": "heatsrc",
          "x": 40,
          "y": 1000,
          "params": {
            "kw": 6,
            "source": "Heat pump",
            "thread": "G 1\""
          },
          "on": true,
          "label": "Heat pump"
        },
        {
          "id": "dvyjraub",
          "kind": "manifold",
          "x": 700,
          "y": 800,
          "params": {
            "outlets": 3,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "valves": "None",
            "closed": "",
            "volts": 24,
            "powerPanel": "",
            "flow": false
          },
          "on": true,
          "label": "Heating flow"
        },
        {
          "id": "decv9r1t",
          "kind": "manifold",
          "x": 700,
          "y": 1010,
          "params": {
            "outlets": 3,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "valves": "None",
            "closed": "",
            "volts": 24,
            "powerPanel": "",
            "flow": false
          },
          "on": true,
          "label": "Heating return"
        },
        {
          "id": "ddpopxfg",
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
          "id": "d124tt0x",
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
          "id": "dm9wcl5e",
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
          "id": "dkeoaltt",
          "kind": "adapter",
          "x": 647,
          "y": 1075,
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
          "id": "djsgaxfx",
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
          "id": "def67oq1",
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
          "id": "d0nr3k0k",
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
          "id": "d2wtkz5v",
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
          "id": "dkoe1fm4",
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
        },
        {
          "id": "ddpy21l0",
          "kind": "adapter",
          "x": 810,
          "y": 1129,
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
          "id": "dh9kj5tr",
          "kind": "pipe-end",
          "x": 1650,
          "y": 820,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating supply (0 more)",
          "rot": 180,
          "link": {
            "pipe": "pptqbzrwn"
          }
        },
        {
          "id": "djzenbh4",
          "kind": "pipe-end",
          "x": 1650,
          "y": 980,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating return (0 more)",
          "rot": 180,
          "link": {
            "pipe": "ppnpryvkg"
          }
        },
        {
          "id": "dkzh8t1b",
          "kind": "heatsrc",
          "x": 40,
          "y": 1000,
          "params": {
            "kw": 6,
            "source": "Heat pump",
            "thread": "G 1\""
          },
          "on": true,
          "label": "Heat pump"
        },
        {
          "id": "d2uwt91e",
          "kind": "manifold",
          "x": 700,
          "y": 800,
          "params": {
            "outlets": 2,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "valves": "None",
            "closed": "",
            "volts": 24,
            "powerPanel": "",
            "flow": false
          },
          "on": true,
          "label": "Heating flow"
        },
        {
          "id": "d5ssbojp",
          "kind": "manifold",
          "x": 700,
          "y": 960,
          "params": {
            "outlets": 2,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "valves": "None",
            "closed": "",
            "volts": 24,
            "powerPanel": "",
            "flow": false
          },
          "on": true,
          "label": "Heating return"
        },
        {
          "id": "dz6of1l0",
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
          "id": "dxvr6nwo",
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
          "id": "dse21pv1",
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
          "id": "ds1bdg41",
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
          "id": "dc8b0ygw",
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
          "id": "dolv9bdl",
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
          "id": "d4fziitc",
          "kind": "pipe-end",
          "x": 1650,
          "y": 820,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating supply (0 more)",
          "rot": 180,
          "link": {
            "pipe": "pptfviumn"
          }
        },
        {
          "id": "d93g3pu9",
          "kind": "pipe-end",
          "x": 1650,
          "y": 980,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating return (0 more)",
          "rot": 180,
          "link": {
            "pipe": "ppb8zk5e7"
          }
        },
        {
          "id": "dpdidl89",
          "kind": "heatsrc",
          "x": 40,
          "y": 1000,
          "params": {
            "kw": 6,
            "source": "Heat pump",
            "thread": "G 1\""
          },
          "on": true,
          "label": "Heat pump"
        },
        {
          "id": "d2qyyl6z",
          "kind": "manifold",
          "x": 700,
          "y": 800,
          "params": {
            "outlets": 2,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "valves": "None",
            "closed": "",
            "volts": 24,
            "powerPanel": "",
            "flow": false
          },
          "on": true,
          "label": "Heating flow"
        },
        {
          "id": "dejsifow",
          "kind": "manifold",
          "x": 700,
          "y": 960,
          "params": {
            "outlets": 2,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "valves": "None",
            "closed": "",
            "volts": 24,
            "powerPanel": "",
            "flow": false
          },
          "on": true,
          "label": "Heating return"
        },
        {
          "id": "dwdabeys",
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
          "id": "dwcx8olh",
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
          "id": "d8hxsqmt",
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
          "id": "dmfu2ywe",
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
          "id": "dip0aldh",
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
          "id": "dsa2r4i7",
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
          "id": "dtpuii9w",
          "kind": "pipe-end",
          "x": 1650,
          "y": 820,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating supply (0 more)",
          "rot": 180,
          "link": {
            "pipe": "ppmipv0sa"
          }
        },
        {
          "id": "dgqayab1",
          "kind": "pipe-end",
          "x": 1650,
          "y": 980,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating return (0 more)",
          "rot": 180,
          "link": {
            "pipe": "ppgpw1qqt"
          }
        },
        {
          "id": "dbb8vk9n",
          "kind": "heatsrc",
          "x": 40,
          "y": 1000,
          "params": {
            "kw": 6,
            "source": "Heat pump",
            "thread": "G 1\""
          },
          "on": true,
          "label": "Heat pump"
        },
        {
          "id": "di3sqhua",
          "kind": "manifold",
          "x": 700,
          "y": 800,
          "params": {
            "outlets": 2,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "valves": "None",
            "closed": "",
            "volts": 24,
            "powerPanel": "",
            "flow": false
          },
          "on": true,
          "label": "Heating flow"
        },
        {
          "id": "dr3ajwfk",
          "kind": "manifold",
          "x": 700,
          "y": 960,
          "params": {
            "outlets": 2,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "valves": "None",
            "closed": "",
            "volts": 24,
            "powerPanel": "",
            "flow": false
          },
          "on": true,
          "label": "Heating return"
        },
        {
          "id": "dybz58fo",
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
          "id": "dpjv29e3",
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
          "id": "d8gqltgu",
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
          "id": "dv30govk",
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
          "id": "d18fxf91",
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
          "id": "dd7qucz6",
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
          "id": "dek2bxxh",
          "kind": "pipe-end",
          "x": 1650,
          "y": 820,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating supply (0 more)",
          "rot": 180,
          "link": {
            "pipe": "ppxltdu6r"
          }
        },
        {
          "id": "dzt9cmnc",
          "kind": "pipe-end",
          "x": 1650,
          "y": 980,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating return (0 more)",
          "rot": 180,
          "link": {
            "pipe": "pp459727u"
          }
        },
        {
          "id": "ds29ub3b",
          "kind": "heatsrc",
          "x": 40,
          "y": 1000,
          "params": {
            "kw": 6,
            "source": "Heat pump",
            "thread": "G 1\""
          },
          "on": true,
          "label": "Heat pump"
        },
        {
          "id": "daqijvsk",
          "kind": "manifold",
          "x": 700,
          "y": 800,
          "params": {
            "outlets": 2,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "valves": "None",
            "closed": "",
            "volts": 24,
            "powerPanel": "",
            "flow": false
          },
          "on": true,
          "label": "Heating flow"
        },
        {
          "id": "dhlhizpz",
          "kind": "manifold",
          "x": 700,
          "y": 960,
          "params": {
            "outlets": 2,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "valves": "None",
            "closed": "",
            "volts": 24,
            "powerPanel": "",
            "flow": false
          },
          "on": true,
          "label": "Heating return"
        },
        {
          "id": "d14to56v",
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
          "id": "dmld4j0q",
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
          "id": "dd96wdhf",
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
          "id": "dc9hqtgd",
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
          "id": "dcz7t0bk",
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
          "id": "dggv37s5",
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
          "id": "dkmogv0c",
          "kind": "pipe-end",
          "x": 1650,
          "y": 820,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating supply (0 more)",
          "rot": 180,
          "link": {
            "pipe": "ppj948jlm"
          }
        },
        {
          "id": "d56wxwsx",
          "kind": "pipe-end",
          "x": 1650,
          "y": 980,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating return (0 more)",
          "rot": 180,
          "link": {
            "pipe": "pp03kdfow"
          }
        },
        {
          "id": "dxphck10",
          "kind": "heatsrc",
          "x": 40,
          "y": 1000,
          "params": {
            "kw": 6,
            "source": "Heat pump",
            "thread": "G 1\""
          },
          "on": true,
          "label": "Heat pump"
        },
        {
          "id": "djgxjx7y",
          "kind": "manifold",
          "x": 700,
          "y": 800,
          "params": {
            "outlets": 2,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "valves": "None",
            "closed": "",
            "volts": 24,
            "powerPanel": "",
            "flow": false
          },
          "on": true,
          "label": "Heating flow"
        },
        {
          "id": "d1nytlbv",
          "kind": "manifold",
          "x": 700,
          "y": 960,
          "params": {
            "outlets": 2,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "valves": "None",
            "closed": "",
            "volts": 24,
            "powerPanel": "",
            "flow": false
          },
          "on": true,
          "label": "Heating return"
        },
        {
          "id": "dvwvcb0r",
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
          "id": "dsj6fq6v",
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
          "id": "dc5hfycg",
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
          "id": "dbbhvtdy",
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
          "id": "dcv2p3bp",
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
          "id": "dn2pofkb",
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
          "id": "dweg3vdz",
          "kind": "pipe-end",
          "x": 1650,
          "y": 820,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating supply (0 more)",
          "rot": 180,
          "link": {
            "pipe": "ppxt7u9aj"
          }
        },
        {
          "id": "dtuyte6f",
          "kind": "pipe-end",
          "x": 1650,
          "y": 980,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating return (0 more)",
          "rot": 180,
          "link": {
            "pipe": "ppek509rr"
          }
        },
        {
          "id": "dfm1bv2x",
          "kind": "heatsrc",
          "x": 40,
          "y": 1000,
          "params": {
            "kw": 6,
            "source": "Heat pump",
            "thread": "G 1\""
          },
          "on": true,
          "label": "Heat pump"
        },
        {
          "id": "doodqs70",
          "kind": "manifold",
          "x": 700,
          "y": 800,
          "params": {
            "outlets": 2,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "valves": "None",
            "closed": "",
            "volts": 24,
            "powerPanel": "",
            "flow": false
          },
          "on": true,
          "label": "Heating flow"
        },
        {
          "id": "dego8pc8",
          "kind": "manifold",
          "x": 700,
          "y": 960,
          "params": {
            "outlets": 2,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "valves": "None",
            "closed": "",
            "volts": 24,
            "powerPanel": "",
            "flow": false
          },
          "on": true,
          "label": "Heating return"
        },
        {
          "id": "dxf2x7fl",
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
          "id": "dpd5mi16",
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
          "id": "d0k7yq2d",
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
          "id": "dfz5nm38",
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
          "id": "dbhle17q",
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
          "id": "drflqhtm",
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
          "id": "dlm08wtc",
          "kind": "pipe-end",
          "x": 1650,
          "y": 820,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating supply (0 more)",
          "rot": 180,
          "link": {
            "pipe": "ppn89a60c"
          }
        },
        {
          "id": "dno1qgyl",
          "kind": "pipe-end",
          "x": 1650,
          "y": 980,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating return (0 more)",
          "rot": 180,
          "link": {
            "pipe": "pp012h09w"
          }
        },
        {
          "id": "dnrjy2np",
          "kind": "heatsrc",
          "x": 40,
          "y": 1000,
          "params": {
            "kw": 6,
            "source": "Heat pump",
            "thread": "G 1\""
          },
          "on": true,
          "label": "Heat pump"
        },
        {
          "id": "drw76dw7",
          "kind": "manifold",
          "x": 700,
          "y": 800,
          "params": {
            "outlets": 2,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "valves": "None",
            "closed": "",
            "volts": 24,
            "powerPanel": "",
            "flow": false
          },
          "on": true,
          "label": "Heating flow"
        },
        {
          "id": "dc7bmtq6",
          "kind": "manifold",
          "x": 700,
          "y": 960,
          "params": {
            "outlets": 2,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "valves": "None",
            "closed": "",
            "volts": 24,
            "powerPanel": "",
            "flow": false
          },
          "on": true,
          "label": "Heating return"
        },
        {
          "id": "davt0qgd",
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
          "id": "d9f63z9f",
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
          "id": "dhplmarq",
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
          "id": "doxtn40d",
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
          "id": "d706lbzc",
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
          "id": "d6qo3nrd",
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
          "id": "dn26hbl2",
          "kind": "pipe-end",
          "x": 1650,
          "y": 820,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating supply (0 more)",
          "rot": 180,
          "link": {
            "pipe": "ppgd6hmb9"
          }
        },
        {
          "id": "di7jk4y1",
          "kind": "pipe-end",
          "x": 1650,
          "y": 980,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating return (0 more)",
          "rot": 180,
          "link": {
            "pipe": "ppvoqy29l"
          }
        },
        {
          "id": "d3t20os3",
          "kind": "heatsrc",
          "x": 40,
          "y": 1000,
          "params": {
            "kw": 6,
            "source": "Heat pump",
            "thread": "G 1\""
          },
          "on": true,
          "label": "Heat pump"
        },
        {
          "id": "dgm1pd9f",
          "kind": "manifold",
          "x": 700,
          "y": 800,
          "params": {
            "outlets": 2,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "valves": "None",
            "closed": "",
            "volts": 24,
            "powerPanel": "",
            "flow": false
          },
          "on": true,
          "label": "Heating flow"
        },
        {
          "id": "dfli1c13",
          "kind": "manifold",
          "x": 700,
          "y": 960,
          "params": {
            "outlets": 2,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "valves": "None",
            "closed": "",
            "volts": 24,
            "powerPanel": "",
            "flow": false
          },
          "on": true,
          "label": "Heating return"
        },
        {
          "id": "dm7058my",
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
          "id": "djkkj4g4",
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
          "id": "drshohjk",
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
          "id": "d1imk23v",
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
          "id": "d4g01f48",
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
          "id": "ds5tjanh",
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
          "id": "dvnr9mo4",
          "kind": "pipe-end",
          "x": 1650,
          "y": 820,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating supply (0 more)",
          "link": {
            "pipe": "ppdxqfyrj"
          },
          "rot": 180
        },
        {
          "id": "dd67hfhd",
          "kind": "pipe-end",
          "x": 1650,
          "y": 980,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: 3rd floor to Living room floor heating return (0 more)",
          "link": {
            "pipe": "ppqjjpzxl"
          },
          "rot": 180
        },
        {
          "id": "dod60x4x",
          "kind": "heatsrc",
          "x": 40,
          "y": 1000,
          "params": {
            "kw": 6,
            "source": "Heat pump",
            "thread": "G 1\""
          },
          "on": true,
          "label": "Heat pump"
        },
        {
          "id": "dxq31l4v",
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
          "id": "df64feg3",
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
          "id": "dskpbjp0",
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
          "id": "d9tom0t5",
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
          "id": "dawee6wi",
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
          "id": "d6kizwso",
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
          "id": "dmxunab6",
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
          "id": "dtglxaj7",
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
        }
      ],
      "pipes": [
        {
          "id": "wqwhcbgja",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d15gqdjj",
            "port": "a"
          },
          "to": {
            "device": "dr4wuc9x",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq84otycg",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d15gqdjj",
            "port": "b"
          },
          "to": {
            "device": "d4uvxq8k",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wqbb5eg17",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d31m6kvf",
            "port": "a"
          },
          "to": {
            "device": "d4uvxq8k",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqc6ujq43",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dum45rp3",
            "port": "a"
          },
          "to": {
            "device": "d31m6kvf",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq7awlkpb",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d869lny9",
            "port": "a"
          },
          "to": {
            "device": "dum45rp3",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqdfggrdk",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d869lny9",
            "port": "b"
          },
          "to": {
            "device": "dfg2x0zf",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wq6vvo9d0",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "drlprpiw",
            "port": "a"
          },
          "to": {
            "device": "dfg2x0zf",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqq290byu",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "drlprpiw",
            "port": "b"
          },
          "to": {
            "device": "dyz0hks0",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wqqxy441i",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dj7xdez2",
            "port": "a"
          },
          "to": {
            "device": "dyz0hks0",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq541c0yc",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dj7xdez2",
            "port": "b"
          },
          "to": {
            "device": "d7zq1b7f",
            "port": "in"
          },
          "rigid": true
        },
        {
          "id": "wqbd0h9xc",
          "service": "cold",
          "material": "copper",
          "dn": 35,
          "from": {
            "device": "dnkdnil9",
            "port": "out"
          },
          "to": {
            "device": "dg5o60cm",
            "port": "a"
          }
        },
        {
          "id": "wqflffegm",
          "service": "cold",
          "material": "pex-al",
          "dn": 26,
          "from": {
            "device": "dpo5mae0",
            "port": "a"
          },
          "to": {
            "device": "d1jk7429",
            "port": "p"
          }
        },
        {
          "id": "wqvpe7ddy",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "dq692kxn",
            "port": "p"
          },
          "to": {
            "device": "di87aduz",
            "port": "a"
          }
        },
        {
          "id": "wqfm4jhna",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dd4gyz9y",
            "port": "in"
          },
          "to": {
            "device": "dqarvksk",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq1n04g9k",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "dos3ilu2",
            "port": "a"
          },
          "to": {
            "device": "detbuq6v",
            "port": "p"
          }
        },
        {
          "id": "wqrhky87g",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dr4wuc9x",
            "port": "a"
          },
          "to": {
            "device": "dg5o60cm",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq8rmdaoz",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d7zq1b7f",
            "port": "o1"
          },
          "to": {
            "device": "dpo5mae0",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq67ihc20",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dqarvksk",
            "port": "a"
          },
          "to": {
            "device": "di87aduz",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqosd5fp5",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dd4gyz9y",
            "port": "o1"
          },
          "to": {
            "device": "dos3ilu2",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqk27lt7a",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "ddpopxfg",
            "port": "a"
          },
          "to": {
            "device": "d124tt0x",
            "port": "a"
          }
        },
        {
          "id": "wqp7ea32a",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dm9wcl5e",
            "port": "a"
          },
          "to": {
            "device": "dkeoaltt",
            "port": "a"
          }
        },
        {
          "id": "wqc71ff1q",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "djsgaxfx",
            "port": "a"
          },
          "to": {
            "device": "d6do5ybd",
            "port": "p"
          }
        },
        {
          "id": "wq277ti4u",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "def67oq1",
            "port": "a"
          },
          "to": {
            "device": "dfdbq4r1",
            "port": "p"
          }
        },
        {
          "id": "wqrpcs9s9",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d0nr3k0k",
            "port": "a"
          },
          "to": {
            "device": "de3kywlb",
            "port": "p"
          }
        },
        {
          "id": "wqhvx4d6c",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d2wtkz5v",
            "port": "a"
          },
          "to": {
            "device": "drosf78c",
            "port": "p"
          }
        },
        {
          "id": "wqw311i7o",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dkoe1fm4",
            "port": "a"
          },
          "to": {
            "device": "djd9btus",
            "port": "p"
          }
        },
        {
          "id": "wqsbrfhbf",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "ddpy21l0",
            "port": "a"
          },
          "to": {
            "device": "dt30iv78",
            "port": "p"
          }
        },
        {
          "id": "wq9ioy8n8",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3v8dhcl",
            "port": "flow"
          },
          "to": {
            "device": "ddpopxfg",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqxrikwnf",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dvyjraub",
            "port": "in"
          },
          "to": {
            "device": "d124tt0x",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqrb1t4x8",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3v8dhcl",
            "port": "return"
          },
          "to": {
            "device": "dm9wcl5e",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqgm3nj31",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "decv9r1t",
            "port": "in"
          },
          "to": {
            "device": "dkeoaltt",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqxr9ymd4",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dvyjraub",
            "port": "o1"
          },
          "to": {
            "device": "djsgaxfx",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq9qk3u2x",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dvyjraub",
            "port": "o2"
          },
          "to": {
            "device": "def67oq1",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqdmehkbq",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dvyjraub",
            "port": "o3"
          },
          "to": {
            "device": "d0nr3k0k",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqcd8l23q",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "decv9r1t",
            "port": "o1"
          },
          "to": {
            "device": "d2wtkz5v",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq78ipehn",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "decv9r1t",
            "port": "o2"
          },
          "to": {
            "device": "dkoe1fm4",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqoipi6i3",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "decv9r1t",
            "port": "o3"
          },
          "to": {
            "device": "ddpy21l0",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqwc7ptpl",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dz6of1l0",
            "port": "a"
          },
          "to": {
            "device": "dxvr6nwo",
            "port": "a"
          }
        },
        {
          "id": "wqg59mzx2",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dse21pv1",
            "port": "a"
          },
          "to": {
            "device": "ds1bdg41",
            "port": "a"
          }
        },
        {
          "id": "wqjxbsjej",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dc8b0ygw",
            "port": "a"
          },
          "to": {
            "device": "dh9kj5tr",
            "port": "p"
          }
        },
        {
          "id": "wq2lt4xh2",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dolv9bdl",
            "port": "a"
          },
          "to": {
            "device": "djzenbh4",
            "port": "p"
          }
        },
        {
          "id": "wqh5q7n1r",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dkzh8t1b",
            "port": "flow"
          },
          "to": {
            "device": "dz6of1l0",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqh2akxhu",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d2uwt91e",
            "port": "in"
          },
          "to": {
            "device": "dxvr6nwo",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq2nuontx",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dkzh8t1b",
            "port": "return"
          },
          "to": {
            "device": "dse21pv1",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqddmbvj1",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d5ssbojp",
            "port": "in"
          },
          "to": {
            "device": "ds1bdg41",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqfhddmdf",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d2uwt91e",
            "port": "o1"
          },
          "to": {
            "device": "dc8b0ygw",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqydy6ap9",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d5ssbojp",
            "port": "o1"
          },
          "to": {
            "device": "dolv9bdl",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqrstzt6d",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dwdabeys",
            "port": "a"
          },
          "to": {
            "device": "dwcx8olh",
            "port": "a"
          }
        },
        {
          "id": "wqx7pbaek",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d8hxsqmt",
            "port": "a"
          },
          "to": {
            "device": "dmfu2ywe",
            "port": "a"
          }
        },
        {
          "id": "wqdi5byik",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dip0aldh",
            "port": "a"
          },
          "to": {
            "device": "d4fziitc",
            "port": "p"
          }
        },
        {
          "id": "wq6n85qkd",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dsa2r4i7",
            "port": "a"
          },
          "to": {
            "device": "d93g3pu9",
            "port": "p"
          }
        },
        {
          "id": "wqe08fp30",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dpdidl89",
            "port": "flow"
          },
          "to": {
            "device": "dwdabeys",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqmciwrou",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d2qyyl6z",
            "port": "in"
          },
          "to": {
            "device": "dwcx8olh",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqfys0sq8",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dpdidl89",
            "port": "return"
          },
          "to": {
            "device": "d8hxsqmt",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq7gwiiab",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dejsifow",
            "port": "in"
          },
          "to": {
            "device": "dmfu2ywe",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqwqv2gl7",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d2qyyl6z",
            "port": "o1"
          },
          "to": {
            "device": "dip0aldh",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqqf4z8x3",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dejsifow",
            "port": "o1"
          },
          "to": {
            "device": "dsa2r4i7",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq93c4a02",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dybz58fo",
            "port": "a"
          },
          "to": {
            "device": "dpjv29e3",
            "port": "a"
          }
        },
        {
          "id": "wqmo0rrwr",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d8gqltgu",
            "port": "a"
          },
          "to": {
            "device": "dv30govk",
            "port": "a"
          }
        },
        {
          "id": "wq7l2i49u",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d18fxf91",
            "port": "a"
          },
          "to": {
            "device": "dtpuii9w",
            "port": "p"
          }
        },
        {
          "id": "wqukq7ed4",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dd7qucz6",
            "port": "a"
          },
          "to": {
            "device": "dgqayab1",
            "port": "p"
          }
        },
        {
          "id": "wqajogcme",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dbb8vk9n",
            "port": "flow"
          },
          "to": {
            "device": "dybz58fo",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq2eommzq",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "di3sqhua",
            "port": "in"
          },
          "to": {
            "device": "dpjv29e3",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq3lv88kw",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dbb8vk9n",
            "port": "return"
          },
          "to": {
            "device": "d8gqltgu",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqbswt6v4",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dr3ajwfk",
            "port": "in"
          },
          "to": {
            "device": "dv30govk",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq4r77kbu",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "di3sqhua",
            "port": "o1"
          },
          "to": {
            "device": "d18fxf91",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqw1q1y6r",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dr3ajwfk",
            "port": "o1"
          },
          "to": {
            "device": "dd7qucz6",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq52mykxn",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d14to56v",
            "port": "a"
          },
          "to": {
            "device": "dmld4j0q",
            "port": "a"
          }
        },
        {
          "id": "wqp8ou1i0",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dd96wdhf",
            "port": "a"
          },
          "to": {
            "device": "dc9hqtgd",
            "port": "a"
          }
        },
        {
          "id": "wqzzfb1hp",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dcz7t0bk",
            "port": "a"
          },
          "to": {
            "device": "dek2bxxh",
            "port": "p"
          }
        },
        {
          "id": "wqm7f9vlh",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dggv37s5",
            "port": "a"
          },
          "to": {
            "device": "dzt9cmnc",
            "port": "p"
          }
        },
        {
          "id": "wqq4li7ks",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "ds29ub3b",
            "port": "flow"
          },
          "to": {
            "device": "d14to56v",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqqubqhjo",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "daqijvsk",
            "port": "in"
          },
          "to": {
            "device": "dmld4j0q",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqds8bhzd",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "ds29ub3b",
            "port": "return"
          },
          "to": {
            "device": "dd96wdhf",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqe6egj3w",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dhlhizpz",
            "port": "in"
          },
          "to": {
            "device": "dc9hqtgd",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqn7k92qm",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "daqijvsk",
            "port": "o1"
          },
          "to": {
            "device": "dcz7t0bk",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqiuekl6y",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dhlhizpz",
            "port": "o1"
          },
          "to": {
            "device": "dggv37s5",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqrzojpmc",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dvwvcb0r",
            "port": "a"
          },
          "to": {
            "device": "dsj6fq6v",
            "port": "a"
          }
        },
        {
          "id": "wqkzwpqwp",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dc5hfycg",
            "port": "a"
          },
          "to": {
            "device": "dbbhvtdy",
            "port": "a"
          }
        },
        {
          "id": "wqdyyf2hb",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dcv2p3bp",
            "port": "a"
          },
          "to": {
            "device": "dkmogv0c",
            "port": "p"
          }
        },
        {
          "id": "wqmevp7wd",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dn2pofkb",
            "port": "a"
          },
          "to": {
            "device": "d56wxwsx",
            "port": "p"
          }
        },
        {
          "id": "wqcgqr5nk",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dxphck10",
            "port": "flow"
          },
          "to": {
            "device": "dvwvcb0r",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqhsrkdux",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "djgxjx7y",
            "port": "in"
          },
          "to": {
            "device": "dsj6fq6v",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqi6w402g",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dxphck10",
            "port": "return"
          },
          "to": {
            "device": "dc5hfycg",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqp57tpdf",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d1nytlbv",
            "port": "in"
          },
          "to": {
            "device": "dbbhvtdy",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq87ip22g",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "djgxjx7y",
            "port": "o1"
          },
          "to": {
            "device": "dcv2p3bp",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqvozz4xo",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d1nytlbv",
            "port": "o1"
          },
          "to": {
            "device": "dn2pofkb",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq56sqo7w",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dxf2x7fl",
            "port": "a"
          },
          "to": {
            "device": "dpd5mi16",
            "port": "a"
          }
        },
        {
          "id": "wqr2lo9nu",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d0k7yq2d",
            "port": "a"
          },
          "to": {
            "device": "dfz5nm38",
            "port": "a"
          }
        },
        {
          "id": "wqlkssgzm",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dbhle17q",
            "port": "a"
          },
          "to": {
            "device": "dweg3vdz",
            "port": "p"
          }
        },
        {
          "id": "wqrdcqaet",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "drflqhtm",
            "port": "a"
          },
          "to": {
            "device": "dtuyte6f",
            "port": "p"
          }
        },
        {
          "id": "wq2gdllq5",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dfm1bv2x",
            "port": "flow"
          },
          "to": {
            "device": "dxf2x7fl",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqipfnelb",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "doodqs70",
            "port": "in"
          },
          "to": {
            "device": "dpd5mi16",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wquih2eex",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dfm1bv2x",
            "port": "return"
          },
          "to": {
            "device": "d0k7yq2d",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqelf1zer",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dego8pc8",
            "port": "in"
          },
          "to": {
            "device": "dfz5nm38",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqi4u5do1",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "doodqs70",
            "port": "o1"
          },
          "to": {
            "device": "dbhle17q",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqnxo6u4b",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dego8pc8",
            "port": "o1"
          },
          "to": {
            "device": "drflqhtm",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqm7fotm0",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "davt0qgd",
            "port": "a"
          },
          "to": {
            "device": "d9f63z9f",
            "port": "a"
          }
        },
        {
          "id": "wqw8p8csh",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dhplmarq",
            "port": "a"
          },
          "to": {
            "device": "doxtn40d",
            "port": "a"
          }
        },
        {
          "id": "wq9rc75rv",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d706lbzc",
            "port": "a"
          },
          "to": {
            "device": "dlm08wtc",
            "port": "p"
          }
        },
        {
          "id": "wqkaldysv",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d6qo3nrd",
            "port": "a"
          },
          "to": {
            "device": "dno1qgyl",
            "port": "p"
          }
        },
        {
          "id": "wqj1ezgm7",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dnrjy2np",
            "port": "flow"
          },
          "to": {
            "device": "davt0qgd",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq7ookqbb",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "drw76dw7",
            "port": "in"
          },
          "to": {
            "device": "d9f63z9f",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqde73til",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dnrjy2np",
            "port": "return"
          },
          "to": {
            "device": "dhplmarq",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqc5m52lq",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dc7bmtq6",
            "port": "in"
          },
          "to": {
            "device": "doxtn40d",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqnzdv789",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "drw76dw7",
            "port": "o1"
          },
          "to": {
            "device": "d706lbzc",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqk897q93",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dc7bmtq6",
            "port": "o1"
          },
          "to": {
            "device": "d6qo3nrd",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqmvdulpj",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dm7058my",
            "port": "a"
          },
          "to": {
            "device": "djkkj4g4",
            "port": "a"
          }
        },
        {
          "id": "wq83gkfv6",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "drshohjk",
            "port": "a"
          },
          "to": {
            "device": "d1imk23v",
            "port": "a"
          }
        },
        {
          "id": "wqwraku0p",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d4g01f48",
            "port": "a"
          },
          "to": {
            "device": "dn26hbl2",
            "port": "p"
          }
        },
        {
          "id": "wqu63vu5j",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "ds5tjanh",
            "port": "a"
          },
          "to": {
            "device": "di7jk4y1",
            "port": "p"
          }
        },
        {
          "id": "wq3vp4yw8",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3t20os3",
            "port": "flow"
          },
          "to": {
            "device": "dm7058my",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqlfigklx",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dgm1pd9f",
            "port": "in"
          },
          "to": {
            "device": "djkkj4g4",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqn40hnvi",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3t20os3",
            "port": "return"
          },
          "to": {
            "device": "drshohjk",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqdhjq4lp",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dfli1c13",
            "port": "in"
          },
          "to": {
            "device": "d1imk23v",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqtsx9wpf",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dgm1pd9f",
            "port": "o1"
          },
          "to": {
            "device": "d4g01f48",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq2au72cu",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dfli1c13",
            "port": "o1"
          },
          "to": {
            "device": "ds5tjanh",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqf0b1yy2",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dskpbjp0",
            "port": "a"
          },
          "to": {
            "device": "d9tom0t5",
            "port": "a"
          }
        },
        {
          "id": "wqta28m5y",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dawee6wi",
            "port": "a"
          },
          "to": {
            "device": "d6kizwso",
            "port": "a"
          }
        },
        {
          "id": "wqeq67kbk",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dmxunab6",
            "port": "a"
          },
          "to": {
            "device": "dvnr9mo4",
            "port": "p"
          }
        },
        {
          "id": "wqilxsflw",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dtglxaj7",
            "port": "a"
          },
          "to": {
            "device": "dd67hfhd",
            "port": "p"
          }
        },
        {
          "id": "wqvz2jf8g",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dod60x4x",
            "port": "flow"
          },
          "to": {
            "device": "dskpbjp0",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqmh9rs7r",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dxq31l4v",
            "port": "in"
          },
          "to": {
            "device": "d9tom0t5",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqldalp1e",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dod60x4x",
            "port": "return"
          },
          "to": {
            "device": "dawee6wi",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq4575lf1",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "df64feg3",
            "port": "in"
          },
          "to": {
            "device": "d6kizwso",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqt2akmzm",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dxq31l4v",
            "port": "o1"
          },
          "to": {
            "device": "dmxunab6",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqvhmnn6e",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "df64feg3",
            "port": "o1"
          },
          "to": {
            "device": "dtglxaj7",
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
  "furnitureDefs": []
}
