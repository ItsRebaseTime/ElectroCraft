{
  "format": "homecraft",
  "version": 2,
  "name": "House with floor plan",
  "author": "HomeCraft examples",
  "revision": "A",
  "created": "2026-11-20T19:53:06.769Z",
  "modified": "2026-12-08T15:36:26.183Z",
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
      "id": "pmhjjvxp",
      "name": "Main distribution",
      "floor": "Ground floor",
      "room": "Hall",
      "code": "DB1",
      "rails": [
        {
          "id": "a1",
          "modules": 14
        },
        {
          "id": "a2",
          "modules": 14
        },
        {
          "id": "a3",
          "modules": 14
        },
        {
          "id": "rnb7aiup",
          "modules": 15
        },
        {
          "id": "rn939g0z",
          "modules": 14
        }
      ],
      "items": [
        {
          "id": "ipom3ib3",
          "defId": "bus",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "role": "N",
            "In": 100,
            "count": 28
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
          "id": "ijhmi0kl",
          "defId": "bus",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "role": "PE",
            "In": 100,
            "count": 17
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
          "id": "iu9h0il8",
          "defId": "supply",
          "x": 60,
          "y": -300,
          "poleConfig": "1P",
          "params": {
            "phases": 1,
            "In": 32,
            "Un": 230,
            "feeder": "5x10 mm²"
          },
          "on": true,
          "description": "Incoming supply",
          "manufacturer": "",
          "model": ""
        },
        {
          "id": "ifb6a8qi",
          "defId": "isolator",
          "x": 0,
          "y": 0,
          "poleConfig": "2P",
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
          "id": "i51cl65a",
          "defId": "rcd",
          "x": 0,
          "y": 0,
          "poleConfig": "2P",
          "params": {
            "In": 40,
            "IdN": 30,
            "type": "A",
            "Un": 230
          },
          "on": true,
          "description": "RCD 30 mA",
          "manufacturer": "",
          "model": "",
          "railId": "a2",
          "slot": 0
        },
        {
          "id": "i0gsnqxg",
          "defId": "load",
          "x": 49,
          "y": -408,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 600,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Living room sockets",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 3 outlets, about 13.2 m, Ground floor",
          "link": {
            "circuit": "cc6e6wtv"
          }
        },
        {
          "id": "is2cj2ea",
          "defId": "load",
          "x": 25,
          "y": 988,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 900,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Bedroom sockets",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 4 outlets, about 20.3 m, Ground floor",
          "link": {
            "circuit": "cq6ktibr"
          }
        },
        {
          "id": "i19x39yr",
          "defId": "load",
          "x": 215,
          "y": 988,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 750,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Office sockets",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 2 outlets, about 9.9 m, Ground floor",
          "link": {
            "circuit": "c8hpyz5b"
          }
        },
        {
          "id": "iijb5a3y",
          "defId": "load",
          "x": 25,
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
          "note": "3x1.5 mm², 1 outlet, about 4.2 m, Ground floor",
          "link": {
            "circuit": "c463nhcx"
          }
        },
        {
          "id": "io46svwd",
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
          "description": "Lighting",
          "manufacturer": "",
          "model": "",
          "railId": "a3",
          "slot": 0
        },
        {
          "id": "id37dv5t",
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
          "description": "Living room sockets",
          "manufacturer": "",
          "model": "",
          "railId": "a3",
          "slot": 1
        },
        {
          "id": "iz0qn6ev",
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
          "description": "Bedroom sockets",
          "manufacturer": "",
          "model": "",
          "railId": "a3",
          "slot": 2
        },
        {
          "id": "is8p6kmm",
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
          "description": "Office sockets",
          "manufacturer": "",
          "model": "",
          "railId": "a3",
          "slot": 3
        },
        {
          "id": "ilv5n60t",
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
          "slot": 4
        },
        {
          "id": "i3o5aodz",
          "defId": "load",
          "x": 215,
          "y": 1086,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 450,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Bedroom sockets",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 3 outlets, about 21.6 m, First floor",
          "link": {
            "circuit": "ciz25htd"
          }
        },
        {
          "id": "iwctvhs6",
          "defId": "load",
          "x": 25,
          "y": 1184,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 450,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Landing and bedroom 2 sockets",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 3 outlets, about 25.4 m, First floor",
          "link": {
            "circuit": "c45og7cm"
          }
        },
        {
          "id": "i0sy8e11",
          "defId": "load",
          "x": 191,
          "y": -408,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 180,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting Living room",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 5.9 m, Ground floor",
          "link": {
            "circuit": "c2q7aozv"
          }
        },
        {
          "id": "iwkckmro",
          "defId": "load",
          "x": 215,
          "y": 1184,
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
          "note": "3x1.5 mm², 1 outlet, about 5.5 m, Ground floor",
          "link": {
            "circuit": "cdg89vq6"
          }
        },
        {
          "id": "ieg6bm3o",
          "defId": "load",
          "x": 49,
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
          "note": "3x1.5 mm², 1 outlet, about 7.8 m, Ground floor",
          "link": {
            "circuit": "cd1er9l5"
          }
        },
        {
          "id": "i4zy8ob8",
          "defId": "load",
          "x": 25,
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
          "description": "Switch Kitchen",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 8.9 m, Ground floor",
          "link": {
            "circuit": "cyxc2fjz"
          }
        },
        {
          "id": "i30xd50w",
          "defId": "load",
          "x": 191,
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
          "description": "Lighting Bedroom 1",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 11.7 m, Ground floor",
          "link": {
            "circuit": "c834o062"
          }
        },
        {
          "id": "ik7uv94m",
          "defId": "load",
          "x": 215,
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
          "description": "Switch Bedroom 1",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 9.2 m, Ground floor",
          "link": {
            "circuit": "ci90u4s9"
          }
        },
        {
          "id": "ijlz83zf",
          "defId": "load",
          "x": 49,
          "y": -604,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 60,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting Home office",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 2.1 m, Ground floor",
          "link": {
            "circuit": "conxirvq"
          }
        },
        {
          "id": "i2lwf0wg",
          "defId": "load",
          "x": 191,
          "y": -604,
          "poleConfig": "1P",
          "params": {
            "kind": "switch",
            "phases": 1,
            "P": 0,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Switch Home office",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 4.0 m, Ground floor",
          "link": {
            "circuit": "caf0odqq"
          }
        },
        {
          "id": "io09hch4",
          "defId": "load",
          "x": 49,
          "y": -702,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 60,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting Bathroom",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 6.8 m, Ground floor",
          "link": {
            "circuit": "cesph5n9"
          }
        },
        {
          "id": "ic823ead",
          "defId": "load",
          "x": 25,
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
          "description": "Switch Bathroom",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 5.7 m, Ground floor",
          "link": {
            "circuit": "cqy6wqcu"
          }
        },
        {
          "id": "iem0q8mj",
          "defId": "load",
          "x": 191,
          "y": -702,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 120,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting Bedroom 2",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 9.4 m, Ground floor",
          "link": {
            "circuit": "cyiu52gq"
          }
        },
        {
          "id": "icn31nyh",
          "defId": "load",
          "x": 215,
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
          "description": "Switch Bedroom 2",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 8.5 m, Ground floor",
          "link": {
            "circuit": "cxlc5rgs"
          }
        },
        {
          "id": "ijh628i0",
          "defId": "load",
          "x": 49,
          "y": -800,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 60,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting Hall",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 2.3 m, Ground floor",
          "link": {
            "circuit": "cma2dd6i"
          }
        },
        {
          "id": "i4j7y2lj",
          "defId": "load",
          "x": 25,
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
          "description": "Switch Hall",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 3.5 m, Ground floor",
          "link": {
            "circuit": "czz1y7si"
          }
        },
        {
          "id": "iiasc5or",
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
          "railId": "rnb7aiup",
          "slot": 0
        },
        {
          "id": "iupvz8k3",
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
          "railId": "rnb7aiup",
          "slot": 2
        },
        {
          "id": "inxeefrt",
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
          "railId": "rnb7aiup",
          "slot": 4
        },
        {
          "id": "io99l5le",
          "defId": "lib-impulse-relay",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 10,
            "Un": 230
          },
          "on": true,
          "description": "Impulse relay Home office",
          "manufacturer": "",
          "model": "",
          "railId": "rnb7aiup",
          "slot": 6
        },
        {
          "id": "igl3wrzu",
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
          "railId": "rnb7aiup",
          "slot": 8
        },
        {
          "id": "iiuu35ef",
          "defId": "lib-impulse-relay",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 10,
            "Un": 230
          },
          "on": true,
          "description": "Impulse relay Bedroom 2",
          "manufacturer": "",
          "model": "",
          "railId": "rnb7aiup",
          "slot": 10
        },
        {
          "id": "irqssk00",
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
          "railId": "rnb7aiup",
          "slot": 12
        },
        {
          "id": "igig3mjm",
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
          "description": "First floor lighting",
          "manufacturer": "",
          "model": "",
          "railId": "a3",
          "slot": 5
        },
        {
          "id": "ierpizru",
          "defId": "load",
          "x": 191,
          "y": -800,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 60,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting Room 1",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 8.6 m, First floor",
          "link": {
            "circuit": "c0wx8tyr"
          }
        },
        {
          "id": "iox4iavz",
          "defId": "load",
          "x": 215,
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
          "description": "Switch Room 1",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 9.1 m, First floor",
          "link": {
            "circuit": "cpu6lqp7"
          }
        },
        {
          "id": "icfmwqg6",
          "defId": "load",
          "x": 49,
          "y": -898,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 60,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting Room 2",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 11.8 m, First floor",
          "link": {
            "circuit": "cxqtz2at"
          }
        },
        {
          "id": "i1zhltvf",
          "defId": "load",
          "x": 25,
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
          "description": "Switch Room 2",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 7.4 m, First floor",
          "link": {
            "circuit": "cc5bsz6f"
          }
        },
        {
          "id": "izmvmrft",
          "defId": "load",
          "x": 191,
          "y": -898,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 60,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting Room 3",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 8.2 m, First floor",
          "link": {
            "circuit": "cln8d8xw"
          }
        },
        {
          "id": "irq3eyx8",
          "defId": "load",
          "x": 215,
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
          "description": "Switch Room 3",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 6.5 m, First floor",
          "link": {
            "circuit": "c3adj79g"
          }
        },
        {
          "id": "irxkth7x",
          "defId": "load",
          "x": 49,
          "y": -996,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 60,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting Room 4",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 14.2 m, First floor",
          "link": {
            "circuit": "cl5am4q9"
          }
        },
        {
          "id": "i6bn87py",
          "defId": "load",
          "x": 25,
          "y": 1674,
          "poleConfig": "1P",
          "params": {
            "kind": "switch",
            "phases": 1,
            "P": 0,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Switch Room 4",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 11.6 m, First floor",
          "link": {
            "circuit": "czb1a0mb"
          }
        },
        {
          "id": "igckd4bf",
          "defId": "lib-impulse-relay",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 10,
            "Un": 230
          },
          "on": true,
          "description": "Impulse relay Room 1",
          "manufacturer": "",
          "model": "",
          "railId": "rn939g0z",
          "slot": 0
        },
        {
          "id": "iwc5wil5",
          "defId": "lib-impulse-relay",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 10,
            "Un": 230
          },
          "on": true,
          "description": "Impulse relay Room 2",
          "manufacturer": "",
          "model": "",
          "railId": "rn939g0z",
          "slot": 2
        },
        {
          "id": "ikts5mrq",
          "defId": "lib-impulse-relay",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 10,
            "Un": 230
          },
          "on": true,
          "description": "Impulse relay Room 3",
          "manufacturer": "",
          "model": "",
          "railId": "rn939g0z",
          "slot": 4
        },
        {
          "id": "ii0ld53g",
          "defId": "lib-impulse-relay",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 10,
            "Un": 230
          },
          "on": true,
          "description": "Impulse relay Room 4",
          "manufacturer": "",
          "model": "",
          "railId": "rn939g0z",
          "slot": 6
        },
        {
          "id": "idshtwak",
          "defId": "load",
          "x": 215,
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
          "description": "Thermostat: TH1",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 5.6 m, Ground floor",
          "link": {
            "circuit": "c0l696ku"
          }
        },
        {
          "id": "ilf42asx",
          "defId": "load",
          "x": 25,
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
          "description": "Thermostat: TH1",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 13.9 m, First floor",
          "link": {
            "circuit": "c79lbck4"
          }
        },
        {
          "id": "i1wj0mj5",
          "defId": "load",
          "x": 215,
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
          "description": "Thermostat: TH2",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 5.6 m, Ground floor",
          "link": {
            "circuit": "c0tcom78"
          }
        },
        {
          "id": "il3bmc1n",
          "defId": "load",
          "x": 25,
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
          "description": "Thermostat: TH2",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 13.9 m, First floor",
          "link": {
            "circuit": "cvywx5i1"
          }
        },
        {
          "id": "ivr11a52",
          "defId": "load",
          "x": 215,
          "y": 1870,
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
            "circuit": "plumb:d4klsqvx"
          }
        },
        {
          "id": "i4tqlw9f",
          "defId": "load",
          "x": 25,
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
          "description": "Thermostat: TH3",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 5.6 m, Ground floor",
          "link": {
            "circuit": "cta7jep6"
          }
        },
        {
          "id": "ihbe1x0j",
          "defId": "load",
          "x": 215,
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
          "description": "Thermostat: TH3",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 13.9 m, First floor",
          "link": {
            "circuit": "cdeb4z0v"
          }
        },
        {
          "id": "ifldhgu3",
          "defId": "load",
          "x": 25,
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
          "description": "Thermostat: TH4",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 5.6 m, Ground floor",
          "link": {
            "circuit": "ccqv4pow"
          }
        },
        {
          "id": "io9qu5d5",
          "defId": "load",
          "x": 215,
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
          "description": "Thermostat: TH4",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 13.9 m, First floor",
          "link": {
            "circuit": "cpki5bda"
          }
        },
        {
          "id": "i3c8r3rw",
          "defId": "load",
          "x": 25,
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
          "description": "Thermostat: TH5",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 5.6 m, Ground floor",
          "link": {
            "circuit": "cpmh05fg"
          }
        },
        {
          "id": "inmrf9us",
          "defId": "load",
          "x": 215,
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
          "description": "Thermostat: TH5",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 13.9 m, First floor",
          "link": {
            "circuit": "cr4uw6ak"
          }
        },
        {
          "id": "ivhms85i",
          "defId": "load",
          "x": 25,
          "y": 2262,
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
          "note": "3x1.5 mm², 1 outlet, about 5.6 m, Ground floor",
          "link": {
            "circuit": "c5a0mu7w"
          }
        },
        {
          "id": "iga3lat9",
          "defId": "load",
          "x": 215,
          "y": 2262,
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
          "note": "3x1.5 mm², 1 outlet, about 13.9 m, First floor",
          "link": {
            "circuit": "cke1934y"
          }
        },
        {
          "id": "igch55hi",
          "defId": "load",
          "x": 25,
          "y": 2360,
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
          "note": "3x1.5 mm², 1 outlet, about 5.6 m, Ground floor",
          "link": {
            "circuit": "c0wfnfdh"
          }
        },
        {
          "id": "ikl5egzz",
          "defId": "load",
          "x": 215,
          "y": 2360,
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
          "note": "3x1.5 mm², 1 outlet, about 13.9 m, First floor",
          "link": {
            "circuit": "cibyafdn"
          }
        },
        {
          "id": "iqisrqtv",
          "defId": "load",
          "x": 25,
          "y": 2458,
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
          "note": "3x1.5 mm², 1 outlet, about 5.6 m, Ground floor",
          "link": {
            "circuit": "cr5o7ag8"
          }
        },
        {
          "id": "i73tizzi",
          "defId": "load",
          "x": 215,
          "y": 2458,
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
          "note": "3x1.5 mm², 1 outlet, about 13.9 m, First floor",
          "link": {
            "circuit": "ctdudcku"
          }
        },
        {
          "id": "ika78s28",
          "defId": "load",
          "x": 25,
          "y": 2556,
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
          "note": "3x1.5 mm², 1 outlet, about 5.6 m, Ground floor",
          "link": {
            "circuit": "c0owmrv4"
          }
        },
        {
          "id": "iyfwh0kx",
          "defId": "load",
          "x": 215,
          "y": 2556,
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
          "note": "3x1.5 mm², 1 outlet, about 13.9 m, First floor",
          "link": {
            "circuit": "cq1ncudv"
          }
        },
        {
          "id": "intflfi9",
          "defId": "load",
          "x": 25,
          "y": 2654,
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
          "note": "3x1.5 mm², 1 outlet, about 5.6 m, Ground floor",
          "link": {
            "circuit": "ctkqw3ul"
          }
        },
        {
          "id": "iic63olq",
          "defId": "load",
          "x": 215,
          "y": 2654,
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
          "note": "3x1.5 mm², 1 outlet, about 13.9 m, First floor",
          "link": {
            "circuit": "cgg52dww"
          }
        },
        {
          "id": "io9j5tbg",
          "defId": "load",
          "x": 25,
          "y": 2752,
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
          "note": "3x1.5 mm², 1 outlet, about 5.6 m, Ground floor",
          "link": {
            "circuit": "cmuj823y"
          }
        },
        {
          "id": "ig9ioeej",
          "defId": "load",
          "x": 215,
          "y": 2752,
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
          "note": "3x1.5 mm², 1 outlet, about 13.9 m, First floor",
          "link": {
            "circuit": "cd5oemnh"
          }
        }
      ],
      "wires": [
        {
          "id": "w174tedr",
          "from": {
            "item": "iu9h0il8",
            "terminal": "L1"
          },
          "to": {
            "item": "ifb6a8qi",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wyixeo0j",
          "from": {
            "item": "iu9h0il8",
            "terminal": "N"
          },
          "to": {
            "item": "ifb6a8qi",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wob2jd5d",
          "from": {
            "item": "iu9h0il8",
            "terminal": "PE"
          },
          "to": {
            "item": "ijhmi0kl",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w7zrycl5",
          "from": {
            "item": "ifb6a8qi",
            "terminal": "B0"
          },
          "to": {
            "item": "i51cl65a",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wifd01qd",
          "from": {
            "item": "ifb6a8qi",
            "terminal": "B1"
          },
          "to": {
            "item": "i51cl65a",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w3l1q1o9",
          "from": {
            "item": "i51cl65a",
            "terminal": "B1"
          },
          "to": {
            "item": "ipom3ib3",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w2utymn7",
          "from": {
            "item": "i51cl65a",
            "terminal": "B0"
          },
          "to": {
            "item": "io46svwd",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wzvqs5hf",
          "from": {
            "item": "i51cl65a",
            "terminal": "B0"
          },
          "to": {
            "item": "id37dv5t",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wdg1es8d",
          "from": {
            "item": "id37dv5t",
            "terminal": "B0"
          },
          "to": {
            "item": "i0gsnqxg",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wnfy79r2",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B2"
          },
          "to": {
            "item": "i0gsnqxg",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w5m0vkvo",
          "from": {
            "item": "ijhmi0kl",
            "terminal": "B2"
          },
          "to": {
            "item": "i0gsnqxg",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w5igcuu9",
          "from": {
            "item": "i51cl65a",
            "terminal": "B0"
          },
          "to": {
            "item": "iz0qn6ev",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w3l9cx74",
          "from": {
            "item": "iz0qn6ev",
            "terminal": "B0"
          },
          "to": {
            "item": "is2cj2ea",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wwinfd2w",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B3"
          },
          "to": {
            "item": "is2cj2ea",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w9kj3vn0",
          "from": {
            "item": "ijhmi0kl",
            "terminal": "B3"
          },
          "to": {
            "item": "is2cj2ea",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wae7dcfu",
          "from": {
            "item": "i51cl65a",
            "terminal": "B0"
          },
          "to": {
            "item": "is8p6kmm",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wgaxbcj5",
          "from": {
            "item": "is8p6kmm",
            "terminal": "B0"
          },
          "to": {
            "item": "i19x39yr",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wsf04h7t",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B4"
          },
          "to": {
            "item": "i19x39yr",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w2b7otgk",
          "from": {
            "item": "ijhmi0kl",
            "terminal": "B4"
          },
          "to": {
            "item": "i19x39yr",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w6nmcjdu",
          "from": {
            "item": "i51cl65a",
            "terminal": "B0"
          },
          "to": {
            "item": "ilv5n60t",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wj9qwnhm",
          "from": {
            "item": "ilv5n60t",
            "terminal": "B0"
          },
          "to": {
            "item": "iijb5a3y",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wh6zdr61",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B5"
          },
          "to": {
            "item": "iijb5a3y",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w7lpwmo2",
          "from": {
            "item": "ijhmi0kl",
            "terminal": "B5"
          },
          "to": {
            "item": "iijb5a3y",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wtdkah1n",
          "from": {
            "item": "io46svwd",
            "terminal": "B0"
          },
          "to": {
            "item": "iiasc5or",
            "terminal": "T0_1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wztwam79",
          "from": {
            "item": "iiasc5or",
            "terminal": "B0_1"
          },
          "to": {
            "item": "i0sy8e11",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wssdnz9k",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B1"
          },
          "to": {
            "item": "i0sy8e11",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w9bkxi9g",
          "from": {
            "item": "ijhmi0kl",
            "terminal": "B1"
          },
          "to": {
            "item": "i0sy8e11",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wwoujq2w",
          "from": {
            "item": "io46svwd",
            "terminal": "B0"
          },
          "to": {
            "item": "iwkckmro",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w978l3no",
          "from": {
            "item": "iwkckmro",
            "terminal": "N"
          },
          "to": {
            "item": "iiasc5or",
            "terminal": "T0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wu5w7s4q",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B6"
          },
          "to": {
            "item": "iiasc5or",
            "terminal": "B0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "widsv2mr",
          "from": {
            "item": "io46svwd",
            "terminal": "B0"
          },
          "to": {
            "item": "iupvz8k3",
            "terminal": "T0_1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w09766g8",
          "from": {
            "item": "iupvz8k3",
            "terminal": "B0_1"
          },
          "to": {
            "item": "ieg6bm3o",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w4leh8z3",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B7"
          },
          "to": {
            "item": "ieg6bm3o",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wpn2fls1",
          "from": {
            "item": "ijhmi0kl",
            "terminal": "B6"
          },
          "to": {
            "item": "ieg6bm3o",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wgzkbrg1",
          "from": {
            "item": "io46svwd",
            "terminal": "B0"
          },
          "to": {
            "item": "i4zy8ob8",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wrzzz84a",
          "from": {
            "item": "i4zy8ob8",
            "terminal": "N"
          },
          "to": {
            "item": "iupvz8k3",
            "terminal": "T0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wwmrwhst",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B8"
          },
          "to": {
            "item": "iupvz8k3",
            "terminal": "B0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w62k2u4f",
          "from": {
            "item": "io46svwd",
            "terminal": "B0"
          },
          "to": {
            "item": "inxeefrt",
            "terminal": "T0_1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wldrcsls",
          "from": {
            "item": "inxeefrt",
            "terminal": "B0_1"
          },
          "to": {
            "item": "i30xd50w",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wnf9zgjz",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B9"
          },
          "to": {
            "item": "i30xd50w",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wj3lods5",
          "from": {
            "item": "ijhmi0kl",
            "terminal": "B7"
          },
          "to": {
            "item": "i30xd50w",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wqp2987d",
          "from": {
            "item": "io46svwd",
            "terminal": "B0"
          },
          "to": {
            "item": "ik7uv94m",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wgvk1c17",
          "from": {
            "item": "ik7uv94m",
            "terminal": "N"
          },
          "to": {
            "item": "inxeefrt",
            "terminal": "T0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "warqxham",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B10"
          },
          "to": {
            "item": "inxeefrt",
            "terminal": "B0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wedclh5t",
          "from": {
            "item": "io46svwd",
            "terminal": "B0"
          },
          "to": {
            "item": "io99l5le",
            "terminal": "T0_1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w5b1n5b5",
          "from": {
            "item": "io99l5le",
            "terminal": "B0_1"
          },
          "to": {
            "item": "ijlz83zf",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wjxt25et",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B11"
          },
          "to": {
            "item": "ijlz83zf",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wbkab34f",
          "from": {
            "item": "ijhmi0kl",
            "terminal": "B8"
          },
          "to": {
            "item": "ijlz83zf",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wpcz7wwf",
          "from": {
            "item": "io46svwd",
            "terminal": "B0"
          },
          "to": {
            "item": "i2lwf0wg",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wtxmhoog",
          "from": {
            "item": "i2lwf0wg",
            "terminal": "N"
          },
          "to": {
            "item": "io99l5le",
            "terminal": "T0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wdfuglmn",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B12"
          },
          "to": {
            "item": "io99l5le",
            "terminal": "B0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w6o3428u",
          "from": {
            "item": "io46svwd",
            "terminal": "B0"
          },
          "to": {
            "item": "igl3wrzu",
            "terminal": "T0_1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wa3nf2m4",
          "from": {
            "item": "igl3wrzu",
            "terminal": "B0_1"
          },
          "to": {
            "item": "io09hch4",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w8ezyko2",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B13"
          },
          "to": {
            "item": "io09hch4",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wa0rgnie",
          "from": {
            "item": "ijhmi0kl",
            "terminal": "B9"
          },
          "to": {
            "item": "io09hch4",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wh70lf8z",
          "from": {
            "item": "io46svwd",
            "terminal": "B0"
          },
          "to": {
            "item": "ic823ead",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "ws3mrmhf",
          "from": {
            "item": "ic823ead",
            "terminal": "N"
          },
          "to": {
            "item": "igl3wrzu",
            "terminal": "T0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "woqdp06c",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B14"
          },
          "to": {
            "item": "igl3wrzu",
            "terminal": "B0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w9ezgl19",
          "from": {
            "item": "io46svwd",
            "terminal": "B0"
          },
          "to": {
            "item": "iiuu35ef",
            "terminal": "T0_1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w1s27vog",
          "from": {
            "item": "iiuu35ef",
            "terminal": "B0_1"
          },
          "to": {
            "item": "iem0q8mj",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wv87tvd4",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B15"
          },
          "to": {
            "item": "iem0q8mj",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wp0um68j",
          "from": {
            "item": "ijhmi0kl",
            "terminal": "B10"
          },
          "to": {
            "item": "iem0q8mj",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wkz95xc8",
          "from": {
            "item": "io46svwd",
            "terminal": "B0"
          },
          "to": {
            "item": "icn31nyh",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wkisvu8f",
          "from": {
            "item": "icn31nyh",
            "terminal": "N"
          },
          "to": {
            "item": "iiuu35ef",
            "terminal": "T0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wqzjtk8q",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B16"
          },
          "to": {
            "item": "iiuu35ef",
            "terminal": "B0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w2k72rsm",
          "from": {
            "item": "io46svwd",
            "terminal": "B0"
          },
          "to": {
            "item": "irqssk00",
            "terminal": "T0_1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wf2g3c4q",
          "from": {
            "item": "irqssk00",
            "terminal": "B0_1"
          },
          "to": {
            "item": "ijh628i0",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w4tiitf7",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B17"
          },
          "to": {
            "item": "ijh628i0",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w5gfsgar",
          "from": {
            "item": "ijhmi0kl",
            "terminal": "B11"
          },
          "to": {
            "item": "ijh628i0",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w4vmtehd",
          "from": {
            "item": "io46svwd",
            "terminal": "B0"
          },
          "to": {
            "item": "i4j7y2lj",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wpkfdrcw",
          "from": {
            "item": "i4j7y2lj",
            "terminal": "N"
          },
          "to": {
            "item": "irqssk00",
            "terminal": "T0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wp8wqcq8",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B18"
          },
          "to": {
            "item": "irqssk00",
            "terminal": "B0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wf8tn6bq",
          "from": {
            "item": "i51cl65a",
            "terminal": "B0"
          },
          "to": {
            "item": "igig3mjm",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wi6x1ydt",
          "from": {
            "item": "igig3mjm",
            "terminal": "B0"
          },
          "to": {
            "item": "igckd4bf",
            "terminal": "T0_1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wk9baczi",
          "from": {
            "item": "igckd4bf",
            "terminal": "B0_1"
          },
          "to": {
            "item": "ierpizru",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w9phalp7",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B19"
          },
          "to": {
            "item": "ierpizru",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wkxe7s7i",
          "from": {
            "item": "ijhmi0kl",
            "terminal": "B12"
          },
          "to": {
            "item": "ierpizru",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wejkqqdb",
          "from": {
            "item": "igig3mjm",
            "terminal": "B0"
          },
          "to": {
            "item": "iox4iavz",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w86q141f",
          "from": {
            "item": "iox4iavz",
            "terminal": "N"
          },
          "to": {
            "item": "igckd4bf",
            "terminal": "T0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wqztcuqk",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B20"
          },
          "to": {
            "item": "igckd4bf",
            "terminal": "B0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "whpz395l",
          "from": {
            "item": "igig3mjm",
            "terminal": "B0"
          },
          "to": {
            "item": "iwc5wil5",
            "terminal": "T0_1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wjulscqz",
          "from": {
            "item": "iwc5wil5",
            "terminal": "B0_1"
          },
          "to": {
            "item": "icfmwqg6",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wwguec7f",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B21"
          },
          "to": {
            "item": "icfmwqg6",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w6m2hrbc",
          "from": {
            "item": "ijhmi0kl",
            "terminal": "B13"
          },
          "to": {
            "item": "icfmwqg6",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wtxsfcef",
          "from": {
            "item": "igig3mjm",
            "terminal": "B0"
          },
          "to": {
            "item": "i1zhltvf",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w71y2qf3",
          "from": {
            "item": "i1zhltvf",
            "terminal": "N"
          },
          "to": {
            "item": "iwc5wil5",
            "terminal": "T0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w0lkroyq",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B22"
          },
          "to": {
            "item": "iwc5wil5",
            "terminal": "B0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wn6vzlhb",
          "from": {
            "item": "igig3mjm",
            "terminal": "B0"
          },
          "to": {
            "item": "ikts5mrq",
            "terminal": "T0_1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wxdxqz8l",
          "from": {
            "item": "ikts5mrq",
            "terminal": "B0_1"
          },
          "to": {
            "item": "izmvmrft",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wr0gfz29",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B23"
          },
          "to": {
            "item": "izmvmrft",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "woz9h059",
          "from": {
            "item": "ijhmi0kl",
            "terminal": "B14"
          },
          "to": {
            "item": "izmvmrft",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wxpc3yrx",
          "from": {
            "item": "igig3mjm",
            "terminal": "B0"
          },
          "to": {
            "item": "irq3eyx8",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wqtnl0vq",
          "from": {
            "item": "irq3eyx8",
            "terminal": "N"
          },
          "to": {
            "item": "ikts5mrq",
            "terminal": "T0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wvkyf3v4",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B24"
          },
          "to": {
            "item": "ikts5mrq",
            "terminal": "B0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w3m5lk1j",
          "from": {
            "item": "igig3mjm",
            "terminal": "B0"
          },
          "to": {
            "item": "ii0ld53g",
            "terminal": "T0_1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w67crjid",
          "from": {
            "item": "ii0ld53g",
            "terminal": "B0_1"
          },
          "to": {
            "item": "irxkth7x",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wnv8s9xb",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B25"
          },
          "to": {
            "item": "irxkth7x",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wivlklff",
          "from": {
            "item": "ijhmi0kl",
            "terminal": "B15"
          },
          "to": {
            "item": "irxkth7x",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wabhwc7u",
          "from": {
            "item": "igig3mjm",
            "terminal": "B0"
          },
          "to": {
            "item": "i6bn87py",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w4ng1qeo",
          "from": {
            "item": "i6bn87py",
            "terminal": "N"
          },
          "to": {
            "item": "ii0ld53g",
            "terminal": "T0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w1c8pk08",
          "from": {
            "item": "ipom3ib3",
            "terminal": "B26"
          },
          "to": {
            "item": "ii0ld53g",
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
      "id": "p4g9o3lv",
      "name": "Kitchen sub-board",
      "floor": "Ground floor",
      "room": "Kitchen",
      "code": "DB2",
      "rails": [
        {
          "id": "b1",
          "modules": 14
        },
        {
          "id": "b2",
          "modules": 14
        },
        {
          "id": "b3",
          "modules": 14
        }
      ],
      "items": [
        {
          "id": "ivgnlyvk",
          "defId": "load",
          "x": 52,
          "y": 556,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 900,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Kitchen sockets",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 3 outlets, about 11.3 m, Ground floor",
          "link": {
            "circuit": "c9w06oe3"
          }
        },
        {
          "id": "ib6lzx1a",
          "defId": "load",
          "x": 170,
          "y": 556,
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
          "note": "3x1.5 mm², 1 outlet, about 2.7 m, Ground floor",
          "link": {
            "circuit": "cpj85okn"
          }
        },
        {
          "id": "in7t4qab",
          "defId": "bus",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "role": "N",
            "In": 100,
            "count": 12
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
          "id": "ideukl0j",
          "defId": "bus",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "role": "PE",
            "In": 100,
            "count": 12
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
          "id": "in5vw2wh",
          "defId": "supply",
          "x": 60,
          "y": -300,
          "poleConfig": "1P",
          "params": {
            "phases": 1,
            "In": 32,
            "Un": 230,
            "feeder": "5x10 mm²"
          },
          "on": true,
          "description": "Feeder from DB1",
          "manufacturer": "",
          "model": ""
        },
        {
          "id": "i0j750n1",
          "defId": "isolator",
          "x": 0,
          "y": 0,
          "poleConfig": "2P",
          "params": {
            "In": 63,
            "Un": 400
          },
          "on": true,
          "description": "Main switch",
          "manufacturer": "",
          "model": "",
          "railId": "b1",
          "slot": 0
        },
        {
          "id": "ius08iy8",
          "defId": "rcd",
          "x": 0,
          "y": 0,
          "poleConfig": "2P",
          "params": {
            "In": 40,
            "IdN": 30,
            "type": "A",
            "Un": 230
          },
          "on": true,
          "description": "RCD 30 mA",
          "manufacturer": "",
          "model": "",
          "railId": "b2",
          "slot": 0
        },
        {
          "id": "ilwbtik7",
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
          "description": "Kitchen sockets",
          "manufacturer": "",
          "model": "",
          "railId": "b3",
          "slot": 0
        },
        {
          "id": "i70ha157",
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
          "railId": "b3",
          "slot": 1
        }
      ],
      "wires": [
        {
          "id": "wb1guvtr",
          "from": {
            "item": "in5vw2wh",
            "terminal": "L1"
          },
          "to": {
            "item": "i0j750n1",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wd7g0wju",
          "from": {
            "item": "in5vw2wh",
            "terminal": "N"
          },
          "to": {
            "item": "i0j750n1",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wj71vf8o",
          "from": {
            "item": "in5vw2wh",
            "terminal": "PE"
          },
          "to": {
            "item": "ideukl0j",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wxgod5nb",
          "from": {
            "item": "i0j750n1",
            "terminal": "B0"
          },
          "to": {
            "item": "ius08iy8",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wwkafvd5",
          "from": {
            "item": "i0j750n1",
            "terminal": "B1"
          },
          "to": {
            "item": "ius08iy8",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "whctsu8a",
          "from": {
            "item": "ius08iy8",
            "terminal": "B1"
          },
          "to": {
            "item": "in7t4qab",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wldnmqg7",
          "from": {
            "item": "ius08iy8",
            "terminal": "B0"
          },
          "to": {
            "item": "ilwbtik7",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wxg2opb9",
          "from": {
            "item": "ilwbtik7",
            "terminal": "B0"
          },
          "to": {
            "item": "ivgnlyvk",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w8z5clwy",
          "from": {
            "item": "in7t4qab",
            "terminal": "B1"
          },
          "to": {
            "item": "ivgnlyvk",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wkkgl4uo",
          "from": {
            "item": "ideukl0j",
            "terminal": "B1"
          },
          "to": {
            "item": "ivgnlyvk",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wohjyuyx",
          "from": {
            "item": "ius08iy8",
            "terminal": "B0"
          },
          "to": {
            "item": "i70ha157",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w52cc2uw",
          "from": {
            "item": "i70ha157",
            "terminal": "B0"
          },
          "to": {
            "item": "ib6lzx1a",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wc843nfy",
          "from": {
            "item": "in7t4qab",
            "terminal": "B2"
          },
          "to": {
            "item": "ib6lzx1a",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wtjqrfit",
          "from": {
            "item": "ideukl0j",
            "terminal": "B2"
          },
          "to": {
            "item": "ib6lzx1a",
            "terminal": "PE"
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
      "id": "pucbimhi",
      "name": "Media cabinet",
      "floor": "Ground floor",
      "room": "Home office",
      "code": "MC",
      "rails": [
        {
          "id": "m1",
          "modules": 14
        }
      ],
      "items": [
        {
          "id": "ihkknnxp",
          "defId": "floor_port",
          "x": 19,
          "y": 344,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network: RJ1",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, Ground floor",
          "link": {
            "circuit": "crip5of6",
            "point": "pqtyejjv",
            "port": 0
          }
        },
        {
          "id": "iocirc3d",
          "defId": "floor_port",
          "x": 81,
          "y": 344,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network: AP1",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, Ground floor",
          "link": {
            "circuit": "crip5of6",
            "point": "pha9geqi",
            "port": 0
          }
        },
        {
          "id": "iiqfqxal",
          "defId": "floor_port",
          "x": 143,
          "y": 344,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network: RJ2.1",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, port 1 of 2, Ground floor",
          "link": {
            "circuit": "crip5of6",
            "point": "pkenxwv0",
            "port": 0
          }
        },
        {
          "id": "i877384z",
          "defId": "floor_port",
          "x": 205,
          "y": 344,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network: RJ2.2",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, port 2 of 2, Ground floor",
          "link": {
            "circuit": "crip5of6",
            "point": "pkenxwv0",
            "port": 1
          }
        },
        {
          "id": "ioimukr0",
          "defId": "floor_port",
          "x": 267,
          "y": 344,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network: RJ3.1",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, port 1 of 4, Ground floor",
          "link": {
            "circuit": "crip5of6",
            "point": "ph0j2mnl",
            "port": 0
          }
        },
        {
          "id": "iumvb531",
          "defId": "floor_port",
          "x": 19,
          "y": 380,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network: RJ3.2",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, port 2 of 4, Ground floor",
          "link": {
            "circuit": "crip5of6",
            "point": "ph0j2mnl",
            "port": 1
          }
        },
        {
          "id": "ii8bag02",
          "defId": "floor_port",
          "x": 81,
          "y": 380,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network: RJ3.3",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, port 3 of 4, Ground floor",
          "link": {
            "circuit": "crip5of6",
            "point": "ph0j2mnl",
            "port": 2
          }
        },
        {
          "id": "iofa3v59",
          "defId": "floor_port",
          "x": 143,
          "y": 380,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network: RJ3.4",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, port 4 of 4, Ground floor",
          "link": {
            "circuit": "crip5of6",
            "point": "ph0j2mnl",
            "port": 3
          }
        },
        {
          "id": "i0vuiiqd",
          "defId": "floor_port",
          "x": 205,
          "y": 380,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network: RJ4.1",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, port 1 of 2, Ground floor",
          "link": {
            "circuit": "crip5of6",
            "point": "pivkumuv",
            "port": 0
          }
        },
        {
          "id": "ij431r4b",
          "defId": "floor_port",
          "x": 267,
          "y": 380,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network: RJ4.2",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, port 2 of 2, Ground floor",
          "link": {
            "circuit": "crip5of6",
            "point": "pivkumuv",
            "port": 1
          }
        },
        {
          "id": "ifefglqf",
          "defId": "floor_port",
          "x": 19,
          "y": 416,
          "poleConfig": "1P",
          "params": {
            "medium": "coax"
          },
          "on": true,
          "description": "TV: TV1",
          "manufacturer": "",
          "model": "",
          "note": "RG6, Ground floor",
          "link": {
            "circuit": "cssoxn5y",
            "point": "p0z9y78d",
            "port": 0
          }
        },
        {
          "id": "ichsmd3m",
          "defId": "floor_port",
          "x": 81,
          "y": 416,
          "poleConfig": "1P",
          "params": {
            "medium": "coax"
          },
          "on": true,
          "description": "TV: TV2.1",
          "manufacturer": "",
          "model": "",
          "note": "RG6, port 1 of 2, Ground floor",
          "link": {
            "circuit": "cssoxn5y",
            "point": "pwqfh0nh",
            "port": 0
          }
        },
        {
          "id": "i8o4nt9f",
          "defId": "floor_port",
          "x": 143,
          "y": 416,
          "poleConfig": "1P",
          "params": {
            "medium": "coax"
          },
          "on": true,
          "description": "TV: TV2.2",
          "manufacturer": "",
          "model": "",
          "note": "RG6, port 2 of 2, Ground floor",
          "link": {
            "circuit": "cssoxn5y",
            "point": "pwqfh0nh",
            "port": 1
          }
        },
        {
          "id": "ii6axl48",
          "defId": "floor_port",
          "x": 205,
          "y": 416,
          "poleConfig": "1P",
          "params": {
            "medium": "fiber"
          },
          "on": true,
          "description": "Fibre: FO1.1",
          "manufacturer": "",
          "model": "",
          "note": "OS2 single-mode, port 1 of 2, Ground floor",
          "link": {
            "circuit": "c2ks1lgr",
            "point": "p88fbftc",
            "port": 0
          }
        },
        {
          "id": "isfz3ofo",
          "defId": "floor_port",
          "x": 267,
          "y": 416,
          "poleConfig": "1P",
          "params": {
            "medium": "fiber"
          },
          "on": true,
          "description": "Fibre: FO1.2",
          "manufacturer": "",
          "model": "",
          "note": "OS2 single-mode, port 2 of 2, Ground floor",
          "link": {
            "circuit": "c2ks1lgr",
            "point": "p88fbftc",
            "port": 1
          }
        },
        {
          "id": "igfophii",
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
          "id": "w9egkv1t",
          "from": {
            "item": "ii6axl48",
            "terminal": "port"
          },
          "to": {
            "item": "igfophii",
            "terminal": "P0_0"
          },
          "color": "green",
          "nodes": null,
          "section": 0.5,
          "label": "FO1.1"
        },
        {
          "id": "wdiig1de",
          "from": {
            "item": "isfz3ofo",
            "terminal": "port"
          },
          "to": {
            "item": "igfophii",
            "terminal": "P0_1"
          },
          "color": "green",
          "nodes": null,
          "section": 0.5,
          "label": "FO1.2"
        },
        {
          "id": "wvktu2yv",
          "from": {
            "item": "iocirc3d",
            "terminal": "port"
          },
          "to": {
            "item": "igfophii",
            "terminal": "P0_2"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "AP1"
        },
        {
          "id": "wi0a67nq",
          "from": {
            "item": "ihkknnxp",
            "terminal": "port"
          },
          "to": {
            "item": "igfophii",
            "terminal": "P0_3"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ1"
        },
        {
          "id": "w0ta1puv",
          "from": {
            "item": "iiqfqxal",
            "terminal": "port"
          },
          "to": {
            "item": "igfophii",
            "terminal": "P0_4"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ2.1"
        },
        {
          "id": "w3s9w9tj",
          "from": {
            "item": "i877384z",
            "terminal": "port"
          },
          "to": {
            "item": "igfophii",
            "terminal": "P0_5"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ2.2"
        },
        {
          "id": "wvrmwxs2",
          "from": {
            "item": "ioimukr0",
            "terminal": "port"
          },
          "to": {
            "item": "igfophii",
            "terminal": "P0_6"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ3.1"
        },
        {
          "id": "wjtowkl9",
          "from": {
            "item": "iumvb531",
            "terminal": "port"
          },
          "to": {
            "item": "igfophii",
            "terminal": "P0_7"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ3.2"
        },
        {
          "id": "w9brrh4f",
          "from": {
            "item": "ii8bag02",
            "terminal": "port"
          },
          "to": {
            "item": "igfophii",
            "terminal": "P0_8"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ3.3"
        },
        {
          "id": "wcat7554",
          "from": {
            "item": "iofa3v59",
            "terminal": "port"
          },
          "to": {
            "item": "igfophii",
            "terminal": "P0_9"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ3.4"
        },
        {
          "id": "ws32cfqx",
          "from": {
            "item": "i0vuiiqd",
            "terminal": "port"
          },
          "to": {
            "item": "igfophii",
            "terminal": "P0_10"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ4.1"
        },
        {
          "id": "wlmbv331",
          "from": {
            "item": "ij431r4b",
            "terminal": "port"
          },
          "to": {
            "item": "igfophii",
            "terminal": "P0_11"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ4.2"
        },
        {
          "id": "wu17lftm",
          "from": {
            "item": "ifefglqf",
            "terminal": "port"
          },
          "to": {
            "item": "igfophii",
            "terminal": "P1_0"
          },
          "color": "violet",
          "nodes": null,
          "section": 0.5,
          "label": "TV1"
        },
        {
          "id": "wbc6y329",
          "from": {
            "item": "ichsmd3m",
            "terminal": "port"
          },
          "to": {
            "item": "igfophii",
            "terminal": "P1_1"
          },
          "color": "violet",
          "nodes": null,
          "section": 0.5,
          "label": "TV2.1"
        },
        {
          "id": "wakcrxrw",
          "from": {
            "item": "i8o4nt9f",
            "terminal": "port"
          },
          "to": {
            "item": "igfophii",
            "terminal": "P1_2"
          },
          "color": "violet",
          "nodes": null,
          "section": 0.5,
          "label": "TV2.2"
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
      "id": "fk9xe9hp",
      "name": "Ground floor",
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
      "w": 1400,
      "h": 900,
      "pxPerM": 100,
      "points": [
        {
          "id": "pu26f0nu",
          "kind": "light",
          "x": 300,
          "y": 200,
          "label": "L1",
          "count": 3,
          "watts": 60,
          "layer": "ceiling"
        },
        {
          "id": "p6hgw2yl",
          "kind": "light",
          "x": 730,
          "y": 200,
          "label": "L2",
          "count": 4,
          "watts": 60,
          "layer": "ceiling"
        },
        {
          "id": "pyj9pngt",
          "kind": "light",
          "x": 1105,
          "y": 200,
          "label": "L3",
          "count": 2,
          "watts": 60,
          "layer": "ceiling"
        },
        {
          "id": "pczureep",
          "kind": "light",
          "x": 1105,
          "y": 640,
          "label": "L4",
          "count": 2,
          "watts": 60,
          "layer": "ceiling"
        },
        {
          "id": "pmb8u4s6",
          "kind": "light",
          "x": 850,
          "y": 640,
          "label": "L5",
          "watts": 60,
          "layer": "ceiling"
        },
        {
          "id": "piqe7x52",
          "kind": "light",
          "x": 620,
          "y": 640,
          "label": "L6",
          "watts": 60,
          "layer": "ceiling"
        },
        {
          "id": "p1zu7trr",
          "kind": "socket",
          "x": 65,
          "y": 334,
          "label": "S1",
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "p7mf479w",
          "kind": "socket",
          "x": 344,
          "y": 65,
          "label": "S2",
          "count": 2,
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "p1tx2xl1",
          "kind": "socket",
          "x": 426,
          "y": 430,
          "label": "S3",
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "ppdu7fw6",
          "kind": "socket",
          "x": 570,
          "y": 150,
          "label": "S4",
          "count": 2,
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "pifehhor",
          "kind": "socket",
          "x": 834,
          "y": 65,
          "label": "S5",
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "pazvacnz",
          "kind": "socket",
          "x": 891,
          "y": 150,
          "label": "S6",
          "count": 3,
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "pztl2fek",
          "kind": "socket",
          "x": 864,
          "y": 421,
          "label": "OVEN",
          "watts": 1000,
          "layer": "walls",
          "note": "Oven, 3 kW"
        },
        {
          "id": "p57s7dxn",
          "kind": "socket",
          "x": 950,
          "y": 65,
          "label": "S7",
          "count": 2,
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "pskj5x43",
          "kind": "socket",
          "x": 1335,
          "y": 344,
          "label": "S8",
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "ps11f2bd",
          "kind": "socket",
          "x": 1335,
          "y": 520,
          "label": "S9",
          "count": 2,
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "p6eqg7f9",
          "kind": "socket",
          "x": 1009,
          "y": 520,
          "label": "S10",
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "pvdkk8nz",
          "kind": "socket",
          "x": 65,
          "y": 500,
          "label": "S11",
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "pknnmpjq",
          "kind": "socket",
          "x": 334,
          "y": 835,
          "label": "S12",
          "count": 4,
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "p8886six",
          "kind": "socket",
          "x": 709,
          "y": 520,
          "label": "S13",
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "pqtyejjv",
          "kind": "network",
          "x": 110,
          "y": 421,
          "label": "RJ1",
          "layer": "walls"
        },
        {
          "id": "pha9geqi",
          "kind": "wifi",
          "x": 260,
          "y": 520,
          "label": "AP1",
          "layer": "ceiling"
        },
        {
          "id": "pkenxwv0",
          "kind": "network",
          "x": 411,
          "y": 500,
          "label": "RJ2",
          "count": 2,
          "layer": "walls"
        },
        {
          "id": "ph0j2mnl",
          "kind": "network",
          "x": 106,
          "y": 835,
          "label": "RJ3",
          "count": 4,
          "layer": "walls"
        },
        {
          "id": "pivkumuv",
          "kind": "network",
          "x": 1335,
          "y": 800,
          "label": "RJ4",
          "count": 2,
          "layer": "walls"
        },
        {
          "id": "p0z9y78d",
          "kind": "tv",
          "x": 250,
          "y": 421,
          "label": "TV1",
          "layer": "walls"
        },
        {
          "id": "pwqfh0nh",
          "kind": "tv",
          "x": 1300,
          "y": 65,
          "label": "TV2",
          "count": 2,
          "layer": "walls"
        },
        {
          "id": "p88fbftc",
          "kind": "fiber",
          "x": 700,
          "y": 835,
          "label": "FO1",
          "count": 2,
          "layer": "walls"
        },
        {
          "id": "p416shho",
          "kind": "speaker",
          "x": 65,
          "y": 130,
          "label": "SP1",
          "count": 2,
          "layer": "walls"
        },
        {
          "id": "ph67r6ao",
          "kind": "speaker",
          "x": 552,
          "y": 110,
          "label": "SP2",
          "count": 2,
          "layer": "walls"
        },
        {
          "id": "po3jcob3",
          "kind": "light",
          "x": 237,
          "y": 638,
          "label": "L7",
          "watts": 60,
          "layer": "ceiling"
        },
        {
          "id": "phhzni46",
          "kind": "switch",
          "x": 552,
          "y": 245,
          "label": "SW1",
          "watts": 0,
          "layer": "walls",
          "note": "Momentary switch, controls the lighting of the Living room through an impulse relay"
        },
        {
          "id": "p5jwjl7k",
          "kind": "switch",
          "x": 891,
          "y": 245,
          "label": "SW2",
          "watts": 0,
          "layer": "walls",
          "note": "Momentary switch, controls the lighting of the Kitchen through an impulse relay"
        },
        {
          "id": "pfn88jsi",
          "kind": "switch",
          "x": 909,
          "y": 215,
          "label": "SW3",
          "watts": 0,
          "layer": "walls",
          "note": "Momentary switch, controls the lighting of the Bedroom 1 through an impulse relay"
        },
        {
          "id": "phiyxh0v",
          "kind": "switch",
          "x": 285,
          "y": 439,
          "label": "SW4",
          "watts": 0,
          "layer": "walls",
          "note": "Momentary switch, controls the lighting of the Home office through an impulse relay"
        },
        {
          "id": "p1bzl9ab",
          "kind": "switch",
          "x": 765,
          "y": 439,
          "label": "SW5",
          "watts": 0,
          "layer": "walls",
          "note": "Momentary switch, controls the lighting of the Bathroom through an impulse relay"
        },
        {
          "id": "ptdt7c1q",
          "kind": "switch",
          "x": 1045,
          "y": 439,
          "label": "SW6",
          "watts": 0,
          "layer": "walls",
          "note": "Momentary switch, controls the lighting of the Bedroom 2 through an impulse relay"
        },
        {
          "id": "pm1rmbhy",
          "kind": "switch",
          "x": 545,
          "y": 439,
          "label": "SW7",
          "watts": 0,
          "layer": "walls",
          "note": "Momentary switch, controls the lighting of the Hall through an impulse relay"
        },
        {
          "id": "p43npgri",
          "kind": "speaker",
          "x": 620,
          "y": 430,
          "label": "SP3",
          "layer": "walls",
          "heightMm": 300,
          "note": "Speaker cable to SP1"
        },
        {
          "id": "p0qn48du",
          "kind": "speaker",
          "x": 652,
          "y": 430,
          "label": "SP4",
          "layer": "walls",
          "heightMm": 300,
          "note": "Speaker cable to SP2"
        },
        {
          "id": "pcyblh07",
          "kind": "combo",
          "x": 691,
          "y": 808,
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
          "zone": "zdtzghrz"
        },
        {
          "id": "pp1ws6nh",
          "kind": "combo",
          "x": 691,
          "y": 808,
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
          "zone": "z5wittof"
        },
        {
          "id": "pqt7963y",
          "kind": "combo",
          "x": 691,
          "y": 808,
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
          "zone": "z6ocpgo0"
        },
        {
          "id": "p358l094",
          "kind": "combo",
          "x": 691,
          "y": 808,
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
          "zone": "z3a04ksq"
        },
        {
          "id": "putm0d1s",
          "kind": "combo",
          "x": 691,
          "y": 808,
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
          "zone": "z9aaok2u"
        },
        {
          "id": "pm14jfd5",
          "kind": "combo",
          "x": 691,
          "y": 808,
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
          "zone": "zhc49rrs"
        },
        {
          "id": "pswm6c9o",
          "kind": "combo",
          "x": 691,
          "y": 808,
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
          "zone": "ziishrby"
        },
        {
          "id": "pqioelqn",
          "kind": "combo",
          "x": 691,
          "y": 808,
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
          "zone": "za8d3hpu"
        },
        {
          "id": "pe4fz41c",
          "kind": "combo",
          "x": 691,
          "y": 808,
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
          "zone": "zwbjxepk"
        },
        {
          "id": "p6zcfffv",
          "kind": "combo",
          "x": 691,
          "y": 808,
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
          "zone": "zoukc6d1"
        },
        {
          "id": "p6p3jqh4",
          "kind": "combo",
          "x": 691,
          "y": 808,
          "label": "TH11",
          "layer": "walls",
          "watts": 5,
          "combo": {
            "power": 1,
            "network": 0
          },
          "heightMm": 1500,
          "zone": "zhf6cllq"
        }
      ],
      "panels": [
        {
          "id": "mvwzfo6o",
          "panelId": "pmhjjvxp",
          "x": 439,
          "y": 640,
          "rot": 270
        },
        {
          "id": "mu0yar7b",
          "panelId": "p4g9o3lv",
          "x": 640,
          "y": 411,
          "rot": 180
        },
        {
          "id": "mu3yu8qh",
          "panelId": "pucbimhi",
          "x": 90,
          "y": 825,
          "rot": 180
        }
      ],
      "circuits": [
        {
          "id": "cc6e6wtv",
          "name": "Living room sockets",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p7mf479w"
            },
            {
              "x": 345,
              "y": 55
            },
            {
              "x": 55,
              "y": 55
            },
            {
              "x": 55,
              "y": 335
            },
            {
              "point": "p1zu7trr"
            },
            {
              "x": 55,
              "y": 335
            },
            {
              "x": 55,
              "y": 430
            },
            {
              "point": "p1tx2xl1"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 420,
              "y": 430
            },
            {
              "x": 420,
              "y": 650
            }
          ],
          "panel": "mvwzfo6o",
          "entry": "top",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w1",
                "p": [
                  [
                    290,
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
                "wall": "w4",
                "p": [
                  [
                    790,
                    300
                  ],
                  [
                    510,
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
                    510,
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
                "wall": "w5",
                "p": [
                  [
                    0,
                    300
                  ],
                  [
                    0,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w4",
                "p": [
                  [
                    420,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    0,
                    0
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
                    430
                  ],
                  [
                    400,
                    430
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
                    340,
                    200
                  ],
                  [
                    360,
                    200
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
                    360,
                    200
                  ],
                  [
                    360,
                    2300
                  ],
                  [
                    370,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    0,
                    2300
                  ],
                  [
                    220,
                    2300
                  ],
                  [
                    220,
                    2000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c9w06oe3",
          "name": "Kitchen sockets",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pifehhor"
            },
            {
              "x": 835,
              "y": 55
            },
            {
              "x": 900,
              "y": 55
            },
            {
              "x": 900,
              "y": 155
            },
            {
              "point": "pazvacnz"
            },
            {
              "x": 900,
              "y": 155
            },
            {
              "x": 900,
              "y": 55
            },
            {
              "x": 561,
              "y": 55
            },
            {
              "x": 561,
              "y": 155
            },
            {
              "point": "ppdu7fw6"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 561,
              "y": 155
            },
            {
              "x": 561,
              "y": 245
            },
            {
              "x": 560,
              "y": 250
            },
            {
              "x": 570,
              "y": 250
            },
            {
              "x": 570,
              "y": 430
            },
            {
              "x": 625,
              "y": 430
            }
          ],
          "panel": "mu0yar7b",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w1",
                "p": [
                  [
                    780,
                    300
                  ],
                  [
                    850,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w7",
                "p": [
                  [
                    0,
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
                "wall": "w7",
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
                "wall": "w1",
                "p": [
                  [
                    850,
                    300
                  ],
                  [
                    510,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6",
                "p": [
                  [
                    0,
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
                "wall": "w6",
                "p": [
                  [
                    100,
                    300
                  ],
                  [
                    100,
                    0
                  ],
                  [
                    190,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    560,
                    250
                  ],
                  [
                    570,
                    250
                  ],
                  [
                    570,
                    430
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    510,
                    0
                  ],
                  [
                    510,
                    800
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6",
                "p": [
                  [
                    375,
                    800
                  ],
                  [
                    375,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    510,
                    1000
                  ],
                  [
                    570,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cpj85okn",
          "name": "Oven",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pztl2fek"
            }
          ],
          "layer": "floor",
          "run": [
            {
              "x": 865,
              "y": 430
            },
            {
              "x": 625,
              "y": 430
            }
          ],
          "panel": "mu0yar7b",
          "entry": "bottom",
          "entryAuto": true,
          "watts": 3000,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    810,
                    300
                  ],
                  [
                    810,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    870,
                    430
                  ],
                  [
                    760,
                    430
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    700,
                    0
                  ],
                  [
                    700,
                    1000
                  ],
                  [
                    570,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cq6ktibr",
          "name": "Bedroom sockets",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pskj5x43"
            },
            {
              "x": 1345,
              "y": 345
            },
            {
              "x": 1345,
              "y": 525
            },
            {
              "point": "ps11f2bd"
            },
            {
              "x": 1345,
              "y": 525
            },
            {
              "x": 1350,
              "y": 530
            },
            {
              "x": 1000,
              "y": 530
            },
            {
              "x": 1000,
              "y": 520
            },
            {
              "point": "p6eqg7f9"
            },
            {
              "x": 1000,
              "y": 520
            },
            {
              "x": 1000,
              "y": 430
            },
            {
              "x": 1000,
              "y": 430
            },
            {
              "x": 1000,
              "y": 60
            },
            {
              "x": 995,
              "y": 55
            },
            {
              "x": 955,
              "y": 55
            },
            {
              "point": "p57s7dxn"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 1000,
              "y": 520
            },
            {
              "x": 1000,
              "y": 430
            },
            {
              "x": 1000,
              "y": 430
            },
            {
              "x": 420,
              "y": 430
            },
            {
              "x": 420,
              "y": 630
            }
          ],
          "panel": "mvwzfo6o",
          "entry": "bottom",
          "entryAuto": true,
          "feed": "p6eqg7f9",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w2",
                "p": [
                  [
                    290,
                    300
                  ],
                  [
                    470,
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
                    470,
                    300
                  ],
                  [
                    470,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    1350,
                    530
                  ],
                  [
                    1000,
                    530
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w10",
                "p": [
                  [
                    100,
                    0
                  ],
                  [
                    100,
                    300
                  ],
                  [
                    90,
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
                    90,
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
                "wall": "w5",
                "p": [
                  [
                    950,
                    300
                  ],
                  [
                    950,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w10",
                "p": [
                  [
                    0,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    1000,
                    430
                  ],
                  [
                    1000,
                    60
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1",
                "p": [
                  [
                    940,
                    0
                  ],
                  [
                    900,
                    0
                  ],
                  [
                    900,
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
                    90,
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
                "wall": "w5",
                "p": [
                  [
                    950,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w10",
                "p": [
                  [
                    0,
                    300
                  ],
                  [
                    0,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    950,
                    2300
                  ],
                  [
                    370,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    0,
                    2300
                  ],
                  [
                    200,
                    2300
                  ],
                  [
                    200,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c8hpyz5b",
          "name": "Office sockets",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pvdkk8nz"
            },
            {
              "x": 55,
              "y": 495
            },
            {
              "x": 55,
              "y": 845
            },
            {
              "x": 335,
              "y": 845
            },
            {
              "point": "pknnmpjq"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 335,
              "y": 845
            },
            {
              "x": 420,
              "y": 845
            },
            {
              "x": 420,
              "y": 630
            }
          ],
          "panel": "mvwzfo6o",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w4",
                "p": [
                  [
                    350,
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
                    1290,
                    300
                  ],
                  [
                    1010,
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
                    1010,
                    300
                  ],
                  [
                    930,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    415,
                    300
                  ],
                  [
                    415,
                    900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    930,
                    900
                  ],
                  [
                    930,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    415,
                    1000
                  ],
                  [
                    200,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c463nhcx",
          "name": "Bathroom socket",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p8886six"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 420,
              "y": 520
            },
            {
              "x": 420,
              "y": 630
            }
          ],
          "panel": "mvwzfo6o",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    90,
                    300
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
                    700,
                    520
                  ],
                  [
                    420,
                    520
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    90,
                    0
                  ],
                  [
                    200,
                    0
                  ],
                  [
                    200,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "crip5of6",
          "name": "Network",
          "medium": "network",
          "topology": "star",
          "cable": "Cat6",
          "color": "#2563eb",
          "nodes": [
            {
              "point": "pqtyejjv"
            },
            {
              "point": "pha9geqi"
            },
            {
              "point": "pkenxwv0"
            },
            {
              "point": "ph0j2mnl"
            },
            {
              "point": "pivkumuv"
            }
          ],
          "layer": "walls",
          "bends": {
            "pqtyejjv": [
              {
                "x": 115,
                "y": 430
              },
              {
                "x": 55,
                "y": 430
              },
              {
                "x": 55,
                "y": 845
              },
              {
                "x": 75,
                "y": 845
              }
            ],
            "pha9geqi": [
              {
                "x": 260,
                "y": 520
              },
              {
                "x": 60,
                "y": 520
              },
              {
                "x": 55,
                "y": 515
              },
              {
                "x": 55,
                "y": 845
              },
              {
                "x": 75,
                "y": 845
              }
            ],
            "pkenxwv0": [
              {
                "x": 420,
                "y": 500
              },
              {
                "x": 420,
                "y": 845
              },
              {
                "x": 75,
                "y": 845
              }
            ],
            "ph0j2mnl": [
              {
                "x": 105,
                "y": 845
              },
              {
                "x": 75,
                "y": 845
              }
            ],
            "pivkumuv": [
              {
                "x": 1345,
                "y": 805
              },
              {
                "x": 1345,
                "y": 845
              },
              {
                "x": 75,
                "y": 845
              }
            ]
          },
          "panel": "mu3yu8qh",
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
                "wall": "w4",
                "p": [
                  [
                    420,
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
                "wall": "w3",
                "p": [
                  [
                    1290,
                    500
                  ],
                  [
                    1270,
                    500
                  ],
                  [
                    1270,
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
                    260,
                    520
                  ],
                  [
                    60,
                    520
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w4",
                "p": [
                  [
                    330,
                    2500
                  ],
                  [
                    0,
                    2500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    1290,
                    2500
                  ],
                  [
                    1270,
                    2500
                  ],
                  [
                    1270,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    70,
                    300
                  ],
                  [
                    70,
                    700
                  ],
                  [
                    415,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    930,
                    700
                  ],
                  [
                    1270,
                    700
                  ],
                  [
                    1270,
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
                    1240,
                    300
                  ],
                  [
                    1240,
                    700
                  ],
                  [
                    1270,
                    700
                  ],
                  [
                    1270,
                    1000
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
                    750,
                    300
                  ],
                  [
                    790,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    0,
                    300
                  ],
                  [
                    0,
                    600
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2",
                "p": [
                  [
                    790,
                    600
                  ],
                  [
                    790,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    0,
                    700
                  ],
                  [
                    1270,
                    700
                  ],
                  [
                    1270,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cssoxn5y",
          "name": "TV",
          "medium": "coax",
          "topology": "star",
          "cable": "RG6",
          "color": "#9333ea",
          "nodes": [
            {
              "point": "p0z9y78d"
            },
            {
              "point": "pwqfh0nh"
            }
          ],
          "layer": "walls",
          "bends": {
            "p0z9y78d": [
              {
                "x": 245,
                "y": 430
              },
              {
                "x": 55,
                "y": 430
              },
              {
                "x": 55,
                "y": 845
              },
              {
                "x": 75,
                "y": 845
              }
            ],
            "pwqfh0nh": [
              {
                "x": 1305,
                "y": 55
              },
              {
                "x": 55,
                "y": 55
              },
              {
                "x": 55,
                "y": 845
              },
              {
                "x": 75,
                "y": 845
              }
            ]
          },
          "panel": "mu3yu8qh",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    190,
                    300
                  ],
                  [
                    190,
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
                "wall": "w4",
                "p": [
                  [
                    420,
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
                "wall": "w3",
                "p": [
                  [
                    1290,
                    1000
                  ],
                  [
                    1270,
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
                    1250,
                    300
                  ],
                  [
                    1250,
                    600
                  ],
                  [
                    0,
                    600
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w4",
                "p": [
                  [
                    790,
                    600
                  ],
                  [
                    0,
                    600
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    1290,
                    600
                  ],
                  [
                    1290,
                    800
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w4",
                "p": [
                  [
                    0,
                    800
                  ],
                  [
                    0,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    1290,
                    1000
                  ],
                  [
                    1270,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c2ks1lgr",
          "name": "Fibre",
          "medium": "fiber",
          "topology": "star",
          "cable": "OS2 single-mode",
          "color": "#0f9d58",
          "nodes": [
            {
              "point": "p88fbftc"
            }
          ],
          "layer": "walls",
          "bends": {
            "p88fbftc": [
              {
                "x": 700,
                "y": 845
              },
              {
                "x": 700,
                "y": 845
              },
              {
                "x": 75,
                "y": 845
              }
            ]
          },
          "panel": "mu3yu8qh",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    410,
                    300
                  ],
                  [
                    415,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    300
                  ],
                  [
                    650,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    415,
                    500
                  ],
                  [
                    415,
                    600
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    600
                  ],
                  [
                    1260,
                    600
                  ],
                  [
                    1260,
                    1000
                  ],
                  [
                    1270,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c2q7aozv",
          "name": "Lighting Living room",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pu26f0nu"
            }
          ],
          "layer": "ceiling",
          "run": [
            {
              "x": 300,
              "y": 200
            },
            {
              "x": 300,
              "y": 430
            },
            {
              "x": 420,
              "y": 430
            },
            {
              "x": 420,
              "y": 650
            }
          ],
          "panel": "mvwzfo6o",
          "entry": "top",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "c",
                "p": [
                  [
                    300,
                    200
                  ],
                  [
                    300,
                    430
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    240,
                    2500
                  ],
                  [
                    370,
                    2500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    0,
                    2500
                  ],
                  [
                    230,
                    2500
                  ],
                  [
                    230,
                    2000
                  ],
                  [
                    220,
                    2000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cdg89vq6",
          "name": "Switch Living room",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "phhzni46"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 561,
              "y": 245
            },
            {
              "x": 561,
              "y": 430
            },
            {
              "x": 420,
              "y": 430
            },
            {
              "x": 420,
              "y": 630
            }
          ],
          "panel": "mvwzfo6o",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w6",
                "p": [
                  [
                    190,
                    1100
                  ],
                  [
                    190,
                    2400
                  ],
                  [
                    375,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    510,
                    2400
                  ],
                  [
                    370,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    0,
                    2400
                  ],
                  [
                    0,
                    1000
                  ],
                  [
                    200,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cd1er9l5",
          "name": "Lighting Kitchen",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "p6hgw2yl"
            }
          ],
          "layer": "ceiling",
          "run": [
            {
              "x": 730,
              "y": 200
            },
            {
              "x": 730,
              "y": 360
            },
            {
              "x": 430,
              "y": 360
            },
            {
              "x": 430,
              "y": 430
            },
            {
              "x": 420,
              "y": 430
            },
            {
              "x": 420,
              "y": 650
            }
          ],
          "panel": "mvwzfo6o",
          "entry": "top",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "c",
                "p": [
                  [
                    730,
                    200
                  ],
                  [
                    730,
                    360
                  ],
                  [
                    430,
                    360
                  ],
                  [
                    430,
                    430
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    370,
                    2500
                  ],
                  [
                    370,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    0,
                    2400
                  ],
                  [
                    230,
                    2400
                  ],
                  [
                    230,
                    2000
                  ],
                  [
                    220,
                    2000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cyxc2fjz",
          "name": "Switch Kitchen",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "p5jwjl7k"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 900,
              "y": 245
            },
            {
              "x": 900,
              "y": 430
            },
            {
              "x": 420,
              "y": 430
            },
            {
              "x": 420,
              "y": 630
            }
          ],
          "panel": "mvwzfo6o",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w7",
                "p": [
                  [
                    190,
                    1100
                  ],
                  [
                    190,
                    2400
                  ],
                  [
                    375,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    850,
                    2400
                  ],
                  [
                    370,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    0,
                    2400
                  ],
                  [
                    0,
                    1000
                  ],
                  [
                    200,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c834o062",
          "name": "Lighting Bedroom 1",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pyj9pngt"
            }
          ],
          "layer": "ceiling",
          "run": [
            {
              "x": 1110,
              "y": 200
            },
            {
              "x": 1110,
              "y": 430
            },
            {
              "x": 420,
              "y": 430
            },
            {
              "x": 420,
              "y": 650
            }
          ],
          "panel": "mvwzfo6o",
          "entry": "top",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "c",
                "p": [
                  [
                    1110,
                    200
                  ],
                  [
                    1110,
                    430
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    1050,
                    2500
                  ],
                  [
                    370,
                    2500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    0,
                    2500
                  ],
                  [
                    230,
                    2500
                  ],
                  [
                    230,
                    2000
                  ],
                  [
                    220,
                    2000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "ci90u4s9",
          "name": "Switch Bedroom 1",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pfn88jsi"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 900,
              "y": 215
            },
            {
              "x": 900,
              "y": 430
            },
            {
              "x": 420,
              "y": 430
            },
            {
              "x": 420,
              "y": 630
            }
          ],
          "panel": "mvwzfo6o",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w7",
                "p": [
                  [
                    160,
                    1100
                  ],
                  [
                    160,
                    2400
                  ],
                  [
                    375,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    850,
                    2400
                  ],
                  [
                    370,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    0,
                    2400
                  ],
                  [
                    0,
                    1000
                  ],
                  [
                    200,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "conxirvq",
          "name": "Lighting Home office",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "po3jcob3"
            }
          ],
          "layer": "ceiling",
          "run": [
            {
              "x": 240,
              "y": 640
            },
            {
              "x": 420,
              "y": 640
            },
            {
              "x": 420,
              "y": 650
            }
          ],
          "panel": "mvwzfo6o",
          "entry": "top",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "c",
                "p": [
                  [
                    240,
                    640
                  ],
                  [
                    420,
                    640
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    210,
                    2500
                  ],
                  [
                    210,
                    2000
                  ],
                  [
                    220,
                    2000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "caf0odqq",
          "name": "Switch Home office",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "phiyxh0v"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 275,
              "y": 430
            },
            {
              "x": 420,
              "y": 430
            },
            {
              "x": 420,
              "y": 650
            }
          ],
          "panel": "mvwzfo6o",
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
                    370,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    0,
                    2400
                  ],
                  [
                    230,
                    2400
                  ],
                  [
                    230,
                    2000
                  ],
                  [
                    220,
                    2000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cesph5n9",
          "name": "Lighting Bathroom",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pmb8u4s6"
            }
          ],
          "layer": "ceiling",
          "run": [
            {
              "x": 850,
              "y": 640
            },
            {
              "x": 850,
              "y": 530
            },
            {
              "x": 420,
              "y": 530
            },
            {
              "x": 420,
              "y": 650
            }
          ],
          "panel": "mvwzfo6o",
          "entry": "top",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "c",
                "p": [
                  [
                    850,
                    640
                  ],
                  [
                    850,
                    530
                  ],
                  [
                    420,
                    530
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    100,
                    2500
                  ],
                  [
                    230,
                    2500
                  ],
                  [
                    230,
                    2000
                  ],
                  [
                    220,
                    2000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cqy6wqcu",
          "name": "Switch Bathroom",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "p1bzl9ab"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 755,
              "y": 430
            },
            {
              "x": 420,
              "y": 430
            },
            {
              "x": 420,
              "y": 630
            }
          ],
          "panel": "mvwzfo6o",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    700,
                    1000
                  ],
                  [
                    700,
                    2100
                  ],
                  [
                    510,
                    2100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6",
                "p": [
                  [
                    375,
                    2100
                  ],
                  [
                    375,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    510,
                    2400
                  ],
                  [
                    370,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    0,
                    2400
                  ],
                  [
                    0,
                    1000
                  ],
                  [
                    200,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cyiu52gq",
          "name": "Lighting Bedroom 2",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pczureep"
            }
          ],
          "layer": "ceiling",
          "run": [
            {
              "x": 1110,
              "y": 640
            },
            {
              "x": 1110,
              "y": 530
            },
            {
              "x": 420,
              "y": 530
            },
            {
              "x": 420,
              "y": 650
            }
          ],
          "panel": "mvwzfo6o",
          "entry": "top",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "c",
                "p": [
                  [
                    1110,
                    640
                  ],
                  [
                    1110,
                    530
                  ],
                  [
                    420,
                    530
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    100,
                    2500
                  ],
                  [
                    230,
                    2500
                  ],
                  [
                    230,
                    2000
                  ],
                  [
                    220,
                    2000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cxlc5rgs",
          "name": "Switch Bedroom 2",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "ptdt7c1q"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 1045,
              "y": 430
            },
            {
              "x": 420,
              "y": 430
            },
            {
              "x": 420,
              "y": 630
            }
          ],
          "panel": "mvwzfo6o",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    990,
                    1100
                  ],
                  [
                    850,
                    1100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w7",
                "p": [
                  [
                    375,
                    1100
                  ],
                  [
                    375,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    850,
                    2400
                  ],
                  [
                    370,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    0,
                    2400
                  ],
                  [
                    0,
                    1000
                  ],
                  [
                    200,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cma2dd6i",
          "name": "Lighting Hall",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "piqe7x52"
            }
          ],
          "layer": "ceiling",
          "run": [
            {
              "x": 620,
              "y": 640
            },
            {
              "x": 420,
              "y": 640
            },
            {
              "x": 420,
              "y": 650
            }
          ],
          "panel": "mvwzfo6o",
          "entry": "top",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "c",
                "p": [
                  [
                    620,
                    640
                  ],
                  [
                    420,
                    640
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    210,
                    2500
                  ],
                  [
                    210,
                    2000
                  ],
                  [
                    220,
                    2000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "czz1y7si",
          "name": "Switch Hall",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pm1rmbhy"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 545,
              "y": 430
            },
            {
              "x": 420,
              "y": 430
            },
            {
              "x": 420,
              "y": 630
            }
          ],
          "panel": "mvwzfo6o",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    490,
                    1100
                  ],
                  [
                    490,
                    2400
                  ],
                  [
                    370,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    0,
                    2400
                  ],
                  [
                    0,
                    1000
                  ],
                  [
                    200,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cgcj0jz8",
          "name": "Speaker SP1",
          "medium": "audio",
          "topology": "star",
          "cable": "2x1.5 mm² speaker cable",
          "color": "#0d9488",
          "nodes": [
            {
              "point": "p416shho"
            }
          ],
          "layer": "walls",
          "bends": {
            "p416shho": [
              {
                "x": 55,
                "y": 125
              },
              {
                "x": 60,
                "y": 130
              },
              {
                "x": 550,
                "y": 130
              },
              {
                "x": 550,
                "y": 340
              },
              {
                "x": 560,
                "y": 340
              },
              {
                "x": 561,
                "y": 335
              },
              {
                "x": 561,
                "y": 430
              }
            ]
          },
          "hub": "p43npgri",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w4",
                "p": [
                  [
                    720,
                    2000
                  ],
                  [
                    720,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    60,
                    130
                  ],
                  [
                    550,
                    130
                  ],
                  [
                    550,
                    340
                  ],
                  [
                    560,
                    340
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6",
                "p": [
                  [
                    280,
                    2500
                  ],
                  [
                    370,
                    2500
                  ],
                  [
                    370,
                    300
                  ],
                  [
                    375,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    510,
                    300
                  ],
                  [
                    570,
                    300
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c8x0gp3t",
          "name": "Speaker SP2",
          "medium": "audio",
          "topology": "star",
          "cable": "2x1.5 mm² speaker cable",
          "color": "#0d9488",
          "nodes": [
            {
              "point": "ph67r6ao"
            }
          ],
          "layer": "walls",
          "bends": {
            "ph67r6ao": [
              {
                "x": 561,
                "y": 115
              },
              {
                "x": 561,
                "y": 430
              }
            ]
          },
          "hub": "p0qn48du",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w6",
                "p": [
                  [
                    60,
                    2000
                  ],
                  [
                    60,
                    2300
                  ],
                  [
                    370,
                    2300
                  ],
                  [
                    370,
                    300
                  ],
                  [
                    375,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    510,
                    300
                  ],
                  [
                    600,
                    300
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c0l696ku",
          "name": "Thermostat: TH1",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pcyblh07"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 700,
              "y": 810
            },
            {
              "x": 700,
              "y": 845
            },
            {
              "x": 700,
              "y": 845
            },
            {
              "x": 420,
              "y": 845
            },
            {
              "x": 420,
              "y": 630
            }
          ],
          "panel": "mvwzfo6o",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    380,
                    1500
                  ],
                  [
                    415,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    1500
                  ],
                  [
                    650,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    415,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    1000
                  ],
                  [
                    930,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    415,
                    1000
                  ],
                  [
                    200,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c0tcom78",
          "name": "Thermostat: TH2",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pp1ws6nh"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 700,
              "y": 810
            },
            {
              "x": 700,
              "y": 845
            },
            {
              "x": 700,
              "y": 845
            },
            {
              "x": 420,
              "y": 845
            },
            {
              "x": 420,
              "y": 630
            }
          ],
          "panel": "mvwzfo6o",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    380,
                    1500
                  ],
                  [
                    415,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    1500
                  ],
                  [
                    650,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    415,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    1000
                  ],
                  [
                    930,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    415,
                    1000
                  ],
                  [
                    200,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cta7jep6",
          "name": "Thermostat: TH3",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pqt7963y"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 700,
              "y": 810
            },
            {
              "x": 700,
              "y": 845
            },
            {
              "x": 700,
              "y": 845
            },
            {
              "x": 420,
              "y": 845
            },
            {
              "x": 420,
              "y": 630
            }
          ],
          "panel": "mvwzfo6o",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    380,
                    1500
                  ],
                  [
                    415,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    1500
                  ],
                  [
                    650,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    415,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    1000
                  ],
                  [
                    930,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    415,
                    1000
                  ],
                  [
                    200,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "ccqv4pow",
          "name": "Thermostat: TH4",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p358l094"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 700,
              "y": 810
            },
            {
              "x": 700,
              "y": 845
            },
            {
              "x": 700,
              "y": 845
            },
            {
              "x": 420,
              "y": 845
            },
            {
              "x": 420,
              "y": 630
            }
          ],
          "panel": "mvwzfo6o",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    380,
                    1500
                  ],
                  [
                    415,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    1500
                  ],
                  [
                    650,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    415,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    1000
                  ],
                  [
                    930,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    415,
                    1000
                  ],
                  [
                    200,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cpmh05fg",
          "name": "Thermostat: TH5",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "putm0d1s"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 700,
              "y": 810
            },
            {
              "x": 700,
              "y": 845
            },
            {
              "x": 700,
              "y": 845
            },
            {
              "x": 420,
              "y": 845
            },
            {
              "x": 420,
              "y": 630
            }
          ],
          "panel": "mvwzfo6o",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    380,
                    1500
                  ],
                  [
                    415,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    1500
                  ],
                  [
                    650,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    415,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    1000
                  ],
                  [
                    930,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    415,
                    1000
                  ],
                  [
                    200,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c5a0mu7w",
          "name": "Thermostat: TH6",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pm14jfd5"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 700,
              "y": 810
            },
            {
              "x": 700,
              "y": 845
            },
            {
              "x": 700,
              "y": 845
            },
            {
              "x": 420,
              "y": 845
            },
            {
              "x": 420,
              "y": 630
            }
          ],
          "panel": "mvwzfo6o",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    380,
                    1500
                  ],
                  [
                    415,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    1500
                  ],
                  [
                    650,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    415,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    1000
                  ],
                  [
                    930,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    415,
                    1000
                  ],
                  [
                    200,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c0wfnfdh",
          "name": "Thermostat: TH7",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pswm6c9o"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 700,
              "y": 810
            },
            {
              "x": 700,
              "y": 845
            },
            {
              "x": 700,
              "y": 845
            },
            {
              "x": 420,
              "y": 845
            },
            {
              "x": 420,
              "y": 630
            }
          ],
          "panel": "mvwzfo6o",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    380,
                    1500
                  ],
                  [
                    415,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    1500
                  ],
                  [
                    650,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    415,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    1000
                  ],
                  [
                    930,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    415,
                    1000
                  ],
                  [
                    200,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cr5o7ag8",
          "name": "Thermostat: TH8",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pqioelqn"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 700,
              "y": 810
            },
            {
              "x": 700,
              "y": 845
            },
            {
              "x": 700,
              "y": 845
            },
            {
              "x": 420,
              "y": 845
            },
            {
              "x": 420,
              "y": 630
            }
          ],
          "panel": "mvwzfo6o",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    380,
                    1500
                  ],
                  [
                    415,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    1500
                  ],
                  [
                    650,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    415,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    1000
                  ],
                  [
                    930,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    415,
                    1000
                  ],
                  [
                    200,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c0owmrv4",
          "name": "Thermostat: TH9",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pe4fz41c"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 700,
              "y": 810
            },
            {
              "x": 700,
              "y": 845
            },
            {
              "x": 700,
              "y": 845
            },
            {
              "x": 420,
              "y": 845
            },
            {
              "x": 420,
              "y": 630
            }
          ],
          "panel": "mvwzfo6o",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    380,
                    1500
                  ],
                  [
                    415,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    1500
                  ],
                  [
                    650,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    415,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    1000
                  ],
                  [
                    930,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    415,
                    1000
                  ],
                  [
                    200,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "ctkqw3ul",
          "name": "Thermostat: TH10",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p6zcfffv"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 700,
              "y": 810
            },
            {
              "x": 700,
              "y": 845
            },
            {
              "x": 700,
              "y": 845
            },
            {
              "x": 420,
              "y": 845
            },
            {
              "x": 420,
              "y": 630
            }
          ],
          "panel": "mvwzfo6o",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    380,
                    1500
                  ],
                  [
                    415,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    1500
                  ],
                  [
                    650,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    415,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    1000
                  ],
                  [
                    930,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    415,
                    1000
                  ],
                  [
                    200,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cmuj823y",
          "name": "Thermostat: TH11",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p6p3jqh4"
            }
          ],
          "layer": "walls",
          "panel": "mvwzfo6o",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    380,
                    1500
                  ],
                  [
                    415,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    1500
                  ],
                  [
                    650,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    415,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    650,
                    1000
                  ],
                  [
                    930,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w8",
                "p": [
                  [
                    415,
                    1000
                  ],
                  [
                    200,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 700,
              "y": 810
            },
            {
              "x": 700,
              "y": 845
            },
            {
              "x": 700,
              "y": 845
            },
            {
              "x": 420,
              "y": 845
            },
            {
              "x": 420,
              "y": 630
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
      "elevationMm": 0,
      "walls": [
        {
          "id": "w1",
          "x1": 55,
          "y1": 55,
          "x2": 1345,
          "y2": 55,
          "thicknessMm": 200,
          "heightMm": 2500
        },
        {
          "id": "w2",
          "x1": 1345,
          "y1": 55,
          "x2": 1345,
          "y2": 845,
          "thicknessMm": 200,
          "heightMm": 2500
        },
        {
          "id": "w3",
          "x1": 1345,
          "y1": 845,
          "x2": 55,
          "y2": 845,
          "thicknessMm": 200,
          "heightMm": 2500
        },
        {
          "id": "w4",
          "x1": 55,
          "y1": 845,
          "x2": 55,
          "y2": 55,
          "thicknessMm": 200,
          "heightMm": 2500
        },
        {
          "id": "w5",
          "x1": 55,
          "y1": 430,
          "x2": 1345,
          "y2": 430,
          "thicknessMm": 180,
          "heightMm": 2500
        },
        {
          "id": "w6",
          "x1": 561,
          "y1": 55,
          "x2": 561,
          "y2": 430,
          "thicknessMm": 180,
          "heightMm": 2500
        },
        {
          "id": "w7",
          "x1": 900,
          "y1": 55,
          "x2": 900,
          "y2": 430,
          "thicknessMm": 180,
          "heightMm": 2500
        },
        {
          "id": "w8",
          "x1": 420,
          "y1": 430,
          "x2": 420,
          "y2": 845,
          "thicknessMm": 180,
          "heightMm": 2500
        },
        {
          "id": "w9",
          "x1": 700,
          "y1": 430,
          "x2": 700,
          "y2": 845,
          "thicknessMm": 180,
          "heightMm": 2500
        },
        {
          "id": "w10",
          "x1": 1000,
          "y1": 430,
          "x2": 1000,
          "y2": 845,
          "thicknessMm": 180,
          "heightMm": 2500
        }
      ],
      "openings": [
        {
          "id": "ow10",
          "wallId": "w1",
          "kind": "window",
          "t": 0.1434,
          "widthMm": 1800,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "ow11",
          "wallId": "w1",
          "kind": "window",
          "t": 0.5155,
          "widthMm": 2000,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "ow12",
          "wallId": "w1",
          "kind": "window",
          "t": 0.8295,
          "widthMm": 2500,
          "heightMm": 1400,
          "sillMm": 800
        },
        {
          "id": "ow20",
          "wallId": "w2",
          "kind": "window",
          "t": 0.2342,
          "widthMm": 1800,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "ow21",
          "wallId": "w2",
          "kind": "window",
          "t": 0.7532,
          "widthMm": 1800,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "ow30",
          "wallId": "w3",
          "kind": "window",
          "t": 0.1163,
          "widthMm": 1900,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "ow31",
          "wallId": "w3",
          "kind": "window",
          "t": 0.8721,
          "widthMm": 2000,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "ow40",
          "wallId": "w4",
          "kind": "window",
          "t": 0.7658,
          "widthMm": 1600,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "ow50",
          "wallId": "w5",
          "kind": "door",
          "t": 0.2209,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "ow51",
          "wallId": "w5",
          "kind": "door",
          "t": 0.3333,
          "widthMm": 900,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "left"
        },
        {
          "id": "ow52",
          "wallId": "w5",
          "kind": "door",
          "t": 0.5891,
          "widthMm": 700,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "ow53",
          "wallId": "w5",
          "kind": "door",
          "t": 0.814,
          "widthMm": 900,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "ow60",
          "wallId": "w6",
          "kind": "door",
          "t": 0.6667,
          "widthMm": 900,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "ow70",
          "wallId": "w7",
          "kind": "door",
          "t": 0.6667,
          "widthMm": 900,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        }
      ],
      "rooms": [
        {
          "id": "rm0",
          "x": 305,
          "y": 240,
          "name": "Living room"
        },
        {
          "id": "rm1",
          "x": 730,
          "y": 240,
          "name": "Kitchen"
        },
        {
          "id": "rm2",
          "x": 1125,
          "y": 240,
          "name": "Bedroom 1"
        },
        {
          "id": "rm3",
          "x": 235,
          "y": 640,
          "name": "Home office"
        },
        {
          "id": "rm4",
          "x": 560,
          "y": 640,
          "name": "Hall"
        },
        {
          "id": "rm5",
          "x": 850,
          "y": 640,
          "name": "Bathroom"
        },
        {
          "id": "rm6",
          "x": 1175,
          "y": 640,
          "name": "Bedroom 2"
        }
      ],
      "stairs": [
        {
          "id": "stmhkdrj",
          "kind": "straight",
          "x": 640,
          "y": 690,
          "widthMm": 1000,
          "lengthMm": 3000,
          "radiusMm": 1000,
          "angle": 90,
          "turn": "ccw"
        }
      ],
      "objects": [
        {
          "id": "o95v0ex1",
          "def": "sofa",
          "x": 227.1,
          "y": 110,
          "rot": 0,
          "label": "Sofa 1",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "opbgrpi1",
          "def": "tv-unit",
          "x": 215.87,
          "y": 401,
          "rot": 180,
          "label": "TV 1",
          "attach": {
            "wall": "w5",
            "side": 1
          }
        },
        {
          "id": "or70sbsq",
          "def": "bookshelf",
          "x": 354.99,
          "y": 80,
          "rot": 0,
          "label": "Bookshelf 1",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oc8sysiu",
          "def": "armchair",
          "x": 423.9,
          "y": 107.5,
          "rot": 0,
          "label": "Armchair 1",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "orsqa16n",
          "def": "fridge",
          "x": 958.5,
          "y": 430,
          "rot": 90,
          "label": "Fridge-freez 1",
          "attach": {
            "wall": "w10",
            "side": -1
          }
        },
        {
          "id": "ob8o18bd",
          "def": "kitchen-sink",
          "x": 1009.56,
          "y": 95,
          "rot": 0,
          "label": "Kitchen 1",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "owexqzy7",
          "def": "hob",
          "x": 1096.82,
          "y": 91,
          "rot": 0,
          "label": "Hob 1",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o16pwyhv",
          "def": "dishwasher",
          "x": 1160.07,
          "y": 95,
          "rot": 0,
          "label": "Dishwasher 1",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oh08bgk8",
          "def": "base-cabinet",
          "x": 1212.4,
          "y": 95,
          "rot": 0,
          "label": "Base 1",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ov0fefx9",
          "def": "bed",
          "x": 275.83,
          "y": 735,
          "rot": 180,
          "label": "Bed 1",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o4n4k8mi",
          "def": "nightstand",
          "x": 372.43,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 1",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oyzah780",
          "def": "nightstand",
          "x": 208.93,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 2",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oavup3op",
          "def": "wardrobe",
          "x": 95,
          "y": 697.96,
          "rot": 270,
          "label": "Wardrobe 1",
          "attach": {
            "wall": "w4",
            "side": -1
          }
        },
        {
          "id": "ow7dytm7",
          "def": "bed",
          "x": 1235,
          "y": 590.44,
          "rot": 90,
          "label": "Bed 2",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "oindqzcj",
          "def": "nightstand",
          "x": 1315,
          "y": 480.43,
          "rot": 90,
          "label": "Nightstand 3",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "otl9gvni",
          "def": "nightstand",
          "x": 1315,
          "y": 522.91,
          "rot": 90,
          "label": "Nightstand 4",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ohvq2l0p",
          "def": "wardrobe",
          "x": 1214.05,
          "y": 805,
          "rot": 180,
          "label": "Wardrobe 2",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "olnvhzca",
          "def": "bed",
          "x": 702.32,
          "y": 165,
          "rot": 0,
          "label": "Bed 3",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ox5oifdq",
          "def": "nightstand",
          "x": 608.65,
          "y": 85,
          "rot": 0,
          "label": "Nightstand 5",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "owks2k10",
          "def": "nightstand",
          "x": 671,
          "y": 430,
          "rot": 90,
          "label": "Nightstand 6",
          "attach": {
            "wall": "w9",
            "side": -1
          }
        },
        {
          "id": "o1pee42c",
          "def": "wardrobe",
          "x": 861,
          "y": 197.54,
          "rot": 90,
          "label": "Wardrobe 3",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "o4lhji8m",
          "def": "bed",
          "x": 869.99,
          "y": 735,
          "rot": 180,
          "label": "Bed 4",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "on8l0ea3",
          "def": "nightstand",
          "x": 954.56,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 7",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "obbu0bqw",
          "def": "nightstand",
          "x": 802.34,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 8",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ogaizlz8",
          "def": "wardrobe",
          "x": 739,
          "y": 625.37,
          "rot": 270,
          "label": "Wardrobe 4",
          "attach": {
            "wall": "w9",
            "side": 1
          }
        },
        {
          "id": "o3wmjkq2",
          "def": "wc",
          "x": 641.91,
          "y": 802.5,
          "rot": 180,
          "label": "WC 1",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oqstl1f9",
          "def": "basin",
          "x": 593,
          "y": 430,
          "rot": 270,
          "label": "Wash 1",
          "attach": {
            "wall": "w6",
            "side": 1
          }
        },
        {
          "id": "o26fpo34",
          "def": "bath",
          "x": 466.5,
          "y": 695.34,
          "rot": 270,
          "label": "Bath 1",
          "attach": {
            "wall": "w8",
            "side": 1
          }
        },
        {
          "id": "o2t6xhl4",
          "def": "sofa",
          "x": 227.1,
          "y": 110,
          "rot": 0,
          "label": "Sofa 2",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o52jj3of",
          "def": "tv-unit",
          "x": 384.13,
          "y": 85,
          "rot": 0,
          "label": "TV 2",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "of1ycv23",
          "def": "bookshelf",
          "x": 537,
          "y": 125.89,
          "rot": 90,
          "label": "Bookshelf 2",
          "attach": {
            "wall": "w6",
            "side": -1
          }
        },
        {
          "id": "oih6b951",
          "def": "armchair",
          "x": 509.5,
          "y": 202.42,
          "rot": 90,
          "label": "Armchair 2",
          "attach": {
            "wall": "w6",
            "side": -1
          }
        },
        {
          "id": "oo2kwmei",
          "def": "fridge",
          "x": 966.88,
          "y": 97.5,
          "rot": 0,
          "label": "Fridge-freez 2",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oszubcvn",
          "def": "kitchen-sink",
          "x": 1058.08,
          "y": 95,
          "rot": 0,
          "label": "Kitchen 2",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "of8ooanb",
          "def": "hob",
          "x": 1134.69,
          "y": 91,
          "rot": 0,
          "label": "Hob 2",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o1g8qulf",
          "def": "dishwasher",
          "x": 1185.92,
          "y": 95,
          "rot": 0,
          "label": "Dishwasher 2",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "opk8dy6r",
          "def": "base-cabinet",
          "x": 1239.51,
          "y": 95,
          "rot": 0,
          "label": "Base 2",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o053a6fg",
          "def": "bed",
          "x": 275.83,
          "y": 735,
          "rot": 180,
          "label": "Bed 5",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ox3ra3ky",
          "def": "nightstand",
          "x": 372.43,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 9",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oztfutt0",
          "def": "nightstand",
          "x": 208.93,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 10",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o06gjgf0",
          "def": "wardrobe",
          "x": 95,
          "y": 697.96,
          "rot": 270,
          "label": "Wardrobe 5",
          "attach": {
            "wall": "w4",
            "side": -1
          }
        },
        {
          "id": "oqzfv8aj",
          "def": "bed",
          "x": 1235,
          "y": 590.44,
          "rot": 90,
          "label": "Bed 6",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ow10e24m",
          "def": "nightstand",
          "x": 1315,
          "y": 480.43,
          "rot": 90,
          "label": "Nightstand 11",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "o1pyyey9",
          "def": "nightstand",
          "x": 1315,
          "y": 522.91,
          "rot": 90,
          "label": "Nightstand 12",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "oaznml51",
          "def": "wardrobe",
          "x": 1214.05,
          "y": 805,
          "rot": 180,
          "label": "Wardrobe 6",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o91axidv",
          "def": "bed",
          "x": 702.32,
          "y": 165,
          "rot": 0,
          "label": "Bed 7",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "onwlvxjg",
          "def": "nightstand",
          "x": 608.65,
          "y": 85,
          "rot": 0,
          "label": "Nightstand 13",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o86ls7wu",
          "def": "nightstand",
          "x": 770.25,
          "y": 85,
          "rot": 0,
          "label": "Nightstand 14",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "on8y2lxi",
          "def": "wardrobe",
          "x": 861,
          "y": 197.54,
          "rot": 90,
          "label": "Wardrobe 7",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "o2p9rbch",
          "def": "bed",
          "x": 869.99,
          "y": 735,
          "rot": 180,
          "label": "Bed 8",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "onvetklx",
          "def": "nightstand",
          "x": 954.56,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 15",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oltaehll",
          "def": "nightstand",
          "x": 802.34,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 16",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ohzsqtd5",
          "def": "wardrobe",
          "x": 739,
          "y": 625.37,
          "rot": 270,
          "label": "Wardrobe 8",
          "attach": {
            "wall": "w9",
            "side": 1
          }
        },
        {
          "id": "op7peuwa",
          "def": "wc",
          "x": 641.91,
          "y": 802.5,
          "rot": 180,
          "label": "WC 2",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oi3tn1o8",
          "def": "basin",
          "x": 579.69,
          "y": 812,
          "rot": 180,
          "label": "Wash 2",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ohlor52d",
          "def": "bath",
          "x": 466.5,
          "y": 695.34,
          "rot": 270,
          "label": "Bath 2",
          "attach": {
            "wall": "w8",
            "side": 1
          }
        },
        {
          "id": "okpftd9g",
          "def": "sofa",
          "x": 227.1,
          "y": 110,
          "rot": 0,
          "label": "Sofa 3",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oj7ma0ai",
          "def": "tv-unit",
          "x": 384.13,
          "y": 85,
          "rot": 0,
          "label": "TV 3",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o95njlso",
          "def": "bookshelf",
          "x": 537,
          "y": 125.89,
          "rot": 90,
          "label": "Bookshelf 3",
          "attach": {
            "wall": "w6",
            "side": -1
          }
        },
        {
          "id": "o91g67n3",
          "def": "armchair",
          "x": 509.5,
          "y": 202.42,
          "rot": 90,
          "label": "Armchair 3",
          "attach": {
            "wall": "w6",
            "side": -1
          }
        },
        {
          "id": "od5kbul2",
          "def": "fridge",
          "x": 966.88,
          "y": 97.5,
          "rot": 0,
          "label": "Fridge-freez 3",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "odri4skl",
          "def": "kitchen-sink",
          "x": 1058.08,
          "y": 95,
          "rot": 0,
          "label": "Kitchen 3",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oa457tsj",
          "def": "hob",
          "x": 1134.69,
          "y": 91,
          "rot": 0,
          "label": "Hob 3",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o4nd3zd5",
          "def": "dishwasher",
          "x": 1185.92,
          "y": 95,
          "rot": 0,
          "label": "Dishwasher 3",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "onlmrpv2",
          "def": "base-cabinet",
          "x": 1239.51,
          "y": 95,
          "rot": 0,
          "label": "Base 3",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "okrj5q8i",
          "def": "bed",
          "x": 275.83,
          "y": 735,
          "rot": 180,
          "label": "Bed 9",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ok6x3him",
          "def": "nightstand",
          "x": 372.43,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 17",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "onmrwqqs",
          "def": "nightstand",
          "x": 208.93,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 18",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ox9bakhv",
          "def": "wardrobe",
          "x": 95,
          "y": 697.96,
          "rot": 270,
          "label": "Wardrobe 9",
          "attach": {
            "wall": "w4",
            "side": -1
          }
        },
        {
          "id": "ow862bp0",
          "def": "bed",
          "x": 1235,
          "y": 590.44,
          "rot": 90,
          "label": "Bed 10",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "o6mux3au",
          "def": "nightstand",
          "x": 1315,
          "y": 480.43,
          "rot": 90,
          "label": "Nightstand 19",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ore3a2v6",
          "def": "nightstand",
          "x": 1315,
          "y": 522.91,
          "rot": 90,
          "label": "Nightstand 20",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ocv8fv7v",
          "def": "wardrobe",
          "x": 1214.05,
          "y": 805,
          "rot": 180,
          "label": "Wardrobe 10",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ohatv6rl",
          "def": "bed",
          "x": 702.32,
          "y": 165,
          "rot": 0,
          "label": "Bed 11",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o2jzzgz2",
          "def": "nightstand",
          "x": 608.65,
          "y": 85,
          "rot": 0,
          "label": "Nightstand 21",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ofg4mv6a",
          "def": "nightstand",
          "x": 770.25,
          "y": 85,
          "rot": 0,
          "label": "Nightstand 22",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oeiklull",
          "def": "wardrobe",
          "x": 861,
          "y": 197.54,
          "rot": 90,
          "label": "Wardrobe 11",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "oqm6dqpi",
          "def": "bed",
          "x": 869.99,
          "y": 735,
          "rot": 180,
          "label": "Bed 12",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oewlt6r9",
          "def": "nightstand",
          "x": 954.56,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 23",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o3ozn9x5",
          "def": "nightstand",
          "x": 802.34,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 24",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o25qllx2",
          "def": "wardrobe",
          "x": 739,
          "y": 625.37,
          "rot": 270,
          "label": "Wardrobe 12",
          "attach": {
            "wall": "w9",
            "side": 1
          }
        },
        {
          "id": "o2eriur0",
          "def": "wc",
          "x": 641.91,
          "y": 802.5,
          "rot": 180,
          "label": "WC 3",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o41r43ii",
          "def": "basin",
          "x": 579.69,
          "y": 812,
          "rot": 180,
          "label": "Wash 3",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o0wrkaoi",
          "def": "bath",
          "x": 466.5,
          "y": 695.34,
          "rot": 270,
          "label": "Bath 3",
          "attach": {
            "wall": "w8",
            "side": 1
          }
        },
        {
          "id": "owt6r09z",
          "def": "sofa",
          "x": 227.1,
          "y": 110,
          "rot": 0,
          "label": "Sofa 4",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oqqr5gah",
          "def": "tv-unit",
          "x": 384.13,
          "y": 85,
          "rot": 0,
          "label": "TV 4",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o5i9cu5r",
          "def": "bookshelf",
          "x": 537,
          "y": 125.89,
          "rot": 90,
          "label": "Bookshelf 4",
          "attach": {
            "wall": "w6",
            "side": -1
          }
        },
        {
          "id": "ow36xa6w",
          "def": "armchair",
          "x": 509.5,
          "y": 202.42,
          "rot": 90,
          "label": "Armchair 4",
          "attach": {
            "wall": "w6",
            "side": -1
          }
        },
        {
          "id": "owokkgne",
          "def": "fridge",
          "x": 966.88,
          "y": 97.5,
          "rot": 0,
          "label": "Fridge-freez 4",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "obcffg8l",
          "def": "kitchen-sink",
          "x": 1058.08,
          "y": 95,
          "rot": 0,
          "label": "Kitchen 4",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "onv83ej5",
          "def": "hob",
          "x": 1134.69,
          "y": 91,
          "rot": 0,
          "label": "Hob 4",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o4pldutn",
          "def": "dishwasher",
          "x": 1185.92,
          "y": 95,
          "rot": 0,
          "label": "Dishwasher 4",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "owczay30",
          "def": "base-cabinet",
          "x": 1239.51,
          "y": 95,
          "rot": 0,
          "label": "Base 4",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oxmbh2bt",
          "def": "bed",
          "x": 275.83,
          "y": 735,
          "rot": 180,
          "label": "Bed 13",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oebiceuq",
          "def": "nightstand",
          "x": 372.43,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 25",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "olg7g2zo",
          "def": "nightstand",
          "x": 208.93,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 26",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ou4nwe7a",
          "def": "wardrobe",
          "x": 95,
          "y": 697.96,
          "rot": 270,
          "label": "Wardrobe 13",
          "attach": {
            "wall": "w4",
            "side": -1
          }
        },
        {
          "id": "oy4np3nr",
          "def": "bed",
          "x": 1235,
          "y": 590.44,
          "rot": 90,
          "label": "Bed 14",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "omnlzc5i",
          "def": "nightstand",
          "x": 1315,
          "y": 480.43,
          "rot": 90,
          "label": "Nightstand 27",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "og5845bp",
          "def": "nightstand",
          "x": 1315,
          "y": 522.91,
          "rot": 90,
          "label": "Nightstand 28",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ogkkjvln",
          "def": "wardrobe",
          "x": 1214.05,
          "y": 805,
          "rot": 180,
          "label": "Wardrobe 14",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oiy5q7jb",
          "def": "bed",
          "x": 702.32,
          "y": 165,
          "rot": 0,
          "label": "Bed 15",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ov50ofoj",
          "def": "nightstand",
          "x": 608.65,
          "y": 85,
          "rot": 0,
          "label": "Nightstand 29",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oixpvwf7",
          "def": "nightstand",
          "x": 770.25,
          "y": 85,
          "rot": 0,
          "label": "Nightstand 30",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o2h2swx1",
          "def": "wardrobe",
          "x": 861,
          "y": 197.54,
          "rot": 90,
          "label": "Wardrobe 15",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "oevlmxft",
          "def": "bed",
          "x": 869.99,
          "y": 735,
          "rot": 180,
          "label": "Bed 16",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o6v5ams9",
          "def": "nightstand",
          "x": 954.56,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 31",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ospirj4w",
          "def": "nightstand",
          "x": 802.34,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 32",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "owu6x2zk",
          "def": "wardrobe",
          "x": 739,
          "y": 625.37,
          "rot": 270,
          "label": "Wardrobe 16",
          "attach": {
            "wall": "w9",
            "side": 1
          }
        },
        {
          "id": "odyysk3j",
          "def": "wc",
          "x": 641.91,
          "y": 802.5,
          "rot": 180,
          "label": "WC 4",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o4mkybtm",
          "def": "basin",
          "x": 579.69,
          "y": 812,
          "rot": 180,
          "label": "Wash 4",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "opio7em7",
          "def": "bath",
          "x": 466.5,
          "y": 695.34,
          "rot": 270,
          "label": "Bath 4",
          "attach": {
            "wall": "w8",
            "side": 1
          }
        },
        {
          "id": "odh3yoyb",
          "def": "sofa",
          "x": 227.1,
          "y": 110,
          "rot": 0,
          "label": "Sofa 5",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oqe6zii2",
          "def": "tv-unit",
          "x": 384.13,
          "y": 85,
          "rot": 0,
          "label": "TV 5",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oo1g3b62",
          "def": "bookshelf",
          "x": 537,
          "y": 125.89,
          "rot": 90,
          "label": "Bookshelf 5",
          "attach": {
            "wall": "w6",
            "side": -1
          }
        },
        {
          "id": "o2xyw0pk",
          "def": "armchair",
          "x": 509.5,
          "y": 202.42,
          "rot": 90,
          "label": "Armchair 5",
          "attach": {
            "wall": "w6",
            "side": -1
          }
        },
        {
          "id": "odu73erv",
          "def": "fridge",
          "x": 966.88,
          "y": 97.5,
          "rot": 0,
          "label": "Fridge-freez 5",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oxa961ra",
          "def": "kitchen-sink",
          "x": 1058.08,
          "y": 95,
          "rot": 0,
          "label": "Kitchen 5",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ozias9c8",
          "def": "hob",
          "x": 1134.69,
          "y": 91,
          "rot": 0,
          "label": "Hob 5",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o436z54e",
          "def": "dishwasher",
          "x": 1185.92,
          "y": 95,
          "rot": 0,
          "label": "Dishwasher 5",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oj4lc964",
          "def": "base-cabinet",
          "x": 1239.51,
          "y": 95,
          "rot": 0,
          "label": "Base 5",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o7p1bi7b",
          "def": "bed",
          "x": 275.83,
          "y": 735,
          "rot": 180,
          "label": "Bed 17",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oix3lex1",
          "def": "nightstand",
          "x": 372.43,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 33",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ohfeh9hl",
          "def": "nightstand",
          "x": 208.93,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 34",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ob4bs417",
          "def": "wardrobe",
          "x": 95,
          "y": 697.96,
          "rot": 270,
          "label": "Wardrobe 17",
          "attach": {
            "wall": "w4",
            "side": -1
          }
        },
        {
          "id": "obtkcymr",
          "def": "bed",
          "x": 1235,
          "y": 590.44,
          "rot": 90,
          "label": "Bed 18",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "oqsdl7fy",
          "def": "nightstand",
          "x": 1315,
          "y": 480.43,
          "rot": 90,
          "label": "Nightstand 35",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "oueqycc1",
          "def": "nightstand",
          "x": 1315,
          "y": 522.91,
          "rot": 90,
          "label": "Nightstand 36",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "of5ab9bv",
          "def": "wardrobe",
          "x": 1214.05,
          "y": 805,
          "rot": 180,
          "label": "Wardrobe 18",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oylqvo6z",
          "def": "bed",
          "x": 702.32,
          "y": 165,
          "rot": 0,
          "label": "Bed 19",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o4rs4da8",
          "def": "nightstand",
          "x": 608.65,
          "y": 85,
          "rot": 0,
          "label": "Nightstand 37",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oa84rqfc",
          "def": "nightstand",
          "x": 770.25,
          "y": 85,
          "rot": 0,
          "label": "Nightstand 38",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ojalzurv",
          "def": "wardrobe",
          "x": 861,
          "y": 197.54,
          "rot": 90,
          "label": "Wardrobe 19",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "o7ewtqrh",
          "def": "bed",
          "x": 869.99,
          "y": 735,
          "rot": 180,
          "label": "Bed 20",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "olyowaf1",
          "def": "nightstand",
          "x": 954.56,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 39",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oaf8cv77",
          "def": "nightstand",
          "x": 802.34,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 40",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oqhxndr7",
          "def": "wardrobe",
          "x": 739,
          "y": 625.37,
          "rot": 270,
          "label": "Wardrobe 20",
          "attach": {
            "wall": "w9",
            "side": 1
          }
        },
        {
          "id": "or2vwa2l",
          "def": "wc",
          "x": 641.91,
          "y": 802.5,
          "rot": 180,
          "label": "WC 5",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "olhj52t9",
          "def": "basin",
          "x": 579.69,
          "y": 812,
          "rot": 180,
          "label": "Wash 5",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "odzizitl",
          "def": "bath",
          "x": 466.5,
          "y": 695.34,
          "rot": 270,
          "label": "Bath 5",
          "attach": {
            "wall": "w8",
            "side": 1
          }
        },
        {
          "id": "oimu5rpp",
          "def": "sofa",
          "x": 227.1,
          "y": 110,
          "rot": 0,
          "label": "Sofa 6",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oixxgv1i",
          "def": "tv-unit",
          "x": 384.13,
          "y": 85,
          "rot": 0,
          "label": "TV 6",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "olt8worp",
          "def": "bookshelf",
          "x": 537,
          "y": 125.89,
          "rot": 90,
          "label": "Bookshelf 6",
          "attach": {
            "wall": "w6",
            "side": -1
          }
        },
        {
          "id": "o1vgkmc6",
          "def": "armchair",
          "x": 509.5,
          "y": 202.42,
          "rot": 90,
          "label": "Armchair 6",
          "attach": {
            "wall": "w6",
            "side": -1
          }
        },
        {
          "id": "osdmwu3x",
          "def": "fridge",
          "x": 966.88,
          "y": 97.5,
          "rot": 0,
          "label": "Fridge-freez 6",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "onksfonz",
          "def": "kitchen-sink",
          "x": 1058.08,
          "y": 95,
          "rot": 0,
          "label": "Kitchen 6",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oiuze7xq",
          "def": "hob",
          "x": 1134.69,
          "y": 91,
          "rot": 0,
          "label": "Hob 6",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "owjtf6mj",
          "def": "dishwasher",
          "x": 1185.92,
          "y": 95,
          "rot": 0,
          "label": "Dishwasher 6",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ocikalfh",
          "def": "base-cabinet",
          "x": 1239.51,
          "y": 95,
          "rot": 0,
          "label": "Base 6",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o451ai65",
          "def": "bed",
          "x": 275.83,
          "y": 735,
          "rot": 180,
          "label": "Bed 21",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o1dh803i",
          "def": "nightstand",
          "x": 372.43,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 41",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oidfkyez",
          "def": "nightstand",
          "x": 208.93,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 42",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o4yntacv",
          "def": "wardrobe",
          "x": 95,
          "y": 697.96,
          "rot": 270,
          "label": "Wardrobe 21",
          "attach": {
            "wall": "w4",
            "side": -1
          }
        },
        {
          "id": "o3acfvty",
          "def": "bed",
          "x": 1235,
          "y": 590.44,
          "rot": 90,
          "label": "Bed 22",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "orqoo6gr",
          "def": "nightstand",
          "x": 1315,
          "y": 480.43,
          "rot": 90,
          "label": "Nightstand 43",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "o9pbuaij",
          "def": "nightstand",
          "x": 1315,
          "y": 522.91,
          "rot": 90,
          "label": "Nightstand 44",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "om732f33",
          "def": "wardrobe",
          "x": 1214.05,
          "y": 805,
          "rot": 180,
          "label": "Wardrobe 22",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o3kob4us",
          "def": "bed",
          "x": 702.32,
          "y": 165,
          "rot": 0,
          "label": "Bed 23",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oj7c6c2p",
          "def": "nightstand",
          "x": 608.65,
          "y": 85,
          "rot": 0,
          "label": "Nightstand 45",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "of06selk",
          "def": "nightstand",
          "x": 770.25,
          "y": 85,
          "rot": 0,
          "label": "Nightstand 46",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o7uozsz2",
          "def": "wardrobe",
          "x": 861,
          "y": 197.54,
          "rot": 90,
          "label": "Wardrobe 23",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "opdmtptb",
          "def": "bed",
          "x": 869.99,
          "y": 735,
          "rot": 180,
          "label": "Bed 24",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o380vz5h",
          "def": "nightstand",
          "x": 954.56,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 47",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o0ny4qd4",
          "def": "nightstand",
          "x": 802.34,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 48",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "okpctdvi",
          "def": "wardrobe",
          "x": 739,
          "y": 625.37,
          "rot": 270,
          "label": "Wardrobe 24",
          "attach": {
            "wall": "w9",
            "side": 1
          }
        },
        {
          "id": "oxy0tl6s",
          "def": "wc",
          "x": 641.91,
          "y": 802.5,
          "rot": 180,
          "label": "WC 6",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oarxf4qa",
          "def": "basin",
          "x": 579.69,
          "y": 812,
          "rot": 180,
          "label": "Wash 6",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oe3cceyi",
          "def": "bath",
          "x": 466.5,
          "y": 695.34,
          "rot": 270,
          "label": "Bath 6",
          "attach": {
            "wall": "w8",
            "side": 1
          }
        },
        {
          "id": "o9fthv8z",
          "def": "sofa",
          "x": 227.1,
          "y": 110,
          "rot": 0,
          "label": "Sofa 7",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "onvan0r1",
          "def": "tv-unit",
          "x": 384.13,
          "y": 85,
          "rot": 0,
          "label": "TV 7",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oh3flicz",
          "def": "bookshelf",
          "x": 537,
          "y": 125.89,
          "rot": 90,
          "label": "Bookshelf 7",
          "attach": {
            "wall": "w6",
            "side": -1
          }
        },
        {
          "id": "oyecpww2",
          "def": "armchair",
          "x": 509.5,
          "y": 202.42,
          "rot": 90,
          "label": "Armchair 7",
          "attach": {
            "wall": "w6",
            "side": -1
          }
        },
        {
          "id": "oj783ea1",
          "def": "fridge",
          "x": 966.88,
          "y": 97.5,
          "rot": 0,
          "label": "Fridge-freez 7",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o2apddro",
          "def": "kitchen-sink",
          "x": 1058.08,
          "y": 95,
          "rot": 0,
          "label": "Kitchen 7",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ox5or62z",
          "def": "hob",
          "x": 1134.69,
          "y": 91,
          "rot": 0,
          "label": "Hob 7",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oz4uz3xn",
          "def": "dishwasher",
          "x": 1185.92,
          "y": 95,
          "rot": 0,
          "label": "Dishwasher 7",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oj0gu79w",
          "def": "base-cabinet",
          "x": 1239.51,
          "y": 95,
          "rot": 0,
          "label": "Base 7",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "okr72079",
          "def": "bed",
          "x": 275.83,
          "y": 735,
          "rot": 180,
          "label": "Bed 25",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "orfy5nnu",
          "def": "nightstand",
          "x": 372.43,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 49",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "of1ffva8",
          "def": "nightstand",
          "x": 208.93,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 50",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "opc36u20",
          "def": "wardrobe",
          "x": 95,
          "y": 697.96,
          "rot": 270,
          "label": "Wardrobe 25",
          "attach": {
            "wall": "w4",
            "side": -1
          }
        },
        {
          "id": "ox0lrxvl",
          "def": "bed",
          "x": 1235,
          "y": 590.44,
          "rot": 90,
          "label": "Bed 26",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "on2v5cye",
          "def": "nightstand",
          "x": 1315,
          "y": 480.43,
          "rot": 90,
          "label": "Nightstand 51",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ozcnh7xe",
          "def": "nightstand",
          "x": 1315,
          "y": 522.91,
          "rot": 90,
          "label": "Nightstand 52",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "oi7xvdxc",
          "def": "wardrobe",
          "x": 1214.05,
          "y": 805,
          "rot": 180,
          "label": "Wardrobe 26",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ol4wimd7",
          "def": "bed",
          "x": 702.32,
          "y": 165,
          "rot": 0,
          "label": "Bed 27",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oln50smu",
          "def": "nightstand",
          "x": 608.65,
          "y": 85,
          "rot": 0,
          "label": "Nightstand 53",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oul6gp64",
          "def": "nightstand",
          "x": 770.25,
          "y": 85,
          "rot": 0,
          "label": "Nightstand 54",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oimepm4w",
          "def": "wardrobe",
          "x": 861,
          "y": 197.54,
          "rot": 90,
          "label": "Wardrobe 27",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "ox9ed7xm",
          "def": "bed",
          "x": 869.99,
          "y": 735,
          "rot": 180,
          "label": "Bed 28",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "omljby7d",
          "def": "nightstand",
          "x": 954.56,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 55",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "okf5qdn2",
          "def": "nightstand",
          "x": 802.34,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 56",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oevkudk7",
          "def": "wardrobe",
          "x": 739,
          "y": 625.37,
          "rot": 270,
          "label": "Wardrobe 28",
          "attach": {
            "wall": "w9",
            "side": 1
          }
        },
        {
          "id": "ob1y7l5c",
          "def": "wc",
          "x": 641.91,
          "y": 802.5,
          "rot": 180,
          "label": "WC 7",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "okazesgd",
          "def": "basin",
          "x": 579.69,
          "y": 812,
          "rot": 180,
          "label": "Wash 7",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ohtzf5pd",
          "def": "bath",
          "x": 466.5,
          "y": 695.34,
          "rot": 270,
          "label": "Bath 7",
          "attach": {
            "wall": "w8",
            "side": 1
          }
        },
        {
          "id": "o6dj9z0e",
          "def": "sofa",
          "x": 227.1,
          "y": 110,
          "rot": 0,
          "label": "Sofa 8",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oqfu8qqi",
          "def": "tv-unit",
          "x": 384.13,
          "y": 85,
          "rot": 0,
          "label": "TV 8",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "onlzfxd2",
          "def": "bookshelf",
          "x": 537,
          "y": 125.89,
          "rot": 90,
          "label": "Bookshelf 8",
          "attach": {
            "wall": "w6",
            "side": -1
          }
        },
        {
          "id": "orha68c5",
          "def": "armchair",
          "x": 509.5,
          "y": 202.42,
          "rot": 90,
          "label": "Armchair 8",
          "attach": {
            "wall": "w6",
            "side": -1
          }
        },
        {
          "id": "oybpwtf3",
          "def": "fridge",
          "x": 966.88,
          "y": 97.5,
          "rot": 0,
          "label": "Fridge-freez 8",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o2ttmm59",
          "def": "kitchen-sink",
          "x": 1058.08,
          "y": 95,
          "rot": 0,
          "label": "Kitchen 8",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ocl3qvet",
          "def": "hob",
          "x": 1134.69,
          "y": 91,
          "rot": 0,
          "label": "Hob 8",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ochzv5mk",
          "def": "dishwasher",
          "x": 1185.92,
          "y": 95,
          "rot": 0,
          "label": "Dishwasher 8",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o868nn0h",
          "def": "base-cabinet",
          "x": 1239.51,
          "y": 95,
          "rot": 0,
          "label": "Base 8",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ox38rr9v",
          "def": "bed",
          "x": 275.83,
          "y": 735,
          "rot": 180,
          "label": "Bed 29",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oi06g4jx",
          "def": "nightstand",
          "x": 372.43,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 57",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oequ8dlq",
          "def": "nightstand",
          "x": 208.93,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 58",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o5jask7x",
          "def": "wardrobe",
          "x": 95,
          "y": 697.96,
          "rot": 270,
          "label": "Wardrobe 29",
          "attach": {
            "wall": "w4",
            "side": -1
          }
        },
        {
          "id": "ol1csofc",
          "def": "bed",
          "x": 1235,
          "y": 590.44,
          "rot": 90,
          "label": "Bed 30",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "o8l6ol9y",
          "def": "nightstand",
          "x": 1315,
          "y": 480.43,
          "rot": 90,
          "label": "Nightstand 59",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ogtwyg2f",
          "def": "nightstand",
          "x": 1315,
          "y": 522.91,
          "rot": 90,
          "label": "Nightstand 60",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "o1k4cp2g",
          "def": "wardrobe",
          "x": 1214.05,
          "y": 805,
          "rot": 180,
          "label": "Wardrobe 30",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ocosod55",
          "def": "bed",
          "x": 702.32,
          "y": 165,
          "rot": 0,
          "label": "Bed 31",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o5t5v45v",
          "def": "nightstand",
          "x": 608.65,
          "y": 85,
          "rot": 0,
          "label": "Nightstand 61",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oyos75u5",
          "def": "nightstand",
          "x": 770.25,
          "y": 85,
          "rot": 0,
          "label": "Nightstand 62",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o80ue44n",
          "def": "wardrobe",
          "x": 861,
          "y": 197.54,
          "rot": 90,
          "label": "Wardrobe 31",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "odnw5abo",
          "def": "bed",
          "x": 869.99,
          "y": 735,
          "rot": 180,
          "label": "Bed 32",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o53y3aff",
          "def": "nightstand",
          "x": 954.56,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 63",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oxs8j2mg",
          "def": "nightstand",
          "x": 802.34,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 64",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ok5xprp2",
          "def": "wardrobe",
          "x": 739,
          "y": 625.37,
          "rot": 270,
          "label": "Wardrobe 32",
          "attach": {
            "wall": "w9",
            "side": 1
          }
        },
        {
          "id": "obdy5gvv",
          "def": "wc",
          "x": 641.91,
          "y": 802.5,
          "rot": 180,
          "label": "WC 8",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oi3v4748",
          "def": "basin",
          "x": 579.69,
          "y": 812,
          "rot": 180,
          "label": "Wash 8",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "of6aaja1",
          "def": "bath",
          "x": 466.5,
          "y": 695.34,
          "rot": 270,
          "label": "Bath 8",
          "attach": {
            "wall": "w8",
            "side": 1
          }
        },
        {
          "id": "ojm9o7hx",
          "def": "sofa",
          "x": 227.1,
          "y": 110,
          "rot": 0,
          "label": "Sofa 9",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oov18oy0",
          "def": "tv-unit",
          "x": 384.13,
          "y": 85,
          "rot": 0,
          "label": "TV 9",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o74vfxyv",
          "def": "bookshelf",
          "x": 537,
          "y": 125.89,
          "rot": 90,
          "label": "Bookshelf 9",
          "attach": {
            "wall": "w6",
            "side": -1
          }
        },
        {
          "id": "ovjcnhzs",
          "def": "armchair",
          "x": 509.5,
          "y": 202.42,
          "rot": 90,
          "label": "Armchair 9",
          "attach": {
            "wall": "w6",
            "side": -1
          }
        },
        {
          "id": "oxj7oojm",
          "def": "fridge",
          "x": 966.88,
          "y": 97.5,
          "rot": 0,
          "label": "Fridge-freez 9",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "owpj4hqv",
          "def": "kitchen-sink",
          "x": 1058.08,
          "y": 95,
          "rot": 0,
          "label": "Kitchen 9",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o70x95e4",
          "def": "hob",
          "x": 1134.69,
          "y": 91,
          "rot": 0,
          "label": "Hob 9",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oxo09jjf",
          "def": "dishwasher",
          "x": 1185.92,
          "y": 95,
          "rot": 0,
          "label": "Dishwasher 9",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "odab32ye",
          "def": "base-cabinet",
          "x": 1239.51,
          "y": 95,
          "rot": 0,
          "label": "Base 9",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o27v72gw",
          "def": "bed",
          "x": 275.83,
          "y": 735,
          "rot": 180,
          "label": "Bed 33",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ognijyx4",
          "def": "nightstand",
          "x": 372.43,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 65",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "opqhidsz",
          "def": "nightstand",
          "x": 208.93,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 66",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oz1dkc0h",
          "def": "wardrobe",
          "x": 95,
          "y": 697.96,
          "rot": 270,
          "label": "Wardrobe 33",
          "attach": {
            "wall": "w4",
            "side": -1
          }
        },
        {
          "id": "ozmdrqoj",
          "def": "bed",
          "x": 1235,
          "y": 590.44,
          "rot": 90,
          "label": "Bed 34",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ot4t4ihw",
          "def": "nightstand",
          "x": 1315,
          "y": 480.43,
          "rot": 90,
          "label": "Nightstand 67",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "outl8pkv",
          "def": "nightstand",
          "x": 1315,
          "y": 522.91,
          "rot": 90,
          "label": "Nightstand 68",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "oouw76ak",
          "def": "wardrobe",
          "x": 1214.05,
          "y": 805,
          "rot": 180,
          "label": "Wardrobe 34",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oz8fsfwc",
          "def": "bed",
          "x": 702.32,
          "y": 165,
          "rot": 0,
          "label": "Bed 35",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o30mvgc2",
          "def": "nightstand",
          "x": 608.65,
          "y": 85,
          "rot": 0,
          "label": "Nightstand 69",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ovwqripi",
          "def": "nightstand",
          "x": 770.25,
          "y": 85,
          "rot": 0,
          "label": "Nightstand 70",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oaq4hb5f",
          "def": "wardrobe",
          "x": 861,
          "y": 197.54,
          "rot": 90,
          "label": "Wardrobe 35",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "omzggjpb",
          "def": "bed",
          "x": 869.99,
          "y": 735,
          "rot": 180,
          "label": "Bed 36",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o9xrnbex",
          "def": "nightstand",
          "x": 954.56,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 71",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ofs121fi",
          "def": "nightstand",
          "x": 802.34,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 72",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oxn3nqvr",
          "def": "wardrobe",
          "x": 739,
          "y": 625.37,
          "rot": 270,
          "label": "Wardrobe 36",
          "attach": {
            "wall": "w9",
            "side": 1
          }
        },
        {
          "id": "ojks8f2y",
          "def": "wc",
          "x": 641.91,
          "y": 802.5,
          "rot": 180,
          "label": "WC 9",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o5ph39qg",
          "def": "basin",
          "x": 579.69,
          "y": 812,
          "rot": 180,
          "label": "Wash 9",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o1gwftf8",
          "def": "bath",
          "x": 466.5,
          "y": 695.34,
          "rot": 270,
          "label": "Bath 9",
          "attach": {
            "wall": "w8",
            "side": 1
          }
        },
        {
          "id": "o5eygxpn",
          "def": "sofa",
          "x": 227.1,
          "y": 110,
          "rot": 0,
          "label": "Sofa 10",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oekj44s3",
          "def": "tv-unit",
          "x": 384.13,
          "y": 85,
          "rot": 0,
          "label": "TV 10",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o3q6vx46",
          "def": "bookshelf",
          "x": 537,
          "y": 125.89,
          "rot": 90,
          "label": "Bookshelf 10",
          "attach": {
            "wall": "w6",
            "side": -1
          }
        },
        {
          "id": "oe1ine99",
          "def": "armchair",
          "x": 509.5,
          "y": 202.42,
          "rot": 90,
          "label": "Armchair 10",
          "attach": {
            "wall": "w6",
            "side": -1
          }
        },
        {
          "id": "oztsf6pz",
          "def": "fridge",
          "x": 966.88,
          "y": 97.5,
          "rot": 0,
          "label": "Fridge-freez 10",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o2a87i4d",
          "def": "kitchen-sink",
          "x": 1058.08,
          "y": 95,
          "rot": 0,
          "label": "Kitchen 10",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ofpi838u",
          "def": "hob",
          "x": 1134.69,
          "y": 91,
          "rot": 0,
          "label": "Hob 10",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ogdtepl2",
          "def": "dishwasher",
          "x": 1185.92,
          "y": 95,
          "rot": 0,
          "label": "Dishwasher 10",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o1tj9zkd",
          "def": "base-cabinet",
          "x": 1239.51,
          "y": 95,
          "rot": 0,
          "label": "Base 10",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "osnvxwj5",
          "def": "bed",
          "x": 275.83,
          "y": 735,
          "rot": 180,
          "label": "Bed 37",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oj74t068",
          "def": "nightstand",
          "x": 372.43,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 73",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ot1m870e",
          "def": "nightstand",
          "x": 208.93,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 74",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o8viqfkm",
          "def": "wardrobe",
          "x": 95,
          "y": 697.96,
          "rot": 270,
          "label": "Wardrobe 37",
          "attach": {
            "wall": "w4",
            "side": -1
          }
        },
        {
          "id": "olat3j76",
          "def": "bed",
          "x": 1235,
          "y": 590.44,
          "rot": 90,
          "label": "Bed 38",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "o4qkshrx",
          "def": "nightstand",
          "x": 1315,
          "y": 480.43,
          "rot": 90,
          "label": "Nightstand 75",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ouw349ac",
          "def": "nightstand",
          "x": 1315,
          "y": 522.91,
          "rot": 90,
          "label": "Nightstand 76",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "ohb3tgtp",
          "def": "wardrobe",
          "x": 1214.05,
          "y": 805,
          "rot": 180,
          "label": "Wardrobe 38",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o5besh1c",
          "def": "bed",
          "x": 702.32,
          "y": 165,
          "rot": 0,
          "label": "Bed 39",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "op977ie6",
          "def": "nightstand",
          "x": 608.65,
          "y": 85,
          "rot": 0,
          "label": "Nightstand 77",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oi1ebcza",
          "def": "nightstand",
          "x": 770.25,
          "y": 85,
          "rot": 0,
          "label": "Nightstand 78",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "okgb5j5k",
          "def": "wardrobe",
          "x": 861,
          "y": 197.54,
          "rot": 90,
          "label": "Wardrobe 39",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "o96x21sr",
          "def": "bed",
          "x": 869.99,
          "y": 735,
          "rot": 180,
          "label": "Bed 40",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "opedx6kj",
          "def": "nightstand",
          "x": 954.56,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 79",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ov94c5vy",
          "def": "nightstand",
          "x": 802.34,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 80",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oo6qvhvk",
          "def": "wardrobe",
          "x": 739,
          "y": 625.37,
          "rot": 270,
          "label": "Wardrobe 40",
          "attach": {
            "wall": "w9",
            "side": 1
          }
        },
        {
          "id": "o6yfzcxr",
          "def": "wc",
          "x": 641.91,
          "y": 802.5,
          "rot": 180,
          "label": "WC 10",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ovmx9a4j",
          "def": "basin",
          "x": 579.69,
          "y": 812,
          "rot": 180,
          "label": "Wash 10",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ol3igyva",
          "def": "bath",
          "x": 466.5,
          "y": 695.34,
          "rot": 270,
          "label": "Bath 10",
          "attach": {
            "wall": "w8",
            "side": 1
          }
        },
        {
          "id": "optvfzmv",
          "def": "sofa",
          "x": 227.1,
          "y": 110,
          "rot": 0,
          "label": "Sofa 11",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "odff1gpk",
          "def": "tv-unit",
          "x": 384.13,
          "y": 85,
          "rot": 0,
          "label": "TV 11",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "of3rup1r",
          "def": "bookshelf",
          "x": 537,
          "y": 125.89,
          "rot": 90,
          "label": "Bookshelf 11",
          "attach": {
            "wall": "w6",
            "side": -1
          }
        },
        {
          "id": "okg529hw",
          "def": "armchair",
          "x": 509.5,
          "y": 202.42,
          "rot": 90,
          "label": "Armchair 11",
          "attach": {
            "wall": "w6",
            "side": -1
          }
        },
        {
          "id": "ojebcf2v",
          "def": "fridge",
          "x": 966.88,
          "y": 97.5,
          "rot": 0,
          "label": "Fridge-freez 11",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o4qhx96y",
          "def": "kitchen-sink",
          "x": 1058.08,
          "y": 95,
          "rot": 0,
          "label": "Kitchen 11",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "oswx505l",
          "def": "hob",
          "x": 1134.69,
          "y": 91,
          "rot": 0,
          "label": "Hob 11",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o1zz2j7u",
          "def": "dishwasher",
          "x": 1185.92,
          "y": 95,
          "rot": 0,
          "label": "Dishwasher 11",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "o42w1xou",
          "def": "base-cabinet",
          "x": 1239.51,
          "y": 95,
          "rot": 0,
          "label": "Base 11",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "os0klewz",
          "def": "bed",
          "x": 275.83,
          "y": 735,
          "rot": 180,
          "label": "Bed 41",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "opj9wc6t",
          "def": "nightstand",
          "x": 372.43,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 81",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o6yq97s6",
          "def": "nightstand",
          "x": 208.93,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 82",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o1y83lzk",
          "def": "wardrobe",
          "x": 95,
          "y": 697.96,
          "rot": 270,
          "label": "Wardrobe 41",
          "attach": {
            "wall": "w4",
            "side": -1
          }
        },
        {
          "id": "o8ml9h1h",
          "def": "bed",
          "x": 1235,
          "y": 590.44,
          "rot": 90,
          "label": "Bed 42",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "otqddyqd",
          "def": "nightstand",
          "x": 1315,
          "y": 480.43,
          "rot": 90,
          "label": "Nightstand 83",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "oeonb4oi",
          "def": "nightstand",
          "x": 1315,
          "y": 522.91,
          "rot": 90,
          "label": "Nightstand 84",
          "attach": {
            "wall": "w2",
            "side": -1
          }
        },
        {
          "id": "o92s4r7r",
          "def": "wardrobe",
          "x": 1214.05,
          "y": 805,
          "rot": 180,
          "label": "Wardrobe 42",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o1le2jql",
          "def": "bed",
          "x": 702.32,
          "y": 165,
          "rot": 0,
          "label": "Bed 43",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "onlv1wej",
          "def": "nightstand",
          "x": 608.65,
          "y": 85,
          "rot": 0,
          "label": "Nightstand 85",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ok0uggsy",
          "def": "nightstand",
          "x": 770.25,
          "y": 85,
          "rot": 0,
          "label": "Nightstand 86",
          "attach": {
            "wall": "w1",
            "side": -1
          }
        },
        {
          "id": "ochxe5t0",
          "def": "wardrobe",
          "x": 861,
          "y": 197.54,
          "rot": 90,
          "label": "Wardrobe 43",
          "attach": {
            "wall": "w7",
            "side": -1
          }
        },
        {
          "id": "oqwr3evm",
          "def": "bed",
          "x": 869.99,
          "y": 735,
          "rot": 180,
          "label": "Bed 44",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "oea1r7lu",
          "def": "nightstand",
          "x": 954.56,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 87",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o6nw67a1",
          "def": "nightstand",
          "x": 802.34,
          "y": 815,
          "rot": 180,
          "label": "Nightstand 88",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o3wbqy9f",
          "def": "wardrobe",
          "x": 739,
          "y": 625.37,
          "rot": 270,
          "label": "Wardrobe 44",
          "attach": {
            "wall": "w9",
            "side": 1
          }
        },
        {
          "id": "oq4ef0a3",
          "def": "wc",
          "x": 641.91,
          "y": 802.5,
          "rot": 180,
          "label": "WC 11",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "o19rttq2",
          "def": "basin",
          "x": 579.69,
          "y": 812,
          "rot": 180,
          "label": "Wash 11",
          "attach": {
            "wall": "w3",
            "side": -1
          }
        },
        {
          "id": "ooxjoge5",
          "def": "bath",
          "x": 466.5,
          "y": 695.34,
          "rot": 270,
          "label": "Bath 11",
          "attach": {
            "wall": "w8",
            "side": 1
          }
        }
      ],
      "zones": [
        {
          "id": "zn03s7ej",
          "kind": "heat-water",
          "name": "Living room floor heating",
          "nodes": [
            {
              "x": 101,
              "y": 89
            },
            {
              "x": 515,
              "y": 89
            },
            {
              "x": 515,
              "y": 396
            },
            {
              "x": 400,
              "y": 396
            },
            {
              "x": 101,
              "y": 396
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
          "id": "zdtzghrz",
          "kind": "heat-film",
          "name": "Hall floor heating",
          "nodes": [
            {
              "x": 675,
              "y": 808
            },
            {
              "x": 445,
              "y": 808
            },
            {
              "x": 445,
              "y": 467
            },
            {
              "x": 561,
              "y": 467
            },
            {
              "x": 675,
              "y": 467
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "pcyblh07"
        },
        {
          "id": "z5wittof",
          "kind": "heat-film",
          "name": "Hall floor heating",
          "nodes": [
            {
              "x": 675,
              "y": 808
            },
            {
              "x": 445,
              "y": 808
            },
            {
              "x": 445,
              "y": 467
            },
            {
              "x": 561,
              "y": 467
            },
            {
              "x": 675,
              "y": 467
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "pp1ws6nh"
        },
        {
          "id": "z6ocpgo0",
          "kind": "heat-film",
          "name": "Hall floor heating",
          "nodes": [
            {
              "x": 675,
              "y": 808
            },
            {
              "x": 445,
              "y": 808
            },
            {
              "x": 445,
              "y": 467
            },
            {
              "x": 561,
              "y": 467
            },
            {
              "x": 675,
              "y": 467
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "pqt7963y"
        },
        {
          "id": "z3a04ksq",
          "kind": "heat-film",
          "name": "Hall floor heating",
          "nodes": [
            {
              "x": 675,
              "y": 808
            },
            {
              "x": 445,
              "y": 808
            },
            {
              "x": 445,
              "y": 467
            },
            {
              "x": 561,
              "y": 467
            },
            {
              "x": 675,
              "y": 467
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "p358l094"
        },
        {
          "id": "z9aaok2u",
          "kind": "heat-film",
          "name": "Hall floor heating",
          "nodes": [
            {
              "x": 675,
              "y": 808
            },
            {
              "x": 445,
              "y": 808
            },
            {
              "x": 445,
              "y": 467
            },
            {
              "x": 561,
              "y": 467
            },
            {
              "x": 675,
              "y": 467
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "putm0d1s"
        },
        {
          "id": "zhc49rrs",
          "kind": "heat-film",
          "name": "Hall floor heating",
          "nodes": [
            {
              "x": 675,
              "y": 808
            },
            {
              "x": 445,
              "y": 808
            },
            {
              "x": 445,
              "y": 467
            },
            {
              "x": 561,
              "y": 467
            },
            {
              "x": 675,
              "y": 467
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "pm14jfd5"
        },
        {
          "id": "ziishrby",
          "kind": "heat-film",
          "name": "Hall floor heating",
          "nodes": [
            {
              "x": 675,
              "y": 808
            },
            {
              "x": 445,
              "y": 808
            },
            {
              "x": 445,
              "y": 467
            },
            {
              "x": 561,
              "y": 467
            },
            {
              "x": 675,
              "y": 467
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "pswm6c9o"
        },
        {
          "id": "za8d3hpu",
          "kind": "heat-film",
          "name": "Hall floor heating",
          "nodes": [
            {
              "x": 675,
              "y": 808
            },
            {
              "x": 445,
              "y": 808
            },
            {
              "x": 445,
              "y": 467
            },
            {
              "x": 561,
              "y": 467
            },
            {
              "x": 675,
              "y": 467
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "pqioelqn"
        },
        {
          "id": "zwbjxepk",
          "kind": "heat-film",
          "name": "Hall floor heating",
          "nodes": [
            {
              "x": 675,
              "y": 808
            },
            {
              "x": 445,
              "y": 808
            },
            {
              "x": 445,
              "y": 467
            },
            {
              "x": 561,
              "y": 467
            },
            {
              "x": 675,
              "y": 467
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "pe4fz41c"
        },
        {
          "id": "zoukc6d1",
          "kind": "heat-film",
          "name": "Hall floor heating",
          "nodes": [
            {
              "x": 675,
              "y": 808
            },
            {
              "x": 445,
              "y": 808
            },
            {
              "x": 445,
              "y": 467
            },
            {
              "x": 561,
              "y": 467
            },
            {
              "x": 675,
              "y": 467
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "p6zcfffv"
        },
        {
          "id": "zhf6cllq",
          "kind": "heat-film",
          "name": "Hall floor heating",
          "nodes": [
            {
              "x": 675,
              "y": 808
            },
            {
              "x": 445,
              "y": 808
            },
            {
              "x": 445,
              "y": 467
            },
            {
              "x": 561,
              "y": 467
            },
            {
              "x": 675,
              "y": 467
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "p6p3jqh4"
        }
      ],
      "plumbing": {
        "fixtures": [
          {
            "id": "x4rw0ygc",
            "kind": "faucet",
            "appliance": "shower",
            "x": 735,
            "y": 475,
            "label": "SH1"
          },
          {
            "id": "x74uqbtc",
            "kind": "siphon",
            "appliance": "shower",
            "x": 735,
            "y": 511,
            "label": "SH1"
          },
          {
            "id": "xzyzqikk",
            "kind": "faucet",
            "appliance": "basin",
            "x": 820,
            "y": 475,
            "label": "WB1"
          },
          {
            "id": "xaagh7mq",
            "kind": "siphon",
            "appliance": "basin",
            "x": 820,
            "y": 511,
            "label": "WB1"
          },
          {
            "id": "xxnjzoz0",
            "kind": "valve",
            "appliance": "wc",
            "x": 895,
            "y": 475,
            "label": "WC1"
          },
          {
            "id": "x7z1885l",
            "kind": "siphon",
            "appliance": "wc",
            "x": 895,
            "y": 511,
            "label": "WC1"
          },
          {
            "id": "x4qw2pox",
            "kind": "faucet",
            "appliance": "kitchen-sink",
            "x": 620,
            "y": 395,
            "label": "KS1"
          },
          {
            "id": "xwp4quis",
            "kind": "siphon",
            "appliance": "kitchen-sink",
            "x": 620,
            "y": 431,
            "label": "KS1"
          },
          {
            "id": "xhn45wi0",
            "kind": "valve",
            "appliance": "dishwasher",
            "x": 680,
            "y": 395,
            "label": "DW1"
          },
          {
            "id": "x25ki2y7",
            "kind": "siphon",
            "appliance": "dishwasher",
            "x": 680,
            "y": 431,
            "label": "DW1"
          },
          {
            "id": "xdmlrhq3",
            "kind": "valve",
            "appliance": "washer",
            "x": 780,
            "y": 740,
            "label": "WM1"
          },
          {
            "id": "xwluda65",
            "kind": "siphon",
            "appliance": "washer",
            "x": 780,
            "y": 776,
            "label": "WM1"
          },
          {
            "id": "xrnlamwf",
            "kind": "faucet",
            "appliance": "tap",
            "x": 900,
            "y": 825,
            "label": "OT1",
            "hot": false
          },
          {
            "id": "xb500gic",
            "kind": "faucet",
            "appliance": "water-heater",
            "x": 1040,
            "y": 700,
            "label": "WH1"
          }
        ],
        "nodes": [
          {
            "id": "nmjwvc75",
            "kind": "junction",
            "service": "cold",
            "x": 725.2,
            "y": 560
          },
          {
            "id": "nn9guufn",
            "kind": "junction",
            "service": "cold",
            "x": 810.2,
            "y": 560
          },
          {
            "id": "njtjb3tp",
            "kind": "junction",
            "service": "cold",
            "x": 885.2,
            "y": 560
          },
          {
            "id": "ny8mgkpr",
            "kind": "junction",
            "service": "cold",
            "x": 670.2,
            "y": 560
          },
          {
            "id": "n80ffa2n",
            "kind": "junction",
            "service": "cold",
            "x": 770.2,
            "y": 560
          },
          {
            "id": "nn19pfbu",
            "kind": "junction",
            "service": "cold",
            "x": 890.2,
            "y": 560
          },
          {
            "id": "nmn9y03s",
            "kind": "junction",
            "service": "cold",
            "x": 953.16,
            "y": 560
          },
          {
            "id": "n5tpjnu9",
            "kind": "junction",
            "service": "hot",
            "x": 744.8,
            "y": 540
          },
          {
            "id": "neabsdzm",
            "kind": "junction",
            "service": "hot",
            "x": 829.8,
            "y": 540
          },
          {
            "id": "ndyh57jy",
            "kind": "exit",
            "service": "waste",
            "x": 975,
            "y": 505,
            "label": "Sewer exit",
            "dn": 110
          },
          {
            "id": "n6zrsgtq",
            "kind": "junction",
            "service": "waste",
            "x": 735,
            "y": 505
          },
          {
            "id": "n2t1lkfe",
            "kind": "junction",
            "service": "waste",
            "x": 820,
            "y": 505
          },
          {
            "id": "nhjk74yf",
            "kind": "junction",
            "service": "waste",
            "x": 895,
            "y": 505
          },
          {
            "id": "njfvuwh5",
            "kind": "junction",
            "service": "waste",
            "x": 680,
            "y": 505
          },
          {
            "id": "nz9wwygk",
            "kind": "junction",
            "service": "waste",
            "x": 780,
            "y": 505
          },
          {
            "id": "nky815jf",
            "kind": "port",
            "service": "heat",
            "x": 204.5,
            "y": 89,
            "label": "Living room floor heating supply",
            "zone": "zn03s7ej",
            "port": "in"
          },
          {
            "id": "n596lj88",
            "kind": "port",
            "service": "heat",
            "x": 411.5,
            "y": 89,
            "label": "Living room floor heating return",
            "zone": "zn03s7ej",
            "port": "out"
          }
        ],
        "pipes": [
          {
            "id": "ppjfj0bjb",
            "service": "cold",
            "material": "pex-al",
            "dn": 26,
            "a": {
              "marker": "pmbqjw0c8"
            },
            "b": {
              "node": "nmn9y03s"
            },
            "route": [
              {
                "k": "w",
                "wall": "w10",
                "p": [
                  [
                    210,
                    1200
                  ],
                  [
                    130,
                    1200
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
                    1000,
                    560
                  ],
                  [
                    950,
                    560
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1000,
                "y": 640
              },
              {
                "x": 1000,
                "y": 560
              }
            ]
          },
          {
            "id": "pp13bqh0e",
            "service": "cold",
            "material": "pex-al",
            "dn": 26,
            "a": {
              "node": "nmjwvc75"
            },
            "b": {
              "node": "ny8mgkpr"
            },
            "route": [
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    130,
                    400
                  ]
                ]
              }
            ]
          },
          {
            "id": "pp5cxu9ze",
            "service": "cold",
            "material": "pex-al",
            "dn": 16,
            "a": {
              "fixture": "x4rw0ygc",
              "service": "cold"
            },
            "b": {
              "node": "nmjwvc75"
            },
            "route": [
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    50,
                    1000
                  ],
                  [
                    130,
                    1000
                  ],
                  [
                    130,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 700,
                "y": 460.3
              },
              {
                "x": 700,
                "y": 560
              }
            ]
          },
          {
            "id": "ppg0lczjn",
            "service": "cold",
            "material": "pex-al",
            "dn": 26,
            "a": {
              "node": "nn9guufn"
            },
            "b": {
              "node": "n80ffa2n"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    810,
                    560
                  ],
                  [
                    770,
                    560
                  ]
                ]
              }
            ]
          },
          {
            "id": "ppf9b35ww",
            "service": "cold",
            "material": "pex-al",
            "dn": 16,
            "a": {
              "fixture": "xzyzqikk",
              "service": "cold"
            },
            "b": {
              "node": "nn9guufn"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    810,
                    460
                  ],
                  [
                    810,
                    560
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 810,
                "y": 460
              },
              {
                "x": 810,
                "y": 560
              }
            ]
          },
          {
            "id": "pp2v0u0q0",
            "service": "cold",
            "material": "pex-al",
            "dn": 26,
            "a": {
              "node": "njtjb3tp"
            },
            "b": {
              "node": "nn9guufn"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    890,
                    560
                  ],
                  [
                    810,
                    560
                  ]
                ]
              }
            ]
          },
          {
            "id": "ppyknwasm",
            "service": "cold",
            "material": "pex-al",
            "dn": 16,
            "a": {
              "fixture": "xxnjzoz0",
              "service": "cold"
            },
            "b": {
              "node": "njtjb3tp"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    890,
                    460
                  ],
                  [
                    890,
                    560
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 890,
                "y": 460
              },
              {
                "x": 890,
                "y": 560
              }
            ]
          },
          {
            "id": "ppcvfywl8",
            "service": "cold",
            "material": "pex-al",
            "dn": 26,
            "a": {
              "node": "ny8mgkpr"
            },
            "b": {
              "fixture": "x4qw2pox",
              "service": "cold"
            },
            "route": [
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    130,
                    400
                  ],
                  [
                    130,
                    600
                  ],
                  [
                    0,
                    600
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    650,
                    600
                  ],
                  [
                    570,
                    600
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 700,
                "y": 560
              },
              {
                "x": 700,
                "y": 430
              },
              {
                "x": 610.2,
                "y": 430
              }
            ]
          },
          {
            "id": "ppwjyp6xe",
            "service": "cold",
            "material": "pex-al",
            "dn": 16,
            "a": {
              "fixture": "xhn45wi0",
              "service": "cold"
            },
            "b": {
              "node": "ny8mgkpr"
            },
            "route": [
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    630,
                    500
                  ],
                  [
                    630,
                    600
                  ],
                  [
                    650,
                    600
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    0,
                    600
                  ],
                  [
                    130,
                    600
                  ],
                  [
                    130,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 685,
                "y": 380.3
              },
              {
                "x": 685,
                "y": 430
              },
              {
                "x": 700,
                "y": 430
              },
              {
                "x": 700,
                "y": 560
              }
            ]
          },
          {
            "id": "pp5bbghmh",
            "service": "cold",
            "material": "pex-al",
            "dn": 26,
            "a": {
              "node": "n80ffa2n"
            },
            "b": {
              "node": "nmjwvc75"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    770,
                    560
                  ],
                  [
                    700,
                    560
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    130,
                    0
                  ],
                  [
                    130,
                    400
                  ]
                ]
              }
            ]
          },
          {
            "id": "ppzgz615n",
            "service": "cold",
            "material": "pex-al",
            "dn": 16,
            "a": {
              "fixture": "xdmlrhq3",
              "service": "cold"
            },
            "b": {
              "node": "n80ffa2n"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    770,
                    730
                  ],
                  [
                    770,
                    560
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 770,
                "y": 730
              },
              {
                "x": 770,
                "y": 560
              }
            ]
          },
          {
            "id": "ppdx1sgcn",
            "service": "cold",
            "material": "pex-al",
            "dn": 26,
            "a": {
              "node": "nn19pfbu"
            },
            "b": {
              "node": "njtjb3tp"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    890,
                    560
                  ]
                ]
              }
            ]
          },
          {
            "id": "pp270cktu",
            "service": "cold",
            "material": "pex-al",
            "dn": 20,
            "a": {
              "fixture": "xrnlamwf",
              "service": "cold"
            },
            "b": {
              "node": "nn19pfbu"
            },
            "route": [
              {
                "k": "w",
                "wall": "w3",
                "p": [
                  [
                    450,
                    600
                  ],
                  [
                    450,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    900,
                    850
                  ],
                  [
                    900,
                    560
                  ],
                  [
                    890,
                    560
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 895,
                "y": 810.3
              },
              {
                "x": 895,
                "y": 845
              },
              {
                "x": 900,
                "y": 850
              },
              {
                "x": 900,
                "y": 560
              }
            ]
          },
          {
            "id": "ppqksc6i2",
            "service": "cold",
            "material": "pex-al",
            "dn": 26,
            "a": {
              "node": "nmn9y03s"
            },
            "b": {
              "node": "nn19pfbu"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    950,
                    560
                  ],
                  [
                    890,
                    560
                  ]
                ]
              }
            ]
          },
          {
            "id": "ppt2bxj23",
            "service": "cold",
            "material": "pex-al",
            "dn": 26,
            "a": {
              "node": "nmn9y03s"
            },
            "b": {
              "fixture": "xb500gic",
              "service": "cold"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    950,
                    560
                  ],
                  [
                    1030,
                    560
                  ],
                  [
                    1030,
                    690
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1030,
                "y": 560
              },
              {
                "x": 1030,
                "y": 690
              }
            ]
          },
          {
            "id": "ppul3wgrs",
            "service": "hot",
            "material": "copper",
            "dn": 22,
            "a": {
              "marker": "pmbqjw0c8"
            },
            "b": {
              "node": "neabsdzm"
            },
            "route": [
              {
                "k": "w",
                "wall": "w10",
                "p": [
                  [
                    210,
                    1500
                  ],
                  [
                    110,
                    1500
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
                    1000,
                    540
                  ],
                  [
                    830,
                    540
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1000,
                "y": 640
              },
              {
                "x": 1000,
                "y": 540
              }
            ]
          },
          {
            "id": "ppwql63fa",
            "service": "hot",
            "material": "copper",
            "dn": 22,
            "a": {
              "node": "n5tpjnu9"
            },
            "b": {
              "fixture": "x4qw2pox",
              "service": "hot"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    740,
                    540
                  ],
                  [
                    740,
                    430
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    680,
                    0
                  ],
                  [
                    570,
                    0
                  ],
                  [
                    570,
                    600
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 740,
                "y": 540
              },
              {
                "x": 740,
                "y": 430
              },
              {
                "x": 629.8,
                "y": 430
              }
            ]
          },
          {
            "id": "ppecj7vib",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "x4rw0ygc",
              "service": "hot"
            },
            "b": {
              "node": "n5tpjnu9"
            },
            "route": [
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    50,
                    1000
                  ],
                  [
                    50,
                    500
                  ],
                  [
                    110,
                    500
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
                    700,
                    540
                  ],
                  [
                    740,
                    540
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 700,
                "y": 460.3
              },
              {
                "x": 700,
                "y": 540
              }
            ]
          },
          {
            "id": "ppmaic9yj",
            "service": "hot",
            "material": "copper",
            "dn": 22,
            "a": {
              "node": "neabsdzm"
            },
            "b": {
              "node": "n5tpjnu9"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    830,
                    540
                  ],
                  [
                    740,
                    540
                  ]
                ]
              }
            ]
          },
          {
            "id": "ppuulewzr",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xzyzqikk",
              "service": "hot"
            },
            "b": {
              "node": "neabsdzm"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    830,
                    460
                  ],
                  [
                    830,
                    540
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 830,
                "y": 460
              },
              {
                "x": 830,
                "y": 540
              }
            ]
          },
          {
            "id": "ppqqzizmb",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "ndyh57jy"
            },
            "b": {
              "node": "nhjk74yf"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    980,
                    510
                  ],
                  [
                    900,
                    510
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 980,
                "y": 505
              },
              {
                "x": 980,
                "y": 510
              },
              {
                "x": 895,
                "y": 510
              }
            ]
          },
          {
            "id": "ppqjlvws3",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "n6zrsgtq"
            },
            "b": {
              "node": "njfvuwh5"
            },
            "route": [
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    80,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 700,
                "y": 505
              },
              {
                "x": 700,
                "y": 510
              },
              {
                "x": 680,
                "y": 510
              }
            ]
          },
          {
            "id": "pp3c7eel9",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "x74uqbtc",
              "service": "waste"
            },
            "b": {
              "node": "n6zrsgtq"
            },
            "route": [
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    80,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 700,
                "y": 526.4
              },
              {
                "x": 700,
                "y": 510
              },
              {
                "x": 735,
                "y": 510
              }
            ]
          },
          {
            "id": "ppnfw9okw",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "n2t1lkfe"
            },
            "b": {
              "node": "nz9wwygk"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    820,
                    510
                  ],
                  [
                    780,
                    510
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 820,
                "y": 510
              },
              {
                "x": 780,
                "y": 510
              }
            ]
          },
          {
            "id": "ppe6o9r45",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "xaagh7mq",
              "service": "waste"
            },
            "b": {
              "node": "n2t1lkfe"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    820,
                    530
                  ],
                  [
                    820,
                    510
                  ]
                ]
              }
            ]
          },
          {
            "id": "ppxmxqq9z",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "nhjk74yf"
            },
            "b": {
              "node": "n2t1lkfe"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    900,
                    510
                  ],
                  [
                    820,
                    510
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 900,
                "y": 505
              },
              {
                "x": 900,
                "y": 510
              },
              {
                "x": 820,
                "y": 510
              }
            ]
          },
          {
            "id": "pp98vov8c",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "fixture": "x7z1885l",
              "service": "waste"
            },
            "b": {
              "node": "nhjk74yf"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    900,
                    530
                  ],
                  [
                    900,
                    510
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 900,
                "y": 526.4
              },
              {
                "x": 900,
                "y": 510
              },
              {
                "x": 895,
                "y": 510
              }
            ]
          },
          {
            "id": "ppugxd4d6",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "njfvuwh5"
            },
            "b": {
              "fixture": "xwp4quis",
              "service": "waste"
            },
            "route": [
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    80,
                    100
                  ],
                  [
                    40,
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
                "wall": "w5",
                "p": [
                  [
                    650,
                    500
                  ],
                  [
                    570,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 700,
                "y": 505
              },
              {
                "x": 700,
                "y": 430
              },
              {
                "x": 620,
                "y": 430
              }
            ]
          },
          {
            "id": "ppdxumsgh",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "x25ki2y7",
              "service": "waste"
            },
            "b": {
              "node": "njfvuwh5"
            },
            "route": [
              {
                "k": "w",
                "wall": "w5",
                "p": [
                  [
                    630,
                    400
                  ],
                  [
                    650,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    0,
                    400
                  ],
                  [
                    50,
                    400
                  ],
                  [
                    80,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 685,
                "y": 446.4
              },
              {
                "x": 685,
                "y": 430
              },
              {
                "x": 700,
                "y": 430
              },
              {
                "x": 700,
                "y": 510
              },
              {
                "x": 680,
                "y": 510
              }
            ]
          },
          {
            "id": "pp2lkjh11",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "nz9wwygk"
            },
            "b": {
              "node": "n6zrsgtq"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    780,
                    510
                  ],
                  [
                    700,
                    510
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w9",
                "p": [
                  [
                    80,
                    0
                  ],
                  [
                    80,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 780,
                "y": 510
              },
              {
                "x": 735,
                "y": 510
              }
            ]
          },
          {
            "id": "ppcx99xog",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xwluda65",
              "service": "waste"
            },
            "b": {
              "node": "nz9wwygk"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    780,
                    790
                  ],
                  [
                    780,
                    510
                  ]
                ]
              }
            ]
          },
          {
            "id": "pp15jerpw",
            "service": "hot",
            "material": "copper",
            "dn": 22,
            "a": {
              "marker": "pmbqjw0c8"
            },
            "b": {
              "fixture": "xb500gic",
              "service": "hot"
            },
            "route": [
              {
                "k": "w",
                "wall": "w10",
                "p": [
                  [
                    210,
                    1500
                  ],
                  [
                    260,
                    1500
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
                    1000,
                    690
                  ],
                  [
                    1050,
                    690
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1000,
                "y": 640
              },
              {
                "x": 1000,
                "y": 690
              },
              {
                "x": 1050,
                "y": 690
              }
            ]
          },
          {
            "id": "ppy8p700o",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nky815jf"
            },
            "b": {
              "marker": "pmbqjw0c8"
            },
            "label": "Supply",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    200,
                    90
                  ],
                  [
                    200,
                    80
                  ],
                  [
                    860,
                    80
                  ],
                  [
                    860,
                    640
                  ],
                  [
                    1000,
                    640
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w10",
                "p": [
                  [
                    210,
                    0
                  ],
                  [
                    210,
                    1100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 200,
                "y": 90
              },
              {
                "x": 200,
                "y": 80
              },
              {
                "x": 860,
                "y": 80
              },
              {
                "x": 860,
                "y": 640
              },
              {
                "x": 975,
                "y": 640
              }
            ]
          },
          {
            "id": "ppcu6axi6",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n596lj88"
            },
            "b": {
              "marker": "pmbqjw0c8"
            },
            "label": "Return",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    410,
                    90
                  ],
                  [
                    410,
                    80
                  ],
                  [
                    860,
                    80
                  ],
                  [
                    860,
                    640
                  ],
                  [
                    1000,
                    640
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w10",
                "p": [
                  [
                    210,
                    0
                  ],
                  [
                    210,
                    1100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 410,
                "y": 90
              },
              {
                "x": 410,
                "y": 80
              },
              {
                "x": 860,
                "y": 80
              },
              {
                "x": 860,
                "y": 640
              },
              {
                "x": 975,
                "y": 640
              }
            ]
          }
        ],
        "markers": [
          {
            "id": "pmbqjw0c8",
            "panelId": "wpovusk90",
            "x": 975,
            "y": 640
          }
        ]
      }
    },
    {
      "id": "fimqoubp",
      "name": "First floor",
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
      "w": 1400,
      "h": 900,
      "pxPerM": 100,
      "points": [
        {
          "id": "peg2xjqy",
          "kind": "light",
          "x": 300,
          "y": 240,
          "label": "L1",
          "watts": 60,
          "layer": "ceiling"
        },
        {
          "id": "p7qxcjgn",
          "kind": "light",
          "x": 950,
          "y": 240,
          "label": "L2",
          "watts": 60,
          "layer": "ceiling"
        },
        {
          "id": "paxc1n8p",
          "kind": "light",
          "x": 560,
          "y": 640,
          "label": "L3",
          "watts": 60,
          "layer": "ceiling"
        },
        {
          "id": "pb5c6wji",
          "kind": "light",
          "x": 1170,
          "y": 640,
          "label": "L4",
          "watts": 60,
          "layer": "ceiling"
        },
        {
          "id": "p5xwnd96",
          "kind": "socket",
          "x": 63,
          "y": 300,
          "label": "S1",
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "pp27q5uk",
          "kind": "socket",
          "x": 554,
          "y": 300,
          "label": "S2",
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "pvxisrnh",
          "kind": "socket",
          "x": 700,
          "y": 63,
          "label": "S3",
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "pvxcs97f",
          "kind": "socket",
          "x": 1338,
          "y": 560,
          "label": "S4",
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "pggqkhgt",
          "kind": "socket",
          "x": 1008,
          "y": 700,
          "label": "S5",
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "pssbvz9h",
          "kind": "socket",
          "x": 420,
          "y": 838,
          "label": "S6",
          "watts": 150,
          "layer": "walls"
        },
        {
          "id": "px7ikic1",
          "kind": "switch",
          "x": 554,
          "y": 100,
          "label": "SW1",
          "watts": 0,
          "layer": "walls",
          "note": "Momentary switch, controls the lighting of the Room 1 through an impulse relay"
        },
        {
          "id": "p8jayh1e",
          "kind": "switch",
          "x": 740,
          "y": 423,
          "label": "SW2",
          "watts": 0,
          "layer": "walls",
          "note": "Momentary switch, controls the lighting of the Room 2 through an impulse relay"
        },
        {
          "id": "purwilco",
          "kind": "switch",
          "x": 340,
          "y": 438,
          "label": "SW3",
          "watts": 0,
          "layer": "walls",
          "note": "Momentary switch, controls the lighting of the Room 3 through an impulse relay"
        },
        {
          "id": "psx4a71v",
          "kind": "switch",
          "x": 1008,
          "y": 580,
          "label": "SW4",
          "watts": 0,
          "layer": "walls",
          "note": "Momentary switch, controls the lighting of the Room 4 through an impulse relay"
        },
        {
          "id": "pxpsd2u4",
          "kind": "combo",
          "x": 1338,
          "y": 467,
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
          "zone": "zodn9do1"
        },
        {
          "id": "pe9k1otk",
          "kind": "combo",
          "x": 1338,
          "y": 467,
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
          "zone": "zy8e7kd7"
        },
        {
          "id": "p7z2f318",
          "kind": "combo",
          "x": 1338,
          "y": 467,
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
          "zone": "zrkwy3cs"
        },
        {
          "id": "ppnyx9dm",
          "kind": "combo",
          "x": 1338,
          "y": 467,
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
          "zone": "zoqxxglp"
        },
        {
          "id": "p74f984p",
          "kind": "combo",
          "x": 1338,
          "y": 467,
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
          "zone": "zdk0rrho"
        },
        {
          "id": "p7ku2fdi",
          "kind": "combo",
          "x": 1338,
          "y": 467,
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
          "zone": "z61pncxg"
        },
        {
          "id": "pqdqbr54",
          "kind": "combo",
          "x": 1338,
          "y": 467,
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
          "zone": "znr37yiv"
        },
        {
          "id": "p3a92msg",
          "kind": "combo",
          "x": 1338,
          "y": 467,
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
          "zone": "zcirgfq9"
        },
        {
          "id": "p0jf83q6",
          "kind": "combo",
          "x": 1338,
          "y": 467,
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
          "zone": "z5o2z1pu"
        },
        {
          "id": "pfcfqflz",
          "kind": "combo",
          "x": 1338,
          "y": 467,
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
          "zone": "z197kcy8"
        },
        {
          "id": "p2e55th7",
          "kind": "combo",
          "x": 1338,
          "y": 467,
          "label": "TH11",
          "layer": "walls",
          "watts": 5,
          "combo": {
            "power": 1,
            "network": 0
          },
          "heightMm": 1500,
          "zone": "zmbtq71o"
        }
      ],
      "panels": [
        {
          "id": "m2cznm57",
          "panelId": "pmhjjvxp",
          "x": 470,
          "y": 447.5
        }
      ],
      "circuits": [
        {
          "id": "ciz25htd",
          "name": "Bedroom sockets",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p5xwnd96"
            },
            {
              "x": 55,
              "y": 295
            },
            {
              "x": 60,
              "y": 300
            },
            {
              "x": 560,
              "y": 300
            },
            {
              "x": 561,
              "y": 295
            },
            {
              "x": 561,
              "y": 305
            },
            {
              "point": "pp27q5uk"
            },
            {
              "x": 561,
              "y": 305
            },
            {
              "x": 561,
              "y": 225
            },
            {
              "x": 560,
              "y": 230
            },
            {
              "x": 570,
              "y": 230
            },
            {
              "x": 570,
              "y": 100
            },
            {
              "x": 560,
              "y": 100
            },
            {
              "x": 561,
              "y": 95
            },
            {
              "x": 561,
              "y": 55
            },
            {
              "x": 561,
              "y": 55
            },
            {
              "x": 705,
              "y": 55
            },
            {
              "point": "pvxisrnh"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 561,
              "y": 305
            },
            {
              "x": 561,
              "y": 430
            },
            {
              "x": 561,
              "y": 430
            },
            {
              "x": 485,
              "y": 430
            }
          ],
          "panel": "m2cznm57",
          "entry": "bottom",
          "entryAuto": true,
          "feed": "pp27q5uk",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wm4k7qve",
                "p": [
                  [
                    550,
                    300
                  ],
                  [
                    550,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    60,
                    300
                  ],
                  [
                    560,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "waezev50",
                "p": [
                  [
                    240,
                    0
                  ],
                  [
                    240,
                    300
                  ],
                  [
                    250,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "waezev50",
                "p": [
                  [
                    250,
                    300
                  ],
                  [
                    250,
                    0
                  ],
                  [
                    170,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    560,
                    230
                  ],
                  [
                    570,
                    230
                  ],
                  [
                    570,
                    100
                  ],
                  [
                    560,
                    100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "waezev50",
                "p": [
                  [
                    40,
                    0
                  ],
                  [
                    0,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wjp42v14",
                "p": [
                  [
                    510,
                    0
                  ],
                  [
                    510,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "waezev50",
                "p": [
                  [
                    0,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wjp42v14",
                "p": [
                  [
                    510,
                    300
                  ],
                  [
                    650,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "waezev50",
                "p": [
                  [
                    250,
                    300
                  ],
                  [
                    375,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    510,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "waezev50",
                "p": [
                  [
                    375,
                    300
                  ],
                  [
                    375,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    510,
                    1000
                  ],
                  [
                    430,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c45og7cm",
          "name": "Landing and bedroom 2 sockets",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pssbvz9h"
            },
            {
              "x": 415,
              "y": 845
            },
            {
              "x": 1000,
              "y": 845
            },
            {
              "x": 1000,
              "y": 710
            },
            {
              "point": "pggqkhgt"
            },
            {
              "x": 1000,
              "y": 710
            },
            {
              "x": 1000,
              "y": 845
            },
            {
              "x": 1345,
              "y": 845
            },
            {
              "x": 1345,
              "y": 565
            },
            {
              "point": "pvxcs97f"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 415,
              "y": 845
            },
            {
              "x": 485,
              "y": 845
            },
            {
              "x": 490,
              "y": 850
            },
            {
              "x": 490,
              "y": 430
            },
            {
              "x": 485,
              "y": 430
            }
          ],
          "panel": "m2cznm57",
          "entry": "bottom",
          "entryAuto": true,
          "feed": "pssbvz9h",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w70vtlaa",
                "p": [
                  [
                    930,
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
                "wall": "w3yse68q",
                "p": [
                  [
                    415,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w70vtlaa",
                "p": [
                  [
                    340,
                    300
                  ],
                  [
                    340,
                    200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3yse68q",
                "p": [
                  [
                    415,
                    200
                  ],
                  [
                    280,
                    200
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w3yse68q",
                "p": [
                  [
                    280,
                    200
                  ],
                  [
                    415,
                    200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w70vtlaa",
                "p": [
                  [
                    340,
                    200
                  ],
                  [
                    0,
                    200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    790,
                    200
                  ],
                  [
                    790,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w70vtlaa",
                "p": [
                  [
                    0,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    790,
                    300
                  ],
                  [
                    510,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w70vtlaa",
                "p": [
                  [
                    930,
                    300
                  ],
                  [
                    930,
                    0
                  ],
                  [
                    860,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    490,
                    850
                  ],
                  [
                    490,
                    430
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    430,
                    0
                  ],
                  [
                    430,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c0wx8tyr",
          "name": "Lighting Room 1",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "peg2xjqy"
            }
          ],
          "layer": "ceiling",
          "run": [
            {
              "x": 300,
              "y": 240
            },
            {
              "x": 460,
              "y": 240
            },
            {
              "x": 460,
              "y": 430
            },
            {
              "x": 465,
              "y": 430
            }
          ],
          "panel": "m2cznm57",
          "entry": "top",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "c",
                "p": [
                  [
                    300,
                    240
                  ],
                  [
                    460,
                    240
                  ],
                  [
                    460,
                    430
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    400,
                    2500
                  ],
                  [
                    410,
                    2500
                  ],
                  [
                    410,
                    1900
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cpu6lqp7",
          "name": "Switch Room 1",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "px7ikic1"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 561,
              "y": 95
            },
            {
              "x": 561,
              "y": 430
            },
            {
              "x": 485,
              "y": 430
            }
          ],
          "panel": "m2cznm57",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "waezev50",
                "p": [
                  [
                    40,
                    1000
                  ],
                  [
                    40,
                    2300
                  ],
                  [
                    375,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    510,
                    2300
                  ],
                  [
                    430,
                    2300
                  ],
                  [
                    430,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cxqtz2at",
          "name": "Lighting Room 2",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "p7qxcjgn"
            }
          ],
          "layer": "ceiling",
          "run": [
            {
              "x": 950,
              "y": 240
            },
            {
              "x": 770,
              "y": 240
            },
            {
              "x": 770,
              "y": 430
            },
            {
              "x": 465,
              "y": 430
            }
          ],
          "panel": "m2cznm57",
          "entry": "top",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "c",
                "p": [
                  [
                    950,
                    240
                  ],
                  [
                    770,
                    240
                  ],
                  [
                    770,
                    430
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    710,
                    2500
                  ],
                  [
                    510,
                    2500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "waezev50",
                "p": [
                  [
                    375,
                    2500
                  ],
                  [
                    375,
                    1900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    510,
                    1900
                  ],
                  [
                    410,
                    1900
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cc5bsz6f",
          "name": "Switch Room 2",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "p8jayh1e"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 735,
              "y": 430
            },
            {
              "x": 485,
              "y": 430
            }
          ],
          "panel": "m2cznm57",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    680,
                    1000
                  ],
                  [
                    680,
                    1100
                  ],
                  [
                    430,
                    1100
                  ],
                  [
                    430,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cln8d8xw",
          "name": "Lighting Room 3",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "paxc1n8p"
            }
          ],
          "layer": "ceiling",
          "run": [
            {
              "x": 560,
              "y": 640
            },
            {
              "x": 460,
              "y": 640
            },
            {
              "x": 460,
              "y": 430
            },
            {
              "x": 465,
              "y": 430
            }
          ],
          "panel": "m2cznm57",
          "entry": "top",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "c",
                "p": [
                  [
                    560,
                    640
                  ],
                  [
                    460,
                    640
                  ],
                  [
                    460,
                    430
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    400,
                    2500
                  ],
                  [
                    410,
                    2500
                  ],
                  [
                    410,
                    1900
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c3adj79g",
          "name": "Switch Room 3",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "purwilco"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 335,
              "y": 430
            },
            {
              "x": 485,
              "y": 430
            }
          ],
          "panel": "m2cznm57",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    280,
                    1000
                  ],
                  [
                    280,
                    2300
                  ],
                  [
                    430,
                    2300
                  ],
                  [
                    430,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cl5am4q9",
          "name": "Lighting Room 4",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pb5c6wji"
            }
          ],
          "layer": "ceiling",
          "run": [
            {
              "x": 1170,
              "y": 640
            },
            {
              "x": 780,
              "y": 640
            },
            {
              "x": 780,
              "y": 430
            },
            {
              "x": 465,
              "y": 430
            }
          ],
          "panel": "m2cznm57",
          "entry": "top",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "c",
                "p": [
                  [
                    1170,
                    640
                  ],
                  [
                    780,
                    640
                  ],
                  [
                    780,
                    430
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    720,
                    2500
                  ],
                  [
                    510,
                    2500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "waezev50",
                "p": [
                  [
                    375,
                    2500
                  ],
                  [
                    375,
                    1900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    510,
                    1900
                  ],
                  [
                    410,
                    1900
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "czb1a0mb",
          "name": "Switch Room 4",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "psx4a71v"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 1000,
              "y": 570
            },
            {
              "x": 1000,
              "y": 430
            },
            {
              "x": 1000,
              "y": 430
            },
            {
              "x": 485,
              "y": 430
            }
          ],
          "panel": "m2cznm57",
          "entry": "bottom",
          "entryAuto": true,
          "legs": [
            [
              {
                "k": "w",
                "wall": "w3yse68q",
                "p": [
                  [
                    140,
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
                "wall": "wg82c5ft",
                "p": [
                  [
                    950,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3yse68q",
                "p": [
                  [
                    0,
                    1000
                  ],
                  [
                    0,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    950,
                    2300
                  ],
                  [
                    430,
                    2300
                  ],
                  [
                    430,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c79lbck4",
          "name": "Thermostat: TH1",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pxpsd2u4"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 1345,
              "y": 465
            },
            {
              "x": 1345,
              "y": 430
            },
            {
              "x": 485,
              "y": 430
            }
          ],
          "panel": "m2cznm57",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    410,
                    1500
                  ],
                  [
                    380,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    1290,
                    1500
                  ],
                  [
                    1290,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    380,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    1290,
                    2400
                  ],
                  [
                    520,
                    2400
                  ],
                  [
                    520,
                    1200
                  ],
                  [
                    510,
                    1200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "waezev50",
                "p": [
                  [
                    375,
                    1200
                  ],
                  [
                    375,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    510,
                    1000
                  ],
                  [
                    430,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cvywx5i1",
          "name": "Thermostat: TH2",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pe9k1otk"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 1345,
              "y": 465
            },
            {
              "x": 1345,
              "y": 430
            },
            {
              "x": 485,
              "y": 430
            }
          ],
          "panel": "m2cznm57",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    410,
                    1500
                  ],
                  [
                    380,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    1290,
                    1500
                  ],
                  [
                    1290,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    380,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    1290,
                    2400
                  ],
                  [
                    520,
                    2400
                  ],
                  [
                    520,
                    1200
                  ],
                  [
                    510,
                    1200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "waezev50",
                "p": [
                  [
                    375,
                    1200
                  ],
                  [
                    375,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    510,
                    1000
                  ],
                  [
                    430,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cdeb4z0v",
          "name": "Thermostat: TH3",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p7z2f318"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 1345,
              "y": 465
            },
            {
              "x": 1345,
              "y": 430
            },
            {
              "x": 485,
              "y": 430
            }
          ],
          "panel": "m2cznm57",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    410,
                    1500
                  ],
                  [
                    380,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    1290,
                    1500
                  ],
                  [
                    1290,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    380,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    1290,
                    2400
                  ],
                  [
                    520,
                    2400
                  ],
                  [
                    520,
                    1200
                  ],
                  [
                    510,
                    1200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "waezev50",
                "p": [
                  [
                    375,
                    1200
                  ],
                  [
                    375,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    510,
                    1000
                  ],
                  [
                    430,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cpki5bda",
          "name": "Thermostat: TH4",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "ppnyx9dm"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 1345,
              "y": 465
            },
            {
              "x": 1345,
              "y": 430
            },
            {
              "x": 485,
              "y": 430
            }
          ],
          "panel": "m2cznm57",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    410,
                    1500
                  ],
                  [
                    380,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    1290,
                    1500
                  ],
                  [
                    1290,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    380,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    1290,
                    2400
                  ],
                  [
                    520,
                    2400
                  ],
                  [
                    520,
                    1200
                  ],
                  [
                    510,
                    1200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "waezev50",
                "p": [
                  [
                    375,
                    1200
                  ],
                  [
                    375,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    510,
                    1000
                  ],
                  [
                    430,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cr4uw6ak",
          "name": "Thermostat: TH5",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p74f984p"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 1345,
              "y": 465
            },
            {
              "x": 1345,
              "y": 430
            },
            {
              "x": 485,
              "y": 430
            }
          ],
          "panel": "m2cznm57",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    410,
                    1500
                  ],
                  [
                    380,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    1290,
                    1500
                  ],
                  [
                    1290,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    380,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    1290,
                    2400
                  ],
                  [
                    520,
                    2400
                  ],
                  [
                    520,
                    1200
                  ],
                  [
                    510,
                    1200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "waezev50",
                "p": [
                  [
                    375,
                    1200
                  ],
                  [
                    375,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    510,
                    1000
                  ],
                  [
                    430,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cke1934y",
          "name": "Thermostat: TH6",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p7ku2fdi"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 1345,
              "y": 465
            },
            {
              "x": 1345,
              "y": 430
            },
            {
              "x": 485,
              "y": 430
            }
          ],
          "panel": "m2cznm57",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    410,
                    1500
                  ],
                  [
                    380,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    1290,
                    1500
                  ],
                  [
                    1290,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    380,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    1290,
                    2400
                  ],
                  [
                    520,
                    2400
                  ],
                  [
                    520,
                    1200
                  ],
                  [
                    510,
                    1200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "waezev50",
                "p": [
                  [
                    375,
                    1200
                  ],
                  [
                    375,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    510,
                    1000
                  ],
                  [
                    430,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cibyafdn",
          "name": "Thermostat: TH7",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pqdqbr54"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 1345,
              "y": 465
            },
            {
              "x": 1345,
              "y": 430
            },
            {
              "x": 485,
              "y": 430
            }
          ],
          "panel": "m2cznm57",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    410,
                    1500
                  ],
                  [
                    380,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    1290,
                    1500
                  ],
                  [
                    1290,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    380,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    1290,
                    2400
                  ],
                  [
                    520,
                    2400
                  ],
                  [
                    520,
                    1200
                  ],
                  [
                    510,
                    1200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "waezev50",
                "p": [
                  [
                    375,
                    1200
                  ],
                  [
                    375,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    510,
                    1000
                  ],
                  [
                    430,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "ctdudcku",
          "name": "Thermostat: TH8",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p3a92msg"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 1345,
              "y": 465
            },
            {
              "x": 1345,
              "y": 430
            },
            {
              "x": 485,
              "y": 430
            }
          ],
          "panel": "m2cznm57",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    410,
                    1500
                  ],
                  [
                    380,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    1290,
                    1500
                  ],
                  [
                    1290,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    380,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    1290,
                    2400
                  ],
                  [
                    520,
                    2400
                  ],
                  [
                    520,
                    1200
                  ],
                  [
                    510,
                    1200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "waezev50",
                "p": [
                  [
                    375,
                    1200
                  ],
                  [
                    375,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    510,
                    1000
                  ],
                  [
                    430,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cq1ncudv",
          "name": "Thermostat: TH9",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p0jf83q6"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 1345,
              "y": 465
            },
            {
              "x": 1345,
              "y": 430
            },
            {
              "x": 485,
              "y": 430
            }
          ],
          "panel": "m2cznm57",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    410,
                    1500
                  ],
                  [
                    380,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    1290,
                    1500
                  ],
                  [
                    1290,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    380,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    1290,
                    2400
                  ],
                  [
                    520,
                    2400
                  ],
                  [
                    520,
                    1200
                  ],
                  [
                    510,
                    1200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "waezev50",
                "p": [
                  [
                    375,
                    1200
                  ],
                  [
                    375,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    510,
                    1000
                  ],
                  [
                    430,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cgg52dww",
          "name": "Thermostat: TH10",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pfcfqflz"
            }
          ],
          "layer": "walls",
          "run": [
            {
              "x": 1345,
              "y": 465
            },
            {
              "x": 1345,
              "y": 430
            },
            {
              "x": 485,
              "y": 430
            }
          ],
          "panel": "m2cznm57",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    410,
                    1500
                  ],
                  [
                    380,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    1290,
                    1500
                  ],
                  [
                    1290,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    380,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    1290,
                    2400
                  ],
                  [
                    520,
                    2400
                  ],
                  [
                    520,
                    1200
                  ],
                  [
                    510,
                    1200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "waezev50",
                "p": [
                  [
                    375,
                    1200
                  ],
                  [
                    375,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    510,
                    1000
                  ],
                  [
                    430,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cd5oemnh",
          "name": "Thermostat: TH11",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p2e55th7"
            }
          ],
          "layer": "walls",
          "panel": "m2cznm57",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    410,
                    1500
                  ],
                  [
                    380,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    1290,
                    1500
                  ],
                  [
                    1290,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wisicd9o",
                "p": [
                  [
                    380,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    1290,
                    2400
                  ],
                  [
                    520,
                    2400
                  ],
                  [
                    520,
                    1200
                  ],
                  [
                    510,
                    1200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "waezev50",
                "p": [
                  [
                    375,
                    1200
                  ],
                  [
                    375,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg82c5ft",
                "p": [
                  [
                    510,
                    1000
                  ],
                  [
                    430,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 1345,
              "y": 465
            },
            {
              "x": 1345,
              "y": 430
            },
            {
              "x": 485,
              "y": 430
            }
          ]
        }
      ],
      "ceilingHeightMm": 2500,
      "elevationMm": 2750,
      "walls": [
        {
          "id": "wjp42v14",
          "x1": 55,
          "y1": 55,
          "x2": 1345,
          "y2": 55,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wisicd9o",
          "x1": 1345,
          "y1": 55,
          "x2": 1345,
          "y2": 845,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "w70vtlaa",
          "x1": 1345,
          "y1": 845,
          "x2": 55,
          "y2": 845,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wm4k7qve",
          "x1": 55,
          "y1": 845,
          "x2": 55,
          "y2": 55,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wg82c5ft",
          "x1": 55,
          "y1": 430,
          "x2": 1345,
          "y2": 430,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "waezev50",
          "x1": 561,
          "y1": 55,
          "x2": 561,
          "y2": 430,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "w3yse68q",
          "x1": 1000,
          "y1": 430,
          "x2": 1000,
          "y2": 845,
          "thicknessMm": 150,
          "heightMm": 2500
        }
      ],
      "openings": [
        {
          "id": "os9kqtbh",
          "wallId": "wjp42v14",
          "kind": "window",
          "t": 0.18992248062015504,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "oqc2e01f",
          "wallId": "wjp42v14",
          "kind": "window",
          "t": 0.6550387596899225,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "oj0jgwfr",
          "wallId": "wisicd9o",
          "kind": "window",
          "t": 0.23417721518987342,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "om4qpmqs",
          "wallId": "w70vtlaa",
          "kind": "window",
          "t": 0.13178294573643412,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "oc938s4h",
          "wallId": "w70vtlaa",
          "kind": "window",
          "t": 0.810077519379845,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "ofpbwyul",
          "wallId": "wm4k7qve",
          "kind": "window",
          "t": 0.25949367088607594,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "opysf164",
          "wallId": "wg82c5ft",
          "kind": "door",
          "t": 0.26744186046511625,
          "widthMm": 900,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "osmsyv4r",
          "wallId": "wg82c5ft",
          "kind": "door",
          "t": 0.5775193798449613,
          "widthMm": 900,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "o8aye9de",
          "wallId": "w3yse68q",
          "kind": "door",
          "t": 0.5060240963855421,
          "widthMm": 900,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "o1awkxow",
          "wallId": "waezev50",
          "kind": "door",
          "t": 0.28,
          "widthMm": 900,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        }
      ],
      "objects": [
        {
          "id": "o7jwhztp",
          "def": "sofa",
          "x": 801.33,
          "y": 792.5,
          "rot": 180,
          "label": "Sofa 1",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "oolr2cey",
          "def": "tv-unit",
          "x": 588.5,
          "y": 430,
          "rot": 270,
          "label": "TV 1",
          "attach": {
            "wall": "waezev50",
            "side": 1
          }
        },
        {
          "id": "os3cdkkd",
          "def": "bookshelf",
          "x": 681.75,
          "y": 822.5,
          "rot": 180,
          "label": "Bookshelf 1",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "ozf8sl66",
          "def": "armchair",
          "x": 590.54,
          "y": 795,
          "rot": 180,
          "label": "Armchair 1",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "o0vkahy4",
          "def": "fridge",
          "x": 650.03,
          "y": 95,
          "rot": 0,
          "label": "Fridge-freez 1",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ow67amby",
          "def": "kitchen-sink",
          "x": 741.66,
          "y": 92.5,
          "rot": 0,
          "label": "Kitchen 1",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "oindpwmy",
          "def": "hob",
          "x": 830.95,
          "y": 88.5,
          "rot": 0,
          "label": "Hob 1",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ov35f1es",
          "def": "dishwasher",
          "x": 884.77,
          "y": 92.5,
          "rot": 0,
          "label": "Dishwasher 1",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "obz0202f",
          "def": "base-cabinet",
          "x": 936.18,
          "y": 92.5,
          "rot": 0,
          "label": "Base 1",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "oj21e1cn",
          "def": "bed",
          "x": 227.1,
          "y": 162.5,
          "rot": 0,
          "label": "Bed 1",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o6gb5krc",
          "def": "nightstand",
          "x": 106.57,
          "y": 82.5,
          "rot": 0,
          "label": "Nightstand 1",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ow2yt3oq",
          "def": "nightstand",
          "x": 149.78,
          "y": 82.5,
          "rot": 0,
          "label": "Nightstand 2",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o5o8to1s",
          "def": "wardrobe",
          "x": 378.78,
          "y": 92.5,
          "rot": 0,
          "label": "Wardrobe 1",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "op5z379t",
          "def": "wc",
          "x": 1305,
          "y": 496.82,
          "rot": 90,
          "label": "WC 1",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "otfjc6zy",
          "def": "basin",
          "x": 1314.5,
          "y": 560.94,
          "rot": 90,
          "label": "Wash 1",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "ozwsla7h",
          "def": "bath",
          "x": 1300,
          "y": 669.29,
          "rot": 90,
          "label": "Bath 1",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "o7940v4c",
          "def": "sofa",
          "x": 801.33,
          "y": 792.5,
          "rot": 180,
          "label": "Sofa 2",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "ojrtfajk",
          "def": "tv-unit",
          "x": 623.14,
          "y": 817.5,
          "rot": 180,
          "label": "TV 2",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "orp8dknw",
          "def": "bookshelf",
          "x": 511.74,
          "y": 822.5,
          "rot": 180,
          "label": "Bookshelf 2",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "o85v2qbp",
          "def": "armchair",
          "x": 434.61,
          "y": 795,
          "rot": 180,
          "label": "Armchair 2",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "ox0kad10",
          "def": "fridge",
          "x": 650.03,
          "y": 95,
          "rot": 0,
          "label": "Fridge-freez 2",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "orat8ekg",
          "def": "kitchen-sink",
          "x": 741.66,
          "y": 92.5,
          "rot": 0,
          "label": "Kitchen 2",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o130t01q",
          "def": "hob",
          "x": 830.95,
          "y": 88.5,
          "rot": 0,
          "label": "Hob 2",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "oppmbcjg",
          "def": "dishwasher",
          "x": 884.77,
          "y": 92.5,
          "rot": 0,
          "label": "Dishwasher 2",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ouhji4pl",
          "def": "base-cabinet",
          "x": 936.18,
          "y": 92.5,
          "rot": 0,
          "label": "Base 2",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "oi0deyyw",
          "def": "bed",
          "x": 227.1,
          "y": 162.5,
          "rot": 0,
          "label": "Bed 2",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "okq96u6c",
          "def": "nightstand",
          "x": 106.57,
          "y": 82.5,
          "rot": 0,
          "label": "Nightstand 3",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o0oq0q1u",
          "def": "nightstand",
          "x": 149.78,
          "y": 82.5,
          "rot": 0,
          "label": "Nightstand 4",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o2rbsgsk",
          "def": "wardrobe",
          "x": 378.78,
          "y": 92.5,
          "rot": 0,
          "label": "Wardrobe 2",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ogu0gcdv",
          "def": "wc",
          "x": 1305,
          "y": 496.82,
          "rot": 90,
          "label": "WC 2",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "ouvl1xf9",
          "def": "basin",
          "x": 1314.5,
          "y": 560.94,
          "rot": 90,
          "label": "Wash 2",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "oi6ic3ja",
          "def": "bath",
          "x": 1300,
          "y": 669.29,
          "rot": 90,
          "label": "Bath 2",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "oihd9lii",
          "def": "sofa",
          "x": 801.33,
          "y": 792.5,
          "rot": 180,
          "label": "Sofa 3",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "oxa6idd2",
          "def": "tv-unit",
          "x": 623.14,
          "y": 817.5,
          "rot": 180,
          "label": "TV 3",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "oshw7xzt",
          "def": "bookshelf",
          "x": 511.74,
          "y": 822.5,
          "rot": 180,
          "label": "Bookshelf 3",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "om1dkumw",
          "def": "armchair",
          "x": 434.61,
          "y": 795,
          "rot": 180,
          "label": "Armchair 3",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "oabet09v",
          "def": "fridge",
          "x": 650.03,
          "y": 95,
          "rot": 0,
          "label": "Fridge-freez 3",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o2pif7rq",
          "def": "kitchen-sink",
          "x": 741.66,
          "y": 92.5,
          "rot": 0,
          "label": "Kitchen 3",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o5mgcibn",
          "def": "hob",
          "x": 830.95,
          "y": 88.5,
          "rot": 0,
          "label": "Hob 3",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ojbw1b6u",
          "def": "dishwasher",
          "x": 884.77,
          "y": 92.5,
          "rot": 0,
          "label": "Dishwasher 3",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "on1tebbp",
          "def": "base-cabinet",
          "x": 936.18,
          "y": 92.5,
          "rot": 0,
          "label": "Base 3",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ohle8q19",
          "def": "bed",
          "x": 227.1,
          "y": 162.5,
          "rot": 0,
          "label": "Bed 3",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "osgr7bsf",
          "def": "nightstand",
          "x": 106.57,
          "y": 82.5,
          "rot": 0,
          "label": "Nightstand 5",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o5xdrh8p",
          "def": "nightstand",
          "x": 149.78,
          "y": 82.5,
          "rot": 0,
          "label": "Nightstand 6",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "og21e349",
          "def": "wardrobe",
          "x": 378.78,
          "y": 92.5,
          "rot": 0,
          "label": "Wardrobe 3",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "oop2p9nl",
          "def": "wc",
          "x": 1305,
          "y": 496.82,
          "rot": 90,
          "label": "WC 3",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "ohrfebj5",
          "def": "basin",
          "x": 1314.5,
          "y": 560.94,
          "rot": 90,
          "label": "Wash 3",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "o7gl2j0g",
          "def": "bath",
          "x": 1300,
          "y": 669.29,
          "rot": 90,
          "label": "Bath 3",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "on1tl8vn",
          "def": "sofa",
          "x": 801.33,
          "y": 792.5,
          "rot": 180,
          "label": "Sofa 4",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "oxsrwv09",
          "def": "tv-unit",
          "x": 623.14,
          "y": 817.5,
          "rot": 180,
          "label": "TV 4",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "om887vko",
          "def": "bookshelf",
          "x": 511.74,
          "y": 822.5,
          "rot": 180,
          "label": "Bookshelf 4",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "o1hdqpkj",
          "def": "armchair",
          "x": 434.61,
          "y": 795,
          "rot": 180,
          "label": "Armchair 4",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "ozanrf9x",
          "def": "fridge",
          "x": 650.03,
          "y": 95,
          "rot": 0,
          "label": "Fridge-freez 4",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ope2ze6h",
          "def": "kitchen-sink",
          "x": 741.66,
          "y": 92.5,
          "rot": 0,
          "label": "Kitchen 4",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ojwv1f8n",
          "def": "hob",
          "x": 830.95,
          "y": 88.5,
          "rot": 0,
          "label": "Hob 4",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "oem8939o",
          "def": "dishwasher",
          "x": 884.77,
          "y": 92.5,
          "rot": 0,
          "label": "Dishwasher 4",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "om3xuso9",
          "def": "base-cabinet",
          "x": 936.18,
          "y": 92.5,
          "rot": 0,
          "label": "Base 4",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "omc0ftd8",
          "def": "bed",
          "x": 227.1,
          "y": 162.5,
          "rot": 0,
          "label": "Bed 4",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "oev2w40s",
          "def": "nightstand",
          "x": 106.57,
          "y": 82.5,
          "rot": 0,
          "label": "Nightstand 7",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ogk64cfm",
          "def": "nightstand",
          "x": 149.78,
          "y": 82.5,
          "rot": 0,
          "label": "Nightstand 8",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ogcyortq",
          "def": "wardrobe",
          "x": 378.78,
          "y": 92.5,
          "rot": 0,
          "label": "Wardrobe 4",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ohak5p35",
          "def": "wc",
          "x": 1305,
          "y": 496.82,
          "rot": 90,
          "label": "WC 4",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "o2gv0p3t",
          "def": "basin",
          "x": 1314.5,
          "y": 560.94,
          "rot": 90,
          "label": "Wash 4",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "orhoh12o",
          "def": "bath",
          "x": 1300,
          "y": 669.29,
          "rot": 90,
          "label": "Bath 4",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "owiviqq5",
          "def": "sofa",
          "x": 801.33,
          "y": 792.5,
          "rot": 180,
          "label": "Sofa 5",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "ofomj030",
          "def": "tv-unit",
          "x": 623.14,
          "y": 817.5,
          "rot": 180,
          "label": "TV 5",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "od1rgto3",
          "def": "bookshelf",
          "x": 511.74,
          "y": 822.5,
          "rot": 180,
          "label": "Bookshelf 5",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "owx54jxr",
          "def": "armchair",
          "x": 434.61,
          "y": 795,
          "rot": 180,
          "label": "Armchair 5",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "o7418dk1",
          "def": "fridge",
          "x": 650.03,
          "y": 95,
          "rot": 0,
          "label": "Fridge-freez 5",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o68jkfyz",
          "def": "kitchen-sink",
          "x": 741.66,
          "y": 92.5,
          "rot": 0,
          "label": "Kitchen 5",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ozsgnzig",
          "def": "hob",
          "x": 830.95,
          "y": 88.5,
          "rot": 0,
          "label": "Hob 5",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ossqrn8p",
          "def": "dishwasher",
          "x": 884.77,
          "y": 92.5,
          "rot": 0,
          "label": "Dishwasher 5",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o3ulzbyt",
          "def": "base-cabinet",
          "x": 936.18,
          "y": 92.5,
          "rot": 0,
          "label": "Base 5",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o1wftzlv",
          "def": "bed",
          "x": 227.1,
          "y": 162.5,
          "rot": 0,
          "label": "Bed 5",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "od1as9nx",
          "def": "nightstand",
          "x": 106.57,
          "y": 82.5,
          "rot": 0,
          "label": "Nightstand 9",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "oppkbwy3",
          "def": "nightstand",
          "x": 149.78,
          "y": 82.5,
          "rot": 0,
          "label": "Nightstand 10",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o9cfxtdx",
          "def": "wardrobe",
          "x": 378.78,
          "y": 92.5,
          "rot": 0,
          "label": "Wardrobe 5",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "od6uimpx",
          "def": "wc",
          "x": 1305,
          "y": 496.82,
          "rot": 90,
          "label": "WC 5",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "ov2idb13",
          "def": "basin",
          "x": 1314.5,
          "y": 560.94,
          "rot": 90,
          "label": "Wash 5",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "o5q2jbpw",
          "def": "bath",
          "x": 1300,
          "y": 669.29,
          "rot": 90,
          "label": "Bath 5",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "oy1g47hu",
          "def": "sofa",
          "x": 801.33,
          "y": 792.5,
          "rot": 180,
          "label": "Sofa 6",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "opnc3jcs",
          "def": "tv-unit",
          "x": 623.14,
          "y": 817.5,
          "rot": 180,
          "label": "TV 6",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "ohop20rz",
          "def": "bookshelf",
          "x": 511.74,
          "y": 822.5,
          "rot": 180,
          "label": "Bookshelf 6",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "oqjcm2np",
          "def": "armchair",
          "x": 434.61,
          "y": 795,
          "rot": 180,
          "label": "Armchair 6",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "o63kvkv7",
          "def": "fridge",
          "x": 650.03,
          "y": 95,
          "rot": 0,
          "label": "Fridge-freez 6",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "olup2rq3",
          "def": "kitchen-sink",
          "x": 741.66,
          "y": 92.5,
          "rot": 0,
          "label": "Kitchen 6",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "oq861que",
          "def": "hob",
          "x": 830.95,
          "y": 88.5,
          "rot": 0,
          "label": "Hob 6",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o4lsvcoh",
          "def": "dishwasher",
          "x": 884.77,
          "y": 92.5,
          "rot": 0,
          "label": "Dishwasher 6",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o2ruferq",
          "def": "base-cabinet",
          "x": 936.18,
          "y": 92.5,
          "rot": 0,
          "label": "Base 6",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "oiydxpwy",
          "def": "bed",
          "x": 227.1,
          "y": 162.5,
          "rot": 0,
          "label": "Bed 6",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o7iroozb",
          "def": "nightstand",
          "x": 106.57,
          "y": 82.5,
          "rot": 0,
          "label": "Nightstand 11",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "of2hjpsm",
          "def": "nightstand",
          "x": 149.78,
          "y": 82.5,
          "rot": 0,
          "label": "Nightstand 12",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "oogovt9e",
          "def": "wardrobe",
          "x": 378.78,
          "y": 92.5,
          "rot": 0,
          "label": "Wardrobe 6",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "otdtw66b",
          "def": "wc",
          "x": 1305,
          "y": 496.82,
          "rot": 90,
          "label": "WC 6",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "o86z925k",
          "def": "basin",
          "x": 1314.5,
          "y": 560.94,
          "rot": 90,
          "label": "Wash 6",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "osg0fydz",
          "def": "bath",
          "x": 1300,
          "y": 669.29,
          "rot": 90,
          "label": "Bath 6",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "o4gvsktp",
          "def": "sofa",
          "x": 801.33,
          "y": 792.5,
          "rot": 180,
          "label": "Sofa 7",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "ore4qbgl",
          "def": "tv-unit",
          "x": 623.14,
          "y": 817.5,
          "rot": 180,
          "label": "TV 7",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "okb07y30",
          "def": "bookshelf",
          "x": 511.74,
          "y": 822.5,
          "rot": 180,
          "label": "Bookshelf 7",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "opx3dcmj",
          "def": "armchair",
          "x": 434.61,
          "y": 795,
          "rot": 180,
          "label": "Armchair 7",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "odzyppea",
          "def": "fridge",
          "x": 650.03,
          "y": 95,
          "rot": 0,
          "label": "Fridge-freez 7",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "on5tq6qr",
          "def": "kitchen-sink",
          "x": 741.66,
          "y": 92.5,
          "rot": 0,
          "label": "Kitchen 7",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "olitaljj",
          "def": "hob",
          "x": 830.95,
          "y": 88.5,
          "rot": 0,
          "label": "Hob 7",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o67cfg9s",
          "def": "dishwasher",
          "x": 884.77,
          "y": 92.5,
          "rot": 0,
          "label": "Dishwasher 7",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ogvh3hoa",
          "def": "base-cabinet",
          "x": 936.18,
          "y": 92.5,
          "rot": 0,
          "label": "Base 7",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o9mlz8rw",
          "def": "bed",
          "x": 227.1,
          "y": 162.5,
          "rot": 0,
          "label": "Bed 7",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ozhvscsn",
          "def": "nightstand",
          "x": 106.57,
          "y": 82.5,
          "rot": 0,
          "label": "Nightstand 13",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ouslimxa",
          "def": "nightstand",
          "x": 149.78,
          "y": 82.5,
          "rot": 0,
          "label": "Nightstand 14",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "owb1vibq",
          "def": "wardrobe",
          "x": 378.78,
          "y": 92.5,
          "rot": 0,
          "label": "Wardrobe 7",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o4euj7ik",
          "def": "wc",
          "x": 1305,
          "y": 496.82,
          "rot": 90,
          "label": "WC 7",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "ojdygwtx",
          "def": "basin",
          "x": 1314.5,
          "y": 560.94,
          "rot": 90,
          "label": "Wash 7",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "og79m5r9",
          "def": "bath",
          "x": 1300,
          "y": 669.29,
          "rot": 90,
          "label": "Bath 7",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "o2qjdpm9",
          "def": "sofa",
          "x": 801.33,
          "y": 792.5,
          "rot": 180,
          "label": "Sofa 8",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "o7ph7kme",
          "def": "tv-unit",
          "x": 623.14,
          "y": 817.5,
          "rot": 180,
          "label": "TV 8",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "o7ofe7yb",
          "def": "bookshelf",
          "x": 511.74,
          "y": 822.5,
          "rot": 180,
          "label": "Bookshelf 8",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "o1vpdrqw",
          "def": "armchair",
          "x": 434.61,
          "y": 795,
          "rot": 180,
          "label": "Armchair 8",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "ozsvxzfs",
          "def": "fridge",
          "x": 650.03,
          "y": 95,
          "rot": 0,
          "label": "Fridge-freez 8",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "obatdtsl",
          "def": "kitchen-sink",
          "x": 741.66,
          "y": 92.5,
          "rot": 0,
          "label": "Kitchen 8",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o0ojm9ha",
          "def": "hob",
          "x": 830.95,
          "y": 88.5,
          "rot": 0,
          "label": "Hob 8",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o2atpu8u",
          "def": "dishwasher",
          "x": 884.77,
          "y": 92.5,
          "rot": 0,
          "label": "Dishwasher 8",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o9800uov",
          "def": "base-cabinet",
          "x": 936.18,
          "y": 92.5,
          "rot": 0,
          "label": "Base 8",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o47f2qpg",
          "def": "bed",
          "x": 227.1,
          "y": 162.5,
          "rot": 0,
          "label": "Bed 8",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "oj22dcsg",
          "def": "nightstand",
          "x": 106.57,
          "y": 82.5,
          "rot": 0,
          "label": "Nightstand 15",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "oua0xmre",
          "def": "nightstand",
          "x": 149.78,
          "y": 82.5,
          "rot": 0,
          "label": "Nightstand 16",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "oqrck8n0",
          "def": "wardrobe",
          "x": 378.78,
          "y": 92.5,
          "rot": 0,
          "label": "Wardrobe 8",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "oq870vzd",
          "def": "wc",
          "x": 1305,
          "y": 496.82,
          "rot": 90,
          "label": "WC 8",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "oec7ggmk",
          "def": "basin",
          "x": 1314.5,
          "y": 560.94,
          "rot": 90,
          "label": "Wash 8",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "o15qrqdt",
          "def": "bath",
          "x": 1300,
          "y": 669.29,
          "rot": 90,
          "label": "Bath 8",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "o4cep1uv",
          "def": "sofa",
          "x": 801.33,
          "y": 792.5,
          "rot": 180,
          "label": "Sofa 9",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "oeza8edu",
          "def": "tv-unit",
          "x": 623.14,
          "y": 817.5,
          "rot": 180,
          "label": "TV 9",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "on70xunh",
          "def": "bookshelf",
          "x": 511.74,
          "y": 822.5,
          "rot": 180,
          "label": "Bookshelf 9",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "o3qi2dos",
          "def": "armchair",
          "x": 434.61,
          "y": 795,
          "rot": 180,
          "label": "Armchair 9",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "o4mo1qtj",
          "def": "fridge",
          "x": 650.03,
          "y": 95,
          "rot": 0,
          "label": "Fridge-freez 9",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o0m71uc4",
          "def": "kitchen-sink",
          "x": 741.66,
          "y": 92.5,
          "rot": 0,
          "label": "Kitchen 9",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o3wxryv2",
          "def": "hob",
          "x": 830.95,
          "y": 88.5,
          "rot": 0,
          "label": "Hob 9",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "oxs5ma6u",
          "def": "dishwasher",
          "x": 884.77,
          "y": 92.5,
          "rot": 0,
          "label": "Dishwasher 9",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ogjd8539",
          "def": "base-cabinet",
          "x": 936.18,
          "y": 92.5,
          "rot": 0,
          "label": "Base 9",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "owtu799z",
          "def": "bed",
          "x": 227.1,
          "y": 162.5,
          "rot": 0,
          "label": "Bed 9",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ov20fwwe",
          "def": "nightstand",
          "x": 106.57,
          "y": 82.5,
          "rot": 0,
          "label": "Nightstand 17",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ogg6ybsj",
          "def": "nightstand",
          "x": 149.78,
          "y": 82.5,
          "rot": 0,
          "label": "Nightstand 18",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o8zr3yhg",
          "def": "wardrobe",
          "x": 378.78,
          "y": 92.5,
          "rot": 0,
          "label": "Wardrobe 9",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o380z8o3",
          "def": "wc",
          "x": 1305,
          "y": 496.82,
          "rot": 90,
          "label": "WC 9",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "o3e9898c",
          "def": "basin",
          "x": 1314.5,
          "y": 560.94,
          "rot": 90,
          "label": "Wash 9",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "okvpe40h",
          "def": "bath",
          "x": 1300,
          "y": 669.29,
          "rot": 90,
          "label": "Bath 9",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "oyrxwawm",
          "def": "sofa",
          "x": 801.33,
          "y": 792.5,
          "rot": 180,
          "label": "Sofa 10",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "ozwf8c76",
          "def": "tv-unit",
          "x": 623.14,
          "y": 817.5,
          "rot": 180,
          "label": "TV 10",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "o9c1xrvo",
          "def": "bookshelf",
          "x": 511.74,
          "y": 822.5,
          "rot": 180,
          "label": "Bookshelf 10",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "oa4nw15o",
          "def": "armchair",
          "x": 434.61,
          "y": 795,
          "rot": 180,
          "label": "Armchair 10",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "ofsltn0p",
          "def": "fridge",
          "x": 650.03,
          "y": 95,
          "rot": 0,
          "label": "Fridge-freez 10",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "omj08d4q",
          "def": "kitchen-sink",
          "x": 741.66,
          "y": 92.5,
          "rot": 0,
          "label": "Kitchen 10",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o7dc4ur3",
          "def": "hob",
          "x": 830.95,
          "y": 88.5,
          "rot": 0,
          "label": "Hob 10",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ot5n6y3m",
          "def": "dishwasher",
          "x": 884.77,
          "y": 92.5,
          "rot": 0,
          "label": "Dishwasher 10",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o59cyiae",
          "def": "base-cabinet",
          "x": 936.18,
          "y": 92.5,
          "rot": 0,
          "label": "Base 10",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o48qixvi",
          "def": "bed",
          "x": 227.1,
          "y": 162.5,
          "rot": 0,
          "label": "Bed 10",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ob4mx01v",
          "def": "nightstand",
          "x": 106.57,
          "y": 82.5,
          "rot": 0,
          "label": "Nightstand 19",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "oehvsa40",
          "def": "nightstand",
          "x": 149.78,
          "y": 82.5,
          "rot": 0,
          "label": "Nightstand 20",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "olgr520j",
          "def": "wardrobe",
          "x": 378.78,
          "y": 92.5,
          "rot": 0,
          "label": "Wardrobe 10",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "okh3pdal",
          "def": "wc",
          "x": 1305,
          "y": 496.82,
          "rot": 90,
          "label": "WC 10",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "os4rqggc",
          "def": "basin",
          "x": 1314.5,
          "y": 560.94,
          "rot": 90,
          "label": "Wash 10",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "oxxragxc",
          "def": "bath",
          "x": 1300,
          "y": 669.29,
          "rot": 90,
          "label": "Bath 10",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "od4oget2",
          "def": "sofa",
          "x": 801.33,
          "y": 792.5,
          "rot": 180,
          "label": "Sofa 11",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "on1tlvjb",
          "def": "tv-unit",
          "x": 623.14,
          "y": 817.5,
          "rot": 180,
          "label": "TV 11",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "o0t3gdhu",
          "def": "bookshelf",
          "x": 511.74,
          "y": 822.5,
          "rot": 180,
          "label": "Bookshelf 11",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "oa7jbgut",
          "def": "armchair",
          "x": 434.61,
          "y": 795,
          "rot": 180,
          "label": "Armchair 11",
          "attach": {
            "wall": "w70vtlaa",
            "side": -1
          }
        },
        {
          "id": "o4glbv9k",
          "def": "fridge",
          "x": 650.03,
          "y": 95,
          "rot": 0,
          "label": "Fridge-freez 11",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "oqwuyz7j",
          "def": "kitchen-sink",
          "x": 741.66,
          "y": 92.5,
          "rot": 0,
          "label": "Kitchen 11",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "omys6bsw",
          "def": "hob",
          "x": 830.95,
          "y": 88.5,
          "rot": 0,
          "label": "Hob 11",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o7y5qris",
          "def": "dishwasher",
          "x": 884.77,
          "y": 92.5,
          "rot": 0,
          "label": "Dishwasher 11",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "ofe6rx0e",
          "def": "base-cabinet",
          "x": 936.18,
          "y": 92.5,
          "rot": 0,
          "label": "Base 11",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o1r0bqdx",
          "def": "bed",
          "x": 227.1,
          "y": 162.5,
          "rot": 0,
          "label": "Bed 11",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o25al9mv",
          "def": "nightstand",
          "x": 106.57,
          "y": 82.5,
          "rot": 0,
          "label": "Nightstand 21",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "oun82dcn",
          "def": "nightstand",
          "x": 149.78,
          "y": 82.5,
          "rot": 0,
          "label": "Nightstand 22",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "oa9g3xhd",
          "def": "wardrobe",
          "x": 378.78,
          "y": 92.5,
          "rot": 0,
          "label": "Wardrobe 11",
          "attach": {
            "wall": "wjp42v14",
            "side": -1
          }
        },
        {
          "id": "o0ckgctc",
          "def": "wc",
          "x": 1305,
          "y": 496.82,
          "rot": 90,
          "label": "WC 11",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "oknzxr7h",
          "def": "basin",
          "x": 1314.5,
          "y": 560.94,
          "rot": 90,
          "label": "Wash 11",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        },
        {
          "id": "o24ew71a",
          "def": "bath",
          "x": 1300,
          "y": 669.29,
          "rot": 90,
          "label": "Bath 11",
          "attach": {
            "wall": "wisicd9o",
            "side": -1
          }
        }
      ],
      "zones": [
        {
          "id": "zodn9do1",
          "kind": "heat-film",
          "name": "Room 4 floor heating",
          "nodes": [
            {
              "x": 1314,
              "y": 467
            },
            {
              "x": 1314,
              "y": 808
            },
            {
              "x": 1031,
              "y": 808
            },
            {
              "x": 1031,
              "y": 467
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "pxpsd2u4"
        },
        {
          "id": "zy8e7kd7",
          "kind": "heat-film",
          "name": "Room 4 floor heating",
          "nodes": [
            {
              "x": 1314,
              "y": 467
            },
            {
              "x": 1314,
              "y": 808
            },
            {
              "x": 1031,
              "y": 808
            },
            {
              "x": 1031,
              "y": 467
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "pe9k1otk"
        },
        {
          "id": "zrkwy3cs",
          "kind": "heat-film",
          "name": "Room 4 floor heating",
          "nodes": [
            {
              "x": 1314,
              "y": 467
            },
            {
              "x": 1314,
              "y": 808
            },
            {
              "x": 1031,
              "y": 808
            },
            {
              "x": 1031,
              "y": 467
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "p7z2f318"
        },
        {
          "id": "zoqxxglp",
          "kind": "heat-film",
          "name": "Room 4 floor heating",
          "nodes": [
            {
              "x": 1314,
              "y": 467
            },
            {
              "x": 1314,
              "y": 808
            },
            {
              "x": 1031,
              "y": 808
            },
            {
              "x": 1031,
              "y": 467
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "ppnyx9dm"
        },
        {
          "id": "zdk0rrho",
          "kind": "heat-film",
          "name": "Room 4 floor heating",
          "nodes": [
            {
              "x": 1314,
              "y": 467
            },
            {
              "x": 1314,
              "y": 808
            },
            {
              "x": 1031,
              "y": 808
            },
            {
              "x": 1031,
              "y": 467
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "p74f984p"
        },
        {
          "id": "z61pncxg",
          "kind": "heat-film",
          "name": "Room 4 floor heating",
          "nodes": [
            {
              "x": 1314,
              "y": 467
            },
            {
              "x": 1314,
              "y": 808
            },
            {
              "x": 1031,
              "y": 808
            },
            {
              "x": 1031,
              "y": 467
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "p7ku2fdi"
        },
        {
          "id": "znr37yiv",
          "kind": "heat-film",
          "name": "Room 4 floor heating",
          "nodes": [
            {
              "x": 1314,
              "y": 467
            },
            {
              "x": 1314,
              "y": 808
            },
            {
              "x": 1031,
              "y": 808
            },
            {
              "x": 1031,
              "y": 467
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "pqdqbr54"
        },
        {
          "id": "zcirgfq9",
          "kind": "heat-film",
          "name": "Room 4 floor heating",
          "nodes": [
            {
              "x": 1314,
              "y": 467
            },
            {
              "x": 1314,
              "y": 808
            },
            {
              "x": 1031,
              "y": 808
            },
            {
              "x": 1031,
              "y": 467
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "p3a92msg"
        },
        {
          "id": "z5o2z1pu",
          "kind": "heat-film",
          "name": "Room 4 floor heating",
          "nodes": [
            {
              "x": 1314,
              "y": 467
            },
            {
              "x": 1314,
              "y": 808
            },
            {
              "x": 1031,
              "y": 808
            },
            {
              "x": 1031,
              "y": 467
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "p0jf83q6"
        },
        {
          "id": "z197kcy8",
          "kind": "heat-film",
          "name": "Room 4 floor heating",
          "nodes": [
            {
              "x": 1314,
              "y": 467
            },
            {
              "x": 1314,
              "y": 808
            },
            {
              "x": 1031,
              "y": 808
            },
            {
              "x": 1031,
              "y": 467
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "pfcfqflz"
        },
        {
          "id": "zmbtq71o",
          "kind": "heat-film",
          "name": "Room 4 floor heating",
          "nodes": [
            {
              "x": 1314,
              "y": 467
            },
            {
              "x": 1314,
              "y": 808
            },
            {
              "x": 1031,
              "y": 808
            },
            {
              "x": 1031,
              "y": 467
            }
          ],
          "wattsPerM2": 150,
          "thermostat": "p2e55th7"
        }
      ],
      "plumbing": {
        "fixtures": [
          {
            "id": "xu0740da",
            "kind": "faucet",
            "appliance": "shower",
            "x": 735,
            "y": 475,
            "label": "SH2"
          },
          {
            "id": "xtxig9ai",
            "kind": "siphon",
            "appliance": "shower",
            "x": 735,
            "y": 511,
            "label": "SH2"
          },
          {
            "id": "xj4mn2xc",
            "kind": "faucet",
            "appliance": "basin",
            "x": 820,
            "y": 475,
            "label": "WB2"
          },
          {
            "id": "xfshz8bz",
            "kind": "siphon",
            "appliance": "basin",
            "x": 820,
            "y": 511,
            "label": "WB2"
          },
          {
            "id": "x69c9xmg",
            "kind": "valve",
            "appliance": "wc",
            "x": 895,
            "y": 475,
            "label": "WC2"
          },
          {
            "id": "xa16i98v",
            "kind": "siphon",
            "appliance": "wc",
            "x": 895,
            "y": 511,
            "label": "WC2"
          }
        ],
        "nodes": [
          {
            "id": "ny934em5",
            "kind": "junction",
            "service": "cold",
            "x": 810.2,
            "y": 560
          },
          {
            "id": "npunrt5h",
            "kind": "junction",
            "service": "cold",
            "x": 885.2,
            "y": 560
          },
          {
            "id": "nn9eipxz",
            "kind": "junction",
            "service": "hot",
            "x": 829.8,
            "y": 540
          },
          {
            "id": "n2ehuksm",
            "kind": "exit",
            "service": "waste",
            "x": 975,
            "y": 505,
            "label": "Stack to the sewer exit",
            "dn": 110,
            "stack": {
              "plan": "fk9xe9hp",
              "node": "ndyh57jy"
            }
          },
          {
            "id": "nusv296y",
            "kind": "junction",
            "service": "waste",
            "x": 820,
            "y": 505
          },
          {
            "id": "n8g4bjuc",
            "kind": "junction",
            "service": "waste",
            "x": 895,
            "y": 505
          }
        ],
        "pipes": [
          {
            "id": "ppdsg1ix2",
            "service": "cold",
            "material": "pex-al",
            "dn": 26,
            "a": {
              "marker": "pm50hm4b7"
            },
            "b": {
              "node": "npunrt5h"
            },
            "route": [
              {
                "k": "w",
                "wall": "w3yse68q",
                "p": [
                  [
                    140,
                    500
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
                    1000,
                    570
                  ],
                  [
                    890,
                    570
                  ],
                  [
                    890,
                    560
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1000,
                "y": 640
              },
              {
                "x": 1000,
                "y": 570
              },
              {
                "x": 890,
                "y": 570
              },
              {
                "x": 890,
                "y": 560
              }
            ]
          },
          {
            "id": "ppegyyxol",
            "service": "cold",
            "material": "pex-al",
            "dn": 26,
            "a": {
              "node": "ny934em5"
            },
            "b": {
              "fixture": "xu0740da",
              "service": "cold"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    810,
                    560
                  ],
                  [
                    730,
                    560
                  ],
                  [
                    730,
                    460
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 730,
                "y": 560
              },
              {
                "x": 730,
                "y": 460
              }
            ]
          },
          {
            "id": "ppfmcpt52",
            "service": "cold",
            "material": "pex-al",
            "dn": 16,
            "a": {
              "fixture": "xj4mn2xc",
              "service": "cold"
            },
            "b": {
              "node": "ny934em5"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    810,
                    460
                  ],
                  [
                    810,
                    560
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 810,
                "y": 460
              },
              {
                "x": 810,
                "y": 560
              }
            ]
          },
          {
            "id": "ppllyg68m",
            "service": "cold",
            "material": "pex-al",
            "dn": 26,
            "a": {
              "node": "npunrt5h"
            },
            "b": {
              "node": "ny934em5"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    890,
                    560
                  ],
                  [
                    810,
                    560
                  ]
                ]
              }
            ]
          },
          {
            "id": "pp589xrjh",
            "service": "cold",
            "material": "pex-al",
            "dn": 16,
            "a": {
              "fixture": "x69c9xmg",
              "service": "cold"
            },
            "b": {
              "node": "npunrt5h"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    890,
                    460
                  ],
                  [
                    890,
                    560
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 890,
                "y": 460
              },
              {
                "x": 890,
                "y": 560
              }
            ]
          },
          {
            "id": "ppgqtp1t5",
            "service": "hot",
            "material": "copper",
            "dn": 22,
            "a": {
              "marker": "pm50hm4b7"
            },
            "b": {
              "node": "nn9eipxz"
            },
            "route": [
              {
                "k": "w",
                "wall": "w3yse68q",
                "p": [
                  [
                    140,
                    800
                  ],
                  [
                    110,
                    800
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
                    1000,
                    540
                  ],
                  [
                    830,
                    540
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1000,
                "y": 640
              },
              {
                "x": 1000,
                "y": 540
              }
            ]
          },
          {
            "id": "pp8x5qu31",
            "service": "hot",
            "material": "copper",
            "dn": 22,
            "a": {
              "node": "nn9eipxz"
            },
            "b": {
              "fixture": "xu0740da",
              "service": "hot"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    830,
                    540
                  ],
                  [
                    830,
                    460
                  ],
                  [
                    740,
                    460
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 830,
                "y": 540
              },
              {
                "x": 830,
                "y": 460
              },
              {
                "x": 740,
                "y": 460
              }
            ]
          },
          {
            "id": "pp0xnetlp",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xj4mn2xc",
              "service": "hot"
            },
            "b": {
              "node": "nn9eipxz"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    830,
                    460
                  ],
                  [
                    830,
                    540
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 830,
                "y": 460
              },
              {
                "x": 830,
                "y": 540
              }
            ]
          },
          {
            "id": "ppwh9g4fm",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "n2ehuksm"
            },
            "b": {
              "node": "n8g4bjuc"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    980,
                    510
                  ],
                  [
                    900,
                    510
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 980,
                "y": 505
              },
              {
                "x": 980,
                "y": 510
              },
              {
                "x": 895,
                "y": 510
              }
            ]
          },
          {
            "id": "pph1mgog0",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "nusv296y"
            },
            "b": {
              "fixture": "xtxig9ai",
              "service": "waste"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    820,
                    510
                  ],
                  [
                    800,
                    530
                  ],
                  [
                    740,
                    530
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 820,
                "y": 510
              },
              {
                "x": 800,
                "y": 530
              },
              {
                "x": 735,
                "y": 530
              }
            ]
          },
          {
            "id": "ppn52uppm",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "xfshz8bz",
              "service": "waste"
            },
            "b": {
              "node": "nusv296y"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    820,
                    530
                  ],
                  [
                    820,
                    510
                  ]
                ]
              }
            ]
          },
          {
            "id": "ppiouych7",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "n8g4bjuc"
            },
            "b": {
              "node": "nusv296y"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    900,
                    510
                  ],
                  [
                    820,
                    510
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 900,
                "y": 505
              },
              {
                "x": 900,
                "y": 510
              },
              {
                "x": 820,
                "y": 510
              }
            ]
          },
          {
            "id": "ppfhqjex4",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "fixture": "xa16i98v",
              "service": "waste"
            },
            "b": {
              "node": "n8g4bjuc"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    900,
                    530
                  ],
                  [
                    900,
                    510
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 900,
                "y": 526.4
              },
              {
                "x": 900,
                "y": 510
              },
              {
                "x": 895,
                "y": 510
              }
            ]
          }
        ],
        "markers": [
          {
            "id": "pm50hm4b7",
            "panelId": "wpovusk90",
            "x": 975,
            "y": 640
          }
        ]
      }
    }
  ],
  "plumbingPanels": [
    {
      "id": "wpovusk90",
      "name": "Water panel",
      "code": "WP1",
      "floor": "Ground floor",
      "room": "Bathroom",
      "devices": [
        {
          "id": "dxxdghpr",
          "kind": "pipe-end",
          "x": 1650,
          "y": 191,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Cold water: Ground floor to branch (2 more)",
          "rot": 180,
          "link": {
            "pipe": "ppjfj0bjb"
          }
        },
        {
          "id": "ddu1aiv6",
          "kind": "pipe-end",
          "x": 1650,
          "y": 730,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Hot water: Ground floor to branch (2 more)",
          "rot": 180,
          "link": {
            "pipe": "ppul3wgrs"
          }
        },
        {
          "id": "dcd0i9cp",
          "kind": "pipe-end",
          "x": 20,
          "y": 755,
          "params": {
            "out": false,
            "src": true
          },
          "on": true,
          "label": "Hot water: Ground floor to WH1 water heater",
          "link": {
            "pipe": "pp15jerpw"
          }
        },
        {
          "id": "do6hpqrs",
          "kind": "pipe-end",
          "x": 1650,
          "y": 241,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Cold water: First floor to branch (2 more)",
          "rot": 180,
          "link": {
            "pipe": "ppdsg1ix2"
          }
        },
        {
          "id": "dg6wggwf",
          "kind": "pipe-end",
          "x": 1650,
          "y": 780,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Hot water: First floor to branch (2 more)",
          "rot": 180,
          "link": {
            "pipe": "ppgqtp1t5"
          }
        },
        {
          "id": "djvss9c7",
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
          "id": "dd2j4j5i",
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
          "id": "d0bo7wwr",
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
          "id": "d4klsqvx",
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
          "id": "d7dnbkzt",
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
          "id": "dwjnhta7",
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
          "id": "dck7l6ix",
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
          "id": "dyb3fza3",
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
          "id": "djzrhomn",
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
          "id": "dgo3h29n",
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
          "id": "d5f10k4v",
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
          "id": "dvgselmr",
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
          "id": "df3ne911",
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
          "id": "dsex94xl",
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
          "id": "drnm4faf",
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
          "id": "d8q9jecw",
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
          "id": "d3w6xsc8",
          "kind": "adapter",
          "x": 977,
          "y": 240,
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
          "id": "df9xgi28",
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
          "id": "da19io39",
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
          "id": "dnv7lbg6",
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
          "id": "dj7ovg6j",
          "kind": "pipe-end",
          "x": 1650,
          "y": 820,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: Ground floor to Living room floor heating supply (0 more)",
          "rot": 180,
          "link": {
            "pipe": "ppy8p700o"
          }
        },
        {
          "id": "d7q990u3",
          "kind": "pipe-end",
          "x": 1650,
          "y": 980,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: Ground floor to Living room floor heating return (0 more)",
          "rot": 180,
          "link": {
            "pipe": "ppcu6axi6"
          }
        },
        {
          "id": "d5gtwt1e",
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
          "id": "d5t4yqrv",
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
          "id": "dm6a1ql5",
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
          "id": "dwmdva8a",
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
          "id": "dxcjupiq",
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
          "id": "dz4ib5oa",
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
          "id": "dqji1h6e",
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
          "id": "dd5uwrza",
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
          "id": "dvsmvym9",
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
          "id": "wqztqn869",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d0bo7wwr",
            "port": "a"
          },
          "to": {
            "device": "dd2j4j5i",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqpz68cck",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d0bo7wwr",
            "port": "b"
          },
          "to": {
            "device": "d4klsqvx",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wqzdn40oc",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d7dnbkzt",
            "port": "a"
          },
          "to": {
            "device": "d4klsqvx",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqwf9w8c6",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dwjnhta7",
            "port": "a"
          },
          "to": {
            "device": "d7dnbkzt",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq1wobx0b",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dck7l6ix",
            "port": "a"
          },
          "to": {
            "device": "dwjnhta7",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqu0dq6zu",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dck7l6ix",
            "port": "b"
          },
          "to": {
            "device": "dyb3fza3",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wq2r55qy9",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "djzrhomn",
            "port": "a"
          },
          "to": {
            "device": "dyb3fza3",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqbj205pd",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "djzrhomn",
            "port": "b"
          },
          "to": {
            "device": "dgo3h29n",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wqt8t176t",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d5f10k4v",
            "port": "a"
          },
          "to": {
            "device": "dgo3h29n",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqoyutods",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d5f10k4v",
            "port": "b"
          },
          "to": {
            "device": "dvgselmr",
            "port": "in"
          },
          "rigid": true
        },
        {
          "id": "wqz1anh53",
          "service": "cold",
          "material": "copper",
          "dn": 35,
          "from": {
            "device": "djvss9c7",
            "port": "out"
          },
          "to": {
            "device": "drnm4faf",
            "port": "a"
          }
        },
        {
          "id": "wqtd3q3q0",
          "service": "cold",
          "material": "pex-al",
          "dn": 26,
          "from": {
            "device": "d8q9jecw",
            "port": "a"
          },
          "to": {
            "device": "dxxdghpr",
            "port": "p"
          }
        },
        {
          "id": "wq1dt36wo",
          "service": "cold",
          "material": "pex-al",
          "dn": 26,
          "from": {
            "device": "d3w6xsc8",
            "port": "a"
          },
          "to": {
            "device": "do6hpqrs",
            "port": "p"
          }
        },
        {
          "id": "wqpl41vri",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "dcd0i9cp",
            "port": "p"
          },
          "to": {
            "device": "df9xgi28",
            "port": "a"
          }
        },
        {
          "id": "wqrgq16ke",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dsex94xl",
            "port": "in"
          },
          "to": {
            "device": "df3ne911",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq7zs3wn1",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "da19io39",
            "port": "a"
          },
          "to": {
            "device": "ddu1aiv6",
            "port": "p"
          }
        },
        {
          "id": "wqirmhox7",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "dnv7lbg6",
            "port": "a"
          },
          "to": {
            "device": "dg6wggwf",
            "port": "p"
          }
        },
        {
          "id": "wqucty3p3",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dd2j4j5i",
            "port": "a"
          },
          "to": {
            "device": "drnm4faf",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqjhglbmn",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dvgselmr",
            "port": "o1"
          },
          "to": {
            "device": "d8q9jecw",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq9odxb4n",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dvgselmr",
            "port": "o2"
          },
          "to": {
            "device": "d3w6xsc8",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqp1n9nbr",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "df3ne911",
            "port": "a"
          },
          "to": {
            "device": "df9xgi28",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq9ayymdw",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dsex94xl",
            "port": "o1"
          },
          "to": {
            "device": "da19io39",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq18z6gvl",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dsex94xl",
            "port": "o2"
          },
          "to": {
            "device": "dnv7lbg6",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqy906f3d",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dwmdva8a",
            "port": "a"
          },
          "to": {
            "device": "dxcjupiq",
            "port": "a"
          }
        },
        {
          "id": "wql8iwdtt",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dz4ib5oa",
            "port": "a"
          },
          "to": {
            "device": "dqji1h6e",
            "port": "a"
          }
        },
        {
          "id": "wq8v5mljk",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dd5uwrza",
            "port": "a"
          },
          "to": {
            "device": "dj7ovg6j",
            "port": "p"
          }
        },
        {
          "id": "wqe557s6g",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dvsmvym9",
            "port": "a"
          },
          "to": {
            "device": "d7q990u3",
            "port": "p"
          }
        },
        {
          "id": "wq09lbblj",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d5gtwt1e",
            "port": "flow"
          },
          "to": {
            "device": "dwmdva8a",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqv63g6kg",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d5t4yqrv",
            "port": "in"
          },
          "to": {
            "device": "dxcjupiq",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqolh0zfx",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d5gtwt1e",
            "port": "return"
          },
          "to": {
            "device": "dz4ib5oa",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqh5u5bz0",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dm6a1ql5",
            "port": "in"
          },
          "to": {
            "device": "dqji1h6e",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqsjmo1ns",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d5t4yqrv",
            "port": "o1"
          },
          "to": {
            "device": "dd5uwrza",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqq2bwwsk",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dm6a1ql5",
            "port": "o1"
          },
          "to": {
            "device": "dvsmvym9",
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
