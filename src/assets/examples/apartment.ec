{
  "format": "homecraft",
  "version": 2,
  "name": "Apartment",
  "author": "HomeCraft examples",
  "revision": "A",
  "created": "2026-12-08T17:28:09.828Z",
  "modified": "2026-12-08T17:28:10.536Z",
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
      "id": "psf50ces",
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
          "id": "irprfi53",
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
            "circuit": "c8rinkqf"
          }
        },
        {
          "id": "i37af8mr",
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
            "circuit": "c3djuz0v"
          }
        },
        {
          "id": "ie8o9t0m",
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
            "circuit": "cuj5i2a4"
          }
        },
        {
          "id": "i8ca1krc",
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
            "circuit": "cj5cy1e0"
          }
        },
        {
          "id": "ikz03o4c",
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
            "circuit": "c6p5alba"
          }
        },
        {
          "id": "ifhvu1if",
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
            "circuit": "c37pbm4q"
          }
        },
        {
          "id": "imgenx0e",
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
            "circuit": "ctzgsh0k"
          }
        },
        {
          "id": "ibdwas8o",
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
            "circuit": "ctt5roku"
          }
        },
        {
          "id": "ikrfnbnz",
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
            "circuit": "cdffqq81"
          }
        },
        {
          "id": "itlsflvh",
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
            "circuit": "chqvh2l4"
          }
        },
        {
          "id": "ivvl6omy",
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
            "circuit": "cuqz2jrc"
          }
        },
        {
          "id": "ixsiisfn",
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
            "circuit": "c42qkxuw"
          }
        },
        {
          "id": "i79fjacn",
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
            "circuit": "c38dqp1x"
          }
        },
        {
          "id": "iuwjapvj",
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
            "circuit": "c9dv5x8w"
          }
        },
        {
          "id": "izmynfbp",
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
            "circuit": "c70ob513"
          }
        },
        {
          "id": "irt4j14p",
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
            "circuit": "plumb:d1ohvxje"
          }
        },
        {
          "id": "i7rpijrl",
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
          "id": "iy4x91ve",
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
          "id": "i09uj5ux",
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
          "id": "in5d496d",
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
          "id": "i3a9h7aw",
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
          "id": "i63ilrpt",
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
          "id": "idkcizkf",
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
          "id": "i2mdoz8p",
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
          "id": "ijrq8bsg",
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
          "id": "imryaxbu",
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
          "id": "i90kuoev",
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
          "id": "i9jqcrjw",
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
          "id": "ihxo5gyd",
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
          "id": "i42lojxd",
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
          "id": "itt1my2l",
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
          "id": "i7p7hh2n",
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
          "id": "i3oucyun",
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
          "id": "ih7kz8ui",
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
          "id": "ixv3kfkf",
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
          "id": "ipr1gnw5",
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
          "id": "i1r3d7g7",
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
          "id": "izlcyyj0",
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
          "id": "ww7zltpf",
          "from": {
            "item": "i7rpijrl",
            "terminal": "L1"
          },
          "to": {
            "item": "iy4x91ve",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wxlc5bbs",
          "from": {
            "item": "i7rpijrl",
            "terminal": "L2"
          },
          "to": {
            "item": "iy4x91ve",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w2f6mtzq",
          "from": {
            "item": "i7rpijrl",
            "terminal": "L3"
          },
          "to": {
            "item": "iy4x91ve",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wvacqryk",
          "from": {
            "item": "i7rpijrl",
            "terminal": "N"
          },
          "to": {
            "item": "iy4x91ve",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wj6pflc3",
          "from": {
            "item": "i7rpijrl",
            "terminal": "PE"
          },
          "to": {
            "item": "in5d496d",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wyw0dsv4",
          "from": {
            "item": "iy4x91ve",
            "terminal": "B0"
          },
          "to": {
            "item": "i3a9h7aw",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wj9whybb",
          "from": {
            "item": "iy4x91ve",
            "terminal": "B1"
          },
          "to": {
            "item": "i3a9h7aw",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wvm0hs24",
          "from": {
            "item": "iy4x91ve",
            "terminal": "B2"
          },
          "to": {
            "item": "i3a9h7aw",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wxcxzzm7",
          "from": {
            "item": "iy4x91ve",
            "terminal": "B3"
          },
          "to": {
            "item": "i3a9h7aw",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wm6fb6zx",
          "from": {
            "item": "i3a9h7aw",
            "terminal": "B3"
          },
          "to": {
            "item": "i09uj5ux",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "weaxoz77",
          "from": {
            "item": "i3a9h7aw",
            "terminal": "B0"
          },
          "to": {
            "item": "i63ilrpt",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wqzujw2p",
          "from": {
            "item": "i63ilrpt",
            "terminal": "B0"
          },
          "to": {
            "item": "irprfi53",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wtetet5g",
          "from": {
            "item": "i09uj5ux",
            "terminal": "B1"
          },
          "to": {
            "item": "irprfi53",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wwoeqo6e",
          "from": {
            "item": "in5d496d",
            "terminal": "B1"
          },
          "to": {
            "item": "irprfi53",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w06g7ddw",
          "from": {
            "item": "i3a9h7aw",
            "terminal": "B1"
          },
          "to": {
            "item": "idkcizkf",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wxne5v4d",
          "from": {
            "item": "idkcizkf",
            "terminal": "B0"
          },
          "to": {
            "item": "i37af8mr",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w34udwzi",
          "from": {
            "item": "i09uj5ux",
            "terminal": "B2"
          },
          "to": {
            "item": "i37af8mr",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wrywcfqb",
          "from": {
            "item": "in5d496d",
            "terminal": "B2"
          },
          "to": {
            "item": "i37af8mr",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wojr64hf",
          "from": {
            "item": "i3a9h7aw",
            "terminal": "B2"
          },
          "to": {
            "item": "i2mdoz8p",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wqp3xefv",
          "from": {
            "item": "i2mdoz8p",
            "terminal": "B0"
          },
          "to": {
            "item": "ie8o9t0m",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w4jmc5ln",
          "from": {
            "item": "i09uj5ux",
            "terminal": "B3"
          },
          "to": {
            "item": "ie8o9t0m",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wk2tue6q",
          "from": {
            "item": "in5d496d",
            "terminal": "B3"
          },
          "to": {
            "item": "ie8o9t0m",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wmlwjdp9",
          "from": {
            "item": "i3a9h7aw",
            "terminal": "B0"
          },
          "to": {
            "item": "ijrq8bsg",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wxbqqoh8",
          "from": {
            "item": "ijrq8bsg",
            "terminal": "B0"
          },
          "to": {
            "item": "i8ca1krc",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wpe9d4pp",
          "from": {
            "item": "i09uj5ux",
            "terminal": "B4"
          },
          "to": {
            "item": "i8ca1krc",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w7tix794",
          "from": {
            "item": "in5d496d",
            "terminal": "B4"
          },
          "to": {
            "item": "i8ca1krc",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w22138n7",
          "from": {
            "item": "i3a9h7aw",
            "terminal": "B1"
          },
          "to": {
            "item": "imryaxbu",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w4fj7mme",
          "from": {
            "item": "imryaxbu",
            "terminal": "B0"
          },
          "to": {
            "item": "ikz03o4c",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wbuvd7se",
          "from": {
            "item": "i09uj5ux",
            "terminal": "B5"
          },
          "to": {
            "item": "ikz03o4c",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wqgytvvg",
          "from": {
            "item": "in5d496d",
            "terminal": "B5"
          },
          "to": {
            "item": "ikz03o4c",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w0sbkwee",
          "from": {
            "item": "i3a9h7aw",
            "terminal": "B2"
          },
          "to": {
            "item": "i90kuoev",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wkzor1p8",
          "from": {
            "item": "i90kuoev",
            "terminal": "B0"
          },
          "to": {
            "item": "ifhvu1if",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wsay8yju",
          "from": {
            "item": "i09uj5ux",
            "terminal": "B6"
          },
          "to": {
            "item": "ifhvu1if",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "woeveyqy",
          "from": {
            "item": "in5d496d",
            "terminal": "B6"
          },
          "to": {
            "item": "ifhvu1if",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "whtys26z",
          "from": {
            "item": "i3a9h7aw",
            "terminal": "B0"
          },
          "to": {
            "item": "i9jqcrjw",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wma79x8c",
          "from": {
            "item": "i9jqcrjw",
            "terminal": "B0"
          },
          "to": {
            "item": "imgenx0e",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wqf1tt0b",
          "from": {
            "item": "i09uj5ux",
            "terminal": "B7"
          },
          "to": {
            "item": "imgenx0e",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wrn6uyu3",
          "from": {
            "item": "in5d496d",
            "terminal": "B7"
          },
          "to": {
            "item": "imgenx0e",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wewlw0v2",
          "from": {
            "item": "i3a9h7aw",
            "terminal": "B1"
          },
          "to": {
            "item": "ihxo5gyd",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wx15y1at",
          "from": {
            "item": "ihxo5gyd",
            "terminal": "B0"
          },
          "to": {
            "item": "ibdwas8o",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wa90yvfw",
          "from": {
            "item": "i09uj5ux",
            "terminal": "B8"
          },
          "to": {
            "item": "ibdwas8o",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wjnk0pvi",
          "from": {
            "item": "in5d496d",
            "terminal": "B8"
          },
          "to": {
            "item": "ibdwas8o",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wy6st2lm",
          "from": {
            "item": "iy4x91ve",
            "terminal": "B0"
          },
          "to": {
            "item": "i42lojxd",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wbpgpytd",
          "from": {
            "item": "iy4x91ve",
            "terminal": "B1"
          },
          "to": {
            "item": "i42lojxd",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wdbqkn8p",
          "from": {
            "item": "iy4x91ve",
            "terminal": "B2"
          },
          "to": {
            "item": "i42lojxd",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wj3vvejk",
          "from": {
            "item": "iy4x91ve",
            "terminal": "B3"
          },
          "to": {
            "item": "i42lojxd",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w70zh01m",
          "from": {
            "item": "i42lojxd",
            "terminal": "B3"
          },
          "to": {
            "item": "i09uj5ux",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wx60ols2",
          "from": {
            "item": "i42lojxd",
            "terminal": "B2"
          },
          "to": {
            "item": "itt1my2l",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w9hyetxl",
          "from": {
            "item": "itt1my2l",
            "terminal": "B0"
          },
          "to": {
            "item": "ikrfnbnz",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wzd6kbp5",
          "from": {
            "item": "i09uj5ux",
            "terminal": "B9"
          },
          "to": {
            "item": "ikrfnbnz",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wjzix4cy",
          "from": {
            "item": "in5d496d",
            "terminal": "B9"
          },
          "to": {
            "item": "ikrfnbnz",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wmwpz18u",
          "from": {
            "item": "i42lojxd",
            "terminal": "B0"
          },
          "to": {
            "item": "i7p7hh2n",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wd09ffml",
          "from": {
            "item": "i7p7hh2n",
            "terminal": "B0"
          },
          "to": {
            "item": "itlsflvh",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w4cdk9cn",
          "from": {
            "item": "i09uj5ux",
            "terminal": "B10"
          },
          "to": {
            "item": "itlsflvh",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wahcwhjw",
          "from": {
            "item": "in5d496d",
            "terminal": "B10"
          },
          "to": {
            "item": "itlsflvh",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wt2tpdg4",
          "from": {
            "item": "i42lojxd",
            "terminal": "B1"
          },
          "to": {
            "item": "i3oucyun",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wl0hdsmo",
          "from": {
            "item": "i3oucyun",
            "terminal": "B0"
          },
          "to": {
            "item": "ivvl6omy",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wghvirrm",
          "from": {
            "item": "i09uj5ux",
            "terminal": "B11"
          },
          "to": {
            "item": "ivvl6omy",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wbpq3fq4",
          "from": {
            "item": "in5d496d",
            "terminal": "B11"
          },
          "to": {
            "item": "ivvl6omy",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wq9v0okz",
          "from": {
            "item": "i42lojxd",
            "terminal": "B2"
          },
          "to": {
            "item": "ih7kz8ui",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w6lrduob",
          "from": {
            "item": "ih7kz8ui",
            "terminal": "B0"
          },
          "to": {
            "item": "ixsiisfn",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wfc0ybin",
          "from": {
            "item": "i09uj5ux",
            "terminal": "B12"
          },
          "to": {
            "item": "ixsiisfn",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w70n1ok2",
          "from": {
            "item": "in5d496d",
            "terminal": "B12"
          },
          "to": {
            "item": "ixsiisfn",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w3ttxr0f",
          "from": {
            "item": "i42lojxd",
            "terminal": "B0"
          },
          "to": {
            "item": "ixv3kfkf",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w9gtu6ev",
          "from": {
            "item": "ixv3kfkf",
            "terminal": "B0"
          },
          "to": {
            "item": "i79fjacn",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w3o71qtw",
          "from": {
            "item": "i09uj5ux",
            "terminal": "B13"
          },
          "to": {
            "item": "i79fjacn",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wwxfvkcp",
          "from": {
            "item": "in5d496d",
            "terminal": "B13"
          },
          "to": {
            "item": "i79fjacn",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wnkwmu5g",
          "from": {
            "item": "i42lojxd",
            "terminal": "B1"
          },
          "to": {
            "item": "ipr1gnw5",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wyzvlls9",
          "from": {
            "item": "ipr1gnw5",
            "terminal": "B0"
          },
          "to": {
            "item": "iuwjapvj",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w78gchiu",
          "from": {
            "item": "i09uj5ux",
            "terminal": "B14"
          },
          "to": {
            "item": "iuwjapvj",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wcdlpz1x",
          "from": {
            "item": "in5d496d",
            "terminal": "B14"
          },
          "to": {
            "item": "iuwjapvj",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wpcs1fnm",
          "from": {
            "item": "i42lojxd",
            "terminal": "B2"
          },
          "to": {
            "item": "i1r3d7g7",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w04t7jw3",
          "from": {
            "item": "i1r3d7g7",
            "terminal": "B0"
          },
          "to": {
            "item": "izmynfbp",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w9gjme1l",
          "from": {
            "item": "i09uj5ux",
            "terminal": "B15"
          },
          "to": {
            "item": "izmynfbp",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wxbylkq2",
          "from": {
            "item": "in5d496d",
            "terminal": "B15"
          },
          "to": {
            "item": "izmynfbp",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w6k4mbtv",
          "from": {
            "item": "i42lojxd",
            "terminal": "B0"
          },
          "to": {
            "item": "izlcyyj0",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wrd2o579",
          "from": {
            "item": "izlcyyj0",
            "terminal": "B0"
          },
          "to": {
            "item": "irt4j14p",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wrcc5mcc",
          "from": {
            "item": "i09uj5ux",
            "terminal": "B16"
          },
          "to": {
            "item": "irt4j14p",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "womzfm59",
          "from": {
            "item": "in5d496d",
            "terminal": "B16"
          },
          "to": {
            "item": "irt4j14p",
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
      "id": "pvpxxw2v",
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
          "id": "i5iru59c",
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
          "id": "iq6pc25w",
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
            "circuit": "cooisfe6",
            "point": "pjqkpmuf",
            "port": 0
          }
        },
        {
          "id": "isco8qcx",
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
            "circuit": "cooisfe6",
            "point": "pgtu6usy",
            "port": 0
          }
        },
        {
          "id": "io15g6kb",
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
            "circuit": "cooisfe6",
            "point": "pso482vo",
            "port": 0
          }
        },
        {
          "id": "iaoakerm",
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
            "circuit": "cwlmhig5",
            "point": "ps59dyo8",
            "port": 0
          }
        }
      ],
      "wires": [
        {
          "id": "w40z3vta",
          "from": {
            "item": "iq6pc25w",
            "terminal": "port"
          },
          "to": {
            "item": "i5iru59c",
            "terminal": "P0_0"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ1"
        },
        {
          "id": "wq795jy6",
          "from": {
            "item": "isco8qcx",
            "terminal": "port"
          },
          "to": {
            "item": "i5iru59c",
            "terminal": "P0_1"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ2"
        },
        {
          "id": "w0712lpo",
          "from": {
            "item": "io15g6kb",
            "terminal": "port"
          },
          "to": {
            "item": "i5iru59c",
            "terminal": "P0_2"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ3"
        },
        {
          "id": "w1xkcq9i",
          "from": {
            "item": "iaoakerm",
            "terminal": "port"
          },
          "to": {
            "item": "i5iru59c",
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
      "id": "f5urn5oh",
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
          "id": "po70lnto",
          "kind": "socket",
          "x": 450,
          "y": 28,
          "label": "S1",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "ooi23a5a",
            "need": "sockets"
          },
          "note": "beside the sofa"
        },
        {
          "id": "p0i7hc4c",
          "kind": "socket",
          "x": 150,
          "y": 355,
          "label": "S2",
          "layer": "walls",
          "count": 3,
          "watts": 150,
          "heightMm": 1000,
          "source": {
            "object": "o0v1g61t",
            "need": "tv-power"
          },
          "note": "behind the TV"
        },
        {
          "id": "pjqkpmuf",
          "kind": "network",
          "x": 165,
          "y": 355,
          "label": "RJ1",
          "layer": "walls",
          "heightMm": 1000,
          "source": {
            "object": "o0v1g61t",
            "need": "tv-net"
          },
          "note": "TV / media network"
        },
        {
          "id": "ps59dyo8",
          "kind": "tv",
          "x": 135,
          "y": 355,
          "label": "TV1",
          "layer": "walls",
          "heightMm": 1000,
          "source": {
            "object": "o0v1g61t",
            "need": "tv-coax"
          },
          "note": "aerial"
        },
        {
          "id": "p17bghfk",
          "kind": "socket",
          "x": 90,
          "y": 355,
          "label": "S3",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "o0v1g61t",
            "need": "unit-power"
          },
          "note": "for the media devices in the unit"
        },
        {
          "id": "p13tr5b4",
          "kind": "socket",
          "x": 28,
          "y": 330,
          "label": "S4",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "ogh2sngy",
            "need": "lamp-power"
          },
          "note": "beside the lamp"
        },
        {
          "id": "phkngxwo",
          "kind": "socket",
          "x": 555,
          "y": 28,
          "label": "S5",
          "layer": "walls",
          "watts": 150,
          "heightMm": 400,
          "source": {
            "object": "o83q6sw2",
            "need": "fridge-power"
          },
          "note": "fridge socket (never switched off)"
        },
        {
          "id": "pzpl7ar6",
          "kind": "socket",
          "x": 604,
          "y": 28,
          "label": "S6",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 1100,
          "source": {
            "object": "orjx0fdh",
            "need": "counter-power"
          },
          "note": "worktop sockets"
        },
        {
          "id": "pfeduff8",
          "kind": "socket",
          "x": 758,
          "y": 28,
          "label": "S7",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "oenlv8u2",
            "need": "dw-power"
          },
          "note": "beside the dishwasher"
        },
        {
          "id": "pmym0rk6",
          "kind": "socket",
          "x": 780,
          "y": 28,
          "label": "S8",
          "layer": "walls",
          "watts": 150,
          "heightMm": 600,
          "source": {
            "object": "oogwbmih",
            "need": "hob-power"
          },
          "note": "cooker connection (three phase hobs: 5 x 2.5 mm²), behind the hob"
        },
        {
          "id": "p73rpej3",
          "kind": "socket",
          "x": 813,
          "y": 205,
          "label": "S9",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "odo59t9o",
            "need": "table-power"
          },
          "note": "floor or wall point for the table"
        },
        {
          "id": "puxh6eiz",
          "kind": "light",
          "x": 700,
          "y": 240,
          "label": "L1",
          "layer": "ceiling",
          "watts": 60,
          "source": {
            "object": "o3gxkae1",
            "need": "pendant-point"
          },
          "note": "ceiling light point"
        },
        {
          "id": "pbl7gg3q",
          "kind": "socket",
          "x": 53,
          "y": 365,
          "label": "S10",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 650,
          "source": {
            "object": "o44w71lo",
            "need": "sockets"
          },
          "note": "bedside sockets"
        },
        {
          "id": "pedxw1vf",
          "kind": "switch",
          "x": 53,
          "y": 365,
          "label": "SW1",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "source": {
            "object": "o44w71lo",
            "need": "switch"
          },
          "note": "light switch within reach of the bed"
        },
        {
          "id": "pgtu6usy",
          "kind": "network",
          "x": 53,
          "y": 365,
          "label": "RJ2",
          "layer": "walls",
          "heightMm": 650,
          "source": {
            "object": "o44w71lo",
            "need": "usb"
          },
          "note": "optional data point for a bedside hub"
        },
        {
          "id": "pnu8jz8p",
          "kind": "socket",
          "x": 258,
          "y": 365,
          "label": "S11",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 650,
          "source": {
            "object": "owj79c02",
            "need": "sockets"
          },
          "note": "bedside sockets"
        },
        {
          "id": "p64799if",
          "kind": "switch",
          "x": 258,
          "y": 365,
          "label": "SW2",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "source": {
            "object": "owj79c02",
            "need": "switch"
          },
          "note": "light switch within reach of the bed"
        },
        {
          "id": "pso482vo",
          "kind": "network",
          "x": 258,
          "y": 365,
          "label": "RJ3",
          "layer": "walls",
          "heightMm": 650,
          "source": {
            "object": "owj79c02",
            "need": "usb"
          },
          "note": "optional data point for a bedside hub"
        },
        {
          "id": "p6h8artm",
          "kind": "socket",
          "x": 813,
          "y": 528,
          "label": "S12",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "otila8by",
            "need": "wm-power"
          },
          "note": "beside the washing machine"
        },
        {
          "id": "pyy3v6hi",
          "kind": "socket",
          "x": 595,
          "y": 673,
          "label": "S13",
          "layer": "walls",
          "watts": 150,
          "heightMm": 1100,
          "source": {
            "object": "or01z31p",
            "need": "wb-power"
          },
          "note": "shaver / hair dryer socket (not within 0.6 m of the basin)"
        },
        {
          "id": "pj6bfawn",
          "kind": "light",
          "x": 650,
          "y": 673,
          "label": "L2",
          "layer": "ceiling",
          "watts": 60,
          "heightMm": 1900,
          "source": {
            "object": "or01z31p",
            "need": "wb-light"
          },
          "note": "mirror light"
        },
        {
          "id": "p3um9kee",
          "kind": "socket",
          "x": 563,
          "y": 475,
          "label": "S14",
          "layer": "walls",
          "watts": 150,
          "heightMm": 2500,
          "source": {
            "object": "oilu5508",
            "need": "dh-power"
          },
          "note": "controller and meter supply"
        },
        {
          "id": "p13e5org",
          "kind": "socket",
          "x": 585,
          "y": 468,
          "label": "S15",
          "layer": "walls",
          "watts": 150,
          "heightMm": 400,
          "source": {
            "object": "ob0vsd5m",
            "need": "wh-power"
          },
          "note": "heater supply"
        },
        {
          "id": "prpzqre5",
          "kind": "light",
          "x": 140,
          "y": 190,
          "label": "L3",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "p66woukm",
          "kind": "light",
          "x": 380,
          "y": 190,
          "label": "L4",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "p2xpprj2",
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
          "id": "pxofwv79",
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
          "id": "p5i2haeg",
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
          "id": "po5iop3x",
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
          "id": "py42ad5v",
          "kind": "light",
          "x": 115,
          "y": 520,
          "label": "L5",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "p5b1htrd",
          "kind": "light",
          "x": 305,
          "y": 520,
          "label": "L6",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "p6g31g9w",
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
          "id": "p433wuj1",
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
          "id": "pk0h5d6x",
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
          "id": "p2au7khl",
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
          "id": "p4lwte7f",
          "kind": "light",
          "x": 490,
          "y": 520,
          "label": "L7",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "ps37nq2p",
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
          "id": "piggq6kp",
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
          "id": "pwqatwzd",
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
          "id": "p8636jag",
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
          "id": "pozlel68",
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
          "id": "maij4h9j",
          "panelId": "psf50ces",
          "x": 408,
          "y": 630
        },
        {
          "id": "meo4t8p6",
          "panelId": "pvpxxw2v",
          "x": 408,
          "y": 430
        }
      ],
      "circuits": [
        {
          "id": "c8rinkqf",
          "name": "Lighting: Kitchen",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "puxh6eiz"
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
              "point": "p5i2haeg"
            }
          ],
          "layer": "ceiling",
          "panel": "maij4h9j",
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
                "wall": "wg5i8drj",
                "p": [
                  [
                    570,
                    2500
                  ],
                  [
                    590,
                    2500
                  ],
                  [
                    590,
                    1100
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
                "wall": "wg5i8drj",
                "p": [
                  [
                    580,
                    1100
                  ],
                  [
                    590,
                    1100
                  ],
                  [
                    590,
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
                "wall": "w5nv1l40",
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
          "id": "c3djuz0v",
          "name": "Lighting: Bedroom",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pedxw1vf"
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
              "point": "py42ad5v"
            },
            {
              "point": "p5b1htrd"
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
              "point": "p6g31g9w"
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
              "point": "p433wuj1"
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
              "point": "p64799if"
            }
          ],
          "layer": "walls",
          "panel": "maij4h9j",
          "feed": "p6g31g9w",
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
                "wall": "wg5i8drj",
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
                "wall": "w5nv1l40",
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
                "wall": "w5nv1l40",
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
                "wall": "wg5i8drj",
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
                "wall": "wg5i8drj",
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
                "wall": "w5nv1l40",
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
          "id": "cuj5i2a4",
          "name": "Lighting: Bathroom",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "p8636jag"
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
              "point": "pozlel68"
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
              "point": "pj6bfawn"
            }
          ],
          "layer": "walls",
          "panel": "maij4h9j",
          "feed": "p8636jag",
          "run": [
            {
              "x": 580,
              "y": 510
            },
            {
              "x": 580,
              "y": 620
            },
            {
              "x": 400,
              "y": 620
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
                "wall": "wgjgwefh",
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
                "wall": "wg5i8drj",
                "p": [
                  [
                    560,
                    2400
                  ],
                  [
                    590,
                    2400
                  ],
                  [
                    590,
                    1100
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
                "wall": "wg5i8drj",
                "p": [
                  [
                    580,
                    1100
                  ],
                  [
                    590,
                    1100
                  ],
                  [
                    590,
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
                "wall": "wgjgwefh",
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
                "wall": "wini3r6t",
                "p": [
                  [
                    240,
                    2400
                  ],
                  [
                    240,
                    2000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wgjgwefh",
                "p": [
                  [
                    320,
                    2000
                  ],
                  [
                    320,
                    1900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wini3r6t",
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
                "wall": "wgjgwefh",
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
                    620
                  ],
                  [
                    400,
                    620
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5nv1l40",
                "p": [
                  [
                    260,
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
          "id": "cj5cy1e0",
          "name": "Lighting: Living room",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "p2xpprj2"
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
              "point": "p66woukm"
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
              "point": "prpzqre5"
            }
          ],
          "layer": "walls",
          "panel": "maij4h9j",
          "feed": "p2xpprj2",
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
                "wall": "wg5i8drj",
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
                "wall": "wg5i8drj",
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
                "wall": "w5nv1l40",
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
          "id": "c6p5alba",
          "name": "Lighting: Hall",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "ps37nq2p"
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
              "point": "piggq6kp"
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
              "point": "p4lwte7f"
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
              "point": "pwqatwzd"
            }
          ],
          "layer": "walls",
          "panel": "maij4h9j",
          "feed": "piggq6kp",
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
                "wall": "wini3r6t",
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
                "wall": "w5nv1l40",
                "p": [
                  [
                    320,
                    2300
                  ],
                  [
                    320,
                    1100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wini3r6t",
                "p": [
                  [
                    420,
                    1100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5nv1l40",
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
                "wall": "w5nv1l40",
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
                "wall": "wgjgwefh",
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
                "wall": "w5nv1l40",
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
          "id": "c37pbm4q",
          "name": "Appliance: S5",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "phkngxwo"
            }
          ],
          "layer": "walls",
          "panel": "maij4h9j",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wnwkjpcr",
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
                "wall": "wmofby15",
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
                "wall": "wnwkjpcr",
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
                "wall": "wmofby15",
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
                "wall": "w5nv1l40",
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
          "id": "ctzgsh0k",
          "name": "Appliance: S7",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pfeduff8"
            }
          ],
          "layer": "walls",
          "panel": "maij4h9j",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wnwkjpcr",
                "p": [
                  [
                    740,
                    300
                  ],
                  [
                    740,
                    500
                  ],
                  [
                    480,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wmofby15",
                "p": [
                  [
                    0,
                    500
                  ],
                  [
                    0,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wnwkjpcr",
                "p": [
                  [
                    480,
                    300
                  ],
                  [
                    480,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wmofby15",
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
                "wall": "w5nv1l40",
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
          "id": "ctt5roku",
          "name": "Appliance: S8",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pmym0rk6"
            }
          ],
          "layer": "walls",
          "panel": "maij4h9j",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wnwkjpcr",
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
                "wall": "wmofby15",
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
                "wall": "wnwkjpcr",
                "p": [
                  [
                    480,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wmofby15",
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
                "wall": "w5nv1l40",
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
          "id": "cdffqq81",
          "name": "Appliance: S12",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p6h8artm"
            }
          ],
          "layer": "walls",
          "panel": "maij4h9j",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w6rrb1o6",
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
                "wall": "wini3r6t",
                "p": [
                  [
                    0,
                    300
                  ],
                  [
                    0,
                    100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6rrb1o6",
                "p": [
                  [
                    660,
                    100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wini3r6t",
                "p": [
                  [
                    0,
                    100
                  ],
                  [
                    260,
                    100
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
                "wall": "wini3r6t",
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
                "wall": "w5nv1l40",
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
                "wall": "wini3r6t",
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
                "wall": "w5nv1l40",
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
          "id": "chqvh2l4",
          "name": "Appliance: S14",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p3um9kee"
            }
          ],
          "layer": "walls",
          "panel": "maij4h9j",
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
                "wall": "w5nv1l40",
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
          "id": "cuqz2jrc",
          "name": "Appliance: S15",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p13e5org"
            }
          ],
          "layer": "walls",
          "panel": "maij4h9j",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wgjgwefh",
                "p": [
                  [
                    110,
                    400
                  ],
                  [
                    150,
                    400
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
                    580,
                    510
                  ],
                  [
                    410,
                    510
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
                "wall": "w5nv1l40",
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
              "y": 510
            },
            {
              "x": 410,
              "y": 510
            },
            {
              "x": 410,
              "y": 630
            }
          ]
        },
        {
          "id": "c42qkxuw",
          "name": "Sockets: Living room",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "po70lnto"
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
              "point": "pxofwv79"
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
              "point": "p0i7hc4c"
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
              "point": "p17bghfk"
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
              "point": "p13tr5b4"
            }
          ],
          "layer": "walls",
          "panel": "maij4h9j",
          "feed": "p0i7hc4c",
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
                "wall": "wnwkjpcr",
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
                "wall": "wnwkjpcr",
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
                "wall": "w2rtfcrh",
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
                "wall": "wg5i8drj",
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
                "wall": "w2rtfcrh",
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
                "wall": "wg5i8drj",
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
                "wall": "wg5i8drj",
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
                "wall": "wg5i8drj",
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
                "wall": "w2rtfcrh",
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
                "wall": "wg5i8drj",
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
                "wall": "w2rtfcrh",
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
                "wall": "wg5i8drj",
                "p": [
                  [
                    0,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2rtfcrh",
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
                "wall": "wini3r6t",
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
                "wall": "w5nv1l40",
                "p": [
                  [
                    320,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wini3r6t",
                "p": [
                  [
                    420,
                    700
                  ],
                  [
                    420,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5nv1l40",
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
          "id": "c38dqp1x",
          "name": "Sockets: Kitchen",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pzpl7ar6"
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
              "point": "p73rpej3"
            }
          ],
          "layer": "walls",
          "panel": "maij4h9j",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wnwkjpcr",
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
                "wall": "w6rrb1o6",
                "p": [
                  [
                    0,
                    700
                  ],
                  [
                    180,
                    700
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
                "wall": "w6rrb1o6",
                "p": [
                  [
                    180,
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
                "wall": "wini3r6t",
                "p": [
                  [
                    0,
                    300
                  ],
                  [
                    0,
                    100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6rrb1o6",
                "p": [
                  [
                    660,
                    100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wini3r6t",
                "p": [
                  [
                    0,
                    100
                  ],
                  [
                    260,
                    100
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
                "wall": "wini3r6t",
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
                "wall": "w5nv1l40",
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
                "wall": "wini3r6t",
                "p": [
                  [
                    420,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5nv1l40",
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
          "id": "c9dv5x8w",
          "name": "Sockets: Bedroom",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pbl7gg3q"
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
              "point": "p2au7khl"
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
              "point": "pk0h5d6x"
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
              "point": "pnu8jz8p"
            }
          ],
          "layer": "walls",
          "panel": "maij4h9j",
          "feed": "pk0h5d6x",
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
                "wall": "wg5i8drj",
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
                "wall": "w2rtfcrh",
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
                "wall": "wg5i8drj",
                "p": [
                  [
                    0,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2rtfcrh",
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
                "wall": "w2rtfcrh",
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
                "wall": "wini3r6t",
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
                "wall": "wini3r6t",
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
                "wall": "wg5i8drj",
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
                "wall": "wini3r6t",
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
                "wall": "w5nv1l40",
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
                "wall": "wini3r6t",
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
                "wall": "w5nv1l40",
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
          "id": "c70ob513",
          "name": "Sockets: Bathroom",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pyy3v6hi"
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
              "point": "po5iop3x"
            }
          ],
          "layer": "walls",
          "panel": "maij4h9j",
          "feed": "pyy3v6hi",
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
                "wall": "wini3r6t",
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
                "wall": "w6rrb1o6",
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
                "wall": "wg5i8drj",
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
                "wall": "wini3r6t",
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
                "wall": "w5nv1l40",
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
          "id": "cooisfe6",
          "name": "Network cables",
          "medium": "network",
          "topology": "star",
          "cable": "Cat6",
          "color": "#2563eb",
          "nodes": [
            {
              "point": "pjqkpmuf"
            },
            {
              "point": "pgtu6usy"
            },
            {
              "point": "pso482vo"
            }
          ],
          "layer": "walls",
          "panel": "meo4t8p6",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wg5i8drj",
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
                "wall": "w5nv1l40",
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
                "wall": "wg5i8drj",
                "p": [
                  [
                    30,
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
                "wall": "w5nv1l40",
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
                "wall": "wg5i8drj",
                "p": [
                  [
                    240,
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
                "wall": "w5nv1l40",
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
            "pjqkpmuf": [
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
            "pgtu6usy": [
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
            "pso482vo": [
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
          "id": "cwlmhig5",
          "name": "TV cables",
          "medium": "coax",
          "topology": "star",
          "cable": "RG6",
          "color": "#9333ea",
          "nodes": [
            {
              "point": "ps59dyo8"
            }
          ],
          "layer": "walls",
          "panel": "meo4t8p6",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wg5i8drj",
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
                "wall": "w5nv1l40",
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
            "ps59dyo8": [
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
          "id": "wnwkjpcr",
          "x1": 20,
          "y1": 20,
          "x2": 820,
          "y2": 20,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "w6rrb1o6",
          "x1": 820,
          "y1": 20,
          "x2": 820,
          "y2": 680,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wini3r6t",
          "x1": 820,
          "y1": 680,
          "x2": 20,
          "y2": 680,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "w2rtfcrh",
          "x1": 20,
          "y1": 680,
          "x2": 20,
          "y2": 20,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wg5i8drj",
          "x1": 20,
          "y1": 360,
          "x2": 820,
          "y2": 360,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "wmofby15",
          "x1": 500,
          "y1": 20,
          "x2": 500,
          "y2": 360,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "w5nv1l40",
          "x1": 400,
          "y1": 360,
          "x2": 400,
          "y2": 680,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "wgjgwefh",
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
          "id": "onowyuxc",
          "wallId": "wini3r6t",
          "kind": "door",
          "t": 0.4125,
          "widthMm": 900,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "ol7s4rwz",
          "wallId": "w5nv1l40",
          "kind": "door",
          "t": 0.65625,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "left"
        },
        {
          "id": "of560s7y",
          "wallId": "wgjgwefh",
          "kind": "door",
          "t": 0.65625,
          "widthMm": 700,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "ott0wgxw",
          "wallId": "wg5i8drj",
          "kind": "door",
          "t": 0.5375,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "os0i22p7",
          "wallId": "wg5i8drj",
          "kind": "door",
          "t": 0.65,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "left"
        },
        {
          "id": "o1go3dc1",
          "wallId": "wnwkjpcr",
          "kind": "window",
          "t": 0.175,
          "widthMm": 1800,
          "heightMm": 1400,
          "sillMm": 900
        },
        {
          "id": "o88si8wm",
          "wallId": "w2rtfcrh",
          "kind": "window",
          "t": 0.696969696969697,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "of46s7hu",
          "wallId": "wnwkjpcr",
          "kind": "window",
          "t": 0.825,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "onekwigf",
          "wallId": "w6rrb1o6",
          "kind": "window",
          "t": 0.25757575757575757,
          "widthMm": 1000,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "orlbav1o",
          "wallId": "w2rtfcrh",
          "kind": "window",
          "t": 0.21212121212121213,
          "widthMm": 1400,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "o6wv3jt0",
          "wallId": "wini3r6t",
          "kind": "window",
          "t": 0.775,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "omptlezc",
          "wallId": "wini3r6t",
          "kind": "window",
          "t": 0.15,
          "widthMm": 600,
          "heightMm": 600,
          "sillMm": 1300
        }
      ],
      "objects": [
        {
          "id": "ooi23a5a",
          "def": "sofa",
          "x": 320,
          "y": 72.5,
          "rot": 0,
          "label": "Sofa 1",
          "attach": {
            "wall": "wnwkjpcr",
            "side": -1
          }
        },
        {
          "id": "o0v1g61t",
          "def": "tv-unit",
          "x": 150,
          "y": 335,
          "rot": 180,
          "label": "TV 1",
          "attach": {
            "wall": "wg5i8drj",
            "side": 1
          }
        },
        {
          "id": "olq45sm1",
          "def": "coffee-table",
          "x": 320,
          "y": 200,
          "rot": 0,
          "label": "Coffee 1"
        },
        {
          "id": "ohxrlwzc",
          "def": "bookshelf",
          "x": 480,
          "y": 90,
          "rot": 90,
          "label": "Bookshelf 1",
          "attach": {
            "wall": "wmofby15",
            "side": -1
          }
        },
        {
          "id": "odfntooo",
          "def": "hvac-radiator",
          "x": 32.5,
          "y": 220,
          "rot": 270,
          "label": "Panel 1",
          "params": {
            "width": 1000
          },
          "attach": {
            "wall": "w2rtfcrh",
            "side": -1
          }
        },
        {
          "id": "ogh2sngy",
          "def": "lamp-floor",
          "x": 45,
          "y": 330,
          "rot": 270,
          "label": "Floor 1",
          "attach": {
            "wall": "w2rtfcrh",
            "side": -1
          }
        },
        {
          "id": "o83q6sw2",
          "def": "fridge",
          "x": 540,
          "y": 60,
          "rot": 0,
          "label": "Fridge-freez 1",
          "attach": {
            "wall": "wnwkjpcr",
            "side": -1
          }
        },
        {
          "id": "orjx0fdh",
          "def": "kitchen-sink",
          "x": 630,
          "y": 57.5,
          "rot": 0,
          "label": "Kitchen 1",
          "attach": {
            "wall": "wnwkjpcr",
            "side": -1
          }
        },
        {
          "id": "oenlv8u2",
          "def": "dishwasher",
          "x": 720,
          "y": 57.5,
          "rot": 0,
          "label": "Dishwasher 1",
          "attach": {
            "wall": "wnwkjpcr",
            "side": -1
          }
        },
        {
          "id": "oogwbmih",
          "def": "hob",
          "x": 780,
          "y": 53.5,
          "rot": 0,
          "label": "Hob 1",
          "attach": {
            "wall": "wnwkjpcr",
            "side": -1
          }
        },
        {
          "id": "odo59t9o",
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
          "id": "oesmhsmd",
          "def": "chair",
          "x": 675,
          "y": 175,
          "rot": 0,
          "label": "Chair 1"
        },
        {
          "id": "ohkmjmql",
          "def": "chair",
          "x": 725,
          "y": 175,
          "rot": 0,
          "label": "Chair 2"
        },
        {
          "id": "oz19qg8c",
          "def": "hvac-radiator",
          "x": 807.5,
          "y": 190,
          "rot": 90,
          "label": "Panel 2",
          "params": {
            "width": 800
          },
          "attach": {
            "wall": "w6rrb1o6",
            "side": -1
          }
        },
        {
          "id": "o3gxkae1",
          "def": "pendant",
          "x": 700,
          "y": 240,
          "rot": 0,
          "label": "Pendant 1"
        },
        {
          "id": "o44w71lo",
          "def": "nightstand",
          "x": 53,
          "y": 385,
          "rot": 0,
          "label": "Nightstand 1",
          "attach": {
            "wall": "wg5i8drj",
            "side": -1
          }
        },
        {
          "id": "o9y6yfox",
          "def": "bed",
          "x": 155,
          "y": 465,
          "rot": 0,
          "label": "Bed 1",
          "attach": {
            "wall": "wg5i8drj",
            "side": -1
          }
        },
        {
          "id": "owj79c02",
          "def": "nightstand",
          "x": 258,
          "y": 385,
          "rot": 0,
          "label": "Nightstand 2",
          "attach": {
            "wall": "wg5i8drj",
            "side": -1
          }
        },
        {
          "id": "oqtu27qs",
          "def": "wardrobe",
          "x": 365,
          "y": 425,
          "rot": 90,
          "label": "Wardrobe 1",
          "params": {
            "width": 1000
          },
          "attach": {
            "wall": "w5nv1l40",
            "side": -1
          }
        },
        {
          "id": "obco2v8f",
          "def": "hvac-radiator",
          "x": 32.5,
          "y": 550,
          "rot": 270,
          "label": "Panel 3",
          "params": {
            "width": 1000
          },
          "attach": {
            "wall": "w2rtfcrh",
            "side": -1
          }
        },
        {
          "id": "o2vctd9p",
          "def": "bath",
          "x": 675,
          "y": 402.5,
          "rot": 0,
          "label": "Bath 1",
          "attach": {
            "wall": "wg5i8drj",
            "side": -1
          }
        },
        {
          "id": "otila8by",
          "def": "washer",
          "x": 782.5,
          "y": 490,
          "rot": 90,
          "label": "Washing 1",
          "attach": {
            "wall": "w6rrb1o6",
            "side": -1
          }
        },
        {
          "id": "or01z31p",
          "def": "basin",
          "x": 650,
          "y": 649.5,
          "rot": 180,
          "label": "Wash 1",
          "attach": {
            "wall": "wini3r6t",
            "side": -1
          }
        },
        {
          "id": "o5zgxetk",
          "def": "wc",
          "x": 719,
          "y": 640,
          "rot": 180,
          "label": "WC 1",
          "attach": {
            "wall": "wini3r6t",
            "side": -1
          }
        },
        {
          "id": "orj3s72n",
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
            "wall": "w6rrb1o6",
            "side": -1
          }
        },
        {
          "id": "o4lsimxs",
          "def": "hvac-radiator",
          "x": 410,
          "y": 500,
          "rot": 270,
          "label": "Panel 4",
          "params": {
            "width": 600
          },
          "attach": {
            "wall": "w5nv1l40",
            "side": 1
          }
        },
        {
          "id": "oilu5508",
          "def": "hvac-district-unit",
          "x": 562.5,
          "y": 475,
          "rot": 90,
          "label": "District 1",
          "attach": {
            "wall": "wgjgwefh",
            "side": -1
          }
        },
        {
          "id": "ob0vsd5m",
          "def": "water-heater",
          "x": 607.5,
          "y": 468,
          "rot": 270,
          "label": "Water 1",
          "attach": {
            "wall": "wgjgwefh",
            "side": 1
          }
        }
      ],
      "plumbing": {
        "fixtures": [
          {
            "id": "x3dluq2h",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 175,
            "label": "RA1",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "odfntooo",
              "need": "rad-flow"
            },
            "flowLpm": 0.8
          },
          {
            "id": "xq079m5k",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 265,
            "label": "RA2",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "odfntooo",
              "need": "rad-return"
            },
            "flowLpm": 0.8
          },
          {
            "id": "xpai7254",
            "kind": "faucet",
            "appliance": "kitchen-sink",
            "x": 611,
            "y": 28,
            "label": "KS1",
            "heightMm": 550,
            "source": {
              "object": "orjx0fdh",
              "need": "sink-cold"
            }
          },
          {
            "id": "x7xz80s2",
            "kind": "siphon",
            "appliance": "kitchen-sink",
            "x": 611,
            "y": 28,
            "label": "KS2",
            "heightMm": 450,
            "source": {
              "object": "orjx0fdh",
              "need": "sink-waste"
            }
          },
          {
            "id": "x260r652",
            "kind": "valve",
            "appliance": "dishwasher",
            "x": 758,
            "y": 28,
            "label": "DW1",
            "heightMm": 300,
            "source": {
              "object": "oenlv8u2",
              "need": "dw-cold"
            }
          },
          {
            "id": "xddxnibk",
            "kind": "siphon",
            "appliance": "dishwasher",
            "x": 758,
            "y": 28,
            "label": "DW2",
            "heightMm": 300,
            "source": {
              "object": "oenlv8u2",
              "need": "dw-waste"
            }
          },
          {
            "id": "xkqm2bnw",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 226,
            "label": "RA3",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oz19qg8c",
              "need": "rad-flow"
            },
            "flowLpm": 0.6
          },
          {
            "id": "xhhtdxwq",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 154,
            "label": "RA4",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oz19qg8c",
              "need": "rad-return"
            },
            "flowLpm": 0.6
          },
          {
            "id": "xwoxu80p",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 505,
            "label": "RA5",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "obco2v8f",
              "need": "rad-flow"
            },
            "flowLpm": 0.8
          },
          {
            "id": "xy0up12h",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 595,
            "label": "RA6",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "obco2v8f",
              "need": "rad-return"
            },
            "flowLpm": 0.8
          },
          {
            "id": "x2m29ed7",
            "kind": "faucet",
            "appliance": "bath",
            "x": 745,
            "y": 365,
            "label": "BT1",
            "heightMm": 650,
            "source": {
              "object": "o2vctd9p",
              "need": "bath-cold"
            }
          },
          {
            "id": "xx9o1bo5",
            "kind": "siphon",
            "appliance": "bath",
            "x": 745,
            "y": 365,
            "label": "BT2",
            "heightMm": 120,
            "source": {
              "object": "o2vctd9p",
              "need": "bath-waste"
            }
          },
          {
            "id": "xbqexo43",
            "kind": "valve",
            "appliance": "washer",
            "x": 813,
            "y": 528,
            "label": "WM1",
            "heightMm": 600,
            "source": {
              "object": "otila8by",
              "need": "wm-cold"
            }
          },
          {
            "id": "xg4ueawh",
            "kind": "siphon",
            "appliance": "washer",
            "x": 813,
            "y": 528,
            "label": "WM2",
            "heightMm": 600,
            "source": {
              "object": "otila8by",
              "need": "wm-waste"
            }
          },
          {
            "id": "x4ylcngc",
            "kind": "faucet",
            "appliance": "basin",
            "x": 650,
            "y": 673,
            "label": "WB1",
            "heightMm": 550,
            "source": {
              "object": "or01z31p",
              "need": "wb-cold"
            }
          },
          {
            "id": "x50hnhmw",
            "kind": "siphon",
            "appliance": "basin",
            "x": 650,
            "y": 673,
            "label": "WB2",
            "heightMm": 500,
            "source": {
              "object": "or01z31p",
              "need": "wb-waste"
            }
          },
          {
            "id": "x0zrz0ms",
            "kind": "valve",
            "appliance": "wc",
            "x": 719,
            "y": 673,
            "label": "WC1",
            "heightMm": 250,
            "source": {
              "object": "o5zgxetk",
              "need": "wc-cold"
            }
          },
          {
            "id": "x5r0iojm",
            "kind": "siphon",
            "appliance": "wc",
            "x": 719,
            "y": 673,
            "label": "WC2",
            "heightMm": 180,
            "source": {
              "object": "o5zgxetk",
              "need": "wc-waste"
            }
          },
          {
            "id": "xbnh2thu",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 585,
            "label": "RA7",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "orj3s72n",
              "need": "tow-flow"
            },
            "flowLpm": 0.7
          },
          {
            "id": "xg17toff",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 545,
            "label": "RA8",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "orj3s72n",
              "need": "tow-return"
            },
            "flowLpm": 0.7
          },
          {
            "id": "x8oovn4k",
            "kind": "valve",
            "appliance": "radiator",
            "x": 405,
            "y": 473,
            "label": "RA9",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "o4lsimxs",
              "need": "rad-flow"
            },
            "flowLpm": 0.5
          },
          {
            "id": "xmqkkk48",
            "kind": "valve",
            "appliance": "radiator",
            "x": 405,
            "y": 514,
            "label": "RA10",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "o4lsimxs",
              "need": "rad-return"
            },
            "flowLpm": 0.5
          },
          {
            "id": "xkrv1smn",
            "kind": "valve",
            "appliance": "heat-interface",
            "x": 405,
            "y": 465,
            "label": "DH1",
            "service": "heat",
            "heightMm": 0,
            "source": {
              "object": "oilu5508",
              "need": "dh-flow"
            },
            "flowLpm": 8.6
          },
          {
            "id": "xzatsib4",
            "kind": "valve",
            "appliance": "heat-interface",
            "x": 405,
            "y": 480,
            "label": "DH2",
            "service": "heat",
            "heightMm": 0,
            "source": {
              "object": "oilu5508",
              "need": "dh-return"
            },
            "flowLpm": 8.6
          },
          {
            "id": "xff56nrl",
            "kind": "faucet",
            "appliance": "water-heater",
            "x": 585,
            "y": 468,
            "label": "WH1",
            "heightMm": 120,
            "source": {
              "object": "ob0vsd5m",
              "need": "wh-cold"
            }
          }
        ],
        "nodes": [
          {
            "id": "nyt5m8uy",
            "kind": "exit",
            "service": "waste",
            "x": 760,
            "y": 675
          },
          {
            "id": "nsg13v5g",
            "kind": "junction",
            "service": "waste",
            "x": 719,
            "y": 688.4
          },
          {
            "id": "nkmjgwy1",
            "kind": "junction",
            "service": "waste",
            "x": 813,
            "y": 543.4
          },
          {
            "id": "n3wm4kng",
            "kind": "junction",
            "service": "waste",
            "x": 745,
            "y": 380.4
          },
          {
            "id": "nd80wlek",
            "kind": "junction",
            "service": "waste",
            "x": 757.78,
            "y": 49.06
          },
          {
            "id": "nn995cgo",
            "kind": "junction",
            "service": "cold",
            "x": 570.66,
            "y": 445.45
          },
          {
            "id": "n7j75hny",
            "kind": "junction",
            "service": "cold",
            "x": 575.2,
            "y": 453.3
          },
          {
            "id": "nv4dadvx",
            "kind": "junction",
            "service": "cold",
            "x": 715.52,
            "y": 361.68
          },
          {
            "id": "n2gd8al5",
            "kind": "junction",
            "service": "cold",
            "x": 640.2,
            "y": 658.3
          },
          {
            "id": "ntxq7u2c",
            "kind": "junction",
            "service": "cold",
            "x": 735.2,
            "y": 350.3
          },
          {
            "id": "n38tyrew",
            "kind": "junction",
            "service": "cold",
            "x": 621.27,
            "y": 63.77
          },
          {
            "id": "nun48rnt",
            "kind": "junction",
            "service": "hot",
            "x": 594.8,
            "y": 453.3
          },
          {
            "id": "nc85xhvc",
            "kind": "junction",
            "service": "hot",
            "x": 746.88,
            "y": 353.24
          },
          {
            "id": "nrpkwiij",
            "kind": "junction",
            "service": "heat",
            "x": 405,
            "y": 480.4
          },
          {
            "id": "nahrzkzz",
            "kind": "junction",
            "service": "heat",
            "x": 405,
            "y": 495.4
          },
          {
            "id": "nip2tn0p",
            "kind": "junction",
            "service": "heat",
            "x": 651.11,
            "y": 343.37
          },
          {
            "id": "n0a6c3b6",
            "kind": "junction",
            "service": "heat",
            "x": 629.88,
            "y": 433.35
          },
          {
            "id": "nsyhl2n0",
            "kind": "junction",
            "service": "heat",
            "x": 405,
            "y": 495.4
          },
          {
            "id": "nj0k87l9",
            "kind": "junction",
            "service": "heat",
            "x": 405,
            "y": 488.4
          },
          {
            "id": "nqc1xglm",
            "kind": "junction",
            "service": "heat",
            "x": 55.81,
            "y": 518.04
          },
          {
            "id": "nbmoifft",
            "kind": "junction",
            "service": "heat",
            "x": 170.01,
            "y": 361.39
          }
        ],
        "pipes": [
          {
            "id": "pp92owxu4",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "fixture": "x5r0iojm",
              "service": "waste"
            },
            "b": {
              "node": "nsg13v5g"
            },
            "route": [
              {
                "k": "w",
                "wall": "wini3r6t",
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
                    690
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
                "y": 690
              }
            ]
          },
          {
            "id": "ppamuoksq",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "nsg13v5g"
            },
            "b": {
              "node": "nyt5m8uy"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    720,
                    690
                  ],
                  [
                    750,
                    690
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
                "y": 690
              },
              {
                "x": 750,
                "y": 690
              },
              {
                "x": 760,
                "y": 680
              }
            ]
          },
          {
            "id": "ppkx83wgp",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "x50hnhmw",
              "service": "waste"
            },
            "b": {
              "node": "nsg13v5g"
            },
            "route": [
              {
                "k": "w",
                "wall": "wini3r6t",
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
                    690
                  ],
                  [
                    720,
                    690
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
                "y": 690
              },
              {
                "x": 720,
                "y": 690
              }
            ]
          },
          {
            "id": "ppjofozrl",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xg4ueawh",
              "service": "waste"
            },
            "b": {
              "node": "nkmjgwy1"
            },
            "route": [
              {
                "k": "w",
                "wall": "w6rrb1o6",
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
                    540
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 820,
                "y": 543.4
              },
              {
                "x": 820,
                "y": 530
              },
              {
                "x": 810,
                "y": 540
              },
              {
                "x": 813,
                "y": 540
              }
            ]
          },
          {
            "id": "ppnrqpznt",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 75,
            "a": {
              "node": "nkmjgwy1"
            },
            "b": {
              "node": "nyt5m8uy"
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
                "y": 543.4
              },
              {
                "x": 810,
                "y": 540
              },
              {
                "x": 760,
                "y": 590
              }
            ]
          },
          {
            "id": "ppqzri0e0",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xx9o1bo5",
              "service": "waste"
            },
            "b": {
              "node": "n3wm4kng"
            },
            "route": [
              {
                "k": "w",
                "wall": "wg5i8drj",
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
                    380
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 750,
                "y": 380.4
              },
              {
                "x": 750,
                "y": 380
              }
            ]
          },
          {
            "id": "ppri99qe1",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 75,
            "a": {
              "node": "n3wm4kng"
            },
            "b": {
              "node": "nkmjgwy1"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    750,
                    380
                  ],
                  [
                    810,
                    440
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
                "y": 380
              },
              {
                "x": 810,
                "y": 440
              },
              {
                "x": 810,
                "y": 540
              },
              {
                "x": 813,
                "y": 540
              }
            ]
          },
          {
            "id": "pp085gunt",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "xddxnibk",
              "service": "waste"
            },
            "b": {
              "node": "nd80wlek"
            },
            "route": [
              {
                "k": "w",
                "wall": "wnwkjpcr",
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
                    50
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 760,
                "y": 43.4
              },
              {
                "x": 760,
                "y": 50
              }
            ]
          },
          {
            "id": "pp5595u2z",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "node": "nd80wlek"
            },
            "b": {
              "node": "n3wm4kng"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    760,
                    50
                  ],
                  [
                    760,
                    370
                  ],
                  [
                    750,
                    380
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 760,
                "y": 50
              },
              {
                "x": 760,
                "y": 370
              },
              {
                "x": 750,
                "y": 380
              }
            ]
          },
          {
            "id": "ppamem2qd",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "x7xz80s2",
              "service": "waste"
            },
            "b": {
              "node": "nd80wlek"
            },
            "route": [
              {
                "k": "w",
                "wall": "wnwkjpcr",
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
                    690,
                    50
                  ],
                  [
                    760,
                    50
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
                "x": 690,
                "y": 50
              },
              {
                "x": 760,
                "y": 50
              }
            ]
          },
          {
            "id": "ppl761nn7",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "xff56nrl",
              "service": "cold"
            },
            "b": {
              "node": "n7j75hny"
            },
            "route": [
              {
                "k": "w",
                "wall": "wgjgwefh",
                "p": [
                  [
                    110,
                    100
                  ],
                  [
                    110,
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
                "x": 580,
                "y": 453.3
              },
              {
                "x": 580,
                "y": 450
              },
              {
                "x": 575.2,
                "y": 450
              }
            ]
          },
          {
            "id": "pp2pmxq0f",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "nn995cgo"
            },
            "b": {
              "marker": "pm9q1sfcg"
            },
            "route": [
              {
                "k": "w",
                "wall": "wgjgwefh",
                "p": [
                  [
                    90,
                    400
                  ],
                  [
                    90,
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
                "y": 445.45
              },
              {
                "x": 580,
                "y": 410
              }
            ]
          },
          {
            "id": "pp6ayfwoa",
            "service": "cold",
            "material": "pex",
            "dn": 25,
            "a": {
              "fixture": "x2m29ed7",
              "service": "cold"
            },
            "b": {
              "node": "ntxq7u2c"
            },
            "route": [
              {
                "k": "w",
                "wall": "wg5i8drj",
                "p": [
                  [
                    730,
                    700
                  ],
                  [
                    730,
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
                "x": 750,
                "y": 350.3
              },
              {
                "x": 750,
                "y": 360
              },
              {
                "x": 735.2,
                "y": 360
              }
            ]
          },
          {
            "id": "pprnvvvgg",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "n7j75hny"
            },
            "b": {
              "node": "nn995cgo"
            },
            "route": [
              {
                "k": "w",
                "wall": "wgjgwefh",
                "p": [
                  [
                    90,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 580,
                "y": 453.3
              },
              {
                "x": 580,
                "y": 450
              },
              {
                "x": 570.66,
                "y": 450
              }
            ]
          },
          {
            "id": "pp54bibej",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "x4ylcngc",
              "service": "cold"
            },
            "b": {
              "node": "n2gd8al5"
            },
            "route": [
              {
                "k": "w",
                "wall": "wini3r6t",
                "p": [
                  [
                    170,
                    600
                  ],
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
                "x": 650,
                "y": 658.3
              },
              {
                "x": 650,
                "y": 680
              },
              {
                "x": 640,
                "y": 680
              }
            ]
          },
          {
            "id": "ppux0zd8l",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "nv4dadvx"
            },
            "b": {
              "node": "nn995cgo"
            },
            "route": [
              {
                "k": "w",
                "wall": "wg5i8drj",
                "p": [
                  [
                    700,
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
                "wall": "wgjgwefh",
                "p": [
                  [
                    0,
                    0
                  ],
                  [
                    90,
                    0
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
                "x": 720,
                "y": 361.68
              },
              {
                "x": 720,
                "y": 360
              },
              {
                "x": 580,
                "y": 360
              },
              {
                "x": 580,
                "y": 450
              },
              {
                "x": 570.66,
                "y": 450
              }
            ]
          },
          {
            "id": "ppau3v3bm",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "xbqexo43",
              "service": "cold"
            },
            "b": {
              "node": "nv4dadvx"
            },
            "route": [
              {
                "k": "w",
                "wall": "w6rrb1o6",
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
                "wall": "wg5i8drj",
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
                "wall": "w6rrb1o6",
                "p": [
                  [
                    340,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg5i8drj",
                "p": [
                  [
                    800,
                    400
                  ],
                  [
                    700,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 820,
                "y": 513.3
              },
              {
                "x": 820,
                "y": 360
              },
              {
                "x": 715.52,
                "y": 360
              }
            ]
          },
          {
            "id": "ppvzbsjtz",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "node": "n2gd8al5"
            },
            "b": {
              "node": "n7j75hny"
            },
            "route": [
              {
                "k": "w",
                "wall": "wini3r6t",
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
                "wall": "wgjgwefh",
                "p": [
                  [
                    320,
                    400
                  ],
                  [
                    320,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wini3r6t",
                "p": [
                  [
                    240,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wgjgwefh",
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
                "wall": "wgjgwefh",
                "p": [
                  [
                    150,
                    0
                  ],
                  [
                    90,
                    0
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
                "x": 640,
                "y": 680
              },
              {
                "x": 580,
                "y": 680
              },
              {
                "x": 580,
                "y": 450
              },
              {
                "x": 575.2,
                "y": 450
              }
            ]
          },
          {
            "id": "pp9vhipq4",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "x0zrz0ms",
              "service": "cold"
            },
            "b": {
              "node": "n2gd8al5"
            },
            "route": [
              {
                "k": "w",
                "wall": "wini3r6t",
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
                "y": 658.3
              },
              {
                "x": 720,
                "y": 680
              },
              {
                "x": 640,
                "y": 680
              }
            ]
          },
          {
            "id": "pp5udm8ex",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "ntxq7u2c"
            },
            "b": {
              "node": "nv4dadvx"
            },
            "route": [
              {
                "k": "w",
                "wall": "wg5i8drj",
                "p": [
                  [
                    720,
                    400
                  ],
                  [
                    700,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 740,
                "y": 350.3
              },
              {
                "x": 740,
                "y": 360
              },
              {
                "x": 715.52,
                "y": 360
              }
            ]
          },
          {
            "id": "ppbwvsidr",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xpai7254",
              "service": "cold"
            },
            "b": {
              "node": "n38tyrew"
            },
            "route": [
              {
                "k": "w",
                "wall": "wnwkjpcr",
                "p": [
                  [
                    590,
                    600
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
                    60
                  ],
                  [
                    620,
                    60
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 610,
                "y": 13.3
              },
              {
                "x": 610,
                "y": 60
              },
              {
                "x": 621.27,
                "y": 60
              }
            ]
          },
          {
            "id": "pp279kth6",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "node": "n38tyrew"
            },
            "b": {
              "node": "ntxq7u2c"
            },
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    620,
                    60
                  ],
                  [
                    620,
                    360
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg5i8drj",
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
                    720,
                    400
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 620,
                "y": 63.77
              },
              {
                "x": 620,
                "y": 360
              },
              {
                "x": 735.2,
                "y": 360
              }
            ]
          },
          {
            "id": "pp36k5a50",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "x260r652",
              "service": "cold"
            },
            "b": {
              "node": "n38tyrew"
            },
            "route": [
              {
                "k": "w",
                "wall": "wnwkjpcr",
                "p": [
                  [
                    740,
                    300
                  ],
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
                    620,
                    20
                  ],
                  [
                    620,
                    60
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 760,
                "y": 13.3
              },
              {
                "x": 760,
                "y": 20
              },
              {
                "x": 620,
                "y": 20
              },
              {
                "x": 620,
                "y": 60
              },
              {
                "x": 621.27,
                "y": 60
              }
            ]
          },
          {
            "id": "ppfdarycm",
            "service": "hot",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "xff56nrl",
              "service": "hot"
            },
            "b": {
              "node": "nun48rnt"
            },
            "route": [
              {
                "k": "w",
                "wall": "wgjgwefh",
                "p": [
                  [
                    110,
                    100
                  ],
                  [
                    120,
                    100
                  ],
                  [
                    120,
                    500
                  ],
                  [
                    90,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 580,
                "y": 453.3
              },
              {
                "x": 580,
                "y": 450
              },
              {
                "x": 594.8,
                "y": 450
              }
            ]
          },
          {
            "id": "ppqdfxaq9",
            "service": "hot",
            "material": "pex",
            "dn": 25,
            "a": {
              "fixture": "x2m29ed7",
              "service": "hot"
            },
            "b": {
              "node": "nc85xhvc"
            },
            "route": [
              {
                "k": "w",
                "wall": "wg5i8drj",
                "p": [
                  [
                    730,
                    700
                  ],
                  [
                    730,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 750,
                "y": 350.3
              },
              {
                "x": 750,
                "y": 360
              },
              {
                "x": 746.88,
                "y": 360
              }
            ]
          },
          {
            "id": "pphgt2dap",
            "service": "hot",
            "material": "pex",
            "dn": 25,
            "a": {
              "node": "nun48rnt"
            },
            "b": {
              "marker": "pm9q1sfcg"
            },
            "route": [
              {
                "k": "w",
                "wall": "wgjgwefh",
                "p": [
                  [
                    90,
                    500
                  ],
                  [
                    100,
                    500
                  ],
                  [
                    100,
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
                "y": 453.3
              },
              {
                "x": 580,
                "y": 410
              }
            ]
          },
          {
            "id": "ppc091w77",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "x4ylcngc",
              "service": "hot"
            },
            "b": {
              "node": "nun48rnt"
            },
            "route": [
              {
                "k": "w",
                "wall": "wini3r6t",
                "p": [
                  [
                    170,
                    600
                  ],
                  [
                    230,
                    600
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
                "wall": "wgjgwefh",
                "p": [
                  [
                    120,
                    0
                  ],
                  [
                    120,
                    500
                  ],
                  [
                    90,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 650,
                "y": 658.3
              },
              {
                "x": 650,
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
              },
              {
                "x": 580,
                "y": 450
              },
              {
                "x": 594.8,
                "y": 450
              }
            ]
          },
          {
            "id": "pprh6rat1",
            "service": "hot",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "nc85xhvc"
            },
            "b": {
              "marker": "pm9q1sfcg"
            },
            "route": [
              {
                "k": "w",
                "wall": "wg5i8drj",
                "p": [
                  [
                    730,
                    500
                  ],
                  [
                    580,
                    500
                  ],
                  [
                    580,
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
                "wall": "wgjgwefh",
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
                "x": 750,
                "y": 353.24
              },
              {
                "x": 750,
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
            "id": "pp8anqx10",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xpai7254",
              "service": "hot"
            },
            "b": {
              "node": "nc85xhvc"
            },
            "route": [
              {
                "k": "w",
                "wall": "wnwkjpcr",
                "p": [
                  [
                    590,
                    600
                  ],
                  [
                    800,
                    600
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6rrb1o6",
                "p": [
                  [
                    0,
                    600
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wnwkjpcr",
                "p": [
                  [
                    800,
                    600
                  ],
                  [
                    800,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6rrb1o6",
                "p": [
                  [
                    0,
                    500
                  ],
                  [
                    340,
                    500
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg5i8drj",
                "p": [
                  [
                    800,
                    500
                  ],
                  [
                    730,
                    500
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 610,
                "y": 13.3
              },
              {
                "x": 610,
                "y": 20
              },
              {
                "x": 820,
                "y": 20
              },
              {
                "x": 820,
                "y": 360
              },
              {
                "x": 746.88,
                "y": 360
              }
            ]
          },
          {
            "id": "ppmeyk840",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "fixture": "xkrv1smn",
              "service": "heat"
            },
            "b": {
              "node": "nrpkwiij"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w5nv1l40",
                "p": [
                  [
                    110,
                    0
                  ],
                  [
                    110,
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
                "x": 400,
                "y": 480.4
              },
              {
                "x": 400,
                "y": 480
              }
            ]
          },
          {
            "id": "ppsc7ob4k",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "nrpkwiij"
            },
            "b": {
              "marker": "pm9q1sfcg"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w5nv1l40",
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
                "wall": "wgjgwefh",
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
            "id": "ppnj6k6gf",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x8oovn4k",
              "service": "heat"
            },
            "b": {
              "node": "nj0k87l9"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w5nv1l40",
                "p": [
                  [
                    110,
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
                "x": 400,
                "y": 488.4
              },
              {
                "x": 400,
                "y": 490
              },
              {
                "x": 405,
                "y": 490
              }
            ]
          },
          {
            "id": "ppbrl2gls",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "fixture": "xzatsib4",
              "service": "heat"
            },
            "b": {
              "node": "nsyhl2n0"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w5nv1l40",
                "p": [
                  [
                    120,
                    0
                  ],
                  [
                    140,
                    0
                  ],
                  [
                    140,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 400,
                "y": 495.4
              },
              {
                "x": 400,
                "y": 500
              },
              {
                "x": 405,
                "y": 500
              }
            ]
          },
          {
            "id": "ppcx7yr7n",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "nahrzkzz"
            },
            "b": {
              "marker": "pm9q1sfcg"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w5nv1l40",
                "p": [
                  [
                    140,
                    100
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
                    400,
                    500
                  ],
                  [
                    570,
                    500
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
                "wall": "wgjgwefh",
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
                "y": 495.4
              },
              {
                "x": 400,
                "y": 500
              },
              {
                "x": 570,
                "y": 500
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
            "id": "pp6p26e32",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xmqkkk48",
              "service": "heat"
            },
            "b": {
              "node": "nahrzkzz"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w5nv1l40",
                "p": [
                  [
                    150,
                    100
                  ],
                  [
                    140,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 400,
                "y": 529.4
              },
              {
                "x": 400,
                "y": 500
              },
              {
                "x": 405,
                "y": 500
              }
            ]
          },
          {
            "id": "pp8eu57jm",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xkqm2bnw",
              "service": "heat"
            },
            "b": {
              "node": "nip2tn0p"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w6rrb1o6",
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
                    650,
                    230
                  ],
                  [
                    650,
                    360
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg5i8drj",
                "p": [
                  [
                    630,
                    0
                  ],
                  [
                    630,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 820,
                "y": 241.4
              },
              {
                "x": 820,
                "y": 230
              },
              {
                "x": 650,
                "y": 230
              },
              {
                "x": 650,
                "y": 360
              },
              {
                "x": 651.11,
                "y": 360
              }
            ]
          },
          {
            "id": "ppskpx23o",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xg17toff",
              "service": "heat"
            },
            "b": {
              "node": "n0a6c3b6"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w6rrb1o6",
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
                "y": 560.4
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
            "id": "pp41q8xan",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nip2tn0p"
            },
            "b": {
              "marker": "pm9q1sfcg"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wg5i8drj",
                "p": [
                  [
                    630,
                    100
                  ],
                  [
                    630,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    650,
                    360
                  ],
                  [
                    650,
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
                "wall": "wgjgwefh",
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
                "x": 650,
                "y": 343.37
              },
              {
                "x": 650,
                "y": 410
              },
              {
                "x": 572,
                "y": 410
              }
            ]
          },
          {
            "id": "pp7xcr8ag",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xbnh2thu",
              "service": "heat"
            },
            "b": {
              "node": "nip2tn0p"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w6rrb1o6",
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
                    650,
                    590
                  ],
                  [
                    650,
                    360
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wg5i8drj",
                "p": [
                  [
                    630,
                    0
                  ],
                  [
                    630,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 820,
                "y": 600.4
              },
              {
                "x": 820,
                "y": 590
              },
              {
                "x": 650,
                "y": 590
              },
              {
                "x": 650,
                "y": 360
              },
              {
                "x": 651.11,
                "y": 360
              }
            ]
          },
          {
            "id": "ppcfxsgb3",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n0a6c3b6"
            },
            "b": {
              "marker": "pm9q1sfcg"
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
                "wall": "wgjgwefh",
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
            "id": "ppyi9bir5",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xhhtdxwq",
              "service": "heat"
            },
            "b": {
              "node": "n0a6c3b6"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w6rrb1o6",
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
                "y": 169.4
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
            "id": "ppfzux9qf",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "nsyhl2n0"
            },
            "b": {
              "node": "nahrzkzz"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w5nv1l40",
                "p": [
                  [
                    140,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 400,
                "y": 495.4
              },
              {
                "x": 400,
                "y": 500
              },
              {
                "x": 405,
                "y": 500
              }
            ]
          },
          {
            "id": "pp6l98irs",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xq079m5k",
              "service": "heat"
            },
            "b": {
              "node": "nbmoifft"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w2rtfcrh",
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
                "wall": "wg5i8drj",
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
                "y": 280.4
              },
              {
                "x": 20,
                "y": 260
              },
              {
                "x": 170,
                "y": 260
              }
            ]
          },
          {
            "id": "ppo6pfb2y",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nj0k87l9"
            },
            "b": {
              "node": "nrpkwiij"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w5nv1l40",
                "p": [
                  [
                    130,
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
                "x": 400,
                "y": 488.4
              },
              {
                "x": 400,
                "y": 480
              }
            ]
          },
          {
            "id": "ppkyo2ewf",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xwoxu80p",
              "service": "heat"
            },
            "b": {
              "node": "nqc1xglm"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w2rtfcrh",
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
                  ],
                  [
                    60,
                    520
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 20,
                "y": 520.4
              },
              {
                "x": 20,
                "y": 500
              },
              {
                "x": 60,
                "y": 500
              },
              {
                "x": 60,
                "y": 520
              },
              {
                "x": 55.81,
                "y": 520
              }
            ]
          },
          {
            "id": "pp47k3qbl",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nqc1xglm"
            },
            "b": {
              "node": "nj0k87l9"
            },
            "label": "Supply",
            "route": [
              {
                "k": "f",
                "p": [
                  [
                    60,
                    520
                  ],
                  [
                    60,
                    490
                  ],
                  [
                    400,
                    490
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w5nv1l40",
                "p": [
                  [
                    130,
                    0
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
                "x": 60,
                "y": 518.04
              },
              {
                "x": 60,
                "y": 490
              },
              {
                "x": 405,
                "y": 490
              }
            ]
          },
          {
            "id": "ppj79mmi2",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x3dluq2h",
              "service": "heat"
            },
            "b": {
              "node": "nqc1xglm"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w2rtfcrh",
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
                    520
                  ],
                  [
                    60,
                    520
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 20,
                "y": 190.4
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
                "y": 520
              },
              {
                "x": 55.81,
                "y": 520
              }
            ]
          },
          {
            "id": "ppylnm1m5",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nbmoifft"
            },
            "b": {
              "node": "nsyhl2n0"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wg5i8drj",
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
                "wall": "w5nv1l40",
                "p": [
                  [
                    140,
                    0
                  ],
                  [
                    140,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 170,
                "y": 500
              },
              {
                "x": 405,
                "y": 500
              }
            ]
          },
          {
            "id": "pp5iu85q4",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xy0up12h",
              "service": "heat"
            },
            "b": {
              "node": "nbmoifft"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w2rtfcrh",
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
                "wall": "wg5i8drj",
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
                "y": 610.4
              },
              {
                "x": 20,
                "y": 590
              },
              {
                "x": 170,
                "y": 590
              }
            ]
          }
        ],
        "markers": [
          {
            "id": "pm9q1sfcg",
            "panelId": "wpy7hnobe",
            "x": 572,
            "y": 410
          }
        ]
      },
      "suggestions": [
        {
          "id": "smxez37g40iif",
          "key": "ooi23a5a:sockets",
          "kind": "power",
          "x": 450,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 2,
          "label": "Sofa 1: socket",
          "note": "beside the sofa",
          "object": "ooi23a5a",
          "need": "sockets",
          "wall": "wnwkjpcr",
          "status": "accepted",
          "made": {
            "point": "po70lnto"
          }
        },
        {
          "id": "smxez37g41rgr",
          "key": "o0v1g61t:tv-power",
          "kind": "power",
          "x": 150,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1000,
          "count": 3,
          "label": "TV 1: socket",
          "note": "behind the TV",
          "object": "o0v1g61t",
          "need": "tv-power",
          "wall": "wg5i8drj",
          "status": "accepted",
          "made": {
            "point": "p0i7hc4c"
          }
        },
        {
          "id": "smxez37g42ntj",
          "key": "o0v1g61t:tv-net",
          "kind": "network",
          "x": 165,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1000,
          "count": 1,
          "label": "TV 1: network outlet",
          "note": "TV / media network",
          "object": "o0v1g61t",
          "need": "tv-net",
          "wall": "wg5i8drj",
          "status": "accepted",
          "made": {
            "point": "pjqkpmuf"
          }
        },
        {
          "id": "smxez37g43zyd",
          "key": "o0v1g61t:tv-coax",
          "kind": "coax",
          "x": 135,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1000,
          "count": 1,
          "label": "TV 1: tv outlet",
          "note": "aerial",
          "object": "o0v1g61t",
          "need": "tv-coax",
          "wall": "wg5i8drj",
          "status": "accepted",
          "made": {
            "point": "ps59dyo8"
          }
        },
        {
          "id": "smxez37g44trm",
          "key": "o0v1g61t:unit-power",
          "kind": "power",
          "x": 90,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 300,
          "count": 1,
          "label": "TV 1: socket",
          "note": "for the media devices in the unit",
          "object": "o0v1g61t",
          "need": "unit-power",
          "wall": "wg5i8drj",
          "status": "accepted",
          "made": {
            "point": "p17bghfk"
          }
        },
        {
          "id": "smxez37g459ab",
          "key": "odfntooo:rad-flow",
          "kind": "heat",
          "x": 27.5,
          "y": 175,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 1: heating water",
          "note": "radiator flow",
          "object": "odfntooo",
          "need": "rad-flow",
          "wall": "w2rtfcrh",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x3dluq2h"
            ]
          }
        },
        {
          "id": "smxez37g466pk",
          "key": "odfntooo:rad-return",
          "kind": "heat",
          "x": 27.5,
          "y": 265,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 1: heating water",
          "note": "radiator return",
          "object": "odfntooo",
          "need": "rad-return",
          "wall": "w2rtfcrh",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xq079m5k"
            ]
          }
        },
        {
          "id": "smxez37g47yi2",
          "key": "ogh2sngy:lamp-power",
          "kind": "power",
          "x": 27.5,
          "y": 330,
          "nx": 1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Floor 1: socket",
          "note": "beside the lamp",
          "object": "ogh2sngy",
          "need": "lamp-power",
          "wall": "w2rtfcrh",
          "status": "accepted",
          "made": {
            "point": "p13tr5b4"
          }
        },
        {
          "id": "smxez37g48hie",
          "key": "o83q6sw2:fridge-power",
          "kind": "power",
          "x": 555,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 400,
          "count": 1,
          "label": "Fridge-freez 1: socket",
          "note": "fridge socket (never switched off)",
          "object": "o83q6sw2",
          "need": "fridge-power",
          "wall": "wnwkjpcr",
          "status": "accepted",
          "made": {
            "point": "phkngxwo"
          }
        },
        {
          "id": "smxez37g497tr",
          "key": "orjx0fdh:sink-cold",
          "kind": "cold",
          "x": 604.5,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 550,
          "count": 1,
          "label": "Kitchen 1: cold water",
          "note": "tap, cold",
          "object": "orjx0fdh",
          "need": "sink-cold",
          "wall": "wnwkjpcr",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xpai7254"
            ]
          }
        },
        {
          "id": "smxez37g4aq03",
          "key": "orjx0fdh:sink-hot",
          "kind": "hot",
          "x": 616.5,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 550,
          "count": 1,
          "label": "Kitchen 1: hot water",
          "note": "tap, hot",
          "object": "orjx0fdh",
          "need": "sink-hot",
          "wall": "wnwkjpcr",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xpai7254"
            ]
          }
        },
        {
          "id": "smxez37g4by3v",
          "key": "orjx0fdh:sink-waste",
          "kind": "waste",
          "x": 610.5,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 450,
          "count": 1,
          "label": "Kitchen 1: waste",
          "note": "trap",
          "object": "orjx0fdh",
          "need": "sink-waste",
          "wall": "wnwkjpcr",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x7xz80s2"
            ]
          }
        },
        {
          "id": "smxez37g4cw7a",
          "key": "orjx0fdh:counter-power",
          "kind": "power",
          "x": 604,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 2,
          "label": "Kitchen 1: socket",
          "note": "worktop sockets",
          "object": "orjx0fdh",
          "need": "counter-power",
          "wall": "wnwkjpcr",
          "status": "accepted",
          "made": {
            "point": "pzpl7ar6"
          }
        },
        {
          "id": "smxez37g4dvff",
          "key": "oenlv8u2:dw-power",
          "kind": "power",
          "x": 758,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: socket",
          "note": "beside the dishwasher",
          "object": "oenlv8u2",
          "need": "dw-power",
          "wall": "wnwkjpcr",
          "status": "accepted",
          "made": {
            "point": "pfeduff8"
          }
        },
        {
          "id": "smxez37g4e83e",
          "key": "oenlv8u2:dw-cold",
          "kind": "cold",
          "x": 758,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: cold water",
          "note": "water inlet",
          "object": "oenlv8u2",
          "need": "dw-cold",
          "wall": "wnwkjpcr",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x260r652"
            ]
          }
        },
        {
          "id": "smxez37g4futb",
          "key": "oenlv8u2:dw-waste",
          "kind": "waste",
          "x": 758,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: waste",
          "note": "drain hose connection",
          "object": "oenlv8u2",
          "need": "dw-waste",
          "wall": "wnwkjpcr",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xddxnibk"
            ]
          }
        },
        {
          "id": "smxez37g4gzsl",
          "key": "oogwbmih:hob-power",
          "kind": "power",
          "x": 780,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 600,
          "count": 1,
          "label": "Hob 1: socket",
          "note": "cooker connection (three phase hobs: 5 x 2.5 mm²), behind the hob",
          "object": "oogwbmih",
          "need": "hob-power",
          "wall": "wnwkjpcr",
          "status": "accepted",
          "made": {
            "point": "pmym0rk6"
          }
        },
        {
          "id": "smxez37g4h3wg",
          "key": "odo59t9o:table-power",
          "kind": "power",
          "x": 812.5,
          "y": 204.99999999999997,
          "nx": -1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Dining 1: socket",
          "note": "floor or wall point for the table",
          "object": "odo59t9o",
          "need": "table-power",
          "wall": "w6rrb1o6",
          "status": "accepted",
          "made": {
            "point": "p73rpej3"
          }
        },
        {
          "id": "smxez37g4i7e2",
          "key": "oz19qg8c:rad-flow",
          "kind": "heat",
          "x": 812.5,
          "y": 226,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 2: heating water",
          "note": "radiator flow",
          "object": "oz19qg8c",
          "need": "rad-flow",
          "wall": "w6rrb1o6",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xkqm2bnw"
            ]
          }
        },
        {
          "id": "smxez37g4j7gq",
          "key": "oz19qg8c:rad-return",
          "kind": "heat",
          "x": 812.5,
          "y": 154,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 2: heating water",
          "note": "radiator return",
          "object": "oz19qg8c",
          "need": "rad-return",
          "wall": "w6rrb1o6",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xhhtdxwq"
            ]
          }
        },
        {
          "id": "smxez37g4k50b",
          "key": "o3gxkae1:pendant-point",
          "kind": "light",
          "x": 700,
          "y": 240,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Pendant 1: light",
          "note": "ceiling light point",
          "object": "o3gxkae1",
          "need": "pendant-point",
          "status": "accepted",
          "made": {
            "point": "puxh6eiz"
          }
        },
        {
          "id": "smxez37g4lgyg",
          "key": "o44w71lo:sockets",
          "kind": "power",
          "x": 53,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 2,
          "label": "Nightstand 1: socket",
          "note": "bedside sockets",
          "object": "o44w71lo",
          "need": "sockets",
          "wall": "wg5i8drj",
          "status": "accepted",
          "made": {
            "point": "pbl7gg3q"
          }
        },
        {
          "id": "smxez37g4m8nh",
          "key": "o44w71lo:switch",
          "kind": "switch",
          "x": 53,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Nightstand 1: light switch",
          "note": "light switch within reach of the bed",
          "object": "o44w71lo",
          "need": "switch",
          "wall": "wg5i8drj",
          "status": "accepted",
          "made": {
            "point": "pedxw1vf"
          }
        },
        {
          "id": "smxez37g4nsqd",
          "key": "o44w71lo:usb",
          "kind": "network",
          "x": 53,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Nightstand 1: network outlet",
          "note": "optional data point for a bedside hub",
          "object": "o44w71lo",
          "need": "usb",
          "wall": "wg5i8drj",
          "status": "accepted",
          "made": {
            "point": "pgtu6usy"
          }
        },
        {
          "id": "smxez37g4ou9l",
          "key": "owj79c02:sockets",
          "kind": "power",
          "x": 258,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 2,
          "label": "Nightstand 2: socket",
          "note": "bedside sockets",
          "object": "owj79c02",
          "need": "sockets",
          "wall": "wg5i8drj",
          "status": "accepted",
          "made": {
            "point": "pnu8jz8p"
          }
        },
        {
          "id": "smxez37g4pipe",
          "key": "owj79c02:switch",
          "kind": "switch",
          "x": 258,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Nightstand 2: light switch",
          "note": "light switch within reach of the bed",
          "object": "owj79c02",
          "need": "switch",
          "wall": "wg5i8drj",
          "status": "accepted",
          "made": {
            "point": "p64799if"
          }
        },
        {
          "id": "smxez37g4q12v",
          "key": "owj79c02:usb",
          "kind": "network",
          "x": 258,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Nightstand 2: network outlet",
          "note": "optional data point for a bedside hub",
          "object": "owj79c02",
          "need": "usb",
          "wall": "wg5i8drj",
          "status": "accepted",
          "made": {
            "point": "pso482vo"
          }
        },
        {
          "id": "smxez37g4rfpu",
          "key": "obco2v8f:rad-flow",
          "kind": "heat",
          "x": 27.5,
          "y": 505,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 3: heating water",
          "note": "radiator flow",
          "object": "obco2v8f",
          "need": "rad-flow",
          "wall": "w2rtfcrh",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xwoxu80p"
            ]
          }
        },
        {
          "id": "smxez37g4ss47",
          "key": "obco2v8f:rad-return",
          "kind": "heat",
          "x": 27.5,
          "y": 595,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 3: heating water",
          "note": "radiator return",
          "object": "obco2v8f",
          "need": "rad-return",
          "wall": "w2rtfcrh",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xy0up12h"
            ]
          }
        },
        {
          "id": "smxez37g4trkw",
          "key": "o2vctd9p:bath-cold",
          "kind": "cold",
          "x": 740,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Bath 1: cold water",
          "note": "bath tap, cold",
          "object": "o2vctd9p",
          "need": "bath-cold",
          "wall": "wg5i8drj",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x2m29ed7"
            ]
          }
        },
        {
          "id": "smxez37g4u1sg",
          "key": "o2vctd9p:bath-hot",
          "kind": "hot",
          "x": 750,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Bath 1: hot water",
          "note": "bath tap, hot",
          "object": "o2vctd9p",
          "need": "bath-hot",
          "wall": "wg5i8drj",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x2m29ed7"
            ]
          }
        },
        {
          "id": "smxez37g4va7s",
          "key": "o2vctd9p:bath-waste",
          "kind": "waste",
          "x": 745,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 120,
          "count": 1,
          "label": "Bath 1: waste",
          "note": "waste and overflow",
          "object": "o2vctd9p",
          "need": "bath-waste",
          "wall": "wg5i8drj",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xx9o1bo5"
            ]
          }
        },
        {
          "id": "smxez37g4w6ba",
          "key": "otila8by:wm-power",
          "kind": "power",
          "x": 812.5,
          "y": 528,
          "nx": -1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Washing 1: socket",
          "note": "beside the washing machine",
          "object": "otila8by",
          "need": "wm-power",
          "wall": "w6rrb1o6",
          "status": "accepted",
          "made": {
            "point": "p6h8artm"
          }
        },
        {
          "id": "smxez37g4xedw",
          "key": "otila8by:wm-cold",
          "kind": "cold",
          "x": 812.5,
          "y": 528,
          "nx": -1,
          "ny": 0,
          "heightMm": 600,
          "count": 1,
          "label": "Washing 1: cold water",
          "note": "water inlet tap",
          "object": "otila8by",
          "need": "wm-cold",
          "wall": "w6rrb1o6",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xbqexo43"
            ]
          }
        },
        {
          "id": "smxez37g4y5qx",
          "key": "otila8by:wm-waste",
          "kind": "waste",
          "x": 812.5,
          "y": 528,
          "nx": -1,
          "ny": 0,
          "heightMm": 600,
          "count": 1,
          "label": "Washing 1: waste",
          "note": "standpipe / drain",
          "object": "otila8by",
          "need": "wm-waste",
          "wall": "w6rrb1o6",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xg4ueawh"
            ]
          }
        },
        {
          "id": "smxez37g4z77e",
          "key": "or01z31p:wb-cold",
          "kind": "cold",
          "x": 656,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 550,
          "count": 1,
          "label": "Wash 1: cold water",
          "note": "basin tap, cold",
          "object": "or01z31p",
          "need": "wb-cold",
          "wall": "wini3r6t",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x4ylcngc"
            ]
          }
        },
        {
          "id": "smxez37g410hma",
          "key": "or01z31p:wb-hot",
          "kind": "hot",
          "x": 644,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 550,
          "count": 1,
          "label": "Wash 1: hot water",
          "note": "basin tap, hot",
          "object": "or01z31p",
          "need": "wb-hot",
          "wall": "wini3r6t",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x4ylcngc"
            ]
          }
        },
        {
          "id": "smxez37g4115r7",
          "key": "or01z31p:wb-waste",
          "kind": "waste",
          "x": 650,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 500,
          "count": 1,
          "label": "Wash 1: waste",
          "note": "trap",
          "object": "or01z31p",
          "need": "wb-waste",
          "wall": "wini3r6t",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x50hnhmw"
            ]
          }
        },
        {
          "id": "smxez37g412kml",
          "key": "or01z31p:wb-power",
          "kind": "power",
          "x": 595,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Wash 1: socket",
          "note": "shaver / hair dryer socket (not within 0.6 m of the basin)",
          "object": "or01z31p",
          "need": "wb-power",
          "wall": "wini3r6t",
          "status": "accepted",
          "made": {
            "point": "pyy3v6hi"
          }
        },
        {
          "id": "smxez37g4138ew",
          "key": "or01z31p:wb-light",
          "kind": "light",
          "x": 650,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1900,
          "count": 1,
          "label": "Wash 1: light",
          "note": "mirror light",
          "object": "or01z31p",
          "need": "wb-light",
          "wall": "wini3r6t",
          "status": "accepted",
          "made": {
            "point": "pj6bfawn"
          }
        },
        {
          "id": "smxez37g414ww7",
          "key": "o5zgxetk:wc-cold",
          "kind": "cold",
          "x": 719,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 250,
          "count": 1,
          "label": "WC 1: cold water",
          "note": "angle valve for the cistern",
          "object": "o5zgxetk",
          "need": "wc-cold",
          "wall": "wini3r6t",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x0zrz0ms"
            ]
          }
        },
        {
          "id": "smxez37g415o3y",
          "key": "o5zgxetk:wc-waste",
          "kind": "waste",
          "x": 719,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 180,
          "count": 1,
          "label": "WC 1: waste",
          "note": "110 mm outlet to the wall or floor",
          "object": "o5zgxetk",
          "need": "wc-waste",
          "wall": "wini3r6t",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x5r0iojm"
            ]
          }
        },
        {
          "id": "smxez37g416uob",
          "key": "orj3s72n:tow-flow",
          "kind": "heat",
          "x": 812.5,
          "y": 585,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Towel 1: heating water",
          "note": "towel radiator flow",
          "object": "orj3s72n",
          "need": "tow-flow",
          "wall": "w6rrb1o6",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xbnh2thu"
            ]
          }
        },
        {
          "id": "smxez37g417si7",
          "key": "orj3s72n:tow-return",
          "kind": "heat",
          "x": 812.5,
          "y": 545,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Towel 1: heating water",
          "note": "towel radiator return",
          "object": "orj3s72n",
          "need": "tow-return",
          "wall": "w6rrb1o6",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xg17toff"
            ]
          }
        },
        {
          "id": "smxez37g4185s5",
          "key": "o4lsimxs:rad-flow",
          "kind": "heat",
          "x": 405,
          "y": 473,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 4: heating water",
          "note": "radiator flow",
          "object": "o4lsimxs",
          "need": "rad-flow",
          "wall": "w5nv1l40",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x8oovn4k"
            ]
          }
        },
        {
          "id": "smxez37g419kal",
          "key": "o4lsimxs:rad-return",
          "kind": "heat",
          "x": 405,
          "y": 514,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 4: heating water",
          "note": "radiator return",
          "object": "o4lsimxs",
          "need": "rad-return",
          "wall": "w5nv1l40",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xmqkkk48"
            ]
          }
        },
        {
          "id": "smxez37g41ah0k",
          "key": "oilu5508:dh-power",
          "kind": "power",
          "x": 562.5,
          "y": 475,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "District 1: socket",
          "note": "controller and meter supply",
          "object": "oilu5508",
          "need": "dh-power",
          "status": "accepted",
          "made": {
            "point": "p3um9kee"
          }
        },
        {
          "id": "smxez37g41bi0s",
          "key": "oilu5508:dh-flow",
          "kind": "heat",
          "x": 405,
          "y": 465,
          "nx": 1,
          "ny": 0,
          "heightMm": 0,
          "count": 1,
          "label": "District 1: heating water",
          "note": "heating flow",
          "object": "oilu5508",
          "need": "dh-flow",
          "wall": "w5nv1l40",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xkrv1smn"
            ]
          }
        },
        {
          "id": "smxez37g41cz0v",
          "key": "oilu5508:dh-return",
          "kind": "heat",
          "x": 405,
          "y": 480,
          "nx": 1,
          "ny": 0,
          "heightMm": 0,
          "count": 1,
          "label": "District 1: heating water",
          "note": "heating return",
          "object": "oilu5508",
          "need": "dh-return",
          "wall": "w5nv1l40",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xzatsib4"
            ]
          }
        },
        {
          "id": "smxez37g41dqrj",
          "key": "ob0vsd5m:wh-cold",
          "kind": "cold",
          "x": 585,
          "y": 477,
          "nx": 1,
          "ny": 0,
          "heightMm": 120,
          "count": 1,
          "label": "Water 1: cold water",
          "note": "cold in, with safety group",
          "object": "ob0vsd5m",
          "need": "wh-cold",
          "wall": "wgjgwefh",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xff56nrl"
            ]
          }
        },
        {
          "id": "smxez37g41ey7l",
          "key": "ob0vsd5m:wh-hot",
          "kind": "hot",
          "x": 585,
          "y": 459,
          "nx": 1,
          "ny": 0,
          "heightMm": 120,
          "count": 1,
          "label": "Water 1: hot water",
          "note": "hot out",
          "object": "ob0vsd5m",
          "need": "wh-hot",
          "wall": "wgjgwefh",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xff56nrl"
            ]
          }
        },
        {
          "id": "smxez37g41frdj",
          "key": "ob0vsd5m:wh-power",
          "kind": "power",
          "x": 585,
          "y": 468,
          "nx": 1,
          "ny": 0,
          "heightMm": 400,
          "count": 1,
          "label": "Water 1: socket",
          "note": "heater supply",
          "object": "ob0vsd5m",
          "need": "wh-power",
          "wall": "wgjgwefh",
          "status": "accepted",
          "made": {
            "point": "p13e5org"
          }
        },
        {
          "id": "smxez37g41gtmv",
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
            "point": "prpzqre5"
          }
        },
        {
          "id": "smxez37g41h7il",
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
            "point": "p66woukm"
          }
        },
        {
          "id": "smxez37g41ifu8",
          "key": "room:r20,20|20,360|400,360|500,20|500,360:switch:ott0wgxw",
          "kind": "switch",
          "x": 395,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Living room: light switch",
          "note": "at the door, on the latch side",
          "wall": "wg5i8drj",
          "status": "accepted",
          "made": {
            "point": "p2xpprj2"
          }
        },
        {
          "id": "smxez37g51jtev",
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
          "wall": "wnwkjpcr",
          "status": "accepted",
          "made": {
            "point": "pxofwv79"
          }
        },
        {
          "id": "smxez37g51kk0i",
          "key": "room:r500,20|500,360|580,360|820,20|820,360:switch:os0i22p7",
          "kind": "switch",
          "x": 595,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Kitchen: light switch",
          "note": "at the door, on the latch side",
          "wall": "wg5i8drj",
          "status": "accepted",
          "made": {
            "point": "p5i2haeg"
          }
        },
        {
          "id": "smxez37g51lohj",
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
          "wall": "w6rrb1o6",
          "status": "accepted",
          "made": {
            "point": "po5iop3x"
          }
        },
        {
          "id": "smxez37g51mfs4",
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
            "point": "py42ad5v"
          }
        },
        {
          "id": "smxez37g51nqbk",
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
            "point": "p5b1htrd"
          }
        },
        {
          "id": "smxez37g51ojcu",
          "key": "room:r20,360|20,680|400,360|400,680:switch:ol7s4rwz",
          "kind": "switch",
          "x": 395,
          "y": 625,
          "nx": -1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Bedroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "w5nv1l40",
          "status": "accepted",
          "made": {
            "point": "p6g31g9w"
          }
        },
        {
          "id": "smxez37g51pp8v",
          "key": "room:r20,360|20,680|400,360|400,680:switch:ott0wgxw",
          "kind": "switch",
          "x": 395,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Bedroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "wg5i8drj",
          "status": "accepted",
          "made": {
            "point": "p433wuj1"
          }
        },
        {
          "id": "smxez37g51qf44",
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
          "wall": "wini3r6t",
          "status": "accepted",
          "made": {
            "point": "pk0h5d6x"
          }
        },
        {
          "id": "smxez37g51raxx",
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
          "wall": "w2rtfcrh",
          "status": "accepted",
          "made": {
            "point": "p2au7khl"
          }
        },
        {
          "id": "smxez37g51s58z",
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
            "point": "p4lwte7f"
          }
        },
        {
          "id": "smxez37g51t92y",
          "key": "room:r400,360|400,680|500,360|580,360|580,680:switch:onowyuxc",
          "kind": "switch",
          "x": 550,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "wini3r6t",
          "status": "accepted",
          "made": {
            "point": "ps37nq2p"
          }
        },
        {
          "id": "smxez37g51uxj7",
          "key": "room:r400,360|400,680|500,360|580,360|580,680:switch:ol7s4rwz",
          "kind": "switch",
          "x": 405,
          "y": 625,
          "nx": 1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "w5nv1l40",
          "status": "accepted",
          "made": {
            "point": "piggq6kp"
          }
        },
        {
          "id": "smxez37g51vxop",
          "key": "room:r400,360|400,680|500,360|580,360|580,680:switch:of560s7y",
          "kind": "switch",
          "x": 575,
          "y": 520,
          "nx": -1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "wgjgwefh",
          "status": "accepted",
          "made": {
            "point": "pwqatwzd"
          }
        },
        {
          "id": "smxez37g51wrnb",
          "key": "room:r580,360|580,680|820,360|820,680:switch:of560s7y",
          "kind": "switch",
          "x": 585,
          "y": 520,
          "nx": 1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Bathroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "wgjgwefh",
          "status": "accepted",
          "made": {
            "point": "p8636jag"
          }
        },
        {
          "id": "smxez37g51xrn9",
          "key": "room:r580,360|580,680|820,360|820,680:switch:os0i22p7",
          "kind": "switch",
          "x": 595,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Bathroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "wg5i8drj",
          "status": "accepted",
          "made": {
            "point": "pozlel68"
          }
        }
      ]
    }
  ],
  "plumbingPanels": [
    {
      "id": "wpy7hnobe",
      "name": "Water panel",
      "code": "WP1",
      "floor": "3rd floor",
      "room": "Hall",
      "devices": [
        {
          "id": "d0cgd6sb",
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
            "pipe": "pp2pmxq0f"
          },
          "rot": 180
        },
        {
          "id": "d482pujr",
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
            "pipe": "pphgt2dap"
          },
          "rot": 180
        },
        {
          "id": "dmd6f93a",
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
            "pipe": "pprh6rat1"
          },
          "rot": 180
        },
        {
          "id": "dacf0ikn",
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
            "pipe": "ppsc7ob4k"
          },
          "rot": 180
        },
        {
          "id": "dkz17uxr",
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
            "pipe": "ppcx7yr7n"
          },
          "rot": 180
        },
        {
          "id": "dgcyktip",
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
            "pipe": "pp41q8xan"
          },
          "rot": 180
        },
        {
          "id": "dtfo3xwa",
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
            "pipe": "ppcfxsgb3"
          },
          "rot": 180
        },
        {
          "id": "dcspq1tk",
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
          "id": "dwqtxt4o",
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
          "id": "d7qqiupk",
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
          "id": "d1ohvxje",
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
          "id": "d6sdcwyh",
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
          "id": "d54m8n8p",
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
          "id": "dsbv5rw1",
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
          "id": "d7g6a874",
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
          "id": "dqwph33e",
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
          "id": "dztn43xr",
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
          "id": "dwnqhoom",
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
          "id": "d59exlpf",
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
          "id": "djqfxrrt",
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
          "id": "d376fuhh",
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
          "id": "d35gt43i",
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
          "id": "dnjqirqq",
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
          "id": "d3trbvcp",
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
          "id": "dfv3byhu",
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
          "id": "da8nn2eg",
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
          "id": "dx05vggy",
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
          "id": "dajmtoxs",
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
          "id": "d4hhta0a",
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
          "id": "doz2e1na",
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
          "id": "dd3nf3d1",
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
          "id": "db9j6guw",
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
          "id": "d2s7mgwh",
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
          "id": "d77c08ob",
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
          "id": "dugi5muo",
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
          "id": "dk1gpe6f",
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
          "id": "wq7vktq9m",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d7qqiupk",
            "port": "a"
          },
          "to": {
            "device": "dwqtxt4o",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqumnynys",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d7qqiupk",
            "port": "b"
          },
          "to": {
            "device": "d1ohvxje",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wq8v183xy",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d6sdcwyh",
            "port": "a"
          },
          "to": {
            "device": "d1ohvxje",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqhu8w7p5",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d54m8n8p",
            "port": "a"
          },
          "to": {
            "device": "d6sdcwyh",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqqej9pe5",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dsbv5rw1",
            "port": "a"
          },
          "to": {
            "device": "d54m8n8p",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqr6kzzi9",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dsbv5rw1",
            "port": "b"
          },
          "to": {
            "device": "d7g6a874",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wql77zjwk",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dqwph33e",
            "port": "a"
          },
          "to": {
            "device": "d7g6a874",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq45v9fa7",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dqwph33e",
            "port": "b"
          },
          "to": {
            "device": "dztn43xr",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wqa0dla7i",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dwnqhoom",
            "port": "a"
          },
          "to": {
            "device": "dztn43xr",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqxx1bid2",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dwnqhoom",
            "port": "b"
          },
          "to": {
            "device": "d59exlpf",
            "port": "in"
          },
          "rigid": true
        },
        {
          "id": "wqyq41onn",
          "service": "cold",
          "material": "copper",
          "dn": 35,
          "from": {
            "device": "dcspq1tk",
            "port": "out"
          },
          "to": {
            "device": "dfv3byhu",
            "port": "a"
          }
        },
        {
          "id": "wqzzgpu0s",
          "service": "cold",
          "material": "pex-al",
          "dn": 25,
          "from": {
            "device": "da8nn2eg",
            "port": "a"
          },
          "to": {
            "device": "d0cgd6sb",
            "port": "p"
          }
        },
        {
          "id": "wqm9s8lm6",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d376fuhh",
            "port": "in"
          },
          "to": {
            "device": "djqfxrrt",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqzn4e2w9",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "dx05vggy",
            "port": "a"
          },
          "to": {
            "device": "d482pujr",
            "port": "p"
          }
        },
        {
          "id": "wqcya6dru",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "dajmtoxs",
            "port": "a"
          },
          "to": {
            "device": "dmd6f93a",
            "port": "p"
          }
        },
        {
          "id": "wqq58cwin",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d4hhta0a",
            "port": "a"
          },
          "to": {
            "device": "doz2e1na",
            "port": "a"
          }
        },
        {
          "id": "wqzwibinw",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dd3nf3d1",
            "port": "a"
          },
          "to": {
            "device": "db9j6guw",
            "port": "a"
          }
        },
        {
          "id": "wq2xqmsut",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d2s7mgwh",
            "port": "a"
          },
          "to": {
            "device": "dacf0ikn",
            "port": "p"
          }
        },
        {
          "id": "wqey0ecjo",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d77c08ob",
            "port": "a"
          },
          "to": {
            "device": "dgcyktip",
            "port": "p"
          }
        },
        {
          "id": "wqva5hfas",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dugi5muo",
            "port": "a"
          },
          "to": {
            "device": "dkz17uxr",
            "port": "p"
          }
        },
        {
          "id": "wqotooogh",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dk1gpe6f",
            "port": "a"
          },
          "to": {
            "device": "dtfo3xwa",
            "port": "p"
          }
        },
        {
          "id": "wqsw1z8p1",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dwqtxt4o",
            "port": "a"
          },
          "to": {
            "device": "dfv3byhu",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqsk16kf5",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d59exlpf",
            "port": "o1"
          },
          "to": {
            "device": "da8nn2eg",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqoo7b6ai",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d376fuhh",
            "port": "o1"
          },
          "to": {
            "device": "dx05vggy",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqhz21atd",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d376fuhh",
            "port": "o2"
          },
          "to": {
            "device": "dajmtoxs",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq1lqewnh",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3trbvcp",
            "port": "flow"
          },
          "to": {
            "device": "d4hhta0a",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq9220t3s",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d35gt43i",
            "port": "in"
          },
          "to": {
            "device": "doz2e1na",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq4gxpg3z",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3trbvcp",
            "port": "return"
          },
          "to": {
            "device": "dd3nf3d1",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqbva0t06",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dnjqirqq",
            "port": "in"
          },
          "to": {
            "device": "db9j6guw",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq3rk6q31",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d35gt43i",
            "port": "o1"
          },
          "to": {
            "device": "d2s7mgwh",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqrdmbsyp",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d35gt43i",
            "port": "o2"
          },
          "to": {
            "device": "d77c08ob",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqf291x56",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dnjqirqq",
            "port": "o1"
          },
          "to": {
            "device": "dugi5muo",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq1d9u7t1",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dnjqirqq",
            "port": "o2"
          },
          "to": {
            "device": "dk1gpe6f",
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
