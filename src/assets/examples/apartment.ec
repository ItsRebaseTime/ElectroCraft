{
  "format": "homecraft",
  "version": 2,
  "name": "Apartment",
  "author": "HomeCraft examples",
  "revision": "A",
  "created": "2026-12-08T18:07:03.157Z",
  "modified": "2026-12-08T18:07:03.887Z",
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
      "id": "plioiun8",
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
          "id": "iceku2kf",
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
            "circuit": "c1lmogvf"
          }
        },
        {
          "id": "ipq2f3zx",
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
            "circuit": "c43bkgx1"
          }
        },
        {
          "id": "iejtzhev",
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
            "circuit": "c97kflkx"
          }
        },
        {
          "id": "i0cvlvzb",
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
            "circuit": "co2c6208"
          }
        },
        {
          "id": "i155poe7",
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
            "circuit": "cpsx2m0s"
          }
        },
        {
          "id": "igfvqhdt",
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
            "circuit": "cynr6w81"
          }
        },
        {
          "id": "i91u9967",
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
            "circuit": "c8ixp23n"
          }
        },
        {
          "id": "iv0gt5p4",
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
            "circuit": "cy9fbp7r"
          }
        },
        {
          "id": "igayu14f",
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
            "circuit": "ckqiz8wd"
          }
        },
        {
          "id": "iybin9xh",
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
            "circuit": "cuqxiohf"
          }
        },
        {
          "id": "iybp6y4r",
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
            "circuit": "cvv0x9f8"
          }
        },
        {
          "id": "iimdoer2",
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
            "circuit": "cr8pfkpf"
          }
        },
        {
          "id": "iu4lpcc1",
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
            "circuit": "c5mirhn8"
          }
        },
        {
          "id": "i3qa1mqm",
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
            "circuit": "c2z2ljra"
          }
        },
        {
          "id": "ireg7tml",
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
            "circuit": "cp3bzhrn"
          }
        },
        {
          "id": "i8jgkr7l",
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
            "circuit": "plumb:dhagtaun"
          }
        },
        {
          "id": "ibpwi8m1",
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
          "id": "idfqaxu0",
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
          "id": "ip0huei0",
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
          "id": "izg4sbfe",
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
          "id": "i2wj96j3",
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
          "id": "iob7qsf2",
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
          "id": "icpjovok",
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
          "id": "isxk2sqy",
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
          "id": "iljp1xh6",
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
          "id": "ic4illnm",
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
          "id": "irsle2kg",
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
          "id": "i3gf5a22",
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
          "id": "infmcbna",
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
          "id": "izydp6ws",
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
          "id": "irl4pw4t",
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
          "id": "ib25dpg6",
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
          "id": "ivq1mhb1",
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
          "id": "id7v8sqb",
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
          "id": "i8pvw0r9",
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
          "id": "i7tirz0d",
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
          "id": "iq5otn8u",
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
          "id": "i1lb5u44",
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
          "id": "wqg750oh",
          "from": {
            "item": "ibpwi8m1",
            "terminal": "L1"
          },
          "to": {
            "item": "idfqaxu0",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wf43bxfs",
          "from": {
            "item": "ibpwi8m1",
            "terminal": "L2"
          },
          "to": {
            "item": "idfqaxu0",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w4mkh6ww",
          "from": {
            "item": "ibpwi8m1",
            "terminal": "L3"
          },
          "to": {
            "item": "idfqaxu0",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wfpof0t1",
          "from": {
            "item": "ibpwi8m1",
            "terminal": "N"
          },
          "to": {
            "item": "idfqaxu0",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w5hp87mp",
          "from": {
            "item": "ibpwi8m1",
            "terminal": "PE"
          },
          "to": {
            "item": "izg4sbfe",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wwkdsi19",
          "from": {
            "item": "idfqaxu0",
            "terminal": "B0"
          },
          "to": {
            "item": "i2wj96j3",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wf3xqd99",
          "from": {
            "item": "idfqaxu0",
            "terminal": "B1"
          },
          "to": {
            "item": "i2wj96j3",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wb7ubbuv",
          "from": {
            "item": "idfqaxu0",
            "terminal": "B2"
          },
          "to": {
            "item": "i2wj96j3",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wn4p24ii",
          "from": {
            "item": "idfqaxu0",
            "terminal": "B3"
          },
          "to": {
            "item": "i2wj96j3",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wmpm7x9i",
          "from": {
            "item": "i2wj96j3",
            "terminal": "B3"
          },
          "to": {
            "item": "ip0huei0",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wyhemigs",
          "from": {
            "item": "i2wj96j3",
            "terminal": "B0"
          },
          "to": {
            "item": "iob7qsf2",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w6ja43h9",
          "from": {
            "item": "iob7qsf2",
            "terminal": "B0"
          },
          "to": {
            "item": "iceku2kf",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wcundc6m",
          "from": {
            "item": "ip0huei0",
            "terminal": "B1"
          },
          "to": {
            "item": "iceku2kf",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wfx57c0o",
          "from": {
            "item": "izg4sbfe",
            "terminal": "B1"
          },
          "to": {
            "item": "iceku2kf",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wbariuyk",
          "from": {
            "item": "i2wj96j3",
            "terminal": "B1"
          },
          "to": {
            "item": "icpjovok",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w4zobz4z",
          "from": {
            "item": "icpjovok",
            "terminal": "B0"
          },
          "to": {
            "item": "ipq2f3zx",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wgs9lu6x",
          "from": {
            "item": "ip0huei0",
            "terminal": "B2"
          },
          "to": {
            "item": "ipq2f3zx",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "ww2bm6z6",
          "from": {
            "item": "izg4sbfe",
            "terminal": "B2"
          },
          "to": {
            "item": "ipq2f3zx",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wve5i6if",
          "from": {
            "item": "i2wj96j3",
            "terminal": "B2"
          },
          "to": {
            "item": "isxk2sqy",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w41mclj6",
          "from": {
            "item": "isxk2sqy",
            "terminal": "B0"
          },
          "to": {
            "item": "iejtzhev",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wqe3x3te",
          "from": {
            "item": "ip0huei0",
            "terminal": "B3"
          },
          "to": {
            "item": "iejtzhev",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wm9tpanw",
          "from": {
            "item": "izg4sbfe",
            "terminal": "B3"
          },
          "to": {
            "item": "iejtzhev",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wyuh7als",
          "from": {
            "item": "i2wj96j3",
            "terminal": "B0"
          },
          "to": {
            "item": "iljp1xh6",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wjsl96up",
          "from": {
            "item": "iljp1xh6",
            "terminal": "B0"
          },
          "to": {
            "item": "i0cvlvzb",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "whk2vyld",
          "from": {
            "item": "ip0huei0",
            "terminal": "B4"
          },
          "to": {
            "item": "i0cvlvzb",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w5sarpyt",
          "from": {
            "item": "izg4sbfe",
            "terminal": "B4"
          },
          "to": {
            "item": "i0cvlvzb",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "ww4bldgg",
          "from": {
            "item": "i2wj96j3",
            "terminal": "B1"
          },
          "to": {
            "item": "ic4illnm",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wd5bi94r",
          "from": {
            "item": "ic4illnm",
            "terminal": "B0"
          },
          "to": {
            "item": "i155poe7",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w77hyvix",
          "from": {
            "item": "ip0huei0",
            "terminal": "B5"
          },
          "to": {
            "item": "i155poe7",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wlgqj2km",
          "from": {
            "item": "izg4sbfe",
            "terminal": "B5"
          },
          "to": {
            "item": "i155poe7",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wmbw46p0",
          "from": {
            "item": "i2wj96j3",
            "terminal": "B2"
          },
          "to": {
            "item": "irsle2kg",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w9ihrxwn",
          "from": {
            "item": "irsle2kg",
            "terminal": "B0"
          },
          "to": {
            "item": "igfvqhdt",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wug26zf5",
          "from": {
            "item": "ip0huei0",
            "terminal": "B6"
          },
          "to": {
            "item": "igfvqhdt",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w0l9pswq",
          "from": {
            "item": "izg4sbfe",
            "terminal": "B6"
          },
          "to": {
            "item": "igfvqhdt",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w166l1tr",
          "from": {
            "item": "i2wj96j3",
            "terminal": "B0"
          },
          "to": {
            "item": "i3gf5a22",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wzz1dkxy",
          "from": {
            "item": "i3gf5a22",
            "terminal": "B0"
          },
          "to": {
            "item": "i91u9967",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w2k5honw",
          "from": {
            "item": "ip0huei0",
            "terminal": "B7"
          },
          "to": {
            "item": "i91u9967",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wuk78xyb",
          "from": {
            "item": "izg4sbfe",
            "terminal": "B7"
          },
          "to": {
            "item": "i91u9967",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w5fysy1s",
          "from": {
            "item": "i2wj96j3",
            "terminal": "B1"
          },
          "to": {
            "item": "infmcbna",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wmyoet22",
          "from": {
            "item": "infmcbna",
            "terminal": "B0"
          },
          "to": {
            "item": "iv0gt5p4",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wu486hju",
          "from": {
            "item": "ip0huei0",
            "terminal": "B8"
          },
          "to": {
            "item": "iv0gt5p4",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wwx44gig",
          "from": {
            "item": "izg4sbfe",
            "terminal": "B8"
          },
          "to": {
            "item": "iv0gt5p4",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wjn8z434",
          "from": {
            "item": "idfqaxu0",
            "terminal": "B0"
          },
          "to": {
            "item": "izydp6ws",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wtnhmbnx",
          "from": {
            "item": "idfqaxu0",
            "terminal": "B1"
          },
          "to": {
            "item": "izydp6ws",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w9gu307g",
          "from": {
            "item": "idfqaxu0",
            "terminal": "B2"
          },
          "to": {
            "item": "izydp6ws",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wfkiuby8",
          "from": {
            "item": "idfqaxu0",
            "terminal": "B3"
          },
          "to": {
            "item": "izydp6ws",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w6ba60t2",
          "from": {
            "item": "izydp6ws",
            "terminal": "B3"
          },
          "to": {
            "item": "ip0huei0",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wp4axj4j",
          "from": {
            "item": "izydp6ws",
            "terminal": "B2"
          },
          "to": {
            "item": "irl4pw4t",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wlif8xxl",
          "from": {
            "item": "irl4pw4t",
            "terminal": "B0"
          },
          "to": {
            "item": "igayu14f",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wir2rwn2",
          "from": {
            "item": "ip0huei0",
            "terminal": "B9"
          },
          "to": {
            "item": "igayu14f",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wgii640i",
          "from": {
            "item": "izg4sbfe",
            "terminal": "B9"
          },
          "to": {
            "item": "igayu14f",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wudtjnzu",
          "from": {
            "item": "izydp6ws",
            "terminal": "B0"
          },
          "to": {
            "item": "ib25dpg6",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wi92ugqu",
          "from": {
            "item": "ib25dpg6",
            "terminal": "B0"
          },
          "to": {
            "item": "iybin9xh",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wgnnnrr5",
          "from": {
            "item": "ip0huei0",
            "terminal": "B10"
          },
          "to": {
            "item": "iybin9xh",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wyoj1t0a",
          "from": {
            "item": "izg4sbfe",
            "terminal": "B10"
          },
          "to": {
            "item": "iybin9xh",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wwelvnrj",
          "from": {
            "item": "izydp6ws",
            "terminal": "B1"
          },
          "to": {
            "item": "ivq1mhb1",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wv07a5k3",
          "from": {
            "item": "ivq1mhb1",
            "terminal": "B0"
          },
          "to": {
            "item": "iybp6y4r",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "ws5chvoy",
          "from": {
            "item": "ip0huei0",
            "terminal": "B11"
          },
          "to": {
            "item": "iybp6y4r",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w8aozisy",
          "from": {
            "item": "izg4sbfe",
            "terminal": "B11"
          },
          "to": {
            "item": "iybp6y4r",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wc7k6bse",
          "from": {
            "item": "izydp6ws",
            "terminal": "B2"
          },
          "to": {
            "item": "id7v8sqb",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w2ukvm0o",
          "from": {
            "item": "id7v8sqb",
            "terminal": "B0"
          },
          "to": {
            "item": "iimdoer2",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wi7o11qs",
          "from": {
            "item": "ip0huei0",
            "terminal": "B12"
          },
          "to": {
            "item": "iimdoer2",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wpov3n3i",
          "from": {
            "item": "izg4sbfe",
            "terminal": "B12"
          },
          "to": {
            "item": "iimdoer2",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w44lxpf6",
          "from": {
            "item": "izydp6ws",
            "terminal": "B0"
          },
          "to": {
            "item": "i8pvw0r9",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w8d6sj0b",
          "from": {
            "item": "i8pvw0r9",
            "terminal": "B0"
          },
          "to": {
            "item": "iu4lpcc1",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wmqihc1f",
          "from": {
            "item": "ip0huei0",
            "terminal": "B13"
          },
          "to": {
            "item": "iu4lpcc1",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w1iciddd",
          "from": {
            "item": "izg4sbfe",
            "terminal": "B13"
          },
          "to": {
            "item": "iu4lpcc1",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w99gd52w",
          "from": {
            "item": "izydp6ws",
            "terminal": "B1"
          },
          "to": {
            "item": "i7tirz0d",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wrnzz88c",
          "from": {
            "item": "i7tirz0d",
            "terminal": "B0"
          },
          "to": {
            "item": "i3qa1mqm",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wrikahha",
          "from": {
            "item": "ip0huei0",
            "terminal": "B14"
          },
          "to": {
            "item": "i3qa1mqm",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wr26rnir",
          "from": {
            "item": "izg4sbfe",
            "terminal": "B14"
          },
          "to": {
            "item": "i3qa1mqm",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w9o5u6bc",
          "from": {
            "item": "izydp6ws",
            "terminal": "B2"
          },
          "to": {
            "item": "iq5otn8u",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wjcpfpes",
          "from": {
            "item": "iq5otn8u",
            "terminal": "B0"
          },
          "to": {
            "item": "ireg7tml",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wq0ihyqd",
          "from": {
            "item": "ip0huei0",
            "terminal": "B15"
          },
          "to": {
            "item": "ireg7tml",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wpic0b8f",
          "from": {
            "item": "izg4sbfe",
            "terminal": "B15"
          },
          "to": {
            "item": "ireg7tml",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wlzrkefd",
          "from": {
            "item": "izydp6ws",
            "terminal": "B0"
          },
          "to": {
            "item": "i1lb5u44",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w60sytyr",
          "from": {
            "item": "i1lb5u44",
            "terminal": "B0"
          },
          "to": {
            "item": "i8jgkr7l",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wgi50gc1",
          "from": {
            "item": "ip0huei0",
            "terminal": "B16"
          },
          "to": {
            "item": "i8jgkr7l",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wpfofs5c",
          "from": {
            "item": "izg4sbfe",
            "terminal": "B16"
          },
          "to": {
            "item": "i8jgkr7l",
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
      "id": "pivm4fe5",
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
          "id": "i3hm93p4",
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
          "id": "ijiuzbjg",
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
            "circuit": "caz3agex",
            "point": "ps3de3iy",
            "port": 0
          }
        },
        {
          "id": "inb4k02d",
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
            "circuit": "caz3agex",
            "point": "p44zu4wv",
            "port": 0
          }
        },
        {
          "id": "icl5pcgh",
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
            "circuit": "caz3agex",
            "point": "pr848c4l",
            "port": 0
          }
        },
        {
          "id": "i42jlvor",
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
            "circuit": "clgqnkn4",
            "point": "pbuq4lsy",
            "port": 0
          }
        }
      ],
      "wires": [
        {
          "id": "wi8kyjml",
          "from": {
            "item": "ijiuzbjg",
            "terminal": "port"
          },
          "to": {
            "item": "i3hm93p4",
            "terminal": "P0_0"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ1"
        },
        {
          "id": "w3atcvmw",
          "from": {
            "item": "inb4k02d",
            "terminal": "port"
          },
          "to": {
            "item": "i3hm93p4",
            "terminal": "P0_1"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ2"
        },
        {
          "id": "wnnlc61l",
          "from": {
            "item": "icl5pcgh",
            "terminal": "port"
          },
          "to": {
            "item": "i3hm93p4",
            "terminal": "P0_2"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ3"
        },
        {
          "id": "wi9s196f",
          "from": {
            "item": "i42jlvor",
            "terminal": "port"
          },
          "to": {
            "item": "i3hm93p4",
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
      "id": "f1rgpcwy",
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
          "id": "pns5pepv",
          "kind": "socket",
          "x": 450,
          "y": 28,
          "label": "S1",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "oppxfxz3",
            "need": "sockets"
          },
          "note": "beside the sofa"
        },
        {
          "id": "ppfxmuif",
          "kind": "socket",
          "x": 150,
          "y": 355,
          "label": "S2",
          "layer": "walls",
          "count": 3,
          "watts": 150,
          "heightMm": 1000,
          "source": {
            "object": "od9rnd2c",
            "need": "tv-power"
          },
          "note": "behind the TV"
        },
        {
          "id": "ps3de3iy",
          "kind": "network",
          "x": 165,
          "y": 355,
          "label": "RJ1",
          "layer": "walls",
          "heightMm": 1000,
          "source": {
            "object": "od9rnd2c",
            "need": "tv-net"
          },
          "note": "TV / media network"
        },
        {
          "id": "pbuq4lsy",
          "kind": "tv",
          "x": 135,
          "y": 355,
          "label": "TV1",
          "layer": "walls",
          "heightMm": 1000,
          "source": {
            "object": "od9rnd2c",
            "need": "tv-coax"
          },
          "note": "aerial"
        },
        {
          "id": "p3s88hnp",
          "kind": "socket",
          "x": 90,
          "y": 355,
          "label": "S3",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "od9rnd2c",
            "need": "unit-power"
          },
          "note": "for the media devices in the unit"
        },
        {
          "id": "prxeq7v9",
          "kind": "socket",
          "x": 28,
          "y": 330,
          "label": "S4",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "o5p5qviu",
            "need": "lamp-power"
          },
          "note": "beside the lamp"
        },
        {
          "id": "pawkfysd",
          "kind": "socket",
          "x": 555,
          "y": 28,
          "label": "S5",
          "layer": "walls",
          "watts": 150,
          "heightMm": 400,
          "source": {
            "object": "o4x50fpv",
            "need": "fridge-power"
          },
          "note": "fridge socket (never switched off)"
        },
        {
          "id": "pamlj1qs",
          "kind": "socket",
          "x": 604,
          "y": 28,
          "label": "S6",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 1100,
          "source": {
            "object": "o3bffefu",
            "need": "counter-power"
          },
          "note": "worktop sockets"
        },
        {
          "id": "pg3fqtdq",
          "kind": "socket",
          "x": 758,
          "y": 28,
          "label": "S7",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "o4vnmlit",
            "need": "dw-power"
          },
          "note": "beside the dishwasher"
        },
        {
          "id": "pkgr51c2",
          "kind": "socket",
          "x": 780,
          "y": 28,
          "label": "S8",
          "layer": "walls",
          "watts": 150,
          "heightMm": 600,
          "source": {
            "object": "o7qhkjf5",
            "need": "hob-power"
          },
          "note": "cooker connection (three phase hobs: 5 x 2.5 mm²), behind the hob"
        },
        {
          "id": "p5qmzhlp",
          "kind": "socket",
          "x": 813,
          "y": 205,
          "label": "S9",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "o61j4nzu",
            "need": "table-power"
          },
          "note": "floor or wall point for the table"
        },
        {
          "id": "p817glm5",
          "kind": "light",
          "x": 700,
          "y": 240,
          "label": "L1",
          "layer": "ceiling",
          "watts": 60,
          "source": {
            "object": "o7mtx1q4",
            "need": "pendant-point"
          },
          "note": "ceiling light point"
        },
        {
          "id": "pd7qg4qz",
          "kind": "socket",
          "x": 53,
          "y": 365,
          "label": "S10",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 650,
          "source": {
            "object": "oczckt7o",
            "need": "sockets"
          },
          "note": "bedside sockets"
        },
        {
          "id": "prvif6oe",
          "kind": "switch",
          "x": 53,
          "y": 365,
          "label": "SW1",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "source": {
            "object": "oczckt7o",
            "need": "switch"
          },
          "note": "light switch within reach of the bed"
        },
        {
          "id": "p44zu4wv",
          "kind": "network",
          "x": 53,
          "y": 365,
          "label": "RJ2",
          "layer": "walls",
          "heightMm": 650,
          "source": {
            "object": "oczckt7o",
            "need": "usb"
          },
          "note": "optional data point for a bedside hub"
        },
        {
          "id": "p8tsehmg",
          "kind": "socket",
          "x": 258,
          "y": 365,
          "label": "S11",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 650,
          "source": {
            "object": "o1gp8ayb",
            "need": "sockets"
          },
          "note": "bedside sockets"
        },
        {
          "id": "pmzlm7sj",
          "kind": "switch",
          "x": 258,
          "y": 365,
          "label": "SW2",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "source": {
            "object": "o1gp8ayb",
            "need": "switch"
          },
          "note": "light switch within reach of the bed"
        },
        {
          "id": "pr848c4l",
          "kind": "network",
          "x": 258,
          "y": 365,
          "label": "RJ3",
          "layer": "walls",
          "heightMm": 650,
          "source": {
            "object": "o1gp8ayb",
            "need": "usb"
          },
          "note": "optional data point for a bedside hub"
        },
        {
          "id": "pl8kuxj1",
          "kind": "socket",
          "x": 813,
          "y": 528,
          "label": "S12",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "om50nwg7",
            "need": "wm-power"
          },
          "note": "beside the washing machine"
        },
        {
          "id": "pl6dwqa0",
          "kind": "socket",
          "x": 595,
          "y": 673,
          "label": "S13",
          "layer": "walls",
          "watts": 150,
          "heightMm": 1100,
          "source": {
            "object": "odbhreco",
            "need": "wb-power"
          },
          "note": "shaver / hair dryer socket (not within 0.6 m of the basin)"
        },
        {
          "id": "p4mr10jc",
          "kind": "light",
          "x": 650,
          "y": 673,
          "label": "L2",
          "layer": "ceiling",
          "watts": 60,
          "heightMm": 1900,
          "source": {
            "object": "odbhreco",
            "need": "wb-light"
          },
          "note": "mirror light"
        },
        {
          "id": "p38eq3b1",
          "kind": "socket",
          "x": 563,
          "y": 475,
          "label": "S14",
          "layer": "walls",
          "watts": 150,
          "heightMm": 2500,
          "source": {
            "object": "ozvvjtrs",
            "need": "dh-power"
          },
          "note": "controller and meter supply"
        },
        {
          "id": "pjmbzswy",
          "kind": "socket",
          "x": 585,
          "y": 468,
          "label": "S15",
          "layer": "walls",
          "watts": 150,
          "heightMm": 400,
          "source": {
            "object": "ock32wvz",
            "need": "wh-power"
          },
          "note": "heater supply"
        },
        {
          "id": "pudyd5v8",
          "kind": "light",
          "x": 140,
          "y": 190,
          "label": "L3",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "p127ymf6",
          "kind": "light",
          "x": 380,
          "y": 190,
          "label": "L4",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "p6tzar9v",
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
          "id": "p7wbr0ro",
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
          "id": "p3cecks7",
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
          "id": "pd3y85ih",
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
          "id": "ptccm8bg",
          "kind": "light",
          "x": 115,
          "y": 520,
          "label": "L5",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pmvv2wip",
          "kind": "light",
          "x": 305,
          "y": 520,
          "label": "L6",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pag1kkwb",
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
          "id": "pb79gxx8",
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
          "id": "p0xx3s2l",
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
          "id": "pglx51nj",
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
          "id": "p4j1ltaa",
          "kind": "light",
          "x": 490,
          "y": 520,
          "label": "L7",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pqhqzgiy",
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
          "id": "psit3ksx",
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
          "id": "pptmrm3r",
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
          "id": "pnrf7jqx",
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
          "id": "pb3881gh",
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
          "id": "mn6oe8e2",
          "panelId": "plioiun8",
          "x": 408,
          "y": 630
        },
        {
          "id": "mvepptz3",
          "panelId": "pivm4fe5",
          "x": 408,
          "y": 430
        }
      ],
      "circuits": [
        {
          "id": "c1lmogvf",
          "name": "Lighting: Kitchen",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "p817glm5"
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
              "point": "p3cecks7"
            }
          ],
          "layer": "ceiling",
          "panel": "mn6oe8e2",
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
                "wall": "w1lh29ns",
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
                "wall": "w1lh29ns",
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
                "wall": "w1ixkt74",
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
          "id": "c43bkgx1",
          "name": "Lighting: Bedroom",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "prvif6oe"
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
              "point": "ptccm8bg"
            },
            {
              "point": "pmvv2wip"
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
              "point": "pag1kkwb"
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
              "point": "pb79gxx8"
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
              "point": "pmzlm7sj"
            }
          ],
          "layer": "walls",
          "panel": "mn6oe8e2",
          "feed": "pag1kkwb",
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
                "wall": "w1lh29ns",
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
                "wall": "w1ixkt74",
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
                "wall": "w1ixkt74",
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
                "wall": "w1lh29ns",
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
                "wall": "w1lh29ns",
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
                "wall": "w1ixkt74",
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
          "id": "c97kflkx",
          "name": "Lighting: Bathroom",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pnrf7jqx"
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
              "point": "pb3881gh"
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
              "point": "p4mr10jc"
            }
          ],
          "layer": "walls",
          "panel": "mn6oe8e2",
          "feed": "pnrf7jqx",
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
                "wall": "wugnn7rt",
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
                "wall": "w1lh29ns",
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
                "wall": "w1lh29ns",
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
                "wall": "wugnn7rt",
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
                "wall": "wtvmb9em",
                "p": [
                  [
                    240,
                    2400
                  ],
                  [
                    240,
                    1900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wugnn7rt",
                "p": [
                  [
                    320,
                    1900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wtvmb9em",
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
                "wall": "wugnn7rt",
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
                "wall": "w1ixkt74",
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
          "id": "co2c6208",
          "name": "Lighting: Living room",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "p6tzar9v"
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
              "point": "p127ymf6"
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
              "point": "pudyd5v8"
            }
          ],
          "layer": "walls",
          "panel": "mn6oe8e2",
          "feed": "p6tzar9v",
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
                "wall": "w1lh29ns",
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
                "wall": "w1lh29ns",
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
                "wall": "w1ixkt74",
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
          "id": "cpsx2m0s",
          "name": "Lighting: Hall",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pqhqzgiy"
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
              "point": "psit3ksx"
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
              "point": "p4j1ltaa"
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
              "point": "pptmrm3r"
            }
          ],
          "layer": "walls",
          "panel": "mn6oe8e2",
          "feed": "psit3ksx",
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
                "wall": "wtvmb9em",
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
                "wall": "w1ixkt74",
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
                "wall": "wtvmb9em",
                "p": [
                  [
                    420,
                    1100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1ixkt74",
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
                "wall": "w1ixkt74",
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
                "wall": "wugnn7rt",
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
                "wall": "w1ixkt74",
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
          "id": "cynr6w81",
          "name": "Appliance: S5",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pawkfysd"
            }
          ],
          "layer": "walls",
          "panel": "mn6oe8e2",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wfz1yyec",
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
                "wall": "w6rtmzyx",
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
                "wall": "wfz1yyec",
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
                "wall": "w6rtmzyx",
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
                "wall": "w1ixkt74",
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
          "id": "c8ixp23n",
          "name": "Appliance: S7",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pg3fqtdq"
            }
          ],
          "layer": "walls",
          "panel": "mn6oe8e2",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wfz1yyec",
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
                "wall": "w6rtmzyx",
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
                "wall": "wfz1yyec",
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
                "wall": "w6rtmzyx",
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
                "wall": "w1ixkt74",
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
          "id": "cy9fbp7r",
          "name": "Appliance: S8",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pkgr51c2"
            }
          ],
          "layer": "walls",
          "panel": "mn6oe8e2",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wfz1yyec",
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
                "wall": "w6rtmzyx",
                "p": [
                  [
                    0,
                    700
                  ],
                  [
                    0,
                    100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wfz1yyec",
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
                "wall": "w6rtmzyx",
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
                "wall": "w1ixkt74",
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
          "id": "ckqiz8wd",
          "name": "Appliance: S12",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pl8kuxj1"
            }
          ],
          "layer": "walls",
          "panel": "mn6oe8e2",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w97xk1qg",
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
                "wall": "wtvmb9em",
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
                "wall": "w97xk1qg",
                "p": [
                  [
                    660,
                    100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wtvmb9em",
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
                "wall": "wtvmb9em",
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
                "wall": "w1ixkt74",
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
                "wall": "wtvmb9em",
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
                "wall": "w1ixkt74",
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
          "id": "cuqxiohf",
          "name": "Appliance: S14",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p38eq3b1"
            }
          ],
          "layer": "walls",
          "panel": "mn6oe8e2",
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
                "wall": "w1ixkt74",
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
          "id": "cvv0x9f8",
          "name": "Appliance: S15",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pjmbzswy"
            }
          ],
          "layer": "walls",
          "panel": "mn6oe8e2",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wugnn7rt",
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
                "wall": "w1ixkt74",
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
          "id": "cr8pfkpf",
          "name": "Sockets: Living room",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pns5pepv"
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
              "point": "p7wbr0ro"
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
              "point": "ppfxmuif"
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
              "point": "p3s88hnp"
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
              "point": "prxeq7v9"
            }
          ],
          "layer": "walls",
          "panel": "mn6oe8e2",
          "feed": "ppfxmuif",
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
                "wall": "wfz1yyec",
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
                "wall": "wfz1yyec",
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
                "wall": "w37pl1x0",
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
                "wall": "w1lh29ns",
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
                "wall": "w37pl1x0",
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
                "wall": "w1lh29ns",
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
                "wall": "w1lh29ns",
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
                "wall": "w1lh29ns",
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
                "wall": "w37pl1x0",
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
                "wall": "w1lh29ns",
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
                "wall": "w37pl1x0",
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
                "wall": "w1lh29ns",
                "p": [
                  [
                    0,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w37pl1x0",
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
                "wall": "wtvmb9em",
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
                "wall": "w1ixkt74",
                "p": [
                  [
                    320,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wtvmb9em",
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
                "wall": "w1ixkt74",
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
          "id": "c5mirhn8",
          "name": "Sockets: Kitchen",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pamlj1qs"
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
              "point": "p5qmzhlp"
            }
          ],
          "layer": "walls",
          "panel": "mn6oe8e2",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wfz1yyec",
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
                "wall": "w97xk1qg",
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
                "wall": "w97xk1qg",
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
                "wall": "wtvmb9em",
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
                "wall": "w97xk1qg",
                "p": [
                  [
                    660,
                    100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wtvmb9em",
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
                "wall": "wtvmb9em",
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
                "wall": "w1ixkt74",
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
                "wall": "wtvmb9em",
                "p": [
                  [
                    420,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1ixkt74",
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
          "id": "c2z2ljra",
          "name": "Sockets: Bedroom",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pd7qg4qz"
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
              "point": "pglx51nj"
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
              "point": "p0xx3s2l"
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
              "point": "p8tsehmg"
            }
          ],
          "layer": "walls",
          "panel": "mn6oe8e2",
          "feed": "p0xx3s2l",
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
                "wall": "w1lh29ns",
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
                "wall": "w37pl1x0",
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
                "wall": "w1lh29ns",
                "p": [
                  [
                    0,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w37pl1x0",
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
                "wall": "w37pl1x0",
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
                "wall": "wtvmb9em",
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
                "wall": "wtvmb9em",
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
                "wall": "w1lh29ns",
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
                "wall": "wtvmb9em",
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
                "wall": "w1ixkt74",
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
                "wall": "wtvmb9em",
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
                "wall": "w1ixkt74",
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
          "id": "cp3bzhrn",
          "name": "Sockets: Bathroom",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pl6dwqa0"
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
              "point": "pd3y85ih"
            }
          ],
          "layer": "walls",
          "panel": "mn6oe8e2",
          "feed": "pl6dwqa0",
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
                "wall": "wtvmb9em",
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
                "wall": "w97xk1qg",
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
                "wall": "w1lh29ns",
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
                "wall": "wtvmb9em",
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
                "wall": "w1ixkt74",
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
          "id": "caz3agex",
          "name": "Network cables",
          "medium": "network",
          "topology": "star",
          "cable": "Cat6",
          "color": "#2563eb",
          "nodes": [
            {
              "point": "ps3de3iy"
            },
            {
              "point": "p44zu4wv"
            },
            {
              "point": "pr848c4l"
            }
          ],
          "layer": "walls",
          "panel": "mvepptz3",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w1lh29ns",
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
                "wall": "w1ixkt74",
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
                "wall": "w1lh29ns",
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
                "wall": "w1ixkt74",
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
                "wall": "w1lh29ns",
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
                "wall": "w1ixkt74",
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
            "ps3de3iy": [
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
            "p44zu4wv": [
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
            "pr848c4l": [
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
          "id": "clgqnkn4",
          "name": "TV cables",
          "medium": "coax",
          "topology": "star",
          "cable": "RG6",
          "color": "#9333ea",
          "nodes": [
            {
              "point": "pbuq4lsy"
            }
          ],
          "layer": "walls",
          "panel": "mvepptz3",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w1lh29ns",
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
                "wall": "w1ixkt74",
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
            "pbuq4lsy": [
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
          "id": "wfz1yyec",
          "x1": 20,
          "y1": 20,
          "x2": 820,
          "y2": 20,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "w97xk1qg",
          "x1": 820,
          "y1": 20,
          "x2": 820,
          "y2": 680,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wtvmb9em",
          "x1": 820,
          "y1": 680,
          "x2": 20,
          "y2": 680,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "w37pl1x0",
          "x1": 20,
          "y1": 680,
          "x2": 20,
          "y2": 20,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "w1lh29ns",
          "x1": 20,
          "y1": 360,
          "x2": 820,
          "y2": 360,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "w6rtmzyx",
          "x1": 500,
          "y1": 20,
          "x2": 500,
          "y2": 360,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "w1ixkt74",
          "x1": 400,
          "y1": 360,
          "x2": 400,
          "y2": 680,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "wugnn7rt",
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
          "id": "o5kxthls",
          "wallId": "wtvmb9em",
          "kind": "door",
          "t": 0.4125,
          "widthMm": 900,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "og040523",
          "wallId": "w1ixkt74",
          "kind": "door",
          "t": 0.65625,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "left"
        },
        {
          "id": "ox2zv4t3",
          "wallId": "wugnn7rt",
          "kind": "door",
          "t": 0.65625,
          "widthMm": 700,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "omeio1cf",
          "wallId": "w1lh29ns",
          "kind": "door",
          "t": 0.5375,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "oveqcu6d",
          "wallId": "w1lh29ns",
          "kind": "door",
          "t": 0.65,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "left"
        },
        {
          "id": "oj27jlfk",
          "wallId": "wfz1yyec",
          "kind": "window",
          "t": 0.175,
          "widthMm": 1800,
          "heightMm": 1400,
          "sillMm": 900
        },
        {
          "id": "ollbq83g",
          "wallId": "w37pl1x0",
          "kind": "window",
          "t": 0.696969696969697,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "oud6ck1f",
          "wallId": "wfz1yyec",
          "kind": "window",
          "t": 0.825,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "ok5skjsj",
          "wallId": "w97xk1qg",
          "kind": "window",
          "t": 0.25757575757575757,
          "widthMm": 1000,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "ot2j5q60",
          "wallId": "w37pl1x0",
          "kind": "window",
          "t": 0.21212121212121213,
          "widthMm": 1400,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "o9hlw5s0",
          "wallId": "wtvmb9em",
          "kind": "window",
          "t": 0.775,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "oaylajy2",
          "wallId": "wtvmb9em",
          "kind": "window",
          "t": 0.15,
          "widthMm": 600,
          "heightMm": 600,
          "sillMm": 1300
        }
      ],
      "objects": [
        {
          "id": "oppxfxz3",
          "def": "sofa",
          "x": 320,
          "y": 72.5,
          "rot": 0,
          "label": "Sofa 1",
          "attach": {
            "wall": "wfz1yyec",
            "side": -1
          }
        },
        {
          "id": "od9rnd2c",
          "def": "tv-unit",
          "x": 150,
          "y": 335,
          "rot": 180,
          "label": "TV 1",
          "attach": {
            "wall": "w1lh29ns",
            "side": 1
          }
        },
        {
          "id": "ozduy2l2",
          "def": "coffee-table",
          "x": 320,
          "y": 200,
          "rot": 0,
          "label": "Coffee 1"
        },
        {
          "id": "olaze4r9",
          "def": "bookshelf",
          "x": 480,
          "y": 90,
          "rot": 90,
          "label": "Bookshelf 1",
          "attach": {
            "wall": "w6rtmzyx",
            "side": -1
          }
        },
        {
          "id": "ok5xpinn",
          "def": "hvac-radiator",
          "x": 32.5,
          "y": 220,
          "rot": 270,
          "label": "Panel 1",
          "params": {
            "width": 1000
          },
          "attach": {
            "wall": "w37pl1x0",
            "side": -1
          }
        },
        {
          "id": "o5p5qviu",
          "def": "lamp-floor",
          "x": 45,
          "y": 330,
          "rot": 270,
          "label": "Floor 1",
          "attach": {
            "wall": "w37pl1x0",
            "side": -1
          }
        },
        {
          "id": "o4x50fpv",
          "def": "fridge",
          "x": 540,
          "y": 60,
          "rot": 0,
          "label": "Fridge-freez 1",
          "attach": {
            "wall": "wfz1yyec",
            "side": -1
          }
        },
        {
          "id": "o3bffefu",
          "def": "kitchen-sink",
          "x": 630,
          "y": 57.5,
          "rot": 0,
          "label": "Kitchen 1",
          "attach": {
            "wall": "wfz1yyec",
            "side": -1
          }
        },
        {
          "id": "o4vnmlit",
          "def": "dishwasher",
          "x": 720,
          "y": 57.5,
          "rot": 0,
          "label": "Dishwasher 1",
          "attach": {
            "wall": "wfz1yyec",
            "side": -1
          }
        },
        {
          "id": "o7qhkjf5",
          "def": "hob",
          "x": 780,
          "y": 53.5,
          "rot": 0,
          "label": "Hob 1",
          "attach": {
            "wall": "wfz1yyec",
            "side": -1
          }
        },
        {
          "id": "o61j4nzu",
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
          "id": "oduvvdo2",
          "def": "chair",
          "x": 675,
          "y": 175,
          "rot": 0,
          "label": "Chair 1"
        },
        {
          "id": "o5p0kopa",
          "def": "chair",
          "x": 725,
          "y": 175,
          "rot": 0,
          "label": "Chair 2"
        },
        {
          "id": "oyw29ux7",
          "def": "hvac-radiator",
          "x": 807.5,
          "y": 190,
          "rot": 90,
          "label": "Panel 2",
          "params": {
            "width": 800
          },
          "attach": {
            "wall": "w97xk1qg",
            "side": -1
          }
        },
        {
          "id": "o7mtx1q4",
          "def": "pendant",
          "x": 700,
          "y": 240,
          "rot": 0,
          "label": "Pendant 1"
        },
        {
          "id": "oczckt7o",
          "def": "nightstand",
          "x": 53,
          "y": 385,
          "rot": 0,
          "label": "Nightstand 1",
          "attach": {
            "wall": "w1lh29ns",
            "side": -1
          }
        },
        {
          "id": "o915aozh",
          "def": "bed",
          "x": 155,
          "y": 465,
          "rot": 0,
          "label": "Bed 1",
          "attach": {
            "wall": "w1lh29ns",
            "side": -1
          }
        },
        {
          "id": "o1gp8ayb",
          "def": "nightstand",
          "x": 258,
          "y": 385,
          "rot": 0,
          "label": "Nightstand 2",
          "attach": {
            "wall": "w1lh29ns",
            "side": -1
          }
        },
        {
          "id": "ogsl00id",
          "def": "wardrobe",
          "x": 365,
          "y": 425,
          "rot": 90,
          "label": "Wardrobe 1",
          "params": {
            "width": 1000
          },
          "attach": {
            "wall": "w1ixkt74",
            "side": -1
          }
        },
        {
          "id": "oqya5nhy",
          "def": "hvac-radiator",
          "x": 32.5,
          "y": 550,
          "rot": 270,
          "label": "Panel 3",
          "params": {
            "width": 1000
          },
          "attach": {
            "wall": "w37pl1x0",
            "side": -1
          }
        },
        {
          "id": "oz8bw3cy",
          "def": "bath",
          "x": 675,
          "y": 402.5,
          "rot": 0,
          "label": "Bath 1",
          "attach": {
            "wall": "w1lh29ns",
            "side": -1
          }
        },
        {
          "id": "om50nwg7",
          "def": "washer",
          "x": 782.5,
          "y": 490,
          "rot": 90,
          "label": "Washing 1",
          "attach": {
            "wall": "w97xk1qg",
            "side": -1
          }
        },
        {
          "id": "odbhreco",
          "def": "basin",
          "x": 650,
          "y": 649.5,
          "rot": 180,
          "label": "Wash 1",
          "attach": {
            "wall": "wtvmb9em",
            "side": -1
          }
        },
        {
          "id": "ov9lbu3p",
          "def": "wc",
          "x": 719,
          "y": 640,
          "rot": 180,
          "label": "WC 1",
          "attach": {
            "wall": "wtvmb9em",
            "side": -1
          }
        },
        {
          "id": "ohh01tva",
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
            "wall": "w97xk1qg",
            "side": -1
          }
        },
        {
          "id": "o7jae14n",
          "def": "hvac-radiator",
          "x": 410,
          "y": 500,
          "rot": 270,
          "label": "Panel 4",
          "params": {
            "width": 600
          },
          "attach": {
            "wall": "w1ixkt74",
            "side": 1
          }
        },
        {
          "id": "ozvvjtrs",
          "def": "hvac-district-unit",
          "x": 562.5,
          "y": 475,
          "rot": 90,
          "label": "District 1",
          "attach": {
            "wall": "wugnn7rt",
            "side": -1
          }
        },
        {
          "id": "ock32wvz",
          "def": "water-heater",
          "x": 607.5,
          "y": 468,
          "rot": 270,
          "label": "Water 1",
          "attach": {
            "wall": "wugnn7rt",
            "side": 1
          }
        }
      ],
      "plumbing": {
        "fixtures": [
          {
            "id": "x73u8mlq",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 175,
            "label": "RA1",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "ok5xpinn",
              "need": "rad-flow"
            },
            "flowLpm": 0.8
          },
          {
            "id": "x9xrgwio",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 265,
            "label": "RA2",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "ok5xpinn",
              "need": "rad-return"
            },
            "flowLpm": 0.8
          },
          {
            "id": "x7rghtxt",
            "kind": "faucet",
            "appliance": "kitchen-sink",
            "x": 611,
            "y": 28,
            "label": "KS1",
            "heightMm": 550,
            "source": {
              "object": "o3bffefu",
              "need": "sink-cold"
            }
          },
          {
            "id": "xjj4g5ek",
            "kind": "siphon",
            "appliance": "kitchen-sink",
            "x": 611,
            "y": 28,
            "label": "KS2",
            "heightMm": 450,
            "source": {
              "object": "o3bffefu",
              "need": "sink-waste"
            }
          },
          {
            "id": "xhowzbw6",
            "kind": "valve",
            "appliance": "dishwasher",
            "x": 758,
            "y": 28,
            "label": "DW1",
            "heightMm": 300,
            "source": {
              "object": "o4vnmlit",
              "need": "dw-cold"
            }
          },
          {
            "id": "xlsclsm2",
            "kind": "siphon",
            "appliance": "dishwasher",
            "x": 758,
            "y": 28,
            "label": "DW2",
            "heightMm": 300,
            "source": {
              "object": "o4vnmlit",
              "need": "dw-waste"
            }
          },
          {
            "id": "xp6gy320",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 226,
            "label": "RA3",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oyw29ux7",
              "need": "rad-flow"
            },
            "flowLpm": 0.6
          },
          {
            "id": "xnz0ysa3",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 154,
            "label": "RA4",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oyw29ux7",
              "need": "rad-return"
            },
            "flowLpm": 0.6
          },
          {
            "id": "x7sidtpe",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 505,
            "label": "RA5",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oqya5nhy",
              "need": "rad-flow"
            },
            "flowLpm": 0.8
          },
          {
            "id": "xlv221ni",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 595,
            "label": "RA6",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oqya5nhy",
              "need": "rad-return"
            },
            "flowLpm": 0.8
          },
          {
            "id": "xib93kow",
            "kind": "faucet",
            "appliance": "bath",
            "x": 745,
            "y": 365,
            "label": "BT1",
            "heightMm": 650,
            "source": {
              "object": "oz8bw3cy",
              "need": "bath-cold"
            }
          },
          {
            "id": "x7zpui60",
            "kind": "siphon",
            "appliance": "bath",
            "x": 745,
            "y": 365,
            "label": "BT2",
            "heightMm": 120,
            "source": {
              "object": "oz8bw3cy",
              "need": "bath-waste"
            }
          },
          {
            "id": "x1dhwcy2",
            "kind": "valve",
            "appliance": "washer",
            "x": 813,
            "y": 528,
            "label": "WM1",
            "heightMm": 600,
            "source": {
              "object": "om50nwg7",
              "need": "wm-cold"
            }
          },
          {
            "id": "x1n1s6kw",
            "kind": "siphon",
            "appliance": "washer",
            "x": 813,
            "y": 528,
            "label": "WM2",
            "heightMm": 600,
            "source": {
              "object": "om50nwg7",
              "need": "wm-waste"
            }
          },
          {
            "id": "xc3upexj",
            "kind": "faucet",
            "appliance": "basin",
            "x": 650,
            "y": 673,
            "label": "WB1",
            "heightMm": 550,
            "source": {
              "object": "odbhreco",
              "need": "wb-cold"
            }
          },
          {
            "id": "xbabx571",
            "kind": "siphon",
            "appliance": "basin",
            "x": 650,
            "y": 673,
            "label": "WB2",
            "heightMm": 500,
            "source": {
              "object": "odbhreco",
              "need": "wb-waste"
            }
          },
          {
            "id": "xgcslboe",
            "kind": "valve",
            "appliance": "wc",
            "x": 719,
            "y": 673,
            "label": "WC1",
            "heightMm": 250,
            "source": {
              "object": "ov9lbu3p",
              "need": "wc-cold"
            }
          },
          {
            "id": "xrc2fpzd",
            "kind": "siphon",
            "appliance": "wc",
            "x": 719,
            "y": 673,
            "label": "WC2",
            "heightMm": 180,
            "source": {
              "object": "ov9lbu3p",
              "need": "wc-waste"
            }
          },
          {
            "id": "xzp88bex",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 585,
            "label": "RA7",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "ohh01tva",
              "need": "tow-flow"
            },
            "flowLpm": 0.7
          },
          {
            "id": "xzdfcniz",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 545,
            "label": "RA8",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "ohh01tva",
              "need": "tow-return"
            },
            "flowLpm": 0.7
          },
          {
            "id": "xur4aj18",
            "kind": "valve",
            "appliance": "radiator",
            "x": 405,
            "y": 473,
            "label": "RA9",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "o7jae14n",
              "need": "rad-flow"
            },
            "flowLpm": 0.5
          },
          {
            "id": "xvaqyeep",
            "kind": "valve",
            "appliance": "radiator",
            "x": 405,
            "y": 514,
            "label": "RA10",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "o7jae14n",
              "need": "rad-return"
            },
            "flowLpm": 0.5
          },
          {
            "id": "xg4o9856",
            "kind": "valve",
            "appliance": "heat-interface",
            "x": 405,
            "y": 465,
            "label": "DH1",
            "service": "heat",
            "heightMm": 0,
            "source": {
              "object": "ozvvjtrs",
              "need": "dh-flow"
            },
            "flowLpm": 8.6
          },
          {
            "id": "xgz48giz",
            "kind": "valve",
            "appliance": "heat-interface",
            "x": 405,
            "y": 480,
            "label": "DH2",
            "service": "heat",
            "heightMm": 0,
            "source": {
              "object": "ozvvjtrs",
              "need": "dh-return"
            },
            "flowLpm": 8.6
          },
          {
            "id": "x7mo9gm0",
            "kind": "faucet",
            "appliance": "water-heater",
            "x": 585,
            "y": 468,
            "label": "WH1",
            "heightMm": 120,
            "source": {
              "object": "ock32wvz",
              "need": "wh-cold"
            }
          }
        ],
        "nodes": [
          {
            "id": "nclq6s1u",
            "kind": "exit",
            "service": "waste",
            "x": 760,
            "y": 675
          },
          {
            "id": "nociwgme",
            "kind": "junction",
            "service": "waste",
            "x": 719,
            "y": 688.4
          },
          {
            "id": "ny0bwdqn",
            "kind": "junction",
            "service": "waste",
            "x": 813,
            "y": 543.4
          },
          {
            "id": "nmhebsi6",
            "kind": "junction",
            "service": "waste",
            "x": 745,
            "y": 380.4
          },
          {
            "id": "ns1bjbiu",
            "kind": "junction",
            "service": "waste",
            "x": 757.78,
            "y": 49.06
          },
          {
            "id": "nd4igy04",
            "kind": "junction",
            "service": "cold",
            "x": 570.66,
            "y": 445.45
          },
          {
            "id": "n7m95mc1",
            "kind": "junction",
            "service": "cold",
            "x": 575.2,
            "y": 453.3
          },
          {
            "id": "ndk24g1d",
            "kind": "junction",
            "service": "cold",
            "x": 715.52,
            "y": 361.68
          },
          {
            "id": "np28uhot",
            "kind": "junction",
            "service": "cold",
            "x": 640.2,
            "y": 658.3
          },
          {
            "id": "ndpftpsk",
            "kind": "junction",
            "service": "cold",
            "x": 735.2,
            "y": 350.3
          },
          {
            "id": "nqparlom",
            "kind": "junction",
            "service": "cold",
            "x": 621.27,
            "y": 63.77
          },
          {
            "id": "nfre6r6w",
            "kind": "junction",
            "service": "hot",
            "x": 594.8,
            "y": 453.3
          },
          {
            "id": "nnhfhtkr",
            "kind": "junction",
            "service": "hot",
            "x": 746.88,
            "y": 353.24
          },
          {
            "id": "n6h4nvyr",
            "kind": "junction",
            "service": "heat",
            "x": 405,
            "y": 480.4
          },
          {
            "id": "n1c0rmmy",
            "kind": "junction",
            "service": "heat",
            "x": 405,
            "y": 495.4
          },
          {
            "id": "n97kunbz",
            "kind": "junction",
            "service": "heat",
            "x": 651.11,
            "y": 343.37
          },
          {
            "id": "n12b0t0q",
            "kind": "junction",
            "service": "heat",
            "x": 629.88,
            "y": 433.35
          },
          {
            "id": "n7s0ztrg",
            "kind": "junction",
            "service": "heat",
            "x": 405,
            "y": 495.4
          },
          {
            "id": "ne611xz7",
            "kind": "junction",
            "service": "heat",
            "x": 405,
            "y": 488.4
          },
          {
            "id": "nd3mkvf2",
            "kind": "junction",
            "service": "heat",
            "x": 55.81,
            "y": 518.04
          },
          {
            "id": "nog6pa22",
            "kind": "junction",
            "service": "heat",
            "x": 170.01,
            "y": 361.39
          }
        ],
        "pipes": [
          {
            "id": "pp4hdqioi",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "fixture": "xrc2fpzd",
              "service": "waste"
            },
            "b": {
              "node": "nociwgme"
            },
            "route": [
              {
                "k": "w",
                "wall": "wtvmb9em",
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
            "id": "ppnwedh5v",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "nociwgme"
            },
            "b": {
              "node": "nclq6s1u"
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
            "id": "ppob3sffl",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "xbabx571",
              "service": "waste"
            },
            "b": {
              "node": "nociwgme"
            },
            "route": [
              {
                "k": "w",
                "wall": "wtvmb9em",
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
            "id": "ppthjtdux",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "x1n1s6kw",
              "service": "waste"
            },
            "b": {
              "node": "ny0bwdqn"
            },
            "route": [
              {
                "k": "w",
                "wall": "w97xk1qg",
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
            "id": "ppb37296m",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 75,
            "a": {
              "node": "ny0bwdqn"
            },
            "b": {
              "node": "nclq6s1u"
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
            "id": "ppp5iae0q",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "x7zpui60",
              "service": "waste"
            },
            "b": {
              "node": "nmhebsi6"
            },
            "route": [
              {
                "k": "w",
                "wall": "w1lh29ns",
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
            "id": "pps97jgmp",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 75,
            "a": {
              "node": "nmhebsi6"
            },
            "b": {
              "node": "ny0bwdqn"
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
            "id": "ppd65sqoq",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "xlsclsm2",
              "service": "waste"
            },
            "b": {
              "node": "ns1bjbiu"
            },
            "route": [
              {
                "k": "w",
                "wall": "wfz1yyec",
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
            "id": "ppy4qhs9o",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "node": "ns1bjbiu"
            },
            "b": {
              "node": "nmhebsi6"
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
            "id": "ppyk21oir",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xjj4g5ek",
              "service": "waste"
            },
            "b": {
              "node": "ns1bjbiu"
            },
            "route": [
              {
                "k": "w",
                "wall": "wfz1yyec",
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
            "id": "pp46vdp2m",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "x7mo9gm0",
              "service": "cold"
            },
            "b": {
              "node": "n7m95mc1"
            },
            "route": [
              {
                "k": "w",
                "wall": "wugnn7rt",
                "p": [
                  [
                    100,
                    100
                  ],
                  [
                    100,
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
            "id": "ppxyl4r9g",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "nd4igy04"
            },
            "b": {
              "marker": "pm0zzxzzg"
            },
            "route": [
              {
                "k": "w",
                "wall": "wugnn7rt",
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
            "id": "ppycqwwwj",
            "service": "cold",
            "material": "pex",
            "dn": 25,
            "a": {
              "fixture": "xib93kow",
              "service": "cold"
            },
            "b": {
              "node": "ndpftpsk"
            },
            "route": [
              {
                "k": "w",
                "wall": "w1lh29ns",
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
            "id": "pponty935",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "n7m95mc1"
            },
            "b": {
              "node": "nd4igy04"
            },
            "route": [
              {
                "k": "w",
                "wall": "wugnn7rt",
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
            "id": "ppqnwfjyv",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xc3upexj",
              "service": "cold"
            },
            "b": {
              "node": "np28uhot"
            },
            "route": [
              {
                "k": "w",
                "wall": "wtvmb9em",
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
            ]
          },
          {
            "id": "ppa405n9v",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "ndk24g1d"
            },
            "b": {
              "node": "nd4igy04"
            },
            "route": [
              {
                "k": "w",
                "wall": "w1lh29ns",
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
                "wall": "wugnn7rt",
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
            "id": "ppqqfpl98",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "x1dhwcy2",
              "service": "cold"
            },
            "b": {
              "node": "ndk24g1d"
            },
            "route": [
              {
                "k": "w",
                "wall": "w97xk1qg",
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
                "wall": "w1lh29ns",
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
                "wall": "w97xk1qg",
                "p": [
                  [
                    340,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w1lh29ns",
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
            "id": "pp8v5b5wi",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "node": "np28uhot"
            },
            "b": {
              "node": "n7m95mc1"
            },
            "route": [
              {
                "k": "w",
                "wall": "wtvmb9em",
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
                "wall": "wugnn7rt",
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
                "wall": "wtvmb9em",
                "p": [
                  [
                    240,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wugnn7rt",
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
                "wall": "wugnn7rt",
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
            "id": "ppcnejm19",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xgcslboe",
              "service": "cold"
            },
            "b": {
              "node": "np28uhot"
            },
            "route": [
              {
                "k": "w",
                "wall": "wtvmb9em",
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
            "id": "pp5ovuicu",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "ndpftpsk"
            },
            "b": {
              "node": "ndk24g1d"
            },
            "route": [
              {
                "k": "w",
                "wall": "w1lh29ns",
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
            "id": "pp6lh13ou",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "x7rghtxt",
              "service": "cold"
            },
            "b": {
              "node": "nqparlom"
            },
            "route": [
              {
                "k": "w",
                "wall": "wfz1yyec",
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
                    60
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 620,
                "y": 13.3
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
            "id": "pplc7oarw",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "node": "nqparlom"
            },
            "b": {
              "node": "ndpftpsk"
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
                "wall": "w1lh29ns",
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
            "id": "ppgiype3o",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xhowzbw6",
              "service": "cold"
            },
            "b": {
              "node": "nqparlom"
            },
            "route": [
              {
                "k": "w",
                "wall": "wfz1yyec",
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
            "id": "pp5axkf7q",
            "service": "hot",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "x7mo9gm0",
              "service": "hot"
            },
            "b": {
              "node": "nfre6r6w"
            },
            "route": [
              {
                "k": "w",
                "wall": "wugnn7rt",
                "p": [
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
            "id": "ppgn5prk4",
            "service": "hot",
            "material": "pex",
            "dn": 25,
            "a": {
              "fixture": "xib93kow",
              "service": "hot"
            },
            "b": {
              "node": "nnhfhtkr"
            },
            "route": [
              {
                "k": "w",
                "wall": "w1lh29ns",
                "p": [
                  [
                    720,
                    700
                  ],
                  [
                    720,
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
                "x": 740,
                "y": 350.3
              },
              {
                "x": 740,
                "y": 360
              },
              {
                "x": 746.88,
                "y": 360
              }
            ]
          },
          {
            "id": "ppo2hxbkx",
            "service": "hot",
            "material": "pex",
            "dn": 25,
            "a": {
              "node": "nfre6r6w"
            },
            "b": {
              "marker": "pm0zzxzzg"
            },
            "route": [
              {
                "k": "w",
                "wall": "wugnn7rt",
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
            "id": "pp5sz7bvm",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xc3upexj",
              "service": "hot"
            },
            "b": {
              "node": "nfre6r6w"
            },
            "route": [
              {
                "k": "w",
                "wall": "wtvmb9em",
                "p": [
                  [
                    160,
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
                    470
                  ],
                  [
                    580,
                    470
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wugnn7rt",
                "p": [
                  [
                    110,
                    0
                  ],
                  [
                    110,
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
                "x": 660,
                "y": 680
              },
              {
                "x": 590,
                "y": 680
              },
              {
                "x": 590,
                "y": 470
              },
              {
                "x": 580,
                "y": 470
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
            "id": "ppksbtosp",
            "service": "hot",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "nnhfhtkr"
            },
            "b": {
              "marker": "pm0zzxzzg"
            },
            "route": [
              {
                "k": "w",
                "wall": "w1lh29ns",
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
                "wall": "wugnn7rt",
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
            "id": "pp474mcfd",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "x7rghtxt",
              "service": "hot"
            },
            "b": {
              "node": "nnhfhtkr"
            },
            "route": [
              {
                "k": "w",
                "wall": "wfz1yyec",
                "p": [
                  [
                    580,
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
                "wall": "w97xk1qg",
                "p": [
                  [
                    0,
                    600
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wfz1yyec",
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
                "wall": "w97xk1qg",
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
                "wall": "w1lh29ns",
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
                "x": 600,
                "y": 13.3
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
                "y": 360
              },
              {
                "x": 746.88,
                "y": 360
              }
            ]
          },
          {
            "id": "ppvgdn0sw",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "fixture": "xg4o9856",
              "service": "heat"
            },
            "b": {
              "node": "n6h4nvyr"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w1ixkt74",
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
            "id": "ppezua2uw",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "n6h4nvyr"
            },
            "b": {
              "marker": "pm0zzxzzg"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w1ixkt74",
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
                "wall": "wugnn7rt",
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
            "id": "ppzi5rrty",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xur4aj18",
              "service": "heat"
            },
            "b": {
              "node": "ne611xz7"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w1ixkt74",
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
            "id": "pptfvm064",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "fixture": "xgz48giz",
              "service": "heat"
            },
            "b": {
              "node": "n7s0ztrg"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w1ixkt74",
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
            "id": "ppe9fqnrn",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "n1c0rmmy"
            },
            "b": {
              "marker": "pm0zzxzzg"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w1ixkt74",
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
                "wall": "wugnn7rt",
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
            "id": "pp92whpir",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xvaqyeep",
              "service": "heat"
            },
            "b": {
              "node": "n1c0rmmy"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w1ixkt74",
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
            "id": "ppdrizmel",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xp6gy320",
              "service": "heat"
            },
            "b": {
              "node": "n97kunbz"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w97xk1qg",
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
                "wall": "w1lh29ns",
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
            "id": "ppkqi98y5",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xzdfcniz",
              "service": "heat"
            },
            "b": {
              "node": "n12b0t0q"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w97xk1qg",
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
            "id": "ppx65j949",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n97kunbz"
            },
            "b": {
              "marker": "pm0zzxzzg"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w1lh29ns",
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
                "wall": "wugnn7rt",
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
            "id": "pp0k0sfus",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xzp88bex",
              "service": "heat"
            },
            "b": {
              "node": "n97kunbz"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w97xk1qg",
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
                "wall": "w1lh29ns",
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
            "id": "pp6sh2pj9",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n12b0t0q"
            },
            "b": {
              "marker": "pm0zzxzzg"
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
                "wall": "wugnn7rt",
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
            "id": "pptw8tw6p",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xnz0ysa3",
              "service": "heat"
            },
            "b": {
              "node": "n12b0t0q"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w97xk1qg",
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
            "id": "ppqhjmhot",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "n7s0ztrg"
            },
            "b": {
              "node": "n1c0rmmy"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w1ixkt74",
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
            "id": "pp1548ll4",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x9xrgwio",
              "service": "heat"
            },
            "b": {
              "node": "nog6pa22"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w37pl1x0",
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
                "wall": "w1lh29ns",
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
            "id": "ppwbi8zdv",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "ne611xz7"
            },
            "b": {
              "node": "n6h4nvyr"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w1ixkt74",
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
            "id": "ppq6u2pi7",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x7sidtpe",
              "service": "heat"
            },
            "b": {
              "node": "nd3mkvf2"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w37pl1x0",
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
            "id": "ppwsnswag",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nd3mkvf2"
            },
            "b": {
              "node": "ne611xz7"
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
                "wall": "w1ixkt74",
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
            "id": "pp5tzg0hn",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x73u8mlq",
              "service": "heat"
            },
            "b": {
              "node": "nd3mkvf2"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w37pl1x0",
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
            "id": "ppbci2c17",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nog6pa22"
            },
            "b": {
              "node": "n7s0ztrg"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w1lh29ns",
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
                "wall": "w1ixkt74",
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
            "id": "ppdj7gtew",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xlv221ni",
              "service": "heat"
            },
            "b": {
              "node": "nog6pa22"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w37pl1x0",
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
                "wall": "w1lh29ns",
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
            "id": "pm0zzxzzg",
            "panelId": "wpx75llcv",
            "x": 572,
            "y": 410
          }
        ]
      },
      "suggestions": [
        {
          "id": "smxf0h7ur0199",
          "key": "oppxfxz3:sockets",
          "kind": "power",
          "x": 450,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 2,
          "label": "Sofa 1: socket",
          "note": "beside the sofa",
          "object": "oppxfxz3",
          "need": "sockets",
          "wall": "wfz1yyec",
          "status": "accepted",
          "made": {
            "point": "pns5pepv"
          }
        },
        {
          "id": "smxf0h7ur19ax",
          "key": "od9rnd2c:tv-power",
          "kind": "power",
          "x": 150,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1000,
          "count": 3,
          "label": "TV 1: socket",
          "note": "behind the TV",
          "object": "od9rnd2c",
          "need": "tv-power",
          "wall": "w1lh29ns",
          "status": "accepted",
          "made": {
            "point": "ppfxmuif"
          }
        },
        {
          "id": "smxf0h7ur2k5t",
          "key": "od9rnd2c:tv-net",
          "kind": "network",
          "x": 165,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1000,
          "count": 1,
          "label": "TV 1: network outlet",
          "note": "TV / media network",
          "object": "od9rnd2c",
          "need": "tv-net",
          "wall": "w1lh29ns",
          "status": "accepted",
          "made": {
            "point": "ps3de3iy"
          }
        },
        {
          "id": "smxf0h7ur3cb1",
          "key": "od9rnd2c:tv-coax",
          "kind": "coax",
          "x": 135,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1000,
          "count": 1,
          "label": "TV 1: tv outlet",
          "note": "aerial",
          "object": "od9rnd2c",
          "need": "tv-coax",
          "wall": "w1lh29ns",
          "status": "accepted",
          "made": {
            "point": "pbuq4lsy"
          }
        },
        {
          "id": "smxf0h7ur4srs",
          "key": "od9rnd2c:unit-power",
          "kind": "power",
          "x": 90,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 300,
          "count": 1,
          "label": "TV 1: socket",
          "note": "for the media devices in the unit",
          "object": "od9rnd2c",
          "need": "unit-power",
          "wall": "w1lh29ns",
          "status": "accepted",
          "made": {
            "point": "p3s88hnp"
          }
        },
        {
          "id": "smxf0h7ur5gmm",
          "key": "ok5xpinn:rad-flow",
          "kind": "heat",
          "x": 27.5,
          "y": 175,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 1: heating water",
          "note": "radiator flow",
          "object": "ok5xpinn",
          "need": "rad-flow",
          "wall": "w37pl1x0",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x73u8mlq"
            ]
          }
        },
        {
          "id": "smxf0h7ur6tlg",
          "key": "ok5xpinn:rad-return",
          "kind": "heat",
          "x": 27.5,
          "y": 265,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 1: heating water",
          "note": "radiator return",
          "object": "ok5xpinn",
          "need": "rad-return",
          "wall": "w37pl1x0",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x9xrgwio"
            ]
          }
        },
        {
          "id": "smxf0h7ur7uw9",
          "key": "o5p5qviu:lamp-power",
          "kind": "power",
          "x": 27.5,
          "y": 330,
          "nx": 1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Floor 1: socket",
          "note": "beside the lamp",
          "object": "o5p5qviu",
          "need": "lamp-power",
          "wall": "w37pl1x0",
          "status": "accepted",
          "made": {
            "point": "prxeq7v9"
          }
        },
        {
          "id": "smxf0h7ur878l",
          "key": "o4x50fpv:fridge-power",
          "kind": "power",
          "x": 555,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 400,
          "count": 1,
          "label": "Fridge-freez 1: socket",
          "note": "fridge socket (never switched off)",
          "object": "o4x50fpv",
          "need": "fridge-power",
          "wall": "wfz1yyec",
          "status": "accepted",
          "made": {
            "point": "pawkfysd"
          }
        },
        {
          "id": "smxf0h7ur9wd0",
          "key": "o3bffefu:sink-cold",
          "kind": "cold",
          "x": 604.5,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 550,
          "count": 1,
          "label": "Kitchen 1: cold water",
          "note": "tap, cold",
          "object": "o3bffefu",
          "need": "sink-cold",
          "wall": "wfz1yyec",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x7rghtxt"
            ]
          }
        },
        {
          "id": "smxf0h7urar6u",
          "key": "o3bffefu:sink-hot",
          "kind": "hot",
          "x": 616.5,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 550,
          "count": 1,
          "label": "Kitchen 1: hot water",
          "note": "tap, hot",
          "object": "o3bffefu",
          "need": "sink-hot",
          "wall": "wfz1yyec",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x7rghtxt"
            ]
          }
        },
        {
          "id": "smxf0h7urbn27",
          "key": "o3bffefu:sink-waste",
          "kind": "waste",
          "x": 610.5,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 450,
          "count": 1,
          "label": "Kitchen 1: waste",
          "note": "trap",
          "object": "o3bffefu",
          "need": "sink-waste",
          "wall": "wfz1yyec",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xjj4g5ek"
            ]
          }
        },
        {
          "id": "smxf0h7urc0ii",
          "key": "o3bffefu:counter-power",
          "kind": "power",
          "x": 604,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 2,
          "label": "Kitchen 1: socket",
          "note": "worktop sockets",
          "object": "o3bffefu",
          "need": "counter-power",
          "wall": "wfz1yyec",
          "status": "accepted",
          "made": {
            "point": "pamlj1qs"
          }
        },
        {
          "id": "smxf0h7urduqb",
          "key": "o4vnmlit:dw-power",
          "kind": "power",
          "x": 758,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: socket",
          "note": "beside the dishwasher",
          "object": "o4vnmlit",
          "need": "dw-power",
          "wall": "wfz1yyec",
          "status": "accepted",
          "made": {
            "point": "pg3fqtdq"
          }
        },
        {
          "id": "smxf0h7ureioz",
          "key": "o4vnmlit:dw-cold",
          "kind": "cold",
          "x": 758,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: cold water",
          "note": "water inlet",
          "object": "o4vnmlit",
          "need": "dw-cold",
          "wall": "wfz1yyec",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xhowzbw6"
            ]
          }
        },
        {
          "id": "smxf0h7urfhd9",
          "key": "o4vnmlit:dw-waste",
          "kind": "waste",
          "x": 758,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: waste",
          "note": "drain hose connection",
          "object": "o4vnmlit",
          "need": "dw-waste",
          "wall": "wfz1yyec",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xlsclsm2"
            ]
          }
        },
        {
          "id": "smxf0h7urglug",
          "key": "o7qhkjf5:hob-power",
          "kind": "power",
          "x": 780,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 600,
          "count": 1,
          "label": "Hob 1: socket",
          "note": "cooker connection (three phase hobs: 5 x 2.5 mm²), behind the hob",
          "object": "o7qhkjf5",
          "need": "hob-power",
          "wall": "wfz1yyec",
          "status": "accepted",
          "made": {
            "point": "pkgr51c2"
          }
        },
        {
          "id": "smxf0h7urh7o5",
          "key": "o61j4nzu:table-power",
          "kind": "power",
          "x": 812.5,
          "y": 204.99999999999997,
          "nx": -1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Dining 1: socket",
          "note": "floor or wall point for the table",
          "object": "o61j4nzu",
          "need": "table-power",
          "wall": "w97xk1qg",
          "status": "accepted",
          "made": {
            "point": "p5qmzhlp"
          }
        },
        {
          "id": "smxf0h7uri81s",
          "key": "oyw29ux7:rad-flow",
          "kind": "heat",
          "x": 812.5,
          "y": 226,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 2: heating water",
          "note": "radiator flow",
          "object": "oyw29ux7",
          "need": "rad-flow",
          "wall": "w97xk1qg",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xp6gy320"
            ]
          }
        },
        {
          "id": "smxf0h7urjh8f",
          "key": "oyw29ux7:rad-return",
          "kind": "heat",
          "x": 812.5,
          "y": 154,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 2: heating water",
          "note": "radiator return",
          "object": "oyw29ux7",
          "need": "rad-return",
          "wall": "w97xk1qg",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xnz0ysa3"
            ]
          }
        },
        {
          "id": "smxf0h7urkff8",
          "key": "o7mtx1q4:pendant-point",
          "kind": "light",
          "x": 700,
          "y": 240,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Pendant 1: light",
          "note": "ceiling light point",
          "object": "o7mtx1q4",
          "need": "pendant-point",
          "status": "accepted",
          "made": {
            "point": "p817glm5"
          }
        },
        {
          "id": "smxf0h7url536",
          "key": "oczckt7o:sockets",
          "kind": "power",
          "x": 53,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 2,
          "label": "Nightstand 1: socket",
          "note": "bedside sockets",
          "object": "oczckt7o",
          "need": "sockets",
          "wall": "w1lh29ns",
          "status": "accepted",
          "made": {
            "point": "pd7qg4qz"
          }
        },
        {
          "id": "smxf0h7urmzz8",
          "key": "oczckt7o:switch",
          "kind": "switch",
          "x": 53,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Nightstand 1: light switch",
          "note": "light switch within reach of the bed",
          "object": "oczckt7o",
          "need": "switch",
          "wall": "w1lh29ns",
          "status": "accepted",
          "made": {
            "point": "prvif6oe"
          }
        },
        {
          "id": "smxf0h7urnbss",
          "key": "oczckt7o:usb",
          "kind": "network",
          "x": 53,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Nightstand 1: network outlet",
          "note": "optional data point for a bedside hub",
          "object": "oczckt7o",
          "need": "usb",
          "wall": "w1lh29ns",
          "status": "accepted",
          "made": {
            "point": "p44zu4wv"
          }
        },
        {
          "id": "smxf0h7urou16",
          "key": "o1gp8ayb:sockets",
          "kind": "power",
          "x": 258,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 2,
          "label": "Nightstand 2: socket",
          "note": "bedside sockets",
          "object": "o1gp8ayb",
          "need": "sockets",
          "wall": "w1lh29ns",
          "status": "accepted",
          "made": {
            "point": "p8tsehmg"
          }
        },
        {
          "id": "smxf0h7urpgdx",
          "key": "o1gp8ayb:switch",
          "kind": "switch",
          "x": 258,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Nightstand 2: light switch",
          "note": "light switch within reach of the bed",
          "object": "o1gp8ayb",
          "need": "switch",
          "wall": "w1lh29ns",
          "status": "accepted",
          "made": {
            "point": "pmzlm7sj"
          }
        },
        {
          "id": "smxf0h7urqzsq",
          "key": "o1gp8ayb:usb",
          "kind": "network",
          "x": 258,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Nightstand 2: network outlet",
          "note": "optional data point for a bedside hub",
          "object": "o1gp8ayb",
          "need": "usb",
          "wall": "w1lh29ns",
          "status": "accepted",
          "made": {
            "point": "pr848c4l"
          }
        },
        {
          "id": "smxf0h7urrvbw",
          "key": "oqya5nhy:rad-flow",
          "kind": "heat",
          "x": 27.5,
          "y": 505,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 3: heating water",
          "note": "radiator flow",
          "object": "oqya5nhy",
          "need": "rad-flow",
          "wall": "w37pl1x0",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x7sidtpe"
            ]
          }
        },
        {
          "id": "smxf0h7urs2o4",
          "key": "oqya5nhy:rad-return",
          "kind": "heat",
          "x": 27.5,
          "y": 595,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 3: heating water",
          "note": "radiator return",
          "object": "oqya5nhy",
          "need": "rad-return",
          "wall": "w37pl1x0",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xlv221ni"
            ]
          }
        },
        {
          "id": "smxf0h7urtr36",
          "key": "oz8bw3cy:bath-cold",
          "kind": "cold",
          "x": 740,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Bath 1: cold water",
          "note": "bath tap, cold",
          "object": "oz8bw3cy",
          "need": "bath-cold",
          "wall": "w1lh29ns",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xib93kow"
            ]
          }
        },
        {
          "id": "smxf0h7uruv39",
          "key": "oz8bw3cy:bath-hot",
          "kind": "hot",
          "x": 750,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Bath 1: hot water",
          "note": "bath tap, hot",
          "object": "oz8bw3cy",
          "need": "bath-hot",
          "wall": "w1lh29ns",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xib93kow"
            ]
          }
        },
        {
          "id": "smxf0h7urvsvu",
          "key": "oz8bw3cy:bath-waste",
          "kind": "waste",
          "x": 745,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 120,
          "count": 1,
          "label": "Bath 1: waste",
          "note": "waste and overflow",
          "object": "oz8bw3cy",
          "need": "bath-waste",
          "wall": "w1lh29ns",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x7zpui60"
            ]
          }
        },
        {
          "id": "smxf0h7urw7vg",
          "key": "om50nwg7:wm-power",
          "kind": "power",
          "x": 812.5,
          "y": 528,
          "nx": -1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Washing 1: socket",
          "note": "beside the washing machine",
          "object": "om50nwg7",
          "need": "wm-power",
          "wall": "w97xk1qg",
          "status": "accepted",
          "made": {
            "point": "pl8kuxj1"
          }
        },
        {
          "id": "smxf0h7urxfp3",
          "key": "om50nwg7:wm-cold",
          "kind": "cold",
          "x": 812.5,
          "y": 528,
          "nx": -1,
          "ny": 0,
          "heightMm": 600,
          "count": 1,
          "label": "Washing 1: cold water",
          "note": "water inlet tap",
          "object": "om50nwg7",
          "need": "wm-cold",
          "wall": "w97xk1qg",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x1dhwcy2"
            ]
          }
        },
        {
          "id": "smxf0h7uryol8",
          "key": "om50nwg7:wm-waste",
          "kind": "waste",
          "x": 812.5,
          "y": 528,
          "nx": -1,
          "ny": 0,
          "heightMm": 600,
          "count": 1,
          "label": "Washing 1: waste",
          "note": "standpipe / drain",
          "object": "om50nwg7",
          "need": "wm-waste",
          "wall": "w97xk1qg",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x1n1s6kw"
            ]
          }
        },
        {
          "id": "smxf0h7urzx9n",
          "key": "odbhreco:wb-cold",
          "kind": "cold",
          "x": 656,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 550,
          "count": 1,
          "label": "Wash 1: cold water",
          "note": "basin tap, cold",
          "object": "odbhreco",
          "need": "wb-cold",
          "wall": "wtvmb9em",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xc3upexj"
            ]
          }
        },
        {
          "id": "smxf0h7ur10nnn",
          "key": "odbhreco:wb-hot",
          "kind": "hot",
          "x": 644,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 550,
          "count": 1,
          "label": "Wash 1: hot water",
          "note": "basin tap, hot",
          "object": "odbhreco",
          "need": "wb-hot",
          "wall": "wtvmb9em",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xc3upexj"
            ]
          }
        },
        {
          "id": "smxf0h7ur11hja",
          "key": "odbhreco:wb-waste",
          "kind": "waste",
          "x": 650,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 500,
          "count": 1,
          "label": "Wash 1: waste",
          "note": "trap",
          "object": "odbhreco",
          "need": "wb-waste",
          "wall": "wtvmb9em",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xbabx571"
            ]
          }
        },
        {
          "id": "smxf0h7ur12udr",
          "key": "odbhreco:wb-power",
          "kind": "power",
          "x": 595,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Wash 1: socket",
          "note": "shaver / hair dryer socket (not within 0.6 m of the basin)",
          "object": "odbhreco",
          "need": "wb-power",
          "wall": "wtvmb9em",
          "status": "accepted",
          "made": {
            "point": "pl6dwqa0"
          }
        },
        {
          "id": "smxf0h7ur135uz",
          "key": "odbhreco:wb-light",
          "kind": "light",
          "x": 650,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1900,
          "count": 1,
          "label": "Wash 1: light",
          "note": "mirror light",
          "object": "odbhreco",
          "need": "wb-light",
          "wall": "wtvmb9em",
          "status": "accepted",
          "made": {
            "point": "p4mr10jc"
          }
        },
        {
          "id": "smxf0h7ur14zyg",
          "key": "ov9lbu3p:wc-cold",
          "kind": "cold",
          "x": 719,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 250,
          "count": 1,
          "label": "WC 1: cold water",
          "note": "angle valve for the cistern",
          "object": "ov9lbu3p",
          "need": "wc-cold",
          "wall": "wtvmb9em",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xgcslboe"
            ]
          }
        },
        {
          "id": "smxf0h7ur15ea8",
          "key": "ov9lbu3p:wc-waste",
          "kind": "waste",
          "x": 719,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 180,
          "count": 1,
          "label": "WC 1: waste",
          "note": "110 mm outlet to the wall or floor",
          "object": "ov9lbu3p",
          "need": "wc-waste",
          "wall": "wtvmb9em",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xrc2fpzd"
            ]
          }
        },
        {
          "id": "smxf0h7ur16rkp",
          "key": "ohh01tva:tow-flow",
          "kind": "heat",
          "x": 812.5,
          "y": 585,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Towel 1: heating water",
          "note": "towel radiator flow",
          "object": "ohh01tva",
          "need": "tow-flow",
          "wall": "w97xk1qg",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xzp88bex"
            ]
          }
        },
        {
          "id": "smxf0h7ur17f38",
          "key": "ohh01tva:tow-return",
          "kind": "heat",
          "x": 812.5,
          "y": 545,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Towel 1: heating water",
          "note": "towel radiator return",
          "object": "ohh01tva",
          "need": "tow-return",
          "wall": "w97xk1qg",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xzdfcniz"
            ]
          }
        },
        {
          "id": "smxf0h7ur18pwi",
          "key": "o7jae14n:rad-flow",
          "kind": "heat",
          "x": 405,
          "y": 473,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 4: heating water",
          "note": "radiator flow",
          "object": "o7jae14n",
          "need": "rad-flow",
          "wall": "w1ixkt74",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xur4aj18"
            ]
          }
        },
        {
          "id": "smxf0h7ur199gm",
          "key": "o7jae14n:rad-return",
          "kind": "heat",
          "x": 405,
          "y": 514,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 4: heating water",
          "note": "radiator return",
          "object": "o7jae14n",
          "need": "rad-return",
          "wall": "w1ixkt74",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xvaqyeep"
            ]
          }
        },
        {
          "id": "smxf0h7ur1ay5y",
          "key": "ozvvjtrs:dh-power",
          "kind": "power",
          "x": 562.5,
          "y": 475,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "District 1: socket",
          "note": "controller and meter supply",
          "object": "ozvvjtrs",
          "need": "dh-power",
          "status": "accepted",
          "made": {
            "point": "p38eq3b1"
          }
        },
        {
          "id": "smxf0h7ur1bnea",
          "key": "ozvvjtrs:dh-flow",
          "kind": "heat",
          "x": 405,
          "y": 465,
          "nx": 1,
          "ny": 0,
          "heightMm": 0,
          "count": 1,
          "label": "District 1: heating water",
          "note": "heating flow",
          "object": "ozvvjtrs",
          "need": "dh-flow",
          "wall": "w1ixkt74",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xg4o9856"
            ]
          }
        },
        {
          "id": "smxf0h7ur1cits",
          "key": "ozvvjtrs:dh-return",
          "kind": "heat",
          "x": 405,
          "y": 480,
          "nx": 1,
          "ny": 0,
          "heightMm": 0,
          "count": 1,
          "label": "District 1: heating water",
          "note": "heating return",
          "object": "ozvvjtrs",
          "need": "dh-return",
          "wall": "w1ixkt74",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xgz48giz"
            ]
          }
        },
        {
          "id": "smxf0h7ur1dnte",
          "key": "ock32wvz:wh-cold",
          "kind": "cold",
          "x": 585,
          "y": 477,
          "nx": 1,
          "ny": 0,
          "heightMm": 120,
          "count": 1,
          "label": "Water 1: cold water",
          "note": "cold in, with safety group",
          "object": "ock32wvz",
          "need": "wh-cold",
          "wall": "wugnn7rt",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x7mo9gm0"
            ]
          }
        },
        {
          "id": "smxf0h7ur1e194",
          "key": "ock32wvz:wh-hot",
          "kind": "hot",
          "x": 585,
          "y": 459,
          "nx": 1,
          "ny": 0,
          "heightMm": 120,
          "count": 1,
          "label": "Water 1: hot water",
          "note": "hot out",
          "object": "ock32wvz",
          "need": "wh-hot",
          "wall": "wugnn7rt",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x7mo9gm0"
            ]
          }
        },
        {
          "id": "smxf0h7ur1fkdv",
          "key": "ock32wvz:wh-power",
          "kind": "power",
          "x": 585,
          "y": 468,
          "nx": 1,
          "ny": 0,
          "heightMm": 400,
          "count": 1,
          "label": "Water 1: socket",
          "note": "heater supply",
          "object": "ock32wvz",
          "need": "wh-power",
          "wall": "wugnn7rt",
          "status": "accepted",
          "made": {
            "point": "pjmbzswy"
          }
        },
        {
          "id": "smxf0h7ur1groq",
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
            "point": "pudyd5v8"
          }
        },
        {
          "id": "smxf0h7ur1hh2o",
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
            "point": "p127ymf6"
          }
        },
        {
          "id": "smxf0h7ur1i7ry",
          "key": "room:r20,20|20,360|400,360|500,20|500,360:switch:omeio1cf",
          "kind": "switch",
          "x": 395,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Living room: light switch",
          "note": "at the door, on the latch side",
          "wall": "w1lh29ns",
          "status": "accepted",
          "made": {
            "point": "p6tzar9v"
          }
        },
        {
          "id": "smxf0h7ur1jdlm",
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
          "wall": "wfz1yyec",
          "status": "accepted",
          "made": {
            "point": "p7wbr0ro"
          }
        },
        {
          "id": "smxf0h7ur1ko6i",
          "key": "room:r500,20|500,360|580,360|820,20|820,360:switch:oveqcu6d",
          "kind": "switch",
          "x": 595,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Kitchen: light switch",
          "note": "at the door, on the latch side",
          "wall": "w1lh29ns",
          "status": "accepted",
          "made": {
            "point": "p3cecks7"
          }
        },
        {
          "id": "smxf0h7ur1lur4",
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
          "wall": "w97xk1qg",
          "status": "accepted",
          "made": {
            "point": "pd3y85ih"
          }
        },
        {
          "id": "smxf0h7ur1mptd",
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
            "point": "ptccm8bg"
          }
        },
        {
          "id": "smxf0h7ur1nafn",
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
            "point": "pmvv2wip"
          }
        },
        {
          "id": "smxf0h7ur1oal0",
          "key": "room:r20,360|20,680|400,360|400,680:switch:og040523",
          "kind": "switch",
          "x": 395,
          "y": 625,
          "nx": -1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Bedroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "w1ixkt74",
          "status": "accepted",
          "made": {
            "point": "pag1kkwb"
          }
        },
        {
          "id": "smxf0h7ur1pc1j",
          "key": "room:r20,360|20,680|400,360|400,680:switch:omeio1cf",
          "kind": "switch",
          "x": 395,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Bedroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "w1lh29ns",
          "status": "accepted",
          "made": {
            "point": "pb79gxx8"
          }
        },
        {
          "id": "smxf0h7ur1qgd1",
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
          "wall": "wtvmb9em",
          "status": "accepted",
          "made": {
            "point": "p0xx3s2l"
          }
        },
        {
          "id": "smxf0h7ur1rpnl",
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
          "wall": "w37pl1x0",
          "status": "accepted",
          "made": {
            "point": "pglx51nj"
          }
        },
        {
          "id": "smxf0h7ur1sbg9",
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
            "point": "p4j1ltaa"
          }
        },
        {
          "id": "smxf0h7ur1tfw6",
          "key": "room:r400,360|400,680|500,360|580,360|580,680:switch:o5kxthls",
          "kind": "switch",
          "x": 550,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "wtvmb9em",
          "status": "accepted",
          "made": {
            "point": "pqhqzgiy"
          }
        },
        {
          "id": "smxf0h7ur1u0md",
          "key": "room:r400,360|400,680|500,360|580,360|580,680:switch:og040523",
          "kind": "switch",
          "x": 405,
          "y": 625,
          "nx": 1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "w1ixkt74",
          "status": "accepted",
          "made": {
            "point": "psit3ksx"
          }
        },
        {
          "id": "smxf0h7ur1veis",
          "key": "room:r400,360|400,680|500,360|580,360|580,680:switch:ox2zv4t3",
          "kind": "switch",
          "x": 575,
          "y": 520,
          "nx": -1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "wugnn7rt",
          "status": "accepted",
          "made": {
            "point": "pptmrm3r"
          }
        },
        {
          "id": "smxf0h7ur1wm2q",
          "key": "room:r580,360|580,680|820,360|820,680:switch:ox2zv4t3",
          "kind": "switch",
          "x": 585,
          "y": 520,
          "nx": 1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Bathroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "wugnn7rt",
          "status": "accepted",
          "made": {
            "point": "pnrf7jqx"
          }
        },
        {
          "id": "smxf0h7ur1xyjt",
          "key": "room:r580,360|580,680|820,360|820,680:switch:oveqcu6d",
          "kind": "switch",
          "x": 595,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Bathroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "w1lh29ns",
          "status": "accepted",
          "made": {
            "point": "pb3881gh"
          }
        }
      ]
    }
  ],
  "plumbingPanels": [
    {
      "id": "wpx75llcv",
      "name": "Water panel",
      "code": "WP1",
      "floor": "3rd floor",
      "room": "Hall",
      "devices": [
        {
          "id": "dw843rbj",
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
            "pipe": "ppxyl4r9g"
          },
          "rot": 180
        },
        {
          "id": "dgnq13mi",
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
            "pipe": "ppo2hxbkx"
          },
          "rot": 180
        },
        {
          "id": "dbquj8fm",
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
            "pipe": "ppksbtosp"
          },
          "rot": 180
        },
        {
          "id": "dv8lhfyo",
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
            "pipe": "ppezua2uw"
          },
          "rot": 180
        },
        {
          "id": "dsetetsw",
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
            "pipe": "ppe9fqnrn"
          },
          "rot": 180
        },
        {
          "id": "dz8c3z1t",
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
            "pipe": "ppx65j949"
          },
          "rot": 180
        },
        {
          "id": "d6y8pkpy",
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
            "pipe": "pp6sh2pj9"
          },
          "rot": 180
        },
        {
          "id": "ds3a8fpj",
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
          "id": "d4k6c2md",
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
          "id": "dwdbmvsy",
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
          "id": "dhagtaun",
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
          "id": "dygn2cjc",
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
          "id": "d08fzztg",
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
          "id": "dp8qxdfv",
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
          "id": "dro892yk",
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
          "id": "dpiuex24",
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
          "id": "dkftq6xi",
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
          "id": "dsvadp9m",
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
          "id": "dhqmiv22",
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
          "id": "dfay3pnu",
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
          "id": "dsg5mpuz",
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
          "id": "d3lnihua",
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
          "id": "drc2wfva",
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
          "id": "dnmv3bwy",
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
          "id": "dyvve76a",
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
          "id": "dc1v5rfk",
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
          "id": "d2h7yiye",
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
          "id": "dyjrl2r4",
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
          "id": "d39vy1qg",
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
          "id": "dlzwai7o",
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
          "id": "dpqerv7f",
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
          "id": "d3qnxaae",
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
          "id": "dhnuz6wb",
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
          "id": "d616fng9",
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
          "id": "dk1ujd4z",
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
          "id": "dcr1jajp",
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
          "id": "wq6jph2pv",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dwdbmvsy",
            "port": "a"
          },
          "to": {
            "device": "d4k6c2md",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqhcrdytk",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dwdbmvsy",
            "port": "b"
          },
          "to": {
            "device": "dhagtaun",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wqpzsptyk",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dygn2cjc",
            "port": "a"
          },
          "to": {
            "device": "dhagtaun",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqg3rkfef",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d08fzztg",
            "port": "a"
          },
          "to": {
            "device": "dygn2cjc",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqoyu209g",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dp8qxdfv",
            "port": "a"
          },
          "to": {
            "device": "d08fzztg",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqedmxjdi",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dp8qxdfv",
            "port": "b"
          },
          "to": {
            "device": "dro892yk",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wqdv90tjr",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dpiuex24",
            "port": "a"
          },
          "to": {
            "device": "dro892yk",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq64df8ih",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dpiuex24",
            "port": "b"
          },
          "to": {
            "device": "dkftq6xi",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wqlymabs8",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dsvadp9m",
            "port": "a"
          },
          "to": {
            "device": "dkftq6xi",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqmhm791x",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dsvadp9m",
            "port": "b"
          },
          "to": {
            "device": "dhqmiv22",
            "port": "in"
          },
          "rigid": true
        },
        {
          "id": "wqpsr7zyj",
          "service": "cold",
          "material": "copper",
          "dn": 35,
          "from": {
            "device": "ds3a8fpj",
            "port": "out"
          },
          "to": {
            "device": "dyvve76a",
            "port": "a"
          }
        },
        {
          "id": "wq17g2f28",
          "service": "cold",
          "material": "pex-al",
          "dn": 25,
          "from": {
            "device": "dc1v5rfk",
            "port": "a"
          },
          "to": {
            "device": "dw843rbj",
            "port": "p"
          }
        },
        {
          "id": "wqno8gs0u",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dsg5mpuz",
            "port": "in"
          },
          "to": {
            "device": "dfay3pnu",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqi8iis3v",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "d2h7yiye",
            "port": "a"
          },
          "to": {
            "device": "dgnq13mi",
            "port": "p"
          }
        },
        {
          "id": "wq9af4348",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "dyjrl2r4",
            "port": "a"
          },
          "to": {
            "device": "dbquj8fm",
            "port": "p"
          }
        },
        {
          "id": "wqvewtbst",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d39vy1qg",
            "port": "a"
          },
          "to": {
            "device": "dlzwai7o",
            "port": "a"
          }
        },
        {
          "id": "wq71kr2cx",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dpqerv7f",
            "port": "a"
          },
          "to": {
            "device": "d3qnxaae",
            "port": "a"
          }
        },
        {
          "id": "wql6xvgj9",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dhnuz6wb",
            "port": "a"
          },
          "to": {
            "device": "dv8lhfyo",
            "port": "p"
          }
        },
        {
          "id": "wquobzyp6",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d616fng9",
            "port": "a"
          },
          "to": {
            "device": "dz8c3z1t",
            "port": "p"
          }
        },
        {
          "id": "wq5422gs3",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dk1ujd4z",
            "port": "a"
          },
          "to": {
            "device": "dsetetsw",
            "port": "p"
          }
        },
        {
          "id": "wqbq5uhp4",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dcr1jajp",
            "port": "a"
          },
          "to": {
            "device": "d6y8pkpy",
            "port": "p"
          }
        },
        {
          "id": "wqpnqa7nj",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d4k6c2md",
            "port": "a"
          },
          "to": {
            "device": "dyvve76a",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqcswuyx2",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dhqmiv22",
            "port": "o1"
          },
          "to": {
            "device": "dc1v5rfk",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqcutl8qc",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dsg5mpuz",
            "port": "o1"
          },
          "to": {
            "device": "d2h7yiye",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqwc8vvqv",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dsg5mpuz",
            "port": "o2"
          },
          "to": {
            "device": "dyjrl2r4",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wquow669i",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dnmv3bwy",
            "port": "flow"
          },
          "to": {
            "device": "d39vy1qg",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wquu1behl",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3lnihua",
            "port": "in"
          },
          "to": {
            "device": "dlzwai7o",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq11833pq",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dnmv3bwy",
            "port": "return"
          },
          "to": {
            "device": "dpqerv7f",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq5gwi9cp",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "drc2wfva",
            "port": "in"
          },
          "to": {
            "device": "d3qnxaae",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqoiu1zec",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3lnihua",
            "port": "o1"
          },
          "to": {
            "device": "dhnuz6wb",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqp0gzvqz",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3lnihua",
            "port": "o2"
          },
          "to": {
            "device": "d616fng9",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqeb8muz3",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "drc2wfva",
            "port": "o1"
          },
          "to": {
            "device": "dk1ujd4z",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqr13qqx3",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "drc2wfva",
            "port": "o2"
          },
          "to": {
            "device": "dcr1jajp",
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
