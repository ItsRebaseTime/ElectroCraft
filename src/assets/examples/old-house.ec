{
  "format": "homecraft",
  "version": 2,
  "name": "Old house",
  "author": "HomeCraft examples",
  "revision": "A",
  "created": "2026-12-08T19:14:59.228Z",
  "modified": "2026-12-08T19:15:02.245Z",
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
    "insulation": "old"
  },
  "panels": [
    {
      "id": "pr9b2dbd",
      "name": "House board",
      "floor": "Ground floor",
      "room": "Utility room",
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
        },
        {
          "id": "g2",
          "modules": 24
        },
        {
          "id": "g3",
          "modules": 24
        },
        {
          "id": "g4",
          "modules": 24
        },
        {
          "id": "g5",
          "modules": 24
        }
      ],
      "items": [
        {
          "id": "idpw54xp",
          "defId": "load",
          "x": 20,
          "y": -238,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 60,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting: WC",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 2 outlets, about 6.8 m, Ground floor",
          "link": {
            "circuit": "cv84x298"
          }
        },
        {
          "id": "i7vbrfph",
          "defId": "load",
          "x": 166,
          "y": -238,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 180,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting: Living room",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 5 outlets, about 13.6 m, Ground floor",
          "link": {
            "circuit": "cjjl6xmm"
          }
        },
        {
          "id": "ibevh3ps",
          "defId": "load",
          "x": 20,
          "y": -336,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 180,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting: Kitchen",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 6 outlets, about 16.9 m, Ground floor",
          "link": {
            "circuit": "cgfiao21"
          }
        },
        {
          "id": "itejngnp",
          "defId": "load",
          "x": 166,
          "y": -336,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 120,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting: Dining room",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 4 outlets, about 12.8 m, Ground floor",
          "link": {
            "circuit": "c78hobng"
          }
        },
        {
          "id": "ixvsgn2m",
          "defId": "load",
          "x": 20,
          "y": -434,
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
          "note": "3x1.5 mm², 5 outlets, about 16.8 m, Ground floor",
          "link": {
            "circuit": "c7iq1tf8"
          }
        },
        {
          "id": "idgi9vai",
          "defId": "load",
          "x": 166,
          "y": -434,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 60,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting: Utility room",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 3 outlets, about 5.7 m, Ground floor",
          "link": {
            "circuit": "cdh6nos7"
          }
        },
        {
          "id": "i94ymsev",
          "defId": "load",
          "x": 20,
          "y": -532,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 60,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting: Pantry",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 2 outlets, about 4.6 m, Ground floor",
          "link": {
            "circuit": "cdytpjs1"
          }
        },
        {
          "id": "i5tl1761",
          "defId": "load",
          "x": 14,
          "y": 416,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 150,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Appliance: S6",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 7.6 m, Ground floor",
          "link": {
            "circuit": "cyvzrd0x"
          }
        },
        {
          "id": "ipz6ak4r",
          "defId": "load",
          "x": 172,
          "y": 416,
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
          "note": "3x1.5 mm², 1 outlet, about 7.1 m, Ground floor",
          "link": {
            "circuit": "cza36fix"
          }
        },
        {
          "id": "iy5z7m5f",
          "defId": "load",
          "x": 14,
          "y": 514,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 150,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Appliance: S9",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 11.5 m, Ground floor",
          "link": {
            "circuit": "ccusttce"
          }
        },
        {
          "id": "igvgi33t",
          "defId": "load",
          "x": 172,
          "y": 514,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 150,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Appliance: S13",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 3.5 m, Ground floor",
          "link": {
            "circuit": "c7pkt2z1"
          }
        },
        {
          "id": "iw7dqmje",
          "defId": "load",
          "x": 14,
          "y": 612,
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
          "note": "3x1.5 mm², 1 outlet, about 1.9 m, Ground floor",
          "link": {
            "circuit": "cvpv9ic9"
          }
        },
        {
          "id": "if8kv9wc",
          "defId": "load",
          "x": 172,
          "y": 612,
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
          "note": "3x1.5 mm², 1 outlet, about 1.9 m, Ground floor",
          "link": {
            "circuit": "cxh2ojef"
          }
        },
        {
          "id": "ix0fa8wc",
          "defId": "load",
          "x": 14,
          "y": 710,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 150,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Appliance: S16",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 1.3 m, Ground floor",
          "link": {
            "circuit": "cpx99n2k"
          }
        },
        {
          "id": "ix2l8sye",
          "defId": "load",
          "x": 172,
          "y": 710,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 150,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Appliance: S17",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 0.4 m, Ground floor",
          "link": {
            "circuit": "c4jrxte8"
          }
        },
        {
          "id": "inky6uof",
          "defId": "load",
          "x": 14,
          "y": 808,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 1200,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Sockets: Living room",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 5 outlets, about 15.9 m, Ground floor",
          "link": {
            "circuit": "cwzg50wd"
          }
        },
        {
          "id": "i6b6s901",
          "defId": "load",
          "x": 172,
          "y": 808,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 900,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Sockets: Kitchen",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 3 outlets, about 12.3 m, Ground floor",
          "link": {
            "circuit": "cjhwwk14"
          }
        },
        {
          "id": "iuplu8k8",
          "defId": "load",
          "x": 14,
          "y": 906,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 600,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Sockets: Dining room",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 3 outlets, about 15.0 m, Ground floor",
          "link": {
            "circuit": "c0rprnc8"
          }
        },
        {
          "id": "ir80g2n2",
          "defId": "load",
          "x": 172,
          "y": 906,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 150,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Sockets: WC",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 2.5 m, Ground floor",
          "link": {
            "circuit": "cp6042p5"
          }
        },
        {
          "id": "iq6oeh2c",
          "defId": "load",
          "x": 14,
          "y": 1004,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 300,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Sockets: Pantry",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 6.7 m, Ground floor",
          "link": {
            "circuit": "cexu6pzc"
          }
        },
        {
          "id": "idjq7213",
          "defId": "load",
          "x": 166,
          "y": -532,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 120,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting: Bedroom 1",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 5 outlets, about 26.2 m, First floor",
          "link": {
            "circuit": "cksqdh30"
          }
        },
        {
          "id": "i7roqkcb",
          "defId": "load",
          "x": 20,
          "y": -630,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 120,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting: Bedroom 2",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 5 outlets, about 18.3 m, First floor",
          "link": {
            "circuit": "cb6q4ro3"
          }
        },
        {
          "id": "il67evy9",
          "defId": "load",
          "x": 166,
          "y": -630,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 120,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting: Bedroom 3",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 5 outlets, about 18.3 m, First floor",
          "link": {
            "circuit": "cufsdcjw"
          }
        },
        {
          "id": "ih8lagh2",
          "defId": "load",
          "x": 20,
          "y": -728,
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
          "note": "3x1.5 mm², 2 outlets, about 9.9 m, First floor",
          "link": {
            "circuit": "cqryxg2w"
          }
        },
        {
          "id": "i0e487sn",
          "defId": "load",
          "x": 166,
          "y": -728,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 120,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting: Shower room",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 3 outlets, about 15.0 m, First floor",
          "link": {
            "circuit": "cucrwizi"
          }
        },
        {
          "id": "ilumz8p1",
          "defId": "load",
          "x": 20,
          "y": -826,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 120,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting: Landing",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 8 outlets, about 31.7 m, First floor",
          "link": {
            "circuit": "c1zzodeu"
          }
        },
        {
          "id": "ii5ad402",
          "defId": "load",
          "x": 166,
          "y": -826,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 120,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting: Bedroom 4",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 3 outlets, about 15.4 m, First floor",
          "link": {
            "circuit": "ci96js0d"
          }
        },
        {
          "id": "imhlr9xx",
          "defId": "load",
          "x": 20,
          "y": -924,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 60,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lighting: Stairs",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 4.5 m, First floor",
          "link": {
            "circuit": "cey672l9"
          }
        },
        {
          "id": "i29ng94b",
          "defId": "load",
          "x": 172,
          "y": 1004,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 1200,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Sockets: Bedroom 1",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 4 outlets, about 28.3 m, First floor",
          "link": {
            "circuit": "cij15qgh"
          }
        },
        {
          "id": "iaa22jbl",
          "defId": "load",
          "x": 14,
          "y": 1102,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 900,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Sockets: Bedroom 2",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 3 outlets, about 13.6 m, First floor",
          "link": {
            "circuit": "cxu61972"
          }
        },
        {
          "id": "imcknz5l",
          "defId": "load",
          "x": 172,
          "y": 1102,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 900,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Sockets: Bedroom 3",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 3 outlets, about 17.2 m, First floor",
          "link": {
            "circuit": "c834rlhh"
          }
        },
        {
          "id": "iljgi9f7",
          "defId": "load",
          "x": 14,
          "y": 1200,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 300,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Sockets: Bathroom",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 2 outlets, about 14.8 m, First floor",
          "link": {
            "circuit": "ckqpq3l7"
          }
        },
        {
          "id": "iwd2p3mr",
          "defId": "load",
          "x": 172,
          "y": 1200,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 450,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Sockets: Shower room",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 3 outlets, about 8.8 m, First floor",
          "link": {
            "circuit": "c3z2hkw5"
          }
        },
        {
          "id": "i5g35ead",
          "defId": "load",
          "x": 14,
          "y": 1298,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 600,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Sockets: Landing",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 2 outlets, about 12.1 m, First floor",
          "link": {
            "circuit": "c8pcdvzo"
          }
        },
        {
          "id": "ie3awymb",
          "defId": "load",
          "x": 172,
          "y": 1298,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 900,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Sockets: Bedroom 4",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 3 outlets, about 22.5 m, First floor",
          "link": {
            "circuit": "ci2ra94z"
          }
        },
        {
          "id": "i8jv1err",
          "defId": "load",
          "x": 14,
          "y": 1396,
          "poleConfig": "1P",
          "params": {
            "kind": "socket",
            "phases": 1,
            "P": 300,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Sockets: Stairs",
          "manufacturer": "",
          "model": "",
          "note": "3x1.5 mm², 1 outlet, about 3.8 m, First floor",
          "link": {
            "circuit": "ck8644ih"
          }
        },
        {
          "id": "idjdhnsb",
          "defId": "load",
          "x": 172,
          "y": 1396,
          "poleConfig": "1P",
          "params": {
            "kind": "generic",
            "phases": 1,
            "P": 10,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Leak shut-off (Water and heating panel)",
          "manufacturer": "",
          "model": "",
          "note": "Plumbing: Electric valve, 24 V",
          "link": {
            "circuit": "plumb:d62zxvym"
          }
        },
        {
          "id": "ia36u594",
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
          "id": "iu5ktlxd",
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
          "id": "ighs0tn1",
          "defId": "bus",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "count": 24,
            "role": "N",
            "In": 100
          },
          "on": true,
          "description": "Neutral bar 1",
          "manufacturer": "",
          "model": "",
          "bar": {
            "section": "main",
            "edge": "top"
          }
        },
        {
          "id": "im513eur",
          "defId": "bus",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "count": 24,
            "role": "N",
            "In": 100
          },
          "on": true,
          "description": "Neutral bar 2",
          "manufacturer": "",
          "model": "",
          "bar": {
            "section": "main",
            "edge": "top"
          }
        },
        {
          "id": "iyrtfuxe",
          "defId": "bus",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "count": 24,
            "role": "PE",
            "In": 100
          },
          "on": true,
          "description": "Earth bar 1",
          "manufacturer": "",
          "model": "",
          "bar": {
            "section": "main",
            "edge": "top"
          }
        },
        {
          "id": "ivgmmawi",
          "defId": "bus",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "count": 24,
            "role": "PE",
            "In": 100
          },
          "on": true,
          "description": "Earth bar 2",
          "manufacturer": "",
          "model": "",
          "bar": {
            "section": "main",
            "edge": "top"
          }
        },
        {
          "id": "iwkxwcy7",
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
          "id": "iojvj90n",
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
          "description": "Lighting: WC",
          "manufacturer": "",
          "model": "",
          "railId": "g0",
          "slot": 4.5
        },
        {
          "id": "icx94tsv",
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
          "slot": 5.5
        },
        {
          "id": "ikfu2u2b",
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
          "slot": 6.5
        },
        {
          "id": "iz36q9jo",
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
          "description": "Lighting: Dining room",
          "manufacturer": "",
          "model": "",
          "railId": "g0",
          "slot": 7.5
        },
        {
          "id": "i9rw69qg",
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
          "id": "ids9d2eg",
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
          "description": "Lighting: Utility room",
          "manufacturer": "",
          "model": "",
          "railId": "g0",
          "slot": 9.5
        },
        {
          "id": "ik81ejj4",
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
          "description": "Lighting: Pantry",
          "manufacturer": "",
          "model": "",
          "railId": "g0",
          "slot": 10.5
        },
        {
          "id": "inv4uvq6",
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
          "id": "i2llxq2m",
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
          "description": "Appliance: S6",
          "manufacturer": "",
          "model": "",
          "railId": "g1",
          "slot": 4.5
        },
        {
          "id": "i0co9q45",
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
          "railId": "g1",
          "slot": 5.5
        },
        {
          "id": "i741ij3d",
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
          "description": "Appliance: S9",
          "manufacturer": "",
          "model": "",
          "railId": "g1",
          "slot": 6.5
        },
        {
          "id": "izdtxdie",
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
          "description": "Appliance: S13",
          "manufacturer": "",
          "model": "",
          "railId": "g1",
          "slot": 7.5
        },
        {
          "id": "iov8xgue",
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
          "slot": 8.5
        },
        {
          "id": "i5ksavd9",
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
          "slot": 9.5
        },
        {
          "id": "iu5irsvv",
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
          "description": "Appliance: S16",
          "manufacturer": "",
          "model": "",
          "railId": "g1",
          "slot": 10.5
        },
        {
          "id": "ihzxo7cc",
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
          "description": "RCD 30 mA 3",
          "manufacturer": "",
          "model": "",
          "railId": "g2",
          "slot": 0
        },
        {
          "id": "i2dbb4ym",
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
          "description": "Appliance: S17",
          "manufacturer": "",
          "model": "",
          "railId": "g2",
          "slot": 4.5
        },
        {
          "id": "i1fwfsr6",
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
          "railId": "g2",
          "slot": 5.5
        },
        {
          "id": "i8uo0phg",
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
          "railId": "g2",
          "slot": 6.5
        },
        {
          "id": "iye4jvso",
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
          "description": "Sockets: Dining room",
          "manufacturer": "",
          "model": "",
          "railId": "g2",
          "slot": 7.5
        },
        {
          "id": "is8kjsd0",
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
          "description": "Sockets: WC",
          "manufacturer": "",
          "model": "",
          "railId": "g2",
          "slot": 8.5
        },
        {
          "id": "i4tssoo6",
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
          "description": "Sockets: Pantry",
          "manufacturer": "",
          "model": "",
          "railId": "g2",
          "slot": 9.5
        },
        {
          "id": "i914ku18",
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
          "description": "Lighting: Bedroom 1",
          "manufacturer": "",
          "model": "",
          "railId": "g2",
          "slot": 10.5
        },
        {
          "id": "io1zmm57",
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
          "description": "RCD 30 mA 4",
          "manufacturer": "",
          "model": "",
          "railId": "g3",
          "slot": 0
        },
        {
          "id": "i2yrwtjm",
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
          "description": "Lighting: Bedroom 2",
          "manufacturer": "",
          "model": "",
          "railId": "g3",
          "slot": 4.5
        },
        {
          "id": "iz3slsld",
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
          "description": "Lighting: Bedroom 3",
          "manufacturer": "",
          "model": "",
          "railId": "g3",
          "slot": 5.5
        },
        {
          "id": "ipf4v7f5",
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
          "railId": "g3",
          "slot": 6.5
        },
        {
          "id": "i3xobqpe",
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
          "description": "Lighting: Shower room",
          "manufacturer": "",
          "model": "",
          "railId": "g3",
          "slot": 7.5
        },
        {
          "id": "iau65h75",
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
          "description": "Lighting: Landing",
          "manufacturer": "",
          "model": "",
          "railId": "g3",
          "slot": 8.5
        },
        {
          "id": "i11fo9em",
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
          "description": "Lighting: Bedroom 4",
          "manufacturer": "",
          "model": "",
          "railId": "g3",
          "slot": 9.5
        },
        {
          "id": "i2f4fdt4",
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
          "description": "Lighting: Stairs",
          "manufacturer": "",
          "model": "",
          "railId": "g3",
          "slot": 10.5
        },
        {
          "id": "i1eiqogm",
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
          "description": "RCD 30 mA 5",
          "manufacturer": "",
          "model": "",
          "railId": "g4",
          "slot": 0
        },
        {
          "id": "i0mknlxw",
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
          "description": "Sockets: Bedroom 1",
          "manufacturer": "",
          "model": "",
          "railId": "g4",
          "slot": 4.5
        },
        {
          "id": "i90193n1",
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
          "description": "Sockets: Bedroom 2",
          "manufacturer": "",
          "model": "",
          "railId": "g4",
          "slot": 5.5
        },
        {
          "id": "in6lue0p",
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
          "description": "Sockets: Bedroom 3",
          "manufacturer": "",
          "model": "",
          "railId": "g4",
          "slot": 6.5
        },
        {
          "id": "ilv6v1cn",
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
          "railId": "g4",
          "slot": 7.5
        },
        {
          "id": "iovfjdkk",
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
          "description": "Sockets: Shower room",
          "manufacturer": "",
          "model": "",
          "railId": "g4",
          "slot": 8.5
        },
        {
          "id": "id0c347z",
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
          "description": "Sockets: Landing",
          "manufacturer": "",
          "model": "",
          "railId": "g4",
          "slot": 9.5
        },
        {
          "id": "igc0uh41",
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
          "description": "Sockets: Bedroom 4",
          "manufacturer": "",
          "model": "",
          "railId": "g4",
          "slot": 10.5
        },
        {
          "id": "ivh1smid",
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
          "description": "RCD 30 mA 6",
          "manufacturer": "",
          "model": "",
          "railId": "g5",
          "slot": 0
        },
        {
          "id": "i63k1rnc",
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
          "description": "Sockets: Stairs",
          "manufacturer": "",
          "model": "",
          "railId": "g5",
          "slot": 4.5
        },
        {
          "id": "iw64ghpd",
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
          "description": "Leak shut-off (Water and heating panel)",
          "manufacturer": "",
          "model": "",
          "railId": "g5",
          "slot": 5.5
        }
      ],
      "wires": [
        {
          "id": "wchppyr6",
          "from": {
            "item": "ia36u594",
            "terminal": "L1"
          },
          "to": {
            "item": "iu5ktlxd",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wwkmfkeb",
          "from": {
            "item": "ia36u594",
            "terminal": "L2"
          },
          "to": {
            "item": "iu5ktlxd",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w5zl3o2s",
          "from": {
            "item": "ia36u594",
            "terminal": "L3"
          },
          "to": {
            "item": "iu5ktlxd",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wzkrfzw5",
          "from": {
            "item": "ia36u594",
            "terminal": "N"
          },
          "to": {
            "item": "iu5ktlxd",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wmi0vqq9",
          "from": {
            "item": "ia36u594",
            "terminal": "PE"
          },
          "to": {
            "item": "iyrtfuxe",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w3efchgz",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B23"
          },
          "to": {
            "item": "im513eur",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w27h4fvf",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B23"
          },
          "to": {
            "item": "ivgmmawi",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wphxscpt",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B0"
          },
          "to": {
            "item": "iwkxwcy7",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wycvjjtw",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B1"
          },
          "to": {
            "item": "iwkxwcy7",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wozp9mhr",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B2"
          },
          "to": {
            "item": "iwkxwcy7",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wzjqsacx",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B3"
          },
          "to": {
            "item": "iwkxwcy7",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w3lh5pe6",
          "from": {
            "item": "iwkxwcy7",
            "terminal": "B3"
          },
          "to": {
            "item": "ighs0tn1",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w4xa6tpy",
          "from": {
            "item": "iwkxwcy7",
            "terminal": "B0"
          },
          "to": {
            "item": "iojvj90n",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wt6gnx2n",
          "from": {
            "item": "iojvj90n",
            "terminal": "B0"
          },
          "to": {
            "item": "idpw54xp",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wlas0frc",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B1"
          },
          "to": {
            "item": "idpw54xp",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w5ju211j",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B1"
          },
          "to": {
            "item": "idpw54xp",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w6mwblfk",
          "from": {
            "item": "iwkxwcy7",
            "terminal": "B1"
          },
          "to": {
            "item": "icx94tsv",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w29amvnj",
          "from": {
            "item": "icx94tsv",
            "terminal": "B0"
          },
          "to": {
            "item": "i7vbrfph",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wdxti0si",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B2"
          },
          "to": {
            "item": "i7vbrfph",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wrjimf0z",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B2"
          },
          "to": {
            "item": "i7vbrfph",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wmamjd06",
          "from": {
            "item": "iwkxwcy7",
            "terminal": "B2"
          },
          "to": {
            "item": "ikfu2u2b",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wyulqnoj",
          "from": {
            "item": "ikfu2u2b",
            "terminal": "B0"
          },
          "to": {
            "item": "ibevh3ps",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w1n1zyxj",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B3"
          },
          "to": {
            "item": "ibevh3ps",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w1y40ihq",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B3"
          },
          "to": {
            "item": "ibevh3ps",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w3m7yzjo",
          "from": {
            "item": "iwkxwcy7",
            "terminal": "B0"
          },
          "to": {
            "item": "iz36q9jo",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w1rl3l3z",
          "from": {
            "item": "iz36q9jo",
            "terminal": "B0"
          },
          "to": {
            "item": "itejngnp",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wxyf1n7q",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B4"
          },
          "to": {
            "item": "itejngnp",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wq7fb2mv",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B4"
          },
          "to": {
            "item": "itejngnp",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wtq64xhs",
          "from": {
            "item": "iwkxwcy7",
            "terminal": "B1"
          },
          "to": {
            "item": "i9rw69qg",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wros6utw",
          "from": {
            "item": "i9rw69qg",
            "terminal": "B0"
          },
          "to": {
            "item": "ixvsgn2m",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wxco59c2",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B5"
          },
          "to": {
            "item": "ixvsgn2m",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wgyi1dgk",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B5"
          },
          "to": {
            "item": "ixvsgn2m",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wts3e3cp",
          "from": {
            "item": "iwkxwcy7",
            "terminal": "B2"
          },
          "to": {
            "item": "ids9d2eg",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w7tb7rbo",
          "from": {
            "item": "ids9d2eg",
            "terminal": "B0"
          },
          "to": {
            "item": "idgi9vai",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wctwvsan",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B6"
          },
          "to": {
            "item": "idgi9vai",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wnf74fhl",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B6"
          },
          "to": {
            "item": "idgi9vai",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "whnw60ey",
          "from": {
            "item": "iwkxwcy7",
            "terminal": "B0"
          },
          "to": {
            "item": "ik81ejj4",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "weff1xz3",
          "from": {
            "item": "ik81ejj4",
            "terminal": "B0"
          },
          "to": {
            "item": "i94ymsev",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w428chgp",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B7"
          },
          "to": {
            "item": "i94ymsev",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wz8pmk4t",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B7"
          },
          "to": {
            "item": "i94ymsev",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "weqhxwqd",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B0"
          },
          "to": {
            "item": "inv4uvq6",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "winctvws",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B1"
          },
          "to": {
            "item": "inv4uvq6",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wcxka2s8",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B2"
          },
          "to": {
            "item": "inv4uvq6",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w8n7bh6q",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B3"
          },
          "to": {
            "item": "inv4uvq6",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wwsiml7e",
          "from": {
            "item": "inv4uvq6",
            "terminal": "B3"
          },
          "to": {
            "item": "ighs0tn1",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w6v01urw",
          "from": {
            "item": "inv4uvq6",
            "terminal": "B1"
          },
          "to": {
            "item": "i2llxq2m",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wuwy5z7m",
          "from": {
            "item": "i2llxq2m",
            "terminal": "B0"
          },
          "to": {
            "item": "i5tl1761",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wj5zcmx8",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B8"
          },
          "to": {
            "item": "i5tl1761",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wjdju9o8",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B8"
          },
          "to": {
            "item": "i5tl1761",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wnbc75gd",
          "from": {
            "item": "inv4uvq6",
            "terminal": "B2"
          },
          "to": {
            "item": "i0co9q45",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wvxj6356",
          "from": {
            "item": "i0co9q45",
            "terminal": "B0"
          },
          "to": {
            "item": "ipz6ak4r",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wqr6ytt8",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B9"
          },
          "to": {
            "item": "ipz6ak4r",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wqez035p",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B9"
          },
          "to": {
            "item": "ipz6ak4r",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wsn69rz0",
          "from": {
            "item": "inv4uvq6",
            "terminal": "B0"
          },
          "to": {
            "item": "i741ij3d",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wbigi6jk",
          "from": {
            "item": "i741ij3d",
            "terminal": "B0"
          },
          "to": {
            "item": "iy5z7m5f",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w8lzug24",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B10"
          },
          "to": {
            "item": "iy5z7m5f",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wbysapb0",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B10"
          },
          "to": {
            "item": "iy5z7m5f",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wgw9orgu",
          "from": {
            "item": "inv4uvq6",
            "terminal": "B1"
          },
          "to": {
            "item": "izdtxdie",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wyyv6mgc",
          "from": {
            "item": "izdtxdie",
            "terminal": "B0"
          },
          "to": {
            "item": "igvgi33t",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wr59dfts",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B11"
          },
          "to": {
            "item": "igvgi33t",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w8tj6gaj",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B11"
          },
          "to": {
            "item": "igvgi33t",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w4rlzwsl",
          "from": {
            "item": "inv4uvq6",
            "terminal": "B2"
          },
          "to": {
            "item": "iov8xgue",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w0kpa9zv",
          "from": {
            "item": "iov8xgue",
            "terminal": "B0"
          },
          "to": {
            "item": "iw7dqmje",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wkqs6mwv",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B12"
          },
          "to": {
            "item": "iw7dqmje",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wujs17p5",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B12"
          },
          "to": {
            "item": "iw7dqmje",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wb3zcv4u",
          "from": {
            "item": "inv4uvq6",
            "terminal": "B0"
          },
          "to": {
            "item": "i5ksavd9",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w05ue5vl",
          "from": {
            "item": "i5ksavd9",
            "terminal": "B0"
          },
          "to": {
            "item": "if8kv9wc",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wwgw25sh",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B13"
          },
          "to": {
            "item": "if8kv9wc",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wosjy4n8",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B13"
          },
          "to": {
            "item": "if8kv9wc",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wx8nfmtm",
          "from": {
            "item": "inv4uvq6",
            "terminal": "B1"
          },
          "to": {
            "item": "iu5irsvv",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wgoro31t",
          "from": {
            "item": "iu5irsvv",
            "terminal": "B0"
          },
          "to": {
            "item": "ix0fa8wc",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w162ytbn",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B14"
          },
          "to": {
            "item": "ix0fa8wc",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w0xfyz61",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B14"
          },
          "to": {
            "item": "ix0fa8wc",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wkkmxe21",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B0"
          },
          "to": {
            "item": "ihzxo7cc",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wzfyxpll",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B1"
          },
          "to": {
            "item": "ihzxo7cc",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w2987t5t",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B2"
          },
          "to": {
            "item": "ihzxo7cc",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wja105wf",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B3"
          },
          "to": {
            "item": "ihzxo7cc",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w9bxp2ui",
          "from": {
            "item": "ihzxo7cc",
            "terminal": "B3"
          },
          "to": {
            "item": "ighs0tn1",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wu5ptm8k",
          "from": {
            "item": "ihzxo7cc",
            "terminal": "B2"
          },
          "to": {
            "item": "i2dbb4ym",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wenyblnl",
          "from": {
            "item": "i2dbb4ym",
            "terminal": "B0"
          },
          "to": {
            "item": "ix2l8sye",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wflwdbkt",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B15"
          },
          "to": {
            "item": "ix2l8sye",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wuwtlpce",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B15"
          },
          "to": {
            "item": "ix2l8sye",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wxdk3swp",
          "from": {
            "item": "ihzxo7cc",
            "terminal": "B0"
          },
          "to": {
            "item": "i1fwfsr6",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wi7yik2d",
          "from": {
            "item": "i1fwfsr6",
            "terminal": "B0"
          },
          "to": {
            "item": "inky6uof",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wtwhzat8",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B16"
          },
          "to": {
            "item": "inky6uof",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wlaq9axe",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B16"
          },
          "to": {
            "item": "inky6uof",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w4rkmhsj",
          "from": {
            "item": "ihzxo7cc",
            "terminal": "B1"
          },
          "to": {
            "item": "i8uo0phg",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wgtp1ei1",
          "from": {
            "item": "i8uo0phg",
            "terminal": "B0"
          },
          "to": {
            "item": "i6b6s901",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "waecvgft",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B17"
          },
          "to": {
            "item": "i6b6s901",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wkxk8uzw",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B17"
          },
          "to": {
            "item": "i6b6s901",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w90viyc7",
          "from": {
            "item": "ihzxo7cc",
            "terminal": "B2"
          },
          "to": {
            "item": "iye4jvso",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wsbyj060",
          "from": {
            "item": "iye4jvso",
            "terminal": "B0"
          },
          "to": {
            "item": "iuplu8k8",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wp1376fo",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B18"
          },
          "to": {
            "item": "iuplu8k8",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wf4m6kxu",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B18"
          },
          "to": {
            "item": "iuplu8k8",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wa1p14or",
          "from": {
            "item": "ihzxo7cc",
            "terminal": "B0"
          },
          "to": {
            "item": "is8kjsd0",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wq5md27g",
          "from": {
            "item": "is8kjsd0",
            "terminal": "B0"
          },
          "to": {
            "item": "ir80g2n2",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wxqvgiis",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B19"
          },
          "to": {
            "item": "ir80g2n2",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wqt0fh8j",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B19"
          },
          "to": {
            "item": "ir80g2n2",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wi6fg4dc",
          "from": {
            "item": "ihzxo7cc",
            "terminal": "B1"
          },
          "to": {
            "item": "i4tssoo6",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wmvvo1aa",
          "from": {
            "item": "i4tssoo6",
            "terminal": "B0"
          },
          "to": {
            "item": "iq6oeh2c",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w0v9qa40",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B20"
          },
          "to": {
            "item": "iq6oeh2c",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wh9m7mp3",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B20"
          },
          "to": {
            "item": "iq6oeh2c",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w33rt7ty",
          "from": {
            "item": "ihzxo7cc",
            "terminal": "B2"
          },
          "to": {
            "item": "i914ku18",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wxxsp3rp",
          "from": {
            "item": "i914ku18",
            "terminal": "B0"
          },
          "to": {
            "item": "idjq7213",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "whrm5gqs",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B21"
          },
          "to": {
            "item": "idjq7213",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wyskrg47",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B21"
          },
          "to": {
            "item": "idjq7213",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wgo38mco",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B0"
          },
          "to": {
            "item": "io1zmm57",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w8i289ix",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B1"
          },
          "to": {
            "item": "io1zmm57",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wurdbw2x",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B2"
          },
          "to": {
            "item": "io1zmm57",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wq02u44o",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B3"
          },
          "to": {
            "item": "io1zmm57",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wc0o2c65",
          "from": {
            "item": "io1zmm57",
            "terminal": "B3"
          },
          "to": {
            "item": "ighs0tn1",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wir74ewe",
          "from": {
            "item": "io1zmm57",
            "terminal": "B0"
          },
          "to": {
            "item": "i2yrwtjm",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "whhvb30d",
          "from": {
            "item": "i2yrwtjm",
            "terminal": "B0"
          },
          "to": {
            "item": "i7roqkcb",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wy2xf8ow",
          "from": {
            "item": "ighs0tn1",
            "terminal": "B22"
          },
          "to": {
            "item": "i7roqkcb",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wrddg445",
          "from": {
            "item": "iyrtfuxe",
            "terminal": "B22"
          },
          "to": {
            "item": "i7roqkcb",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w22793t8",
          "from": {
            "item": "io1zmm57",
            "terminal": "B1"
          },
          "to": {
            "item": "iz3slsld",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w4hqj6lu",
          "from": {
            "item": "iz3slsld",
            "terminal": "B0"
          },
          "to": {
            "item": "il67evy9",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wgowtfui",
          "from": {
            "item": "im513eur",
            "terminal": "B1"
          },
          "to": {
            "item": "il67evy9",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wabb5zd8",
          "from": {
            "item": "ivgmmawi",
            "terminal": "B1"
          },
          "to": {
            "item": "il67evy9",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wee8qbqd",
          "from": {
            "item": "io1zmm57",
            "terminal": "B2"
          },
          "to": {
            "item": "ipf4v7f5",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wmbu7yfo",
          "from": {
            "item": "ipf4v7f5",
            "terminal": "B0"
          },
          "to": {
            "item": "ih8lagh2",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wnazbxb3",
          "from": {
            "item": "im513eur",
            "terminal": "B2"
          },
          "to": {
            "item": "ih8lagh2",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w0b7rl9j",
          "from": {
            "item": "ivgmmawi",
            "terminal": "B2"
          },
          "to": {
            "item": "ih8lagh2",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wzk60mvm",
          "from": {
            "item": "io1zmm57",
            "terminal": "B0"
          },
          "to": {
            "item": "i3xobqpe",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wnhh53s5",
          "from": {
            "item": "i3xobqpe",
            "terminal": "B0"
          },
          "to": {
            "item": "i0e487sn",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w13ixgau",
          "from": {
            "item": "im513eur",
            "terminal": "B3"
          },
          "to": {
            "item": "i0e487sn",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wkieub2p",
          "from": {
            "item": "ivgmmawi",
            "terminal": "B3"
          },
          "to": {
            "item": "i0e487sn",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "watgw4pf",
          "from": {
            "item": "io1zmm57",
            "terminal": "B1"
          },
          "to": {
            "item": "iau65h75",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wadh7dxy",
          "from": {
            "item": "iau65h75",
            "terminal": "B0"
          },
          "to": {
            "item": "ilumz8p1",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wqwsnkjr",
          "from": {
            "item": "im513eur",
            "terminal": "B4"
          },
          "to": {
            "item": "ilumz8p1",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wic2dxdq",
          "from": {
            "item": "ivgmmawi",
            "terminal": "B4"
          },
          "to": {
            "item": "ilumz8p1",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wstge7j2",
          "from": {
            "item": "io1zmm57",
            "terminal": "B2"
          },
          "to": {
            "item": "i11fo9em",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wzoxzvi0",
          "from": {
            "item": "i11fo9em",
            "terminal": "B0"
          },
          "to": {
            "item": "ii5ad402",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wqfq4uxo",
          "from": {
            "item": "im513eur",
            "terminal": "B5"
          },
          "to": {
            "item": "ii5ad402",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wnmjmpa5",
          "from": {
            "item": "ivgmmawi",
            "terminal": "B5"
          },
          "to": {
            "item": "ii5ad402",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "won3ygv7",
          "from": {
            "item": "io1zmm57",
            "terminal": "B0"
          },
          "to": {
            "item": "i2f4fdt4",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wcnwgggu",
          "from": {
            "item": "i2f4fdt4",
            "terminal": "B0"
          },
          "to": {
            "item": "imhlr9xx",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wvnhdfin",
          "from": {
            "item": "im513eur",
            "terminal": "B6"
          },
          "to": {
            "item": "imhlr9xx",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w8e9w5fh",
          "from": {
            "item": "ivgmmawi",
            "terminal": "B6"
          },
          "to": {
            "item": "imhlr9xx",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wq902rig",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B0"
          },
          "to": {
            "item": "i1eiqogm",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wedp7tn6",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B1"
          },
          "to": {
            "item": "i1eiqogm",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "ws7wnlp7",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B2"
          },
          "to": {
            "item": "i1eiqogm",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wqfbbzbx",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B3"
          },
          "to": {
            "item": "i1eiqogm",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "womclynt",
          "from": {
            "item": "i1eiqogm",
            "terminal": "B3"
          },
          "to": {
            "item": "ighs0tn1",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wkc8nomp",
          "from": {
            "item": "i1eiqogm",
            "terminal": "B1"
          },
          "to": {
            "item": "i0mknlxw",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w8g1i2ap",
          "from": {
            "item": "i0mknlxw",
            "terminal": "B0"
          },
          "to": {
            "item": "i29ng94b",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "ww7dm91h",
          "from": {
            "item": "im513eur",
            "terminal": "B7"
          },
          "to": {
            "item": "i29ng94b",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wvv57nt2",
          "from": {
            "item": "ivgmmawi",
            "terminal": "B7"
          },
          "to": {
            "item": "i29ng94b",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "whlvvxzd",
          "from": {
            "item": "i1eiqogm",
            "terminal": "B2"
          },
          "to": {
            "item": "i90193n1",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "woiy8y8a",
          "from": {
            "item": "i90193n1",
            "terminal": "B0"
          },
          "to": {
            "item": "iaa22jbl",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wf96dek7",
          "from": {
            "item": "im513eur",
            "terminal": "B8"
          },
          "to": {
            "item": "iaa22jbl",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w6acyd6b",
          "from": {
            "item": "ivgmmawi",
            "terminal": "B8"
          },
          "to": {
            "item": "iaa22jbl",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wy17blaq",
          "from": {
            "item": "i1eiqogm",
            "terminal": "B0"
          },
          "to": {
            "item": "in6lue0p",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w4m85tpc",
          "from": {
            "item": "in6lue0p",
            "terminal": "B0"
          },
          "to": {
            "item": "imcknz5l",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wpo0k5hn",
          "from": {
            "item": "im513eur",
            "terminal": "B9"
          },
          "to": {
            "item": "imcknz5l",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w8mfs227",
          "from": {
            "item": "ivgmmawi",
            "terminal": "B9"
          },
          "to": {
            "item": "imcknz5l",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w82e5ncj",
          "from": {
            "item": "i1eiqogm",
            "terminal": "B1"
          },
          "to": {
            "item": "ilv6v1cn",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wmf4qlwf",
          "from": {
            "item": "ilv6v1cn",
            "terminal": "B0"
          },
          "to": {
            "item": "iljgi9f7",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w41419s0",
          "from": {
            "item": "im513eur",
            "terminal": "B10"
          },
          "to": {
            "item": "iljgi9f7",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "war451kv",
          "from": {
            "item": "ivgmmawi",
            "terminal": "B10"
          },
          "to": {
            "item": "iljgi9f7",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w27tgm4e",
          "from": {
            "item": "i1eiqogm",
            "terminal": "B2"
          },
          "to": {
            "item": "iovfjdkk",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wxf09vz2",
          "from": {
            "item": "iovfjdkk",
            "terminal": "B0"
          },
          "to": {
            "item": "iwd2p3mr",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wnn3yi3i",
          "from": {
            "item": "im513eur",
            "terminal": "B11"
          },
          "to": {
            "item": "iwd2p3mr",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wpep78h4",
          "from": {
            "item": "ivgmmawi",
            "terminal": "B11"
          },
          "to": {
            "item": "iwd2p3mr",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wc2896pg",
          "from": {
            "item": "i1eiqogm",
            "terminal": "B0"
          },
          "to": {
            "item": "id0c347z",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wuecof6u",
          "from": {
            "item": "id0c347z",
            "terminal": "B0"
          },
          "to": {
            "item": "i5g35ead",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wj8p7qwb",
          "from": {
            "item": "im513eur",
            "terminal": "B12"
          },
          "to": {
            "item": "i5g35ead",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wplm7jum",
          "from": {
            "item": "ivgmmawi",
            "terminal": "B12"
          },
          "to": {
            "item": "i5g35ead",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "woukumfr",
          "from": {
            "item": "i1eiqogm",
            "terminal": "B1"
          },
          "to": {
            "item": "igc0uh41",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wdbfompx",
          "from": {
            "item": "igc0uh41",
            "terminal": "B0"
          },
          "to": {
            "item": "ie3awymb",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w2x4kc1j",
          "from": {
            "item": "im513eur",
            "terminal": "B13"
          },
          "to": {
            "item": "ie3awymb",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w0x2k3qi",
          "from": {
            "item": "ivgmmawi",
            "terminal": "B13"
          },
          "to": {
            "item": "ie3awymb",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w1cl5s98",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B0"
          },
          "to": {
            "item": "ivh1smid",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w1x2hxko",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B1"
          },
          "to": {
            "item": "ivh1smid",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wdr9c06h",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B2"
          },
          "to": {
            "item": "ivh1smid",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wlxap898",
          "from": {
            "item": "iu5ktlxd",
            "terminal": "B3"
          },
          "to": {
            "item": "ivh1smid",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wza1vf4n",
          "from": {
            "item": "ivh1smid",
            "terminal": "B3"
          },
          "to": {
            "item": "ighs0tn1",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wdzalmt5",
          "from": {
            "item": "ivh1smid",
            "terminal": "B2"
          },
          "to": {
            "item": "i63k1rnc",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w4mvzixx",
          "from": {
            "item": "i63k1rnc",
            "terminal": "B0"
          },
          "to": {
            "item": "i8jv1err",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w4r6367z",
          "from": {
            "item": "im513eur",
            "terminal": "B14"
          },
          "to": {
            "item": "i8jv1err",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wskh7slv",
          "from": {
            "item": "ivgmmawi",
            "terminal": "B14"
          },
          "to": {
            "item": "i8jv1err",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wemblvlf",
          "from": {
            "item": "ivh1smid",
            "terminal": "B0"
          },
          "to": {
            "item": "iw64ghpd",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wowta0ey",
          "from": {
            "item": "iw64ghpd",
            "terminal": "B0"
          },
          "to": {
            "item": "idjdhnsb",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w6lhap5t",
          "from": {
            "item": "im513eur",
            "terminal": "B15"
          },
          "to": {
            "item": "idjdhnsb",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w6hycpo6",
          "from": {
            "item": "ivgmmawi",
            "terminal": "B15"
          },
          "to": {
            "item": "idjdhnsb",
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
      "id": "pguj1h0v",
      "name": "Media cabinet",
      "floor": "Ground floor",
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
          "id": "i351en60",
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
          "id": "ibc262v1",
          "defId": "floor_port",
          "x": 9,
          "y": 328,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network cables: RJ1",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, Ground floor",
          "link": {
            "circuit": "ct3jw7uq",
            "point": "pc557hk5",
            "port": 0
          }
        },
        {
          "id": "idzbrc76",
          "defId": "floor_port",
          "x": 67,
          "y": 328,
          "poleConfig": "1P",
          "params": {
            "medium": "coax"
          },
          "on": true,
          "description": "TV cables: TV1",
          "manufacturer": "",
          "model": "",
          "note": "RG6, Ground floor",
          "link": {
            "circuit": "cww1l2e8",
            "point": "pf7u22di",
            "port": 0
          }
        },
        {
          "id": "irjw78jl",
          "defId": "floor_port",
          "x": 125,
          "y": 328,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network cables: RJ1",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, First floor",
          "link": {
            "circuit": "cj70mzhj",
            "point": "pyyhnyb1",
            "port": 0
          }
        },
        {
          "id": "i2xemte3",
          "defId": "floor_port",
          "x": 183,
          "y": 328,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network cables: RJ2",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, First floor",
          "link": {
            "circuit": "cj70mzhj",
            "point": "p9nfemm7",
            "port": 0
          }
        },
        {
          "id": "i2hdcaas",
          "defId": "floor_port",
          "x": 241,
          "y": 328,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network cables: RJ3",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, First floor",
          "link": {
            "circuit": "cj70mzhj",
            "point": "px85ee7h",
            "port": 0
          }
        },
        {
          "id": "iq602lm6",
          "defId": "floor_port",
          "x": 9,
          "y": 364,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network cables: RJ4",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, First floor",
          "link": {
            "circuit": "cj70mzhj",
            "point": "pksngeqp",
            "port": 0
          }
        },
        {
          "id": "icwkstso",
          "defId": "floor_port",
          "x": 67,
          "y": 364,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network cables: RJ5",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, First floor",
          "link": {
            "circuit": "cj70mzhj",
            "point": "plydu8tp",
            "port": 0
          }
        },
        {
          "id": "i4a8llo7",
          "defId": "floor_port",
          "x": 125,
          "y": 364,
          "poleConfig": "1P",
          "params": {
            "medium": "network"
          },
          "on": true,
          "description": "Network cables: RJ6",
          "manufacturer": "",
          "model": "",
          "note": "Cat6, First floor",
          "link": {
            "circuit": "cj70mzhj",
            "point": "pctz6r3x",
            "port": 0
          }
        }
      ],
      "wires": [
        {
          "id": "w7ke6toi",
          "from": {
            "item": "ibc262v1",
            "terminal": "port"
          },
          "to": {
            "item": "i351en60",
            "terminal": "P0_0"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ1"
        },
        {
          "id": "w3auipkv",
          "from": {
            "item": "idzbrc76",
            "terminal": "port"
          },
          "to": {
            "item": "i351en60",
            "terminal": "P0_1"
          },
          "color": "black",
          "nodes": null,
          "section": 0.5,
          "label": "TV1"
        },
        {
          "id": "wk16dz4k",
          "from": {
            "item": "irjw78jl",
            "terminal": "port"
          },
          "to": {
            "item": "i351en60",
            "terminal": "P0_2"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ1"
        },
        {
          "id": "wadm3r5j",
          "from": {
            "item": "i2xemte3",
            "terminal": "port"
          },
          "to": {
            "item": "i351en60",
            "terminal": "P0_3"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ2"
        },
        {
          "id": "wmjzzumg",
          "from": {
            "item": "i2hdcaas",
            "terminal": "port"
          },
          "to": {
            "item": "i351en60",
            "terminal": "P0_4"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ3"
        },
        {
          "id": "wrx82860",
          "from": {
            "item": "iq602lm6",
            "terminal": "port"
          },
          "to": {
            "item": "i351en60",
            "terminal": "P0_5"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ4"
        },
        {
          "id": "wx09vobj",
          "from": {
            "item": "icwkstso",
            "terminal": "port"
          },
          "to": {
            "item": "i351en60",
            "terminal": "P0_6"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ5"
        },
        {
          "id": "wsyuoas0",
          "from": {
            "item": "i4a8llo7",
            "terminal": "port"
          },
          "to": {
            "item": "i351en60",
            "terminal": "P0_7"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ6"
        }
      ],
      "notes": ""
    }
  ],
  "modules": [],
  "connectors": [],
  "floorPlans": [
    {
      "id": "fa4m6fv2",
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
      "w": 1140,
      "h": 940,
      "pxPerM": 100,
      "points": [
        {
          "id": "pjahprx7",
          "kind": "socket",
          "x": 35,
          "y": 100,
          "label": "S1",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "o4aauln7",
            "need": "sockets"
          },
          "note": "beside the sofa"
        },
        {
          "id": "pdlh20tu",
          "kind": "socket",
          "x": 553,
          "y": 230,
          "label": "S2",
          "layer": "walls",
          "count": 3,
          "watts": 150,
          "heightMm": 1000,
          "source": {
            "object": "o4vt7nia",
            "need": "tv-power"
          },
          "note": "behind the TV"
        },
        {
          "id": "pc557hk5",
          "kind": "network",
          "x": 553,
          "y": 215,
          "label": "RJ1",
          "layer": "walls",
          "heightMm": 1000,
          "source": {
            "object": "o4vt7nia",
            "need": "tv-net"
          },
          "note": "TV / media network"
        },
        {
          "id": "pf7u22di",
          "kind": "tv",
          "x": 553,
          "y": 245,
          "label": "TV1",
          "layer": "walls",
          "heightMm": 1000,
          "source": {
            "object": "o4vt7nia",
            "need": "tv-coax"
          },
          "note": "aerial"
        },
        {
          "id": "pja4mc5c",
          "kind": "socket",
          "x": 553,
          "y": 290,
          "label": "S3",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "o4vt7nia",
            "need": "unit-power"
          },
          "note": "for the media devices in the unit"
        },
        {
          "id": "pj0qwg02",
          "kind": "socket",
          "x": 300,
          "y": 35,
          "label": "S4",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "otc9eym9",
            "need": "sockets"
          },
          "note": "beside the armchair"
        },
        {
          "id": "py5ib82o",
          "kind": "socket",
          "x": 386,
          "y": 35,
          "label": "S5",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "o56ubvyz",
            "need": "sockets"
          },
          "note": "beside the armchair"
        },
        {
          "id": "pm2fg668",
          "kind": "socket",
          "x": 685,
          "y": 35,
          "label": "S6",
          "layer": "walls",
          "watts": 150,
          "heightMm": 400,
          "source": {
            "object": "oz3usinv",
            "need": "fridge-power"
          },
          "note": "fridge socket (never switched off)"
        },
        {
          "id": "pen5ve8e",
          "kind": "socket",
          "x": 790,
          "y": 35,
          "label": "S7",
          "layer": "walls",
          "watts": 150,
          "heightMm": 600,
          "source": {
            "object": "oemsy3qm",
            "need": "hob-power"
          },
          "note": "cooker connection (three phase hobs: 5 x 2.5 mm²), behind the hob"
        },
        {
          "id": "p4d4jdgx",
          "kind": "socket",
          "x": 1016,
          "y": 35,
          "label": "S8",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 1100,
          "source": {
            "object": "o801ty6z",
            "need": "counter-power"
          },
          "note": "worktop sockets"
        },
        {
          "id": "pqiouwd1",
          "kind": "socket",
          "x": 1068,
          "y": 35,
          "label": "S9",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "oavz0sth",
            "need": "dw-power"
          },
          "note": "beside the dishwasher"
        },
        {
          "id": "pyjrzfdm",
          "kind": "socket",
          "x": 814,
          "y": 493,
          "label": "S10",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 700,
          "source": {
            "object": "omkds68a",
            "need": "island-power"
          },
          "note": "sockets on the side of the island"
        },
        {
          "id": "pxebvv3r",
          "kind": "socket",
          "x": 266,
          "y": 508,
          "label": "S11",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "od60gzcw",
            "need": "table-power"
          },
          "note": "floor or wall point for the table"
        },
        {
          "id": "pv739cps",
          "kind": "socket",
          "x": 35,
          "y": 840,
          "label": "S12",
          "layer": "walls",
          "watts": 150,
          "heightMm": 1000,
          "source": {
            "object": "oe5p2zyv",
            "need": "sockets"
          },
          "note": "above the chest of drawers (lamp, charger)"
        },
        {
          "id": "pbt37yok",
          "kind": "socket",
          "x": 820,
          "y": 905,
          "label": "S13",
          "layer": "walls",
          "watts": 150,
          "heightMm": 500,
          "source": {
            "object": "o7qq8jva",
            "need": "gas-power"
          },
          "note": "furnace supply (burner, pump, controls)"
        },
        {
          "id": "pgmiwaqg",
          "kind": "socket",
          "x": 748,
          "y": 842,
          "label": "S14",
          "layer": "walls",
          "watts": 150,
          "heightMm": 400,
          "source": {
            "object": "osyl4nxf",
            "need": "wh-power"
          },
          "note": "heater supply"
        },
        {
          "id": "pmjnz2ka",
          "kind": "socket",
          "x": 748,
          "y": 522,
          "label": "S15",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "o7aqotvz",
            "need": "wm-power"
          },
          "note": "beside the washing machine"
        },
        {
          "id": "p7nt0nli",
          "kind": "socket",
          "x": 748,
          "y": 582,
          "label": "S16",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "okwla6m8",
            "need": "wm-power"
          },
          "note": "beside the washing machine"
        },
        {
          "id": "p6uiaip5",
          "kind": "socket",
          "x": 748,
          "y": 674,
          "label": "S17",
          "layer": "walls",
          "watts": 150,
          "heightMm": 1000,
          "source": {
            "object": "ormgr46e",
            "need": "sf-power"
          },
          "note": "softener head"
        },
        {
          "id": "pn1d6fq3",
          "kind": "socket",
          "x": 940,
          "y": 693,
          "label": "S18",
          "layer": "walls",
          "watts": 150,
          "heightMm": 1100,
          "source": {
            "object": "op5fie3m",
            "need": "wb-power"
          },
          "note": "shaver / hair dryer socket (not within 0.6 m of the basin)"
        },
        {
          "id": "pm6p36hw",
          "kind": "light",
          "x": 985,
          "y": 693,
          "label": "L1",
          "layer": "ceiling",
          "watts": 60,
          "heightMm": 1900,
          "source": {
            "object": "op5fie3m",
            "need": "wb-light"
          },
          "note": "mirror light"
        },
        {
          "id": "p7daj09c",
          "kind": "light",
          "x": 110,
          "y": 260,
          "label": "L2",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pr2sp6tg",
          "kind": "light",
          "x": 290,
          "y": 260,
          "label": "L3",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pj3c6wn8",
          "kind": "light",
          "x": 470,
          "y": 260,
          "label": "L4",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pwwtsgxn",
          "kind": "switch",
          "x": 555,
          "y": 493,
          "label": "SW1",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "ppri7yds",
          "kind": "switch",
          "x": 135,
          "y": 493,
          "label": "SW2",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "pxl1dcy9",
          "kind": "light",
          "x": 653,
          "y": 260,
          "label": "L5",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pitksqzg",
          "kind": "light",
          "x": 840,
          "y": 260,
          "label": "L6",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pub7dhx7",
          "kind": "light",
          "x": 1027,
          "y": 260,
          "label": "L7",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "ppbqjl3t",
          "kind": "switch",
          "x": 570,
          "y": 493,
          "label": "SW3",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "pypnvp4h",
          "kind": "switch",
          "x": 815,
          "y": 493,
          "label": "SW4",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "pcpi29we",
          "kind": "switch",
          "x": 1080,
          "y": 493,
          "label": "SW5",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "plq34icy",
          "kind": "socket",
          "x": 1105,
          "y": 370,
          "label": "S19",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 1100,
          "note": "general purpose"
        },
        {
          "id": "pygjq1y6",
          "kind": "switch",
          "x": 1080,
          "y": 508,
          "label": "SW6",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "p05ic3d2",
          "kind": "light",
          "x": 130,
          "y": 710,
          "label": "L8",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pwj3qnwr",
          "kind": "light",
          "x": 350,
          "y": 710,
          "label": "L9",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pjum6gfq",
          "kind": "switch",
          "x": 453,
          "y": 560,
          "label": "SW7",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "pa7ihqb3",
          "kind": "switch",
          "x": 135,
          "y": 508,
          "label": "SW8",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "phbnq64t",
          "kind": "socket",
          "x": 245,
          "y": 905,
          "label": "S20",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "note": "general purpose"
        },
        {
          "id": "pz2pzpn5",
          "kind": "light",
          "x": 600,
          "y": 710,
          "label": "L10",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pi4bmin5",
          "kind": "switch",
          "x": 665,
          "y": 905,
          "label": "SW9",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "pv4jc1xb",
          "kind": "switch",
          "x": 570,
          "y": 508,
          "label": "SW10",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "pn3bnpob",
          "kind": "switch",
          "x": 555,
          "y": 508,
          "label": "SW11",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "pxtegyuz",
          "kind": "switch",
          "x": 468,
          "y": 560,
          "label": "SW12",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "pfjbqcq0",
          "kind": "light",
          "x": 840,
          "y": 710,
          "label": "L11",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "psav4thj",
          "kind": "switch",
          "x": 815,
          "y": 508,
          "label": "SW13",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "pswhglin",
          "kind": "switch",
          "x": 933,
          "y": 770,
          "label": "SW14",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "pv0n9t6y",
          "kind": "light",
          "x": 1030,
          "y": 810,
          "label": "L12",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "p8v7b5f9",
          "kind": "switch",
          "x": 948,
          "y": 770,
          "label": "SW15",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "pjntj3wi",
          "kind": "socket",
          "x": 1105,
          "y": 900,
          "label": "S21",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "note": "general purpose"
        }
      ],
      "panels": [
        {
          "id": "mpygothy",
          "panelId": "pr9b2dbd",
          "x": 748,
          "y": 680
        },
        {
          "id": "mdiqmwc6",
          "panelId": "pguj1h0v",
          "x": 468,
          "y": 880
        }
      ],
      "circuits": [
        {
          "id": "cv84x298",
          "name": "Lighting: WC",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pm6p36hw"
            },
            {
              "x": 990,
              "y": 700
            },
            {
              "x": 1120,
              "y": 700
            },
            {
              "x": 1120,
              "y": 500
            },
            {
              "x": 1090,
              "y": 500
            },
            {
              "point": "pygjq1y6"
            }
          ],
          "layer": "ceiling",
          "panel": "mpygothy",
          "feed": "pm6p36hw",
          "run": [
            {
              "x": 990,
              "y": 700
            },
            {
              "x": 940,
              "y": 700
            },
            {
              "x": 940,
              "y": 680
            }
          ],
          "legs": [
            [
              {
                "k": "w",
                "wall": "w617tp83",
                "p": [
                  [
                    50,
                    1900
                  ],
                  [
                    180,
                    1900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wvgcm132",
                "p": [
                  [
                    680,
                    1900
                  ],
                  [
                    680,
                    1200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w617tp83",
                "p": [
                  [
                    180,
                    1200
                  ],
                  [
                    180,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wvgcm132",
                "p": [
                  [
                    680,
                    1000
                  ],
                  [
                    480,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    1100,
                    1000
                  ],
                  [
                    1070,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w617tp83",
                "p": [
                  [
                    50,
                    1900
                  ],
                  [
                    0,
                    1900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wy40g99b",
                "p": [
                  [
                    200,
                    1900
                  ],
                  [
                    200,
                    2500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w617tp83",
                "p": [
                  [
                    0,
                    2500
                  ],
                  [
                    0,
                    2600
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wy40g99b",
                "p": [
                  [
                    200,
                    2600
                  ],
                  [
                    180,
                    2600
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    940,
                    680
                  ],
                  [
                    740,
                    680
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    180,
                    2600
                  ],
                  [
                    180,
                    1500
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cjjl6xmm",
          "name": "Lighting: Living room",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pwwtsgxn"
            },
            {
              "x": 560,
              "y": 490
            },
            {
              "x": 560,
              "y": 260
            },
            {
              "x": 470,
              "y": 260
            },
            {
              "point": "pj3c6wn8"
            },
            {
              "x": 470,
              "y": 260
            },
            {
              "x": 290,
              "y": 260
            },
            {
              "point": "pr2sp6tg"
            },
            {
              "x": 290,
              "y": 260
            },
            {
              "x": 110,
              "y": 260
            },
            {
              "point": "p7daj09c"
            },
            {
              "x": 110,
              "y": 260
            },
            {
              "x": 140,
              "y": 260
            },
            {
              "x": 140,
              "y": 500
            },
            {
              "x": 130,
              "y": 500
            },
            {
              "point": "ppri7yds"
            }
          ],
          "layer": "walls",
          "panel": "mpygothy",
          "feed": "pwwtsgxn",
          "run": [
            {
              "x": 560,
              "y": 490
            },
            {
              "x": 560,
              "y": 500
            },
            {
              "x": 740,
              "y": 500
            },
            {
              "x": 740,
              "y": 680
            }
          ],
          "legs": [
            [
              {
                "k": "w",
                "wall": "wr1owdt8",
                "p": [
                  [
                    470,
                    1100
                  ],
                  [
                    470,
                    2600
                  ],
                  [
                    240,
                    2600
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    560,
                    260
                  ],
                  [
                    470,
                    260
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
                    260
                  ],
                  [
                    290,
                    260
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    290,
                    260
                  ],
                  [
                    110,
                    260
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    110,
                    260
                  ],
                  [
                    140,
                    260
                  ],
                  [
                    140,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    120,
                    2600
                  ],
                  [
                    110,
                    2600
                  ],
                  [
                    110,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wr1owdt8",
                "p": [
                  [
                    470,
                    1100
                  ],
                  [
                    480,
                    1100
                  ],
                  [
                    480,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    540,
                    2300
                  ],
                  [
                    720,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    0,
                    2300
                  ],
                  [
                    0,
                    1600
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    720,
                    1600
                  ],
                  [
                    720,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    0,
                    1500
                  ],
                  [
                    180,
                    1500
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cgfiao21",
          "name": "Lighting: Kitchen",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "ppbqjl3t"
            },
            {
              "x": 670,
              "y": 500
            },
            {
              "x": 810,
              "y": 500
            },
            {
              "point": "pypnvp4h"
            },
            {
              "x": 810,
              "y": 500
            },
            {
              "x": 810,
              "y": 260
            },
            {
              "x": 840,
              "y": 260
            },
            {
              "point": "pitksqzg"
            },
            {
              "x": 840,
              "y": 260
            },
            {
              "point": "pxl1dcy9"
            },
            {
              "point": "pub7dhx7"
            },
            {
              "x": 1030,
              "y": 260
            },
            {
              "x": 1030,
              "y": 500
            },
            {
              "x": 1090,
              "y": 500
            },
            {
              "point": "pcpi29we"
            }
          ],
          "layer": "walls",
          "panel": "mpygothy",
          "feed": "pypnvp4h",
          "run": [
            {
              "x": 810,
              "y": 500
            },
            {
              "x": 740,
              "y": 500
            },
            {
              "x": 740,
              "y": 680
            }
          ],
          "legs": [
            [
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    650,
                    100
                  ],
                  [
                    650,
                    1000
                  ],
                  [
                    790,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    790,
                    1000
                  ],
                  [
                    790,
                    2600
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    810,
                    500
                  ],
                  [
                    810,
                    260
                  ],
                  [
                    840,
                    260
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    840,
                    260
                  ],
                  [
                    650,
                    260
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    650,
                    260
                  ],
                  [
                    1030,
                    260
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    1030,
                    260
                  ],
                  [
                    1030,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    1010,
                    2600
                  ],
                  [
                    1070,
                    2600
                  ],
                  [
                    1070,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    790,
                    1000
                  ],
                  [
                    720,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    0,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    720,
                    1000
                  ],
                  [
                    720,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    0,
                    1500
                  ],
                  [
                    180,
                    1500
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c78hobng",
          "name": "Lighting: Dining room",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pjum6gfq"
            },
            {
              "x": 460,
              "y": 550
            },
            {
              "x": 460,
              "y": 710
            },
            {
              "x": 350,
              "y": 710
            },
            {
              "point": "pwj3qnwr"
            },
            {
              "x": 350,
              "y": 710
            },
            {
              "x": 130,
              "y": 710
            },
            {
              "point": "p05ic3d2"
            },
            {
              "x": 130,
              "y": 710
            },
            {
              "x": 140,
              "y": 710
            },
            {
              "x": 140,
              "y": 500
            },
            {
              "x": 130,
              "y": 500
            },
            {
              "point": "pa7ihqb3"
            }
          ],
          "layer": "walls",
          "panel": "mpygothy",
          "feed": "pjum6gfq",
          "run": [
            {
              "x": 460,
              "y": 550
            },
            {
              "x": 460,
              "y": 500
            },
            {
              "x": 740,
              "y": 500
            },
            {
              "x": 740,
              "y": 680
            }
          ],
          "legs": [
            [
              {
                "k": "w",
                "wall": "wpw3g9lv",
                "p": [
                  [
                    50,
                    1000
                  ],
                  [
                    50,
                    2600
                  ],
                  [
                    210,
                    2600
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    460,
                    710
                  ],
                  [
                    350,
                    710
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    350,
                    710
                  ],
                  [
                    130,
                    710
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    130,
                    710
                  ],
                  [
                    140,
                    710
                  ],
                  [
                    140,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    120,
                    2600
                  ],
                  [
                    110,
                    2600
                  ],
                  [
                    110,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wpw3g9lv",
                "p": [
                  [
                    50,
                    1000
                  ],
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
                "wall": "w1g35a65",
                "p": [
                  [
                    440,
                    2300
                  ],
                  [
                    720,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    0,
                    2300
                  ],
                  [
                    0,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    720,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    0,
                    1500
                  ],
                  [
                    180,
                    1500
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c7iq1tf8",
          "name": "Lighting: Hall",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pi4bmin5"
            },
            {
              "x": 670,
              "y": 920
            },
            {
              "x": 600,
              "y": 920
            },
            {
              "x": 600,
              "y": 710
            },
            {
              "point": "pz2pzpn5"
            },
            {
              "x": 600,
              "y": 710
            },
            {
              "x": 600,
              "y": 570
            },
            {
              "x": 460,
              "y": 570
            },
            {
              "x": 460,
              "y": 550
            },
            {
              "point": "pxtegyuz"
            },
            {
              "x": 460,
              "y": 550
            },
            {
              "x": 460,
              "y": 500
            },
            {
              "x": 670,
              "y": 500
            },
            {
              "point": "pn3bnpob"
            },
            {
              "x": 670,
              "y": 500
            },
            {
              "point": "pv4jc1xb"
            }
          ],
          "layer": "walls",
          "panel": "mpygothy",
          "feed": "pz2pzpn5",
          "run": [
            {
              "x": 600,
              "y": 710
            },
            {
              "x": 600,
              "y": 550
            },
            {
              "x": 740,
              "y": 550
            },
            {
              "x": 740,
              "y": 680
            }
          ],
          "legs": [
            [
              {
                "k": "w",
                "wall": "w2k87p1h",
                "p": [
                  [
                    450,
                    1000
                  ],
                  [
                    450,
                    2600
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    670,
                    920
                  ],
                  [
                    600,
                    920
                  ],
                  [
                    600,
                    710
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    600,
                    710
                  ],
                  [
                    600,
                    570
                  ],
                  [
                    460,
                    570
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wpw3g9lv",
                "p": [
                  [
                    70,
                    2600
                  ],
                  [
                    50,
                    2600
                  ],
                  [
                    50,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wpw3g9lv",
                "p": [
                  [
                    50,
                    1000
                  ],
                  [
                    0,
                    1000
                  ],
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
                    460,
                    500
                  ],
                  [
                    670,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    650,
                    0
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    650,
                    0
                  ],
                  [
                    650,
                    100
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    600,
                    710
                  ],
                  [
                    600,
                    550
                  ],
                  [
                    740,
                    550
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    50,
                    2600
                  ],
                  [
                    180,
                    2600
                  ],
                  [
                    180,
                    1500
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cdh6nos7",
          "name": "Lighting: Utility room",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "psav4thj"
            },
            {
              "x": 810,
              "y": 500
            },
            {
              "x": 810,
              "y": 710
            },
            {
              "x": 840,
              "y": 710
            },
            {
              "point": "pfjbqcq0"
            },
            {
              "x": 840,
              "y": 710
            },
            {
              "x": 840,
              "y": 770
            },
            {
              "x": 940,
              "y": 770
            },
            {
              "x": 940,
              "y": 760
            },
            {
              "point": "pswhglin"
            }
          ],
          "layer": "walls",
          "panel": "mpygothy",
          "feed": "pfjbqcq0",
          "run": [
            {
              "x": 840,
              "y": 710
            },
            {
              "x": 740,
              "y": 710
            },
            {
              "x": 740,
              "y": 680
            }
          ],
          "legs": [
            [
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    790,
                    1000
                  ],
                  [
                    790,
                    2600
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    810,
                    500
                  ],
                  [
                    810,
                    710
                  ],
                  [
                    840,
                    710
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    840,
                    710
                  ],
                  [
                    840,
                    770
                  ],
                  [
                    940,
                    770
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wy40g99b",
                "p": [
                  [
                    270,
                    2600
                  ],
                  [
                    260,
                    2600
                  ],
                  [
                    260,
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
                    840,
                    710
                  ],
                  [
                    740,
                    710
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    210,
                    2600
                  ],
                  [
                    210,
                    1500
                  ],
                  [
                    180,
                    1500
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cdytpjs1",
          "name": "Lighting: Pantry",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pv0n9t6y"
            },
            {
              "x": 1030,
              "y": 810
            },
            {
              "x": 940,
              "y": 810
            },
            {
              "x": 940,
              "y": 760
            },
            {
              "point": "p8v7b5f9"
            }
          ],
          "layer": "ceiling",
          "panel": "mpygothy",
          "legs": [
            [
              {
                "k": "c",
                "p": [
                  [
                    1030,
                    810
                  ],
                  [
                    940,
                    810
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wy40g99b",
                "p": [
                  [
                    310,
                    2600
                  ],
                  [
                    260,
                    2600
                  ],
                  [
                    260,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wy40g99b",
                "p": [
                  [
                    260,
                    1000
                  ],
                  [
                    200,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w617tp83",
                "p": [
                  [
                    0,
                    1000
                  ],
                  [
                    0,
                    2600
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wy40g99b",
                "p": [
                  [
                    200,
                    2600
                  ],
                  [
                    180,
                    2600
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    940,
                    680
                  ],
                  [
                    740,
                    680
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    180,
                    2600
                  ],
                  [
                    180,
                    1500
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 940,
              "y": 760
            },
            {
              "x": 940,
              "y": 680
            }
          ]
        },
        {
          "id": "cyvzrd0x",
          "name": "Appliance: S6",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pm2fg668"
            }
          ],
          "layer": "walls",
          "panel": "mpygothy",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wduwtp9c",
                "p": [
                  [
                    660,
                    400
                  ],
                  [
                    660,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    680,
                    20
                  ],
                  [
                    680,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    660,
                    0
                  ],
                  [
                    660,
                    900
                  ],
                  [
                    720,
                    900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    0,
                    900
                  ],
                  [
                    170,
                    900
                  ],
                  [
                    170,
                    1000
                  ],
                  [
                    180,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 680,
              "y": 20
            },
            {
              "x": 680,
              "y": 500
            },
            {
              "x": 740,
              "y": 500
            },
            {
              "x": 740,
              "y": 680
            }
          ]
        },
        {
          "id": "cza36fix",
          "name": "Appliance: S7",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pen5ve8e"
            }
          ],
          "layer": "walls",
          "panel": "mpygothy",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wduwtp9c",
                "p": [
                  [
                    770,
                    600
                  ],
                  [
                    770,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    790,
                    20
                  ],
                  [
                    790,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    770,
                    0
                  ],
                  [
                    770,
                    900
                  ],
                  [
                    720,
                    900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    0,
                    900
                  ],
                  [
                    170,
                    900
                  ],
                  [
                    170,
                    1000
                  ],
                  [
                    180,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 790,
              "y": 500
            },
            {
              "x": 740,
              "y": 500
            },
            {
              "x": 740,
              "y": 680
            }
          ]
        },
        {
          "id": "ccusttce",
          "name": "Appliance: S9",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pqiouwd1"
            }
          ],
          "layer": "walls",
          "panel": "mpygothy",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wduwtp9c",
                "p": [
                  [
                    1050,
                    300
                  ],
                  [
                    1100,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wvgcm132",
                "p": [
                  [
                    0,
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
                "wall": "w1g35a65",
                "p": [
                  [
                    1100,
                    300
                  ],
                  [
                    1070,
                    300
                  ],
                  [
                    1070,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    1090,
                    500
                  ],
                  [
                    1090,
                    490
                  ],
                  [
                    810,
                    490
                  ],
                  [
                    810,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    790,
                    0
                  ],
                  [
                    790,
                    900
                  ],
                  [
                    720,
                    900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    0,
                    900
                  ],
                  [
                    170,
                    900
                  ],
                  [
                    170,
                    1000
                  ],
                  [
                    180,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 1070,
              "y": 20
            },
            {
              "x": 1120,
              "y": 20
            },
            {
              "x": 1120,
              "y": 500
            },
            {
              "x": 1090,
              "y": 500
            },
            {
              "x": 1090,
              "y": 490
            },
            {
              "x": 810,
              "y": 490
            },
            {
              "x": 810,
              "y": 500
            },
            {
              "x": 740,
              "y": 500
            },
            {
              "x": 740,
              "y": 680
            }
          ]
        },
        {
          "id": "c7pkt2z1",
          "name": "Appliance: S13",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pbt37yok"
            }
          ],
          "layer": "walls",
          "panel": "mpygothy",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w2k87p1h",
                "p": [
                  [
                    300,
                    500
                  ],
                  [
                    380,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    420,
                    500
                  ],
                  [
                    420,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2k87p1h",
                "p": [
                  [
                    380,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    420,
                    1000
                  ],
                  [
                    180,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 820,
              "y": 920
            },
            {
              "x": 740,
              "y": 920
            },
            {
              "x": 740,
              "y": 680
            }
          ]
        },
        {
          "id": "cvpv9ic9",
          "name": "Appliance: S14",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pgmiwaqg"
            }
          ],
          "layer": "walls",
          "panel": "mpygothy",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    340,
                    400
                  ],
                  [
                    340,
                    1000
                  ],
                  [
                    180,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 740,
              "y": 840
            },
            {
              "x": 740,
              "y": 680
            }
          ]
        },
        {
          "id": "cxh2ojef",
          "name": "Appliance: S15",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pmjnz2ka"
            }
          ],
          "layer": "walls",
          "panel": "mpygothy",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    20,
                    300
                  ],
                  [
                    70,
                    300
                  ],
                  [
                    70,
                    1000
                  ],
                  [
                    180,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 740,
              "y": 520
            },
            {
              "x": 740,
              "y": 680
            }
          ]
        },
        {
          "id": "cpx99n2k",
          "name": "Appliance: S16",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p7nt0nli"
            }
          ],
          "layer": "walls",
          "panel": "mpygothy",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    80,
                    300
                  ],
                  [
                    170,
                    300
                  ],
                  [
                    170,
                    1000
                  ],
                  [
                    180,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 740,
              "y": 580
            },
            {
              "x": 740,
              "y": 680
            }
          ]
        },
        {
          "id": "c4jrxte8",
          "name": "Appliance: S17",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p6uiaip5"
            }
          ],
          "layer": "walls",
          "panel": "mpygothy",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    170,
                    1000
                  ],
                  [
                    180,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 740,
              "y": 670
            },
            {
              "x": 740,
              "y": 680
            }
          ]
        },
        {
          "id": "cwzg50wd",
          "name": "Sockets: Living room",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pjahprx7"
            },
            {
              "x": 20,
              "y": 100
            },
            {
              "x": 20,
              "y": 20
            },
            {
              "x": 300,
              "y": 20
            },
            {
              "point": "pj0qwg02"
            },
            {
              "x": 300,
              "y": 20
            },
            {
              "x": 390,
              "y": 20
            },
            {
              "point": "py5ib82o"
            },
            {
              "x": 390,
              "y": 20
            },
            {
              "x": 560,
              "y": 20
            },
            {
              "x": 560,
              "y": 230
            },
            {
              "point": "pdlh20tu"
            },
            {
              "x": 560,
              "y": 230
            },
            {
              "x": 560,
              "y": 290
            },
            {
              "point": "pja4mc5c"
            }
          ],
          "layer": "walls",
          "panel": "mpygothy",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wuxjvqrx",
                "p": [
                  [
                    820,
                    300
                  ],
                  [
                    900,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wduwtp9c",
                "p": [
                  [
                    0,
                    300
                  ],
                  [
                    280,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wduwtp9c",
                "p": [
                  [
                    280,
                    300
                  ],
                  [
                    370,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wduwtp9c",
                "p": [
                  [
                    370,
                    300
                  ],
                  [
                    540,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wr1owdt8",
                "p": [
                  [
                    0,
                    300
                  ],
                  [
                    0,
                    900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wduwtp9c",
                "p": [
                  [
                    540,
                    900
                  ],
                  [
                    540,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wr1owdt8",
                "p": [
                  [
                    0,
                    1000
                  ],
                  [
                    210,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wr1owdt8",
                "p": [
                  [
                    210,
                    1000
                  ],
                  [
                    210,
                    300
                  ],
                  [
                    270,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wr1owdt8",
                "p": [
                  [
                    270,
                    300
                  ],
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
                    560,
                    490
                  ],
                  [
                    680,
                    490
                  ],
                  [
                    680,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    660,
                    0
                  ],
                  [
                    660,
                    900
                  ],
                  [
                    720,
                    900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    0,
                    900
                  ],
                  [
                    170,
                    900
                  ],
                  [
                    170,
                    1000
                  ],
                  [
                    180,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 560,
              "y": 290
            },
            {
              "x": 560,
              "y": 490
            },
            {
              "x": 680,
              "y": 490
            },
            {
              "x": 680,
              "y": 500
            },
            {
              "x": 740,
              "y": 500
            },
            {
              "x": 740,
              "y": 680
            }
          ]
        },
        {
          "id": "cjhwwk14",
          "name": "Sockets: Kitchen",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p4d4jdgx"
            },
            {
              "x": 1020,
              "y": 20
            },
            {
              "x": 1120,
              "y": 20
            },
            {
              "x": 1120,
              "y": 370
            },
            {
              "point": "plq34icy"
            },
            {
              "x": 1120,
              "y": 370
            },
            {
              "x": 1120,
              "y": 500
            },
            {
              "x": 810,
              "y": 500
            },
            {
              "point": "pyjrzfdm"
            }
          ],
          "layer": "walls",
          "panel": "mpygothy",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wduwtp9c",
                "p": [
                  [
                    1000,
                    1100
                  ],
                  [
                    1100,
                    1100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wvgcm132",
                "p": [
                  [
                    0,
                    1100
                  ],
                  [
                    0,
                    900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wduwtp9c",
                "p": [
                  [
                    1100,
                    900
                  ],
                  [
                    1100,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wvgcm132",
                "p": [
                  [
                    0,
                    700
                  ],
                  [
                    350,
                    700
                  ],
                  [
                    350,
                    1100
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wvgcm132",
                "p": [
                  [
                    350,
                    1100
                  ],
                  [
                    480,
                    1100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    1100,
                    1100
                  ],
                  [
                    1100,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wvgcm132",
                "p": [
                  [
                    480,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    1100,
                    2300
                  ],
                  [
                    780,
                    2300
                  ],
                  [
                    780,
                    700
                  ],
                  [
                    790,
                    700
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    790,
                    700
                  ],
                  [
                    720,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    0,
                    700
                  ],
                  [
                    170,
                    700
                  ],
                  [
                    170,
                    1000
                  ],
                  [
                    180,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 810,
              "y": 500
            },
            {
              "x": 740,
              "y": 500
            },
            {
              "x": 740,
              "y": 680
            }
          ]
        },
        {
          "id": "c0rprnc8",
          "name": "Sockets: Dining room",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pxebvv3r"
            },
            {
              "x": 270,
              "y": 500
            },
            {
              "x": 270,
              "y": 920
            },
            {
              "x": 240,
              "y": 920
            },
            {
              "point": "phbnq64t"
            },
            {
              "x": 240,
              "y": 920
            },
            {
              "x": 20,
              "y": 920
            },
            {
              "x": 20,
              "y": 840
            },
            {
              "point": "pv739cps"
            }
          ],
          "layer": "walls",
          "panel": "mpygothy",
          "feed": "pxebvv3r",
          "run": [
            {
              "x": 270,
              "y": 500
            },
            {
              "x": 740,
              "y": 500
            },
            {
              "x": 740,
              "y": 680
            }
          ],
          "legs": [
            [
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    250,
                    300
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
                    270,
                    500
                  ],
                  [
                    270,
                    920
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2k87p1h",
                "p": [
                  [
                    850,
                    0
                  ],
                  [
                    880,
                    0
                  ],
                  [
                    880,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w2k87p1h",
                "p": [
                  [
                    880,
                    300
                  ],
                  [
                    1100,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuxjvqrx",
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
                "wall": "w2k87p1h",
                "p": [
                  [
                    1100,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuxjvqrx",
                "p": [
                  [
                    0,
                    1000
                  ],
                  [
                    80,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    250,
                    300
                  ],
                  [
                    250,
                    2400
                  ],
                  [
                    720,
                    2400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    0,
                    2400
                  ],
                  [
                    170,
                    2400
                  ],
                  [
                    170,
                    1000
                  ],
                  [
                    180,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cp6042p5",
          "name": "Sockets: WC",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pn1d6fq3"
            }
          ],
          "layer": "walls",
          "panel": "mpygothy",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wy40g99b",
                "p": [
                  [
                    190,
                    1100
                  ],
                  [
                    170,
                    1100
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
                    940,
                    670
                  ],
                  [
                    740,
                    670
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    170,
                    0
                  ],
                  [
                    170,
                    1000
                  ],
                  [
                    180,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 940,
              "y": 670
            },
            {
              "x": 740,
              "y": 670
            },
            {
              "x": 740,
              "y": 680
            }
          ]
        },
        {
          "id": "cexu6pzc",
          "name": "Sockets: Pantry",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pjntj3wi"
            }
          ],
          "layer": "walls",
          "panel": "mpygothy",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wvgcm132",
                "p": [
                  [
                    880,
                    300
                  ],
                  [
                    900,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2k87p1h",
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
                "wall": "wvgcm132",
                "p": [
                  [
                    900,
                    800
                  ],
                  [
                    900,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2k87p1h",
                "p": [
                  [
                    0,
                    1000
                  ],
                  [
                    380,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    420,
                    1000
                  ],
                  [
                    180,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 1120,
              "y": 900
            },
            {
              "x": 1120,
              "y": 920
            },
            {
              "x": 740,
              "y": 920
            },
            {
              "x": 740,
              "y": 680
            }
          ]
        },
        {
          "id": "ct3jw7uq",
          "name": "Network cables",
          "medium": "network",
          "topology": "star",
          "cable": "Cat6",
          "color": "#2563eb",
          "nodes": [
            {
              "point": "pc557hk5"
            }
          ],
          "layer": "walls",
          "panel": "mdiqmwc6",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wr1owdt8",
                "p": [
                  [
                    200,
                    1000
                  ],
                  [
                    200,
                    2600
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    560,
                    220
                  ],
                  [
                    570,
                    220
                  ],
                  [
                    570,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    550,
                    2600
                  ],
                  [
                    440,
                    2600
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wpw3g9lv",
                "p": [
                  [
                    0,
                    2600
                  ],
                  [
                    0,
                    2400
                  ],
                  [
                    370,
                    2400
                  ],
                  [
                    370,
                    1000
                  ],
                  [
                    380,
                    1000
                  ]
                ]
              }
            ]
          ],
          "bends": {
            "pc557hk5": [
              {
                "x": 560,
                "y": 220
              },
              {
                "x": 570,
                "y": 220
              },
              {
                "x": 570,
                "y": 500
              },
              {
                "x": 460,
                "y": 500
              },
              {
                "x": 460,
                "y": 880
              }
            ]
          }
        },
        {
          "id": "cww1l2e8",
          "name": "TV cables",
          "medium": "coax",
          "topology": "star",
          "cable": "RG6",
          "color": "#9333ea",
          "nodes": [
            {
              "point": "pf7u22di"
            }
          ],
          "layer": "walls",
          "panel": "mdiqmwc6",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wr1owdt8",
                "p": [
                  [
                    230,
                    1000
                  ],
                  [
                    230,
                    2500
                  ],
                  [
                    480,
                    2500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    540,
                    2500
                  ],
                  [
                    440,
                    2500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wpw3g9lv",
                "p": [
                  [
                    0,
                    2500
                  ],
                  [
                    380,
                    2500
                  ],
                  [
                    380,
                    1000
                  ]
                ]
              }
            ]
          ],
          "bends": {
            "pf7u22di": [
              {
                "x": 560,
                "y": 250
              },
              {
                "x": 560,
                "y": 500
              },
              {
                "x": 460,
                "y": 500
              },
              {
                "x": 460,
                "y": 880
              }
            ]
          }
        }
      ],
      "ceilingHeightMm": 2600,
      "walls": [
        {
          "id": "wduwtp9c",
          "x1": 20,
          "y1": 20,
          "x2": 1120,
          "y2": 20,
          "thicknessMm": 300,
          "heightMm": 2600
        },
        {
          "id": "wvgcm132",
          "x1": 1120,
          "y1": 20,
          "x2": 1120,
          "y2": 920,
          "thicknessMm": 300,
          "heightMm": 2600
        },
        {
          "id": "w2k87p1h",
          "x1": 1120,
          "y1": 920,
          "x2": 20,
          "y2": 920,
          "thicknessMm": 300,
          "heightMm": 2600
        },
        {
          "id": "wuxjvqrx",
          "x1": 20,
          "y1": 920,
          "x2": 20,
          "y2": 20,
          "thicknessMm": 300,
          "heightMm": 2600
        },
        {
          "id": "w1g35a65",
          "x1": 20,
          "y1": 500,
          "x2": 1120,
          "y2": 500,
          "thicknessMm": 150,
          "heightMm": 2600
        },
        {
          "id": "wr1owdt8",
          "x1": 560,
          "y1": 20,
          "x2": 560,
          "y2": 500,
          "thicknessMm": 150,
          "heightMm": 2600
        },
        {
          "id": "wpw3g9lv",
          "x1": 460,
          "y1": 500,
          "x2": 460,
          "y2": 920,
          "thicknessMm": 150,
          "heightMm": 2600
        },
        {
          "id": "wuyl6t6j",
          "x1": 740,
          "y1": 500,
          "x2": 740,
          "y2": 920,
          "thicknessMm": 150,
          "heightMm": 2600
        },
        {
          "id": "wy40g99b",
          "x1": 940,
          "y1": 500,
          "x2": 940,
          "y2": 920,
          "thicknessMm": 150,
          "heightMm": 2600
        },
        {
          "id": "w617tp83",
          "x1": 940,
          "y1": 700,
          "x2": 1120,
          "y2": 700,
          "thicknessMm": 150,
          "heightMm": 2600
        }
      ],
      "rooms": [
        {
          "id": "r011",
          "x": 290,
          "y": 260,
          "name": "Living room"
        },
        {
          "id": "r17",
          "x": 840,
          "y": 260,
          "name": "Kitchen"
        },
        {
          "id": "r211",
          "x": 240,
          "y": 710,
          "name": "Dining room"
        },
        {
          "id": "r34",
          "x": 600,
          "y": 710,
          "name": "Hall"
        },
        {
          "id": "r412",
          "x": 840,
          "y": 710,
          "name": "Utility room"
        },
        {
          "id": "r52",
          "x": 1030,
          "y": 600,
          "name": "WC"
        },
        {
          "id": "r66",
          "x": 1030,
          "y": 810,
          "name": "Pantry"
        }
      ],
      "openings": [
        {
          "id": "o592nr8q",
          "wallId": "w2k87p1h",
          "kind": "door",
          "t": 0.4727272727272727,
          "widthMm": 1000,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "oojgfew9",
          "wallId": "w1g35a65",
          "kind": "door",
          "t": 0.44545454545454544,
          "widthMm": 900,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "left"
        },
        {
          "id": "oxmdxo92",
          "wallId": "w1g35a65",
          "kind": "door",
          "t": 0.5363636363636364,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "o5of4mgt",
          "wallId": "wpw3g9lv",
          "kind": "door",
          "t": 0.2857142857142857,
          "widthMm": 900,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "oglo4zfd",
          "wallId": "w1g35a65",
          "kind": "door",
          "t": 0.7727272727272727,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "o90y0db0",
          "wallId": "w1g35a65",
          "kind": "door",
          "t": 0.9181818181818182,
          "widthMm": 700,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "left"
        },
        {
          "id": "ozemmx6b",
          "wallId": "wy40g99b",
          "kind": "door",
          "t": 0.7619047619047619,
          "widthMm": 700,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "os8f5iqq",
          "wallId": "w1g35a65",
          "kind": "door",
          "t": 0.16363636363636364,
          "widthMm": 1000,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "none"
        },
        {
          "id": "opmwxmtw",
          "wallId": "wduwtp9c",
          "kind": "window",
          "t": 0.24545454545454545,
          "widthMm": 2000,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "olx0peal",
          "wallId": "wuxjvqrx",
          "kind": "window",
          "t": 0.7333333333333333,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "osstrxfx",
          "wallId": "wduwtp9c",
          "kind": "window",
          "t": 0.8,
          "widthMm": 2000,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "oh4qqiyq",
          "wallId": "wvgcm132",
          "kind": "window",
          "t": 0.26666666666666666,
          "widthMm": 1400,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "oj1ugjoz",
          "wallId": "wuxjvqrx",
          "kind": "window",
          "t": 0.23333333333333334,
          "widthMm": 1400,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "ope2450u",
          "wallId": "w2k87p1h",
          "kind": "window",
          "t": 0.8,
          "widthMm": 1600,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "o07y0cqt",
          "wallId": "w2k87p1h",
          "kind": "window",
          "t": 0.3,
          "widthMm": 600,
          "heightMm": 600,
          "sillMm": 1300
        },
        {
          "id": "odua5c2c",
          "wallId": "wvgcm132",
          "kind": "window",
          "t": 0.6444444444444445,
          "widthMm": 600,
          "heightMm": 600,
          "sillMm": 1300
        },
        {
          "id": "o6dwrsug",
          "wallId": "wvgcm132",
          "kind": "window",
          "t": 0.8777777777777778,
          "widthMm": 600,
          "heightMm": 600,
          "sillMm": 1300
        }
      ],
      "stairs": [
        {
          "id": "stwdxvw3",
          "kind": "straight",
          "x": 690,
          "y": 710,
          "widthMm": 800,
          "lengthMm": 3000,
          "radiusMm": 1000,
          "angle": 270,
          "turn": "ccw"
        }
      ],
      "objects": [
        {
          "id": "o4aauln7",
          "def": "sofa",
          "x": 80,
          "y": 230,
          "rot": 270,
          "label": "Sofa 1",
          "attach": {
            "wall": "wuxjvqrx",
            "side": -1
          }
        },
        {
          "id": "o4vt7nia",
          "def": "tv-unit",
          "x": 532.5,
          "y": 230,
          "rot": 90,
          "label": "TV 1",
          "attach": {
            "wall": "wr1owdt8",
            "side": -1
          }
        },
        {
          "id": "oso5ddma",
          "def": "coffee-table",
          "x": 290,
          "y": 230,
          "rot": 90,
          "label": "Coffee 1"
        },
        {
          "id": "otc9eym9",
          "def": "armchair",
          "x": 232,
          "y": 77.5,
          "rot": 0,
          "label": "Armchair 1",
          "attach": {
            "wall": "wduwtp9c",
            "side": -1
          }
        },
        {
          "id": "o56ubvyz",
          "def": "armchair",
          "x": 318,
          "y": 77.5,
          "rot": 0,
          "label": "Armchair 2",
          "attach": {
            "wall": "wduwtp9c",
            "side": -1
          }
        },
        {
          "id": "oxbjv3mh",
          "def": "bookshelf",
          "x": 440,
          "y": 50,
          "rot": 0,
          "label": "Bookshelf 1",
          "attach": {
            "wall": "wduwtp9c",
            "side": -1
          }
        },
        {
          "id": "okrsv7to",
          "def": "hvac-radiator",
          "x": 360,
          "y": 487.5,
          "rot": 180,
          "label": "Panel 1",
          "params": {
            "width": 1600,
            "type": 33
          },
          "attach": {
            "wall": "w1g35a65",
            "side": 1
          }
        },
        {
          "id": "o0xzezzi",
          "def": "tall-cabinet",
          "x": 610,
          "y": 65,
          "rot": 0,
          "label": "Tall 1",
          "attach": {
            "wall": "wduwtp9c",
            "side": -1
          }
        },
        {
          "id": "oz3usinv",
          "def": "fridge",
          "x": 670,
          "y": 67.5,
          "rot": 0,
          "label": "Fridge-freez 1",
          "attach": {
            "wall": "wduwtp9c",
            "side": -1
          }
        },
        {
          "id": "o6fcnj39",
          "def": "base-cabinet",
          "x": 730,
          "y": 65,
          "rot": 0,
          "label": "Base 1",
          "attach": {
            "wall": "wduwtp9c",
            "side": -1
          }
        },
        {
          "id": "oemsy3qm",
          "def": "hob",
          "x": 790,
          "y": 61,
          "rot": 0,
          "label": "Hob 1",
          "attach": {
            "wall": "wduwtp9c",
            "side": -1
          }
        },
        {
          "id": "o4s37ktu",
          "def": "base-cabinet",
          "x": 850,
          "y": 65,
          "rot": 0,
          "label": "Base 2",
          "attach": {
            "wall": "wduwtp9c",
            "side": -1
          }
        },
        {
          "id": "o801ty6z",
          "def": "kitchen-sink",
          "x": 940,
          "y": 65,
          "rot": 0,
          "label": "Kitchen 1",
          "attach": {
            "wall": "wduwtp9c",
            "side": -1
          }
        },
        {
          "id": "oavz0sth",
          "def": "dishwasher",
          "x": 1030,
          "y": 65,
          "rot": 0,
          "label": "Dishwasher 1",
          "attach": {
            "wall": "wduwtp9c",
            "side": -1
          }
        },
        {
          "id": "omkds68a",
          "def": "kitchen-island",
          "x": 840,
          "y": 280,
          "rot": 0,
          "label": "Kitchen 2"
        },
        {
          "id": "oowslqrj",
          "def": "chair",
          "x": 770,
          "y": 375,
          "rot": 180,
          "label": "Chair 1"
        },
        {
          "id": "oam77xjs",
          "def": "chair",
          "x": 840,
          "y": 375,
          "rot": 180,
          "label": "Chair 2"
        },
        {
          "id": "ov4gu66q",
          "def": "chair",
          "x": 910,
          "y": 375,
          "rot": 180,
          "label": "Chair 3"
        },
        {
          "id": "oqzflj6d",
          "def": "hvac-radiator",
          "x": 1100,
          "y": 260,
          "rot": 90,
          "label": "Panel 2",
          "params": {
            "width": 1600,
            "type": 33
          },
          "attach": {
            "wall": "wvgcm132",
            "side": -1
          }
        },
        {
          "id": "od60gzcw",
          "def": "dining-table",
          "x": 240,
          "y": 710,
          "rot": 0,
          "label": "Dining 1",
          "params": {
            "width": 2000,
            "depth": 1000
          }
        },
        {
          "id": "obi6n4ut",
          "def": "chair",
          "x": 170,
          "y": 630,
          "rot": 0,
          "label": "Chair 4"
        },
        {
          "id": "o9ot32oe",
          "def": "chair",
          "x": 240,
          "y": 630,
          "rot": 0,
          "label": "Chair 5"
        },
        {
          "id": "o75e0a6o",
          "def": "chair",
          "x": 310,
          "y": 630,
          "rot": 0,
          "label": "Chair 6"
        },
        {
          "id": "o2xrlo4m",
          "def": "chair",
          "x": 170,
          "y": 790,
          "rot": 180,
          "label": "Chair 7"
        },
        {
          "id": "o4vtwv94",
          "def": "chair",
          "x": 240,
          "y": 790,
          "rot": 180,
          "label": "Chair 8"
        },
        {
          "id": "ockopsen",
          "def": "chair",
          "x": 310,
          "y": 790,
          "rot": 180,
          "label": "Chair 9"
        },
        {
          "id": "oe5p2zyv",
          "def": "dresser",
          "x": 57.5,
          "y": 840,
          "rot": 270,
          "label": "Chest 1",
          "attach": {
            "wall": "wuxjvqrx",
            "side": -1
          }
        },
        {
          "id": "ol814isy",
          "def": "hvac-radiator",
          "x": 230,
          "y": 900,
          "rot": 180,
          "label": "Panel 3",
          "params": {
            "width": 1200,
            "type": 33
          },
          "attach": {
            "wall": "w2k87p1h",
            "side": -1
          }
        },
        {
          "id": "o1fc4eq5",
          "def": "wardrobe",
          "x": 497.5,
          "y": 790,
          "rot": 270,
          "label": "Wardrobe 1",
          "params": {
            "width": 1000
          },
          "attach": {
            "wall": "wpw3g9lv",
            "side": 1
          }
        },
        {
          "id": "ozk2d5qx",
          "def": "hvac-radiator",
          "x": 510,
          "y": 900,
          "rot": 180,
          "label": "Panel 4",
          "params": {
            "width": 700,
            "type": 33
          },
          "attach": {
            "wall": "w2k87p1h",
            "side": -1
          }
        },
        {
          "id": "o7qq8jva",
          "def": "hvac-furnace-gas",
          "x": 820,
          "y": 872.5,
          "rot": 180,
          "label": "Gas 1",
          "attach": {
            "wall": "w2k87p1h",
            "side": -1
          }
        },
        {
          "id": "osyl4nxf",
          "def": "water-heater",
          "x": 770,
          "y": 842,
          "rot": 270,
          "label": "Water 1",
          "params": {
            "litres": 150
          },
          "attach": {
            "wall": "wuyl6t6j",
            "side": 1
          }
        },
        {
          "id": "o4ipspv1",
          "def": "hvac-chimney",
          "x": 885,
          "y": 880,
          "rot": 0,
          "label": "Chimney 1"
        },
        {
          "id": "o7aqotvz",
          "def": "washer",
          "x": 777.5,
          "y": 560,
          "rot": 270,
          "label": "Washing 1",
          "attach": {
            "wall": "wuyl6t6j",
            "side": 1
          }
        },
        {
          "id": "okwla6m8",
          "def": "washer",
          "x": 777.5,
          "y": 620,
          "rot": 270,
          "label": "Washing 2",
          "attach": {
            "wall": "wuyl6t6j",
            "side": 1
          }
        },
        {
          "id": "ormgr46e",
          "def": "softener",
          "x": 765,
          "y": 674,
          "rot": 270,
          "label": "Water 2",
          "attach": {
            "wall": "wuyl6t6j",
            "side": 1
          }
        },
        {
          "id": "op5fie3m",
          "def": "basin",
          "x": 985,
          "y": 669.5,
          "rot": 180,
          "label": "Wash 1",
          "attach": {
            "wall": "w617tp83",
            "side": 1
          }
        },
        {
          "id": "om8fi1ru",
          "def": "wc",
          "x": 1049,
          "y": 660,
          "rot": 180,
          "label": "WC 1",
          "attach": {
            "wall": "w617tp83",
            "side": 1
          }
        },
        {
          "id": "o4s9t15f",
          "def": "hvac-radiator",
          "x": 1100,
          "y": 550,
          "rot": 90,
          "label": "Panel 5",
          "params": {
            "width": 600
          },
          "attach": {
            "wall": "wvgcm132",
            "side": -1
          }
        },
        {
          "id": "of14fga0",
          "def": "bookshelf",
          "x": 995,
          "y": 722.5,
          "rot": 0,
          "label": "Bookshelf 2",
          "params": {
            "width": 700
          },
          "attach": {
            "wall": "w617tp83",
            "side": -1
          }
        },
        {
          "id": "ot6qb998",
          "def": "bookshelf",
          "x": 1065,
          "y": 722.5,
          "rot": 0,
          "label": "Bookshelf 3",
          "params": {
            "width": 700
          },
          "attach": {
            "wall": "w617tp83",
            "side": -1
          }
        }
      ],
      "plumbing": {
        "fixtures": [
          {
            "id": "xwg7y3rz",
            "kind": "valve",
            "appliance": "radiator",
            "x": 288,
            "y": 493,
            "label": "RA1",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "okrsv7to",
              "need": "rad-flow"
            },
            "flowLpm": 1.8
          },
          {
            "id": "xcut9z3v",
            "kind": "valve",
            "appliance": "radiator",
            "x": 432,
            "y": 493,
            "label": "RA2",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "okrsv7to",
              "need": "rad-return"
            },
            "flowLpm": 1.8
          },
          {
            "id": "xpsgjy2r",
            "kind": "faucet",
            "appliance": "kitchen-sink",
            "x": 921,
            "y": 35,
            "label": "KS1",
            "heightMm": 550,
            "source": {
              "object": "o801ty6z",
              "need": "sink-cold"
            }
          },
          {
            "id": "xbqv4wd2",
            "kind": "siphon",
            "appliance": "kitchen-sink",
            "x": 921,
            "y": 35,
            "label": "KS2",
            "heightMm": 450,
            "source": {
              "object": "o801ty6z",
              "need": "sink-waste"
            }
          },
          {
            "id": "xht847xx",
            "kind": "valve",
            "appliance": "dishwasher",
            "x": 1068,
            "y": 35,
            "label": "DW1",
            "heightMm": 300,
            "source": {
              "object": "oavz0sth",
              "need": "dw-cold"
            }
          },
          {
            "id": "xrm2kv0e",
            "kind": "siphon",
            "appliance": "dishwasher",
            "x": 1068,
            "y": 35,
            "label": "DW2",
            "heightMm": 300,
            "source": {
              "object": "oavz0sth",
              "need": "dw-waste"
            }
          },
          {
            "id": "xuztpr6e",
            "kind": "valve",
            "appliance": "radiator",
            "x": 1105,
            "y": 332,
            "label": "RA3",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oqzflj6d",
              "need": "rad-flow"
            },
            "flowLpm": 1.8
          },
          {
            "id": "xk2wans3",
            "kind": "valve",
            "appliance": "radiator",
            "x": 1105,
            "y": 188,
            "label": "RA4",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oqzflj6d",
              "need": "rad-return"
            },
            "flowLpm": 1.8
          },
          {
            "id": "x3q7bh5q",
            "kind": "valve",
            "appliance": "radiator",
            "x": 176,
            "y": 905,
            "label": "RA5",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "ol814isy",
              "need": "rad-flow"
            },
            "flowLpm": 1.3
          },
          {
            "id": "xf5xl7pk",
            "kind": "valve",
            "appliance": "radiator",
            "x": 284,
            "y": 905,
            "label": "RA6",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "ol814isy",
              "need": "rad-return"
            },
            "flowLpm": 1.3
          },
          {
            "id": "xmgt5q1c",
            "kind": "valve",
            "appliance": "radiator",
            "x": 479,
            "y": 905,
            "label": "RA7",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "ozk2d5qx",
              "need": "rad-flow"
            },
            "flowLpm": 0.8
          },
          {
            "id": "x2556cbm",
            "kind": "valve",
            "appliance": "radiator",
            "x": 534,
            "y": 905,
            "label": "RA8",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "ozk2d5qx",
              "need": "rad-return"
            },
            "flowLpm": 0.8
          },
          {
            "id": "x4r0tysu",
            "kind": "valve",
            "appliance": "furnace",
            "x": 832,
            "y": 905,
            "label": "FU1",
            "service": "heat",
            "heightMm": 200,
            "source": {
              "object": "o7qq8jva",
              "need": "gas-flow"
            },
            "flowLpm": 17.2
          },
          {
            "id": "x8xjkbha",
            "kind": "valve",
            "appliance": "furnace",
            "x": 820,
            "y": 905,
            "label": "FU2",
            "service": "heat",
            "heightMm": 200,
            "source": {
              "object": "o7qq8jva",
              "need": "gas-return"
            },
            "flowLpm": 17.2
          },
          {
            "id": "xa6d7ec8",
            "kind": "siphon",
            "appliance": "furnace",
            "x": 802,
            "y": 905,
            "label": "FU3",
            "heightMm": 60,
            "source": {
              "object": "o7qq8jva",
              "need": "gas-waste"
            }
          },
          {
            "id": "xsq5czql",
            "kind": "faucet",
            "appliance": "water-heater",
            "x": 748,
            "y": 842,
            "label": "WH1",
            "heightMm": 120,
            "source": {
              "object": "osyl4nxf",
              "need": "wh-cold"
            }
          },
          {
            "id": "xl73hr6p",
            "kind": "valve",
            "appliance": "washer",
            "x": 748,
            "y": 522,
            "label": "WM1",
            "heightMm": 600,
            "source": {
              "object": "o7aqotvz",
              "need": "wm-cold"
            }
          },
          {
            "id": "xb81wlxy",
            "kind": "siphon",
            "appliance": "washer",
            "x": 748,
            "y": 522,
            "label": "WM2",
            "heightMm": 600,
            "source": {
              "object": "o7aqotvz",
              "need": "wm-waste"
            }
          },
          {
            "id": "x97dvf20",
            "kind": "valve",
            "appliance": "washer",
            "x": 748,
            "y": 582,
            "label": "WM3",
            "heightMm": 600,
            "source": {
              "object": "okwla6m8",
              "need": "wm-cold"
            }
          },
          {
            "id": "xvzops8v",
            "kind": "siphon",
            "appliance": "washer",
            "x": 748,
            "y": 582,
            "label": "WM4",
            "heightMm": 600,
            "source": {
              "object": "okwla6m8",
              "need": "wm-waste"
            }
          },
          {
            "id": "xnnz1csx",
            "kind": "valve",
            "appliance": "other",
            "x": 748,
            "y": 681,
            "label": "X1",
            "heightMm": 600,
            "source": {
              "object": "ormgr46e",
              "need": "sf-cold"
            }
          },
          {
            "id": "xtq19afs",
            "kind": "siphon",
            "appliance": "other",
            "x": 748,
            "y": 660,
            "label": "X2",
            "heightMm": 100,
            "source": {
              "object": "ormgr46e",
              "need": "sf-waste"
            }
          },
          {
            "id": "xacfp5ze",
            "kind": "faucet",
            "appliance": "basin",
            "x": 985,
            "y": 693,
            "label": "WB1",
            "heightMm": 550,
            "source": {
              "object": "op5fie3m",
              "need": "wb-cold"
            }
          },
          {
            "id": "xjgohpui",
            "kind": "siphon",
            "appliance": "basin",
            "x": 985,
            "y": 693,
            "label": "WB2",
            "heightMm": 500,
            "source": {
              "object": "op5fie3m",
              "need": "wb-waste"
            }
          },
          {
            "id": "x4zuh47c",
            "kind": "valve",
            "appliance": "wc",
            "x": 1049,
            "y": 693,
            "label": "WC1",
            "heightMm": 250,
            "source": {
              "object": "om8fi1ru",
              "need": "wc-cold"
            }
          },
          {
            "id": "x010fkxd",
            "kind": "siphon",
            "appliance": "wc",
            "x": 1049,
            "y": 693,
            "label": "WC2",
            "heightMm": 180,
            "source": {
              "object": "om8fi1ru",
              "need": "wc-waste"
            }
          },
          {
            "id": "xshd7f6v",
            "kind": "valve",
            "appliance": "radiator",
            "x": 1105,
            "y": 577,
            "label": "RA9",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "o4s9t15f",
              "need": "rad-flow"
            },
            "flowLpm": 0.5
          },
          {
            "id": "xy5nfwbe",
            "kind": "valve",
            "appliance": "radiator",
            "x": 1105,
            "y": 523,
            "label": "RA10",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "o4s9t15f",
              "need": "rad-return"
            },
            "flowLpm": 0.5
          }
        ],
        "nodes": [
          {
            "id": "n44z6wlp",
            "kind": "exit",
            "service": "waste",
            "x": 800,
            "y": 920,
            "label": "Sewer exit"
          },
          {
            "id": "no7ckwty",
            "kind": "junction",
            "service": "waste",
            "x": 800,
            "y": 900
          },
          {
            "id": "n8ebl7iz",
            "kind": "junction",
            "service": "waste",
            "x": 770,
            "y": 740
          },
          {
            "id": "nwk9uced",
            "kind": "junction",
            "service": "waste",
            "x": 990,
            "y": 690
          },
          {
            "id": "nn4gproy",
            "kind": "junction",
            "service": "waste",
            "x": 748.7,
            "y": 660
          },
          {
            "id": "nt7uusw5",
            "kind": "junction",
            "service": "waste",
            "x": 748.7,
            "y": 582
          },
          {
            "id": "ndi3bvba",
            "kind": "junction",
            "service": "waste",
            "x": 748.7,
            "y": 522
          },
          {
            "id": "nwuepdzs",
            "kind": "junction",
            "service": "waste",
            "x": 920,
            "y": 40
          },
          {
            "id": "noehf0zr",
            "kind": "junction",
            "service": "cold",
            "x": 740,
            "y": 680
          },
          {
            "id": "nkagznmb",
            "kind": "junction",
            "service": "cold",
            "x": 740,
            "y": 580
          },
          {
            "id": "nxcmfpcr",
            "kind": "junction",
            "service": "cold",
            "x": 740,
            "y": 680
          },
          {
            "id": "nj3lklwf",
            "kind": "junction",
            "service": "cold",
            "x": 980,
            "y": 700
          },
          {
            "id": "nsik1tuf",
            "kind": "junction",
            "service": "cold",
            "x": 740,
            "y": 520
          },
          {
            "id": "nb9m3nkn",
            "kind": "junction",
            "service": "cold",
            "x": 930,
            "y": 20
          },
          {
            "id": "nc1siz86",
            "kind": "junction",
            "service": "hot",
            "x": 990,
            "y": 700
          },
          {
            "id": "n2e5ijpy",
            "kind": "junction",
            "service": "heat",
            "x": 770,
            "y": 810
          },
          {
            "id": "nylmoez1",
            "kind": "junction",
            "service": "heat",
            "x": 740,
            "y": 770
          },
          {
            "id": "n1cf5o1a",
            "kind": "junction",
            "service": "heat",
            "x": 530,
            "y": 920
          },
          {
            "id": "nc7ketef",
            "kind": "junction",
            "service": "heat",
            "x": 520,
            "y": 920
          },
          {
            "id": "nzgds1wz",
            "kind": "junction",
            "service": "heat",
            "x": 1120,
            "y": 580
          },
          {
            "id": "n6gp5mk5",
            "kind": "junction",
            "service": "heat",
            "x": 480,
            "y": 920
          },
          {
            "id": "nzlbucfx",
            "kind": "junction",
            "service": "heat",
            "x": 1120,
            "y": 520
          }
        ],
        "pipes": [
          {
            "id": "ppx7yez28",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 32,
            "a": {
              "fixture": "xa6d7ec8",
              "service": "waste"
            },
            "b": {
              "node": "no7ckwty"
            },
            "route": [
              {
                "k": "w",
                "wall": "w2k87p1h",
                "p": [
                  [
                    320,
                    100
                  ],
                  [
                    320,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    800,
                    920
                  ],
                  [
                    800,
                    900
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 800,
                "y": 903.8
              },
              {
                "x": 800,
                "y": 900
              }
            ]
          },
          {
            "id": "ppyh8fskw",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "no7ckwty"
            },
            "b": {
              "node": "n44z6wlp"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    800,
                    900
                  ],
                  [
                    800,
                    920
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 800,
                "y": 900
              },
              {
                "x": 800,
                "y": 920
              }
            ]
          },
          {
            "id": "ppodzrpkq",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xtq19afs",
              "service": "waste"
            },
            "b": {
              "node": "nn4gproy"
            },
            "route": [
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    160,
                    100
                  ],
                  [
                    160,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    740,
                    660
                  ],
                  [
                    750,
                    660
                  ]
                ]
              }
            ]
          },
          {
            "id": "ppghll3e0",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "n8ebl7iz"
            },
            "b": {
              "node": "no7ckwty"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    770,
                    740
                  ],
                  [
                    800,
                    770
                  ],
                  [
                    800,
                    900
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 770,
                "y": 740
              },
              {
                "x": 800,
                "y": 770
              },
              {
                "x": 800,
                "y": 900
              }
            ]
          },
          {
            "id": "ppcxmxmj4",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "xjgohpui",
              "service": "waste"
            },
            "b": {
              "node": "nwk9uced"
            },
            "route": [
              {
                "k": "w",
                "wall": "w617tp83",
                "p": [
                  [
                    50,
                    500
                  ],
                  [
                    50,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    990,
                    700
                  ],
                  [
                    990,
                    690
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 990,
                "y": 691.3
              },
              {
                "x": 990,
                "y": 690
              }
            ]
          },
          {
            "id": "ppa8eljqz",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "nwk9uced"
            },
            "b": {
              "node": "n8ebl7iz"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    990,
                    690
                  ],
                  [
                    820,
                    690
                  ],
                  [
                    770,
                    740
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 990,
                "y": 690
              },
              {
                "x": 820,
                "y": 690
              },
              {
                "x": 770,
                "y": 740
              }
            ]
          },
          {
            "id": "ppj2s9dff",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "fixture": "x010fkxd",
              "service": "waste"
            },
            "b": {
              "node": "nwk9uced"
            },
            "route": [
              {
                "k": "w",
                "wall": "w617tp83",
                "p": [
                  [
                    110,
                    200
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
                    1030,
                    700
                  ],
                  [
                    1020,
                    690
                  ],
                  [
                    990,
                    690
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1050,
                "y": 700
              },
              {
                "x": 1030,
                "y": 700
              },
              {
                "x": 1020,
                "y": 690
              },
              {
                "x": 990,
                "y": 690
              }
            ]
          },
          {
            "id": "ppsqxax00",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 75,
            "a": {
              "node": "nn4gproy"
            },
            "b": {
              "node": "n8ebl7iz"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    750,
                    660
                  ],
                  [
                    770,
                    680
                  ],
                  [
                    770,
                    740
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 750,
                "y": 660
              },
              {
                "x": 770,
                "y": 680
              },
              {
                "x": 770,
                "y": 740
              }
            ]
          },
          {
            "id": "ppz7bl3uv",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xvzops8v",
              "service": "waste"
            },
            "b": {
              "node": "nt7uusw5"
            },
            "route": [
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    80,
                    600
                  ],
                  [
                    80,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    740,
                    580
                  ],
                  [
                    750,
                    580
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 740,
                "y": 582
              },
              {
                "x": 740,
                "y": 580
              },
              {
                "x": 748.7,
                "y": 580
              }
            ]
          },
          {
            "id": "pp1g8psp1",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 75,
            "a": {
              "node": "nt7uusw5"
            },
            "b": {
              "node": "nn4gproy"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    750,
                    580
                  ],
                  [
                    750,
                    660
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 750,
                "y": 582
              },
              {
                "x": 750,
                "y": 660
              }
            ]
          },
          {
            "id": "pp6ag5eio",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xb81wlxy",
              "service": "waste"
            },
            "b": {
              "node": "ndi3bvba"
            },
            "route": [
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    20,
                    600
                  ],
                  [
                    20,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    740,
                    520
                  ],
                  [
                    750,
                    520
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 740,
                "y": 522
              },
              {
                "x": 740,
                "y": 520
              },
              {
                "x": 748.7,
                "y": 520
              }
            ]
          },
          {
            "id": "ppr33of9n",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 75,
            "a": {
              "node": "ndi3bvba"
            },
            "b": {
              "node": "nt7uusw5"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    750,
                    520
                  ],
                  [
                    750,
                    580
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 750,
                "y": 522
              },
              {
                "x": 750,
                "y": 580
              },
              {
                "x": 748.7,
                "y": 580
              }
            ]
          },
          {
            "id": "pp9p376z3",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xbqv4wd2",
              "service": "waste"
            },
            "b": {
              "node": "nwuepdzs"
            },
            "route": [
              {
                "k": "w",
                "wall": "wduwtp9c",
                "p": [
                  [
                    900,
                    500
                  ],
                  [
                    900,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    920,
                    20
                  ],
                  [
                    920,
                    40
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 920,
                "y": 20
              },
              {
                "x": 920,
                "y": 40
              }
            ]
          },
          {
            "id": "ppdqlkq42",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "node": "nwuepdzs"
            },
            "b": {
              "node": "ndi3bvba"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    920,
                    40
                  ],
                  [
                    920,
                    400
                  ],
                  [
                    800,
                    520
                  ],
                  [
                    750,
                    520
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 920,
                "y": 40
              },
              {
                "x": 920,
                "y": 400
              },
              {
                "x": 800,
                "y": 520
              },
              {
                "x": 748.7,
                "y": 520
              }
            ]
          },
          {
            "id": "pp41654gg",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "xrm2kv0e",
              "service": "waste"
            },
            "b": {
              "node": "nwuepdzs"
            },
            "route": [
              {
                "k": "w",
                "wall": "wduwtp9c",
                "p": [
                  [
                    1050,
                    300
                  ],
                  [
                    1020,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    1040,
                    20
                  ],
                  [
                    1020,
                    40
                  ],
                  [
                    920,
                    40
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1070,
                "y": 36.2
              },
              {
                "x": 1070,
                "y": 20
              },
              {
                "x": 1040,
                "y": 20
              },
              {
                "x": 1020,
                "y": 40
              },
              {
                "x": 920,
                "y": 40
              }
            ]
          },
          {
            "id": "pp8yj6k43",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "xsq5czql",
              "service": "cold"
            },
            "b": {
              "marker": "pmg4tm7sw"
            },
            "route": [
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    330,
                    100
                  ],
                  [
                    330,
                    1200
                  ],
                  [
                    260,
                    1200
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 740,
                "y": 834.5
              },
              {
                "x": 740,
                "y": 760
              }
            ]
          },
          {
            "id": "ppjr75lgn",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xnnz1csx",
              "service": "cold"
            },
            "b": {
              "node": "nxcmfpcr"
            },
            "route": [
              {
                "k": "w",
                "wall": "wuyl6t6j",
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
                "x": 740,
                "y": 680
              }
            ]
          },
          {
            "id": "pp3cl4hcv",
            "service": "cold",
            "material": "pex",
            "dn": 25,
            "a": {
              "node": "noehf0zr"
            },
            "b": {
              "marker": "pmg4tm7sw"
            },
            "route": [
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    180,
                    400
                  ],
                  [
                    180,
                    1200
                  ],
                  [
                    260,
                    1200
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 740,
                "y": 680
              },
              {
                "x": 740,
                "y": 760
              }
            ]
          },
          {
            "id": "pp4rm4sqd",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "x97dvf20",
              "service": "cold"
            },
            "b": {
              "node": "nkagznmb"
            },
            "route": [
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    80,
                    600
                  ],
                  [
                    80,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 740,
                "y": 582
              },
              {
                "x": 740,
                "y": 580
              }
            ]
          },
          {
            "id": "ppvvb5c87",
            "service": "cold",
            "material": "pex",
            "dn": 25,
            "a": {
              "node": "nkagznmb"
            },
            "b": {
              "node": "noehf0zr"
            },
            "route": [
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    80,
                    400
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
                "x": 740,
                "y": 580
              },
              {
                "x": 740,
                "y": 680
              }
            ]
          },
          {
            "id": "pp5n5bz6i",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "xl73hr6p",
              "service": "cold"
            },
            "b": {
              "node": "nsik1tuf"
            },
            "route": [
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    20,
                    600
                  ],
                  [
                    20,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 740,
                "y": 522
              },
              {
                "x": 740,
                "y": 520
              }
            ]
          },
          {
            "id": "ppy1gamw8",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "node": "nxcmfpcr"
            },
            "b": {
              "node": "noehf0zr"
            },
            "route": [
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    180,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 740,
                "y": 680
              }
            ]
          },
          {
            "id": "ppumnhmxu",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xacfp5ze",
              "service": "cold"
            },
            "b": {
              "node": "nj3lklwf"
            },
            "route": [
              {
                "k": "w",
                "wall": "w617tp83",
                "p": [
                  [
                    40,
                    600
                  ],
                  [
                    40,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 980,
                "y": 691.3
              },
              {
                "x": 980,
                "y": 700
              }
            ]
          },
          {
            "id": "pporl0m3h",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "node": "nj3lklwf"
            },
            "b": {
              "node": "nxcmfpcr"
            },
            "route": [
              {
                "k": "w",
                "wall": "w617tp83",
                "p": [
                  [
                    40,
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
                "wall": "wy40g99b",
                "p": [
                  [
                    200,
                    400
                  ],
                  [
                    200,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w617tp83",
                "p": [
                  [
                    0,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wy40g99b",
                "p": [
                  [
                    200,
                    0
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
                    940,
                    680
                  ],
                  [
                    740,
                    680
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    180,
                    0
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
                "x": 980,
                "y": 700
              },
              {
                "x": 940,
                "y": 700
              },
              {
                "x": 940,
                "y": 680
              },
              {
                "x": 740,
                "y": 680
              }
            ]
          },
          {
            "id": "ppy9mt65t",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "x4zuh47c",
              "service": "cold"
            },
            "b": {
              "node": "nj3lklwf"
            },
            "route": [
              {
                "k": "w",
                "wall": "w617tp83",
                "p": [
                  [
                    110,
                    300
                  ],
                  [
                    40,
                    300
                  ],
                  [
                    40,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1050,
                "y": 700
              },
              {
                "x": 980,
                "y": 700
              }
            ]
          },
          {
            "id": "pp2414dpe",
            "service": "cold",
            "material": "pex",
            "dn": 25,
            "a": {
              "node": "nsik1tuf"
            },
            "b": {
              "node": "nkagznmb"
            },
            "route": [
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    20,
                    400
                  ],
                  [
                    80,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 740,
                "y": 520
              },
              {
                "x": 740,
                "y": 580
              }
            ]
          },
          {
            "id": "pp1cewmdx",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xpsgjy2r",
              "service": "cold"
            },
            "b": {
              "node": "nb9m3nkn"
            },
            "route": [
              {
                "k": "w",
                "wall": "wduwtp9c",
                "p": [
                  [
                    910,
                    600
                  ],
                  [
                    910,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 930,
                "y": 36.2
              },
              {
                "x": 930,
                "y": 20
              }
            ]
          },
          {
            "id": "ppdyp9agu",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "node": "nb9m3nkn"
            },
            "b": {
              "node": "nsik1tuf"
            },
            "route": [
              {
                "k": "w",
                "wall": "wduwtp9c",
                "p": [
                  [
                    910,
                    400
                  ],
                  [
                    720,
                    400
                  ],
                  [
                    720,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    740,
                    20
                  ],
                  [
                    740,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    720,
                    0
                  ],
                  [
                    720,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    0,
                    400
                  ],
                  [
                    20,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 930,
                "y": 20
              },
              {
                "x": 740,
                "y": 20
              },
              {
                "x": 740,
                "y": 520
              }
            ]
          },
          {
            "id": "pp0vf0xg0",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xht847xx",
              "service": "cold"
            },
            "b": {
              "node": "nb9m3nkn"
            },
            "route": [
              {
                "k": "w",
                "wall": "wduwtp9c",
                "p": [
                  [
                    1050,
                    300
                  ],
                  [
                    910,
                    300
                  ],
                  [
                    910,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1070,
                "y": 36.2
              },
              {
                "x": 1070,
                "y": 20
              },
              {
                "x": 930,
                "y": 20
              }
            ]
          },
          {
            "id": "pplxldyur",
            "service": "hot",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "xsq5czql",
              "service": "hot"
            },
            "b": {
              "marker": "pmg4tm7sw"
            },
            "route": [
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    350,
                    100
                  ],
                  [
                    350,
                    1500
                  ],
                  [
                    260,
                    1500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 740,
                "y": 850
              },
              {
                "x": 740,
                "y": 760
              }
            ]
          },
          {
            "id": "ppnnm99y7",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xacfp5ze",
              "service": "hot"
            },
            "b": {
              "node": "nc1siz86"
            },
            "route": [
              {
                "k": "w",
                "wall": "w617tp83",
                "p": [
                  [
                    50,
                    600
                  ],
                  [
                    50,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 990,
                "y": 691.3
              },
              {
                "x": 990,
                "y": 700
              }
            ]
          },
          {
            "id": "pp0azh156",
            "service": "hot",
            "material": "pex",
            "dn": 20,
            "a": {
              "node": "nc1siz86"
            },
            "b": {
              "marker": "pmg4tm7sw"
            },
            "route": [
              {
                "k": "w",
                "wall": "w617tp83",
                "p": [
                  [
                    50,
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
                "wall": "wy40g99b",
                "p": [
                  [
                    200,
                    500
                  ],
                  [
                    250,
                    500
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
                    940,
                    750
                  ],
                  [
                    740,
                    750
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    250,
                    0
                  ],
                  [
                    250,
                    1500
                  ],
                  [
                    260,
                    1500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 990,
                "y": 700
              },
              {
                "x": 940,
                "y": 700
              },
              {
                "x": 940,
                "y": 750
              },
              {
                "x": 740,
                "y": 750
              },
              {
                "x": 740,
                "y": 760
              }
            ]
          },
          {
            "id": "pp1u2d3fv",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xpsgjy2r",
              "service": "hot"
            },
            "b": {
              "node": "nc1siz86"
            },
            "route": [
              {
                "k": "w",
                "wall": "wduwtp9c",
                "p": [
                  [
                    890,
                    600
                  ],
                  [
                    1100,
                    600
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wvgcm132",
                "p": [
                  [
                    0,
                    600
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wduwtp9c",
                "p": [
                  [
                    1100,
                    600
                  ],
                  [
                    1100,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wvgcm132",
                "p": [
                  [
                    0,
                    500
                  ],
                  [
                    680,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w617tp83",
                "p": [
                  [
                    180,
                    500
                  ],
                  [
                    50,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 910,
                "y": 36.2
              },
              {
                "x": 910,
                "y": 20
              },
              {
                "x": 1120,
                "y": 20
              },
              {
                "x": 1120,
                "y": 700
              },
              {
                "x": 990,
                "y": 700
              }
            ]
          },
          {
            "id": "pptda0w9h",
            "service": "heat",
            "material": "pert",
            "dn": 32,
            "a": {
              "fixture": "x8xjkbha",
              "service": "heat"
            },
            "b": {
              "node": "n2e5ijpy"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w2k87p1h",
                "p": [
                  [
                    310,
                    200
                  ],
                  [
                    310,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    810,
                    920
                  ],
                  [
                    810,
                    810
                  ],
                  [
                    770,
                    810
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 810,
                "y": 903.8
              },
              {
                "x": 810,
                "y": 810
              },
              {
                "x": 770,
                "y": 810
              }
            ]
          },
          {
            "id": "pp1vjfd6v",
            "service": "heat",
            "material": "pert",
            "dn": 32,
            "a": {
              "fixture": "x4r0tysu",
              "service": "heat"
            },
            "b": {
              "node": "nylmoez1"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w2k87p1h",
                "p": [
                  [
                    280,
                    200
                  ],
                  [
                    280,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    840,
                    920
                  ],
                  [
                    840,
                    770
                  ],
                  [
                    740,
                    770
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    270,
                    0
                  ],
                  [
                    270,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 840,
                "y": 920
              },
              {
                "x": 840,
                "y": 770
              },
              {
                "x": 740,
                "y": 770
              }
            ]
          },
          {
            "id": "pph37accz",
            "service": "heat",
            "material": "pert",
            "dn": 32,
            "a": {
              "node": "n2e5ijpy"
            },
            "b": {
              "marker": "pmg4tm7sw"
            },
            "label": "Return",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    770,
                    810
                  ],
                  [
                    770,
                    760
                  ],
                  [
                    740,
                    760
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    260,
                    0
                  ],
                  [
                    260,
                    1100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 770,
                "y": 810
              },
              {
                "x": 770,
                "y": 760
              },
              {
                "x": 748,
                "y": 760
              }
            ]
          },
          {
            "id": "pp0grt7j5",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x2556cbm",
              "service": "heat"
            },
            "b": {
              "node": "n1cf5o1a"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w2k87p1h",
                "p": [
                  [
                    590,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 530,
                "y": 903.8
              },
              {
                "x": 530,
                "y": 920
              }
            ]
          },
          {
            "id": "ppt7ndrnf",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xmgt5q1c",
              "service": "heat"
            },
            "b": {
              "node": "n6gp5mk5"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w2k87p1h",
                "p": [
                  [
                    640,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 480,
                "y": 920
              }
            ]
          },
          {
            "id": "pp199dl1n",
            "service": "heat",
            "material": "pert",
            "dn": 32,
            "a": {
              "node": "nylmoez1"
            },
            "b": {
              "marker": "pmg4tm7sw"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    270,
                    100
                  ],
                  [
                    260,
                    100
                  ],
                  [
                    260,
                    1100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 740,
                "y": 770
              },
              {
                "x": 740,
                "y": 760
              },
              {
                "x": 748,
                "y": 760
              }
            ]
          },
          {
            "id": "ppa20sx8m",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xshd7f6v",
              "service": "heat"
            },
            "b": {
              "node": "nzgds1wz"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wvgcm132",
                "p": [
                  [
                    560,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1120,
                "y": 577
              },
              {
                "x": 1120,
                "y": 580
              }
            ]
          },
          {
            "id": "pp9s852dh",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xcut9z3v",
              "service": "heat"
            },
            "b": {
              "marker": "pmg4tm7sw"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    410,
                    100
                  ],
                  [
                    410,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    430,
                    500
                  ],
                  [
                    430,
                    760
                  ],
                  [
                    740,
                    760
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    260,
                    0
                  ],
                  [
                    260,
                    1100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 430,
                "y": 491.3
              },
              {
                "x": 430,
                "y": 760
              },
              {
                "x": 748,
                "y": 760
              }
            ]
          },
          {
            "id": "ppuzq8ias",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xy5nfwbe",
              "service": "heat"
            },
            "b": {
              "node": "nzlbucfx"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wvgcm132",
                "p": [
                  [
                    500,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1120,
                "y": 523
              },
              {
                "x": 1120,
                "y": 520
              }
            ]
          },
          {
            "id": "pprk2lgen",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n1cf5o1a"
            },
            "b": {
              "node": "n2e5ijpy"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w2k87p1h",
                "p": [
                  [
                    590,
                    100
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
                    530,
                    920
                  ],
                  [
                    660,
                    920
                  ],
                  [
                    660,
                    810
                  ],
                  [
                    770,
                    810
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 530,
                "y": 920
              },
              {
                "x": 660,
                "y": 920
              },
              {
                "x": 660,
                "y": 810
              },
              {
                "x": 770,
                "y": 810
              }
            ]
          },
          {
            "id": "ppn5fsu85",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xf5xl7pk",
              "service": "heat"
            },
            "b": {
              "node": "n1cf5o1a"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w2k87p1h",
                "p": [
                  [
                    840,
                    100
                  ],
                  [
                    590,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 280,
                "y": 903.8
              },
              {
                "x": 280,
                "y": 920
              },
              {
                "x": 530,
                "y": 920
              }
            ]
          },
          {
            "id": "pp381gq2t",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nc7ketef"
            },
            "b": {
              "marker": "pmg4tm7sw"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w2k87p1h",
                "p": [
                  [
                    600,
                    100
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
                    520,
                    920
                  ],
                  [
                    520,
                    760
                  ],
                  [
                    740,
                    760
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    260,
                    0
                  ],
                  [
                    260,
                    1100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 520,
                "y": 920
              },
              {
                "x": 520,
                "y": 760
              },
              {
                "x": 748,
                "y": 760
              }
            ]
          },
          {
            "id": "pp5lacc05",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xwg7y3rz",
              "service": "heat"
            },
            "b": {
              "node": "nc7ketef"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    270,
                    100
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
                    290,
                    500
                  ],
                  [
                    290,
                    900
                  ],
                  [
                    460,
                    900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wpw3g9lv",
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
                "wall": "w2k87p1h",
                "p": [
                  [
                    660,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wpw3g9lv",
                "p": [
                  [
                    420,
                    0
                  ],
                  [
                    420,
                    100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2k87p1h",
                "p": [
                  [
                    660,
                    100
                  ],
                  [
                    600,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 290,
                "y": 491.3
              },
              {
                "x": 290,
                "y": 900
              },
              {
                "x": 460,
                "y": 900
              },
              {
                "x": 460,
                "y": 920
              },
              {
                "x": 520,
                "y": 920
              }
            ]
          },
          {
            "id": "ppjdycghh",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nzgds1wz"
            },
            "b": {
              "node": "nylmoez1"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wvgcm132",
                "p": [
                  [
                    560,
                    100
                  ],
                  [
                    560,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    1120,
                    580
                  ],
                  [
                    760,
                    580
                  ],
                  [
                    760,
                    770
                  ],
                  [
                    740,
                    770
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    270,
                    0
                  ],
                  [
                    270,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1120,
                "y": 580
              },
              {
                "x": 760,
                "y": 580
              },
              {
                "x": 760,
                "y": 770
              },
              {
                "x": 740,
                "y": 770
              }
            ]
          },
          {
            "id": "ppuyppx4r",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xuztpr6e",
              "service": "heat"
            },
            "b": {
              "node": "nzgds1wz"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wvgcm132",
                "p": [
                  [
                    310,
                    100
                  ],
                  [
                    560,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1120,
                "y": 332
              },
              {
                "x": 1120,
                "y": 580
              }
            ]
          },
          {
            "id": "pp039151t",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n6gp5mk5"
            },
            "b": {
              "node": "nc7ketef"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w2k87p1h",
                "p": [
                  [
                    640,
                    100
                  ],
                  [
                    600,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 480,
                "y": 920
              },
              {
                "x": 520,
                "y": 920
              }
            ]
          },
          {
            "id": "ppfwa609q",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x3q7bh5q",
              "service": "heat"
            },
            "b": {
              "node": "n6gp5mk5"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w2k87p1h",
                "p": [
                  [
                    940,
                    100
                  ],
                  [
                    640,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 180,
                "y": 903.8
              },
              {
                "x": 180,
                "y": 920
              },
              {
                "x": 480,
                "y": 920
              }
            ]
          },
          {
            "id": "ppibtk3go",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nzlbucfx"
            },
            "b": {
              "marker": "pmg4tm7sw"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wvgcm132",
                "p": [
                  [
                    500,
                    100
                  ],
                  [
                    500,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    1120,
                    520
                  ],
                  [
                    810,
                    520
                  ],
                  [
                    810,
                    760
                  ],
                  [
                    740,
                    760
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wuyl6t6j",
                "p": [
                  [
                    260,
                    0
                  ],
                  [
                    260,
                    1100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1120,
                "y": 520
              },
              {
                "x": 810,
                "y": 520
              },
              {
                "x": 810,
                "y": 760
              },
              {
                "x": 748,
                "y": 760
              }
            ]
          },
          {
            "id": "ppsyg8q5b",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xk2wans3",
              "service": "heat"
            },
            "b": {
              "node": "nzlbucfx"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wvgcm132",
                "p": [
                  [
                    170,
                    100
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
                    1120,
                    190
                  ],
                  [
                    1100,
                    190
                  ],
                  [
                    1100,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1g35a65",
                "p": [
                  [
                    1080,
                    0
                  ],
                  [
                    1100,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wvgcm132",
                "p": [
                  [
                    480,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1g35a65",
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
              },
              {
                "k": "w",
                "wall": "wvgcm132",
                "p": [
                  [
                    480,
                    100
                  ],
                  [
                    500,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1120,
                "y": 188
              },
              {
                "x": 1120,
                "y": 190
              },
              {
                "x": 1100,
                "y": 190
              },
              {
                "x": 1100,
                "y": 500
              },
              {
                "x": 1120,
                "y": 500
              },
              {
                "x": 1120,
                "y": 520
              }
            ]
          }
        ],
        "markers": [
          {
            "id": "pmg4tm7sw",
            "panelId": "wppcglsp4",
            "x": 748,
            "y": 760
          }
        ]
      },
      "suggestions": [
        {
          "id": "smxf2wkz31yr3r",
          "key": "o4aauln7:sockets",
          "kind": "power",
          "x": 35,
          "y": 100,
          "nx": 1,
          "ny": 0,
          "heightMm": 300,
          "count": 2,
          "label": "Sofa 1: socket",
          "note": "beside the sofa",
          "object": "o4aauln7",
          "need": "sockets",
          "wall": "wuxjvqrx",
          "status": "accepted",
          "made": {
            "point": "pjahprx7"
          }
        },
        {
          "id": "smxf2wkz41z3hf",
          "key": "o4vt7nia:tv-power",
          "kind": "power",
          "x": 552.5,
          "y": 230,
          "nx": -1,
          "ny": 0,
          "heightMm": 1000,
          "count": 3,
          "label": "TV 1: socket",
          "note": "behind the TV",
          "object": "o4vt7nia",
          "need": "tv-power",
          "wall": "wr1owdt8",
          "status": "accepted",
          "made": {
            "point": "pdlh20tu"
          }
        },
        {
          "id": "smxf2wkz420qvy",
          "key": "o4vt7nia:tv-net",
          "kind": "network",
          "x": 552.5,
          "y": 215,
          "nx": -1,
          "ny": 0,
          "heightMm": 1000,
          "count": 1,
          "label": "TV 1: network outlet",
          "note": "TV / media network",
          "object": "o4vt7nia",
          "need": "tv-net",
          "wall": "wr1owdt8",
          "status": "accepted",
          "made": {
            "point": "pc557hk5"
          }
        },
        {
          "id": "smxf2wkz421e9b",
          "key": "o4vt7nia:tv-coax",
          "kind": "coax",
          "x": 552.5,
          "y": 245,
          "nx": -1,
          "ny": 0,
          "heightMm": 1000,
          "count": 1,
          "label": "TV 1: tv outlet",
          "note": "aerial",
          "object": "o4vt7nia",
          "need": "tv-coax",
          "wall": "wr1owdt8",
          "status": "accepted",
          "made": {
            "point": "pf7u22di"
          }
        },
        {
          "id": "smxf2wkz4229bf",
          "key": "o4vt7nia:unit-power",
          "kind": "power",
          "x": 552.5,
          "y": 290,
          "nx": -1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "TV 1: socket",
          "note": "for the media devices in the unit",
          "object": "o4vt7nia",
          "need": "unit-power",
          "wall": "wr1owdt8",
          "status": "accepted",
          "made": {
            "point": "pja4mc5c"
          }
        },
        {
          "id": "smxf2wkz4232p1",
          "key": "otc9eym9:sockets",
          "kind": "power",
          "x": 299.5,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Armchair 1: socket",
          "note": "beside the armchair",
          "object": "otc9eym9",
          "need": "sockets",
          "wall": "wduwtp9c",
          "status": "accepted",
          "made": {
            "point": "pj0qwg02"
          }
        },
        {
          "id": "smxf2wkz4247e3",
          "key": "o56ubvyz:sockets",
          "kind": "power",
          "x": 385.5,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Armchair 2: socket",
          "note": "beside the armchair",
          "object": "o56ubvyz",
          "need": "sockets",
          "wall": "wduwtp9c",
          "status": "accepted",
          "made": {
            "point": "py5ib82o"
          }
        },
        {
          "id": "smxf2wkz425eto",
          "key": "okrsv7to:rad-flow",
          "kind": "heat",
          "x": 288,
          "y": 492.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 1: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "okrsv7to",
          "need": "rad-flow",
          "wall": "w1g35a65",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xwg7y3rz"
            ]
          }
        },
        {
          "id": "smxf2wkz426spz",
          "key": "okrsv7to:rad-return",
          "kind": "heat",
          "x": 432,
          "y": 492.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 1: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "okrsv7to",
          "need": "rad-return",
          "wall": "w1g35a65",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xcut9z3v"
            ]
          }
        },
        {
          "id": "smxf2wkz427sje",
          "key": "oz3usinv:fridge-power",
          "kind": "power",
          "x": 685,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 400,
          "count": 1,
          "label": "Fridge-freez 1: socket",
          "note": "fridge socket (never switched off)",
          "object": "oz3usinv",
          "need": "fridge-power",
          "wall": "wduwtp9c",
          "status": "accepted",
          "made": {
            "point": "pm2fg668"
          }
        },
        {
          "id": "smxf2wkz428p13",
          "key": "oemsy3qm:hob-power",
          "kind": "power",
          "x": 790,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 600,
          "count": 1,
          "label": "Hob 1: socket",
          "note": "cooker connection (three phase hobs: 5 x 2.5 mm²), behind the hob",
          "object": "oemsy3qm",
          "need": "hob-power",
          "wall": "wduwtp9c",
          "status": "accepted",
          "made": {
            "point": "pen5ve8e"
          }
        },
        {
          "id": "smxf2wkz429mg4",
          "key": "o801ty6z:sink-cold",
          "kind": "cold",
          "x": 928,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 550,
          "count": 1,
          "label": "Kitchen 1: cold water",
          "note": "tap, cold - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "o801ty6z",
          "need": "sink-cold",
          "wall": "wduwtp9c",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xpsgjy2r"
            ]
          }
        },
        {
          "id": "smxf2wkz42a17h",
          "key": "o801ty6z:sink-hot",
          "kind": "hot",
          "x": 913,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 550,
          "count": 1,
          "label": "Kitchen 1: hot water",
          "note": "tap, hot - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "o801ty6z",
          "need": "sink-hot",
          "wall": "wduwtp9c",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xpsgjy2r"
            ]
          }
        },
        {
          "id": "smxf2wkz42b886",
          "key": "o801ty6z:sink-waste",
          "kind": "waste",
          "x": 920.5,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 450,
          "count": 1,
          "label": "Kitchen 1: waste",
          "note": "trap - fitting: waste socket (push-fit), Ø50",
          "object": "o801ty6z",
          "need": "sink-waste",
          "wall": "wduwtp9c",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xbqv4wd2"
            ]
          }
        },
        {
          "id": "smxf2wkz42c57c",
          "key": "o801ty6z:counter-power",
          "kind": "power",
          "x": 1015.9999999999999,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 2,
          "label": "Kitchen 1: socket",
          "note": "worktop sockets",
          "object": "o801ty6z",
          "need": "counter-power",
          "wall": "wduwtp9c",
          "status": "accepted",
          "made": {
            "point": "p4d4jdgx"
          }
        },
        {
          "id": "smxf2wkz42d7av",
          "key": "oavz0sth:dw-power",
          "kind": "power",
          "x": 1068,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: socket",
          "note": "beside the dishwasher",
          "object": "oavz0sth",
          "need": "dw-power",
          "wall": "wduwtp9c",
          "status": "accepted",
          "made": {
            "point": "pqiouwd1"
          }
        },
        {
          "id": "smxf2wkz42e2mx",
          "key": "oavz0sth:dw-cold",
          "kind": "cold",
          "x": 1068,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: cold water",
          "note": "water inlet - fitting: wall elbow (female) G 3/4\", Ø16",
          "object": "oavz0sth",
          "need": "dw-cold",
          "wall": "wduwtp9c",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xht847xx"
            ]
          }
        },
        {
          "id": "smxf2wkz42f7ie",
          "key": "oavz0sth:dw-waste",
          "kind": "waste",
          "x": 1068,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: waste",
          "note": "drain hose connection - fitting: waste spigot for the hose connector, Ø40",
          "object": "oavz0sth",
          "need": "dw-waste",
          "wall": "wduwtp9c",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xrm2kv0e"
            ]
          }
        },
        {
          "id": "smxf2wkz42gp27",
          "key": "omkds68a:island-power",
          "kind": "power",
          "x": 814,
          "y": 492.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 700,
          "count": 2,
          "label": "Kitchen 2: socket",
          "note": "sockets on the side of the island",
          "object": "omkds68a",
          "need": "island-power",
          "wall": "w1g35a65",
          "status": "accepted",
          "made": {
            "point": "pyjrzfdm"
          }
        },
        {
          "id": "smxf2wkz42hk1v",
          "key": "oqzflj6d:rad-flow",
          "kind": "heat",
          "x": 1105,
          "y": 332,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 2: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oqzflj6d",
          "need": "rad-flow",
          "wall": "wvgcm132",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xuztpr6e"
            ]
          }
        },
        {
          "id": "smxf2wkz42iyyr",
          "key": "oqzflj6d:rad-return",
          "kind": "heat",
          "x": 1105,
          "y": 188,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 2: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oqzflj6d",
          "need": "rad-return",
          "wall": "wvgcm132",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xk2wans3"
            ]
          }
        },
        {
          "id": "smxf2wkz42jzbu",
          "key": "od60gzcw:table-power",
          "kind": "power",
          "x": 266,
          "y": 507.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dining 1: socket",
          "note": "floor or wall point for the table",
          "object": "od60gzcw",
          "need": "table-power",
          "wall": "w1g35a65",
          "status": "accepted",
          "made": {
            "point": "pxebvv3r"
          }
        },
        {
          "id": "smxf2wkz42kiqw",
          "key": "oe5p2zyv:sockets",
          "kind": "power",
          "x": 35,
          "y": 840,
          "nx": 1,
          "ny": 0,
          "heightMm": 1000,
          "count": 1,
          "label": "Chest 1: socket",
          "note": "above the chest of drawers (lamp, charger)",
          "object": "oe5p2zyv",
          "need": "sockets",
          "wall": "wuxjvqrx",
          "status": "accepted",
          "made": {
            "point": "pv739cps"
          }
        },
        {
          "id": "smxf2wkz42leuy",
          "key": "ol814isy:rad-flow",
          "kind": "heat",
          "x": 176,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 3: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "ol814isy",
          "need": "rad-flow",
          "wall": "w2k87p1h",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x3q7bh5q"
            ]
          }
        },
        {
          "id": "smxf2wkz42m6lv",
          "key": "ol814isy:rad-return",
          "kind": "heat",
          "x": 284,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 3: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "ol814isy",
          "need": "rad-return",
          "wall": "w2k87p1h",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xf5xl7pk"
            ]
          }
        },
        {
          "id": "smxf2wkz42n4r0",
          "key": "ozk2d5qx:rad-flow",
          "kind": "heat",
          "x": 478.5,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 4: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "ozk2d5qx",
          "need": "rad-flow",
          "wall": "w2k87p1h",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xmgt5q1c"
            ]
          }
        },
        {
          "id": "smxf2wkz42o2hq",
          "key": "ozk2d5qx:rad-return",
          "kind": "heat",
          "x": 534,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 4: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "ozk2d5qx",
          "need": "rad-return",
          "wall": "w2k87p1h",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x2556cbm"
            ]
          }
        },
        {
          "id": "smxf2wkz42p9ey",
          "key": "o7qq8jva:gas-power",
          "kind": "power",
          "x": 820,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 500,
          "count": 1,
          "label": "Gas 1: socket",
          "note": "furnace supply (burner, pump, controls)",
          "object": "o7qq8jva",
          "need": "gas-power",
          "wall": "w2k87p1h",
          "status": "accepted",
          "made": {
            "point": "pbt37yok"
          }
        },
        {
          "id": "smxf2wkz42qbko",
          "key": "o7qq8jva:gas-flow",
          "kind": "heat",
          "x": 832,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 200,
          "count": 1,
          "label": "Gas 1: heating water",
          "note": "heating flow - fitting: male nipple G 1\", Ø32",
          "object": "o7qq8jva",
          "need": "gas-flow",
          "wall": "w2k87p1h",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x4r0tysu"
            ]
          }
        },
        {
          "id": "smxf2wkz42r3hx",
          "key": "o7qq8jva:gas-return",
          "kind": "heat",
          "x": 820,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 200,
          "count": 1,
          "label": "Gas 1: heating water",
          "note": "heating return - fitting: male nipple G 1\", Ø32",
          "object": "o7qq8jva",
          "need": "gas-return",
          "wall": "w2k87p1h",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x8xjkbha"
            ]
          }
        },
        {
          "id": "smxf2wkz42swj2",
          "key": "o7qq8jva:gas-waste",
          "kind": "waste",
          "x": 802,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 60,
          "count": 1,
          "label": "Gas 1: waste",
          "note": "condensate drain and safety valve drain - fitting: waste socket (push-fit), Ø32",
          "object": "o7qq8jva",
          "need": "gas-waste",
          "wall": "w2k87p1h",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xa6d7ec8"
            ]
          }
        },
        {
          "id": "smxf2wkz42tfko",
          "key": "osyl4nxf:wh-cold",
          "kind": "cold",
          "x": 747.5,
          "y": 834.5,
          "nx": 1,
          "ny": 0,
          "heightMm": 120,
          "count": 1,
          "label": "Water 1: cold water",
          "note": "cold in, with safety group - fitting: male nipple G 3/4\", Ø20",
          "object": "osyl4nxf",
          "need": "wh-cold",
          "wall": "wuyl6t6j",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xsq5czql"
            ]
          }
        },
        {
          "id": "smxf2wkz42u0sk",
          "key": "osyl4nxf:wh-hot",
          "kind": "hot",
          "x": 747.5,
          "y": 849.5,
          "nx": 1,
          "ny": 0,
          "heightMm": 120,
          "count": 1,
          "label": "Water 1: hot water",
          "note": "hot out - fitting: male nipple G 3/4\", Ø20",
          "object": "osyl4nxf",
          "need": "wh-hot",
          "wall": "wuyl6t6j",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xsq5czql"
            ]
          }
        },
        {
          "id": "smxf2wkz42vs83",
          "key": "osyl4nxf:wh-power",
          "kind": "power",
          "x": 747.5,
          "y": 842,
          "nx": 1,
          "ny": 0,
          "heightMm": 400,
          "count": 1,
          "label": "Water 1: socket",
          "note": "heater supply",
          "object": "osyl4nxf",
          "need": "wh-power",
          "wall": "wuyl6t6j",
          "status": "accepted",
          "made": {
            "point": "pgmiwaqg"
          }
        },
        {
          "id": "smxf2wkz42w3vs",
          "key": "o7aqotvz:wm-power",
          "kind": "power",
          "x": 747.5,
          "y": 522,
          "nx": 1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Washing 1: socket",
          "note": "beside the washing machine",
          "object": "o7aqotvz",
          "need": "wm-power",
          "wall": "wuyl6t6j",
          "status": "accepted",
          "made": {
            "point": "pmjnz2ka"
          }
        },
        {
          "id": "smxf2wkz42xa5w",
          "key": "o7aqotvz:wm-cold",
          "kind": "cold",
          "x": 747.5,
          "y": 522,
          "nx": 1,
          "ny": 0,
          "heightMm": 600,
          "count": 1,
          "label": "Washing 1: cold water",
          "note": "water inlet tap - fitting: wall elbow (female) G 3/4\", Ø16",
          "object": "o7aqotvz",
          "need": "wm-cold",
          "wall": "wuyl6t6j",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xl73hr6p"
            ]
          }
        },
        {
          "id": "smxf2wkz42ytan",
          "key": "o7aqotvz:wm-waste",
          "kind": "waste",
          "x": 747.5,
          "y": 522,
          "nx": 1,
          "ny": 0,
          "heightMm": 600,
          "count": 1,
          "label": "Washing 1: waste",
          "note": "standpipe / drain - fitting: waste spigot for the hose connector, Ø50",
          "object": "o7aqotvz",
          "need": "wm-waste",
          "wall": "wuyl6t6j",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xb81wlxy"
            ]
          }
        },
        {
          "id": "smxf2wkz42zw0c",
          "key": "okwla6m8:wm-power",
          "kind": "power",
          "x": 747.5,
          "y": 582,
          "nx": 1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Washing 2: socket",
          "note": "beside the washing machine",
          "object": "okwla6m8",
          "need": "wm-power",
          "wall": "wuyl6t6j",
          "status": "accepted",
          "made": {
            "point": "p7nt0nli"
          }
        },
        {
          "id": "smxf2wkz43071h",
          "key": "okwla6m8:wm-cold",
          "kind": "cold",
          "x": 747.5,
          "y": 582,
          "nx": 1,
          "ny": 0,
          "heightMm": 600,
          "count": 1,
          "label": "Washing 2: cold water",
          "note": "water inlet tap - fitting: wall elbow (female) G 3/4\", Ø16",
          "object": "okwla6m8",
          "need": "wm-cold",
          "wall": "wuyl6t6j",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x97dvf20"
            ]
          }
        },
        {
          "id": "smxf2wkz431h1n",
          "key": "okwla6m8:wm-waste",
          "kind": "waste",
          "x": 747.5,
          "y": 582,
          "nx": 1,
          "ny": 0,
          "heightMm": 600,
          "count": 1,
          "label": "Washing 2: waste",
          "note": "standpipe / drain - fitting: waste spigot for the hose connector, Ø50",
          "object": "okwla6m8",
          "need": "wm-waste",
          "wall": "wuyl6t6j",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xvzops8v"
            ]
          }
        },
        {
          "id": "smxf2wkz432zl8",
          "key": "ormgr46e:sf-cold",
          "kind": "cold",
          "x": 747.5,
          "y": 680.5,
          "nx": 1,
          "ny": 0,
          "heightMm": 600,
          "count": 1,
          "label": "Water 2: cold water",
          "note": "raw water in, soft water out - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "ormgr46e",
          "need": "sf-cold",
          "wall": "wuyl6t6j",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xnnz1csx"
            ]
          }
        },
        {
          "id": "smxf2wkz4339ld",
          "key": "ormgr46e:sf-waste",
          "kind": "waste",
          "x": 747.5,
          "y": 659.6,
          "nx": 1,
          "ny": 0,
          "heightMm": 100,
          "count": 1,
          "label": "Water 2: waste",
          "note": "regeneration drain - fitting: waste socket (push-fit), Ø50",
          "object": "ormgr46e",
          "need": "sf-waste",
          "wall": "wuyl6t6j",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xtq19afs"
            ]
          }
        },
        {
          "id": "smxf2wkz4348d9",
          "key": "ormgr46e:sf-power",
          "kind": "power",
          "x": 747.5,
          "y": 674,
          "nx": 1,
          "ny": 0,
          "heightMm": 1000,
          "count": 1,
          "label": "Water 2: socket",
          "note": "softener head",
          "object": "ormgr46e",
          "need": "sf-power",
          "wall": "wuyl6t6j",
          "status": "accepted",
          "made": {
            "point": "p6uiaip5"
          }
        },
        {
          "id": "smxf2wkz435f2u",
          "key": "op5fie3m:wb-cold",
          "kind": "cold",
          "x": 977.5,
          "y": 692.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 550,
          "count": 1,
          "label": "Wash 1: cold water",
          "note": "basin tap, cold - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "op5fie3m",
          "need": "wb-cold",
          "wall": "w617tp83",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xacfp5ze"
            ]
          }
        },
        {
          "id": "smxf2wkz436g6a",
          "key": "op5fie3m:wb-hot",
          "kind": "hot",
          "x": 992.5,
          "y": 692.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 550,
          "count": 1,
          "label": "Wash 1: hot water",
          "note": "basin tap, hot - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "op5fie3m",
          "need": "wb-hot",
          "wall": "w617tp83",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xacfp5ze"
            ]
          }
        },
        {
          "id": "smxf2wkz437tzu",
          "key": "op5fie3m:wb-waste",
          "kind": "waste",
          "x": 985,
          "y": 692.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 500,
          "count": 1,
          "label": "Wash 1: waste",
          "note": "trap - fitting: waste socket (push-fit), Ø40",
          "object": "op5fie3m",
          "need": "wb-waste",
          "wall": "w617tp83",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xjgohpui"
            ]
          }
        },
        {
          "id": "smxf2wkz438qai",
          "key": "op5fie3m:wb-power",
          "kind": "power",
          "x": 940,
          "y": 692.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Wash 1: socket",
          "note": "shaver / hair dryer socket (not within 0.6 m of the basin)",
          "object": "op5fie3m",
          "need": "wb-power",
          "wall": "w617tp83",
          "status": "accepted",
          "made": {
            "point": "pn1d6fq3"
          }
        },
        {
          "id": "smxf2wkz4390bv",
          "key": "op5fie3m:wb-light",
          "kind": "light",
          "x": 985,
          "y": 692.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1900,
          "count": 1,
          "label": "Wash 1: light",
          "note": "mirror light",
          "object": "op5fie3m",
          "need": "wb-light",
          "wall": "w617tp83",
          "status": "accepted",
          "made": {
            "point": "pm6p36hw"
          }
        },
        {
          "id": "smxf2wkz43asz9",
          "key": "om8fi1ru:wc-cold",
          "kind": "cold",
          "x": 1049,
          "y": 692.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 250,
          "count": 1,
          "label": "WC 1: cold water",
          "note": "angle valve for the cistern - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "om8fi1ru",
          "need": "wc-cold",
          "wall": "w617tp83",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x4zuh47c"
            ]
          }
        },
        {
          "id": "smxf2wkz43bedp",
          "key": "om8fi1ru:wc-waste",
          "kind": "waste",
          "x": 1049,
          "y": 692.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 180,
          "count": 1,
          "label": "WC 1: waste",
          "note": "110 mm outlet to the wall or floor - fitting: waste socket (push-fit), for the wc outlet, Ø110",
          "object": "om8fi1ru",
          "need": "wc-waste",
          "wall": "w617tp83",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x010fkxd"
            ]
          }
        },
        {
          "id": "smxf2wkz43ci30",
          "key": "o4s9t15f:rad-flow",
          "kind": "heat",
          "x": 1105,
          "y": 577,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 5: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "o4s9t15f",
          "need": "rad-flow",
          "wall": "wvgcm132",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xshd7f6v"
            ]
          }
        },
        {
          "id": "smxf2wkz43dikx",
          "key": "o4s9t15f:rad-return",
          "kind": "heat",
          "x": 1105,
          "y": 523,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 5: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "o4s9t15f",
          "need": "rad-return",
          "wall": "wvgcm132",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xy5nfwbe"
            ]
          }
        },
        {
          "id": "smxf2wkz43ekpl",
          "key": "room:r20,20|20,500|460,500|560,20|560,500:light:0",
          "kind": "light",
          "x": 110,
          "y": 260,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Living room: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "p7daj09c"
          }
        },
        {
          "id": "smxf2wkz43f9ld",
          "key": "room:r20,20|20,500|460,500|560,20|560,500:light:1",
          "kind": "light",
          "x": 290,
          "y": 260,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Living room: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "pr2sp6tg"
          }
        },
        {
          "id": "smxf2wkz43gaa2",
          "key": "room:r20,20|20,500|460,500|560,20|560,500:light:2",
          "kind": "light",
          "x": 470,
          "y": 260,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Living room: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "pj3c6wn8"
          }
        },
        {
          "id": "smxf2wkz43hzbk",
          "key": "room:r20,20|20,500|460,500|560,20|560,500:switch:oxmdxo92",
          "kind": "switch",
          "x": 555,
          "y": 492.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Living room: light switch",
          "note": "at the door, on the latch side",
          "wall": "w1g35a65",
          "status": "accepted",
          "made": {
            "point": "pwwtsgxn"
          }
        },
        {
          "id": "smxf2wkz43iuwx",
          "key": "room:r20,20|20,500|460,500|560,20|560,500:switch:os8f5iqq",
          "kind": "switch",
          "x": 135,
          "y": 492.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Living room: light switch",
          "note": "at the door, on the latch side",
          "wall": "w1g35a65",
          "status": "accepted",
          "made": {
            "point": "ppri7yds"
          }
        },
        {
          "id": "smxf2wkz43joco",
          "key": "room:r1120,20|1120,500|560,20|560,500|740,500|940,500:light:0",
          "kind": "light",
          "x": 653.3333333333334,
          "y": 260,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Kitchen: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "pxl1dcy9"
          }
        },
        {
          "id": "smxf2wkz43k5nb",
          "key": "room:r1120,20|1120,500|560,20|560,500|740,500|940,500:light:1",
          "kind": "light",
          "x": 840,
          "y": 260,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Kitchen: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "pitksqzg"
          }
        },
        {
          "id": "smxf2wkz43lypo",
          "key": "room:r1120,20|1120,500|560,20|560,500|740,500|940,500:light:2",
          "kind": "light",
          "x": 1026.6666666666667,
          "y": 260,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Kitchen: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "pub7dhx7"
          }
        },
        {
          "id": "smxf2wkz43mbd1",
          "key": "room:r1120,20|1120,500|560,20|560,500|740,500|940,500:switch:oojgfew9",
          "kind": "switch",
          "x": 570,
          "y": 492.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Kitchen: light switch",
          "note": "at the door, on the latch side",
          "wall": "w1g35a65",
          "status": "accepted",
          "made": {
            "point": "ppbqjl3t"
          }
        },
        {
          "id": "smxf2wkz43nn7k",
          "key": "room:r1120,20|1120,500|560,20|560,500|740,500|940,500:switch:oglo4zfd",
          "kind": "switch",
          "x": 815,
          "y": 492.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Kitchen: light switch",
          "note": "at the door, on the latch side",
          "wall": "w1g35a65",
          "status": "accepted",
          "made": {
            "point": "pypnvp4h"
          }
        },
        {
          "id": "smxf2wkz43ohae",
          "key": "room:r1120,20|1120,500|560,20|560,500|740,500|940,500:switch:o90y0db0",
          "kind": "switch",
          "x": 1080,
          "y": 492.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Kitchen: light switch",
          "note": "at the door, on the latch side",
          "wall": "w1g35a65",
          "status": "accepted",
          "made": {
            "point": "pcpi29we"
          }
        },
        {
          "id": "smxf2wkz43pop2",
          "key": "room:r1120,20|1120,500|560,20|560,500|740,500|940,500:socket:3",
          "kind": "power",
          "x": 1105,
          "y": 370,
          "nx": -1,
          "ny": 0,
          "heightMm": 1100,
          "count": 2,
          "label": "Kitchen: sockets",
          "note": "general purpose",
          "wall": "wvgcm132",
          "status": "accepted",
          "made": {
            "point": "plq34icy"
          }
        },
        {
          "id": "smxf2wkz43qovm",
          "key": "room:r1120,500|1120,700|940,500|940,700:switch:o90y0db0",
          "kind": "switch",
          "x": 1080,
          "y": 507.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "WC: light switch",
          "note": "at the door, on the latch side",
          "wall": "w1g35a65",
          "status": "accepted",
          "made": {
            "point": "pygjq1y6"
          }
        },
        {
          "id": "smxf2wkz43req7",
          "key": "room:r20,500|20,920|460,500|460,920:light:0",
          "kind": "light",
          "x": 130,
          "y": 710,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Dining room: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "p05ic3d2"
          }
        },
        {
          "id": "smxf2wkz43s9sz",
          "key": "room:r20,500|20,920|460,500|460,920:light:1",
          "kind": "light",
          "x": 350,
          "y": 710,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Dining room: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "pwj3qnwr"
          }
        },
        {
          "id": "smxf2wkz43tjby",
          "key": "room:r20,500|20,920|460,500|460,920:switch:o5of4mgt",
          "kind": "switch",
          "x": 452.5,
          "y": 560,
          "nx": -1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Dining room: light switch",
          "note": "at the door, on the latch side",
          "wall": "wpw3g9lv",
          "status": "accepted",
          "made": {
            "point": "pjum6gfq"
          }
        },
        {
          "id": "smxf2wkz43uqbc",
          "key": "room:r20,500|20,920|460,500|460,920:switch:os8f5iqq",
          "kind": "switch",
          "x": 135,
          "y": 507.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Dining room: light switch",
          "note": "at the door, on the latch side",
          "wall": "w1g35a65",
          "status": "accepted",
          "made": {
            "point": "pa7ihqb3"
          }
        },
        {
          "id": "smxf2wkz43vrtz",
          "key": "room:r20,500|20,920|460,500|460,920:socket:0",
          "kind": "power",
          "x": 245,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 300,
          "count": 2,
          "label": "Dining room: sockets",
          "note": "general purpose",
          "wall": "w2k87p1h",
          "status": "accepted",
          "made": {
            "point": "phbnq64t"
          }
        },
        {
          "id": "smxf2wkz43wun7",
          "key": "room:r460,500|460,920|560,500|740,500|740,920:light:0",
          "kind": "light",
          "x": 600,
          "y": 710.013,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Hall: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "pz2pzpn5"
          }
        },
        {
          "id": "smxf2wkz43x9ab",
          "key": "room:r460,500|460,920|560,500|740,500|740,920:switch:o592nr8q",
          "kind": "switch",
          "x": 665,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "w2k87p1h",
          "status": "accepted",
          "made": {
            "point": "pi4bmin5"
          }
        },
        {
          "id": "smxf2wkz43y1yo",
          "key": "room:r460,500|460,920|560,500|740,500|740,920:switch:oojgfew9",
          "kind": "switch",
          "x": 570,
          "y": 507.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "w1g35a65",
          "status": "accepted",
          "made": {
            "point": "pv4jc1xb"
          }
        },
        {
          "id": "smxf2wkz43zefj",
          "key": "room:r460,500|460,920|560,500|740,500|740,920:switch:oxmdxo92",
          "kind": "switch",
          "x": 555,
          "y": 507.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "w1g35a65",
          "status": "accepted",
          "made": {
            "point": "pn3bnpob"
          }
        },
        {
          "id": "smxf2wkz440p85",
          "key": "room:r460,500|460,920|560,500|740,500|740,920:switch:o5of4mgt",
          "kind": "switch",
          "x": 467.5,
          "y": 560,
          "nx": 1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "wpw3g9lv",
          "status": "accepted",
          "made": {
            "point": "pxtegyuz"
          }
        },
        {
          "id": "smxf2wkz4413bu",
          "key": "room:r740,500|740,920|940,500|940,700|940,920:light:0",
          "kind": "light",
          "x": 840,
          "y": 710.013,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Utility room: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "pfjbqcq0"
          }
        },
        {
          "id": "smxf2wkz442u1o",
          "key": "room:r740,500|740,920|940,500|940,700|940,920:switch:oglo4zfd",
          "kind": "switch",
          "x": 815,
          "y": 507.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Utility room: light switch",
          "note": "at the door, on the latch side",
          "wall": "w1g35a65",
          "status": "accepted",
          "made": {
            "point": "psav4thj"
          }
        },
        {
          "id": "smxf2wkz4431bk",
          "key": "room:r740,500|740,920|940,500|940,700|940,920:switch:ozemmx6b",
          "kind": "switch",
          "x": 932.5,
          "y": 770,
          "nx": -1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Utility room: light switch",
          "note": "at the door, on the latch side",
          "wall": "wy40g99b",
          "status": "accepted",
          "made": {
            "point": "pswhglin"
          }
        },
        {
          "id": "smxf2wkz444ycp",
          "key": "room:r1120,700|1120,920|940,700|940,920:light:0",
          "kind": "light",
          "x": 1030,
          "y": 810.013,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Pantry: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "pv0n9t6y"
          }
        },
        {
          "id": "smxf2wkz445z9o",
          "key": "room:r1120,700|1120,920|940,700|940,920:switch:ozemmx6b",
          "kind": "switch",
          "x": 947.5,
          "y": 770,
          "nx": 1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Pantry: light switch",
          "note": "at the door, on the latch side",
          "wall": "wy40g99b",
          "status": "accepted",
          "made": {
            "point": "p8v7b5f9"
          }
        },
        {
          "id": "smxf2wkz446blp",
          "key": "room:r1120,700|1120,920|940,700|940,920:socket:0",
          "kind": "power",
          "x": 1105,
          "y": 900,
          "nx": -1,
          "ny": 0,
          "heightMm": 300,
          "count": 2,
          "label": "Pantry: sockets",
          "note": "general purpose",
          "wall": "wvgcm132",
          "status": "accepted",
          "made": {
            "point": "pjntj3wi"
          }
        }
      ]
    },
    {
      "id": "fvck9xog",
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
      "w": 1140,
      "h": 940,
      "pxPerM": 100,
      "points": [
        {
          "id": "p8zkqe4i",
          "kind": "socket",
          "x": 153,
          "y": 35,
          "label": "S1",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 650,
          "source": {
            "object": "ojd7aefu",
            "need": "sockets"
          },
          "note": "bedside sockets"
        },
        {
          "id": "pdj4veok",
          "kind": "switch",
          "x": 144,
          "y": 35,
          "label": "SW1",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "source": {
            "object": "ojd7aefu",
            "need": "switch"
          },
          "note": "light switch within reach of the bed"
        },
        {
          "id": "pyyhnyb1",
          "kind": "network",
          "x": 153,
          "y": 35,
          "label": "RJ1",
          "layer": "walls",
          "heightMm": 650,
          "source": {
            "object": "ojd7aefu",
            "need": "usb"
          },
          "note": "optional data point for a bedside hub"
        },
        {
          "id": "pd012zqm",
          "kind": "socket",
          "x": 358,
          "y": 35,
          "label": "S2",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 650,
          "source": {
            "object": "o4jikotj",
            "need": "sockets"
          },
          "note": "bedside sockets"
        },
        {
          "id": "pgp5o5z0",
          "kind": "switch",
          "x": 358,
          "y": 35,
          "label": "SW2",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "source": {
            "object": "o4jikotj",
            "need": "switch"
          },
          "note": "light switch within reach of the bed"
        },
        {
          "id": "p9nfemm7",
          "kind": "network",
          "x": 358,
          "y": 35,
          "label": "RJ2",
          "layer": "walls",
          "heightMm": 650,
          "source": {
            "object": "o4jikotj",
            "need": "usb"
          },
          "note": "optional data point for a bedside hub"
        },
        {
          "id": "p78m67pq",
          "kind": "socket",
          "x": 543,
          "y": 35,
          "label": "S3",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 650,
          "source": {
            "object": "o24130vc",
            "need": "sockets"
          },
          "note": "bedside sockets"
        },
        {
          "id": "pw4sy89x",
          "kind": "switch",
          "x": 543,
          "y": 35,
          "label": "SW3",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "source": {
            "object": "o24130vc",
            "need": "switch"
          },
          "note": "light switch within reach of the bed"
        },
        {
          "id": "px85ee7h",
          "kind": "network",
          "x": 543,
          "y": 35,
          "label": "RJ3",
          "layer": "walls",
          "heightMm": 650,
          "source": {
            "object": "o24130vc",
            "need": "usb"
          },
          "note": "optional data point for a bedside hub"
        },
        {
          "id": "py62jm4i",
          "kind": "socket",
          "x": 748,
          "y": 35,
          "label": "S4",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 650,
          "source": {
            "object": "ogd974q7",
            "need": "sockets"
          },
          "note": "bedside sockets"
        },
        {
          "id": "pz9bclya",
          "kind": "switch",
          "x": 748,
          "y": 35,
          "label": "SW4",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "source": {
            "object": "ogd974q7",
            "need": "switch"
          },
          "note": "light switch within reach of the bed"
        },
        {
          "id": "pksngeqp",
          "kind": "network",
          "x": 748,
          "y": 35,
          "label": "RJ4",
          "layer": "walls",
          "heightMm": 650,
          "source": {
            "object": "ogd974q7",
            "need": "usb"
          },
          "note": "optional data point for a bedside hub"
        },
        {
          "id": "ppt878j1",
          "kind": "socket",
          "x": 863,
          "y": 35,
          "label": "S5",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 650,
          "source": {
            "object": "o47knscl",
            "need": "sockets"
          },
          "note": "bedside sockets"
        },
        {
          "id": "po8t8mel",
          "kind": "switch",
          "x": 863,
          "y": 35,
          "label": "SW5",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "source": {
            "object": "o47knscl",
            "need": "switch"
          },
          "note": "light switch within reach of the bed"
        },
        {
          "id": "plydu8tp",
          "kind": "network",
          "x": 863,
          "y": 35,
          "label": "RJ5",
          "layer": "walls",
          "heightMm": 650,
          "source": {
            "object": "o47knscl",
            "need": "usb"
          },
          "note": "optional data point for a bedside hub"
        },
        {
          "id": "p6csjhgg",
          "kind": "socket",
          "x": 1068,
          "y": 35,
          "label": "S6",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 650,
          "source": {
            "object": "o1x03y3h",
            "need": "sockets"
          },
          "note": "bedside sockets"
        },
        {
          "id": "p4nsndu8",
          "kind": "switch",
          "x": 1068,
          "y": 35,
          "label": "SW6",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "source": {
            "object": "o1x03y3h",
            "need": "switch"
          },
          "note": "light switch within reach of the bed"
        },
        {
          "id": "pctz6r3x",
          "kind": "network",
          "x": 1068,
          "y": 35,
          "label": "RJ6",
          "layer": "walls",
          "heightMm": 650,
          "source": {
            "object": "o1x03y3h",
            "need": "usb"
          },
          "note": "optional data point for a bedside hub"
        },
        {
          "id": "p3cirhpu",
          "kind": "socket",
          "x": 593,
          "y": 835,
          "label": "S7",
          "layer": "walls",
          "watts": 150,
          "heightMm": 1100,
          "source": {
            "object": "oegvul37",
            "need": "wb-power"
          },
          "note": "shaver / hair dryer socket (not within 0.6 m of the basin)"
        },
        {
          "id": "pm0krb6v",
          "kind": "light",
          "x": 593,
          "y": 780,
          "label": "L1",
          "layer": "ceiling",
          "watts": 60,
          "heightMm": 1900,
          "source": {
            "object": "oegvul37",
            "need": "wb-light"
          },
          "note": "mirror light"
        },
        {
          "id": "pgn15b5f",
          "kind": "socket",
          "x": 925,
          "y": 905,
          "label": "S8",
          "layer": "walls",
          "watts": 150,
          "heightMm": 1100,
          "source": {
            "object": "o9ym7v0n",
            "need": "wb-power"
          },
          "note": "shaver / hair dryer socket (not within 0.6 m of the basin)"
        },
        {
          "id": "prd5vef2",
          "kind": "light",
          "x": 974,
          "y": 905,
          "label": "L2",
          "layer": "ceiling",
          "watts": 60,
          "heightMm": 1900,
          "source": {
            "object": "o9ym7v0n",
            "need": "wb-light"
          },
          "note": "mirror light"
        },
        {
          "id": "ppeyoadw",
          "kind": "socket",
          "x": 974,
          "y": 905,
          "label": "S9",
          "layer": "walls",
          "watts": 150,
          "heightMm": 1100,
          "source": {
            "object": "orrguhzk",
            "need": "wb-power"
          },
          "note": "shaver / hair dryer socket (not within 0.6 m of the basin)"
        },
        {
          "id": "pfibhfg3",
          "kind": "light",
          "x": 1086,
          "y": 905,
          "label": "L3",
          "layer": "ceiling",
          "watts": 60,
          "heightMm": 1900,
          "source": {
            "object": "orrguhzk",
            "need": "wb-light"
          },
          "note": "mirror light"
        },
        {
          "id": "pvaz4bmd",
          "kind": "light",
          "x": 135,
          "y": 230,
          "label": "L4",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pksnyxng",
          "kind": "light",
          "x": 365,
          "y": 230,
          "label": "L5",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pk25itlh",
          "kind": "switch",
          "x": 195,
          "y": 433,
          "label": "SW7",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "p7uybcrs",
          "kind": "socket",
          "x": 472,
          "y": 220,
          "label": "S10",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "note": "general purpose"
        },
        {
          "id": "psu2gg1k",
          "kind": "socket",
          "x": 35,
          "y": 240,
          "label": "S11",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "note": "general purpose"
        },
        {
          "id": "p7u9w4xb",
          "kind": "light",
          "x": 640,
          "y": 125,
          "label": "L6",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "p3cz7e0o",
          "kind": "light",
          "x": 640,
          "y": 335,
          "label": "L7",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "p691yn8i",
          "kind": "switch",
          "x": 585,
          "y": 433,
          "label": "SW8",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "pkhcpplc",
          "kind": "socket",
          "x": 793,
          "y": 255,
          "label": "S12",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "note": "general purpose"
        },
        {
          "id": "pq1mv17c",
          "kind": "light",
          "x": 960,
          "y": 125,
          "label": "L8",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "paaqn745",
          "kind": "light",
          "x": 960,
          "y": 335,
          "label": "L9",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "py7ohic9",
          "kind": "switch",
          "x": 905,
          "y": 433,
          "label": "SW9",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "p2tb526a",
          "kind": "socket",
          "x": 1105,
          "y": 255,
          "label": "S13",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "note": "general purpose"
        },
        {
          "id": "pj394hwn",
          "kind": "light",
          "x": 295,
          "y": 500,
          "label": "L10",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pofgxot3",
          "kind": "light",
          "x": 845,
          "y": 500,
          "label": "L11",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pd5fq0lr",
          "kind": "switch",
          "x": 195,
          "y": 448,
          "label": "SW10",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "pgkk0qtq",
          "kind": "switch",
          "x": 585,
          "y": 448,
          "label": "SW11",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "pyvqoxfh",
          "kind": "switch",
          "x": 905,
          "y": 448,
          "label": "SW12",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "pefvwilb",
          "kind": "switch",
          "x": 135,
          "y": 553,
          "label": "SW13",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "pmwfl4ag",
          "kind": "switch",
          "x": 430,
          "y": 553,
          "label": "SW14",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "puvhyu0t",
          "kind": "switch",
          "x": 880,
          "y": 553,
          "label": "SW15",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "p61zqujq",
          "kind": "socket",
          "x": 103,
          "y": 448,
          "label": "S14",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "note": "general purpose"
        },
        {
          "id": "pcepd65u",
          "kind": "socket",
          "x": 510,
          "y": 448,
          "label": "S15",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "note": "general purpose"
        },
        {
          "id": "pedpdatn",
          "kind": "light",
          "x": 190,
          "y": 650,
          "label": "L12",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "penmzc9o",
          "kind": "light",
          "x": 190,
          "y": 830,
          "label": "L13",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "p6jffv8t",
          "kind": "switch",
          "x": 135,
          "y": 568,
          "label": "SW16",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "px7729tf",
          "kind": "socket",
          "x": 185,
          "y": 905,
          "label": "S16",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "note": "general purpose"
        },
        {
          "id": "p7u4goq3",
          "kind": "socket",
          "x": 35,
          "y": 735,
          "label": "S17",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "note": "general purpose"
        },
        {
          "id": "pwz5ev8i",
          "kind": "socket",
          "x": 353,
          "y": 745,
          "label": "S18",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "note": "general purpose"
        },
        {
          "id": "peym3y4a",
          "kind": "switch",
          "x": 430,
          "y": 568,
          "label": "SW17",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "p8j057ec",
          "kind": "socket",
          "x": 368,
          "y": 560,
          "label": "S19",
          "layer": "walls",
          "watts": 150,
          "heightMm": 1200,
          "note": "general purpose"
        },
        {
          "id": "pssc1ty9",
          "kind": "light",
          "x": 670,
          "y": 740,
          "label": "L14",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pm9ftueu",
          "kind": "socket",
          "x": 733,
          "y": 753,
          "label": "S20",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "note": "general purpose"
        },
        {
          "id": "pellni4s",
          "kind": "switch",
          "x": 880,
          "y": 568,
          "label": "SW18",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "note": "at the door, on the latch side"
        },
        {
          "id": "pok8axc4",
          "kind": "socket",
          "x": 740,
          "y": 905,
          "label": "S21",
          "layer": "walls",
          "watts": 150,
          "heightMm": 1200,
          "note": "general purpose"
        }
      ],
      "panels": [
        {
          "id": "m25k035z",
          "panelId": "pr9b2dbd",
          "x": 732,
          "y": 680
        },
        {
          "id": "m73lv1um",
          "panelId": "pguj1h0v",
          "x": 468,
          "y": 880
        }
      ],
      "circuits": [
        {
          "id": "cksqdh30",
          "name": "Lighting: Bedroom 1",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pdj4veok"
            },
            {
              "x": 140,
              "y": 20
            },
            {
              "x": 140,
              "y": 230
            },
            {
              "point": "pvaz4bmd"
            },
            {
              "x": 200,
              "y": 230
            },
            {
              "x": 200,
              "y": 440
            },
            {
              "x": 190,
              "y": 440
            },
            {
              "point": "pk25itlh"
            },
            {
              "x": 190,
              "y": 440
            },
            {
              "x": 190,
              "y": 230
            },
            {
              "point": "pksnyxng"
            },
            {
              "x": 370,
              "y": 230
            },
            {
              "x": 370,
              "y": 20
            },
            {
              "x": 360,
              "y": 20
            },
            {
              "point": "pgp5o5z0"
            }
          ],
          "layer": "walls",
          "panel": "m25k035z",
          "feed": "pksnyxng",
          "run": [
            {
              "x": 690,
              "y": 230
            },
            {
              "x": 690,
              "y": 560
            },
            {
              "x": 740,
              "y": 560
            },
            {
              "x": 740,
              "y": 680
            }
          ],
          "legs": [
            [
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    120,
                    1100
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
                    140,
                    20
                  ],
                  [
                    140,
                    230
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    140,
                    230
                  ],
                  [
                    200,
                    230
                  ],
                  [
                    200,
                    440
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wctxk39i",
                "p": [
                  [
                    180,
                    2500
                  ],
                  [
                    170,
                    2500
                  ],
                  [
                    170,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wctxk39i",
                "p": [
                  [
                    170,
                    1000
                  ],
                  [
                    170,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    190,
                    440
                  ],
                  [
                    190,
                    230
                  ],
                  [
                    370,
                    230
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    370,
                    230
                  ],
                  [
                    370,
                    20
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    350,
                    2500
                  ],
                  [
                    350,
                    1100
                  ],
                  [
                    340,
                    1100
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    370,
                    230
                  ],
                  [
                    690,
                    230
                  ],
                  [
                    690,
                    560
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    670,
                    2500
                  ],
                  [
                    720,
                    2500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    0,
                    2500
                  ],
                  [
                    0,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    720,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    0,
                    1500
                  ],
                  [
                    120,
                    1500
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cb6q4ro3",
          "name": "Lighting: Bedroom 2",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pw4sy89x"
            },
            {
              "x": 540,
              "y": 20
            },
            {
              "x": 540,
              "y": 130
            },
            {
              "x": 640,
              "y": 130
            },
            {
              "point": "p7u9w4xb"
            },
            {
              "x": 640,
              "y": 20
            },
            {
              "x": 750,
              "y": 20
            },
            {
              "point": "pz9bclya"
            },
            {
              "x": 750,
              "y": 20
            },
            {
              "x": 750,
              "y": 340
            },
            {
              "x": 640,
              "y": 340
            },
            {
              "point": "p3cz7e0o"
            },
            {
              "x": 640,
              "y": 440
            },
            {
              "x": 580,
              "y": 440
            },
            {
              "point": "p691yn8i"
            }
          ],
          "layer": "walls",
          "panel": "m25k035z",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    520,
                    1100
                  ],
                  [
                    520,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    540,
                    20
                  ],
                  [
                    540,
                    130
                  ],
                  [
                    640,
                    130
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    640,
                    130
                  ],
                  [
                    640,
                    20
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    620,
                    2500
                  ],
                  [
                    730,
                    2500
                  ],
                  [
                    730,
                    1100
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    730,
                    1100
                  ],
                  [
                    730,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    750,
                    20
                  ],
                  [
                    750,
                    340
                  ],
                  [
                    640,
                    340
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    640,
                    340
                  ],
                  [
                    640,
                    440
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wctxk39i",
                "p": [
                  [
                    620,
                    2500
                  ],
                  [
                    560,
                    2500
                  ],
                  [
                    560,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wctxk39i",
                "p": [
                  [
                    560,
                    1000
                  ],
                  [
                    560,
                    2500
                  ],
                  [
                    710,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    730,
                    440
                  ],
                  [
                    730,
                    560
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    710,
                    2500
                  ],
                  [
                    720,
                    2500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    0,
                    2500
                  ],
                  [
                    0,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    720,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    0,
                    1500
                  ],
                  [
                    120,
                    1500
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 580,
              "y": 440
            },
            {
              "x": 730,
              "y": 440
            },
            {
              "x": 730,
              "y": 560
            },
            {
              "x": 740,
              "y": 560
            },
            {
              "x": 740,
              "y": 680
            }
          ]
        },
        {
          "id": "cufsdcjw",
          "name": "Lighting: Bedroom 3",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "po8t8mel"
            },
            {
              "x": 860,
              "y": 20
            },
            {
              "x": 860,
              "y": 130
            },
            {
              "x": 960,
              "y": 130
            },
            {
              "point": "pq1mv17c"
            },
            {
              "x": 960,
              "y": 20
            },
            {
              "x": 1070,
              "y": 20
            },
            {
              "point": "p4nsndu8"
            },
            {
              "x": 1070,
              "y": 20
            },
            {
              "x": 1070,
              "y": 340
            },
            {
              "x": 960,
              "y": 340
            },
            {
              "point": "paaqn745"
            },
            {
              "x": 960,
              "y": 440
            },
            {
              "x": 900,
              "y": 440
            },
            {
              "point": "py7ohic9"
            }
          ],
          "layer": "walls",
          "panel": "m25k035z",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    840,
                    1100
                  ],
                  [
                    840,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    860,
                    20
                  ],
                  [
                    860,
                    130
                  ],
                  [
                    960,
                    130
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    960,
                    130
                  ],
                  [
                    960,
                    20
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    940,
                    2500
                  ],
                  [
                    1050,
                    2500
                  ],
                  [
                    1050,
                    1100
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    1050,
                    1100
                  ],
                  [
                    1050,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    1070,
                    20
                  ],
                  [
                    1070,
                    340
                  ],
                  [
                    960,
                    340
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    960,
                    340
                  ],
                  [
                    960,
                    440
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wctxk39i",
                "p": [
                  [
                    940,
                    2500
                  ],
                  [
                    880,
                    2500
                  ],
                  [
                    880,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wctxk39i",
                "p": [
                  [
                    880,
                    1000
                  ],
                  [
                    880,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    900,
                    440
                  ],
                  [
                    900,
                    560
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    880,
                    2500
                  ],
                  [
                    720,
                    2500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    0,
                    2500
                  ],
                  [
                    0,
                    1800
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    720,
                    1800
                  ],
                  [
                    720,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    0,
                    1500
                  ],
                  [
                    120,
                    1500
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 900,
              "y": 440
            },
            {
              "x": 900,
              "y": 560
            },
            {
              "x": 740,
              "y": 560
            },
            {
              "x": 740,
              "y": 680
            }
          ]
        },
        {
          "id": "cqryxg2w",
          "name": "Lighting: Bathroom",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pm0krb6v"
            },
            {
              "x": 600,
              "y": 780
            },
            {
              "x": 600,
              "y": 560
            },
            {
              "x": 420,
              "y": 560
            },
            {
              "point": "peym3y4a"
            }
          ],
          "layer": "ceiling",
          "panel": "m25k035z",
          "feed": "pm0krb6v",
          "run": [
            {
              "x": 740,
              "y": 780
            },
            {
              "x": 740,
              "y": 680
            }
          ],
          "legs": [
            [
              {
                "k": "w",
                "wall": "wfk5xekp",
                "p": [
                  [
                    220,
                    1900
                  ],
                  [
                    0,
                    1900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    580,
                    1900
                  ],
                  [
                    580,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wfk5xekp",
                "p": [
                  [
                    0,
                    2300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    580,
                    2300
                  ],
                  [
                    400,
                    2300
                  ],
                  [
                    400,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wfk5xekp",
                "p": [
                  [
                    220,
                    1900
                  ],
                  [
                    220,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    600,
                    780
                  ],
                  [
                    740,
                    780
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    220,
                    2500
                  ],
                  [
                    120,
                    2500
                  ],
                  [
                    120,
                    1500
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cucrwizi",
          "name": "Lighting: Shower room",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pellni4s"
            },
            {
              "x": 870,
              "y": 560
            },
            {
              "x": 740,
              "y": 560
            },
            {
              "x": 740,
              "y": 920
            },
            {
              "x": 970,
              "y": 920
            },
            {
              "point": "prd5vef2"
            },
            {
              "x": 970,
              "y": 920
            },
            {
              "x": 1090,
              "y": 920
            },
            {
              "point": "pfibhfg3"
            }
          ],
          "layer": "walls",
          "panel": "m25k035z",
          "feed": "pellni4s",
          "run": [
            {
              "x": 870,
              "y": 560
            },
            {
              "x": 740,
              "y": 560
            },
            {
              "x": 740,
              "y": 680
            }
          ],
          "legs": [
            [
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    850,
                    1000
                  ],
                  [
                    720,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    0,
                    1000
                  ],
                  [
                    0,
                    1900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    720,
                    1900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    0,
                    1900
                  ],
                  [
                    360,
                    1900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    380,
                    1900
                  ],
                  [
                    150,
                    1900
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    150,
                    1900
                  ],
                  [
                    150,
                    2100
                  ],
                  [
                    30,
                    2100
                  ],
                  [
                    30,
                    1900
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    850,
                    1000
                  ],
                  [
                    720,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    0,
                    1000
                  ],
                  [
                    0,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    720,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    0,
                    1500
                  ],
                  [
                    120,
                    1500
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c1zzodeu",
          "name": "Lighting: Landing",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pd5fq0lr"
            },
            {
              "x": 190,
              "y": 440
            },
            {
              "x": 300,
              "y": 440
            },
            {
              "x": 300,
              "y": 500
            },
            {
              "point": "pj394hwn"
            },
            {
              "x": 430,
              "y": 500
            },
            {
              "x": 430,
              "y": 560
            },
            {
              "x": 420,
              "y": 560
            },
            {
              "point": "pmwfl4ag"
            },
            {
              "x": 420,
              "y": 560
            },
            {
              "x": 420,
              "y": 440
            },
            {
              "x": 580,
              "y": 440
            },
            {
              "point": "pgkk0qtq"
            },
            {
              "x": 580,
              "y": 440
            },
            {
              "x": 850,
              "y": 440
            },
            {
              "x": 850,
              "y": 500
            },
            {
              "point": "pofgxot3"
            },
            {
              "x": 880,
              "y": 500
            },
            {
              "x": 880,
              "y": 560
            },
            {
              "x": 870,
              "y": 560
            },
            {
              "point": "puvhyu0t"
            },
            {
              "x": 870,
              "y": 560
            },
            {
              "x": 870,
              "y": 440
            },
            {
              "x": 900,
              "y": 440
            },
            {
              "point": "pyvqoxfh"
            },
            {
              "x": 900,
              "y": 440
            },
            {
              "x": 900,
              "y": 560
            },
            {
              "x": 130,
              "y": 560
            },
            {
              "point": "pefvwilb"
            }
          ],
          "layer": "walls",
          "panel": "m25k035z",
          "feed": "puvhyu0t",
          "run": [
            {
              "x": 870,
              "y": 560
            },
            {
              "x": 740,
              "y": 560
            },
            {
              "x": 740,
              "y": 680
            }
          ],
          "legs": [
            [
              {
                "k": "w",
                "wall": "wctxk39i",
                "p": [
                  [
                    170,
                    1000
                  ],
                  [
                    170,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    190,
                    440
                  ],
                  [
                    300,
                    440
                  ],
                  [
                    300,
                    500
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    300,
                    500
                  ],
                  [
                    430,
                    500
                  ],
                  [
                    430,
                    560
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    410,
                    2500
                  ],
                  [
                    400,
                    2500
                  ],
                  [
                    400,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    400,
                    1000
                  ],
                  [
                    400,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    420,
                    560
                  ],
                  [
                    420,
                    440
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wctxk39i",
                "p": [
                  [
                    400,
                    0
                  ],
                  [
                    460,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w92hvx8f",
                "p": [
                  [
                    420,
                    0
                  ],
                  [
                    420,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wctxk39i",
                "p": [
                  [
                    460,
                    1000
                  ],
                  [
                    560,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wctxk39i",
                "p": [
                  [
                    560,
                    1000
                  ],
                  [
                    560,
                    2500
                  ],
                  [
                    830,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    850,
                    440
                  ],
                  [
                    850,
                    500
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    850,
                    500
                  ],
                  [
                    880,
                    500
                  ],
                  [
                    880,
                    560
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    860,
                    2500
                  ],
                  [
                    850,
                    2500
                  ],
                  [
                    850,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    850,
                    1000
                  ],
                  [
                    850,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    870,
                    560
                  ],
                  [
                    870,
                    440
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wctxk39i",
                "p": [
                  [
                    850,
                    0
                  ],
                  [
                    850,
                    1000
                  ],
                  [
                    880,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wctxk39i",
                "p": [
                  [
                    880,
                    1000
                  ],
                  [
                    880,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    900,
                    440
                  ],
                  [
                    900,
                    560
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    880,
                    2500
                  ],
                  [
                    110,
                    2500
                  ],
                  [
                    110,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    850,
                    1000
                  ],
                  [
                    720,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    0,
                    1000
                  ],
                  [
                    0,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    720,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    0,
                    1500
                  ],
                  [
                    120,
                    1500
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "ci96js0d",
          "name": "Lighting: Bedroom 4",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "p6jffv8t"
            },
            {
              "x": 130,
              "y": 560
            },
            {
              "x": 130,
              "y": 650
            },
            {
              "x": 190,
              "y": 650
            },
            {
              "point": "pedpdatn"
            },
            {
              "x": 190,
              "y": 650
            },
            {
              "x": 190,
              "y": 830
            },
            {
              "point": "penmzc9o"
            }
          ],
          "layer": "walls",
          "panel": "m25k035z",
          "feed": "pedpdatn",
          "run": [
            {
              "x": 190,
              "y": 650
            },
            {
              "x": 740,
              "y": 650
            },
            {
              "x": 740,
              "y": 680
            }
          ],
          "legs": [
            [
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    110,
                    1000
                  ],
                  [
                    110,
                    2500
                  ]
                ]
              },
              {
                "k": "c",
                "p": [
                  [
                    130,
                    560
                  ],
                  [
                    130,
                    650
                  ],
                  [
                    190,
                    650
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    190,
                    650
                  ],
                  [
                    190,
                    830
                  ]
                ]
              }
            ],
            [
              {
                "k": "c",
                "p": [
                  [
                    190,
                    650
                  ],
                  [
                    740,
                    650
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    90,
                    2500
                  ],
                  [
                    90,
                    1500
                  ],
                  [
                    120,
                    1500
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cey672l9",
          "name": "Lighting: Stairs",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pssc1ty9"
            }
          ],
          "layer": "ceiling",
          "panel": "m25k035z",
          "legs": [
            [
              {
                "k": "c",
                "p": [
                  [
                    670,
                    740
                  ],
                  [
                    740,
                    740
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    180,
                    2500
                  ],
                  [
                    180,
                    1500
                  ],
                  [
                    120,
                    1500
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 670,
              "y": 740
            },
            {
              "x": 740,
              "y": 740
            },
            {
              "x": 740,
              "y": 680
            }
          ]
        },
        {
          "id": "cij15qgh",
          "name": "Sockets: Bedroom 1",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p8zkqe4i"
            },
            {
              "x": 150,
              "y": 20
            },
            {
              "x": 360,
              "y": 20
            },
            {
              "point": "pd012zqm"
            },
            {
              "x": 360,
              "y": 20
            },
            {
              "x": 480,
              "y": 20
            },
            {
              "x": 480,
              "y": 220
            },
            {
              "point": "p7uybcrs"
            },
            {
              "x": 480,
              "y": 220
            },
            {
              "x": 480,
              "y": 20
            },
            {
              "x": 20,
              "y": 20
            },
            {
              "x": 20,
              "y": 240
            },
            {
              "point": "psu2gg1k"
            }
          ],
          "layer": "walls",
          "panel": "m25k035z",
          "feed": "p7uybcrs",
          "run": [
            {
              "x": 480,
              "y": 220
            },
            {
              "x": 480,
              "y": 440
            },
            {
              "x": 580,
              "y": 440
            },
            {
              "x": 580,
              "y": 550
            },
            {
              "x": 740,
              "y": 550
            },
            {
              "x": 740,
              "y": 680
            }
          ],
          "legs": [
            [
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    130,
                    700
                  ],
                  [
                    340,
                    700
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    340,
                    700
                  ],
                  [
                    460,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w92hvx8f",
                "p": [
                  [
                    0,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    460,
                    700
                  ],
                  [
                    460,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w92hvx8f",
                "p": [
                  [
                    0,
                    300
                  ],
                  [
                    200,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w92hvx8f",
                "p": [
                  [
                    200,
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
                "wall": "w58jlbvr",
                "p": [
                  [
                    460,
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
                "wall": "wstkeedh",
                "p": [
                  [
                    900,
                    300
                  ],
                  [
                    680,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w92hvx8f",
                "p": [
                  [
                    200,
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
                "wall": "wctxk39i",
                "p": [
                  [
                    460,
                    300
                  ],
                  [
                    560,
                    300
                  ],
                  [
                    560,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    580,
                    440
                  ],
                  [
                    580,
                    550
                  ],
                  [
                    740,
                    550
                  ],
                  [
                    740,
                    560
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    720,
                    0
                  ],
                  [
                    720,
                    900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    0,
                    900
                  ],
                  [
                    120,
                    900
                  ],
                  [
                    120,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "cxu61972",
          "name": "Sockets: Bedroom 2",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p78m67pq"
            },
            {
              "x": 540,
              "y": 20
            },
            {
              "x": 750,
              "y": 20
            },
            {
              "point": "py62jm4i"
            },
            {
              "x": 750,
              "y": 20
            },
            {
              "x": 800,
              "y": 20
            },
            {
              "x": 800,
              "y": 260
            },
            {
              "point": "pkhcpplc"
            }
          ],
          "layer": "walls",
          "panel": "m25k035z",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    520,
                    700
                  ],
                  [
                    730,
                    700
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    730,
                    700
                  ],
                  [
                    780,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzxa5kt9",
                "p": [
                  [
                    0,
                    700
                  ],
                  [
                    0,
                    600
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    780,
                    600
                  ],
                  [
                    780,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzxa5kt9",
                "p": [
                  [
                    0,
                    300
                  ],
                  [
                    240,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wzxa5kt9",
                "p": [
                  [
                    240,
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
                "wall": "wctxk39i",
                "p": [
                  [
                    780,
                    300
                  ],
                  [
                    780,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    800,
                    440
                  ],
                  [
                    800,
                    560
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    780,
                    0
                  ],
                  [
                    720,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    0,
                    0
                  ],
                  [
                    0,
                    900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    720,
                    900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    0,
                    900
                  ],
                  [
                    120,
                    900
                  ],
                  [
                    120,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 800,
              "y": 260
            },
            {
              "x": 800,
              "y": 560
            },
            {
              "x": 740,
              "y": 560
            },
            {
              "x": 740,
              "y": 680
            }
          ]
        },
        {
          "id": "c834rlhh",
          "name": "Sockets: Bedroom 3",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "ppt878j1"
            },
            {
              "x": 860,
              "y": 20
            },
            {
              "x": 1070,
              "y": 20
            },
            {
              "point": "p6csjhgg"
            },
            {
              "x": 1070,
              "y": 20
            },
            {
              "x": 1120,
              "y": 20
            },
            {
              "x": 1120,
              "y": 260
            },
            {
              "point": "p2tb526a"
            }
          ],
          "layer": "walls",
          "panel": "m25k035z",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    840,
                    700
                  ],
                  [
                    1050,
                    700
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    1050,
                    700
                  ],
                  [
                    1100,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "weyo9g4p",
                "p": [
                  [
                    0,
                    700
                  ],
                  [
                    0,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    1100,
                    400
                  ],
                  [
                    1100,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "weyo9g4p",
                "p": [
                  [
                    0,
                    300
                  ],
                  [
                    240,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "weyo9g4p",
                "p": [
                  [
                    240,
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
                "wall": "wctxk39i",
                "p": [
                  [
                    1100,
                    300
                  ],
                  [
                    1100,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "weyo9g4p",
                "p": [
                  [
                    420,
                    0
                  ],
                  [
                    540,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    1100,
                    0
                  ],
                  [
                    970,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    990,
                    560
                  ],
                  [
                    990,
                    570
                  ],
                  [
                    860,
                    570
                  ],
                  [
                    860,
                    560
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    840,
                    0
                  ],
                  [
                    720,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    0,
                    0
                  ],
                  [
                    0,
                    800
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    720,
                    800
                  ],
                  [
                    720,
                    900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    0,
                    900
                  ],
                  [
                    120,
                    900
                  ],
                  [
                    120,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 1120,
              "y": 260
            },
            {
              "x": 1120,
              "y": 560
            },
            {
              "x": 990,
              "y": 560
            },
            {
              "x": 990,
              "y": 570
            },
            {
              "x": 860,
              "y": 570
            },
            {
              "x": 860,
              "y": 560
            },
            {
              "x": 740,
              "y": 560
            },
            {
              "x": 740,
              "y": 680
            }
          ]
        },
        {
          "id": "ckqpq3l7",
          "name": "Sockets: Bathroom",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p3cirhpu"
            },
            {
              "x": 600,
              "y": 840
            },
            {
              "x": 600,
              "y": 920
            },
            {
              "x": 360,
              "y": 920
            },
            {
              "x": 360,
              "y": 560
            },
            {
              "point": "p8j057ec"
            }
          ],
          "layer": "walls",
          "panel": "m25k035z",
          "feed": "p3cirhpu",
          "run": [
            {
              "x": 600,
              "y": 840
            },
            {
              "x": 600,
              "y": 920
            },
            {
              "x": 740,
              "y": 920
            },
            {
              "x": 740,
              "y": 680
            }
          ],
          "legs": [
            [
              {
                "k": "w",
                "wall": "wfk5xekp",
                "p": [
                  [
                    280,
                    1100
                  ],
                  [
                    360,
                    1100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    520,
                    1100
                  ],
                  [
                    760,
                    1100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wgp8rplw",
                "p": [
                  [
                    360,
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
                "wall": "wzolee1u",
                "p": [
                  [
                    340,
                    1100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wgp8rplw",
                "p": [
                  [
                    0,
                    1100
                  ],
                  [
                    0,
                    1200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    340,
                    1200
                  ],
                  [
                    350,
                    1200
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wfk5xekp",
                "p": [
                  [
                    280,
                    1100
                  ],
                  [
                    360,
                    1100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    520,
                    1100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wfk5xekp",
                "p": [
                  [
                    360,
                    1100
                  ],
                  [
                    360,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    520,
                    1000
                  ],
                  [
                    380,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    360,
                    1000
                  ],
                  [
                    120,
                    1000
                  ]
                ]
              }
            ]
          ]
        },
        {
          "id": "c3z2hkw5",
          "name": "Sockets: Shower room",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pgn15b5f"
            },
            {
              "x": 920,
              "y": 920
            },
            {
              "x": 970,
              "y": 920
            },
            {
              "point": "ppeyoadw"
            },
            {
              "x": 970,
              "y": 920
            },
            {
              "x": 740,
              "y": 920
            },
            {
              "point": "pok8axc4"
            }
          ],
          "layer": "walls",
          "panel": "m25k035z",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    200,
                    1100
                  ],
                  [
                    150,
                    1100
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    150,
                    1100
                  ],
                  [
                    150,
                    1300
                  ],
                  [
                    380,
                    1300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    360,
                    1300
                  ],
                  [
                    350,
                    1300
                  ],
                  [
                    350,
                    1200
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    350,
                    1200
                  ],
                  [
                    350,
                    1000
                  ],
                  [
                    120,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 740,
              "y": 680
            }
          ]
        },
        {
          "id": "c8pcdvzo",
          "name": "Sockets: Landing",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p61zqujq"
            },
            {
              "x": 100,
              "y": 440
            },
            {
              "x": 510,
              "y": 440
            },
            {
              "point": "pcepd65u"
            }
          ],
          "layer": "walls",
          "panel": "m25k035z",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wctxk39i",
                "p": [
                  [
                    80,
                    300
                  ],
                  [
                    80,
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
                    190,
                    440
                  ],
                  [
                    310,
                    440
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wctxk39i",
                "p": [
                  [
                    290,
                    0
                  ],
                  [
                    290,
                    300
                  ],
                  [
                    490,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wctxk39i",
                "p": [
                  [
                    490,
                    300
                  ],
                  [
                    490,
                    0
                  ],
                  [
                    560,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    580,
                    440
                  ],
                  [
                    580,
                    550
                  ],
                  [
                    740,
                    550
                  ],
                  [
                    740,
                    560
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    720,
                    0
                  ],
                  [
                    720,
                    900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    0,
                    900
                  ],
                  [
                    120,
                    900
                  ],
                  [
                    120,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 510,
              "y": 440
            },
            {
              "x": 580,
              "y": 440
            },
            {
              "x": 580,
              "y": 550
            },
            {
              "x": 740,
              "y": 550
            },
            {
              "x": 740,
              "y": 680
            }
          ]
        },
        {
          "id": "ci2ra94z",
          "name": "Sockets: Bedroom 4",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "px7729tf"
            },
            {
              "x": 180,
              "y": 920
            },
            {
              "x": 20,
              "y": 920
            },
            {
              "x": 20,
              "y": 730
            },
            {
              "point": "p7u4goq3"
            },
            {
              "x": 20,
              "y": 730
            },
            {
              "x": 20,
              "y": 920
            },
            {
              "x": 360,
              "y": 920
            },
            {
              "x": 360,
              "y": 740
            },
            {
              "point": "pwz5ev8i"
            }
          ],
          "layer": "walls",
          "panel": "m25k035z",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    940,
                    300
                  ],
                  [
                    1100,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wstkeedh",
                "p": [
                  [
                    0,
                    300
                  ],
                  [
                    190,
                    300
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "wstkeedh",
                "p": [
                  [
                    190,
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
                "wall": "wydmzkt3",
                "p": [
                  [
                    1100,
                    300
                  ],
                  [
                    760,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wgp8rplw",
                "p": [
                  [
                    360,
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
                "wall": "wgp8rplw",
                "p": [
                  [
                    180,
                    300
                  ],
                  [
                    360,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    760,
                    300
                  ],
                  [
                    380,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    360,
                    300
                  ],
                  [
                    120,
                    300
                  ],
                  [
                    120,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 360,
              "y": 740
            },
            {
              "x": 360,
              "y": 920
            },
            {
              "x": 740,
              "y": 920
            },
            {
              "x": 740,
              "y": 680
            }
          ]
        },
        {
          "id": "ck8644ih",
          "name": "Sockets: Stairs",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pm9ftueu"
            }
          ],
          "layer": "walls",
          "panel": "m25k035z",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w6vyszqk",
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
                    120,
                    1000
                  ]
                ]
              }
            ]
          ],
          "run": [
            {
              "x": 740,
              "y": 750
            },
            {
              "x": 740,
              "y": 680
            }
          ]
        },
        {
          "id": "cj70mzhj",
          "name": "Network cables",
          "medium": "network",
          "topology": "star",
          "cable": "Cat6",
          "color": "#2563eb",
          "nodes": [
            {
              "point": "pyyhnyb1"
            },
            {
              "point": "p9nfemm7"
            },
            {
              "point": "px85ee7h"
            },
            {
              "point": "pksngeqp"
            },
            {
              "point": "plydu8tp"
            },
            {
              "point": "pctz6r3x"
            }
          ],
          "layer": "walls",
          "panel": "m73lv1um",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    130,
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
                "wall": "wstkeedh",
                "p": [
                  [
                    900,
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
                "wall": "wydmzkt3",
                "p": [
                  [
                    1100,
                    700
                  ],
                  [
                    760,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wgp8rplw",
                "p": [
                  [
                    360,
                    700
                  ],
                  [
                    360,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    760,
                    1000
                  ],
                  [
                    640,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    340,
                    700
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
                    360,
                    20
                  ],
                  [
                    360,
                    560
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    340,
                    0
                  ],
                  [
                    340,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wgp8rplw",
                "p": [
                  [
                    0,
                    1000
                  ],
                  [
                    360,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    760,
                    1000
                  ],
                  [
                    640,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    520,
                    700
                  ],
                  [
                    520,
                    100
                  ],
                  [
                    460,
                    100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w92hvx8f",
                "p": [
                  [
                    0,
                    100
                  ],
                  [
                    420,
                    100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wctxk39i",
                "p": [
                  [
                    460,
                    100
                  ],
                  [
                    340,
                    100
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
                    360,
                    440
                  ],
                  [
                    360,
                    560
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    340,
                    0
                  ],
                  [
                    340,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wgp8rplw",
                "p": [
                  [
                    0,
                    1000
                  ],
                  [
                    360,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    760,
                    1000
                  ],
                  [
                    640,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    730,
                    700
                  ],
                  [
                    730,
                    800
                  ],
                  [
                    780,
                    800
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzxa5kt9",
                "p": [
                  [
                    0,
                    800
                  ],
                  [
                    420,
                    800
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wctxk39i",
                "p": [
                  [
                    780,
                    800
                  ],
                  [
                    680,
                    800
                  ],
                  [
                    680,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    700,
                    440
                  ],
                  [
                    600,
                    440
                  ],
                  [
                    600,
                    560
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    580,
                    0
                  ],
                  [
                    580,
                    900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wfk5xekp",
                "p": [
                  [
                    0,
                    900
                  ],
                  [
                    360,
                    900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    520,
                    900
                  ],
                  [
                    640,
                    900
                  ],
                  [
                    640,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    840,
                    700
                  ],
                  [
                    840,
                    800
                  ],
                  [
                    780,
                    800
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzxa5kt9",
                "p": [
                  [
                    0,
                    800
                  ],
                  [
                    420,
                    800
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wctxk39i",
                "p": [
                  [
                    780,
                    800
                  ],
                  [
                    680,
                    800
                  ],
                  [
                    680,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    700,
                    440
                  ],
                  [
                    600,
                    440
                  ],
                  [
                    600,
                    560
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    580,
                    0
                  ],
                  [
                    580,
                    900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wfk5xekp",
                "p": [
                  [
                    0,
                    900
                  ],
                  [
                    360,
                    900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    520,
                    900
                  ],
                  [
                    640,
                    900
                  ],
                  [
                    640,
                    1000
                  ]
                ]
              }
            ],
            [
              {
                "k": "w",
                "wall": "w58jlbvr",
                "p": [
                  [
                    1050,
                    700
                  ],
                  [
                    1050,
                    800
                  ],
                  [
                    1100,
                    800
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "weyo9g4p",
                "p": [
                  [
                    0,
                    800
                  ],
                  [
                    130,
                    800
                  ],
                  [
                    130,
                    700
                  ],
                  [
                    900,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    0,
                    700
                  ],
                  [
                    640,
                    700
                  ],
                  [
                    640,
                    1000
                  ]
                ]
              }
            ]
          ],
          "bends": {
            "pyyhnyb1": [
              {
                "x": 150,
                "y": 20
              },
              {
                "x": 20,
                "y": 20
              },
              {
                "x": 20,
                "y": 920
              },
              {
                "x": 480,
                "y": 920
              }
            ],
            "p9nfemm7": [
              {
                "x": 360,
                "y": 20
              },
              {
                "x": 360,
                "y": 920
              },
              {
                "x": 480,
                "y": 920
              }
            ],
            "px85ee7h": [
              {
                "x": 540,
                "y": 20
              },
              {
                "x": 480,
                "y": 20
              },
              {
                "x": 480,
                "y": 440
              },
              {
                "x": 360,
                "y": 440
              },
              {
                "x": 360,
                "y": 920
              },
              {
                "x": 480,
                "y": 920
              }
            ],
            "pksngeqp": [
              {
                "x": 750,
                "y": 20
              },
              {
                "x": 800,
                "y": 20
              },
              {
                "x": 800,
                "y": 440
              },
              {
                "x": 600,
                "y": 440
              },
              {
                "x": 600,
                "y": 920
              },
              {
                "x": 480,
                "y": 920
              }
            ],
            "plydu8tp": [
              {
                "x": 860,
                "y": 20
              },
              {
                "x": 800,
                "y": 20
              },
              {
                "x": 800,
                "y": 440
              },
              {
                "x": 600,
                "y": 440
              },
              {
                "x": 600,
                "y": 920
              },
              {
                "x": 480,
                "y": 920
              }
            ],
            "pctz6r3x": [
              {
                "x": 1070,
                "y": 20
              },
              {
                "x": 1120,
                "y": 20
              },
              {
                "x": 1120,
                "y": 920
              },
              {
                "x": 480,
                "y": 920
              }
            ]
          }
        }
      ],
      "elevationMm": 2850,
      "ceilingHeightMm": 2500,
      "walls": [
        {
          "id": "w58jlbvr",
          "x1": 20,
          "y1": 20,
          "x2": 1120,
          "y2": 20,
          "thicknessMm": 300,
          "heightMm": 2500
        },
        {
          "id": "weyo9g4p",
          "x1": 1120,
          "y1": 20,
          "x2": 1120,
          "y2": 920,
          "thicknessMm": 300,
          "heightMm": 2500
        },
        {
          "id": "wydmzkt3",
          "x1": 1120,
          "y1": 920,
          "x2": 20,
          "y2": 920,
          "thicknessMm": 300,
          "heightMm": 2500
        },
        {
          "id": "wstkeedh",
          "x1": 20,
          "y1": 920,
          "x2": 20,
          "y2": 20,
          "thicknessMm": 300,
          "heightMm": 2500
        },
        {
          "id": "wctxk39i",
          "x1": 20,
          "y1": 440,
          "x2": 1120,
          "y2": 440,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wzolee1u",
          "x1": 20,
          "y1": 560,
          "x2": 1120,
          "y2": 560,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "w92hvx8f",
          "x1": 480,
          "y1": 20,
          "x2": 480,
          "y2": 440,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wzxa5kt9",
          "x1": 800,
          "y1": 20,
          "x2": 800,
          "y2": 440,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wgp8rplw",
          "x1": 360,
          "y1": 560,
          "x2": 360,
          "y2": 920,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wfk5xekp",
          "x1": 600,
          "y1": 560,
          "x2": 600,
          "y2": 920,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "w6vyszqk",
          "x1": 740,
          "y1": 560,
          "x2": 740,
          "y2": 920,
          "thicknessMm": 150,
          "heightMm": 2500
        }
      ],
      "rooms": [
        {
          "id": "r09",
          "x": 250,
          "y": 230,
          "name": "Bedroom 1"
        },
        {
          "id": "r19",
          "x": 640,
          "y": 230,
          "name": "Bedroom 2"
        },
        {
          "id": "r29",
          "x": 960,
          "y": 230,
          "name": "Bedroom 3"
        },
        {
          "id": "r37",
          "x": 570,
          "y": 500,
          "name": "Landing"
        },
        {
          "id": "r49",
          "x": 190,
          "y": 740,
          "name": "Bedroom 4"
        },
        {
          "id": "r58",
          "x": 480,
          "y": 740,
          "name": "Bathroom"
        },
        {
          "id": "r66",
          "x": 670,
          "y": 740,
          "name": "Stairs"
        },
        {
          "id": "r711",
          "x": 930,
          "y": 740,
          "name": "Shower room"
        }
      ],
      "openings": [
        {
          "id": "ojmtjir8",
          "wallId": "wctxk39i",
          "kind": "door",
          "t": 0.20909090909090908,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "onzgk2yc",
          "wallId": "wctxk39i",
          "kind": "door",
          "t": 0.5636363636363636,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "ozputjp9",
          "wallId": "wctxk39i",
          "kind": "door",
          "t": 0.8545454545454545,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "oaex18gm",
          "wallId": "wzolee1u",
          "kind": "door",
          "t": 0.15454545454545454,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "o6c4ebtn",
          "wallId": "wzolee1u",
          "kind": "door",
          "t": 0.41818181818181815,
          "widthMm": 700,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "ocqzxfpn",
          "wallId": "wzolee1u",
          "kind": "door",
          "t": 0.8272727272727273,
          "widthMm": 700,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "o7iz8pcb",
          "wallId": "wzolee1u",
          "kind": "opening",
          "t": 0.5909090909090909,
          "widthMm": 1000,
          "heightMm": 2100,
          "sillMm": 0
        },
        {
          "id": "o577wfjq",
          "wallId": "w58jlbvr",
          "kind": "window",
          "t": 0.20909090909090908,
          "widthMm": 1800,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "ogum87bu",
          "wallId": "wstkeedh",
          "kind": "window",
          "t": 0.7666666666666667,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "os6jtazr",
          "wallId": "w58jlbvr",
          "kind": "window",
          "t": 0.5636363636363636,
          "widthMm": 1400,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "oil47au3",
          "wallId": "w58jlbvr",
          "kind": "window",
          "t": 0.8545454545454545,
          "widthMm": 1400,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "oxtsrg7g",
          "wallId": "weyo9g4p",
          "kind": "window",
          "t": 0.23333333333333334,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "o8pl58rb",
          "wallId": "wstkeedh",
          "kind": "window",
          "t": 0.2,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "okyqp9s2",
          "wallId": "wydmzkt3",
          "kind": "window",
          "t": 0.8454545454545455,
          "widthMm": 1400,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "oaop9iv9",
          "wallId": "wydmzkt3",
          "kind": "window",
          "t": 0.5818181818181818,
          "widthMm": 600,
          "heightMm": 600,
          "sillMm": 1300
        },
        {
          "id": "og1iai9q",
          "wallId": "wydmzkt3",
          "kind": "window",
          "t": 0.08181818181818182,
          "widthMm": 800,
          "heightMm": 800,
          "sillMm": 1100
        },
        {
          "id": "ot61ircg",
          "wallId": "weyo9g4p",
          "kind": "window",
          "t": 0.8,
          "widthMm": 800,
          "heightMm": 800,
          "sillMm": 1100
        },
        {
          "id": "o07wsb5r",
          "wallId": "wstkeedh",
          "kind": "window",
          "t": 0.4666666666666667,
          "widthMm": 800,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "o5drhu7p",
          "wallId": "weyo9g4p",
          "kind": "window",
          "t": 0.5333333333333333,
          "widthMm": 800,
          "heightMm": 1200,
          "sillMm": 900
        }
      ],
      "objects": [
        {
          "id": "ojd7aefu",
          "def": "nightstand",
          "x": 153,
          "y": 55,
          "rot": 0,
          "label": "Nightstand 1",
          "attach": {
            "wall": "w58jlbvr",
            "side": -1
          }
        },
        {
          "id": "o13ywwqn",
          "def": "bed",
          "x": 255,
          "y": 135,
          "rot": 0,
          "label": "Bed 1",
          "attach": {
            "wall": "w58jlbvr",
            "side": -1
          }
        },
        {
          "id": "o4jikotj",
          "def": "nightstand",
          "x": 358,
          "y": 55,
          "rot": 0,
          "label": "Nightstand 2",
          "attach": {
            "wall": "w58jlbvr",
            "side": -1
          }
        },
        {
          "id": "o4f5zga5",
          "def": "wardrobe",
          "x": 442.5,
          "y": 220,
          "rot": 90,
          "label": "Wardrobe 1",
          "attach": {
            "wall": "w92hvx8f",
            "side": -1
          }
        },
        {
          "id": "omha29sr",
          "def": "hvac-radiator",
          "x": 40,
          "y": 220,
          "rot": 270,
          "label": "Panel 1",
          "params": {
            "width": 1200,
            "type": 33
          },
          "attach": {
            "wall": "wstkeedh",
            "side": -1
          }
        },
        {
          "id": "o24130vc",
          "def": "nightstand",
          "x": 543,
          "y": 55,
          "rot": 0,
          "label": "Nightstand 3",
          "attach": {
            "wall": "w58jlbvr",
            "side": -1
          }
        },
        {
          "id": "oiip1w82",
          "def": "bed",
          "x": 645,
          "y": 135,
          "rot": 0,
          "label": "Bed 2",
          "attach": {
            "wall": "w58jlbvr",
            "side": -1
          }
        },
        {
          "id": "ogd974q7",
          "def": "nightstand",
          "x": 748,
          "y": 55,
          "rot": 0,
          "label": "Nightstand 4",
          "attach": {
            "wall": "w58jlbvr",
            "side": -1
          }
        },
        {
          "id": "oizwed1p",
          "def": "wardrobe",
          "x": 517.5,
          "y": 320,
          "rot": 270,
          "label": "Wardrobe 2",
          "attach": {
            "wall": "w92hvx8f",
            "side": 1
          }
        },
        {
          "id": "oagjxk9e",
          "def": "hvac-radiator",
          "x": 787.5,
          "y": 150,
          "rot": 90,
          "label": "Panel 2",
          "params": {
            "width": 1000,
            "type": 33
          },
          "attach": {
            "wall": "wzxa5kt9",
            "side": -1
          }
        },
        {
          "id": "o47knscl",
          "def": "nightstand",
          "x": 863,
          "y": 55,
          "rot": 0,
          "label": "Nightstand 5",
          "attach": {
            "wall": "w58jlbvr",
            "side": -1
          }
        },
        {
          "id": "oti0rsps",
          "def": "bed",
          "x": 965,
          "y": 135,
          "rot": 0,
          "label": "Bed 3",
          "attach": {
            "wall": "w58jlbvr",
            "side": -1
          }
        },
        {
          "id": "o1x03y3h",
          "def": "nightstand",
          "x": 1068,
          "y": 55,
          "rot": 0,
          "label": "Nightstand 6",
          "attach": {
            "wall": "w58jlbvr",
            "side": -1
          }
        },
        {
          "id": "ozprb2xj",
          "def": "wardrobe",
          "x": 837.5,
          "y": 330,
          "rot": 270,
          "label": "Wardrobe 3",
          "attach": {
            "wall": "wzxa5kt9",
            "side": 1
          }
        },
        {
          "id": "oobpk3ga",
          "def": "hvac-radiator",
          "x": 1100,
          "y": 220,
          "rot": 90,
          "label": "Panel 3",
          "params": {
            "width": 1000,
            "type": 33
          },
          "attach": {
            "wall": "weyo9g4p",
            "side": -1
          }
        },
        {
          "id": "ovz6jyfi",
          "def": "bed",
          "x": 135,
          "y": 800,
          "rot": 270,
          "label": "Bed 4",
          "attach": {
            "wall": "wstkeedh",
            "side": -1
          }
        },
        {
          "id": "o0qk62nd",
          "def": "wardrobe",
          "x": 322.5,
          "y": 790,
          "rot": 90,
          "label": "Wardrobe 4",
          "attach": {
            "wall": "wgp8rplw",
            "side": -1
          }
        },
        {
          "id": "o1gn15xt",
          "def": "hvac-radiator",
          "x": 170,
          "y": 900,
          "rot": 180,
          "label": "Panel 4",
          "params": {
            "width": 800,
            "type": 33
          },
          "attach": {
            "wall": "wydmzkt3",
            "side": -1
          }
        },
        {
          "id": "oe2ts61s",
          "def": "bath",
          "x": 405,
          "y": 755,
          "rot": 270,
          "label": "Bath 1",
          "attach": {
            "wall": "wgp8rplw",
            "side": 1
          }
        },
        {
          "id": "otq791a7",
          "def": "wc",
          "x": 560,
          "y": 719,
          "rot": 90,
          "label": "WC 1",
          "attach": {
            "wall": "wfk5xekp",
            "side": -1
          }
        },
        {
          "id": "oegvul37",
          "def": "basin",
          "x": 569.5,
          "y": 780,
          "rot": 90,
          "label": "Wash 1",
          "attach": {
            "wall": "wfk5xekp",
            "side": -1
          }
        },
        {
          "id": "oh2q2zqw",
          "def": "hvac-radiator-towel",
          "x": 425,
          "y": 901,
          "rot": 180,
          "label": "Towel 1",
          "params": {
            "width": 500,
            "height": 1200
          },
          "attach": {
            "wall": "wydmzkt3",
            "side": -1
          }
        },
        {
          "id": "o7d4vqdj",
          "def": "shower",
          "x": 1060,
          "y": 625,
          "rot": 90,
          "label": "Shower 1",
          "attach": {
            "wall": "weyo9g4p",
            "side": -1
          }
        },
        {
          "id": "oa75czi3",
          "def": "wc",
          "x": 1072.5,
          "y": 739,
          "rot": 90,
          "label": "WC 2",
          "attach": {
            "wall": "weyo9g4p",
            "side": -1
          }
        },
        {
          "id": "o9ym7v0n",
          "def": "basin",
          "x": 980,
          "y": 882,
          "rot": 180,
          "label": "Wash 2",
          "attach": {
            "wall": "wydmzkt3",
            "side": -1
          }
        },
        {
          "id": "orrguhzk",
          "def": "basin",
          "x": 1040,
          "y": 882,
          "rot": 180,
          "label": "Wash 3",
          "attach": {
            "wall": "wydmzkt3",
            "side": -1
          }
        },
        {
          "id": "oks3oi6a",
          "def": "hvac-chimney",
          "x": 885,
          "y": 880,
          "rot": 0,
          "label": "Chimney 1"
        },
        {
          "id": "on9dcnyu",
          "def": "hvac-radiator-towel",
          "x": 751.5,
          "y": 655,
          "rot": 270,
          "label": "Towel 2",
          "params": {
            "width": 500,
            "height": 1800
          },
          "attach": {
            "wall": "w6vyszqk",
            "side": 1
          }
        },
        {
          "id": "oyrburwh",
          "def": "hvac-radiator",
          "x": 40,
          "y": 510,
          "rot": 270,
          "label": "Panel 5",
          "params": {
            "width": 800,
            "type": 33
          },
          "attach": {
            "wall": "wstkeedh",
            "side": -1
          }
        }
      ],
      "plumbing": {
        "fixtures": [
          {
            "id": "xzgfsgol",
            "kind": "valve",
            "appliance": "radiator",
            "x": 35,
            "y": 166,
            "label": "RA1",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "omha29sr",
              "need": "rad-flow"
            },
            "flowLpm": 1.3
          },
          {
            "id": "xsxz9gtp",
            "kind": "valve",
            "appliance": "radiator",
            "x": 35,
            "y": 274,
            "label": "RA2",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "omha29sr",
              "need": "rad-return"
            },
            "flowLpm": 1.3
          },
          {
            "id": "xobqnuyy",
            "kind": "valve",
            "appliance": "radiator",
            "x": 793,
            "y": 195,
            "label": "RA3",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oagjxk9e",
              "need": "rad-flow"
            },
            "flowLpm": 1.1
          },
          {
            "id": "x28vklmd",
            "kind": "valve",
            "appliance": "radiator",
            "x": 793,
            "y": 105,
            "label": "RA4",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oagjxk9e",
              "need": "rad-return"
            },
            "flowLpm": 1.1
          },
          {
            "id": "xfwwd2d0",
            "kind": "valve",
            "appliance": "radiator",
            "x": 1105,
            "y": 265,
            "label": "RA5",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oobpk3ga",
              "need": "rad-flow"
            },
            "flowLpm": 1.1
          },
          {
            "id": "xuh1jfa4",
            "kind": "valve",
            "appliance": "radiator",
            "x": 1105,
            "y": 175,
            "label": "RA6",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oobpk3ga",
              "need": "rad-return"
            },
            "flowLpm": 1.1
          },
          {
            "id": "x2h31ne3",
            "kind": "valve",
            "appliance": "radiator",
            "x": 134,
            "y": 905,
            "label": "RA7",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "o1gn15xt",
              "need": "rad-flow"
            },
            "flowLpm": 0.9
          },
          {
            "id": "xpq978li",
            "kind": "valve",
            "appliance": "radiator",
            "x": 206,
            "y": 905,
            "label": "RA8",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "o1gn15xt",
              "need": "rad-return"
            },
            "flowLpm": 0.9
          },
          {
            "id": "xg85g2xl",
            "kind": "faucet",
            "appliance": "bath",
            "x": 368,
            "y": 685,
            "label": "BT1",
            "heightMm": 650,
            "source": {
              "object": "oe2ts61s",
              "need": "bath-cold"
            }
          },
          {
            "id": "xd9j5aqn",
            "kind": "siphon",
            "appliance": "bath",
            "x": 368,
            "y": 685,
            "label": "BT2",
            "heightMm": 120,
            "source": {
              "object": "oe2ts61s",
              "need": "bath-waste"
            }
          },
          {
            "id": "xmrvpic9",
            "kind": "valve",
            "appliance": "wc",
            "x": 593,
            "y": 719,
            "label": "WC1",
            "heightMm": 250,
            "source": {
              "object": "otq791a7",
              "need": "wc-cold"
            }
          },
          {
            "id": "xuk9507c",
            "kind": "siphon",
            "appliance": "wc",
            "x": 593,
            "y": 719,
            "label": "WC2",
            "heightMm": 180,
            "source": {
              "object": "otq791a7",
              "need": "wc-waste"
            }
          },
          {
            "id": "xbv98n9v",
            "kind": "faucet",
            "appliance": "basin",
            "x": 593,
            "y": 780,
            "label": "WB1",
            "heightMm": 550,
            "source": {
              "object": "oegvul37",
              "need": "wb-cold"
            }
          },
          {
            "id": "xa71c9mt",
            "kind": "siphon",
            "appliance": "basin",
            "x": 593,
            "y": 780,
            "label": "WB2",
            "heightMm": 500,
            "source": {
              "object": "oegvul37",
              "need": "wb-waste"
            }
          },
          {
            "id": "xgxh8a7w",
            "kind": "valve",
            "appliance": "radiator",
            "x": 405,
            "y": 905,
            "label": "RA9",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oh2q2zqw",
              "need": "tow-flow"
            },
            "flowLpm": 0.8
          },
          {
            "id": "xfjmmplo",
            "kind": "valve",
            "appliance": "radiator",
            "x": 445,
            "y": 905,
            "label": "RA10",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oh2q2zqw",
              "need": "tow-return"
            },
            "flowLpm": 0.8
          },
          {
            "id": "xul4jpxr",
            "kind": "faucet",
            "appliance": "shower",
            "x": 1105,
            "y": 625,
            "label": "SH1",
            "heightMm": 1000,
            "source": {
              "object": "o7d4vqdj",
              "need": "sh-cold"
            }
          },
          {
            "id": "xu1zs0ia",
            "kind": "siphon",
            "appliance": "shower",
            "x": 1105,
            "y": 625,
            "label": "SH2",
            "heightMm": 100,
            "source": {
              "object": "o7d4vqdj",
              "need": "sh-waste"
            }
          },
          {
            "id": "x5bd1p1o",
            "kind": "valve",
            "appliance": "wc",
            "x": 1105,
            "y": 739,
            "label": "WC3",
            "heightMm": 250,
            "source": {
              "object": "oa75czi3",
              "need": "wc-cold"
            }
          },
          {
            "id": "x406q7qz",
            "kind": "siphon",
            "appliance": "wc",
            "x": 1105,
            "y": 739,
            "label": "WC4",
            "heightMm": 180,
            "source": {
              "object": "oa75czi3",
              "need": "wc-waste"
            }
          },
          {
            "id": "x72g0odw",
            "kind": "faucet",
            "appliance": "basin",
            "x": 980,
            "y": 905,
            "label": "WB3",
            "heightMm": 550,
            "source": {
              "object": "o9ym7v0n",
              "need": "wb-cold"
            }
          },
          {
            "id": "xu8mp885",
            "kind": "siphon",
            "appliance": "basin",
            "x": 980,
            "y": 905,
            "label": "WB4",
            "heightMm": 500,
            "source": {
              "object": "o9ym7v0n",
              "need": "wb-waste"
            }
          },
          {
            "id": "x5p7wjou",
            "kind": "faucet",
            "appliance": "basin",
            "x": 1040,
            "y": 905,
            "label": "WB5",
            "heightMm": 550,
            "source": {
              "object": "orrguhzk",
              "need": "wb-cold"
            }
          },
          {
            "id": "xk3gwy36",
            "kind": "siphon",
            "appliance": "basin",
            "x": 1040,
            "y": 905,
            "label": "WB6",
            "heightMm": 500,
            "source": {
              "object": "orrguhzk",
              "need": "wb-waste"
            }
          },
          {
            "id": "x2ag4trh",
            "kind": "valve",
            "appliance": "radiator",
            "x": 748,
            "y": 635,
            "label": "RA11",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "on9dcnyu",
              "need": "tow-flow"
            },
            "flowLpm": 1.2
          },
          {
            "id": "xsf2720p",
            "kind": "valve",
            "appliance": "radiator",
            "x": 748,
            "y": 675,
            "label": "RA12",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "on9dcnyu",
              "need": "tow-return"
            },
            "flowLpm": 1.2
          },
          {
            "id": "xkh2uuw9",
            "kind": "valve",
            "appliance": "radiator",
            "x": 35,
            "y": 474,
            "label": "RA13",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oyrburwh",
              "need": "rad-flow"
            },
            "flowLpm": 0.9
          },
          {
            "id": "xcz2lcqr",
            "kind": "valve",
            "appliance": "radiator",
            "x": 35,
            "y": 546,
            "label": "RA14",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oyrburwh",
              "need": "rad-return"
            },
            "flowLpm": 0.9
          }
        ],
        "nodes": [
          {
            "id": "n0gxuzcn",
            "kind": "exit",
            "service": "waste",
            "x": 800,
            "y": 920,
            "label": "Stack to the ground floor",
            "stack": {
              "plan": "fa4m6fv2",
              "node": "n44z6wlp"
            }
          },
          {
            "id": "n7vgdzwv",
            "kind": "junction",
            "service": "waste",
            "x": 980,
            "y": 900
          },
          {
            "id": "n4get7h5",
            "kind": "junction",
            "service": "waste",
            "x": 591.3,
            "y": 780
          },
          {
            "id": "nsdxa9lu",
            "kind": "junction",
            "service": "waste",
            "x": 1040,
            "y": 900
          },
          {
            "id": "nqnz3x8b",
            "kind": "junction",
            "service": "waste",
            "x": 1100,
            "y": 740
          },
          {
            "id": "n9o6vv90",
            "kind": "junction",
            "service": "waste",
            "x": 591.3,
            "y": 719
          },
          {
            "id": "nrj86da0",
            "kind": "junction",
            "service": "cold",
            "x": 600,
            "y": 780
          },
          {
            "id": "nxvtfqcz",
            "kind": "junction",
            "service": "cold",
            "x": 600,
            "y": 720
          },
          {
            "id": "nln9e7xl",
            "kind": "junction",
            "service": "cold",
            "x": 970,
            "y": 920
          },
          {
            "id": "nlkh3rfb",
            "kind": "junction",
            "service": "cold",
            "x": 1030,
            "y": 920
          },
          {
            "id": "nig0ge0t",
            "kind": "junction",
            "service": "cold",
            "x": 1120,
            "y": 740
          },
          {
            "id": "n9i03l0k",
            "kind": "junction",
            "service": "hot",
            "x": 990,
            "y": 920
          },
          {
            "id": "n48xev9h",
            "kind": "junction",
            "service": "hot",
            "x": 1050,
            "y": 920
          },
          {
            "id": "nadup92l",
            "kind": "junction",
            "service": "hot",
            "x": 600,
            "y": 770
          },
          {
            "id": "ny3ynela",
            "kind": "junction",
            "service": "heat",
            "x": 440,
            "y": 920
          },
          {
            "id": "nxh9zldo",
            "kind": "junction",
            "service": "heat",
            "x": 740,
            "y": 640
          },
          {
            "id": "ngscqk2g",
            "kind": "junction",
            "service": "heat",
            "x": 800,
            "y": 230
          },
          {
            "id": "nmmictgk",
            "kind": "junction",
            "service": "heat",
            "x": 400,
            "y": 920
          },
          {
            "id": "n0804eej",
            "kind": "junction",
            "service": "heat",
            "x": 740,
            "y": 680
          },
          {
            "id": "notx27kh",
            "kind": "junction",
            "service": "heat",
            "x": 800,
            "y": 150
          },
          {
            "id": "nlx3wdtx",
            "kind": "junction",
            "service": "heat",
            "x": 210,
            "y": 920
          },
          {
            "id": "nw6ksetf",
            "kind": "junction",
            "service": "heat",
            "x": 130,
            "y": 920
          },
          {
            "id": "nks4glyu",
            "kind": "junction",
            "service": "heat",
            "x": 40,
            "y": 560
          },
          {
            "id": "naiaje52",
            "kind": "junction",
            "service": "heat",
            "x": 20,
            "y": 470
          }
        ],
        "pipes": [
          {
            "id": "ppfq9uvs9",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "xu8mp885",
              "service": "waste"
            },
            "b": {
              "node": "n7vgdzwv"
            },
            "route": [
              {
                "k": "w",
                "wall": "wydmzkt3",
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
                    980,
                    920
                  ],
                  [
                    980,
                    900
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 980,
                "y": 900
              }
            ]
          },
          {
            "id": "ppuuh58jd",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "n7vgdzwv"
            },
            "b": {
              "node": "n0gxuzcn"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    980,
                    900
                  ],
                  [
                    820,
                    900
                  ],
                  [
                    800,
                    920
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 980,
                "y": 900
              },
              {
                "x": 820,
                "y": 900
              },
              {
                "x": 800,
                "y": 920
              }
            ]
          },
          {
            "id": "ppnszt36v",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "xk3gwy36",
              "service": "waste"
            },
            "b": {
              "node": "nsdxa9lu"
            },
            "route": [
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    80,
                    500
                  ],
                  [
                    80,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    1040,
                    920
                  ],
                  [
                    1040,
                    900
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1040,
                "y": 900
              }
            ]
          },
          {
            "id": "ppfl206s7",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "xa71c9mt",
              "service": "waste"
            },
            "b": {
              "node": "n4get7h5"
            },
            "route": [
              {
                "k": "w",
                "wall": "wfk5xekp",
                "p": [
                  [
                    220,
                    500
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
                    600,
                    780
                  ],
                  [
                    590,
                    780
                  ]
                ]
              }
            ]
          },
          {
            "id": "pp5bjj38q",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "n4get7h5"
            },
            "b": {
              "node": "n0gxuzcn"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    590,
                    780
                  ],
                  [
                    590,
                    800
                  ],
                  [
                    650,
                    860
                  ],
                  [
                    740,
                    860
                  ],
                  [
                    800,
                    920
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 590,
                "y": 780
              },
              {
                "x": 590,
                "y": 800
              },
              {
                "x": 650,
                "y": 860
              },
              {
                "x": 740,
                "y": 860
              },
              {
                "x": 800,
                "y": 920
              }
            ]
          },
          {
            "id": "pp8ej7drl",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "fixture": "xuk9507c",
              "service": "waste"
            },
            "b": {
              "node": "n9o6vv90"
            },
            "route": [
              {
                "k": "w",
                "wall": "wfk5xekp",
                "p": [
                  [
                    160,
                    200
                  ],
                  [
                    160,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    600,
                    720
                  ],
                  [
                    590,
                    720
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 600,
                "y": 720
              },
              {
                "x": 590,
                "y": 720
              }
            ]
          },
          {
            "id": "pptill2un",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "nsdxa9lu"
            },
            "b": {
              "node": "n7vgdzwv"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1040,
                    900
                  ],
                  [
                    980,
                    900
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1040,
                "y": 900
              },
              {
                "x": 980,
                "y": 900
              }
            ]
          },
          {
            "id": "pp26l0nue",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "fixture": "x406q7qz",
              "service": "waste"
            },
            "b": {
              "node": "nqnz3x8b"
            },
            "route": [
              {
                "k": "w",
                "wall": "weyo9g4p",
                "p": [
                  [
                    720,
                    200
                  ],
                  [
                    720,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    1120,
                    740
                  ],
                  [
                    1100,
                    740
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1120,
                "y": 740
              },
              {
                "x": 1100,
                "y": 740
              }
            ]
          },
          {
            "id": "ppbilw7ry",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "nqnz3x8b"
            },
            "b": {
              "node": "nsdxa9lu"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    1100,
                    740
                  ],
                  [
                    1040,
                    800
                  ],
                  [
                    1040,
                    900
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1100,
                "y": 740
              },
              {
                "x": 1040,
                "y": 800
              },
              {
                "x": 1040,
                "y": 900
              }
            ]
          },
          {
            "id": "pp59q183b",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xu1zs0ia",
              "service": "waste"
            },
            "b": {
              "node": "nqnz3x8b"
            },
            "route": [
              {
                "k": "w",
                "wall": "weyo9g4p",
                "p": [
                  [
                    610,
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
                    1120,
                    640
                  ],
                  [
                    1100,
                    660
                  ],
                  [
                    1100,
                    740
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1120,
                "y": 625
              },
              {
                "x": 1120,
                "y": 640
              },
              {
                "x": 1100,
                "y": 660
              },
              {
                "x": 1100,
                "y": 740
              }
            ]
          },
          {
            "id": "ppgdapxnc",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "n9o6vv90"
            },
            "b": {
              "node": "n4get7h5"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    590,
                    720
                  ],
                  [
                    590,
                    780
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 590,
                "y": 720
              },
              {
                "x": 590,
                "y": 780
              }
            ]
          },
          {
            "id": "ppbc50yyw",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xd9j5aqn",
              "service": "waste"
            },
            "b": {
              "node": "n9o6vv90"
            },
            "route": [
              {
                "k": "w",
                "wall": "wgp8rplw",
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
                    360,
                    690
                  ],
                  [
                    560,
                    690
                  ],
                  [
                    590,
                    720
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 360,
                "y": 685
              },
              {
                "x": 360,
                "y": 690
              },
              {
                "x": 560,
                "y": 690
              },
              {
                "x": 590,
                "y": 720
              }
            ]
          },
          {
            "id": "ppeen4805",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xbv98n9v",
              "service": "cold"
            },
            "b": {
              "node": "nrj86da0"
            },
            "route": [
              {
                "k": "w",
                "wall": "wfk5xekp",
                "p": [
                  [
                    230,
                    600
                  ],
                  [
                    230,
                    400
                  ],
                  [
                    220,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 600,
                "y": 787.5
              },
              {
                "x": 600,
                "y": 780
              }
            ]
          },
          {
            "id": "pp5k5sm77",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "nrj86da0"
            },
            "b": {
              "marker": "pmrhw9zbd"
            },
            "route": [
              {
                "k": "w",
                "wall": "wfk5xekp",
                "p": [
                  [
                    220,
                    400
                  ],
                  [
                    360,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    520,
                    400
                  ],
                  [
                    380,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    360,
                    400
                  ],
                  [
                    360,
                    1200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    380,
                    1200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    360,
                    1200
                  ],
                  [
                    200,
                    1200
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 600,
                "y": 780
              },
              {
                "x": 600,
                "y": 920
              },
              {
                "x": 740,
                "y": 920
              },
              {
                "x": 740,
                "y": 760
              }
            ]
          },
          {
            "id": "pptafnmj9",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xmrvpic9",
              "service": "cold"
            },
            "b": {
              "node": "nxvtfqcz"
            },
            "route": [
              {
                "k": "w",
                "wall": "wfk5xekp",
                "p": [
                  [
                    160,
                    300
                  ],
                  [
                    160,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 600,
                "y": 720
              }
            ]
          },
          {
            "id": "ppapqi5xa",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "x72g0odw",
              "service": "cold"
            },
            "b": {
              "node": "nln9e7xl"
            },
            "route": [
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    150,
                    600
                  ],
                  [
                    150,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 970,
                "y": 903.8
              },
              {
                "x": 970,
                "y": 920
              }
            ]
          },
          {
            "id": "ppzkefurn",
            "service": "cold",
            "material": "pex",
            "dn": 25,
            "a": {
              "node": "nxvtfqcz"
            },
            "b": {
              "node": "nrj86da0"
            },
            "route": [
              {
                "k": "w",
                "wall": "wfk5xekp",
                "p": [
                  [
                    160,
                    400
                  ],
                  [
                    220,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 600,
                "y": 720
              },
              {
                "x": 600,
                "y": 780
              }
            ]
          },
          {
            "id": "ppbhh2byg",
            "service": "cold",
            "material": "pex",
            "dn": 25,
            "a": {
              "fixture": "xg85g2xl",
              "service": "cold"
            },
            "b": {
              "node": "nxvtfqcz"
            },
            "route": [
              {
                "k": "w",
                "wall": "wgp8rplw",
                "p": [
                  [
                    120,
                    700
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
                    360,
                    680
                  ],
                  [
                    600,
                    680
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wfk5xekp",
                "p": [
                  [
                    120,
                    0
                  ],
                  [
                    120,
                    400
                  ],
                  [
                    160,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 360,
                "y": 677.5
              },
              {
                "x": 360,
                "y": 680
              },
              {
                "x": 600,
                "y": 680
              },
              {
                "x": 600,
                "y": 720
              }
            ]
          },
          {
            "id": "ppn0k5ec9",
            "service": "cold",
            "material": "pex",
            "dn": 25,
            "a": {
              "node": "nln9e7xl"
            },
            "b": {
              "marker": "pmrhw9zbd"
            },
            "route": [
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    150,
                    400
                  ],
                  [
                    380,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    360,
                    400
                  ],
                  [
                    360,
                    1100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    380,
                    1100
                  ],
                  [
                    380,
                    1200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    360,
                    1200
                  ],
                  [
                    200,
                    1200
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 970,
                "y": 920
              },
              {
                "x": 740,
                "y": 920
              },
              {
                "x": 740,
                "y": 760
              }
            ]
          },
          {
            "id": "ppxmxwuie",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "x5p7wjou",
              "service": "cold"
            },
            "b": {
              "node": "nlkh3rfb"
            },
            "route": [
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    90,
                    600
                  ],
                  [
                    90,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1030,
                "y": 903.8
              },
              {
                "x": 1030,
                "y": 920
              }
            ]
          },
          {
            "id": "ppkfz8fnj",
            "service": "cold",
            "material": "pex",
            "dn": 25,
            "a": {
              "node": "nlkh3rfb"
            },
            "b": {
              "node": "nln9e7xl"
            },
            "route": [
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    90,
                    400
                  ],
                  [
                    150,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1030,
                "y": 920
              },
              {
                "x": 970,
                "y": 920
              }
            ]
          },
          {
            "id": "pp5vi3y2n",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "x5bd1p1o",
              "service": "cold"
            },
            "b": {
              "node": "nig0ge0t"
            },
            "route": [
              {
                "k": "w",
                "wall": "weyo9g4p",
                "p": [
                  [
                    720,
                    300
                  ],
                  [
                    720,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1120,
                "y": 740
              }
            ]
          },
          {
            "id": "ppj20kqe9",
            "service": "cold",
            "material": "pex",
            "dn": 25,
            "a": {
              "node": "nig0ge0t"
            },
            "b": {
              "node": "nlkh3rfb"
            },
            "route": [
              {
                "k": "w",
                "wall": "weyo9g4p",
                "p": [
                  [
                    720,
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
                "wall": "wydmzkt3",
                "p": [
                  [
                    0,
                    400
                  ],
                  [
                    90,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1120,
                "y": 740
              },
              {
                "x": 1120,
                "y": 920
              },
              {
                "x": 1030,
                "y": 920
              }
            ]
          },
          {
            "id": "ppduip85k",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xul4jpxr",
              "service": "cold"
            },
            "b": {
              "node": "nig0ge0t"
            },
            "route": [
              {
                "k": "w",
                "wall": "weyo9g4p",
                "p": [
                  [
                    610,
                    1000
                  ],
                  [
                    610,
                    400
                  ],
                  [
                    720,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1120,
                "y": 632.5
              },
              {
                "x": 1120,
                "y": 740
              }
            ]
          },
          {
            "id": "pptzqsiho",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xbv98n9v",
              "service": "hot"
            },
            "b": {
              "node": "nadup92l"
            },
            "route": [
              {
                "k": "w",
                "wall": "wfk5xekp",
                "p": [
                  [
                    210,
                    600
                  ],
                  [
                    210,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 600,
                "y": 772.5
              },
              {
                "x": 600,
                "y": 770
              }
            ]
          },
          {
            "id": "ppe8hahzw",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "x72g0odw",
              "service": "hot"
            },
            "b": {
              "node": "n9i03l0k"
            },
            "route": [
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    130,
                    600
                  ],
                  [
                    130,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 990,
                "y": 903.8
              },
              {
                "x": 990,
                "y": 920
              }
            ]
          },
          {
            "id": "pp28agtsj",
            "service": "hot",
            "material": "pex",
            "dn": 25,
            "a": {
              "node": "n9i03l0k"
            },
            "b": {
              "marker": "pmrhw9zbd"
            },
            "route": [
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    130,
                    500
                  ],
                  [
                    130,
                    900
                  ],
                  [
                    370,
                    900
                  ],
                  [
                    370,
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
                "wall": "w6vyszqk",
                "p": [
                  [
                    360,
                    1500
                  ],
                  [
                    200,
                    1500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 990,
                "y": 920
              },
              {
                "x": 740,
                "y": 920
              },
              {
                "x": 740,
                "y": 760
              }
            ]
          },
          {
            "id": "ppjkip2et",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "x5p7wjou",
              "service": "hot"
            },
            "b": {
              "node": "n48xev9h"
            },
            "route": [
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    70,
                    600
                  ],
                  [
                    70,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1050,
                "y": 903.8
              },
              {
                "x": 1050,
                "y": 920
              }
            ]
          },
          {
            "id": "ppmodukh8",
            "service": "hot",
            "material": "pex",
            "dn": 25,
            "a": {
              "node": "n48xev9h"
            },
            "b": {
              "node": "n9i03l0k"
            },
            "route": [
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    70,
                    500
                  ],
                  [
                    130,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1050,
                "y": 920
              },
              {
                "x": 990,
                "y": 920
              }
            ]
          },
          {
            "id": "pprmzrrf3",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xul4jpxr",
              "service": "hot"
            },
            "b": {
              "node": "n48xev9h"
            },
            "route": [
              {
                "k": "w",
                "wall": "weyo9g4p",
                "p": [
                  [
                    600,
                    1000
                  ],
                  [
                    600,
                    500
                  ],
                  [
                    900,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    0,
                    500
                  ],
                  [
                    70,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1120,
                "y": 617.5
              },
              {
                "x": 1120,
                "y": 920
              },
              {
                "x": 1050,
                "y": 920
              }
            ]
          },
          {
            "id": "ppjia8et3",
            "service": "hot",
            "material": "pex",
            "dn": 25,
            "a": {
              "node": "nadup92l"
            },
            "b": {
              "marker": "pmrhw9zbd"
            },
            "route": [
              {
                "k": "w",
                "wall": "wfk5xekp",
                "p": [
                  [
                    210,
                    500
                  ],
                  [
                    210,
                    1500
                  ],
                  [
                    360,
                    1500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    520,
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
                "wall": "w6vyszqk",
                "p": [
                  [
                    360,
                    1500
                  ],
                  [
                    200,
                    1500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 600,
                "y": 770
              },
              {
                "x": 600,
                "y": 920
              },
              {
                "x": 740,
                "y": 920
              },
              {
                "x": 740,
                "y": 760
              }
            ]
          },
          {
            "id": "pp4be2out",
            "service": "hot",
            "material": "pex",
            "dn": 25,
            "a": {
              "fixture": "xg85g2xl",
              "service": "hot"
            },
            "b": {
              "node": "nadup92l"
            },
            "route": [
              {
                "k": "w",
                "wall": "wgp8rplw",
                "p": [
                  [
                    130,
                    700
                  ],
                  [
                    210,
                    700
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
                    360,
                    770
                  ],
                  [
                    600,
                    770
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wfk5xekp",
                "p": [
                  [
                    210,
                    0
                  ],
                  [
                    210,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 360,
                "y": 692.5
              },
              {
                "x": 360,
                "y": 770
              },
              {
                "x": 600,
                "y": 770
              }
            ]
          },
          {
            "id": "pp3nv4ox5",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xsf2720p",
              "service": "heat"
            },
            "b": {
              "node": "n0804eej"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    120,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 740,
                "y": 675
              },
              {
                "x": 740,
                "y": 680
              }
            ]
          },
          {
            "id": "ppziqvdn5",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x2ag4trh",
              "service": "heat"
            },
            "b": {
              "node": "nxh9zldo"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w6vyszqk",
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
                "x": 740,
                "y": 635
              },
              {
                "x": 740,
                "y": 640
              }
            ]
          },
          {
            "id": "ppz3mw9ds",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xfjmmplo",
              "service": "heat"
            },
            "b": {
              "node": "ny3ynela"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    680,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 440,
                "y": 903.8
              },
              {
                "x": 440,
                "y": 920
              }
            ]
          },
          {
            "id": "ppp0m0wp9",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xgxh8a7w",
              "service": "heat"
            },
            "b": {
              "node": "nmmictgk"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    720,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 400,
                "y": 903.8
              },
              {
                "x": 400,
                "y": 920
              }
            ]
          },
          {
            "id": "ppet10hkf",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "ny3ynela"
            },
            "b": {
              "marker": "pmrhw9zbd"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    680,
                    100
                  ],
                  [
                    680,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    440,
                    920
                  ],
                  [
                    440,
                    870
                  ],
                  [
                    730,
                    870
                  ],
                  [
                    730,
                    760
                  ],
                  [
                    740,
                    760
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    200,
                    0
                  ],
                  [
                    200,
                    1100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 440,
                "y": 920
              },
              {
                "x": 440,
                "y": 870
              },
              {
                "x": 730,
                "y": 870
              },
              {
                "x": 730,
                "y": 760
              },
              {
                "x": 732,
                "y": 760
              }
            ]
          },
          {
            "id": "ppckzgrnv",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xpq978li",
              "service": "heat"
            },
            "b": {
              "node": "nlx3wdtx"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    910,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 210,
                "y": 903.8
              },
              {
                "x": 210,
                "y": 920
              }
            ]
          },
          {
            "id": "pp435m0ub",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nxh9zldo"
            },
            "b": {
              "marker": "pmrhw9zbd"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    80,
                    100
                  ],
                  [
                    80,
                    1100
                  ],
                  [
                    200,
                    1100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 740,
                "y": 640
              },
              {
                "x": 740,
                "y": 760
              },
              {
                "x": 732,
                "y": 760
              }
            ]
          },
          {
            "id": "pp40avzq3",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xobqnuyy",
              "service": "heat"
            },
            "b": {
              "node": "ngscqk2g"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wzxa5kt9",
                "p": [
                  [
                    180,
                    100
                  ],
                  [
                    210,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 800,
                "y": 195
              },
              {
                "x": 800,
                "y": 230
              }
            ]
          },
          {
            "id": "pp1bjr8or",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "ngscqk2g"
            },
            "b": {
              "node": "nxh9zldo"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wzxa5kt9",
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
                    800,
                    230
                  ],
                  [
                    730,
                    230
                  ],
                  [
                    730,
                    640
                  ],
                  [
                    740,
                    640
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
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
                "x": 800,
                "y": 230
              },
              {
                "x": 730,
                "y": 230
              },
              {
                "x": 730,
                "y": 640
              },
              {
                "x": 740,
                "y": 640
              }
            ]
          },
          {
            "id": "ppa8nocgs",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xfwwd2d0",
              "service": "heat"
            },
            "b": {
              "node": "ngscqk2g"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "weyo9g4p",
                "p": [
                  [
                    250,
                    100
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
                    1120,
                    270
                  ],
                  [
                    810,
                    270
                  ],
                  [
                    810,
                    230
                  ],
                  [
                    800,
                    230
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzxa5kt9",
                "p": [
                  [
                    210,
                    0
                  ],
                  [
                    210,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1120,
                "y": 265
              },
              {
                "x": 1120,
                "y": 270
              },
              {
                "x": 810,
                "y": 270
              },
              {
                "x": 810,
                "y": 230
              },
              {
                "x": 800,
                "y": 230
              }
            ]
          },
          {
            "id": "ppp8v3lgd",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nmmictgk"
            },
            "b": {
              "marker": "pmrhw9zbd"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    720,
                    100
                  ],
                  [
                    720,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    400,
                    920
                  ],
                  [
                    400,
                    870
                  ],
                  [
                    730,
                    870
                  ],
                  [
                    730,
                    760
                  ],
                  [
                    740,
                    760
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    200,
                    0
                  ],
                  [
                    200,
                    1100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 400,
                "y": 920
              },
              {
                "x": 400,
                "y": 870
              },
              {
                "x": 730,
                "y": 870
              },
              {
                "x": 730,
                "y": 760
              },
              {
                "x": 732,
                "y": 760
              }
            ]
          },
          {
            "id": "ppaja4zk2",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x2h31ne3",
              "service": "heat"
            },
            "b": {
              "node": "nw6ksetf"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    990,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 130,
                "y": 903.8
              },
              {
                "x": 130,
                "y": 920
              }
            ]
          },
          {
            "id": "pplim0p1f",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n0804eej"
            },
            "b": {
              "marker": "pmrhw9zbd"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w6vyszqk",
                "p": [
                  [
                    120,
                    100
                  ],
                  [
                    200,
                    100
                  ],
                  [
                    200,
                    1100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 740,
                "y": 680
              },
              {
                "x": 740,
                "y": 760
              },
              {
                "x": 732,
                "y": 760
              }
            ]
          },
          {
            "id": "pp03xhmjx",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x28vklmd",
              "service": "heat"
            },
            "b": {
              "node": "notx27kh"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wzxa5kt9",
                "p": [
                  [
                    90,
                    100
                  ],
                  [
                    130,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 800,
                "y": 105
              },
              {
                "x": 800,
                "y": 150
              }
            ]
          },
          {
            "id": "pp9b8cj2w",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "notx27kh"
            },
            "b": {
              "node": "n0804eej"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wzxa5kt9",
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
                    800,
                    150
                  ],
                  [
                    730,
                    150
                  ],
                  [
                    730,
                    680
                  ],
                  [
                    740,
                    680
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6vyszqk",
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
                "x": 800,
                "y": 150
              },
              {
                "x": 730,
                "y": 150
              },
              {
                "x": 730,
                "y": 680
              },
              {
                "x": 740,
                "y": 680
              }
            ]
          },
          {
            "id": "ppjgzkgln",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xuh1jfa4",
              "service": "heat"
            },
            "b": {
              "node": "notx27kh"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "weyo9g4p",
                "p": [
                  [
                    160,
                    100
                  ],
                  [
                    160,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    1120,
                    180
                  ],
                  [
                    800,
                    180
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzxa5kt9",
                "p": [
                  [
                    160,
                    0
                  ],
                  [
                    160,
                    100
                  ],
                  [
                    130,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 1120,
                "y": 175
              },
              {
                "x": 1120,
                "y": 180
              },
              {
                "x": 800,
                "y": 180
              },
              {
                "x": 800,
                "y": 150
              }
            ]
          },
          {
            "id": "pppbzzthc",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nlx3wdtx"
            },
            "b": {
              "node": "ny3ynela"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    910,
                    100
                  ],
                  [
                    680,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 210,
                "y": 920
              },
              {
                "x": 440,
                "y": 920
              }
            ]
          },
          {
            "id": "ppx3q2t96",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xcz2lcqr",
              "service": "heat"
            },
            "b": {
              "node": "nks4glyu"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    20,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 40,
                "y": 551.3
              },
              {
                "x": 40,
                "y": 560
              }
            ]
          },
          {
            "id": "ppaceoqvh",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nw6ksetf"
            },
            "b": {
              "node": "nmmictgk"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    990,
                    100
                  ],
                  [
                    720,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 130,
                "y": 920
              },
              {
                "x": 400,
                "y": 920
              }
            ]
          },
          {
            "id": "pp30fi23p",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xkh2uuw9",
              "service": "heat"
            },
            "b": {
              "node": "naiaje52"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wstkeedh",
                "p": [
                  [
                    450,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 20,
                "y": 474
              },
              {
                "x": 20,
                "y": 470
              }
            ]
          },
          {
            "id": "ppwgvo5zn",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nks4glyu"
            },
            "b": {
              "node": "nlx3wdtx"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    20,
                    100
                  ],
                  [
                    20,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    40,
                    560
                  ],
                  [
                    40,
                    900
                  ],
                  [
                    210,
                    900
                  ],
                  [
                    210,
                    920
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    910,
                    0
                  ],
                  [
                    910,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 40,
                "y": 560
              },
              {
                "x": 40,
                "y": 900
              },
              {
                "x": 210,
                "y": 900
              },
              {
                "x": 210,
                "y": 920
              }
            ]
          },
          {
            "id": "ppsenrrrh",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xsxz9gtp",
              "service": "heat"
            },
            "b": {
              "node": "nks4glyu"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wstkeedh",
                "p": [
                  [
                    650,
                    100
                  ],
                  [
                    650,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    20,
                    270
                  ],
                  [
                    40,
                    270
                  ],
                  [
                    40,
                    560
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wzolee1u",
                "p": [
                  [
                    20,
                    0
                  ],
                  [
                    20,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 20,
                "y": 274
              },
              {
                "x": 20,
                "y": 270
              },
              {
                "x": 40,
                "y": 270
              },
              {
                "x": 40,
                "y": 560
              }
            ]
          },
          {
            "id": "ppbejt1tf",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "naiaje52"
            },
            "b": {
              "node": "nw6ksetf"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wstkeedh",
                "p": [
                  [
                    450,
                    100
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
                    20,
                    470
                  ],
                  [
                    130,
                    470
                  ],
                  [
                    130,
                    920
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wydmzkt3",
                "p": [
                  [
                    990,
                    0
                  ],
                  [
                    990,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 20,
                "y": 470
              },
              {
                "x": 130,
                "y": 470
              },
              {
                "x": 130,
                "y": 920
              }
            ]
          },
          {
            "id": "ppp50kuzm",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xzgfsgol",
              "service": "heat"
            },
            "b": {
              "node": "naiaje52"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wstkeedh",
                "p": [
                  [
                    750,
                    100
                  ],
                  [
                    450,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 20,
                "y": 166
              },
              {
                "x": 20,
                "y": 470
              }
            ]
          }
        ],
        "markers": [
          {
            "id": "pmrhw9zbd",
            "panelId": "wppcglsp4",
            "x": 732,
            "y": 760
          }
        ]
      },
      "suggestions": [
        {
          "id": "smxf2wkz947zot",
          "key": "ojd7aefu:sockets",
          "kind": "power",
          "x": 153,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 2,
          "label": "Nightstand 1: socket",
          "note": "bedside sockets",
          "object": "ojd7aefu",
          "need": "sockets",
          "wall": "w58jlbvr",
          "status": "accepted",
          "made": {
            "point": "p8zkqe4i"
          }
        },
        {
          "id": "smxf2wkz948v29",
          "key": "ojd7aefu:switch",
          "kind": "switch",
          "x": 144,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Nightstand 1: light switch",
          "note": "light switch within reach of the bed",
          "object": "ojd7aefu",
          "need": "switch",
          "wall": "w58jlbvr",
          "status": "accepted",
          "made": {
            "point": "pdj4veok"
          }
        },
        {
          "id": "smxf2wkz949nie",
          "key": "ojd7aefu:usb",
          "kind": "network",
          "x": 153,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Nightstand 1: network outlet",
          "note": "optional data point for a bedside hub",
          "object": "ojd7aefu",
          "need": "usb",
          "wall": "w58jlbvr",
          "status": "accepted",
          "made": {
            "point": "pyyhnyb1"
          }
        },
        {
          "id": "smxf2wkz94apt2",
          "key": "o4jikotj:sockets",
          "kind": "power",
          "x": 358,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 2,
          "label": "Nightstand 2: socket",
          "note": "bedside sockets",
          "object": "o4jikotj",
          "need": "sockets",
          "wall": "w58jlbvr",
          "status": "accepted",
          "made": {
            "point": "pd012zqm"
          }
        },
        {
          "id": "smxf2wkz94b2q0",
          "key": "o4jikotj:switch",
          "kind": "switch",
          "x": 358,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Nightstand 2: light switch",
          "note": "light switch within reach of the bed",
          "object": "o4jikotj",
          "need": "switch",
          "wall": "w58jlbvr",
          "status": "accepted",
          "made": {
            "point": "pgp5o5z0"
          }
        },
        {
          "id": "smxf2wkz94cchl",
          "key": "o4jikotj:usb",
          "kind": "network",
          "x": 358,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Nightstand 2: network outlet",
          "note": "optional data point for a bedside hub",
          "object": "o4jikotj",
          "need": "usb",
          "wall": "w58jlbvr",
          "status": "accepted",
          "made": {
            "point": "p9nfemm7"
          }
        },
        {
          "id": "smxf2wkz94dt6u",
          "key": "omha29sr:rad-flow",
          "kind": "heat",
          "x": 35,
          "y": 166,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 1: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "omha29sr",
          "need": "rad-flow",
          "wall": "wstkeedh",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xzgfsgol"
            ]
          }
        },
        {
          "id": "smxf2wkz94e70k",
          "key": "omha29sr:rad-return",
          "kind": "heat",
          "x": 35,
          "y": 274,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 1: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "omha29sr",
          "need": "rad-return",
          "wall": "wstkeedh",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xsxz9gtp"
            ]
          }
        },
        {
          "id": "smxf2wkz94for0",
          "key": "o24130vc:sockets",
          "kind": "power",
          "x": 543,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 2,
          "label": "Nightstand 3: socket",
          "note": "bedside sockets",
          "object": "o24130vc",
          "need": "sockets",
          "wall": "w58jlbvr",
          "status": "accepted",
          "made": {
            "point": "p78m67pq"
          }
        },
        {
          "id": "smxf2wkz94gh8q",
          "key": "o24130vc:switch",
          "kind": "switch",
          "x": 543,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Nightstand 3: light switch",
          "note": "light switch within reach of the bed",
          "object": "o24130vc",
          "need": "switch",
          "wall": "w58jlbvr",
          "status": "accepted",
          "made": {
            "point": "pw4sy89x"
          }
        },
        {
          "id": "smxf2wkz94hwqa",
          "key": "o24130vc:usb",
          "kind": "network",
          "x": 543,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Nightstand 3: network outlet",
          "note": "optional data point for a bedside hub",
          "object": "o24130vc",
          "need": "usb",
          "wall": "w58jlbvr",
          "status": "accepted",
          "made": {
            "point": "px85ee7h"
          }
        },
        {
          "id": "smxf2wkz94i7w1",
          "key": "ogd974q7:sockets",
          "kind": "power",
          "x": 748,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 2,
          "label": "Nightstand 4: socket",
          "note": "bedside sockets",
          "object": "ogd974q7",
          "need": "sockets",
          "wall": "w58jlbvr",
          "status": "accepted",
          "made": {
            "point": "py62jm4i"
          }
        },
        {
          "id": "smxf2wkz94j3gt",
          "key": "ogd974q7:switch",
          "kind": "switch",
          "x": 748,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Nightstand 4: light switch",
          "note": "light switch within reach of the bed",
          "object": "ogd974q7",
          "need": "switch",
          "wall": "w58jlbvr",
          "status": "accepted",
          "made": {
            "point": "pz9bclya"
          }
        },
        {
          "id": "smxf2wkz94kbkb",
          "key": "ogd974q7:usb",
          "kind": "network",
          "x": 748,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Nightstand 4: network outlet",
          "note": "optional data point for a bedside hub",
          "object": "ogd974q7",
          "need": "usb",
          "wall": "w58jlbvr",
          "status": "accepted",
          "made": {
            "point": "pksngeqp"
          }
        },
        {
          "id": "smxf2wkz94lfj1",
          "key": "oagjxk9e:rad-flow",
          "kind": "heat",
          "x": 792.5,
          "y": 195,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 2: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oagjxk9e",
          "need": "rad-flow",
          "wall": "wzxa5kt9",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xobqnuyy"
            ]
          }
        },
        {
          "id": "smxf2wkz94mnh3",
          "key": "oagjxk9e:rad-return",
          "kind": "heat",
          "x": 792.5,
          "y": 105,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 2: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oagjxk9e",
          "need": "rad-return",
          "wall": "wzxa5kt9",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x28vklmd"
            ]
          }
        },
        {
          "id": "smxf2wkz94njz8",
          "key": "o47knscl:sockets",
          "kind": "power",
          "x": 863,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 2,
          "label": "Nightstand 5: socket",
          "note": "bedside sockets",
          "object": "o47knscl",
          "need": "sockets",
          "wall": "w58jlbvr",
          "status": "accepted",
          "made": {
            "point": "ppt878j1"
          }
        },
        {
          "id": "smxf2wkz94of3o",
          "key": "o47knscl:switch",
          "kind": "switch",
          "x": 863,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Nightstand 5: light switch",
          "note": "light switch within reach of the bed",
          "object": "o47knscl",
          "need": "switch",
          "wall": "w58jlbvr",
          "status": "accepted",
          "made": {
            "point": "po8t8mel"
          }
        },
        {
          "id": "smxf2wkz94p66i",
          "key": "o47knscl:usb",
          "kind": "network",
          "x": 863,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Nightstand 5: network outlet",
          "note": "optional data point for a bedside hub",
          "object": "o47knscl",
          "need": "usb",
          "wall": "w58jlbvr",
          "status": "accepted",
          "made": {
            "point": "plydu8tp"
          }
        },
        {
          "id": "smxf2wkz94q1dz",
          "key": "o1x03y3h:sockets",
          "kind": "power",
          "x": 1068,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 2,
          "label": "Nightstand 6: socket",
          "note": "bedside sockets",
          "object": "o1x03y3h",
          "need": "sockets",
          "wall": "w58jlbvr",
          "status": "accepted",
          "made": {
            "point": "p6csjhgg"
          }
        },
        {
          "id": "smxf2wkz94rrdm",
          "key": "o1x03y3h:switch",
          "kind": "switch",
          "x": 1068,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Nightstand 6: light switch",
          "note": "light switch within reach of the bed",
          "object": "o1x03y3h",
          "need": "switch",
          "wall": "w58jlbvr",
          "status": "accepted",
          "made": {
            "point": "p4nsndu8"
          }
        },
        {
          "id": "smxf2wkz94sgw4",
          "key": "o1x03y3h:usb",
          "kind": "network",
          "x": 1068,
          "y": 35,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Nightstand 6: network outlet",
          "note": "optional data point for a bedside hub",
          "object": "o1x03y3h",
          "need": "usb",
          "wall": "w58jlbvr",
          "status": "accepted",
          "made": {
            "point": "pctz6r3x"
          }
        },
        {
          "id": "smxf2wkz94ty14",
          "key": "oobpk3ga:rad-flow",
          "kind": "heat",
          "x": 1105,
          "y": 265,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 3: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oobpk3ga",
          "need": "rad-flow",
          "wall": "weyo9g4p",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xfwwd2d0"
            ]
          }
        },
        {
          "id": "smxf2wkz94udob",
          "key": "oobpk3ga:rad-return",
          "kind": "heat",
          "x": 1105,
          "y": 175,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 3: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oobpk3ga",
          "need": "rad-return",
          "wall": "weyo9g4p",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xuh1jfa4"
            ]
          }
        },
        {
          "id": "smxf2wkz94v7ei",
          "key": "o1gn15xt:rad-flow",
          "kind": "heat",
          "x": 134,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 4: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "o1gn15xt",
          "need": "rad-flow",
          "wall": "wydmzkt3",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x2h31ne3"
            ]
          }
        },
        {
          "id": "smxf2wkz94w1jb",
          "key": "o1gn15xt:rad-return",
          "kind": "heat",
          "x": 206,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 4: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "o1gn15xt",
          "need": "rad-return",
          "wall": "wydmzkt3",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xpq978li"
            ]
          }
        },
        {
          "id": "smxf2wkz94xbg5",
          "key": "oe2ts61s:bath-cold",
          "kind": "cold",
          "x": 367.5,
          "y": 677.5,
          "nx": 1,
          "ny": 0,
          "heightMm": 650,
          "count": 1,
          "label": "Bath 1: cold water",
          "note": "bath tap, cold - fitting: wall elbow for the mixer eccentrics (female) G 3/4\", Ø20",
          "object": "oe2ts61s",
          "need": "bath-cold",
          "wall": "wgp8rplw",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xg85g2xl"
            ]
          }
        },
        {
          "id": "smxf2wkz94ywpo",
          "key": "oe2ts61s:bath-hot",
          "kind": "hot",
          "x": 367.5,
          "y": 692.5,
          "nx": 1,
          "ny": 0,
          "heightMm": 650,
          "count": 1,
          "label": "Bath 1: hot water",
          "note": "bath tap, hot - fitting: wall elbow for the mixer eccentrics (female) G 3/4\", Ø20",
          "object": "oe2ts61s",
          "need": "bath-hot",
          "wall": "wgp8rplw",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xg85g2xl"
            ]
          }
        },
        {
          "id": "smxf2wkza4zh4d",
          "key": "oe2ts61s:bath-waste",
          "kind": "waste",
          "x": 367.5,
          "y": 685,
          "nx": 1,
          "ny": 0,
          "heightMm": 120,
          "count": 1,
          "label": "Bath 1: waste",
          "note": "waste and overflow - fitting: waste socket (push-fit), Ø50",
          "object": "oe2ts61s",
          "need": "bath-waste",
          "wall": "wgp8rplw",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xd9j5aqn"
            ]
          }
        },
        {
          "id": "smxf2wkza50v52",
          "key": "otq791a7:wc-cold",
          "kind": "cold",
          "x": 592.5,
          "y": 719,
          "nx": -1,
          "ny": 0,
          "heightMm": 250,
          "count": 1,
          "label": "WC 1: cold water",
          "note": "angle valve for the cistern - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "otq791a7",
          "need": "wc-cold",
          "wall": "wfk5xekp",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xmrvpic9"
            ]
          }
        },
        {
          "id": "smxf2wkza51ql5",
          "key": "otq791a7:wc-waste",
          "kind": "waste",
          "x": 592.5,
          "y": 719,
          "nx": -1,
          "ny": 0,
          "heightMm": 180,
          "count": 1,
          "label": "WC 1: waste",
          "note": "110 mm outlet to the wall or floor - fitting: waste socket (push-fit), for the wc outlet, Ø110",
          "object": "otq791a7",
          "need": "wc-waste",
          "wall": "wfk5xekp",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xuk9507c"
            ]
          }
        },
        {
          "id": "smxf2wkza52grb",
          "key": "oegvul37:wb-cold",
          "kind": "cold",
          "x": 592.5,
          "y": 787.5,
          "nx": -1,
          "ny": 0,
          "heightMm": 550,
          "count": 1,
          "label": "Wash 1: cold water",
          "note": "basin tap, cold - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "oegvul37",
          "need": "wb-cold",
          "wall": "wfk5xekp",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xbv98n9v"
            ]
          }
        },
        {
          "id": "smxf2wkza53kgu",
          "key": "oegvul37:wb-hot",
          "kind": "hot",
          "x": 592.5,
          "y": 772.5,
          "nx": -1,
          "ny": 0,
          "heightMm": 550,
          "count": 1,
          "label": "Wash 1: hot water",
          "note": "basin tap, hot - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "oegvul37",
          "need": "wb-hot",
          "wall": "wfk5xekp",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xbv98n9v"
            ]
          }
        },
        {
          "id": "smxf2wkza54jt2",
          "key": "oegvul37:wb-waste",
          "kind": "waste",
          "x": 592.5,
          "y": 780,
          "nx": -1,
          "ny": 0,
          "heightMm": 500,
          "count": 1,
          "label": "Wash 1: waste",
          "note": "trap - fitting: waste socket (push-fit), Ø40",
          "object": "oegvul37",
          "need": "wb-waste",
          "wall": "wfk5xekp",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xa71c9mt"
            ]
          }
        },
        {
          "id": "smxf2wkza557yz",
          "key": "oegvul37:wb-power",
          "kind": "power",
          "x": 592.5,
          "y": 835,
          "nx": -1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Wash 1: socket",
          "note": "shaver / hair dryer socket (not within 0.6 m of the basin)",
          "object": "oegvul37",
          "need": "wb-power",
          "wall": "wfk5xekp",
          "status": "accepted",
          "made": {
            "point": "p3cirhpu"
          }
        },
        {
          "id": "smxf2wkza56c5t",
          "key": "oegvul37:wb-light",
          "kind": "light",
          "x": 592.5,
          "y": 780,
          "nx": -1,
          "ny": 0,
          "heightMm": 1900,
          "count": 1,
          "label": "Wash 1: light",
          "note": "mirror light",
          "object": "oegvul37",
          "need": "wb-light",
          "wall": "wfk5xekp",
          "status": "accepted",
          "made": {
            "point": "pm0krb6v"
          }
        },
        {
          "id": "smxf2wkza57af2",
          "key": "oh2q2zqw:tow-flow",
          "kind": "heat",
          "x": 405,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 60,
          "count": 1,
          "label": "Towel 1: heating water",
          "note": "towel radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oh2q2zqw",
          "need": "tow-flow",
          "wall": "wydmzkt3",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xgxh8a7w"
            ]
          }
        },
        {
          "id": "smxf2wkza58oz9",
          "key": "oh2q2zqw:tow-return",
          "kind": "heat",
          "x": 445,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 60,
          "count": 1,
          "label": "Towel 1: heating water",
          "note": "towel radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oh2q2zqw",
          "need": "tow-return",
          "wall": "wydmzkt3",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xfjmmplo"
            ]
          }
        },
        {
          "id": "smxf2wkza59bdw",
          "key": "o7d4vqdj:sh-cold",
          "kind": "cold",
          "x": 1105,
          "y": 632.5,
          "nx": -1,
          "ny": 0,
          "heightMm": 1000,
          "count": 1,
          "label": "Shower 1: cold water",
          "note": "thermostatic mixer - fitting: wall elbow for the mixer eccentrics (female) G 1/2\", Ø16",
          "object": "o7d4vqdj",
          "need": "sh-cold",
          "wall": "weyo9g4p",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xul4jpxr"
            ]
          }
        },
        {
          "id": "smxf2wkza5aeum",
          "key": "o7d4vqdj:sh-hot",
          "kind": "hot",
          "x": 1105,
          "y": 617.5,
          "nx": -1,
          "ny": 0,
          "heightMm": 1000,
          "count": 1,
          "label": "Shower 1: hot water",
          "note": "thermostatic mixer - fitting: wall elbow for the mixer eccentrics (female) G 1/2\", Ø16",
          "object": "o7d4vqdj",
          "need": "sh-hot",
          "wall": "weyo9g4p",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xul4jpxr"
            ]
          }
        },
        {
          "id": "smxf2wkza5ba5e",
          "key": "o7d4vqdj:sh-waste",
          "kind": "waste",
          "x": 1105,
          "y": 625,
          "nx": -1,
          "ny": 0,
          "heightMm": 100,
          "count": 1,
          "label": "Shower 1: waste",
          "note": "shower trap - fitting: waste socket (push-fit), Ø50",
          "object": "o7d4vqdj",
          "need": "sh-waste",
          "wall": "weyo9g4p",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xu1zs0ia"
            ]
          }
        },
        {
          "id": "smxf2wkza5chth",
          "key": "oa75czi3:wc-cold",
          "kind": "cold",
          "x": 1105,
          "y": 739,
          "nx": -1,
          "ny": 0,
          "heightMm": 250,
          "count": 1,
          "label": "WC 2: cold water",
          "note": "angle valve for the cistern - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "oa75czi3",
          "need": "wc-cold",
          "wall": "weyo9g4p",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x5bd1p1o"
            ]
          }
        },
        {
          "id": "smxf2wkza5ds9q",
          "key": "oa75czi3:wc-waste",
          "kind": "waste",
          "x": 1105,
          "y": 739,
          "nx": -1,
          "ny": 0,
          "heightMm": 180,
          "count": 1,
          "label": "WC 2: waste",
          "note": "110 mm outlet to the wall or floor - fitting: waste socket (push-fit), for the wc outlet, Ø110",
          "object": "oa75czi3",
          "need": "wc-waste",
          "wall": "weyo9g4p",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x406q7qz"
            ]
          }
        },
        {
          "id": "smxf2wkza5eu8y",
          "key": "o9ym7v0n:wb-cold",
          "kind": "cold",
          "x": 972.5,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 550,
          "count": 1,
          "label": "Wash 2: cold water",
          "note": "basin tap, cold - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "o9ym7v0n",
          "need": "wb-cold",
          "wall": "wydmzkt3",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x72g0odw"
            ]
          }
        },
        {
          "id": "smxf2wkza5fsdf",
          "key": "o9ym7v0n:wb-hot",
          "kind": "hot",
          "x": 987.5,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 550,
          "count": 1,
          "label": "Wash 2: hot water",
          "note": "basin tap, hot - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "o9ym7v0n",
          "need": "wb-hot",
          "wall": "wydmzkt3",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x72g0odw"
            ]
          }
        },
        {
          "id": "smxf2wkza5gegr",
          "key": "o9ym7v0n:wb-waste",
          "kind": "waste",
          "x": 980,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 500,
          "count": 1,
          "label": "Wash 2: waste",
          "note": "trap - fitting: waste socket (push-fit), Ø40",
          "object": "o9ym7v0n",
          "need": "wb-waste",
          "wall": "wydmzkt3",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xu8mp885"
            ]
          }
        },
        {
          "id": "smxf2wkza5hjtx",
          "key": "o9ym7v0n:wb-power",
          "kind": "power",
          "x": 925,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Wash 2: socket",
          "note": "shaver / hair dryer socket (not within 0.6 m of the basin)",
          "object": "o9ym7v0n",
          "need": "wb-power",
          "wall": "wydmzkt3",
          "status": "accepted",
          "made": {
            "point": "pgn15b5f"
          }
        },
        {
          "id": "smxf2wkza5i4hl",
          "key": "o9ym7v0n:wb-light",
          "kind": "light",
          "x": 974,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 1900,
          "count": 1,
          "label": "Wash 2: light",
          "note": "mirror light",
          "object": "o9ym7v0n",
          "need": "wb-light",
          "wall": "wydmzkt3",
          "status": "accepted",
          "made": {
            "point": "prd5vef2"
          }
        },
        {
          "id": "smxf2wkza5jsko",
          "key": "orrguhzk:wb-cold",
          "kind": "cold",
          "x": 1032.5,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 550,
          "count": 1,
          "label": "Wash 3: cold water",
          "note": "basin tap, cold - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "orrguhzk",
          "need": "wb-cold",
          "wall": "wydmzkt3",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x5p7wjou"
            ]
          }
        },
        {
          "id": "smxf2wkza5kzp0",
          "key": "orrguhzk:wb-hot",
          "kind": "hot",
          "x": 1047.5,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 550,
          "count": 1,
          "label": "Wash 3: hot water",
          "note": "basin tap, hot - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "orrguhzk",
          "need": "wb-hot",
          "wall": "wydmzkt3",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x5p7wjou"
            ]
          }
        },
        {
          "id": "smxf2wkza5l1ip",
          "key": "orrguhzk:wb-waste",
          "kind": "waste",
          "x": 1040,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 500,
          "count": 1,
          "label": "Wash 3: waste",
          "note": "trap - fitting: waste socket (push-fit), Ø40",
          "object": "orrguhzk",
          "need": "wb-waste",
          "wall": "wydmzkt3",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xk3gwy36"
            ]
          }
        },
        {
          "id": "smxf2wkza5mvax",
          "key": "orrguhzk:wb-power",
          "kind": "power",
          "x": 974,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Wash 3: socket",
          "note": "shaver / hair dryer socket (not within 0.6 m of the basin)",
          "object": "orrguhzk",
          "need": "wb-power",
          "wall": "wydmzkt3",
          "status": "accepted",
          "made": {
            "point": "ppeyoadw"
          }
        },
        {
          "id": "smxf2wkza5nkt9",
          "key": "orrguhzk:wb-light",
          "kind": "light",
          "x": 1086,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 1900,
          "count": 1,
          "label": "Wash 3: light",
          "note": "mirror light",
          "object": "orrguhzk",
          "need": "wb-light",
          "wall": "wydmzkt3",
          "status": "accepted",
          "made": {
            "point": "pfibhfg3"
          }
        },
        {
          "id": "smxf2wkza5or59",
          "key": "on9dcnyu:tow-flow",
          "kind": "heat",
          "x": 747.5,
          "y": 635,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Towel 2: heating water",
          "note": "towel radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "on9dcnyu",
          "need": "tow-flow",
          "wall": "w6vyszqk",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x2ag4trh"
            ]
          }
        },
        {
          "id": "smxf2wkza5p9fc",
          "key": "on9dcnyu:tow-return",
          "kind": "heat",
          "x": 747.5,
          "y": 675,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Towel 2: heating water",
          "note": "towel radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "on9dcnyu",
          "need": "tow-return",
          "wall": "w6vyszqk",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xsf2720p"
            ]
          }
        },
        {
          "id": "smxf2wkza5q98j",
          "key": "oyrburwh:rad-flow",
          "kind": "heat",
          "x": 35,
          "y": 474,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 5: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oyrburwh",
          "need": "rad-flow",
          "wall": "wstkeedh",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xkh2uuw9"
            ]
          }
        },
        {
          "id": "smxf2wkza5rxug",
          "key": "oyrburwh:rad-return",
          "kind": "heat",
          "x": 35,
          "y": 546,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 5: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oyrburwh",
          "need": "rad-return",
          "wall": "wstkeedh",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xcz2lcqr"
            ]
          }
        },
        {
          "id": "smxf2wkza5s6nt",
          "key": "room:r20,20|20,440|480,20|480,440:light:0",
          "kind": "light",
          "x": 135,
          "y": 230,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Bedroom 1: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "pvaz4bmd"
          }
        },
        {
          "id": "smxf2wkza5tcc0",
          "key": "room:r20,20|20,440|480,20|480,440:light:1",
          "kind": "light",
          "x": 364.99999999999994,
          "y": 230,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Bedroom 1: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "pksnyxng"
          }
        },
        {
          "id": "smxf2wkza5u7wc",
          "key": "room:r20,20|20,440|480,20|480,440:switch:ojmtjir8",
          "kind": "switch",
          "x": 195,
          "y": 432.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Bedroom 1: light switch",
          "note": "at the door, on the latch side",
          "wall": "wctxk39i",
          "status": "accepted",
          "made": {
            "point": "pk25itlh"
          }
        },
        {
          "id": "smxf2wkza5v2sx",
          "key": "room:r20,20|20,440|480,20|480,440:socket:1",
          "kind": "power",
          "x": 472.49999999999994,
          "y": 220.00000000000006,
          "nx": -1,
          "ny": 0,
          "heightMm": 300,
          "count": 2,
          "label": "Bedroom 1: sockets",
          "note": "general purpose",
          "wall": "w92hvx8f",
          "status": "accepted",
          "made": {
            "point": "p7uybcrs"
          }
        },
        {
          "id": "smxf2wkza5wrrc",
          "key": "room:r20,20|20,440|480,20|480,440:socket:3",
          "kind": "power",
          "x": 35,
          "y": 239.99999999999994,
          "nx": 1,
          "ny": 0,
          "heightMm": 300,
          "count": 2,
          "label": "Bedroom 1: sockets",
          "note": "general purpose",
          "wall": "wstkeedh",
          "status": "accepted",
          "made": {
            "point": "psu2gg1k"
          }
        },
        {
          "id": "smxf2wkza5xoi5",
          "key": "room:r480,20|480,440|800,20|800,440:light:0",
          "kind": "light",
          "x": 640,
          "y": 125,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Bedroom 2: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "p7u9w4xb"
          }
        },
        {
          "id": "smxf2wkza5yzf1",
          "key": "room:r480,20|480,440|800,20|800,440:light:1",
          "kind": "light",
          "x": 640,
          "y": 335,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Bedroom 2: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "p3cz7e0o"
          }
        },
        {
          "id": "smxf2wkza5zgbg",
          "key": "room:r480,20|480,440|800,20|800,440:switch:onzgk2yc",
          "kind": "switch",
          "x": 585,
          "y": 432.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Bedroom 2: light switch",
          "note": "at the door, on the latch side",
          "wall": "wctxk39i",
          "status": "accepted",
          "made": {
            "point": "p691yn8i"
          }
        },
        {
          "id": "smxf2wkza60b8e",
          "key": "room:r480,20|480,440|800,20|800,440:socket:1",
          "kind": "power",
          "x": 792.5,
          "y": 254.99999999999994,
          "nx": -1,
          "ny": 0,
          "heightMm": 300,
          "count": 2,
          "label": "Bedroom 2: sockets",
          "note": "general purpose",
          "wall": "wzxa5kt9",
          "status": "accepted",
          "made": {
            "point": "pkhcpplc"
          }
        },
        {
          "id": "smxf2wkza613jq",
          "key": "room:r1120,20|1120,440|800,20|800,440:light:0",
          "kind": "light",
          "x": 960,
          "y": 125,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Bedroom 3: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "pq1mv17c"
          }
        },
        {
          "id": "smxf2wkza62vnf",
          "key": "room:r1120,20|1120,440|800,20|800,440:light:1",
          "kind": "light",
          "x": 960,
          "y": 335,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Bedroom 3: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "paaqn745"
          }
        },
        {
          "id": "smxf2wkza63uex",
          "key": "room:r1120,20|1120,440|800,20|800,440:switch:ozputjp9",
          "kind": "switch",
          "x": 905,
          "y": 432.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Bedroom 3: light switch",
          "note": "at the door, on the latch side",
          "wall": "wctxk39i",
          "status": "accepted",
          "made": {
            "point": "py7ohic9"
          }
        },
        {
          "id": "smxf2wkza640cx",
          "key": "room:r1120,20|1120,440|800,20|800,440:socket:1",
          "kind": "power",
          "x": 1105,
          "y": 255,
          "nx": -1,
          "ny": 0,
          "heightMm": 300,
          "count": 2,
          "label": "Bedroom 3: sockets",
          "note": "general purpose",
          "wall": "weyo9g4p",
          "status": "accepted",
          "made": {
            "point": "p2tb526a"
          }
        },
        {
          "id": "smxf2wkza65p5e",
          "key": "room:r1120,440|1120,560|20,440|20,560|360,560|480,440|600,560|740,560|800,440:light:0",
          "kind": "light",
          "x": 295,
          "y": 500,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Landing: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "pj394hwn"
          }
        },
        {
          "id": "smxf2wkza66upj",
          "key": "room:r1120,440|1120,560|20,440|20,560|360,560|480,440|600,560|740,560|800,440:light:1",
          "kind": "light",
          "x": 845,
          "y": 500,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Landing: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "pofgxot3"
          }
        },
        {
          "id": "smxf2wkza67av6",
          "key": "room:r1120,440|1120,560|20,440|20,560|360,560|480,440|600,560|740,560|800,440:switch:ojmtjir8",
          "kind": "switch",
          "x": 195,
          "y": 447.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Landing: light switch",
          "note": "at the door, on the latch side",
          "wall": "wctxk39i",
          "status": "accepted",
          "made": {
            "point": "pd5fq0lr"
          }
        },
        {
          "id": "smxf2wkza68k4f",
          "key": "room:r1120,440|1120,560|20,440|20,560|360,560|480,440|600,560|740,560|800,440:switch:onzgk2yc",
          "kind": "switch",
          "x": 585,
          "y": 447.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Landing: light switch",
          "note": "at the door, on the latch side",
          "wall": "wctxk39i",
          "status": "accepted",
          "made": {
            "point": "pgkk0qtq"
          }
        },
        {
          "id": "smxf2wkza69ajd",
          "key": "room:r1120,440|1120,560|20,440|20,560|360,560|480,440|600,560|740,560|800,440:switch:ozputjp9",
          "kind": "switch",
          "x": 905,
          "y": 447.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Landing: light switch",
          "note": "at the door, on the latch side",
          "wall": "wctxk39i",
          "status": "accepted",
          "made": {
            "point": "pyvqoxfh"
          }
        },
        {
          "id": "smxf2wkza6a0a4",
          "key": "room:r1120,440|1120,560|20,440|20,560|360,560|480,440|600,560|740,560|800,440:switch:oaex18gm",
          "kind": "switch",
          "x": 135,
          "y": 552.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Landing: light switch",
          "note": "at the door, on the latch side",
          "wall": "wzolee1u",
          "status": "accepted",
          "made": {
            "point": "pefvwilb"
          }
        },
        {
          "id": "smxf2wkza6btt6",
          "key": "room:r1120,440|1120,560|20,440|20,560|360,560|480,440|600,560|740,560|800,440:switch:o6c4ebtn",
          "kind": "switch",
          "x": 430,
          "y": 552.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Landing: light switch",
          "note": "at the door, on the latch side",
          "wall": "wzolee1u",
          "status": "accepted",
          "made": {
            "point": "pmwfl4ag"
          }
        },
        {
          "id": "smxf2wkza6cmih",
          "key": "room:r1120,440|1120,560|20,440|20,560|360,560|480,440|600,560|740,560|800,440:switch:ocqzxfpn",
          "kind": "switch",
          "x": 880,
          "y": 552.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Landing: light switch",
          "note": "at the door, on the latch side",
          "wall": "wzolee1u",
          "status": "accepted",
          "made": {
            "point": "puvhyu0t"
          }
        },
        {
          "id": "smxf2wkza6dncc",
          "key": "room:r1120,440|1120,560|20,440|20,560|360,560|480,440|600,560|740,560|800,440:socket:3",
          "kind": "power",
          "x": 103.33333333333326,
          "y": 447.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 2,
          "label": "Landing: sockets",
          "note": "general purpose",
          "wall": "wctxk39i",
          "status": "accepted",
          "made": {
            "point": "p61zqujq"
          }
        },
        {
          "id": "smxf2wkza6eq1s",
          "key": "room:r1120,440|1120,560|20,440|20,560|360,560|480,440|600,560|740,560|800,440:socket:4",
          "kind": "power",
          "x": 510,
          "y": 447.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 2,
          "label": "Landing: sockets",
          "note": "general purpose",
          "wall": "wctxk39i",
          "status": "accepted",
          "made": {
            "point": "pcepd65u"
          }
        },
        {
          "id": "smxf2wkza6fjtn",
          "key": "room:r20,560|20,920|360,560|360,920:light:0",
          "kind": "light",
          "x": 190,
          "y": 650,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Bedroom 4: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "pedpdatn"
          }
        },
        {
          "id": "smxf2wkza6gqyh",
          "key": "room:r20,560|20,920|360,560|360,920:light:1",
          "kind": "light",
          "x": 190,
          "y": 830,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Bedroom 4: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "penmzc9o"
          }
        },
        {
          "id": "smxf2wkza6hm2a",
          "key": "room:r20,560|20,920|360,560|360,920:switch:oaex18gm",
          "kind": "switch",
          "x": 135,
          "y": 567.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Bedroom 4: light switch",
          "note": "at the door, on the latch side",
          "wall": "wzolee1u",
          "status": "accepted",
          "made": {
            "point": "p6jffv8t"
          }
        },
        {
          "id": "smxf2wkza6ivhq",
          "key": "room:r20,560|20,920|360,560|360,920:socket:0",
          "kind": "power",
          "x": 185,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 300,
          "count": 2,
          "label": "Bedroom 4: sockets",
          "note": "general purpose",
          "wall": "wydmzkt3",
          "status": "accepted",
          "made": {
            "point": "px7729tf"
          }
        },
        {
          "id": "smxf2wkza6jgj6",
          "key": "room:r20,560|20,920|360,560|360,920:socket:1",
          "kind": "power",
          "x": 35,
          "y": 735,
          "nx": 1,
          "ny": 0,
          "heightMm": 300,
          "count": 2,
          "label": "Bedroom 4: sockets",
          "note": "general purpose",
          "wall": "wstkeedh",
          "status": "accepted",
          "made": {
            "point": "p7u4goq3"
          }
        },
        {
          "id": "smxf2wkza6k5uw",
          "key": "room:r20,560|20,920|360,560|360,920:socket:3",
          "kind": "power",
          "x": 352.5,
          "y": 745,
          "nx": -1,
          "ny": 0,
          "heightMm": 300,
          "count": 2,
          "label": "Bedroom 4: sockets",
          "note": "general purpose",
          "wall": "wgp8rplw",
          "status": "accepted",
          "made": {
            "point": "pwz5ev8i"
          }
        },
        {
          "id": "smxf2wkza6l976",
          "key": "room:r360,560|360,920|600,560|600,920:switch:o6c4ebtn",
          "kind": "switch",
          "x": 430,
          "y": 567.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Bathroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "wzolee1u",
          "status": "accepted",
          "made": {
            "point": "peym3y4a"
          }
        },
        {
          "id": "smxf2wkza6mfcv",
          "key": "room:r360,560|360,920|600,560|600,920:socket:0",
          "kind": "power",
          "x": 367.5,
          "y": 560,
          "nx": 1,
          "ny": 0,
          "heightMm": 1200,
          "count": 1,
          "label": "Bathroom: sockets",
          "note": "general purpose",
          "wall": "wzolee1u",
          "status": "accepted",
          "made": {
            "point": "p8j057ec"
          }
        },
        {
          "id": "smxf2wkza6nelf",
          "key": "room:r600,560|600,920|740,560|740,920:light:0",
          "kind": "light",
          "x": 670,
          "y": 740.013,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Stairs: ceiling light",
          "note": "the usual light of the room",
          "status": "accepted",
          "made": {
            "point": "pssc1ty9"
          }
        },
        {
          "id": "smxf2wkza6oprp",
          "key": "room:r600,560|600,920|740,560|740,920:socket:2",
          "kind": "power",
          "x": 732.5,
          "y": 753.3333333333334,
          "nx": -1,
          "ny": 0,
          "heightMm": 300,
          "count": 2,
          "label": "Stairs: sockets",
          "note": "general purpose",
          "wall": "w6vyszqk",
          "status": "accepted",
          "made": {
            "point": "pm9ftueu"
          }
        },
        {
          "id": "smxf2wkza6pkl6",
          "key": "room:r1120,560|1120,920|740,560|740,920:switch:ocqzxfpn",
          "kind": "switch",
          "x": 880,
          "y": 567.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Shower room: light switch",
          "note": "at the door, on the latch side",
          "wall": "wzolee1u",
          "status": "accepted",
          "made": {
            "point": "pellni4s"
          }
        },
        {
          "id": "smxf2wkza6qms5",
          "key": "room:r1120,560|1120,920|740,560|740,920:socket:0",
          "kind": "power",
          "x": 740,
          "y": 905,
          "nx": 0,
          "ny": -1,
          "heightMm": 1200,
          "count": 1,
          "label": "Shower room: sockets",
          "note": "general purpose",
          "wall": "wydmzkt3",
          "status": "accepted",
          "made": {
            "point": "pok8axc4"
          }
        }
      ]
    }
  ],
  "plumbingPanels": [
    {
      "id": "wppcglsp4",
      "name": "Water and heating panel",
      "code": "WP1",
      "floor": "Ground floor",
      "room": "Utility room",
      "devices": [
        {
          "id": "dzumg4yn",
          "kind": "pipe-end",
          "x": 1650,
          "y": 141,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Cold water: Ground floor to WH1 water heater",
          "link": {
            "pipe": "pp8yj6k43"
          },
          "rot": 180
        },
        {
          "id": "ds8x1jey",
          "kind": "pipe-end",
          "x": 1650,
          "y": 191,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Cold water: Ground floor to branch (2 more)",
          "link": {
            "pipe": "pp3cl4hcv"
          },
          "rot": 180
        },
        {
          "id": "dd69b4dd",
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
            "pipe": "pplxldyur"
          }
        },
        {
          "id": "d1f8wd9c",
          "kind": "pipe-end",
          "x": 1650,
          "y": 705,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Hot water: Ground floor to branch (2 more)",
          "link": {
            "pipe": "pp0azh156"
          },
          "rot": 180
        },
        {
          "id": "d5kpfh0z",
          "kind": "pipe-end",
          "x": 1650,
          "y": 1080,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: Ground floor to branch (2 more)",
          "link": {
            "pipe": "pph37accz"
          },
          "rot": 180
        },
        {
          "id": "dcmt31wd",
          "kind": "pipe-end",
          "x": 1650,
          "y": 820,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: Ground floor to branch (2 more)",
          "link": {
            "pipe": "pp199dl1n"
          },
          "rot": 180
        },
        {
          "id": "df5ou7e2",
          "kind": "pipe-end",
          "x": 1650,
          "y": 1130,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: Ground floor to RA2 radiator",
          "link": {
            "pipe": "pp9s852dh"
          },
          "rot": 180
        },
        {
          "id": "ducu3p74",
          "kind": "pipe-end",
          "x": 1650,
          "y": 870,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: Ground floor to branch (2 more)",
          "link": {
            "pipe": "pp381gq2t"
          },
          "rot": 180
        },
        {
          "id": "dy83wiiq",
          "kind": "pipe-end",
          "x": 1650,
          "y": 1180,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: Ground floor to branch (2 more)",
          "link": {
            "pipe": "ppibtk3go"
          },
          "rot": 180
        },
        {
          "id": "dypw5s7t",
          "kind": "pipe-end",
          "x": 1650,
          "y": 241,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Cold water: First floor to branch (2 more)",
          "link": {
            "pipe": "pp5k5sm77"
          },
          "rot": 180
        },
        {
          "id": "dhkvr0cl",
          "kind": "pipe-end",
          "x": 1650,
          "y": 291,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Cold water: First floor to branch (2 more)",
          "link": {
            "pipe": "ppn0k5ec9"
          },
          "rot": 180
        },
        {
          "id": "dblqgvjg",
          "kind": "pipe-end",
          "x": 1650,
          "y": 755,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Hot water: First floor to branch (2 more)",
          "link": {
            "pipe": "pp28agtsj"
          },
          "rot": 180
        },
        {
          "id": "drqc3l0u",
          "kind": "pipe-end",
          "x": 1650,
          "y": 805,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Hot water: First floor to branch (2 more)",
          "link": {
            "pipe": "ppjia8et3"
          },
          "rot": 180
        },
        {
          "id": "d18vfrcs",
          "kind": "pipe-end",
          "x": 1650,
          "y": 1230,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: First floor to branch (2 more)",
          "link": {
            "pipe": "ppet10hkf"
          },
          "rot": 180
        },
        {
          "id": "dflu9mps",
          "kind": "pipe-end",
          "x": 1650,
          "y": 920,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: First floor to branch (2 more)",
          "link": {
            "pipe": "pp435m0ub"
          },
          "rot": 180
        },
        {
          "id": "datfbavq",
          "kind": "pipe-end",
          "x": 1650,
          "y": 970,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: First floor to branch (2 more)",
          "link": {
            "pipe": "ppp8v3lgd"
          },
          "rot": 180
        },
        {
          "id": "d58xqlrw",
          "kind": "pipe-end",
          "x": 1650,
          "y": 1280,
          "params": {
            "out": false,
            "src": false
          },
          "on": true,
          "label": "Heating water: First floor to branch (2 more)",
          "link": {
            "pipe": "pplim0p1f"
          },
          "rot": 180
        },
        {
          "id": "dl5woww0",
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
          "id": "dgduum55",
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
          "id": "d1aqwzrv",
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
          "id": "d62zxvym",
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
          "id": "dvl1thdf",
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
          "id": "d9zuk1lg",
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
          "id": "d4xsqq5i",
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
          "id": "ds8aky8n",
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
          "id": "d70t5rwh",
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
          "id": "d02aa930",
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
          "id": "dv9zq9nn",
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
          "id": "d4vn7mkt",
          "kind": "manifold",
          "x": 867,
          "y": 121,
          "params": {
            "outlets": 4,
            "thread": "G 3/4\"",
            "inThread": "G 3/4\"",
            "flow": false
          },
          "on": true,
          "label": "Cold manifold"
        },
        {
          "id": "d56zs08x",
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
          "id": "dovhjuva",
          "kind": "manifold",
          "x": 510,
          "y": 685,
          "params": {
            "outlets": 3,
            "thread": "G 3/4\"",
            "inThread": "G 3/4\"",
            "flow": false
          },
          "on": true,
          "label": "Hot manifold"
        },
        {
          "id": "dllww9ra",
          "kind": "manifold",
          "x": 700,
          "y": 800,
          "params": {
            "outlets": 4,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "flow": false
          },
          "on": true,
          "label": "Heating flow"
        },
        {
          "id": "dgar2dm1",
          "kind": "manifold",
          "x": 700,
          "y": 1060,
          "params": {
            "outlets": 5,
            "thread": "G 3/4\"",
            "inThread": "G 1\"",
            "flow": false
          },
          "on": true,
          "label": "Heating return"
        },
        {
          "id": "d9p1ab8y",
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
          "id": "dn95gchq",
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
          "id": "dclzdw07",
          "kind": "adapter",
          "x": 977,
          "y": 140,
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
          "id": "d5hc1v33",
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
          "id": "doks3mtt",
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
          "id": "dlnqw0zq",
          "kind": "adapter",
          "x": 977,
          "y": 290,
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
          "id": "d4v1n8h0",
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
          "id": "djq9rj2n",
          "kind": "adapter",
          "x": 620,
          "y": 704,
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
          "id": "d0bjh9ep",
          "kind": "adapter",
          "x": 620,
          "y": 754,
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
          "id": "diupdblv",
          "kind": "adapter",
          "x": 620,
          "y": 804,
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
          "id": "dyk8qp51",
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
          "id": "dq2oeuhq",
          "kind": "adapter",
          "x": 647,
          "y": 890,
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
          "id": "di4ei7kt",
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
          "id": "dfmj63c3",
          "kind": "adapter",
          "x": 647,
          "y": 1175,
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
          "id": "dxa9p72d",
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
          "id": "dido3mp4",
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
          "id": "dtrpshwp",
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
          "id": "dwero6is",
          "kind": "adapter",
          "x": 810,
          "y": 969,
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
          "id": "d53qsuyh",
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
          "id": "djhxr1p5",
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
          "id": "dsria78p",
          "kind": "adapter",
          "x": 810,
          "y": 1179,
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
          "id": "dccdfk2q",
          "kind": "adapter",
          "x": 810,
          "y": 1229,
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
          "id": "dttqsbdg",
          "kind": "adapter",
          "x": 810,
          "y": 1279,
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
          "id": "wq02jui00",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d1aqwzrv",
            "port": "a"
          },
          "to": {
            "device": "dgduum55",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq0gdyqty",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d1aqwzrv",
            "port": "b"
          },
          "to": {
            "device": "d62zxvym",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wqpg66z8h",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dvl1thdf",
            "port": "a"
          },
          "to": {
            "device": "d62zxvym",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq1sjfv01",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d9zuk1lg",
            "port": "a"
          },
          "to": {
            "device": "dvl1thdf",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq2e06s8s",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d4xsqq5i",
            "port": "a"
          },
          "to": {
            "device": "d9zuk1lg",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqmhspfu2",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d4xsqq5i",
            "port": "b"
          },
          "to": {
            "device": "ds8aky8n",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wqbknqew2",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d70t5rwh",
            "port": "a"
          },
          "to": {
            "device": "ds8aky8n",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqm1q4iau",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d70t5rwh",
            "port": "b"
          },
          "to": {
            "device": "d02aa930",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wqle5sqtf",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dv9zq9nn",
            "port": "a"
          },
          "to": {
            "device": "d02aa930",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqh5egq1p",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dv9zq9nn",
            "port": "b"
          },
          "to": {
            "device": "d4vn7mkt",
            "port": "in"
          },
          "rigid": true
        },
        {
          "id": "wq3ixgoiv",
          "service": "cold",
          "material": "copper",
          "dn": 35,
          "from": {
            "device": "dl5woww0",
            "port": "out"
          },
          "to": {
            "device": "dn95gchq",
            "port": "a"
          }
        },
        {
          "id": "wqybljztm",
          "service": "cold",
          "material": "pex-al",
          "dn": 25,
          "from": {
            "device": "dclzdw07",
            "port": "a"
          },
          "to": {
            "device": "dzumg4yn",
            "port": "p"
          }
        },
        {
          "id": "wqs2a5lba",
          "service": "cold",
          "material": "pex-al",
          "dn": 25,
          "from": {
            "device": "d5hc1v33",
            "port": "a"
          },
          "to": {
            "device": "ds8x1jey",
            "port": "p"
          }
        },
        {
          "id": "wqmkeyk3h",
          "service": "cold",
          "material": "pex-al",
          "dn": 25,
          "from": {
            "device": "doks3mtt",
            "port": "a"
          },
          "to": {
            "device": "dypw5s7t",
            "port": "p"
          }
        },
        {
          "id": "wqdkcoqcj",
          "service": "cold",
          "material": "pex-al",
          "dn": 25,
          "from": {
            "device": "dlnqw0zq",
            "port": "a"
          },
          "to": {
            "device": "dhkvr0cl",
            "port": "p"
          }
        },
        {
          "id": "wqbc4ahtq",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "dd69b4dd",
            "port": "p"
          },
          "to": {
            "device": "d4v1n8h0",
            "port": "a"
          }
        },
        {
          "id": "wq650rhjv",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dovhjuva",
            "port": "in"
          },
          "to": {
            "device": "d56zs08x",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqxtadng4",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "djq9rj2n",
            "port": "a"
          },
          "to": {
            "device": "d1f8wd9c",
            "port": "p"
          }
        },
        {
          "id": "wqqumii73",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "d0bjh9ep",
            "port": "a"
          },
          "to": {
            "device": "dblqgvjg",
            "port": "p"
          }
        },
        {
          "id": "wq6ff6pb0",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "diupdblv",
            "port": "a"
          },
          "to": {
            "device": "drqc3l0u",
            "port": "p"
          }
        },
        {
          "id": "wqal2l4m4",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dyk8qp51",
            "port": "a"
          },
          "to": {
            "device": "dq2oeuhq",
            "port": "a"
          }
        },
        {
          "id": "wqbns5qgw",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "di4ei7kt",
            "port": "a"
          },
          "to": {
            "device": "dfmj63c3",
            "port": "a"
          }
        },
        {
          "id": "wqty4mkme",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dxa9p72d",
            "port": "a"
          },
          "to": {
            "device": "dcmt31wd",
            "port": "p"
          }
        },
        {
          "id": "wqvayt6vq",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dido3mp4",
            "port": "a"
          },
          "to": {
            "device": "ducu3p74",
            "port": "p"
          }
        },
        {
          "id": "wq8nmwvwt",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dtrpshwp",
            "port": "a"
          },
          "to": {
            "device": "dflu9mps",
            "port": "p"
          }
        },
        {
          "id": "wqjqkxxzt",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dwero6is",
            "port": "a"
          },
          "to": {
            "device": "datfbavq",
            "port": "p"
          }
        },
        {
          "id": "wqy5tgigj",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d53qsuyh",
            "port": "a"
          },
          "to": {
            "device": "d5kpfh0z",
            "port": "p"
          }
        },
        {
          "id": "wq67d8cdh",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "djhxr1p5",
            "port": "a"
          },
          "to": {
            "device": "df5ou7e2",
            "port": "p"
          }
        },
        {
          "id": "wq63lxe7z",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dsria78p",
            "port": "a"
          },
          "to": {
            "device": "dy83wiiq",
            "port": "p"
          }
        },
        {
          "id": "wqplcib8p",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dccdfk2q",
            "port": "a"
          },
          "to": {
            "device": "d18vfrcs",
            "port": "p"
          }
        },
        {
          "id": "wq7wk1pf4",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dttqsbdg",
            "port": "a"
          },
          "to": {
            "device": "d58xqlrw",
            "port": "p"
          }
        },
        {
          "id": "wqir4hgso",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dgduum55",
            "port": "a"
          },
          "to": {
            "device": "dn95gchq",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqg8526i6",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d4vn7mkt",
            "port": "o1"
          },
          "to": {
            "device": "dclzdw07",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq7kkbb9x",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d4vn7mkt",
            "port": "o2"
          },
          "to": {
            "device": "d5hc1v33",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqj56llzi",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d4vn7mkt",
            "port": "o3"
          },
          "to": {
            "device": "doks3mtt",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqehpi9mc",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d4vn7mkt",
            "port": "o4"
          },
          "to": {
            "device": "dlnqw0zq",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq7npsbv2",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d56zs08x",
            "port": "a"
          },
          "to": {
            "device": "d4v1n8h0",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqii1wdcr",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dovhjuva",
            "port": "o1"
          },
          "to": {
            "device": "djq9rj2n",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqpda5ivo",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dovhjuva",
            "port": "o2"
          },
          "to": {
            "device": "d0bjh9ep",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqqy5owe6",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dovhjuva",
            "port": "o3"
          },
          "to": {
            "device": "diupdblv",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqxxv2z8e",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d9p1ab8y",
            "port": "flow"
          },
          "to": {
            "device": "dyk8qp51",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqxfuxi2n",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dllww9ra",
            "port": "in"
          },
          "to": {
            "device": "dq2oeuhq",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqz3pwc77",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d9p1ab8y",
            "port": "return"
          },
          "to": {
            "device": "di4ei7kt",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq2we4v8y",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dgar2dm1",
            "port": "in"
          },
          "to": {
            "device": "dfmj63c3",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq7glj51l",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dllww9ra",
            "port": "o1"
          },
          "to": {
            "device": "dxa9p72d",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq4ps46sy",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dllww9ra",
            "port": "o2"
          },
          "to": {
            "device": "dido3mp4",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq7dsv0ao",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dllww9ra",
            "port": "o3"
          },
          "to": {
            "device": "dtrpshwp",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqo354ir8",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dllww9ra",
            "port": "o4"
          },
          "to": {
            "device": "dwero6is",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqs78cmq4",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dgar2dm1",
            "port": "o1"
          },
          "to": {
            "device": "d53qsuyh",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq895e14w",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dgar2dm1",
            "port": "o2"
          },
          "to": {
            "device": "djhxr1p5",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq1kll108",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dgar2dm1",
            "port": "o3"
          },
          "to": {
            "device": "dsria78p",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq51nj3ij",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dgar2dm1",
            "port": "o4"
          },
          "to": {
            "device": "dccdfk2q",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqjekltss",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dgar2dm1",
            "port": "o5"
          },
          "to": {
            "device": "dttqsbdg",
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
  "roof": {
    "nodes": [
      {
        "id": "nwkyv0msn",
        "x": -300,
        "y": -300,
        "h": 0,
        "fixed": true
      },
      {
        "id": "nwkyv1cdz",
        "x": 11700,
        "y": -300,
        "h": 0,
        "fixed": true
      },
      {
        "id": "nwkyv2qbk",
        "x": 11700,
        "y": 9700,
        "h": 0,
        "fixed": true
      },
      {
        "id": "nwkyv3jwp",
        "x": -300,
        "y": 9700,
        "h": 0,
        "fixed": true
      },
      {
        "id": "nwkyv4h18",
        "x": -300,
        "y": 4700,
        "h": 3906.4
      },
      {
        "id": "nwkyv5k8s",
        "x": 11700,
        "y": 4700,
        "h": 3906.4
      }
    ],
    "faces": [
      {
        "id": "fwkyv60e6",
        "nodes": [
          "nwkyv0msn",
          "nwkyv1cdz",
          "nwkyv5k8s",
          "nwkyv4h18"
        ],
        "pitchDeg": 38,
        "name": "North slope"
      },
      {
        "id": "fwkyv723d",
        "nodes": [
          "nwkyv4h18",
          "nwkyv5k8s",
          "nwkyv2qbk",
          "nwkyv3jwp"
        ],
        "pitchDeg": 38,
        "name": "South slope"
      }
    ],
    "lengths": [],
    "thicknessMm": 250,
    "overhangMm": 500
  },
  "stage": 12,
  "_report": {
    "circuits": 39,
    "pipes": 64,
    "failed": [],
    "warnings": []
  }
}
