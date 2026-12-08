{
  "format": "homecraft",
  "version": 2,
  "name": "Apartment",
  "author": "HomeCraft examples",
  "revision": "A",
  "created": "2026-12-08T16:35:34.085Z",
  "modified": "2026-12-08T16:35:34.654Z",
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
      "id": "pqnmi5zl",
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
          "id": "i0htzny0",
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
            "circuit": "czao3ynq"
          }
        },
        {
          "id": "i9ibzzlr",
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
            "circuit": "c7x0e4zm"
          }
        },
        {
          "id": "izvnal5x",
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
            "circuit": "c4hwch2e"
          }
        },
        {
          "id": "ih57i8mu",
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
            "circuit": "c1fbyv9q"
          }
        },
        {
          "id": "izy0ce4w",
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
            "circuit": "cg5b0re0"
          }
        },
        {
          "id": "icheyyiw",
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
            "circuit": "c3d32haw"
          }
        },
        {
          "id": "i4mbysee",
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
            "circuit": "cok83p9k"
          }
        },
        {
          "id": "ishe28ot",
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
            "circuit": "cx14mqq6"
          }
        },
        {
          "id": "ig03bna6",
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
            "circuit": "cykb8se1"
          }
        },
        {
          "id": "ivm2flqq",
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
            "circuit": "cib3qrg1"
          }
        },
        {
          "id": "imuvtw5a",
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
          "note": "3x1.5 mm², 1 outlet, about 3.3 m, 3rd floor",
          "link": {
            "circuit": "coak5jn8"
          }
        },
        {
          "id": "i05iai1g",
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
            "circuit": "cf6sieto"
          }
        },
        {
          "id": "i33nk5hs",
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
            "circuit": "c063fcvy"
          }
        },
        {
          "id": "i8zm6peh",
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
            "circuit": "c0bw2amn"
          }
        },
        {
          "id": "ixakkmtj",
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
            "circuit": "cecw2od3"
          }
        },
        {
          "id": "i2gjwy87",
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
            "circuit": "plumb:d8syq0rf"
          }
        },
        {
          "id": "i7v651g3",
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
          "id": "i68y0te3",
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
          "id": "iubqzsx3",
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
          "id": "ipcn5t1j",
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
          "id": "isco5lvc",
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
          "id": "ip3nco6g",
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
          "id": "i7ksps6n",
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
          "id": "ig2it3o4",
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
          "id": "i9lxcm64",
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
          "id": "itcpvni4",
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
          "id": "iyv3p7jc",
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
          "id": "il9nt6yl",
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
          "id": "ihn6ci94",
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
          "id": "igm9ni56",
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
          "id": "iy2b9mv3",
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
          "id": "iqu5geox",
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
          "id": "il7v5sf5",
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
          "id": "iewf7roi",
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
          "id": "ic6y24n3",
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
          "id": "i9fjzadg",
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
          "id": "iuy6fdkn",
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
          "id": "i0pvf6cx",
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
          "id": "ws2nogzt",
          "from": {
            "item": "i7v651g3",
            "terminal": "L1"
          },
          "to": {
            "item": "i68y0te3",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w078foj4",
          "from": {
            "item": "i7v651g3",
            "terminal": "L2"
          },
          "to": {
            "item": "i68y0te3",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w5oka84p",
          "from": {
            "item": "i7v651g3",
            "terminal": "L3"
          },
          "to": {
            "item": "i68y0te3",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wxd6zd44",
          "from": {
            "item": "i7v651g3",
            "terminal": "N"
          },
          "to": {
            "item": "i68y0te3",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wx9ic722",
          "from": {
            "item": "i7v651g3",
            "terminal": "PE"
          },
          "to": {
            "item": "ipcn5t1j",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w5gy35j7",
          "from": {
            "item": "i68y0te3",
            "terminal": "B0"
          },
          "to": {
            "item": "isco5lvc",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w1burhhv",
          "from": {
            "item": "i68y0te3",
            "terminal": "B1"
          },
          "to": {
            "item": "isco5lvc",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w2s1z393",
          "from": {
            "item": "i68y0te3",
            "terminal": "B2"
          },
          "to": {
            "item": "isco5lvc",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wjt0aj0x",
          "from": {
            "item": "i68y0te3",
            "terminal": "B3"
          },
          "to": {
            "item": "isco5lvc",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w2zll5ny",
          "from": {
            "item": "isco5lvc",
            "terminal": "B3"
          },
          "to": {
            "item": "iubqzsx3",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wh8ovuwd",
          "from": {
            "item": "isco5lvc",
            "terminal": "B0"
          },
          "to": {
            "item": "ip3nco6g",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w84z5k1u",
          "from": {
            "item": "ip3nco6g",
            "terminal": "B0"
          },
          "to": {
            "item": "i0htzny0",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w1se7kaw",
          "from": {
            "item": "iubqzsx3",
            "terminal": "B1"
          },
          "to": {
            "item": "i0htzny0",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wn68juwj",
          "from": {
            "item": "ipcn5t1j",
            "terminal": "B1"
          },
          "to": {
            "item": "i0htzny0",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wnrab5xy",
          "from": {
            "item": "isco5lvc",
            "terminal": "B1"
          },
          "to": {
            "item": "i7ksps6n",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w80q1l8l",
          "from": {
            "item": "i7ksps6n",
            "terminal": "B0"
          },
          "to": {
            "item": "i9ibzzlr",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w3ah6rhs",
          "from": {
            "item": "iubqzsx3",
            "terminal": "B2"
          },
          "to": {
            "item": "i9ibzzlr",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wswew0k1",
          "from": {
            "item": "ipcn5t1j",
            "terminal": "B2"
          },
          "to": {
            "item": "i9ibzzlr",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wh8dp9hp",
          "from": {
            "item": "isco5lvc",
            "terminal": "B2"
          },
          "to": {
            "item": "ig2it3o4",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wdm8iql0",
          "from": {
            "item": "ig2it3o4",
            "terminal": "B0"
          },
          "to": {
            "item": "izvnal5x",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wznzafon",
          "from": {
            "item": "iubqzsx3",
            "terminal": "B3"
          },
          "to": {
            "item": "izvnal5x",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wv6pzd2b",
          "from": {
            "item": "ipcn5t1j",
            "terminal": "B3"
          },
          "to": {
            "item": "izvnal5x",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w5nno1gh",
          "from": {
            "item": "isco5lvc",
            "terminal": "B0"
          },
          "to": {
            "item": "i9lxcm64",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "waaa6c42",
          "from": {
            "item": "i9lxcm64",
            "terminal": "B0"
          },
          "to": {
            "item": "ih57i8mu",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wtwblgnf",
          "from": {
            "item": "iubqzsx3",
            "terminal": "B4"
          },
          "to": {
            "item": "ih57i8mu",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wlh58jf3",
          "from": {
            "item": "ipcn5t1j",
            "terminal": "B4"
          },
          "to": {
            "item": "ih57i8mu",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wsjwxqoc",
          "from": {
            "item": "isco5lvc",
            "terminal": "B1"
          },
          "to": {
            "item": "itcpvni4",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wjustgis",
          "from": {
            "item": "itcpvni4",
            "terminal": "B0"
          },
          "to": {
            "item": "izy0ce4w",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wih5n8aj",
          "from": {
            "item": "iubqzsx3",
            "terminal": "B5"
          },
          "to": {
            "item": "izy0ce4w",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wkbiqyhp",
          "from": {
            "item": "ipcn5t1j",
            "terminal": "B5"
          },
          "to": {
            "item": "izy0ce4w",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wiq814bx",
          "from": {
            "item": "isco5lvc",
            "terminal": "B2"
          },
          "to": {
            "item": "iyv3p7jc",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "ww4360m2",
          "from": {
            "item": "iyv3p7jc",
            "terminal": "B0"
          },
          "to": {
            "item": "icheyyiw",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wri0fi93",
          "from": {
            "item": "iubqzsx3",
            "terminal": "B6"
          },
          "to": {
            "item": "icheyyiw",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wdigvdvx",
          "from": {
            "item": "ipcn5t1j",
            "terminal": "B6"
          },
          "to": {
            "item": "icheyyiw",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w49wefz7",
          "from": {
            "item": "isco5lvc",
            "terminal": "B0"
          },
          "to": {
            "item": "il9nt6yl",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wy2qa9gr",
          "from": {
            "item": "il9nt6yl",
            "terminal": "B0"
          },
          "to": {
            "item": "i4mbysee",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w7l2ivpo",
          "from": {
            "item": "iubqzsx3",
            "terminal": "B7"
          },
          "to": {
            "item": "i4mbysee",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w05sct48",
          "from": {
            "item": "ipcn5t1j",
            "terminal": "B7"
          },
          "to": {
            "item": "i4mbysee",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wfqkue6p",
          "from": {
            "item": "isco5lvc",
            "terminal": "B1"
          },
          "to": {
            "item": "ihn6ci94",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wyj6izo2",
          "from": {
            "item": "ihn6ci94",
            "terminal": "B0"
          },
          "to": {
            "item": "ishe28ot",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "whw6k0jg",
          "from": {
            "item": "iubqzsx3",
            "terminal": "B8"
          },
          "to": {
            "item": "ishe28ot",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wy8odr8p",
          "from": {
            "item": "ipcn5t1j",
            "terminal": "B8"
          },
          "to": {
            "item": "ishe28ot",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wwfrc8zz",
          "from": {
            "item": "i68y0te3",
            "terminal": "B0"
          },
          "to": {
            "item": "igm9ni56",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "whi5jbmo",
          "from": {
            "item": "i68y0te3",
            "terminal": "B1"
          },
          "to": {
            "item": "igm9ni56",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w02fjo7e",
          "from": {
            "item": "i68y0te3",
            "terminal": "B2"
          },
          "to": {
            "item": "igm9ni56",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wctkz529",
          "from": {
            "item": "i68y0te3",
            "terminal": "B3"
          },
          "to": {
            "item": "igm9ni56",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wslz7o1q",
          "from": {
            "item": "igm9ni56",
            "terminal": "B3"
          },
          "to": {
            "item": "iubqzsx3",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "ww5lkjgm",
          "from": {
            "item": "igm9ni56",
            "terminal": "B2"
          },
          "to": {
            "item": "iy2b9mv3",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wcmbyl9z",
          "from": {
            "item": "iy2b9mv3",
            "terminal": "B0"
          },
          "to": {
            "item": "ig03bna6",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wwz177uo",
          "from": {
            "item": "iubqzsx3",
            "terminal": "B9"
          },
          "to": {
            "item": "ig03bna6",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wbhy2q7s",
          "from": {
            "item": "ipcn5t1j",
            "terminal": "B9"
          },
          "to": {
            "item": "ig03bna6",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wspc86ta",
          "from": {
            "item": "igm9ni56",
            "terminal": "B0"
          },
          "to": {
            "item": "iqu5geox",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wjnys5th",
          "from": {
            "item": "iqu5geox",
            "terminal": "B0"
          },
          "to": {
            "item": "ivm2flqq",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w8tycgmq",
          "from": {
            "item": "iubqzsx3",
            "terminal": "B10"
          },
          "to": {
            "item": "ivm2flqq",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wyf93wfw",
          "from": {
            "item": "ipcn5t1j",
            "terminal": "B10"
          },
          "to": {
            "item": "ivm2flqq",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wyv0hr1t",
          "from": {
            "item": "igm9ni56",
            "terminal": "B1"
          },
          "to": {
            "item": "il7v5sf5",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w9wg3g9l",
          "from": {
            "item": "il7v5sf5",
            "terminal": "B0"
          },
          "to": {
            "item": "imuvtw5a",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w71lstgz",
          "from": {
            "item": "iubqzsx3",
            "terminal": "B11"
          },
          "to": {
            "item": "imuvtw5a",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wnthmg3c",
          "from": {
            "item": "ipcn5t1j",
            "terminal": "B11"
          },
          "to": {
            "item": "imuvtw5a",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wqqrnpl7",
          "from": {
            "item": "igm9ni56",
            "terminal": "B2"
          },
          "to": {
            "item": "iewf7roi",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wn3sgaej",
          "from": {
            "item": "iewf7roi",
            "terminal": "B0"
          },
          "to": {
            "item": "i05iai1g",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wit47fpl",
          "from": {
            "item": "iubqzsx3",
            "terminal": "B12"
          },
          "to": {
            "item": "i05iai1g",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wgv98o1y",
          "from": {
            "item": "ipcn5t1j",
            "terminal": "B12"
          },
          "to": {
            "item": "i05iai1g",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w2d5ku5g",
          "from": {
            "item": "igm9ni56",
            "terminal": "B0"
          },
          "to": {
            "item": "ic6y24n3",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w8thxf29",
          "from": {
            "item": "ic6y24n3",
            "terminal": "B0"
          },
          "to": {
            "item": "i33nk5hs",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wzwibjbc",
          "from": {
            "item": "iubqzsx3",
            "terminal": "B13"
          },
          "to": {
            "item": "i33nk5hs",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w0kvk9ig",
          "from": {
            "item": "ipcn5t1j",
            "terminal": "B13"
          },
          "to": {
            "item": "i33nk5hs",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wbdnjahu",
          "from": {
            "item": "igm9ni56",
            "terminal": "B1"
          },
          "to": {
            "item": "i9fjzadg",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wsk4q3p5",
          "from": {
            "item": "i9fjzadg",
            "terminal": "B0"
          },
          "to": {
            "item": "i8zm6peh",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wktbjtfz",
          "from": {
            "item": "iubqzsx3",
            "terminal": "B14"
          },
          "to": {
            "item": "i8zm6peh",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wom8nmqu",
          "from": {
            "item": "ipcn5t1j",
            "terminal": "B14"
          },
          "to": {
            "item": "i8zm6peh",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wt2z31nm",
          "from": {
            "item": "igm9ni56",
            "terminal": "B2"
          },
          "to": {
            "item": "iuy6fdkn",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wrplk8ja",
          "from": {
            "item": "iuy6fdkn",
            "terminal": "B0"
          },
          "to": {
            "item": "ixakkmtj",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wn9l3ojs",
          "from": {
            "item": "iubqzsx3",
            "terminal": "B15"
          },
          "to": {
            "item": "ixakkmtj",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "we6j2rbh",
          "from": {
            "item": "ipcn5t1j",
            "terminal": "B15"
          },
          "to": {
            "item": "ixakkmtj",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wuexc1wz",
          "from": {
            "item": "igm9ni56",
            "terminal": "B0"
          },
          "to": {
            "item": "i0pvf6cx",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "womlz7eg",
          "from": {
            "item": "i0pvf6cx",
            "terminal": "B0"
          },
          "to": {
            "item": "i2gjwy87",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w9lldni9",
          "from": {
            "item": "iubqzsx3",
            "terminal": "B16"
          },
          "to": {
            "item": "i2gjwy87",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wlvsfxuh",
          "from": {
            "item": "ipcn5t1j",
            "terminal": "B16"
          },
          "to": {
            "item": "i2gjwy87",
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
      "id": "p5ireywh",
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
          "id": "i1dyjw75",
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
          "id": "ijj5hn37",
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
            "circuit": "cavg8swi",
            "point": "pwqd3rkk",
            "port": 0
          }
        },
        {
          "id": "imldty0h",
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
            "circuit": "cavg8swi",
            "point": "pr5vb8jd",
            "port": 0
          }
        },
        {
          "id": "inxb8c5m",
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
            "circuit": "cavg8swi",
            "point": "puki5a78",
            "port": 0
          }
        },
        {
          "id": "ibjq8xsx",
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
            "circuit": "co49awba",
            "point": "pkllp37m",
            "port": 0
          }
        }
      ],
      "wires": [
        {
          "id": "wx81wdlq",
          "from": {
            "item": "ijj5hn37",
            "terminal": "port"
          },
          "to": {
            "item": "i1dyjw75",
            "terminal": "P0_0"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ1"
        },
        {
          "id": "w0m172fw",
          "from": {
            "item": "imldty0h",
            "terminal": "port"
          },
          "to": {
            "item": "i1dyjw75",
            "terminal": "P0_1"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ2"
        },
        {
          "id": "w1o30t72",
          "from": {
            "item": "inxb8c5m",
            "terminal": "port"
          },
          "to": {
            "item": "i1dyjw75",
            "terminal": "P0_2"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ3"
        },
        {
          "id": "w0eryzwh",
          "from": {
            "item": "ibjq8xsx",
            "terminal": "port"
          },
          "to": {
            "item": "i1dyjw75",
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
      "id": "ffy332ux",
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
          "id": "pcz9lwkn",
          "kind": "socket",
          "x": 450,
          "y": 28,
          "label": "S1",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "of03n2r5",
            "need": "sockets"
          },
          "note": "beside the sofa"
        },
        {
          "id": "px8mqssm",
          "kind": "socket",
          "x": 150,
          "y": 355,
          "label": "S2",
          "layer": "walls",
          "count": 3,
          "watts": 150,
          "heightMm": 1000,
          "source": {
            "object": "oy1nf5fa",
            "need": "tv-power"
          },
          "note": "behind the TV"
        },
        {
          "id": "pwqd3rkk",
          "kind": "network",
          "x": 165,
          "y": 355,
          "label": "RJ1",
          "layer": "walls",
          "heightMm": 1000,
          "source": {
            "object": "oy1nf5fa",
            "need": "tv-net"
          },
          "note": "TV / media network"
        },
        {
          "id": "pkllp37m",
          "kind": "tv",
          "x": 135,
          "y": 355,
          "label": "TV1",
          "layer": "walls",
          "heightMm": 1000,
          "source": {
            "object": "oy1nf5fa",
            "need": "tv-coax"
          },
          "note": "aerial"
        },
        {
          "id": "pct6e6dg",
          "kind": "socket",
          "x": 90,
          "y": 355,
          "label": "S3",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "oy1nf5fa",
            "need": "unit-power"
          },
          "note": "for the media devices in the unit"
        },
        {
          "id": "pq1zbboq",
          "kind": "socket",
          "x": 28,
          "y": 330,
          "label": "S4",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "oc9jttz2",
            "need": "lamp-power"
          },
          "note": "beside the lamp"
        },
        {
          "id": "p3ivegsm",
          "kind": "socket",
          "x": 555,
          "y": 28,
          "label": "S5",
          "layer": "walls",
          "watts": 150,
          "heightMm": 400,
          "source": {
            "object": "omwt95bv",
            "need": "fridge-power"
          },
          "note": "fridge socket (never switched off)"
        },
        {
          "id": "pmqkt7oz",
          "kind": "socket",
          "x": 604,
          "y": 28,
          "label": "S6",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 1100,
          "source": {
            "object": "oxp2tb9h",
            "need": "counter-power"
          },
          "note": "worktop sockets"
        },
        {
          "id": "peu92gxd",
          "kind": "socket",
          "x": 758,
          "y": 28,
          "label": "S7",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "olmli8eq",
            "need": "dw-power"
          },
          "note": "beside the dishwasher"
        },
        {
          "id": "pduk5bv0",
          "kind": "socket",
          "x": 780,
          "y": 28,
          "label": "S8",
          "layer": "walls",
          "watts": 150,
          "heightMm": 600,
          "source": {
            "object": "okhhgtpm",
            "need": "hob-power"
          },
          "note": "cooker connection (three phase hobs: 5 x 2.5 mm²), behind the hob"
        },
        {
          "id": "pxtjibht",
          "kind": "socket",
          "x": 813,
          "y": 205,
          "label": "S9",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "onoyovzd",
            "need": "table-power"
          },
          "note": "floor or wall point for the table"
        },
        {
          "id": "pojltdb2",
          "kind": "light",
          "x": 700,
          "y": 240,
          "label": "L1",
          "layer": "ceiling",
          "watts": 60,
          "source": {
            "object": "otubc1j6",
            "need": "pendant-point"
          },
          "note": "ceiling light point"
        },
        {
          "id": "po280xv9",
          "kind": "socket",
          "x": 53,
          "y": 365,
          "label": "S10",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 650,
          "source": {
            "object": "o0t4qbpw",
            "need": "sockets"
          },
          "note": "bedside sockets"
        },
        {
          "id": "p2p1mvku",
          "kind": "switch",
          "x": 53,
          "y": 365,
          "label": "SW1",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "source": {
            "object": "o0t4qbpw",
            "need": "switch"
          },
          "note": "light switch within reach of the bed"
        },
        {
          "id": "pr5vb8jd",
          "kind": "network",
          "x": 53,
          "y": 365,
          "label": "RJ2",
          "layer": "walls",
          "heightMm": 650,
          "source": {
            "object": "o0t4qbpw",
            "need": "usb"
          },
          "note": "optional data point for a bedside hub"
        },
        {
          "id": "pjw37cs1",
          "kind": "socket",
          "x": 258,
          "y": 365,
          "label": "S11",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 650,
          "source": {
            "object": "o0hxxjlb",
            "need": "sockets"
          },
          "note": "bedside sockets"
        },
        {
          "id": "p4m86hsp",
          "kind": "switch",
          "x": 258,
          "y": 365,
          "label": "SW2",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "source": {
            "object": "o0hxxjlb",
            "need": "switch"
          },
          "note": "light switch within reach of the bed"
        },
        {
          "id": "puki5a78",
          "kind": "network",
          "x": 258,
          "y": 365,
          "label": "RJ3",
          "layer": "walls",
          "heightMm": 650,
          "source": {
            "object": "o0hxxjlb",
            "need": "usb"
          },
          "note": "optional data point for a bedside hub"
        },
        {
          "id": "ps7u2t35",
          "kind": "socket",
          "x": 813,
          "y": 528,
          "label": "S12",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "obnw3xza",
            "need": "wm-power"
          },
          "note": "beside the washing machine"
        },
        {
          "id": "p28e58a8",
          "kind": "socket",
          "x": 595,
          "y": 673,
          "label": "S13",
          "layer": "walls",
          "watts": 150,
          "heightMm": 1100,
          "source": {
            "object": "ooqymrwp",
            "need": "wb-power"
          },
          "note": "shaver / hair dryer socket (not within 0.6 m of the basin)"
        },
        {
          "id": "pxmcleca",
          "kind": "light",
          "x": 650,
          "y": 673,
          "label": "L2",
          "layer": "ceiling",
          "watts": 60,
          "heightMm": 1900,
          "source": {
            "object": "ooqymrwp",
            "need": "wb-light"
          },
          "note": "mirror light"
        },
        {
          "id": "pef7w19s",
          "kind": "socket",
          "x": 563,
          "y": 475,
          "label": "S14",
          "layer": "walls",
          "watts": 150,
          "heightMm": 2500,
          "source": {
            "object": "o6tn2tyn",
            "need": "dh-power"
          },
          "note": "controller and meter supply"
        },
        {
          "id": "pzew2gtd",
          "kind": "socket",
          "x": 585,
          "y": 468,
          "label": "S15",
          "layer": "walls",
          "watts": 150,
          "heightMm": 400,
          "source": {
            "object": "o68ysskl",
            "need": "wh-power"
          },
          "note": "heater supply"
        },
        {
          "id": "payuh4jj",
          "kind": "light",
          "x": 140,
          "y": 190,
          "label": "L3",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pl0ybph8",
          "kind": "light",
          "x": 380,
          "y": 190,
          "label": "L4",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "p8r7dja3",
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
          "id": "pitlxsxd",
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
          "id": "p61qqgat",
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
          "id": "pro6ipz3",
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
          "id": "p1uoil1h",
          "kind": "light",
          "x": 115,
          "y": 520,
          "label": "L5",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "p5zmh7kz",
          "kind": "light",
          "x": 305,
          "y": 520,
          "label": "L6",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pmlo5goh",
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
          "id": "p30kpu0q",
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
          "id": "pbk2j5sq",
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
          "id": "pz7gxjp0",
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
          "id": "pokrnvvz",
          "kind": "light",
          "x": 490,
          "y": 520,
          "label": "L7",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pkdocevf",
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
          "id": "pmi930mc",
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
          "id": "pns9xkli",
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
          "id": "p02t7cqz",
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
          "id": "p5xq3uiv",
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
          "id": "mkqprc87",
          "panelId": "pqnmi5zl",
          "x": 408,
          "y": 630
        },
        {
          "id": "mll8x5uy",
          "panelId": "p5ireywh",
          "x": 408,
          "y": 430
        }
      ],
      "circuits": [
        {
          "id": "czao3ynq",
          "name": "Lighting: Kitchen",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pojltdb2"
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
              "point": "p61qqgat"
            }
          ],
          "layer": "ceiling",
          "panel": "mkqprc87",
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
                "wall": "w6t0c97l",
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
                "wall": "w6t0c97l",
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
                "wall": "wyvj1qdt",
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
          "id": "c7x0e4zm",
          "name": "Lighting: Bedroom",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "p2p1mvku"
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
              "point": "p1uoil1h"
            },
            {
              "point": "p5zmh7kz"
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
              "point": "pmlo5goh"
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
              "point": "p30kpu0q"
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
              "point": "p4m86hsp"
            }
          ],
          "layer": "walls",
          "panel": "mkqprc87",
          "feed": "pmlo5goh",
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
                "wall": "w6t0c97l",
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
                "wall": "wyvj1qdt",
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
                "wall": "wyvj1qdt",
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
                "wall": "w6t0c97l",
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
                "wall": "w6t0c97l",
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
                "wall": "wyvj1qdt",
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
          "id": "c4hwch2e",
          "name": "Lighting: Bathroom",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "p02t7cqz"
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
              "point": "p5xq3uiv"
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
              "point": "pxmcleca"
            }
          ],
          "layer": "walls",
          "panel": "mkqprc87",
          "feed": "p02t7cqz",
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
                "wall": "wfao08rn",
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
                "wall": "w6t0c97l",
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
                "wall": "w6t0c97l",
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
                "wall": "wfao08rn",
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
                "wall": "w6ymbwfn",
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
                "wall": "wfao08rn",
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
                "wall": "w6ymbwfn",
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
                "wall": "wfao08rn",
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
                "wall": "wyvj1qdt",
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
          "id": "c1fbyv9q",
          "name": "Lighting: Living room",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "p8r7dja3"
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
              "point": "pl0ybph8"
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
              "point": "payuh4jj"
            }
          ],
          "layer": "walls",
          "panel": "mkqprc87",
          "feed": "p8r7dja3",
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
                "wall": "w6t0c97l",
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
                "wall": "w6t0c97l",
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
                "wall": "wyvj1qdt",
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
          "id": "cg5b0re0",
          "name": "Lighting: Hall",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pkdocevf"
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
              "point": "pmi930mc"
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
              "point": "pokrnvvz"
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
              "point": "pns9xkli"
            }
          ],
          "layer": "walls",
          "panel": "mkqprc87",
          "feed": "pmi930mc",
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
                "wall": "w6ymbwfn",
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
                "wall": "wyvj1qdt",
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
                "wall": "w6ymbwfn",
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
                "wall": "wyvj1qdt",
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
                "wall": "wyvj1qdt",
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
                "wall": "wfao08rn",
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
                "wall": "wyvj1qdt",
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
          "id": "c3d32haw",
          "name": "Appliance: S5",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p3ivegsm"
            }
          ],
          "layer": "walls",
          "panel": "mkqprc87",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w73zruod",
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
                "wall": "wn23bj5m",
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
                "wall": "w73zruod",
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
                "wall": "wn23bj5m",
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
                "wall": "wyvj1qdt",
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
          "id": "cok83p9k",
          "name": "Appliance: S7",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "peu92gxd"
            }
          ],
          "layer": "walls",
          "panel": "mkqprc87",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w73zruod",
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
                "wall": "wn23bj5m",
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
                "wall": "w73zruod",
                "p": [
                  [
                    480,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wn23bj5m",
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
                "wall": "wyvj1qdt",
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
          "id": "cx14mqq6",
          "name": "Appliance: S8",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pduk5bv0"
            }
          ],
          "layer": "walls",
          "panel": "mkqprc87",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w73zruod",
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
                "wall": "wn23bj5m",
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
                "wall": "w73zruod",
                "p": [
                  [
                    480,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wn23bj5m",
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
                "wall": "wyvj1qdt",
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
          "id": "cykb8se1",
          "name": "Appliance: S12",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "ps7u2t35"
            }
          ],
          "layer": "walls",
          "panel": "mkqprc87",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wpd62mah",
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
                "wall": "w6ymbwfn",
                "p": [
                  [
                    0,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wpd62mah",
                "p": [
                  [
                    660,
                    300
                  ],
                  [
                    660,
                    200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6ymbwfn",
                "p": [
                  [
                    0,
                    200
                  ],
                  [
                    260,
                    200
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
                "wall": "w6ymbwfn",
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
                "wall": "wyvj1qdt",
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
                "wall": "w6ymbwfn",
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
                "wall": "wyvj1qdt",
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
          "id": "cib3qrg1",
          "name": "Appliance: S14",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pef7w19s"
            }
          ],
          "layer": "walls",
          "panel": "mkqprc87",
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
                "wall": "wyvj1qdt",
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
          "id": "coak5jn8",
          "name": "Appliance: S15",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pzew2gtd"
            }
          ],
          "layer": "walls",
          "panel": "mkqprc87",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wfao08rn",
                "p": [
                  [
                    110,
                    400
                  ],
                  [
                    110,
                    300
                  ],
                  [
                    140,
                    300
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
                    570,
                    500
                  ],
                  [
                    570,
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
                "wall": "wyvj1qdt",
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
              "x": 570,
              "y": 500
            },
            {
              "x": 570,
              "y": 630
            }
          ]
        },
        {
          "id": "cf6sieto",
          "name": "Sockets: Living room",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pcz9lwkn"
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
              "point": "pitlxsxd"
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
              "point": "px8mqssm"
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
              "point": "pct6e6dg"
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
              "point": "pq1zbboq"
            }
          ],
          "layer": "walls",
          "panel": "mkqprc87",
          "feed": "px8mqssm",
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
                "wall": "w73zruod",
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
                "wall": "w73zruod",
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
                "wall": "wh7fkfuj",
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
                "wall": "w6t0c97l",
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
                "wall": "wh7fkfuj",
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
                "wall": "w6t0c97l",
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
                "wall": "w6t0c97l",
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
                "wall": "w6t0c97l",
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
                "wall": "wh7fkfuj",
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
                "wall": "w6t0c97l",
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
                "wall": "wh7fkfuj",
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
                "wall": "w6t0c97l",
                "p": [
                  [
                    0,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wh7fkfuj",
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
                "wall": "w6ymbwfn",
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
                "wall": "wyvj1qdt",
                "p": [
                  [
                    320,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6ymbwfn",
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
                "wall": "wyvj1qdt",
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
          "id": "c063fcvy",
          "name": "Sockets: Kitchen",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pmqkt7oz"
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
              "point": "pxtjibht"
            }
          ],
          "layer": "walls",
          "panel": "mkqprc87",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w73zruod",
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
                    790,
                    700
                  ],
                  [
                    790,
                    300
                  ],
                  [
                    800,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wpd62mah",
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
                "wall": "wpd62mah",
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
                "wall": "w6ymbwfn",
                "p": [
                  [
                    0,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wpd62mah",
                "p": [
                  [
                    660,
                    300
                  ],
                  [
                    660,
                    200
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6ymbwfn",
                "p": [
                  [
                    0,
                    200
                  ],
                  [
                    260,
                    200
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
                "wall": "w6ymbwfn",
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
                "wall": "wyvj1qdt",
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
                "wall": "w6ymbwfn",
                "p": [
                  [
                    420,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wyvj1qdt",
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
          "id": "c0bw2amn",
          "name": "Sockets: Bedroom",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "po280xv9"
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
              "point": "pz7gxjp0"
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
              "point": "pbk2j5sq"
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
              "point": "pjw37cs1"
            }
          ],
          "layer": "walls",
          "panel": "mkqprc87",
          "feed": "pbk2j5sq",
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
                "wall": "w6t0c97l",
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
                "wall": "wh7fkfuj",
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
                "wall": "w6t0c97l",
                "p": [
                  [
                    0,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wh7fkfuj",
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
                "wall": "wh7fkfuj",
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
                "wall": "w6ymbwfn",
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
                "wall": "w6ymbwfn",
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
                "wall": "w6t0c97l",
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
                "wall": "w6ymbwfn",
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
                "wall": "wyvj1qdt",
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
                "wall": "w6ymbwfn",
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
                "wall": "wyvj1qdt",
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
          "id": "cecw2od3",
          "name": "Sockets: Bathroom",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p28e58a8"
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
              "point": "pro6ipz3"
            }
          ],
          "layer": "walls",
          "panel": "mkqprc87",
          "feed": "p28e58a8",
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
                "wall": "w6ymbwfn",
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
                "wall": "wpd62mah",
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
                "wall": "w6t0c97l",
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
                "wall": "w6ymbwfn",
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
                "wall": "wyvj1qdt",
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
          "id": "cavg8swi",
          "name": "Network cables",
          "medium": "network",
          "topology": "star",
          "cable": "Cat6",
          "color": "#2563eb",
          "nodes": [
            {
              "point": "pwqd3rkk"
            },
            {
              "point": "pr5vb8jd"
            },
            {
              "point": "puki5a78"
            }
          ],
          "layer": "walls",
          "panel": "mll8x5uy",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w6t0c97l",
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
                "wall": "wyvj1qdt",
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
                "wall": "w6t0c97l",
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
                "wall": "wyvj1qdt",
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
                "wall": "w6t0c97l",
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
                "wall": "wyvj1qdt",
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
            "pwqd3rkk": [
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
            "pr5vb8jd": [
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
            "puki5a78": [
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
          "id": "co49awba",
          "name": "TV cables",
          "medium": "coax",
          "topology": "star",
          "cable": "RG6",
          "color": "#9333ea",
          "nodes": [
            {
              "point": "pkllp37m"
            }
          ],
          "layer": "walls",
          "panel": "mll8x5uy",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w6t0c97l",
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
                "wall": "wyvj1qdt",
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
            "pkllp37m": [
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
          "id": "w73zruod",
          "x1": 20,
          "y1": 20,
          "x2": 820,
          "y2": 20,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wpd62mah",
          "x1": 820,
          "y1": 20,
          "x2": 820,
          "y2": 680,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "w6ymbwfn",
          "x1": 820,
          "y1": 680,
          "x2": 20,
          "y2": 680,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wh7fkfuj",
          "x1": 20,
          "y1": 680,
          "x2": 20,
          "y2": 20,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "w6t0c97l",
          "x1": 20,
          "y1": 360,
          "x2": 820,
          "y2": 360,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "wn23bj5m",
          "x1": 500,
          "y1": 20,
          "x2": 500,
          "y2": 360,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "wyvj1qdt",
          "x1": 400,
          "y1": 360,
          "x2": 400,
          "y2": 680,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "wfao08rn",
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
          "id": "on1c2ll6",
          "wallId": "w6ymbwfn",
          "kind": "door",
          "t": 0.4125,
          "widthMm": 900,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "oxegttq3",
          "wallId": "wyvj1qdt",
          "kind": "door",
          "t": 0.65625,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "left"
        },
        {
          "id": "ogcmudau",
          "wallId": "wfao08rn",
          "kind": "door",
          "t": 0.65625,
          "widthMm": 700,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "oznhj7sc",
          "wallId": "w6t0c97l",
          "kind": "door",
          "t": 0.5375,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "o769gsl4",
          "wallId": "w6t0c97l",
          "kind": "door",
          "t": 0.65,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "left"
        },
        {
          "id": "ogtlwvtc",
          "wallId": "w73zruod",
          "kind": "window",
          "t": 0.175,
          "widthMm": 1800,
          "heightMm": 1400,
          "sillMm": 900
        },
        {
          "id": "o87jn6uv",
          "wallId": "wh7fkfuj",
          "kind": "window",
          "t": 0.696969696969697,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "oa9z4wqo",
          "wallId": "w73zruod",
          "kind": "window",
          "t": 0.825,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "oh8bo9ex",
          "wallId": "wpd62mah",
          "kind": "window",
          "t": 0.25757575757575757,
          "widthMm": 1000,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "oh5b9hkb",
          "wallId": "wh7fkfuj",
          "kind": "window",
          "t": 0.21212121212121213,
          "widthMm": 1400,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "o72tqmxx",
          "wallId": "w6ymbwfn",
          "kind": "window",
          "t": 0.775,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "omxh6t0l",
          "wallId": "w6ymbwfn",
          "kind": "window",
          "t": 0.15,
          "widthMm": 600,
          "heightMm": 600,
          "sillMm": 1300
        }
      ],
      "objects": [
        {
          "id": "of03n2r5",
          "def": "sofa",
          "x": 320,
          "y": 72.5,
          "rot": 0,
          "label": "Sofa 1",
          "attach": {
            "wall": "w73zruod",
            "side": -1
          }
        },
        {
          "id": "oy1nf5fa",
          "def": "tv-unit",
          "x": 150,
          "y": 335,
          "rot": 180,
          "label": "TV 1",
          "attach": {
            "wall": "w6t0c97l",
            "side": 1
          }
        },
        {
          "id": "orxenkv4",
          "def": "coffee-table",
          "x": 320,
          "y": 200,
          "rot": 0,
          "label": "Coffee 1"
        },
        {
          "id": "osijjx2i",
          "def": "bookshelf",
          "x": 480,
          "y": 90,
          "rot": 90,
          "label": "Bookshelf 1",
          "attach": {
            "wall": "wn23bj5m",
            "side": -1
          }
        },
        {
          "id": "o82cv9js",
          "def": "hvac-radiator",
          "x": 32.5,
          "y": 220,
          "rot": 270,
          "label": "Panel 1",
          "params": {
            "width": 1000
          },
          "attach": {
            "wall": "wh7fkfuj",
            "side": -1
          }
        },
        {
          "id": "oc9jttz2",
          "def": "lamp-floor",
          "x": 45,
          "y": 330,
          "rot": 270,
          "label": "Floor 1",
          "attach": {
            "wall": "wh7fkfuj",
            "side": -1
          }
        },
        {
          "id": "omwt95bv",
          "def": "fridge",
          "x": 540,
          "y": 60,
          "rot": 0,
          "label": "Fridge-freez 1",
          "attach": {
            "wall": "w73zruod",
            "side": -1
          }
        },
        {
          "id": "oxp2tb9h",
          "def": "kitchen-sink",
          "x": 630,
          "y": 57.5,
          "rot": 0,
          "label": "Kitchen 1",
          "attach": {
            "wall": "w73zruod",
            "side": -1
          }
        },
        {
          "id": "olmli8eq",
          "def": "dishwasher",
          "x": 720,
          "y": 57.5,
          "rot": 0,
          "label": "Dishwasher 1",
          "attach": {
            "wall": "w73zruod",
            "side": -1
          }
        },
        {
          "id": "okhhgtpm",
          "def": "hob",
          "x": 780,
          "y": 53.5,
          "rot": 0,
          "label": "Hob 1",
          "attach": {
            "wall": "w73zruod",
            "side": -1
          }
        },
        {
          "id": "onoyovzd",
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
          "id": "ofhetupx",
          "def": "chair",
          "x": 675,
          "y": 175,
          "rot": 0,
          "label": "Chair 1"
        },
        {
          "id": "oawhzg2g",
          "def": "chair",
          "x": 725,
          "y": 175,
          "rot": 0,
          "label": "Chair 2"
        },
        {
          "id": "oop5lgry",
          "def": "hvac-radiator",
          "x": 807.5,
          "y": 190,
          "rot": 90,
          "label": "Panel 2",
          "params": {
            "width": 800
          },
          "attach": {
            "wall": "wpd62mah",
            "side": -1
          }
        },
        {
          "id": "otubc1j6",
          "def": "pendant",
          "x": 700,
          "y": 240,
          "rot": 0,
          "label": "Pendant 1"
        },
        {
          "id": "o0t4qbpw",
          "def": "nightstand",
          "x": 53,
          "y": 385,
          "rot": 0,
          "label": "Nightstand 1",
          "attach": {
            "wall": "w6t0c97l",
            "side": -1
          }
        },
        {
          "id": "odcjw7sz",
          "def": "bed",
          "x": 155,
          "y": 465,
          "rot": 0,
          "label": "Bed 1",
          "attach": {
            "wall": "w6t0c97l",
            "side": -1
          }
        },
        {
          "id": "o0hxxjlb",
          "def": "nightstand",
          "x": 258,
          "y": 385,
          "rot": 0,
          "label": "Nightstand 2",
          "attach": {
            "wall": "w6t0c97l",
            "side": -1
          }
        },
        {
          "id": "o819qww9",
          "def": "wardrobe",
          "x": 365,
          "y": 425,
          "rot": 90,
          "label": "Wardrobe 1",
          "params": {
            "width": 1000
          },
          "attach": {
            "wall": "wyvj1qdt",
            "side": -1
          }
        },
        {
          "id": "osd9swl3",
          "def": "hvac-radiator",
          "x": 32.5,
          "y": 550,
          "rot": 270,
          "label": "Panel 3",
          "params": {
            "width": 1000
          },
          "attach": {
            "wall": "wh7fkfuj",
            "side": -1
          }
        },
        {
          "id": "oz3h1qhe",
          "def": "bath",
          "x": 675,
          "y": 402.5,
          "rot": 0,
          "label": "Bath 1",
          "attach": {
            "wall": "w6t0c97l",
            "side": -1
          }
        },
        {
          "id": "obnw3xza",
          "def": "washer",
          "x": 782.5,
          "y": 490,
          "rot": 90,
          "label": "Washing 1",
          "attach": {
            "wall": "wpd62mah",
            "side": -1
          }
        },
        {
          "id": "ooqymrwp",
          "def": "basin",
          "x": 650,
          "y": 649.5,
          "rot": 180,
          "label": "Wash 1",
          "attach": {
            "wall": "w6ymbwfn",
            "side": -1
          }
        },
        {
          "id": "o4ezo1s3",
          "def": "wc",
          "x": 719,
          "y": 640,
          "rot": 180,
          "label": "WC 1",
          "attach": {
            "wall": "w6ymbwfn",
            "side": -1
          }
        },
        {
          "id": "o7c3a9yp",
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
            "wall": "wpd62mah",
            "side": -1
          }
        },
        {
          "id": "o92qgzda",
          "def": "hvac-radiator",
          "x": 410,
          "y": 500,
          "rot": 270,
          "label": "Panel 4",
          "params": {
            "width": 600
          },
          "attach": {
            "wall": "wyvj1qdt",
            "side": 1
          }
        },
        {
          "id": "o6tn2tyn",
          "def": "hvac-district-unit",
          "x": 562.5,
          "y": 475,
          "rot": 90,
          "label": "District 1",
          "attach": {
            "wall": "wfao08rn",
            "side": -1
          }
        },
        {
          "id": "o68ysskl",
          "def": "water-heater",
          "x": 607.5,
          "y": 468,
          "rot": 270,
          "label": "Water 1",
          "attach": {
            "wall": "wfao08rn",
            "side": 1
          }
        }
      ],
      "plumbing": {
        "fixtures": [
          {
            "id": "x3it8xq2",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 175,
            "label": "RA1",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "o82cv9js",
              "need": "rad-flow"
            },
            "flowLpm": 0.8
          },
          {
            "id": "x2fibyhi",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 265,
            "label": "RA2",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "o82cv9js",
              "need": "rad-return"
            },
            "flowLpm": 0.8
          },
          {
            "id": "xjbhkisq",
            "kind": "faucet",
            "appliance": "kitchen-sink",
            "x": 611,
            "y": 28,
            "label": "KS1",
            "heightMm": 550,
            "source": {
              "object": "oxp2tb9h",
              "need": "sink-cold"
            }
          },
          {
            "id": "xjiv6d41",
            "kind": "siphon",
            "appliance": "kitchen-sink",
            "x": 611,
            "y": 28,
            "label": "KS2",
            "heightMm": 450,
            "source": {
              "object": "oxp2tb9h",
              "need": "sink-waste"
            }
          },
          {
            "id": "xymy5402",
            "kind": "valve",
            "appliance": "dishwasher",
            "x": 758,
            "y": 28,
            "label": "DW1",
            "heightMm": 300,
            "source": {
              "object": "olmli8eq",
              "need": "dw-cold"
            }
          },
          {
            "id": "xfd0x5bg",
            "kind": "siphon",
            "appliance": "dishwasher",
            "x": 758,
            "y": 28,
            "label": "DW2",
            "heightMm": 300,
            "source": {
              "object": "olmli8eq",
              "need": "dw-waste"
            }
          },
          {
            "id": "x1zv1qr9",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 226,
            "label": "RA3",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oop5lgry",
              "need": "rad-flow"
            },
            "flowLpm": 0.6
          },
          {
            "id": "xvjjdll2",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 154,
            "label": "RA4",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oop5lgry",
              "need": "rad-return"
            },
            "flowLpm": 0.6
          },
          {
            "id": "x8k4ehs7",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 505,
            "label": "RA5",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "osd9swl3",
              "need": "rad-flow"
            },
            "flowLpm": 0.8
          },
          {
            "id": "xjnjjwk7",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 595,
            "label": "RA6",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "osd9swl3",
              "need": "rad-return"
            },
            "flowLpm": 0.8
          },
          {
            "id": "xbdcgk2m",
            "kind": "faucet",
            "appliance": "bath",
            "x": 745,
            "y": 365,
            "label": "BT1",
            "heightMm": 650,
            "source": {
              "object": "oz3h1qhe",
              "need": "bath-cold"
            }
          },
          {
            "id": "xr53d8xz",
            "kind": "siphon",
            "appliance": "bath",
            "x": 745,
            "y": 365,
            "label": "BT2",
            "heightMm": 120,
            "source": {
              "object": "oz3h1qhe",
              "need": "bath-waste"
            }
          },
          {
            "id": "xnumges6",
            "kind": "valve",
            "appliance": "washer",
            "x": 813,
            "y": 528,
            "label": "WM1",
            "heightMm": 600,
            "source": {
              "object": "obnw3xza",
              "need": "wm-cold"
            }
          },
          {
            "id": "x5x43tye",
            "kind": "siphon",
            "appliance": "washer",
            "x": 813,
            "y": 528,
            "label": "WM2",
            "heightMm": 600,
            "source": {
              "object": "obnw3xza",
              "need": "wm-waste"
            }
          },
          {
            "id": "x61zhrn3",
            "kind": "faucet",
            "appliance": "basin",
            "x": 650,
            "y": 673,
            "label": "WB1",
            "heightMm": 550,
            "source": {
              "object": "ooqymrwp",
              "need": "wb-cold"
            }
          },
          {
            "id": "x4z74why",
            "kind": "siphon",
            "appliance": "basin",
            "x": 650,
            "y": 673,
            "label": "WB2",
            "heightMm": 500,
            "source": {
              "object": "ooqymrwp",
              "need": "wb-waste"
            }
          },
          {
            "id": "xrkdjuta",
            "kind": "valve",
            "appliance": "wc",
            "x": 719,
            "y": 673,
            "label": "WC1",
            "heightMm": 250,
            "source": {
              "object": "o4ezo1s3",
              "need": "wc-cold"
            }
          },
          {
            "id": "xb8mxd7d",
            "kind": "siphon",
            "appliance": "wc",
            "x": 719,
            "y": 673,
            "label": "WC2",
            "heightMm": 180,
            "source": {
              "object": "o4ezo1s3",
              "need": "wc-waste"
            }
          },
          {
            "id": "xd87zgu6",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 585,
            "label": "RA7",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "o7c3a9yp",
              "need": "tow-flow"
            },
            "flowLpm": 0.7
          },
          {
            "id": "xoc9szv9",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 545,
            "label": "RA8",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "o7c3a9yp",
              "need": "tow-return"
            },
            "flowLpm": 0.7
          },
          {
            "id": "xwnwe672",
            "kind": "valve",
            "appliance": "radiator",
            "x": 405,
            "y": 473,
            "label": "RA9",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "o92qgzda",
              "need": "rad-flow"
            },
            "flowLpm": 0.5
          },
          {
            "id": "xx4nf9p3",
            "kind": "valve",
            "appliance": "radiator",
            "x": 405,
            "y": 514,
            "label": "RA10",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "o92qgzda",
              "need": "rad-return"
            },
            "flowLpm": 0.5
          },
          {
            "id": "xhgkesm8",
            "kind": "valve",
            "appliance": "heat-interface",
            "x": 405,
            "y": 465,
            "label": "DH1",
            "service": "heat",
            "heightMm": 0,
            "source": {
              "object": "o6tn2tyn",
              "need": "dh-flow"
            },
            "flowLpm": 8.6
          },
          {
            "id": "xitbczlb",
            "kind": "valve",
            "appliance": "heat-interface",
            "x": 405,
            "y": 480,
            "label": "DH2",
            "service": "heat",
            "heightMm": 0,
            "source": {
              "object": "o6tn2tyn",
              "need": "dh-return"
            },
            "flowLpm": 8.6
          },
          {
            "id": "xvdi99nk",
            "kind": "faucet",
            "appliance": "water-heater",
            "x": 585,
            "y": 468,
            "label": "WH1",
            "heightMm": 120,
            "source": {
              "object": "o68ysskl",
              "need": "wh-cold"
            }
          }
        ],
        "nodes": [
          {
            "id": "nm7ctdj0",
            "kind": "exit",
            "service": "waste",
            "x": 760,
            "y": 675
          },
          {
            "id": "nh2fb8l6",
            "kind": "junction",
            "service": "waste",
            "x": 719,
            "y": 688.4
          },
          {
            "id": "n23nct82",
            "kind": "junction",
            "service": "waste",
            "x": 813,
            "y": 543.4
          },
          {
            "id": "nyawidtg",
            "kind": "junction",
            "service": "waste",
            "x": 745,
            "y": 380.4
          },
          {
            "id": "no2nsew3",
            "kind": "junction",
            "service": "waste",
            "x": 757.78,
            "y": 49.06
          },
          {
            "id": "n6tlzwh3",
            "kind": "junction",
            "service": "cold",
            "x": 570.66,
            "y": 445.45
          },
          {
            "id": "n2qgjz7q",
            "kind": "junction",
            "service": "cold",
            "x": 575.2,
            "y": 453.3
          },
          {
            "id": "no8b837e",
            "kind": "junction",
            "service": "cold",
            "x": 715.52,
            "y": 361.68
          },
          {
            "id": "ngg6ajja",
            "kind": "junction",
            "service": "cold",
            "x": 640.2,
            "y": 658.3
          },
          {
            "id": "ngkc777w",
            "kind": "junction",
            "service": "cold",
            "x": 735.2,
            "y": 350.3
          },
          {
            "id": "nt88874u",
            "kind": "junction",
            "service": "cold",
            "x": 621.27,
            "y": 63.77
          },
          {
            "id": "n49yk294",
            "kind": "junction",
            "service": "hot",
            "x": 594.8,
            "y": 453.3
          },
          {
            "id": "nn1xliwu",
            "kind": "junction",
            "service": "hot",
            "x": 746.88,
            "y": 353.24
          },
          {
            "id": "nthba1bk",
            "kind": "junction",
            "service": "heat",
            "x": 405,
            "y": 480.4
          },
          {
            "id": "n0m2arei",
            "kind": "junction",
            "service": "heat",
            "x": 405,
            "y": 495.4
          },
          {
            "id": "n22smlng",
            "kind": "junction",
            "service": "heat",
            "x": 651.11,
            "y": 343.37
          },
          {
            "id": "nvat8z02",
            "kind": "junction",
            "service": "heat",
            "x": 629.88,
            "y": 433.35
          },
          {
            "id": "nf7hgssn",
            "kind": "junction",
            "service": "heat",
            "x": 405,
            "y": 495.4
          },
          {
            "id": "n0gzgfzb",
            "kind": "junction",
            "service": "heat",
            "x": 405,
            "y": 488.4
          },
          {
            "id": "nhog8eat",
            "kind": "junction",
            "service": "heat",
            "x": 55.81,
            "y": 518.04
          },
          {
            "id": "n6k2gi9u",
            "kind": "junction",
            "service": "heat",
            "x": 170.01,
            "y": 361.39
          }
        ],
        "pipes": [
          {
            "id": "pplicvbuy",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "fixture": "xb8mxd7d",
              "service": "waste"
            },
            "b": {
              "node": "nh2fb8l6"
            },
            "route": [
              {
                "k": "w",
                "wall": "w6ymbwfn",
                "p": [
                  [
                    100,
                    200
                  ],
                  [
                    100,
                    100
                  ]
                ]
              }
            ]
          },
          {
            "id": "ppsxiizzz",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "nh2fb8l6"
            },
            "b": {
              "node": "nm7ctdj0"
            },
            "route": [
              {
                "k": "w",
                "wall": "w6ymbwfn",
                "p": [
                  [
                    100,
                    100
                  ],
                  [
                    70,
                    100
                  ],
                  [
                    60,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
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
                "y": 680
              },
              {
                "x": 760,
                "y": 680
              }
            ]
          },
          {
            "id": "ppx8k55g1",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "x4z74why",
              "service": "waste"
            },
            "b": {
              "node": "nh2fb8l6"
            },
            "route": [
              {
                "k": "w",
                "wall": "w6ymbwfn",
                "p": [
                  [
                    170,
                    500
                  ],
                  [
                    140,
                    500
                  ],
                  [
                    100,
                    100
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
                "x": 720,
                "y": 680
              }
            ]
          },
          {
            "id": "ppbeh5ql8",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "x5x43tye",
              "service": "waste"
            },
            "b": {
              "node": "n23nct82"
            },
            "route": [
              {
                "k": "w",
                "wall": "wpd62mah",
                "p": [
                  [
                    510,
                    600
                  ],
                  [
                    510,
                    200
                  ],
                  [
                    520,
                    100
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
                "y": 540
              },
              {
                "x": 813,
                "y": 540
              }
            ]
          },
          {
            "id": "pp73fouys",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 75,
            "a": {
              "node": "n23nct82"
            },
            "b": {
              "node": "nm7ctdj0"
            },
            "route": [
              {
                "k": "w",
                "wall": "wpd62mah",
                "p": [
                  [
                    520,
                    100
                  ],
                  [
                    660,
                    100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6ymbwfn",
                "p": [
                  [
                    0,
                    100
                  ],
                  [
                    50,
                    100
                  ],
                  [
                    60,
                    0
                  ]
                ]
              },
              {
                "k": "f",
                "p": [
                  [
                    760,
                    680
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
                "y": 680
              },
              {
                "x": 760,
                "y": 680
              }
            ]
          },
          {
            "id": "ppp6mq0dp",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xr53d8xz",
              "service": "waste"
            },
            "b": {
              "node": "nyawidtg"
            },
            "route": [
              {
                "k": "w",
                "wall": "w6t0c97l",
                "p": [
                  [
                    730,
                    100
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
                "y": 360
              },
              {
                "x": 745,
                "y": 360
              }
            ]
          },
          {
            "id": "pp9v1brhd",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 75,
            "a": {
              "node": "nyawidtg"
            },
            "b": {
              "node": "n23nct82"
            },
            "route": [
              {
                "k": "w",
                "wall": "w6t0c97l",
                "p": [
                  [
                    730,
                    100
                  ],
                  [
                    800,
                    100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wpd62mah",
                "p": [
                  [
                    340,
                    100
                  ],
                  [
                    520,
                    100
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
                "y": 360
              },
              {
                "x": 820,
                "y": 360
              },
              {
                "x": 820,
                "y": 540
              },
              {
                "x": 813,
                "y": 540
              }
            ]
          },
          {
            "id": "ppx0df1nx",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "xfd0x5bg",
              "service": "waste"
            },
            "b": {
              "node": "no2nsew3"
            },
            "route": [
              {
                "k": "w",
                "wall": "w73zruod",
                "p": [
                  [
                    740,
                    300
                  ],
                  [
                    740,
                    100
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
                "y": 20
              },
              {
                "x": 757.78,
                "y": 20
              }
            ]
          },
          {
            "id": "ppwb9ollh",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "node": "no2nsew3"
            },
            "b": {
              "node": "nyawidtg"
            },
            "route": [
              {
                "k": "w",
                "wall": "w73zruod",
                "p": [
                  [
                    740,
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
                    20
                  ],
                  [
                    750,
                    360
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6t0c97l",
                "p": [
                  [
                    730,
                    0
                  ],
                  [
                    730,
                    100
                  ]
                ]
              }
            ],
            "bends": [
              {
                "x": 760,
                "y": 49.06
              },
              {
                "x": 760,
                "y": 20
              },
              {
                "x": 750,
                "y": 20
              },
              {
                "x": 750,
                "y": 360
              },
              {
                "x": 745,
                "y": 360
              }
            ]
          },
          {
            "id": "pppykcs1v",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xjiv6d41",
              "service": "waste"
            },
            "b": {
              "node": "no2nsew3"
            },
            "route": [
              {
                "k": "w",
                "wall": "w73zruod",
                "p": [
                  [
                    590,
                    500
                  ],
                  [
                    700,
                    500
                  ],
                  [
                    740,
                    100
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
                "x": 757.78,
                "y": 20
              }
            ]
          },
          {
            "id": "ppgt03q7o",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "xvdi99nk",
              "service": "cold"
            },
            "b": {
              "node": "n2qgjz7q"
            },
            "route": [
              {
                "k": "w",
                "wall": "wfao08rn",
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
            "id": "ppu9h1ho5",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "n6tlzwh3"
            },
            "b": {
              "marker": "pm77a4a60"
            },
            "route": [
              {
                "k": "w",
                "wall": "wfao08rn",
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
            "id": "pp4z4bxh0",
            "service": "cold",
            "material": "pex",
            "dn": 25,
            "a": {
              "fixture": "xbdcgk2m",
              "service": "cold"
            },
            "b": {
              "node": "ngkc777w"
            },
            "route": [
              {
                "k": "w",
                "wall": "w6t0c97l",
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
            "id": "ppxtcl8fu",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "n2qgjz7q"
            },
            "b": {
              "node": "n6tlzwh3"
            },
            "route": [
              {
                "k": "w",
                "wall": "wfao08rn",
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
            "id": "ppnafbmb3",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "x61zhrn3",
              "service": "cold"
            },
            "b": {
              "node": "ngg6ajja"
            },
            "route": [
              {
                "k": "w",
                "wall": "w6ymbwfn",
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
            "id": "ppxhcjvfo",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "no8b837e"
            },
            "b": {
              "node": "n6tlzwh3"
            },
            "route": [
              {
                "k": "w",
                "wall": "w6t0c97l",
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
                "wall": "wfao08rn",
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
            "id": "ppm1z0nkg",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "xnumges6",
              "service": "cold"
            },
            "b": {
              "node": "no8b837e"
            },
            "route": [
              {
                "k": "w",
                "wall": "wpd62mah",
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
                "wall": "w6t0c97l",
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
                "wall": "wpd62mah",
                "p": [
                  [
                    340,
                    500
                  ],
                  [
                    340,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6t0c97l",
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
            "id": "ppwn3ya1c",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "node": "ngg6ajja"
            },
            "b": {
              "node": "n2qgjz7q"
            },
            "route": [
              {
                "k": "w",
                "wall": "w6ymbwfn",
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
                "wall": "wfao08rn",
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
                "wall": "w6ymbwfn",
                "p": [
                  [
                    240,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wfao08rn",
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
                "wall": "wfao08rn",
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
            "id": "ppthlsnm2",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xrkdjuta",
              "service": "cold"
            },
            "b": {
              "node": "ngg6ajja"
            },
            "route": [
              {
                "k": "w",
                "wall": "w6ymbwfn",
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
            "id": "ppu1ep5xf",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "ngkc777w"
            },
            "b": {
              "node": "no8b837e"
            },
            "route": [
              {
                "k": "w",
                "wall": "w6t0c97l",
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
            "id": "pp9ccm2vl",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xjbhkisq",
              "service": "cold"
            },
            "b": {
              "node": "nt88874u"
            },
            "route": [
              {
                "k": "w",
                "wall": "w73zruod",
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
            "id": "ppxjjkod6",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "node": "nt88874u"
            },
            "b": {
              "node": "ngkc777w"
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
                "wall": "w6t0c97l",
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
            "id": "pp0n0ta3f",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xymy5402",
              "service": "cold"
            },
            "b": {
              "node": "nt88874u"
            },
            "route": [
              {
                "k": "w",
                "wall": "w73zruod",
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
            "id": "ppiyday9g",
            "service": "hot",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "xvdi99nk",
              "service": "hot"
            },
            "b": {
              "node": "n49yk294"
            },
            "route": [
              {
                "k": "w",
                "wall": "wfao08rn",
                "p": [
                  [
                    110,
                    100
                  ],
                  [
                    100,
                    100
                  ],
                  [
                    100,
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
            "id": "ppkglqi45",
            "service": "hot",
            "material": "pex",
            "dn": 25,
            "a": {
              "fixture": "xbdcgk2m",
              "service": "hot"
            },
            "b": {
              "node": "nn1xliwu"
            },
            "route": [
              {
                "k": "w",
                "wall": "w6t0c97l",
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
            "id": "pppulngax",
            "service": "hot",
            "material": "pex",
            "dn": 25,
            "a": {
              "node": "n49yk294"
            },
            "b": {
              "marker": "pm77a4a60"
            },
            "route": [
              {
                "k": "w",
                "wall": "wfao08rn",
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
            "id": "pp6195gr9",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "x61zhrn3",
              "service": "hot"
            },
            "b": {
              "node": "n49yk294"
            },
            "route": [
              {
                "k": "w",
                "wall": "w6ymbwfn",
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
                    460
                  ],
                  [
                    580,
                    460
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wfao08rn",
                "p": [
                  [
                    100,
                    0
                  ],
                  [
                    100,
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
                "y": 460
              },
              {
                "x": 580,
                "y": 460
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
            "id": "ppgr3e5ta",
            "service": "hot",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "nn1xliwu"
            },
            "b": {
              "marker": "pm77a4a60"
            },
            "route": [
              {
                "k": "w",
                "wall": "w6t0c97l",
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
                "wall": "wfao08rn",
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
            "id": "ppde9mgjn",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xjbhkisq",
              "service": "hot"
            },
            "b": {
              "node": "nn1xliwu"
            },
            "route": [
              {
                "k": "w",
                "wall": "w73zruod",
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
                "wall": "wpd62mah",
                "p": [
                  [
                    0,
                    600
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w73zruod",
                "p": [
                  [
                    800,
                    600
                  ],
                  [
                    800,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wpd62mah",
                "p": [
                  [
                    0,
                    700
                  ],
                  [
                    340,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w6t0c97l",
                "p": [
                  [
                    800,
                    700
                  ],
                  [
                    740,
                    700
                  ],
                  [
                    740,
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
            "id": "ppmkzvhgq",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "fixture": "xhgkesm8",
              "service": "heat"
            },
            "b": {
              "node": "nthba1bk"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wyvj1qdt",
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
            "id": "ppbwqic3z",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "nthba1bk"
            },
            "b": {
              "marker": "pm77a4a60"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wyvj1qdt",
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
                "wall": "wfao08rn",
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
            "id": "pp9by1b5v",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xwnwe672",
              "service": "heat"
            },
            "b": {
              "node": "n0gzgfzb"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wyvj1qdt",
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
            "id": "pputn1s1l",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "fixture": "xitbczlb",
              "service": "heat"
            },
            "b": {
              "node": "nf7hgssn"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wyvj1qdt",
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
            "id": "pp290omw6",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "n0m2arei"
            },
            "b": {
              "marker": "pm77a4a60"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wyvj1qdt",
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
                "wall": "wfao08rn",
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
            "id": "ppsbopyfx",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xx4nf9p3",
              "service": "heat"
            },
            "b": {
              "node": "n0m2arei"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wyvj1qdt",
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
            "id": "ppqv5bb8i",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x1zv1qr9",
              "service": "heat"
            },
            "b": {
              "node": "n22smlng"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wpd62mah",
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
                "wall": "w6t0c97l",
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
            "id": "pp6d7wd7b",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xoc9szv9",
              "service": "heat"
            },
            "b": {
              "node": "nvat8z02"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wpd62mah",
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
            "id": "pphz7eih6",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n22smlng"
            },
            "b": {
              "marker": "pm77a4a60"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w6t0c97l",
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
                "wall": "wfao08rn",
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
            "id": "ppr4fzfla",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xd87zgu6",
              "service": "heat"
            },
            "b": {
              "node": "n22smlng"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wpd62mah",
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
                "wall": "w6t0c97l",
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
            "id": "ppzt4hz7u",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nvat8z02"
            },
            "b": {
              "marker": "pm77a4a60"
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
                "wall": "wfao08rn",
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
            "id": "pp1a1bkrp",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xvjjdll2",
              "service": "heat"
            },
            "b": {
              "node": "nvat8z02"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wpd62mah",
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
            "id": "ppwdszsl8",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "nf7hgssn"
            },
            "b": {
              "node": "n0m2arei"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wyvj1qdt",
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
            "id": "ppzix4qs4",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x2fibyhi",
              "service": "heat"
            },
            "b": {
              "node": "n6k2gi9u"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wh7fkfuj",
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
                "wall": "w6t0c97l",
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
            "id": "pp2st052q",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n0gzgfzb"
            },
            "b": {
              "node": "nthba1bk"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wyvj1qdt",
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
            "id": "ppyfctl3t",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x8k4ehs7",
              "service": "heat"
            },
            "b": {
              "node": "nhog8eat"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wh7fkfuj",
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
            "id": "pp53wi3el",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nhog8eat"
            },
            "b": {
              "node": "n0gzgfzb"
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
                "wall": "wyvj1qdt",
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
            "id": "pp6gtn13o",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x3it8xq2",
              "service": "heat"
            },
            "b": {
              "node": "nhog8eat"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wh7fkfuj",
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
            "id": "ppthgnmsm",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n6k2gi9u"
            },
            "b": {
              "node": "nf7hgssn"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w6t0c97l",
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
                "wall": "wyvj1qdt",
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
            "id": "pptrttpi2",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xjnjjwk7",
              "service": "heat"
            },
            "b": {
              "node": "n6k2gi9u"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wh7fkfuj",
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
                "wall": "w6t0c97l",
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
            "id": "pm77a4a60",
            "panelId": "wp96z4jjy",
            "x": 572,
            "y": 410
          }
        ]
      },
      "suggestions": [
        {
          "id": "smxex7kgj0o4r",
          "key": "of03n2r5:sockets",
          "kind": "power",
          "x": 450,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 2,
          "label": "Sofa 1: socket",
          "note": "beside the sofa",
          "object": "of03n2r5",
          "need": "sockets",
          "wall": "w73zruod",
          "status": "accepted",
          "made": {
            "point": "pcz9lwkn"
          }
        },
        {
          "id": "smxex7kgj1g6f",
          "key": "oy1nf5fa:tv-power",
          "kind": "power",
          "x": 150,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1000,
          "count": 3,
          "label": "TV 1: socket",
          "note": "behind the TV",
          "object": "oy1nf5fa",
          "need": "tv-power",
          "wall": "w6t0c97l",
          "status": "accepted",
          "made": {
            "point": "px8mqssm"
          }
        },
        {
          "id": "smxex7kgj2ly6",
          "key": "oy1nf5fa:tv-net",
          "kind": "network",
          "x": 165,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1000,
          "count": 1,
          "label": "TV 1: network outlet",
          "note": "TV / media network",
          "object": "oy1nf5fa",
          "need": "tv-net",
          "wall": "w6t0c97l",
          "status": "accepted",
          "made": {
            "point": "pwqd3rkk"
          }
        },
        {
          "id": "smxex7kgj3lyv",
          "key": "oy1nf5fa:tv-coax",
          "kind": "coax",
          "x": 135,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1000,
          "count": 1,
          "label": "TV 1: tv outlet",
          "note": "aerial",
          "object": "oy1nf5fa",
          "need": "tv-coax",
          "wall": "w6t0c97l",
          "status": "accepted",
          "made": {
            "point": "pkllp37m"
          }
        },
        {
          "id": "smxex7kgj47bm",
          "key": "oy1nf5fa:unit-power",
          "kind": "power",
          "x": 90,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 300,
          "count": 1,
          "label": "TV 1: socket",
          "note": "for the media devices in the unit",
          "object": "oy1nf5fa",
          "need": "unit-power",
          "wall": "w6t0c97l",
          "status": "accepted",
          "made": {
            "point": "pct6e6dg"
          }
        },
        {
          "id": "smxex7kgj5959",
          "key": "o82cv9js:rad-flow",
          "kind": "heat",
          "x": 27.5,
          "y": 175,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 1: heating water",
          "note": "radiator flow",
          "object": "o82cv9js",
          "need": "rad-flow",
          "wall": "wh7fkfuj",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x3it8xq2"
            ]
          }
        },
        {
          "id": "smxex7kgj6hsq",
          "key": "o82cv9js:rad-return",
          "kind": "heat",
          "x": 27.5,
          "y": 265,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 1: heating water",
          "note": "radiator return",
          "object": "o82cv9js",
          "need": "rad-return",
          "wall": "wh7fkfuj",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x2fibyhi"
            ]
          }
        },
        {
          "id": "smxex7kgj7rvx",
          "key": "oc9jttz2:lamp-power",
          "kind": "power",
          "x": 27.5,
          "y": 330,
          "nx": 1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Floor 1: socket",
          "note": "beside the lamp",
          "object": "oc9jttz2",
          "need": "lamp-power",
          "wall": "wh7fkfuj",
          "status": "accepted",
          "made": {
            "point": "pq1zbboq"
          }
        },
        {
          "id": "smxex7kgj8ibh",
          "key": "omwt95bv:fridge-power",
          "kind": "power",
          "x": 555,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 400,
          "count": 1,
          "label": "Fridge-freez 1: socket",
          "note": "fridge socket (never switched off)",
          "object": "omwt95bv",
          "need": "fridge-power",
          "wall": "w73zruod",
          "status": "accepted",
          "made": {
            "point": "p3ivegsm"
          }
        },
        {
          "id": "smxex7kgj9bw1",
          "key": "oxp2tb9h:sink-cold",
          "kind": "cold",
          "x": 604.5,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 550,
          "count": 1,
          "label": "Kitchen 1: cold water",
          "note": "tap, cold",
          "object": "oxp2tb9h",
          "need": "sink-cold",
          "wall": "w73zruod",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xjbhkisq"
            ]
          }
        },
        {
          "id": "smxex7kgka616",
          "key": "oxp2tb9h:sink-hot",
          "kind": "hot",
          "x": 616.5,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 550,
          "count": 1,
          "label": "Kitchen 1: hot water",
          "note": "tap, hot",
          "object": "oxp2tb9h",
          "need": "sink-hot",
          "wall": "w73zruod",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xjbhkisq"
            ]
          }
        },
        {
          "id": "smxex7kgkb7rb",
          "key": "oxp2tb9h:sink-waste",
          "kind": "waste",
          "x": 610.5,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 450,
          "count": 1,
          "label": "Kitchen 1: waste",
          "note": "trap",
          "object": "oxp2tb9h",
          "need": "sink-waste",
          "wall": "w73zruod",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xjiv6d41"
            ]
          }
        },
        {
          "id": "smxex7kgkchtz",
          "key": "oxp2tb9h:counter-power",
          "kind": "power",
          "x": 604,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 2,
          "label": "Kitchen 1: socket",
          "note": "worktop sockets",
          "object": "oxp2tb9h",
          "need": "counter-power",
          "wall": "w73zruod",
          "status": "accepted",
          "made": {
            "point": "pmqkt7oz"
          }
        },
        {
          "id": "smxex7kgkdyee",
          "key": "olmli8eq:dw-power",
          "kind": "power",
          "x": 758,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: socket",
          "note": "beside the dishwasher",
          "object": "olmli8eq",
          "need": "dw-power",
          "wall": "w73zruod",
          "status": "accepted",
          "made": {
            "point": "peu92gxd"
          }
        },
        {
          "id": "smxex7kgkelct",
          "key": "olmli8eq:dw-cold",
          "kind": "cold",
          "x": 758,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: cold water",
          "note": "water inlet",
          "object": "olmli8eq",
          "need": "dw-cold",
          "wall": "w73zruod",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xymy5402"
            ]
          }
        },
        {
          "id": "smxex7kgkf7rg",
          "key": "olmli8eq:dw-waste",
          "kind": "waste",
          "x": 758,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: waste",
          "note": "drain hose connection",
          "object": "olmli8eq",
          "need": "dw-waste",
          "wall": "w73zruod",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xfd0x5bg"
            ]
          }
        },
        {
          "id": "smxex7kgkgsbi",
          "key": "okhhgtpm:hob-power",
          "kind": "power",
          "x": 780,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 600,
          "count": 1,
          "label": "Hob 1: socket",
          "note": "cooker connection (three phase hobs: 5 x 2.5 mm²), behind the hob",
          "object": "okhhgtpm",
          "need": "hob-power",
          "wall": "w73zruod",
          "status": "accepted",
          "made": {
            "point": "pduk5bv0"
          }
        },
        {
          "id": "smxex7kgkhti2",
          "key": "onoyovzd:table-power",
          "kind": "power",
          "x": 812.5,
          "y": 204.99999999999997,
          "nx": -1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Dining 1: socket",
          "note": "floor or wall point for the table",
          "object": "onoyovzd",
          "need": "table-power",
          "wall": "wpd62mah",
          "status": "accepted",
          "made": {
            "point": "pxtjibht"
          }
        },
        {
          "id": "smxex7kgki0cc",
          "key": "oop5lgry:rad-flow",
          "kind": "heat",
          "x": 812.5,
          "y": 226,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 2: heating water",
          "note": "radiator flow",
          "object": "oop5lgry",
          "need": "rad-flow",
          "wall": "wpd62mah",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x1zv1qr9"
            ]
          }
        },
        {
          "id": "smxex7kgkjnqk",
          "key": "oop5lgry:rad-return",
          "kind": "heat",
          "x": 812.5,
          "y": 154,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 2: heating water",
          "note": "radiator return",
          "object": "oop5lgry",
          "need": "rad-return",
          "wall": "wpd62mah",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xvjjdll2"
            ]
          }
        },
        {
          "id": "smxex7kgkkh9y",
          "key": "otubc1j6:pendant-point",
          "kind": "light",
          "x": 700,
          "y": 240,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Pendant 1: light",
          "note": "ceiling light point",
          "object": "otubc1j6",
          "need": "pendant-point",
          "status": "accepted",
          "made": {
            "point": "pojltdb2"
          }
        },
        {
          "id": "smxex7kgklp84",
          "key": "o0t4qbpw:sockets",
          "kind": "power",
          "x": 53,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 2,
          "label": "Nightstand 1: socket",
          "note": "bedside sockets",
          "object": "o0t4qbpw",
          "need": "sockets",
          "wall": "w6t0c97l",
          "status": "accepted",
          "made": {
            "point": "po280xv9"
          }
        },
        {
          "id": "smxex7kgkm6sg",
          "key": "o0t4qbpw:switch",
          "kind": "switch",
          "x": 53,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Nightstand 1: light switch",
          "note": "light switch within reach of the bed",
          "object": "o0t4qbpw",
          "need": "switch",
          "wall": "w6t0c97l",
          "status": "accepted",
          "made": {
            "point": "p2p1mvku"
          }
        },
        {
          "id": "smxex7kgkndl5",
          "key": "o0t4qbpw:usb",
          "kind": "network",
          "x": 53,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Nightstand 1: network outlet",
          "note": "optional data point for a bedside hub",
          "object": "o0t4qbpw",
          "need": "usb",
          "wall": "w6t0c97l",
          "status": "accepted",
          "made": {
            "point": "pr5vb8jd"
          }
        },
        {
          "id": "smxex7kgko9gb",
          "key": "o0hxxjlb:sockets",
          "kind": "power",
          "x": 258,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 2,
          "label": "Nightstand 2: socket",
          "note": "bedside sockets",
          "object": "o0hxxjlb",
          "need": "sockets",
          "wall": "w6t0c97l",
          "status": "accepted",
          "made": {
            "point": "pjw37cs1"
          }
        },
        {
          "id": "smxex7kgkpxzw",
          "key": "o0hxxjlb:switch",
          "kind": "switch",
          "x": 258,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Nightstand 2: light switch",
          "note": "light switch within reach of the bed",
          "object": "o0hxxjlb",
          "need": "switch",
          "wall": "w6t0c97l",
          "status": "accepted",
          "made": {
            "point": "p4m86hsp"
          }
        },
        {
          "id": "smxex7kgkqiew",
          "key": "o0hxxjlb:usb",
          "kind": "network",
          "x": 258,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Nightstand 2: network outlet",
          "note": "optional data point for a bedside hub",
          "object": "o0hxxjlb",
          "need": "usb",
          "wall": "w6t0c97l",
          "status": "accepted",
          "made": {
            "point": "puki5a78"
          }
        },
        {
          "id": "smxex7kgkrdxp",
          "key": "osd9swl3:rad-flow",
          "kind": "heat",
          "x": 27.5,
          "y": 505,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 3: heating water",
          "note": "radiator flow",
          "object": "osd9swl3",
          "need": "rad-flow",
          "wall": "wh7fkfuj",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x8k4ehs7"
            ]
          }
        },
        {
          "id": "smxex7kgks1mm",
          "key": "osd9swl3:rad-return",
          "kind": "heat",
          "x": 27.5,
          "y": 595,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 3: heating water",
          "note": "radiator return",
          "object": "osd9swl3",
          "need": "rad-return",
          "wall": "wh7fkfuj",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xjnjjwk7"
            ]
          }
        },
        {
          "id": "smxex7kgktpvk",
          "key": "oz3h1qhe:bath-cold",
          "kind": "cold",
          "x": 740,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Bath 1: cold water",
          "note": "bath tap, cold",
          "object": "oz3h1qhe",
          "need": "bath-cold",
          "wall": "w6t0c97l",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xbdcgk2m"
            ]
          }
        },
        {
          "id": "smxex7kgku4k8",
          "key": "oz3h1qhe:bath-hot",
          "kind": "hot",
          "x": 750,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Bath 1: hot water",
          "note": "bath tap, hot",
          "object": "oz3h1qhe",
          "need": "bath-hot",
          "wall": "w6t0c97l",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xbdcgk2m"
            ]
          }
        },
        {
          "id": "smxex7kgkv40q",
          "key": "oz3h1qhe:bath-waste",
          "kind": "waste",
          "x": 745,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 120,
          "count": 1,
          "label": "Bath 1: waste",
          "note": "waste and overflow",
          "object": "oz3h1qhe",
          "need": "bath-waste",
          "wall": "w6t0c97l",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xr53d8xz"
            ]
          }
        },
        {
          "id": "smxex7kgkwtoa",
          "key": "obnw3xza:wm-power",
          "kind": "power",
          "x": 812.5,
          "y": 528,
          "nx": -1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Washing 1: socket",
          "note": "beside the washing machine",
          "object": "obnw3xza",
          "need": "wm-power",
          "wall": "wpd62mah",
          "status": "accepted",
          "made": {
            "point": "ps7u2t35"
          }
        },
        {
          "id": "smxex7kgkxtyb",
          "key": "obnw3xza:wm-cold",
          "kind": "cold",
          "x": 812.5,
          "y": 528,
          "nx": -1,
          "ny": 0,
          "heightMm": 600,
          "count": 1,
          "label": "Washing 1: cold water",
          "note": "water inlet tap",
          "object": "obnw3xza",
          "need": "wm-cold",
          "wall": "wpd62mah",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xnumges6"
            ]
          }
        },
        {
          "id": "smxex7kgkyqge",
          "key": "obnw3xza:wm-waste",
          "kind": "waste",
          "x": 812.5,
          "y": 528,
          "nx": -1,
          "ny": 0,
          "heightMm": 600,
          "count": 1,
          "label": "Washing 1: waste",
          "note": "standpipe / drain",
          "object": "obnw3xza",
          "need": "wm-waste",
          "wall": "wpd62mah",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x5x43tye"
            ]
          }
        },
        {
          "id": "smxex7kgkzaod",
          "key": "ooqymrwp:wb-cold",
          "kind": "cold",
          "x": 656,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 550,
          "count": 1,
          "label": "Wash 1: cold water",
          "note": "basin tap, cold",
          "object": "ooqymrwp",
          "need": "wb-cold",
          "wall": "w6ymbwfn",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x61zhrn3"
            ]
          }
        },
        {
          "id": "smxex7kgk101hn",
          "key": "ooqymrwp:wb-hot",
          "kind": "hot",
          "x": 644,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 550,
          "count": 1,
          "label": "Wash 1: hot water",
          "note": "basin tap, hot",
          "object": "ooqymrwp",
          "need": "wb-hot",
          "wall": "w6ymbwfn",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x61zhrn3"
            ]
          }
        },
        {
          "id": "smxex7kgk114rw",
          "key": "ooqymrwp:wb-waste",
          "kind": "waste",
          "x": 650,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 500,
          "count": 1,
          "label": "Wash 1: waste",
          "note": "trap",
          "object": "ooqymrwp",
          "need": "wb-waste",
          "wall": "w6ymbwfn",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x4z74why"
            ]
          }
        },
        {
          "id": "smxex7kgk12up0",
          "key": "ooqymrwp:wb-power",
          "kind": "power",
          "x": 595,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Wash 1: socket",
          "note": "shaver / hair dryer socket (not within 0.6 m of the basin)",
          "object": "ooqymrwp",
          "need": "wb-power",
          "wall": "w6ymbwfn",
          "status": "accepted",
          "made": {
            "point": "p28e58a8"
          }
        },
        {
          "id": "smxex7kgk13yv9",
          "key": "ooqymrwp:wb-light",
          "kind": "light",
          "x": 650,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1900,
          "count": 1,
          "label": "Wash 1: light",
          "note": "mirror light",
          "object": "ooqymrwp",
          "need": "wb-light",
          "wall": "w6ymbwfn",
          "status": "accepted",
          "made": {
            "point": "pxmcleca"
          }
        },
        {
          "id": "smxex7kgk14i3e",
          "key": "o4ezo1s3:wc-cold",
          "kind": "cold",
          "x": 719,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 250,
          "count": 1,
          "label": "WC 1: cold water",
          "note": "angle valve for the cistern",
          "object": "o4ezo1s3",
          "need": "wc-cold",
          "wall": "w6ymbwfn",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xrkdjuta"
            ]
          }
        },
        {
          "id": "smxex7kgk15tnf",
          "key": "o4ezo1s3:wc-waste",
          "kind": "waste",
          "x": 719,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 180,
          "count": 1,
          "label": "WC 1: waste",
          "note": "110 mm outlet to the wall or floor",
          "object": "o4ezo1s3",
          "need": "wc-waste",
          "wall": "w6ymbwfn",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xb8mxd7d"
            ]
          }
        },
        {
          "id": "smxex7kgk16e97",
          "key": "o7c3a9yp:tow-flow",
          "kind": "heat",
          "x": 812.5,
          "y": 585,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Towel 1: heating water",
          "note": "towel radiator flow",
          "object": "o7c3a9yp",
          "need": "tow-flow",
          "wall": "wpd62mah",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xd87zgu6"
            ]
          }
        },
        {
          "id": "smxex7kgk174gs",
          "key": "o7c3a9yp:tow-return",
          "kind": "heat",
          "x": 812.5,
          "y": 545,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Towel 1: heating water",
          "note": "towel radiator return",
          "object": "o7c3a9yp",
          "need": "tow-return",
          "wall": "wpd62mah",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xoc9szv9"
            ]
          }
        },
        {
          "id": "smxex7kgk18ilb",
          "key": "o92qgzda:rad-flow",
          "kind": "heat",
          "x": 405,
          "y": 473,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 4: heating water",
          "note": "radiator flow",
          "object": "o92qgzda",
          "need": "rad-flow",
          "wall": "wyvj1qdt",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xwnwe672"
            ]
          }
        },
        {
          "id": "smxex7kgk19zp8",
          "key": "o92qgzda:rad-return",
          "kind": "heat",
          "x": 405,
          "y": 514,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 4: heating water",
          "note": "radiator return",
          "object": "o92qgzda",
          "need": "rad-return",
          "wall": "wyvj1qdt",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xx4nf9p3"
            ]
          }
        },
        {
          "id": "smxex7kgk1au4l",
          "key": "o6tn2tyn:dh-power",
          "kind": "power",
          "x": 562.5,
          "y": 475,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "District 1: socket",
          "note": "controller and meter supply",
          "object": "o6tn2tyn",
          "need": "dh-power",
          "status": "accepted",
          "made": {
            "point": "pef7w19s"
          }
        },
        {
          "id": "smxex7kgk1bv2q",
          "key": "o6tn2tyn:dh-flow",
          "kind": "heat",
          "x": 405,
          "y": 465,
          "nx": 1,
          "ny": 0,
          "heightMm": 0,
          "count": 1,
          "label": "District 1: heating water",
          "note": "heating flow",
          "object": "o6tn2tyn",
          "need": "dh-flow",
          "wall": "wyvj1qdt",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xhgkesm8"
            ]
          }
        },
        {
          "id": "smxex7kgk1cbs6",
          "key": "o6tn2tyn:dh-return",
          "kind": "heat",
          "x": 405,
          "y": 480,
          "nx": 1,
          "ny": 0,
          "heightMm": 0,
          "count": 1,
          "label": "District 1: heating water",
          "note": "heating return",
          "object": "o6tn2tyn",
          "need": "dh-return",
          "wall": "wyvj1qdt",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xitbczlb"
            ]
          }
        },
        {
          "id": "smxex7kgk1dvie",
          "key": "o68ysskl:wh-cold",
          "kind": "cold",
          "x": 585,
          "y": 477,
          "nx": 1,
          "ny": 0,
          "heightMm": 120,
          "count": 1,
          "label": "Water 1: cold water",
          "note": "cold in, with safety group",
          "object": "o68ysskl",
          "need": "wh-cold",
          "wall": "wfao08rn",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xvdi99nk"
            ]
          }
        },
        {
          "id": "smxex7kgk1e67h",
          "key": "o68ysskl:wh-hot",
          "kind": "hot",
          "x": 585,
          "y": 459,
          "nx": 1,
          "ny": 0,
          "heightMm": 120,
          "count": 1,
          "label": "Water 1: hot water",
          "note": "hot out",
          "object": "o68ysskl",
          "need": "wh-hot",
          "wall": "wfao08rn",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xvdi99nk"
            ]
          }
        },
        {
          "id": "smxex7kgk1f3l3",
          "key": "o68ysskl:wh-power",
          "kind": "power",
          "x": 585,
          "y": 468,
          "nx": 1,
          "ny": 0,
          "heightMm": 400,
          "count": 1,
          "label": "Water 1: socket",
          "note": "heater supply",
          "object": "o68ysskl",
          "need": "wh-power",
          "wall": "wfao08rn",
          "status": "accepted",
          "made": {
            "point": "pzew2gtd"
          }
        },
        {
          "id": "smxex7kgk1ggjc",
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
            "point": "payuh4jj"
          }
        },
        {
          "id": "smxex7kgk1hudk",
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
            "point": "pl0ybph8"
          }
        },
        {
          "id": "smxex7kgk1iyy2",
          "key": "room:r20,20|20,360|400,360|500,20|500,360:switch:oznhj7sc",
          "kind": "switch",
          "x": 395,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Living room: light switch",
          "note": "at the door, on the latch side",
          "wall": "w6t0c97l",
          "status": "accepted",
          "made": {
            "point": "p8r7dja3"
          }
        },
        {
          "id": "smxex7kgk1j9mt",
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
          "wall": "w73zruod",
          "status": "accepted",
          "made": {
            "point": "pitlxsxd"
          }
        },
        {
          "id": "smxex7kgk1kpp0",
          "key": "room:r500,20|500,360|580,360|820,20|820,360:switch:o769gsl4",
          "kind": "switch",
          "x": 595,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Kitchen: light switch",
          "note": "at the door, on the latch side",
          "wall": "w6t0c97l",
          "status": "accepted",
          "made": {
            "point": "p61qqgat"
          }
        },
        {
          "id": "smxex7kgk1ls2q",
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
          "wall": "wpd62mah",
          "status": "accepted",
          "made": {
            "point": "pro6ipz3"
          }
        },
        {
          "id": "smxex7kgk1mzvr",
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
            "point": "p1uoil1h"
          }
        },
        {
          "id": "smxex7kgk1n907",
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
            "point": "p5zmh7kz"
          }
        },
        {
          "id": "smxex7kgk1oryx",
          "key": "room:r20,360|20,680|400,360|400,680:switch:oxegttq3",
          "kind": "switch",
          "x": 395,
          "y": 625,
          "nx": -1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Bedroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "wyvj1qdt",
          "status": "accepted",
          "made": {
            "point": "pmlo5goh"
          }
        },
        {
          "id": "smxex7kgk1pxy1",
          "key": "room:r20,360|20,680|400,360|400,680:switch:oznhj7sc",
          "kind": "switch",
          "x": 395,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Bedroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "w6t0c97l",
          "status": "accepted",
          "made": {
            "point": "p30kpu0q"
          }
        },
        {
          "id": "smxex7kgk1qw2o",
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
          "wall": "w6ymbwfn",
          "status": "accepted",
          "made": {
            "point": "pbk2j5sq"
          }
        },
        {
          "id": "smxex7kgk1rvo1",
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
          "wall": "wh7fkfuj",
          "status": "accepted",
          "made": {
            "point": "pz7gxjp0"
          }
        },
        {
          "id": "smxex7kgk1suqb",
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
            "point": "pokrnvvz"
          }
        },
        {
          "id": "smxex7kgk1twhk",
          "key": "room:r400,360|400,680|500,360|580,360|580,680:switch:on1c2ll6",
          "kind": "switch",
          "x": 550,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "w6ymbwfn",
          "status": "accepted",
          "made": {
            "point": "pkdocevf"
          }
        },
        {
          "id": "smxex7kgk1u23d",
          "key": "room:r400,360|400,680|500,360|580,360|580,680:switch:oxegttq3",
          "kind": "switch",
          "x": 405,
          "y": 625,
          "nx": 1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "wyvj1qdt",
          "status": "accepted",
          "made": {
            "point": "pmi930mc"
          }
        },
        {
          "id": "smxex7kgk1v2ep",
          "key": "room:r400,360|400,680|500,360|580,360|580,680:switch:ogcmudau",
          "kind": "switch",
          "x": 575,
          "y": 520,
          "nx": -1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "wfao08rn",
          "status": "accepted",
          "made": {
            "point": "pns9xkli"
          }
        },
        {
          "id": "smxex7kgk1wrll",
          "key": "room:r580,360|580,680|820,360|820,680:switch:ogcmudau",
          "kind": "switch",
          "x": 585,
          "y": 520,
          "nx": 1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Bathroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "wfao08rn",
          "status": "accepted",
          "made": {
            "point": "p02t7cqz"
          }
        },
        {
          "id": "smxex7kgk1xotq",
          "key": "room:r580,360|580,680|820,360|820,680:switch:o769gsl4",
          "kind": "switch",
          "x": 595,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Bathroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "w6t0c97l",
          "status": "accepted",
          "made": {
            "point": "p5xq3uiv"
          }
        }
      ]
    }
  ],
  "plumbingPanels": [
    {
      "id": "wp96z4jjy",
      "name": "Water panel",
      "code": "WP1",
      "floor": "3rd floor",
      "room": "Hall",
      "devices": [
        {
          "id": "dxaem61n",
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
            "pipe": "ppu9h1ho5"
          },
          "rot": 180
        },
        {
          "id": "d5xjtolt",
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
            "pipe": "pppulngax"
          },
          "rot": 180
        },
        {
          "id": "djhs966b",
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
            "pipe": "ppgr3e5ta"
          },
          "rot": 180
        },
        {
          "id": "d1u221ax",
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
            "pipe": "ppbwqic3z"
          },
          "rot": 180
        },
        {
          "id": "djijzcof",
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
            "pipe": "pp290omw6"
          },
          "rot": 180
        },
        {
          "id": "dfipw4um",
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
            "pipe": "pphz7eih6"
          },
          "rot": 180
        },
        {
          "id": "d9ke0s29",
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
            "pipe": "ppzt4hz7u"
          },
          "rot": 180
        },
        {
          "id": "dk7dvse0",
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
          "id": "dg94270b",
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
          "id": "djx00eto",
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
          "id": "d8syq0rf",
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
          "id": "dq5h9gwi",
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
          "id": "djaj86gy",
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
          "id": "d6cu8749",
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
          "id": "dyvu250i",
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
          "id": "d3g7box2",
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
          "id": "d7v0bvbg",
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
          "id": "dxjdg9ce",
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
          "id": "dw7q3n6m",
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
          "id": "ds9aqrcy",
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
          "id": "dv2ulwb9",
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
          "id": "d6uk6vum",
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
          "id": "dq8c2j80",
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
          "id": "d698xeyn",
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
          "id": "df6c8aox",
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
          "id": "dyq51tj7",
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
          "id": "dyz08un4",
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
          "id": "dv6mooj7",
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
          "id": "dhv9tcc3",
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
          "id": "dmz01ll3",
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
          "id": "deo4hmv2",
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
          "id": "drbe94s6",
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
          "id": "dmf9wfr3",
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
          "id": "dj6oe5dk",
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
          "id": "d8rzpflm",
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
          "id": "doxxgts5",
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
          "id": "wqv0p0ety",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "djx00eto",
            "port": "a"
          },
          "to": {
            "device": "dg94270b",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq01rxbyj",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "djx00eto",
            "port": "b"
          },
          "to": {
            "device": "d8syq0rf",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wq2ax41py",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dq5h9gwi",
            "port": "a"
          },
          "to": {
            "device": "d8syq0rf",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq8ykokkw",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "djaj86gy",
            "port": "a"
          },
          "to": {
            "device": "dq5h9gwi",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqiik2mz5",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d6cu8749",
            "port": "a"
          },
          "to": {
            "device": "djaj86gy",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqskj6iyl",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d6cu8749",
            "port": "b"
          },
          "to": {
            "device": "dyvu250i",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wqwgb3yh0",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3g7box2",
            "port": "a"
          },
          "to": {
            "device": "dyvu250i",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqzwleoof",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3g7box2",
            "port": "b"
          },
          "to": {
            "device": "d7v0bvbg",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wq1hsi82l",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dxjdg9ce",
            "port": "a"
          },
          "to": {
            "device": "d7v0bvbg",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqqgrbcl6",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dxjdg9ce",
            "port": "b"
          },
          "to": {
            "device": "dw7q3n6m",
            "port": "in"
          },
          "rigid": true
        },
        {
          "id": "wqcflqpix",
          "service": "cold",
          "material": "copper",
          "dn": 35,
          "from": {
            "device": "dk7dvse0",
            "port": "out"
          },
          "to": {
            "device": "df6c8aox",
            "port": "a"
          }
        },
        {
          "id": "wq9ljmz3g",
          "service": "cold",
          "material": "pex-al",
          "dn": 25,
          "from": {
            "device": "dyq51tj7",
            "port": "a"
          },
          "to": {
            "device": "dxaem61n",
            "port": "p"
          }
        },
        {
          "id": "wqppiix9a",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dv2ulwb9",
            "port": "in"
          },
          "to": {
            "device": "ds9aqrcy",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq9k28yh9",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "dyz08un4",
            "port": "a"
          },
          "to": {
            "device": "d5xjtolt",
            "port": "p"
          }
        },
        {
          "id": "wq2mf96k2",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "dv6mooj7",
            "port": "a"
          },
          "to": {
            "device": "djhs966b",
            "port": "p"
          }
        },
        {
          "id": "wqrk1uczt",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dhv9tcc3",
            "port": "a"
          },
          "to": {
            "device": "dmz01ll3",
            "port": "a"
          }
        },
        {
          "id": "wqwv8o3de",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "deo4hmv2",
            "port": "a"
          },
          "to": {
            "device": "drbe94s6",
            "port": "a"
          }
        },
        {
          "id": "wqmthzwqk",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dmf9wfr3",
            "port": "a"
          },
          "to": {
            "device": "d1u221ax",
            "port": "p"
          }
        },
        {
          "id": "wquxypw6z",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dj6oe5dk",
            "port": "a"
          },
          "to": {
            "device": "dfipw4um",
            "port": "p"
          }
        },
        {
          "id": "wqsu0y8ot",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d8rzpflm",
            "port": "a"
          },
          "to": {
            "device": "djijzcof",
            "port": "p"
          }
        },
        {
          "id": "wqqbvonhl",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "doxxgts5",
            "port": "a"
          },
          "to": {
            "device": "d9ke0s29",
            "port": "p"
          }
        },
        {
          "id": "wq5rkxj7t",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dg94270b",
            "port": "a"
          },
          "to": {
            "device": "df6c8aox",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqk8r1vz6",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dw7q3n6m",
            "port": "o1"
          },
          "to": {
            "device": "dyq51tj7",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqbz16n5s",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dv2ulwb9",
            "port": "o1"
          },
          "to": {
            "device": "dyz08un4",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq4e9if5v",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dv2ulwb9",
            "port": "o2"
          },
          "to": {
            "device": "dv6mooj7",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqdk8l2mn",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d698xeyn",
            "port": "flow"
          },
          "to": {
            "device": "dhv9tcc3",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq3hi4j4g",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d6uk6vum",
            "port": "in"
          },
          "to": {
            "device": "dmz01ll3",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqjhl96c8",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d698xeyn",
            "port": "return"
          },
          "to": {
            "device": "deo4hmv2",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqhtvui51",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dq8c2j80",
            "port": "in"
          },
          "to": {
            "device": "drbe94s6",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq0esl71d",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d6uk6vum",
            "port": "o1"
          },
          "to": {
            "device": "dmf9wfr3",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqgzjeovk",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d6uk6vum",
            "port": "o2"
          },
          "to": {
            "device": "dj6oe5dk",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqfxbuezz",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dq8c2j80",
            "port": "o1"
          },
          "to": {
            "device": "d8rzpflm",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq7k1rnib",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dq8c2j80",
            "port": "o2"
          },
          "to": {
            "device": "doxxgts5",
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
