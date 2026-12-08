{
  "format": "homecraft",
  "version": 2,
  "name": "Apartment",
  "author": "HomeCraft examples",
  "revision": "A",
  "created": "2026-12-08T19:14:58.580Z",
  "modified": "2026-12-08T19:14:59.225Z",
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
      "id": "pevbnct0",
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
          "id": "i9hpujgw",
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
            "circuit": "cnqalmb6"
          }
        },
        {
          "id": "i14sq7sa",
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
            "circuit": "cjxbslv2"
          }
        },
        {
          "id": "idvskfsl",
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
            "circuit": "c1ujfa5k"
          }
        },
        {
          "id": "iri7v3lj",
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
            "circuit": "cico9x3g"
          }
        },
        {
          "id": "ipauhuop",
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
            "circuit": "cjwm59jv"
          }
        },
        {
          "id": "ij1qynrz",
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
            "circuit": "cj1jwzt4"
          }
        },
        {
          "id": "ig6fozm5",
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
            "circuit": "cj5t9mr5"
          }
        },
        {
          "id": "iuiltvik",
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
            "circuit": "culnf4ol"
          }
        },
        {
          "id": "i1iw3wau",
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
            "circuit": "cj5wswjn"
          }
        },
        {
          "id": "i8gqpnwl",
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
            "circuit": "ctz9zfwu"
          }
        },
        {
          "id": "iimixo1f",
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
            "circuit": "c4zi1r2v"
          }
        },
        {
          "id": "iadzzhj2",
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
            "circuit": "ce4dzqrk"
          }
        },
        {
          "id": "iwktbpnr",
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
            "circuit": "cjjjf1lk"
          }
        },
        {
          "id": "i0dcy08w",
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
            "circuit": "cub0qgn6"
          }
        },
        {
          "id": "ip1x9nqs",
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
            "circuit": "c8g9bhb7"
          }
        },
        {
          "id": "ired42hy",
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
            "circuit": "plumb:dicftte3"
          }
        },
        {
          "id": "ioybx96v",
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
          "id": "iyhrsxt3",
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
          "id": "izja1hke",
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
          "id": "i25kkvrz",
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
          "id": "ix58jrro",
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
          "id": "iwqof228",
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
          "id": "ir4ckdbj",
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
          "id": "ikc12upw",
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
          "id": "ix6mq5v1",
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
          "id": "icdqww7r",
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
          "id": "ieojbsi9",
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
          "id": "ipsrlutp",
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
          "id": "iamn2l5z",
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
          "id": "i41wgwwn",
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
          "id": "iskt9dxg",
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
          "id": "i047swt1",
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
          "id": "in6k5j1j",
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
          "id": "irtckeq9",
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
          "id": "isvszxug",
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
          "id": "iuv203ja",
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
          "id": "i8gp1e9x",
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
          "id": "i0ub5b16",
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
          "id": "wrhui6r1",
          "from": {
            "item": "ioybx96v",
            "terminal": "L1"
          },
          "to": {
            "item": "iyhrsxt3",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wvvf4e80",
          "from": {
            "item": "ioybx96v",
            "terminal": "L2"
          },
          "to": {
            "item": "iyhrsxt3",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w9eydhcm",
          "from": {
            "item": "ioybx96v",
            "terminal": "L3"
          },
          "to": {
            "item": "iyhrsxt3",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "we8g6npw",
          "from": {
            "item": "ioybx96v",
            "terminal": "N"
          },
          "to": {
            "item": "iyhrsxt3",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wcbod3no",
          "from": {
            "item": "ioybx96v",
            "terminal": "PE"
          },
          "to": {
            "item": "i25kkvrz",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wr7axao5",
          "from": {
            "item": "iyhrsxt3",
            "terminal": "B0"
          },
          "to": {
            "item": "ix58jrro",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wdnt16gd",
          "from": {
            "item": "iyhrsxt3",
            "terminal": "B1"
          },
          "to": {
            "item": "ix58jrro",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wm2bzpcj",
          "from": {
            "item": "iyhrsxt3",
            "terminal": "B2"
          },
          "to": {
            "item": "ix58jrro",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wtuzr2vr",
          "from": {
            "item": "iyhrsxt3",
            "terminal": "B3"
          },
          "to": {
            "item": "ix58jrro",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "whu6uka6",
          "from": {
            "item": "ix58jrro",
            "terminal": "B3"
          },
          "to": {
            "item": "izja1hke",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w895em7a",
          "from": {
            "item": "ix58jrro",
            "terminal": "B0"
          },
          "to": {
            "item": "iwqof228",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wfzirqbn",
          "from": {
            "item": "iwqof228",
            "terminal": "B0"
          },
          "to": {
            "item": "i9hpujgw",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wpaik0xd",
          "from": {
            "item": "izja1hke",
            "terminal": "B1"
          },
          "to": {
            "item": "i9hpujgw",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wib5bjmf",
          "from": {
            "item": "i25kkvrz",
            "terminal": "B1"
          },
          "to": {
            "item": "i9hpujgw",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w9duq8w4",
          "from": {
            "item": "ix58jrro",
            "terminal": "B1"
          },
          "to": {
            "item": "ir4ckdbj",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wv9d1wi9",
          "from": {
            "item": "ir4ckdbj",
            "terminal": "B0"
          },
          "to": {
            "item": "i14sq7sa",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w4d82q0p",
          "from": {
            "item": "izja1hke",
            "terminal": "B2"
          },
          "to": {
            "item": "i14sq7sa",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wtcwcl3p",
          "from": {
            "item": "i25kkvrz",
            "terminal": "B2"
          },
          "to": {
            "item": "i14sq7sa",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w5thdizn",
          "from": {
            "item": "ix58jrro",
            "terminal": "B2"
          },
          "to": {
            "item": "ikc12upw",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wbzbptsw",
          "from": {
            "item": "ikc12upw",
            "terminal": "B0"
          },
          "to": {
            "item": "idvskfsl",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w3nd0ege",
          "from": {
            "item": "izja1hke",
            "terminal": "B3"
          },
          "to": {
            "item": "idvskfsl",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wp86n4nq",
          "from": {
            "item": "i25kkvrz",
            "terminal": "B3"
          },
          "to": {
            "item": "idvskfsl",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wfkc77yg",
          "from": {
            "item": "ix58jrro",
            "terminal": "B0"
          },
          "to": {
            "item": "ix6mq5v1",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wf14rze4",
          "from": {
            "item": "ix6mq5v1",
            "terminal": "B0"
          },
          "to": {
            "item": "iri7v3lj",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wz2mm0hq",
          "from": {
            "item": "izja1hke",
            "terminal": "B4"
          },
          "to": {
            "item": "iri7v3lj",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w4xwephz",
          "from": {
            "item": "i25kkvrz",
            "terminal": "B4"
          },
          "to": {
            "item": "iri7v3lj",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wzwfib8j",
          "from": {
            "item": "ix58jrro",
            "terminal": "B1"
          },
          "to": {
            "item": "icdqww7r",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wknf5osv",
          "from": {
            "item": "icdqww7r",
            "terminal": "B0"
          },
          "to": {
            "item": "ipauhuop",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wbsl12r4",
          "from": {
            "item": "izja1hke",
            "terminal": "B5"
          },
          "to": {
            "item": "ipauhuop",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wnv57o09",
          "from": {
            "item": "i25kkvrz",
            "terminal": "B5"
          },
          "to": {
            "item": "ipauhuop",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "witn2s7v",
          "from": {
            "item": "ix58jrro",
            "terminal": "B2"
          },
          "to": {
            "item": "ieojbsi9",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wpx75csm",
          "from": {
            "item": "ieojbsi9",
            "terminal": "B0"
          },
          "to": {
            "item": "ij1qynrz",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "whipddl1",
          "from": {
            "item": "izja1hke",
            "terminal": "B6"
          },
          "to": {
            "item": "ij1qynrz",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wgkddsq8",
          "from": {
            "item": "i25kkvrz",
            "terminal": "B6"
          },
          "to": {
            "item": "ij1qynrz",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wtuvhuj5",
          "from": {
            "item": "ix58jrro",
            "terminal": "B0"
          },
          "to": {
            "item": "ipsrlutp",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w00bm1rm",
          "from": {
            "item": "ipsrlutp",
            "terminal": "B0"
          },
          "to": {
            "item": "ig6fozm5",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wbhxzuek",
          "from": {
            "item": "izja1hke",
            "terminal": "B7"
          },
          "to": {
            "item": "ig6fozm5",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w9dabfjg",
          "from": {
            "item": "i25kkvrz",
            "terminal": "B7"
          },
          "to": {
            "item": "ig6fozm5",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w90adohg",
          "from": {
            "item": "ix58jrro",
            "terminal": "B1"
          },
          "to": {
            "item": "iamn2l5z",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w0vxhyjj",
          "from": {
            "item": "iamn2l5z",
            "terminal": "B0"
          },
          "to": {
            "item": "iuiltvik",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wqphhf9j",
          "from": {
            "item": "izja1hke",
            "terminal": "B8"
          },
          "to": {
            "item": "iuiltvik",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w4pyhjo6",
          "from": {
            "item": "i25kkvrz",
            "terminal": "B8"
          },
          "to": {
            "item": "iuiltvik",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wly3znhe",
          "from": {
            "item": "iyhrsxt3",
            "terminal": "B0"
          },
          "to": {
            "item": "i41wgwwn",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wsakwoq4",
          "from": {
            "item": "iyhrsxt3",
            "terminal": "B1"
          },
          "to": {
            "item": "i41wgwwn",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "woq3dl0j",
          "from": {
            "item": "iyhrsxt3",
            "terminal": "B2"
          },
          "to": {
            "item": "i41wgwwn",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wcw8eahv",
          "from": {
            "item": "iyhrsxt3",
            "terminal": "B3"
          },
          "to": {
            "item": "i41wgwwn",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wkfbpv7l",
          "from": {
            "item": "i41wgwwn",
            "terminal": "B3"
          },
          "to": {
            "item": "izja1hke",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wupxr058",
          "from": {
            "item": "i41wgwwn",
            "terminal": "B2"
          },
          "to": {
            "item": "iskt9dxg",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wmp1vq94",
          "from": {
            "item": "iskt9dxg",
            "terminal": "B0"
          },
          "to": {
            "item": "i1iw3wau",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wsdpggiw",
          "from": {
            "item": "izja1hke",
            "terminal": "B9"
          },
          "to": {
            "item": "i1iw3wau",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wlcdzgo4",
          "from": {
            "item": "i25kkvrz",
            "terminal": "B9"
          },
          "to": {
            "item": "i1iw3wau",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wfxgw9g4",
          "from": {
            "item": "i41wgwwn",
            "terminal": "B0"
          },
          "to": {
            "item": "i047swt1",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "whnz2093",
          "from": {
            "item": "i047swt1",
            "terminal": "B0"
          },
          "to": {
            "item": "i8gqpnwl",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wo8a0b3x",
          "from": {
            "item": "izja1hke",
            "terminal": "B10"
          },
          "to": {
            "item": "i8gqpnwl",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w5jyywg5",
          "from": {
            "item": "i25kkvrz",
            "terminal": "B10"
          },
          "to": {
            "item": "i8gqpnwl",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wb47dmvg",
          "from": {
            "item": "i41wgwwn",
            "terminal": "B1"
          },
          "to": {
            "item": "in6k5j1j",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w2rwokh6",
          "from": {
            "item": "in6k5j1j",
            "terminal": "B0"
          },
          "to": {
            "item": "iimixo1f",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w85b7hc2",
          "from": {
            "item": "izja1hke",
            "terminal": "B11"
          },
          "to": {
            "item": "iimixo1f",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wipqrwig",
          "from": {
            "item": "i25kkvrz",
            "terminal": "B11"
          },
          "to": {
            "item": "iimixo1f",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wfdk7j07",
          "from": {
            "item": "i41wgwwn",
            "terminal": "B2"
          },
          "to": {
            "item": "irtckeq9",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "ww530e0z",
          "from": {
            "item": "irtckeq9",
            "terminal": "B0"
          },
          "to": {
            "item": "iadzzhj2",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wxg2swda",
          "from": {
            "item": "izja1hke",
            "terminal": "B12"
          },
          "to": {
            "item": "iadzzhj2",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wm1ggc0g",
          "from": {
            "item": "i25kkvrz",
            "terminal": "B12"
          },
          "to": {
            "item": "iadzzhj2",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w5hmcnjx",
          "from": {
            "item": "i41wgwwn",
            "terminal": "B0"
          },
          "to": {
            "item": "isvszxug",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wqa0rlkb",
          "from": {
            "item": "isvszxug",
            "terminal": "B0"
          },
          "to": {
            "item": "iwktbpnr",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w1q5gxyq",
          "from": {
            "item": "izja1hke",
            "terminal": "B13"
          },
          "to": {
            "item": "iwktbpnr",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wz794v07",
          "from": {
            "item": "i25kkvrz",
            "terminal": "B13"
          },
          "to": {
            "item": "iwktbpnr",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w1g7144s",
          "from": {
            "item": "i41wgwwn",
            "terminal": "B1"
          },
          "to": {
            "item": "iuv203ja",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wrc7mawt",
          "from": {
            "item": "iuv203ja",
            "terminal": "B0"
          },
          "to": {
            "item": "i0dcy08w",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wzluijij",
          "from": {
            "item": "izja1hke",
            "terminal": "B14"
          },
          "to": {
            "item": "i0dcy08w",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w668k9h1",
          "from": {
            "item": "i25kkvrz",
            "terminal": "B14"
          },
          "to": {
            "item": "i0dcy08w",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wn9yx1zr",
          "from": {
            "item": "i41wgwwn",
            "terminal": "B2"
          },
          "to": {
            "item": "i8gp1e9x",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wzxm30t1",
          "from": {
            "item": "i8gp1e9x",
            "terminal": "B0"
          },
          "to": {
            "item": "ip1x9nqs",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wu45aty3",
          "from": {
            "item": "izja1hke",
            "terminal": "B15"
          },
          "to": {
            "item": "ip1x9nqs",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wmqigg7m",
          "from": {
            "item": "i25kkvrz",
            "terminal": "B15"
          },
          "to": {
            "item": "ip1x9nqs",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wq41ltmw",
          "from": {
            "item": "i41wgwwn",
            "terminal": "B0"
          },
          "to": {
            "item": "i0ub5b16",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w7xwblvu",
          "from": {
            "item": "i0ub5b16",
            "terminal": "B0"
          },
          "to": {
            "item": "ired42hy",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wxonjyhq",
          "from": {
            "item": "izja1hke",
            "terminal": "B16"
          },
          "to": {
            "item": "ired42hy",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wpae6izy",
          "from": {
            "item": "i25kkvrz",
            "terminal": "B16"
          },
          "to": {
            "item": "ired42hy",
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
      "id": "ppb1ggb9",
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
          "id": "idj0ndi0",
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
          "id": "iy8ha056",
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
            "circuit": "c0s1ntqv",
            "point": "p1bq2br1",
            "port": 0
          }
        },
        {
          "id": "itnkl7v7",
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
            "circuit": "c0s1ntqv",
            "point": "pyqp04zy",
            "port": 0
          }
        },
        {
          "id": "ifzbrhll",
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
            "circuit": "c0s1ntqv",
            "point": "pljf132j",
            "port": 0
          }
        },
        {
          "id": "ikzpk8hb",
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
            "circuit": "c2mm3uwm",
            "point": "pfqzsilw",
            "port": 0
          }
        }
      ],
      "wires": [
        {
          "id": "w3p9657w",
          "from": {
            "item": "iy8ha056",
            "terminal": "port"
          },
          "to": {
            "item": "idj0ndi0",
            "terminal": "P0_0"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ1"
        },
        {
          "id": "wme4mdck",
          "from": {
            "item": "itnkl7v7",
            "terminal": "port"
          },
          "to": {
            "item": "idj0ndi0",
            "terminal": "P0_1"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ2"
        },
        {
          "id": "wxr7cv74",
          "from": {
            "item": "ifzbrhll",
            "terminal": "port"
          },
          "to": {
            "item": "idj0ndi0",
            "terminal": "P0_2"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ3"
        },
        {
          "id": "w398kc8n",
          "from": {
            "item": "ikzpk8hb",
            "terminal": "port"
          },
          "to": {
            "item": "idj0ndi0",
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
      "id": "fhehazm3",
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
          "id": "pal4e3g2",
          "kind": "socket",
          "x": 450,
          "y": 28,
          "label": "S1",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "o4jstvnx",
            "need": "sockets"
          },
          "note": "beside the sofa"
        },
        {
          "id": "pylwi980",
          "kind": "socket",
          "x": 150,
          "y": 355,
          "label": "S2",
          "layer": "walls",
          "count": 3,
          "watts": 150,
          "heightMm": 1000,
          "source": {
            "object": "o7sdo6g4",
            "need": "tv-power"
          },
          "note": "behind the TV"
        },
        {
          "id": "p1bq2br1",
          "kind": "network",
          "x": 165,
          "y": 355,
          "label": "RJ1",
          "layer": "walls",
          "heightMm": 1000,
          "source": {
            "object": "o7sdo6g4",
            "need": "tv-net"
          },
          "note": "TV / media network"
        },
        {
          "id": "pfqzsilw",
          "kind": "tv",
          "x": 135,
          "y": 355,
          "label": "TV1",
          "layer": "walls",
          "heightMm": 1000,
          "source": {
            "object": "o7sdo6g4",
            "need": "tv-coax"
          },
          "note": "aerial"
        },
        {
          "id": "pa3leump",
          "kind": "socket",
          "x": 90,
          "y": 355,
          "label": "S3",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "o7sdo6g4",
            "need": "unit-power"
          },
          "note": "for the media devices in the unit"
        },
        {
          "id": "p3h45jtc",
          "kind": "socket",
          "x": 28,
          "y": 330,
          "label": "S4",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "o9ugvtot",
            "need": "lamp-power"
          },
          "note": "beside the lamp"
        },
        {
          "id": "p3lqx94h",
          "kind": "socket",
          "x": 555,
          "y": 28,
          "label": "S5",
          "layer": "walls",
          "watts": 150,
          "heightMm": 400,
          "source": {
            "object": "osurfwkh",
            "need": "fridge-power"
          },
          "note": "fridge socket (never switched off)"
        },
        {
          "id": "p07aju11",
          "kind": "socket",
          "x": 604,
          "y": 28,
          "label": "S6",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 1100,
          "source": {
            "object": "opsl7t3b",
            "need": "counter-power"
          },
          "note": "worktop sockets"
        },
        {
          "id": "pvdb72vy",
          "kind": "socket",
          "x": 758,
          "y": 28,
          "label": "S7",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "owzkyx8y",
            "need": "dw-power"
          },
          "note": "beside the dishwasher"
        },
        {
          "id": "py2gtiue",
          "kind": "socket",
          "x": 780,
          "y": 28,
          "label": "S8",
          "layer": "walls",
          "watts": 150,
          "heightMm": 600,
          "source": {
            "object": "og1svxjd",
            "need": "hob-power"
          },
          "note": "cooker connection (three phase hobs: 5 x 2.5 mm²), behind the hob"
        },
        {
          "id": "pakx50g4",
          "kind": "socket",
          "x": 813,
          "y": 205,
          "label": "S9",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "oqv0xv44",
            "need": "table-power"
          },
          "note": "floor or wall point for the table"
        },
        {
          "id": "pa91dlie",
          "kind": "light",
          "x": 700,
          "y": 240,
          "label": "L1",
          "layer": "ceiling",
          "watts": 60,
          "source": {
            "object": "opaebaof",
            "need": "pendant-point"
          },
          "note": "ceiling light point"
        },
        {
          "id": "pcco26s6",
          "kind": "socket",
          "x": 53,
          "y": 365,
          "label": "S10",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 650,
          "source": {
            "object": "o8tute1q",
            "need": "sockets"
          },
          "note": "bedside sockets"
        },
        {
          "id": "pdixr3uo",
          "kind": "switch",
          "x": 53,
          "y": 365,
          "label": "SW1",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "source": {
            "object": "o8tute1q",
            "need": "switch"
          },
          "note": "light switch within reach of the bed"
        },
        {
          "id": "pyqp04zy",
          "kind": "network",
          "x": 53,
          "y": 365,
          "label": "RJ2",
          "layer": "walls",
          "heightMm": 650,
          "source": {
            "object": "o8tute1q",
            "need": "usb"
          },
          "note": "optional data point for a bedside hub"
        },
        {
          "id": "pumnbx9x",
          "kind": "socket",
          "x": 258,
          "y": 365,
          "label": "S11",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 650,
          "source": {
            "object": "omzkac10",
            "need": "sockets"
          },
          "note": "bedside sockets"
        },
        {
          "id": "pna80060",
          "kind": "switch",
          "x": 258,
          "y": 365,
          "label": "SW2",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "source": {
            "object": "omzkac10",
            "need": "switch"
          },
          "note": "light switch within reach of the bed"
        },
        {
          "id": "pljf132j",
          "kind": "network",
          "x": 258,
          "y": 365,
          "label": "RJ3",
          "layer": "walls",
          "heightMm": 650,
          "source": {
            "object": "omzkac10",
            "need": "usb"
          },
          "note": "optional data point for a bedside hub"
        },
        {
          "id": "p9zazwcx",
          "kind": "socket",
          "x": 813,
          "y": 528,
          "label": "S12",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "ofmh8vq0",
            "need": "wm-power"
          },
          "note": "beside the washing machine"
        },
        {
          "id": "pg3gl2dd",
          "kind": "socket",
          "x": 595,
          "y": 673,
          "label": "S13",
          "layer": "walls",
          "watts": 150,
          "heightMm": 1100,
          "source": {
            "object": "o4xyoqju",
            "need": "wb-power"
          },
          "note": "shaver / hair dryer socket (not within 0.6 m of the basin)"
        },
        {
          "id": "p8i4ay2c",
          "kind": "light",
          "x": 650,
          "y": 673,
          "label": "L2",
          "layer": "ceiling",
          "watts": 60,
          "heightMm": 1900,
          "source": {
            "object": "o4xyoqju",
            "need": "wb-light"
          },
          "note": "mirror light"
        },
        {
          "id": "pbb8rqyy",
          "kind": "socket",
          "x": 563,
          "y": 475,
          "label": "S14",
          "layer": "walls",
          "watts": 150,
          "heightMm": 2500,
          "source": {
            "object": "ospqw030",
            "need": "dh-power"
          },
          "note": "controller and meter supply"
        },
        {
          "id": "pjz8623t",
          "kind": "socket",
          "x": 585,
          "y": 468,
          "label": "S15",
          "layer": "walls",
          "watts": 150,
          "heightMm": 400,
          "source": {
            "object": "oj243n4l",
            "need": "wh-power"
          },
          "note": "heater supply"
        },
        {
          "id": "p33orueg",
          "kind": "light",
          "x": 140,
          "y": 190,
          "label": "L3",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "prmtmow6",
          "kind": "light",
          "x": 380,
          "y": 190,
          "label": "L4",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "ptgc94i2",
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
          "id": "pjcuwbgs",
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
          "id": "p07bvra0",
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
          "id": "pw9sjc47",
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
          "id": "ppu6fnyw",
          "kind": "light",
          "x": 115,
          "y": 520,
          "label": "L5",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pkz4vd28",
          "kind": "light",
          "x": 305,
          "y": 520,
          "label": "L6",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pjit1unl",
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
          "id": "pldv4nqb",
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
          "id": "p9evqtmw",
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
          "id": "p9q96cof",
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
          "id": "p86w33eq",
          "kind": "light",
          "x": 490,
          "y": 520,
          "label": "L7",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pldbztzu",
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
          "id": "pbl084ce",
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
          "id": "p1mvnwby",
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
          "id": "pn9yb3td",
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
          "id": "pye2q3l5",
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
          "id": "mldx6whb",
          "panelId": "pevbnct0",
          "x": 408,
          "y": 630
        },
        {
          "id": "mc7rwuvu",
          "panelId": "ppb1ggb9",
          "x": 408,
          "y": 430
        }
      ],
      "circuits": [
        {
          "id": "cnqalmb6",
          "name": "Lighting: Kitchen",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pa91dlie"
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
              "point": "p07bvra0"
            }
          ],
          "layer": "ceiling",
          "panel": "mldx6whb",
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
                "wall": "wvwqggh8",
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
                "wall": "wvwqggh8",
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
                "wall": "wr5ovt9d",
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
          "id": "cjxbslv2",
          "name": "Lighting: Bedroom",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pdixr3uo"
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
              "point": "ppu6fnyw"
            },
            {
              "point": "pkz4vd28"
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
              "point": "pjit1unl"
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
              "point": "pldv4nqb"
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
              "point": "pna80060"
            }
          ],
          "layer": "walls",
          "panel": "mldx6whb",
          "feed": "pjit1unl",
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
                "wall": "wvwqggh8",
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
                "wall": "wr5ovt9d",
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
                "wall": "wr5ovt9d",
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
                "wall": "wvwqggh8",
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
                "wall": "wvwqggh8",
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
                "wall": "wr5ovt9d",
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
          "id": "c1ujfa5k",
          "name": "Lighting: Bathroom",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pn9yb3td"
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
              "point": "pye2q3l5"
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
              "point": "p8i4ay2c"
            }
          ],
          "layer": "walls",
          "panel": "mldx6whb",
          "feed": "pn9yb3td",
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
                "wall": "w0j52wij",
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
                "wall": "wvwqggh8",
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
                "wall": "wvwqggh8",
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
                "wall": "w0j52wij",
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
                "wall": "wf44opx7",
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
                "wall": "w0j52wij",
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
                "wall": "wf44opx7",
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
                "wall": "w0j52wij",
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
                "wall": "wr5ovt9d",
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
          "id": "cico9x3g",
          "name": "Lighting: Living room",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "ptgc94i2"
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
              "point": "prmtmow6"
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
              "point": "p33orueg"
            }
          ],
          "layer": "walls",
          "panel": "mldx6whb",
          "feed": "ptgc94i2",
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
                "wall": "wvwqggh8",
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
                "wall": "wvwqggh8",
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
                "wall": "wr5ovt9d",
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
          "id": "cjwm59jv",
          "name": "Lighting: Hall",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pldbztzu"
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
              "point": "pbl084ce"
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
              "point": "p86w33eq"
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
              "point": "p1mvnwby"
            }
          ],
          "layer": "walls",
          "panel": "mldx6whb",
          "feed": "pbl084ce",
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
                "wall": "wf44opx7",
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
                "wall": "wr5ovt9d",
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
                "wall": "wf44opx7",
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
                "wall": "wr5ovt9d",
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
                "wall": "wr5ovt9d",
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
                "wall": "w0j52wij",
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
                "wall": "wr5ovt9d",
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
          "id": "cj1jwzt4",
          "name": "Appliance: S5",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p3lqx94h"
            }
          ],
          "layer": "walls",
          "panel": "mldx6whb",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w0ijjjhc",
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
                "wall": "w3y1367b",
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
                "wall": "w0ijjjhc",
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
                "wall": "w3y1367b",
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
                "wall": "wr5ovt9d",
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
          "id": "cj5t9mr5",
          "name": "Appliance: S7",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pvdb72vy"
            }
          ],
          "layer": "walls",
          "panel": "mldx6whb",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w0ijjjhc",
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
                "wall": "w3y1367b",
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
                "wall": "w0ijjjhc",
                "p": [
                  [
                    480,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3y1367b",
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
                "wall": "wr5ovt9d",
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
          "id": "culnf4ol",
          "name": "Appliance: S8",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "py2gtiue"
            }
          ],
          "layer": "walls",
          "panel": "mldx6whb",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w0ijjjhc",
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
                "wall": "w3y1367b",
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
                "wall": "w0ijjjhc",
                "p": [
                  [
                    480,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w3y1367b",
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
                "wall": "wr5ovt9d",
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
          "id": "cj5wswjn",
          "name": "Appliance: S12",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p9zazwcx"
            }
          ],
          "layer": "walls",
          "panel": "mldx6whb",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wooqn0z2",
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
                "wall": "wf44opx7",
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
                "wall": "wooqn0z2",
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
                "wall": "wf44opx7",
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
                "wall": "wf44opx7",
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
                "wall": "wr5ovt9d",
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
                "wall": "wf44opx7",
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
                "wall": "wr5ovt9d",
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
          "id": "ctz9zfwu",
          "name": "Appliance: S14",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pbb8rqyy"
            }
          ],
          "layer": "walls",
          "panel": "mldx6whb",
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
                "wall": "wr5ovt9d",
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
          "id": "c4zi1r2v",
          "name": "Appliance: S15",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pjz8623t"
            }
          ],
          "layer": "walls",
          "panel": "mldx6whb",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w0j52wij",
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
                "wall": "wr5ovt9d",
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
          "id": "ce4dzqrk",
          "name": "Sockets: Living room",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pal4e3g2"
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
              "point": "pjcuwbgs"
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
              "point": "pylwi980"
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
              "point": "pa3leump"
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
              "point": "p3h45jtc"
            }
          ],
          "layer": "walls",
          "panel": "mldx6whb",
          "feed": "pylwi980",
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
                "wall": "w0ijjjhc",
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
                "wall": "w0ijjjhc",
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
                "wall": "wpgtzcy6",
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
                "wall": "wvwqggh8",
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
                "wall": "wpgtzcy6",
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
                "wall": "wvwqggh8",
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
                "wall": "wvwqggh8",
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
                "wall": "wvwqggh8",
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
                "wall": "wpgtzcy6",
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
                "wall": "wvwqggh8",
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
                "wall": "wpgtzcy6",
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
                "wall": "wvwqggh8",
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
                "wall": "wpgtzcy6",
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
                "wall": "wf44opx7",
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
                "wall": "wr5ovt9d",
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
                "wall": "wf44opx7",
                "p": [
                  [
                    420,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wr5ovt9d",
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
          "id": "cjjjf1lk",
          "name": "Sockets: Kitchen",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p07aju11"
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
              "point": "pakx50g4"
            }
          ],
          "layer": "walls",
          "panel": "mldx6whb",
          "legs": [
            [
              {
                "k": "w",
                "wall": "w0ijjjhc",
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
                "wall": "wooqn0z2",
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
                "wall": "w0ijjjhc",
                "p": [
                  [
                    800,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wooqn0z2",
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
                "wall": "wooqn0z2",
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
                "wall": "wf44opx7",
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
                "wall": "wf44opx7",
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
                "wall": "wr5ovt9d",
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
                "wall": "wf44opx7",
                "p": [
                  [
                    420,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wr5ovt9d",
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
          "id": "cub0qgn6",
          "name": "Sockets: Bedroom",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pcco26s6"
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
              "point": "p9q96cof"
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
              "point": "p9evqtmw"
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
              "point": "pumnbx9x"
            }
          ],
          "layer": "walls",
          "panel": "mldx6whb",
          "feed": "p9evqtmw",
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
                "wall": "wvwqggh8",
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
                "wall": "wpgtzcy6",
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
                "wall": "wvwqggh8",
                "p": [
                  [
                    0,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wpgtzcy6",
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
                "wall": "wpgtzcy6",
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
                "wall": "wf44opx7",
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
                "wall": "wf44opx7",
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
                "wall": "wvwqggh8",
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
                "wall": "wf44opx7",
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
                "wall": "wr5ovt9d",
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
                "wall": "wf44opx7",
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
                "wall": "wr5ovt9d",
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
          "id": "c8g9bhb7",
          "name": "Sockets: Bathroom",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pg3gl2dd"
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
              "point": "pw9sjc47"
            }
          ],
          "layer": "walls",
          "panel": "mldx6whb",
          "feed": "pg3gl2dd",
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
                "wall": "wf44opx7",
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
                "wall": "wooqn0z2",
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
                "wall": "wvwqggh8",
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
                "wall": "wf44opx7",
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
                "wall": "wr5ovt9d",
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
          "id": "c0s1ntqv",
          "name": "Network cables",
          "medium": "network",
          "topology": "star",
          "cable": "Cat6",
          "color": "#2563eb",
          "nodes": [
            {
              "point": "p1bq2br1"
            },
            {
              "point": "pyqp04zy"
            },
            {
              "point": "pljf132j"
            }
          ],
          "layer": "walls",
          "panel": "mc7rwuvu",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wvwqggh8",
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
                "wall": "wr5ovt9d",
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
                "wall": "wvwqggh8",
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
                "wall": "wr5ovt9d",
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
                "wall": "wvwqggh8",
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
                "wall": "wr5ovt9d",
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
            "p1bq2br1": [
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
            "pyqp04zy": [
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
            "pljf132j": [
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
          "id": "c2mm3uwm",
          "name": "TV cables",
          "medium": "coax",
          "topology": "star",
          "cable": "RG6",
          "color": "#9333ea",
          "nodes": [
            {
              "point": "pfqzsilw"
            }
          ],
          "layer": "walls",
          "panel": "mc7rwuvu",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wvwqggh8",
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
                "wall": "wr5ovt9d",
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
            "pfqzsilw": [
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
          "id": "w0ijjjhc",
          "x1": 20,
          "y1": 20,
          "x2": 820,
          "y2": 20,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wooqn0z2",
          "x1": 820,
          "y1": 20,
          "x2": 820,
          "y2": 680,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wf44opx7",
          "x1": 820,
          "y1": 680,
          "x2": 20,
          "y2": 680,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wpgtzcy6",
          "x1": 20,
          "y1": 680,
          "x2": 20,
          "y2": 20,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wvwqggh8",
          "x1": 20,
          "y1": 360,
          "x2": 820,
          "y2": 360,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "w3y1367b",
          "x1": 500,
          "y1": 20,
          "x2": 500,
          "y2": 360,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "wr5ovt9d",
          "x1": 400,
          "y1": 360,
          "x2": 400,
          "y2": 680,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "w0j52wij",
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
          "id": "okjz9zjv",
          "wallId": "wf44opx7",
          "kind": "door",
          "t": 0.4125,
          "widthMm": 900,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "oqqddv31",
          "wallId": "wr5ovt9d",
          "kind": "door",
          "t": 0.65625,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "left"
        },
        {
          "id": "owgbmxau",
          "wallId": "w0j52wij",
          "kind": "door",
          "t": 0.65625,
          "widthMm": 700,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "ojcqnkjy",
          "wallId": "wvwqggh8",
          "kind": "door",
          "t": 0.5375,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "o5sg3p41",
          "wallId": "wvwqggh8",
          "kind": "door",
          "t": 0.65,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "left"
        },
        {
          "id": "oo3ic0km",
          "wallId": "w0ijjjhc",
          "kind": "window",
          "t": 0.175,
          "widthMm": 1800,
          "heightMm": 1400,
          "sillMm": 900
        },
        {
          "id": "o2w8wg1d",
          "wallId": "wpgtzcy6",
          "kind": "window",
          "t": 0.696969696969697,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "oaira0jz",
          "wallId": "w0ijjjhc",
          "kind": "window",
          "t": 0.825,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "oww69p52",
          "wallId": "wooqn0z2",
          "kind": "window",
          "t": 0.25757575757575757,
          "widthMm": 1000,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "o1i0njcu",
          "wallId": "wpgtzcy6",
          "kind": "window",
          "t": 0.21212121212121213,
          "widthMm": 1400,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "ouhyc6g6",
          "wallId": "wf44opx7",
          "kind": "window",
          "t": 0.775,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "opjy4jl5",
          "wallId": "wf44opx7",
          "kind": "window",
          "t": 0.15,
          "widthMm": 600,
          "heightMm": 600,
          "sillMm": 1300
        }
      ],
      "objects": [
        {
          "id": "o4jstvnx",
          "def": "sofa",
          "x": 320,
          "y": 72.5,
          "rot": 0,
          "label": "Sofa 1",
          "attach": {
            "wall": "w0ijjjhc",
            "side": -1
          }
        },
        {
          "id": "o7sdo6g4",
          "def": "tv-unit",
          "x": 150,
          "y": 335,
          "rot": 180,
          "label": "TV 1",
          "attach": {
            "wall": "wvwqggh8",
            "side": 1
          }
        },
        {
          "id": "oy4ji80l",
          "def": "coffee-table",
          "x": 320,
          "y": 200,
          "rot": 0,
          "label": "Coffee 1"
        },
        {
          "id": "o4q1ga28",
          "def": "bookshelf",
          "x": 480,
          "y": 90,
          "rot": 90,
          "label": "Bookshelf 1",
          "attach": {
            "wall": "w3y1367b",
            "side": -1
          }
        },
        {
          "id": "oyurl9mw",
          "def": "hvac-radiator",
          "x": 32.5,
          "y": 220,
          "rot": 270,
          "label": "Panel 1",
          "params": {
            "width": 1000
          },
          "attach": {
            "wall": "wpgtzcy6",
            "side": -1
          }
        },
        {
          "id": "o9ugvtot",
          "def": "lamp-floor",
          "x": 45,
          "y": 330,
          "rot": 270,
          "label": "Floor 1",
          "attach": {
            "wall": "wpgtzcy6",
            "side": -1
          }
        },
        {
          "id": "osurfwkh",
          "def": "fridge",
          "x": 540,
          "y": 60,
          "rot": 0,
          "label": "Fridge-freez 1",
          "attach": {
            "wall": "w0ijjjhc",
            "side": -1
          }
        },
        {
          "id": "opsl7t3b",
          "def": "kitchen-sink",
          "x": 630,
          "y": 57.5,
          "rot": 0,
          "label": "Kitchen 1",
          "attach": {
            "wall": "w0ijjjhc",
            "side": -1
          }
        },
        {
          "id": "owzkyx8y",
          "def": "dishwasher",
          "x": 720,
          "y": 57.5,
          "rot": 0,
          "label": "Dishwasher 1",
          "attach": {
            "wall": "w0ijjjhc",
            "side": -1
          }
        },
        {
          "id": "og1svxjd",
          "def": "hob",
          "x": 780,
          "y": 53.5,
          "rot": 0,
          "label": "Hob 1",
          "attach": {
            "wall": "w0ijjjhc",
            "side": -1
          }
        },
        {
          "id": "oqv0xv44",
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
          "id": "ow0stzzu",
          "def": "chair",
          "x": 675,
          "y": 175,
          "rot": 0,
          "label": "Chair 1"
        },
        {
          "id": "o51gzmaw",
          "def": "chair",
          "x": 725,
          "y": 175,
          "rot": 0,
          "label": "Chair 2"
        },
        {
          "id": "o725xoig",
          "def": "hvac-radiator",
          "x": 807.5,
          "y": 190,
          "rot": 90,
          "label": "Panel 2",
          "params": {
            "width": 800
          },
          "attach": {
            "wall": "wooqn0z2",
            "side": -1
          }
        },
        {
          "id": "opaebaof",
          "def": "pendant",
          "x": 700,
          "y": 240,
          "rot": 0,
          "label": "Pendant 1"
        },
        {
          "id": "o8tute1q",
          "def": "nightstand",
          "x": 53,
          "y": 385,
          "rot": 0,
          "label": "Nightstand 1",
          "attach": {
            "wall": "wvwqggh8",
            "side": -1
          }
        },
        {
          "id": "obhf7njm",
          "def": "bed",
          "x": 155,
          "y": 465,
          "rot": 0,
          "label": "Bed 1",
          "attach": {
            "wall": "wvwqggh8",
            "side": -1
          }
        },
        {
          "id": "omzkac10",
          "def": "nightstand",
          "x": 258,
          "y": 385,
          "rot": 0,
          "label": "Nightstand 2",
          "attach": {
            "wall": "wvwqggh8",
            "side": -1
          }
        },
        {
          "id": "o5uhubg5",
          "def": "wardrobe",
          "x": 365,
          "y": 425,
          "rot": 90,
          "label": "Wardrobe 1",
          "params": {
            "width": 1000
          },
          "attach": {
            "wall": "wr5ovt9d",
            "side": -1
          }
        },
        {
          "id": "oedvf9iv",
          "def": "hvac-radiator",
          "x": 32.5,
          "y": 550,
          "rot": 270,
          "label": "Panel 3",
          "params": {
            "width": 1000
          },
          "attach": {
            "wall": "wpgtzcy6",
            "side": -1
          }
        },
        {
          "id": "oa4ns1lm",
          "def": "bath",
          "x": 675,
          "y": 402.5,
          "rot": 0,
          "label": "Bath 1",
          "attach": {
            "wall": "wvwqggh8",
            "side": -1
          }
        },
        {
          "id": "ofmh8vq0",
          "def": "washer",
          "x": 782.5,
          "y": 490,
          "rot": 90,
          "label": "Washing 1",
          "attach": {
            "wall": "wooqn0z2",
            "side": -1
          }
        },
        {
          "id": "o4xyoqju",
          "def": "basin",
          "x": 650,
          "y": 649.5,
          "rot": 180,
          "label": "Wash 1",
          "attach": {
            "wall": "wf44opx7",
            "side": -1
          }
        },
        {
          "id": "o9uwivz5",
          "def": "wc",
          "x": 719,
          "y": 640,
          "rot": 180,
          "label": "WC 1",
          "attach": {
            "wall": "wf44opx7",
            "side": -1
          }
        },
        {
          "id": "oldspq9p",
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
            "wall": "wooqn0z2",
            "side": -1
          }
        },
        {
          "id": "o47ulsyg",
          "def": "hvac-radiator",
          "x": 410,
          "y": 500,
          "rot": 270,
          "label": "Panel 4",
          "params": {
            "width": 600
          },
          "attach": {
            "wall": "wr5ovt9d",
            "side": 1
          }
        },
        {
          "id": "ospqw030",
          "def": "hvac-district-unit",
          "x": 562.5,
          "y": 475,
          "rot": 90,
          "label": "District 1",
          "attach": {
            "wall": "w0j52wij",
            "side": -1
          }
        },
        {
          "id": "oj243n4l",
          "def": "water-heater",
          "x": 607.5,
          "y": 468,
          "rot": 270,
          "label": "Water 1",
          "attach": {
            "wall": "w0j52wij",
            "side": 1
          }
        }
      ],
      "plumbing": {
        "fixtures": [
          {
            "id": "xk97vtaz",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 175,
            "label": "RA1",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oyurl9mw",
              "need": "rad-flow"
            },
            "flowLpm": 0.8
          },
          {
            "id": "xzitqr79",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 265,
            "label": "RA2",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oyurl9mw",
              "need": "rad-return"
            },
            "flowLpm": 0.8
          },
          {
            "id": "xkrw0y8v",
            "kind": "faucet",
            "appliance": "kitchen-sink",
            "x": 611,
            "y": 28,
            "label": "KS1",
            "heightMm": 550,
            "source": {
              "object": "opsl7t3b",
              "need": "sink-cold"
            }
          },
          {
            "id": "xgnjlzbi",
            "kind": "siphon",
            "appliance": "kitchen-sink",
            "x": 611,
            "y": 28,
            "label": "KS2",
            "heightMm": 450,
            "source": {
              "object": "opsl7t3b",
              "need": "sink-waste"
            }
          },
          {
            "id": "xhl618yv",
            "kind": "valve",
            "appliance": "dishwasher",
            "x": 758,
            "y": 28,
            "label": "DW1",
            "heightMm": 300,
            "source": {
              "object": "owzkyx8y",
              "need": "dw-cold"
            }
          },
          {
            "id": "xqsp1wbv",
            "kind": "siphon",
            "appliance": "dishwasher",
            "x": 758,
            "y": 28,
            "label": "DW2",
            "heightMm": 300,
            "source": {
              "object": "owzkyx8y",
              "need": "dw-waste"
            }
          },
          {
            "id": "x533n2kx",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 226,
            "label": "RA3",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "o725xoig",
              "need": "rad-flow"
            },
            "flowLpm": 0.6
          },
          {
            "id": "xq4cf3qk",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 154,
            "label": "RA4",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "o725xoig",
              "need": "rad-return"
            },
            "flowLpm": 0.6
          },
          {
            "id": "xw3gcf6w",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 505,
            "label": "RA5",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oedvf9iv",
              "need": "rad-flow"
            },
            "flowLpm": 0.8
          },
          {
            "id": "x9hu39iv",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 595,
            "label": "RA6",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oedvf9iv",
              "need": "rad-return"
            },
            "flowLpm": 0.8
          },
          {
            "id": "xs7mythw",
            "kind": "faucet",
            "appliance": "bath",
            "x": 745,
            "y": 365,
            "label": "BT1",
            "heightMm": 650,
            "source": {
              "object": "oa4ns1lm",
              "need": "bath-cold"
            }
          },
          {
            "id": "xiap61ju",
            "kind": "siphon",
            "appliance": "bath",
            "x": 745,
            "y": 365,
            "label": "BT2",
            "heightMm": 120,
            "source": {
              "object": "oa4ns1lm",
              "need": "bath-waste"
            }
          },
          {
            "id": "xcg17ztd",
            "kind": "valve",
            "appliance": "washer",
            "x": 813,
            "y": 528,
            "label": "WM1",
            "heightMm": 600,
            "source": {
              "object": "ofmh8vq0",
              "need": "wm-cold"
            }
          },
          {
            "id": "x19wz3yk",
            "kind": "siphon",
            "appliance": "washer",
            "x": 813,
            "y": 528,
            "label": "WM2",
            "heightMm": 600,
            "source": {
              "object": "ofmh8vq0",
              "need": "wm-waste"
            }
          },
          {
            "id": "xtyrm1ij",
            "kind": "faucet",
            "appliance": "basin",
            "x": 650,
            "y": 673,
            "label": "WB1",
            "heightMm": 550,
            "source": {
              "object": "o4xyoqju",
              "need": "wb-cold"
            }
          },
          {
            "id": "xod3s9bf",
            "kind": "siphon",
            "appliance": "basin",
            "x": 650,
            "y": 673,
            "label": "WB2",
            "heightMm": 500,
            "source": {
              "object": "o4xyoqju",
              "need": "wb-waste"
            }
          },
          {
            "id": "x4di8r40",
            "kind": "valve",
            "appliance": "wc",
            "x": 719,
            "y": 673,
            "label": "WC1",
            "heightMm": 250,
            "source": {
              "object": "o9uwivz5",
              "need": "wc-cold"
            }
          },
          {
            "id": "xw64yvq9",
            "kind": "siphon",
            "appliance": "wc",
            "x": 719,
            "y": 673,
            "label": "WC2",
            "heightMm": 180,
            "source": {
              "object": "o9uwivz5",
              "need": "wc-waste"
            }
          },
          {
            "id": "xfrz298x",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 585,
            "label": "RA7",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oldspq9p",
              "need": "tow-flow"
            },
            "flowLpm": 0.7
          },
          {
            "id": "xlksna0z",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 545,
            "label": "RA8",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oldspq9p",
              "need": "tow-return"
            },
            "flowLpm": 0.7
          },
          {
            "id": "xo05k99b",
            "kind": "valve",
            "appliance": "radiator",
            "x": 405,
            "y": 473,
            "label": "RA9",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "o47ulsyg",
              "need": "rad-flow"
            },
            "flowLpm": 0.5
          },
          {
            "id": "x2ke3nhg",
            "kind": "valve",
            "appliance": "radiator",
            "x": 405,
            "y": 514,
            "label": "RA10",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "o47ulsyg",
              "need": "rad-return"
            },
            "flowLpm": 0.5
          },
          {
            "id": "xi1oqbc9",
            "kind": "valve",
            "appliance": "heat-interface",
            "x": 405,
            "y": 465,
            "label": "DH1",
            "service": "heat",
            "heightMm": 0,
            "source": {
              "object": "ospqw030",
              "need": "dh-flow"
            },
            "flowLpm": 8.6
          },
          {
            "id": "x2l7ho2t",
            "kind": "valve",
            "appliance": "heat-interface",
            "x": 405,
            "y": 480,
            "label": "DH2",
            "service": "heat",
            "heightMm": 0,
            "source": {
              "object": "ospqw030",
              "need": "dh-return"
            },
            "flowLpm": 8.6
          },
          {
            "id": "xwrdz918",
            "kind": "faucet",
            "appliance": "water-heater",
            "x": 585,
            "y": 468,
            "label": "WH1",
            "heightMm": 120,
            "source": {
              "object": "oj243n4l",
              "need": "wh-cold"
            }
          }
        ],
        "nodes": [
          {
            "id": "n69wdzvp",
            "kind": "exit",
            "service": "waste",
            "x": 760,
            "y": 680
          },
          {
            "id": "nerbt2ab",
            "kind": "junction",
            "service": "waste",
            "x": 719,
            "y": 671.3
          },
          {
            "id": "n8kly16m",
            "kind": "junction",
            "service": "waste",
            "x": 811.3,
            "y": 528
          },
          {
            "id": "nchmynj6",
            "kind": "junction",
            "service": "waste",
            "x": 750,
            "y": 370
          },
          {
            "id": "n1ay6o72",
            "kind": "junction",
            "service": "waste",
            "x": 760,
            "y": 30
          },
          {
            "id": "nz386qjb",
            "kind": "junction",
            "service": "cold",
            "x": 580,
            "y": 460
          },
          {
            "id": "nvexu8dm",
            "kind": "junction",
            "service": "cold",
            "x": 580,
            "y": 460
          },
          {
            "id": "nln1og4s",
            "kind": "junction",
            "service": "cold",
            "x": 730,
            "y": 360
          },
          {
            "id": "n8hrzmak",
            "kind": "junction",
            "service": "cold",
            "x": 640,
            "y": 680
          },
          {
            "id": "n1nbuslp",
            "kind": "junction",
            "service": "cold",
            "x": 750,
            "y": 360
          },
          {
            "id": "nvfbgowa",
            "kind": "junction",
            "service": "cold",
            "x": 640,
            "y": 80
          },
          {
            "id": "nt3h2fe7",
            "kind": "junction",
            "service": "hot",
            "x": 580,
            "y": 480
          },
          {
            "id": "nzdrvj93",
            "kind": "junction",
            "service": "hot",
            "x": 710,
            "y": 360
          },
          {
            "id": "nthnk3lk",
            "kind": "junction",
            "service": "heat",
            "x": 400,
            "y": 470
          },
          {
            "id": "nj6c56ew",
            "kind": "junction",
            "service": "heat",
            "x": 400,
            "y": 470
          },
          {
            "id": "n9waem84",
            "kind": "junction",
            "service": "heat",
            "x": 640,
            "y": 360
          },
          {
            "id": "n8ntxxyo",
            "kind": "junction",
            "service": "heat",
            "x": 630,
            "y": 430
          },
          {
            "id": "nts7f8sw",
            "kind": "junction",
            "service": "heat",
            "x": 400,
            "y": 470
          },
          {
            "id": "nqhmxier",
            "kind": "junction",
            "service": "heat",
            "x": 400,
            "y": 470
          },
          {
            "id": "n7ebvbfq",
            "kind": "junction",
            "service": "heat",
            "x": 170,
            "y": 360
          },
          {
            "id": "nvq7fig3",
            "kind": "junction",
            "service": "heat",
            "x": 60,
            "y": 500
          }
        ],
        "pipes": [
          {
            "id": "ppg9ruq40",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "fixture": "xw64yvq9",
              "service": "waste"
            },
            "b": {
              "node": "nerbt2ab"
            },
            "route": [
              {
                "k": "w",
                "wall": "wf44opx7",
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
            "id": "ppy71k93h",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "nerbt2ab"
            },
            "b": {
              "node": "n69wdzvp"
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
            "id": "ppsuq1dl3",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "xod3s9bf",
              "service": "waste"
            },
            "b": {
              "node": "nerbt2ab"
            },
            "route": [
              {
                "k": "w",
                "wall": "wf44opx7",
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
            "id": "ppfqgdpty",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "x19wz3yk",
              "service": "waste"
            },
            "b": {
              "node": "n8kly16m"
            },
            "route": [
              {
                "k": "w",
                "wall": "wooqn0z2",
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
            "id": "ppaxljfnf",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 75,
            "a": {
              "node": "n8kly16m"
            },
            "b": {
              "node": "n69wdzvp"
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
              },
              {
                "x": 760,
                "y": 680
              }
            ]
          },
          {
            "id": "ppq4nuiyg",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xiap61ju",
              "service": "waste"
            },
            "b": {
              "node": "nchmynj6"
            },
            "route": [
              {
                "k": "w",
                "wall": "wvwqggh8",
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
            "id": "pp8la2llx",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 75,
            "a": {
              "node": "nchmynj6"
            },
            "b": {
              "node": "n8kly16m"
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
            "id": "ppjvgu6cs",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "xqsp1wbv",
              "service": "waste"
            },
            "b": {
              "node": "n1ay6o72"
            },
            "route": [
              {
                "k": "w",
                "wall": "w0ijjjhc",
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
              }
            ]
          },
          {
            "id": "ppxj7tynu",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "node": "n1ay6o72"
            },
            "b": {
              "node": "nchmynj6"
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
                "y": 30
              },
              {
                "x": 760,
                "y": 360
              },
              {
                "x": 750,
                "y": 370
              }
            ]
          },
          {
            "id": "ppfisd47q",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xgnjlzbi",
              "service": "waste"
            },
            "b": {
              "node": "n1ay6o72"
            },
            "route": [
              {
                "k": "w",
                "wall": "w0ijjjhc",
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
                "x": 760,
                "y": 30
              }
            ]
          },
          {
            "id": "ppm0jh3nx",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "xwrdz918",
              "service": "cold"
            },
            "b": {
              "node": "nvexu8dm"
            },
            "route": [
              {
                "k": "w",
                "wall": "w0j52wij",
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
            "id": "ppzawhl9p",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "nz386qjb"
            },
            "b": {
              "marker": "pmr1ozrz2"
            },
            "route": [
              {
                "k": "w",
                "wall": "w0j52wij",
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
            "id": "ppaktzmq4",
            "service": "cold",
            "material": "pex",
            "dn": 25,
            "a": {
              "fixture": "xs7mythw",
              "service": "cold"
            },
            "b": {
              "node": "n1nbuslp"
            },
            "route": [
              {
                "k": "w",
                "wall": "wvwqggh8",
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
            "id": "ppkh7ztf4",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "nvexu8dm"
            },
            "b": {
              "node": "nz386qjb"
            },
            "route": [
              {
                "k": "w",
                "wall": "w0j52wij",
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
            "id": "ppkx1kde3",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xtyrm1ij",
              "service": "cold"
            },
            "b": {
              "node": "n8hrzmak"
            },
            "route": [
              {
                "k": "w",
                "wall": "wf44opx7",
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
            "id": "ppla2fi7k",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "nln1og4s"
            },
            "b": {
              "node": "nz386qjb"
            },
            "route": [
              {
                "k": "w",
                "wall": "wvwqggh8",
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
                "wall": "w0j52wij",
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
            "id": "ppimu5pqp",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "xcg17ztd",
              "service": "cold"
            },
            "b": {
              "node": "nln1og4s"
            },
            "route": [
              {
                "k": "w",
                "wall": "wooqn0z2",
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
                "wall": "wvwqggh8",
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
                "wall": "wooqn0z2",
                "p": [
                  [
                    340,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wvwqggh8",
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
                "x": 730,
                "y": 360
              }
            ]
          },
          {
            "id": "ppw16pi5u",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "node": "n8hrzmak"
            },
            "b": {
              "node": "nvexu8dm"
            },
            "route": [
              {
                "k": "w",
                "wall": "wf44opx7",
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
                "wall": "w0j52wij",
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
                "wall": "wf44opx7",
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
                "wall": "w0j52wij",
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
                "wall": "w0j52wij",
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
            "id": "ppaghond4",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "x4di8r40",
              "service": "cold"
            },
            "b": {
              "node": "n8hrzmak"
            },
            "route": [
              {
                "k": "w",
                "wall": "wf44opx7",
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
                "x": 640,
                "y": 680
              }
            ]
          },
          {
            "id": "ppq8eavbk",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "n1nbuslp"
            },
            "b": {
              "node": "nln1og4s"
            },
            "route": [
              {
                "k": "w",
                "wall": "wvwqggh8",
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
            "id": "pp3tai7tv",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xkrw0y8v",
              "service": "cold"
            },
            "b": {
              "node": "nvfbgowa"
            },
            "route": [
              {
                "k": "w",
                "wall": "w0ijjjhc",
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
                "x": 640,
                "y": 80
              }
            ]
          },
          {
            "id": "ppmkiphyr",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "node": "nvfbgowa"
            },
            "b": {
              "node": "n1nbuslp"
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
                "wall": "wvwqggh8",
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
                "x": 750,
                "y": 360
              }
            ]
          },
          {
            "id": "pputids3g",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xhl618yv",
              "service": "cold"
            },
            "b": {
              "node": "nvfbgowa"
            },
            "route": [
              {
                "k": "w",
                "wall": "w0ijjjhc",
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
              }
            ]
          },
          {
            "id": "ppbobi5u2",
            "service": "hot",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "xwrdz918",
              "service": "hot"
            },
            "b": {
              "node": "nt3h2fe7"
            },
            "route": [
              {
                "k": "w",
                "wall": "w0j52wij",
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
            "id": "pplvhf9kv",
            "service": "hot",
            "material": "pex",
            "dn": 25,
            "a": {
              "fixture": "xs7mythw",
              "service": "hot"
            },
            "b": {
              "node": "nzdrvj93"
            },
            "route": [
              {
                "k": "w",
                "wall": "wvwqggh8",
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
            "id": "pp4ysyju3",
            "service": "hot",
            "material": "pex",
            "dn": 25,
            "a": {
              "node": "nt3h2fe7"
            },
            "b": {
              "marker": "pmr1ozrz2"
            },
            "route": [
              {
                "k": "w",
                "wall": "w0j52wij",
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
            "id": "pprkf25r4",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xtyrm1ij",
              "service": "hot"
            },
            "b": {
              "node": "nt3h2fe7"
            },
            "route": [
              {
                "k": "w",
                "wall": "wf44opx7",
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
                "wall": "w0j52wij",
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
                "x": 580,
                "y": 480
              }
            ]
          },
          {
            "id": "pp475hymr",
            "service": "hot",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "nzdrvj93"
            },
            "b": {
              "marker": "pmr1ozrz2"
            },
            "route": [
              {
                "k": "w",
                "wall": "wvwqggh8",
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
                "wall": "w0j52wij",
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
            "id": "pp0rb5aed",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xkrw0y8v",
              "service": "hot"
            },
            "b": {
              "node": "nzdrvj93"
            },
            "route": [
              {
                "k": "w",
                "wall": "w0ijjjhc",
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
                "wall": "wvwqggh8",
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
            "id": "ppkpp09o3",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "fixture": "xi1oqbc9",
              "service": "heat"
            },
            "b": {
              "node": "nts7f8sw"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wr5ovt9d",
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
              }
            ]
          },
          {
            "id": "ppn9ydtx9",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "fixture": "x2l7ho2t",
              "service": "heat"
            },
            "b": {
              "node": "nqhmxier"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wr5ovt9d",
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
              }
            ]
          },
          {
            "id": "ppesebocu",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "nthnk3lk"
            },
            "b": {
              "marker": "pmr1ozrz2"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wr5ovt9d",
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
                "wall": "w0j52wij",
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
            "id": "ppgvg4y7x",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xo05k99b",
              "service": "heat"
            },
            "b": {
              "node": "nthnk3lk"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wr5ovt9d",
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
              }
            ]
          },
          {
            "id": "ppj21u42v",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "nj6c56ew"
            },
            "b": {
              "marker": "pmr1ozrz2"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wr5ovt9d",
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
                "wall": "w0j52wij",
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
            "id": "ppg9qhpx3",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x2ke3nhg",
              "service": "heat"
            },
            "b": {
              "node": "nj6c56ew"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wr5ovt9d",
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
              }
            ]
          },
          {
            "id": "pppef3eed",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xlksna0z",
              "service": "heat"
            },
            "b": {
              "node": "n8ntxxyo"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wooqn0z2",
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
            "id": "ppzfy0qre",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x533n2kx",
              "service": "heat"
            },
            "b": {
              "node": "n9waem84"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wooqn0z2",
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
                "wall": "wvwqggh8",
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
            "id": "ppb9kru3a",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n9waem84"
            },
            "b": {
              "marker": "pmr1ozrz2"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wvwqggh8",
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
                "wall": "w0j52wij",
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
            "id": "ppvyeumdf",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xfrz298x",
              "service": "heat"
            },
            "b": {
              "node": "n9waem84"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wooqn0z2",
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
                "wall": "wvwqggh8",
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
            "id": "ppzj2x8ew",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n8ntxxyo"
            },
            "b": {
              "marker": "pmr1ozrz2"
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
                "wall": "w0j52wij",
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
            "id": "pp35z1xil",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xq4cf3qk",
              "service": "heat"
            },
            "b": {
              "node": "n8ntxxyo"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wooqn0z2",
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
            "id": "pphnvtjen",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "nts7f8sw"
            },
            "b": {
              "node": "nthnk3lk"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wr5ovt9d",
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
            "id": "ppyl7mgyh",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xw3gcf6w",
              "service": "heat"
            },
            "b": {
              "node": "nvq7fig3"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wpgtzcy6",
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
                "x": 60,
                "y": 500
              }
            ]
          },
          {
            "id": "ppfc4qy5d",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "nqhmxier"
            },
            "b": {
              "node": "nj6c56ew"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wr5ovt9d",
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
            "id": "pp9px3lil",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xzitqr79",
              "service": "heat"
            },
            "b": {
              "node": "n7ebvbfq"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wpgtzcy6",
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
                "wall": "wvwqggh8",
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
            "id": "ppp9ihlty",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n7ebvbfq"
            },
            "b": {
              "node": "nqhmxier"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wvwqggh8",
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
                "wall": "wr5ovt9d",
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
            "id": "ppqe2brpm",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x9hu39iv",
              "service": "heat"
            },
            "b": {
              "node": "n7ebvbfq"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wpgtzcy6",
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
                "wall": "wvwqggh8",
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
            "id": "ppecoy3zv",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nvq7fig3"
            },
            "b": {
              "node": "nts7f8sw"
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
                "wall": "wr5ovt9d",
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
                "y": 500
              },
              {
                "x": 60,
                "y": 470
              },
              {
                "x": 400,
                "y": 470
              }
            ]
          },
          {
            "id": "ppcyofq56",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xk97vtaz",
              "service": "heat"
            },
            "b": {
              "node": "nvq7fig3"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wpgtzcy6",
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
                "x": 60,
                "y": 500
              }
            ]
          }
        ],
        "markers": [
          {
            "id": "pmr1ozrz2",
            "panelId": "wplpi2pjt",
            "x": 572,
            "y": 410
          }
        ]
      },
      "suggestions": [
        {
          "id": "smxf2wkh90o21",
          "key": "o4jstvnx:sockets",
          "kind": "power",
          "x": 450,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 2,
          "label": "Sofa 1: socket",
          "note": "beside the sofa",
          "object": "o4jstvnx",
          "need": "sockets",
          "wall": "w0ijjjhc",
          "status": "accepted",
          "made": {
            "point": "pal4e3g2"
          }
        },
        {
          "id": "smxf2wkh91rz5",
          "key": "o7sdo6g4:tv-power",
          "kind": "power",
          "x": 150,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1000,
          "count": 3,
          "label": "TV 1: socket",
          "note": "behind the TV",
          "object": "o7sdo6g4",
          "need": "tv-power",
          "wall": "wvwqggh8",
          "status": "accepted",
          "made": {
            "point": "pylwi980"
          }
        },
        {
          "id": "smxf2wkh9260l",
          "key": "o7sdo6g4:tv-net",
          "kind": "network",
          "x": 165,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1000,
          "count": 1,
          "label": "TV 1: network outlet",
          "note": "TV / media network",
          "object": "o7sdo6g4",
          "need": "tv-net",
          "wall": "wvwqggh8",
          "status": "accepted",
          "made": {
            "point": "p1bq2br1"
          }
        },
        {
          "id": "smxf2wkh9383e",
          "key": "o7sdo6g4:tv-coax",
          "kind": "coax",
          "x": 135,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1000,
          "count": 1,
          "label": "TV 1: tv outlet",
          "note": "aerial",
          "object": "o7sdo6g4",
          "need": "tv-coax",
          "wall": "wvwqggh8",
          "status": "accepted",
          "made": {
            "point": "pfqzsilw"
          }
        },
        {
          "id": "smxf2wkh94vpr",
          "key": "o7sdo6g4:unit-power",
          "kind": "power",
          "x": 90,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 300,
          "count": 1,
          "label": "TV 1: socket",
          "note": "for the media devices in the unit",
          "object": "o7sdo6g4",
          "need": "unit-power",
          "wall": "wvwqggh8",
          "status": "accepted",
          "made": {
            "point": "pa3leump"
          }
        },
        {
          "id": "smxf2wkh95855",
          "key": "oyurl9mw:rad-flow",
          "kind": "heat",
          "x": 27.5,
          "y": 175,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 1: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oyurl9mw",
          "need": "rad-flow",
          "wall": "wpgtzcy6",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xk97vtaz"
            ]
          }
        },
        {
          "id": "smxf2wkh9649r",
          "key": "oyurl9mw:rad-return",
          "kind": "heat",
          "x": 27.5,
          "y": 265,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 1: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oyurl9mw",
          "need": "rad-return",
          "wall": "wpgtzcy6",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xzitqr79"
            ]
          }
        },
        {
          "id": "smxf2wkh97s3k",
          "key": "o9ugvtot:lamp-power",
          "kind": "power",
          "x": 27.5,
          "y": 330,
          "nx": 1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Floor 1: socket",
          "note": "beside the lamp",
          "object": "o9ugvtot",
          "need": "lamp-power",
          "wall": "wpgtzcy6",
          "status": "accepted",
          "made": {
            "point": "p3h45jtc"
          }
        },
        {
          "id": "smxf2wkh98ik2",
          "key": "osurfwkh:fridge-power",
          "kind": "power",
          "x": 555,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 400,
          "count": 1,
          "label": "Fridge-freez 1: socket",
          "note": "fridge socket (never switched off)",
          "object": "osurfwkh",
          "need": "fridge-power",
          "wall": "w0ijjjhc",
          "status": "accepted",
          "made": {
            "point": "p3lqx94h"
          }
        },
        {
          "id": "smxf2wkh99csy",
          "key": "opsl7t3b:sink-cold",
          "kind": "cold",
          "x": 618,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 550,
          "count": 1,
          "label": "Kitchen 1: cold water",
          "note": "tap, cold - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "opsl7t3b",
          "need": "sink-cold",
          "wall": "w0ijjjhc",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xkrw0y8v"
            ]
          }
        },
        {
          "id": "smxf2wkh9arm0",
          "key": "opsl7t3b:sink-hot",
          "kind": "hot",
          "x": 603,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 550,
          "count": 1,
          "label": "Kitchen 1: hot water",
          "note": "tap, hot - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "opsl7t3b",
          "need": "sink-hot",
          "wall": "w0ijjjhc",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xkrw0y8v"
            ]
          }
        },
        {
          "id": "smxf2wkh9b02i",
          "key": "opsl7t3b:sink-waste",
          "kind": "waste",
          "x": 610.5,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 450,
          "count": 1,
          "label": "Kitchen 1: waste",
          "note": "trap - fitting: waste socket (push-fit), Ø50",
          "object": "opsl7t3b",
          "need": "sink-waste",
          "wall": "w0ijjjhc",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xgnjlzbi"
            ]
          }
        },
        {
          "id": "smxf2wkh9c93p",
          "key": "opsl7t3b:counter-power",
          "kind": "power",
          "x": 604,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 2,
          "label": "Kitchen 1: socket",
          "note": "worktop sockets",
          "object": "opsl7t3b",
          "need": "counter-power",
          "wall": "w0ijjjhc",
          "status": "accepted",
          "made": {
            "point": "p07aju11"
          }
        },
        {
          "id": "smxf2wkh9dyez",
          "key": "owzkyx8y:dw-power",
          "kind": "power",
          "x": 758,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: socket",
          "note": "beside the dishwasher",
          "object": "owzkyx8y",
          "need": "dw-power",
          "wall": "w0ijjjhc",
          "status": "accepted",
          "made": {
            "point": "pvdb72vy"
          }
        },
        {
          "id": "smxf2wkh9e5ys",
          "key": "owzkyx8y:dw-cold",
          "kind": "cold",
          "x": 758,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: cold water",
          "note": "water inlet - fitting: wall elbow (female) G 3/4\", Ø16",
          "object": "owzkyx8y",
          "need": "dw-cold",
          "wall": "w0ijjjhc",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xhl618yv"
            ]
          }
        },
        {
          "id": "smxf2wkh9f5hj",
          "key": "owzkyx8y:dw-waste",
          "kind": "waste",
          "x": 758,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: waste",
          "note": "drain hose connection - fitting: waste spigot for the hose connector, Ø40",
          "object": "owzkyx8y",
          "need": "dw-waste",
          "wall": "w0ijjjhc",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xqsp1wbv"
            ]
          }
        },
        {
          "id": "smxf2wkh9gszq",
          "key": "og1svxjd:hob-power",
          "kind": "power",
          "x": 780,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 600,
          "count": 1,
          "label": "Hob 1: socket",
          "note": "cooker connection (three phase hobs: 5 x 2.5 mm²), behind the hob",
          "object": "og1svxjd",
          "need": "hob-power",
          "wall": "w0ijjjhc",
          "status": "accepted",
          "made": {
            "point": "py2gtiue"
          }
        },
        {
          "id": "smxf2wkh9h7ft",
          "key": "oqv0xv44:table-power",
          "kind": "power",
          "x": 812.5,
          "y": 204.99999999999997,
          "nx": -1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Dining 1: socket",
          "note": "floor or wall point for the table",
          "object": "oqv0xv44",
          "need": "table-power",
          "wall": "wooqn0z2",
          "status": "accepted",
          "made": {
            "point": "pakx50g4"
          }
        },
        {
          "id": "smxf2wkh9ievo",
          "key": "o725xoig:rad-flow",
          "kind": "heat",
          "x": 812.5,
          "y": 226,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 2: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "o725xoig",
          "need": "rad-flow",
          "wall": "wooqn0z2",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x533n2kx"
            ]
          }
        },
        {
          "id": "smxf2wkh9j97p",
          "key": "o725xoig:rad-return",
          "kind": "heat",
          "x": 812.5,
          "y": 154,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 2: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "o725xoig",
          "need": "rad-return",
          "wall": "wooqn0z2",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xq4cf3qk"
            ]
          }
        },
        {
          "id": "smxf2wkh9klfc",
          "key": "opaebaof:pendant-point",
          "kind": "light",
          "x": 700,
          "y": 240,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Pendant 1: light",
          "note": "ceiling light point",
          "object": "opaebaof",
          "need": "pendant-point",
          "status": "accepted",
          "made": {
            "point": "pa91dlie"
          }
        },
        {
          "id": "smxf2wkh9lyk9",
          "key": "o8tute1q:sockets",
          "kind": "power",
          "x": 53,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 2,
          "label": "Nightstand 1: socket",
          "note": "bedside sockets",
          "object": "o8tute1q",
          "need": "sockets",
          "wall": "wvwqggh8",
          "status": "accepted",
          "made": {
            "point": "pcco26s6"
          }
        },
        {
          "id": "smxf2wkh9m1uc",
          "key": "o8tute1q:switch",
          "kind": "switch",
          "x": 53,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Nightstand 1: light switch",
          "note": "light switch within reach of the bed",
          "object": "o8tute1q",
          "need": "switch",
          "wall": "wvwqggh8",
          "status": "accepted",
          "made": {
            "point": "pdixr3uo"
          }
        },
        {
          "id": "smxf2wkh9n2ko",
          "key": "o8tute1q:usb",
          "kind": "network",
          "x": 53,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Nightstand 1: network outlet",
          "note": "optional data point for a bedside hub",
          "object": "o8tute1q",
          "need": "usb",
          "wall": "wvwqggh8",
          "status": "accepted",
          "made": {
            "point": "pyqp04zy"
          }
        },
        {
          "id": "smxf2wkh9o4lb",
          "key": "omzkac10:sockets",
          "kind": "power",
          "x": 258,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 2,
          "label": "Nightstand 2: socket",
          "note": "bedside sockets",
          "object": "omzkac10",
          "need": "sockets",
          "wall": "wvwqggh8",
          "status": "accepted",
          "made": {
            "point": "pumnbx9x"
          }
        },
        {
          "id": "smxf2wkh9pnds",
          "key": "omzkac10:switch",
          "kind": "switch",
          "x": 258,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Nightstand 2: light switch",
          "note": "light switch within reach of the bed",
          "object": "omzkac10",
          "need": "switch",
          "wall": "wvwqggh8",
          "status": "accepted",
          "made": {
            "point": "pna80060"
          }
        },
        {
          "id": "smxf2wkh9q9co",
          "key": "omzkac10:usb",
          "kind": "network",
          "x": 258,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Nightstand 2: network outlet",
          "note": "optional data point for a bedside hub",
          "object": "omzkac10",
          "need": "usb",
          "wall": "wvwqggh8",
          "status": "accepted",
          "made": {
            "point": "pljf132j"
          }
        },
        {
          "id": "smxf2wkh9rjum",
          "key": "oedvf9iv:rad-flow",
          "kind": "heat",
          "x": 27.5,
          "y": 505,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 3: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oedvf9iv",
          "need": "rad-flow",
          "wall": "wpgtzcy6",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xw3gcf6w"
            ]
          }
        },
        {
          "id": "smxf2wkh9sxbz",
          "key": "oedvf9iv:rad-return",
          "kind": "heat",
          "x": 27.5,
          "y": 595,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 3: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oedvf9iv",
          "need": "rad-return",
          "wall": "wpgtzcy6",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x9hu39iv"
            ]
          }
        },
        {
          "id": "smxf2wkh9th6h",
          "key": "oa4ns1lm:bath-cold",
          "kind": "cold",
          "x": 752.5,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Bath 1: cold water",
          "note": "bath tap, cold - fitting: wall elbow for the mixer eccentrics (female) G 3/4\", Ø20",
          "object": "oa4ns1lm",
          "need": "bath-cold",
          "wall": "wvwqggh8",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xs7mythw"
            ]
          }
        },
        {
          "id": "smxf2wkh9ugfd",
          "key": "oa4ns1lm:bath-hot",
          "kind": "hot",
          "x": 737.5,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Bath 1: hot water",
          "note": "bath tap, hot - fitting: wall elbow for the mixer eccentrics (female) G 3/4\", Ø20",
          "object": "oa4ns1lm",
          "need": "bath-hot",
          "wall": "wvwqggh8",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xs7mythw"
            ]
          }
        },
        {
          "id": "smxf2wkh9vcu2",
          "key": "oa4ns1lm:bath-waste",
          "kind": "waste",
          "x": 745,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 120,
          "count": 1,
          "label": "Bath 1: waste",
          "note": "waste and overflow - fitting: waste socket (push-fit), Ø50",
          "object": "oa4ns1lm",
          "need": "bath-waste",
          "wall": "wvwqggh8",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xiap61ju"
            ]
          }
        },
        {
          "id": "smxf2wkh9w8tg",
          "key": "ofmh8vq0:wm-power",
          "kind": "power",
          "x": 812.5,
          "y": 528,
          "nx": -1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Washing 1: socket",
          "note": "beside the washing machine",
          "object": "ofmh8vq0",
          "need": "wm-power",
          "wall": "wooqn0z2",
          "status": "accepted",
          "made": {
            "point": "p9zazwcx"
          }
        },
        {
          "id": "smxf2wkh9x7ov",
          "key": "ofmh8vq0:wm-cold",
          "kind": "cold",
          "x": 812.5,
          "y": 528,
          "nx": -1,
          "ny": 0,
          "heightMm": 600,
          "count": 1,
          "label": "Washing 1: cold water",
          "note": "water inlet tap - fitting: wall elbow (female) G 3/4\", Ø16",
          "object": "ofmh8vq0",
          "need": "wm-cold",
          "wall": "wooqn0z2",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xcg17ztd"
            ]
          }
        },
        {
          "id": "smxf2wkh9y995",
          "key": "ofmh8vq0:wm-waste",
          "kind": "waste",
          "x": 812.5,
          "y": 528,
          "nx": -1,
          "ny": 0,
          "heightMm": 600,
          "count": 1,
          "label": "Washing 1: waste",
          "note": "standpipe / drain - fitting: waste spigot for the hose connector, Ø50",
          "object": "ofmh8vq0",
          "need": "wm-waste",
          "wall": "wooqn0z2",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x19wz3yk"
            ]
          }
        },
        {
          "id": "smxf2wkh9zyc7",
          "key": "o4xyoqju:wb-cold",
          "kind": "cold",
          "x": 642.5,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 550,
          "count": 1,
          "label": "Wash 1: cold water",
          "note": "basin tap, cold - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "o4xyoqju",
          "need": "wb-cold",
          "wall": "wf44opx7",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xtyrm1ij"
            ]
          }
        },
        {
          "id": "smxf2wkh910iay",
          "key": "o4xyoqju:wb-hot",
          "kind": "hot",
          "x": 657.5,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 550,
          "count": 1,
          "label": "Wash 1: hot water",
          "note": "basin tap, hot - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "o4xyoqju",
          "need": "wb-hot",
          "wall": "wf44opx7",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xtyrm1ij"
            ]
          }
        },
        {
          "id": "smxf2wkh91189u",
          "key": "o4xyoqju:wb-waste",
          "kind": "waste",
          "x": 650,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 500,
          "count": 1,
          "label": "Wash 1: waste",
          "note": "trap - fitting: waste socket (push-fit), Ø40",
          "object": "o4xyoqju",
          "need": "wb-waste",
          "wall": "wf44opx7",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xod3s9bf"
            ]
          }
        },
        {
          "id": "smxf2wkh912o7p",
          "key": "o4xyoqju:wb-power",
          "kind": "power",
          "x": 595,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Wash 1: socket",
          "note": "shaver / hair dryer socket (not within 0.6 m of the basin)",
          "object": "o4xyoqju",
          "need": "wb-power",
          "wall": "wf44opx7",
          "status": "accepted",
          "made": {
            "point": "pg3gl2dd"
          }
        },
        {
          "id": "smxf2wkh913tpb",
          "key": "o4xyoqju:wb-light",
          "kind": "light",
          "x": 650,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1900,
          "count": 1,
          "label": "Wash 1: light",
          "note": "mirror light",
          "object": "o4xyoqju",
          "need": "wb-light",
          "wall": "wf44opx7",
          "status": "accepted",
          "made": {
            "point": "p8i4ay2c"
          }
        },
        {
          "id": "smxf2wkh914e98",
          "key": "o9uwivz5:wc-cold",
          "kind": "cold",
          "x": 719,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 250,
          "count": 1,
          "label": "WC 1: cold water",
          "note": "angle valve for the cistern - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "o9uwivz5",
          "need": "wc-cold",
          "wall": "wf44opx7",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x4di8r40"
            ]
          }
        },
        {
          "id": "smxf2wkha15p05",
          "key": "o9uwivz5:wc-waste",
          "kind": "waste",
          "x": 719,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 180,
          "count": 1,
          "label": "WC 1: waste",
          "note": "110 mm outlet to the wall or floor - fitting: waste socket (push-fit), for the wc outlet, Ø110",
          "object": "o9uwivz5",
          "need": "wc-waste",
          "wall": "wf44opx7",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xw64yvq9"
            ]
          }
        },
        {
          "id": "smxf2wkha160yn",
          "key": "oldspq9p:tow-flow",
          "kind": "heat",
          "x": 812.5,
          "y": 585,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Towel 1: heating water",
          "note": "towel radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oldspq9p",
          "need": "tow-flow",
          "wall": "wooqn0z2",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xfrz298x"
            ]
          }
        },
        {
          "id": "smxf2wkha17wgr",
          "key": "oldspq9p:tow-return",
          "kind": "heat",
          "x": 812.5,
          "y": 545,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Towel 1: heating water",
          "note": "towel radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oldspq9p",
          "need": "tow-return",
          "wall": "wooqn0z2",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xlksna0z"
            ]
          }
        },
        {
          "id": "smxf2wkha18phb",
          "key": "o47ulsyg:rad-flow",
          "kind": "heat",
          "x": 405,
          "y": 473,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 4: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "o47ulsyg",
          "need": "rad-flow",
          "wall": "wr5ovt9d",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xo05k99b"
            ]
          }
        },
        {
          "id": "smxf2wkha19bjv",
          "key": "o47ulsyg:rad-return",
          "kind": "heat",
          "x": 405,
          "y": 514,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 4: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "o47ulsyg",
          "need": "rad-return",
          "wall": "wr5ovt9d",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x2ke3nhg"
            ]
          }
        },
        {
          "id": "smxf2wkha1a3do",
          "key": "ospqw030:dh-power",
          "kind": "power",
          "x": 562.5,
          "y": 475,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "District 1: socket",
          "note": "controller and meter supply",
          "object": "ospqw030",
          "need": "dh-power",
          "status": "accepted",
          "made": {
            "point": "pbb8rqyy"
          }
        },
        {
          "id": "smxf2wkha1b6tj",
          "key": "ospqw030:dh-flow",
          "kind": "heat",
          "x": 405,
          "y": 465,
          "nx": 1,
          "ny": 0,
          "heightMm": 0,
          "count": 1,
          "label": "District 1: heating water",
          "note": "heating flow - fitting: male nipple G 1\", Ø25",
          "object": "ospqw030",
          "need": "dh-flow",
          "wall": "wr5ovt9d",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xi1oqbc9"
            ]
          }
        },
        {
          "id": "smxf2wkha1c5k6",
          "key": "ospqw030:dh-return",
          "kind": "heat",
          "x": 405,
          "y": 480,
          "nx": 1,
          "ny": 0,
          "heightMm": 0,
          "count": 1,
          "label": "District 1: heating water",
          "note": "heating return - fitting: male nipple G 1\", Ø25",
          "object": "ospqw030",
          "need": "dh-return",
          "wall": "wr5ovt9d",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x2l7ho2t"
            ]
          }
        },
        {
          "id": "smxf2wkha1dqon",
          "key": "oj243n4l:wh-cold",
          "kind": "cold",
          "x": 585,
          "y": 460.5,
          "nx": 1,
          "ny": 0,
          "heightMm": 120,
          "count": 1,
          "label": "Water 1: cold water",
          "note": "cold in, with safety group - fitting: male nipple G 3/4\", Ø20",
          "object": "oj243n4l",
          "need": "wh-cold",
          "wall": "w0j52wij",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xwrdz918"
            ]
          }
        },
        {
          "id": "smxf2wkha1e3rl",
          "key": "oj243n4l:wh-hot",
          "kind": "hot",
          "x": 585,
          "y": 475.5,
          "nx": 1,
          "ny": 0,
          "heightMm": 120,
          "count": 1,
          "label": "Water 1: hot water",
          "note": "hot out - fitting: male nipple G 3/4\", Ø20",
          "object": "oj243n4l",
          "need": "wh-hot",
          "wall": "w0j52wij",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xwrdz918"
            ]
          }
        },
        {
          "id": "smxf2wkha1fktv",
          "key": "oj243n4l:wh-power",
          "kind": "power",
          "x": 585,
          "y": 468,
          "nx": 1,
          "ny": 0,
          "heightMm": 400,
          "count": 1,
          "label": "Water 1: socket",
          "note": "heater supply",
          "object": "oj243n4l",
          "need": "wh-power",
          "wall": "w0j52wij",
          "status": "accepted",
          "made": {
            "point": "pjz8623t"
          }
        },
        {
          "id": "smxf2wkha1gnq4",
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
            "point": "p33orueg"
          }
        },
        {
          "id": "smxf2wkha1hppm",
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
            "point": "prmtmow6"
          }
        },
        {
          "id": "smxf2wkha1i4qp",
          "key": "room:r20,20|20,360|400,360|500,20|500,360:switch:ojcqnkjy",
          "kind": "switch",
          "x": 395,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Living room: light switch",
          "note": "at the door, on the latch side",
          "wall": "wvwqggh8",
          "status": "accepted",
          "made": {
            "point": "ptgc94i2"
          }
        },
        {
          "id": "smxf2wkha1je40",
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
          "wall": "w0ijjjhc",
          "status": "accepted",
          "made": {
            "point": "pjcuwbgs"
          }
        },
        {
          "id": "smxf2wkha1k07k",
          "key": "room:r500,20|500,360|580,360|820,20|820,360:switch:o5sg3p41",
          "kind": "switch",
          "x": 595,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Kitchen: light switch",
          "note": "at the door, on the latch side",
          "wall": "wvwqggh8",
          "status": "accepted",
          "made": {
            "point": "p07bvra0"
          }
        },
        {
          "id": "smxf2wkha1l7ri",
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
          "wall": "wooqn0z2",
          "status": "accepted",
          "made": {
            "point": "pw9sjc47"
          }
        },
        {
          "id": "smxf2wkha1m31y",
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
            "point": "ppu6fnyw"
          }
        },
        {
          "id": "smxf2wkha1nepn",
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
            "point": "pkz4vd28"
          }
        },
        {
          "id": "smxf2wkha1oahk",
          "key": "room:r20,360|20,680|400,360|400,680:switch:oqqddv31",
          "kind": "switch",
          "x": 395,
          "y": 625,
          "nx": -1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Bedroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "wr5ovt9d",
          "status": "accepted",
          "made": {
            "point": "pjit1unl"
          }
        },
        {
          "id": "smxf2wkha1pi7k",
          "key": "room:r20,360|20,680|400,360|400,680:switch:ojcqnkjy",
          "kind": "switch",
          "x": 395,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Bedroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "wvwqggh8",
          "status": "accepted",
          "made": {
            "point": "pldv4nqb"
          }
        },
        {
          "id": "smxf2wkha1q1k9",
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
          "wall": "wf44opx7",
          "status": "accepted",
          "made": {
            "point": "p9evqtmw"
          }
        },
        {
          "id": "smxf2wkha1rx20",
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
          "wall": "wpgtzcy6",
          "status": "accepted",
          "made": {
            "point": "p9q96cof"
          }
        },
        {
          "id": "smxf2wkha1sowq",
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
            "point": "p86w33eq"
          }
        },
        {
          "id": "smxf2wkha1tkng",
          "key": "room:r400,360|400,680|500,360|580,360|580,680:switch:okjz9zjv",
          "kind": "switch",
          "x": 550,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "wf44opx7",
          "status": "accepted",
          "made": {
            "point": "pldbztzu"
          }
        },
        {
          "id": "smxf2wkha1uhen",
          "key": "room:r400,360|400,680|500,360|580,360|580,680:switch:oqqddv31",
          "kind": "switch",
          "x": 405,
          "y": 625,
          "nx": 1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "wr5ovt9d",
          "status": "accepted",
          "made": {
            "point": "pbl084ce"
          }
        },
        {
          "id": "smxf2wkha1vygw",
          "key": "room:r400,360|400,680|500,360|580,360|580,680:switch:owgbmxau",
          "kind": "switch",
          "x": 575,
          "y": 520,
          "nx": -1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "w0j52wij",
          "status": "accepted",
          "made": {
            "point": "p1mvnwby"
          }
        },
        {
          "id": "smxf2wkha1w2oo",
          "key": "room:r580,360|580,680|820,360|820,680:switch:owgbmxau",
          "kind": "switch",
          "x": 585,
          "y": 520,
          "nx": 1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Bathroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "w0j52wij",
          "status": "accepted",
          "made": {
            "point": "pn9yb3td"
          }
        },
        {
          "id": "smxf2wkha1xdmz",
          "key": "room:r580,360|580,680|820,360|820,680:switch:o5sg3p41",
          "kind": "switch",
          "x": 595,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Bathroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "wvwqggh8",
          "status": "accepted",
          "made": {
            "point": "pye2q3l5"
          }
        }
      ]
    }
  ],
  "plumbingPanels": [
    {
      "id": "wplpi2pjt",
      "name": "Water panel",
      "code": "WP1",
      "floor": "3rd floor",
      "room": "Hall",
      "devices": [
        {
          "id": "dubg0yrh",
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
            "pipe": "ppzawhl9p"
          },
          "rot": 180
        },
        {
          "id": "dqwejn3i",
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
            "pipe": "pp4ysyju3"
          },
          "rot": 180
        },
        {
          "id": "defb8e4c",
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
            "pipe": "pp475hymr"
          },
          "rot": 180
        },
        {
          "id": "dw5i8b65",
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
            "pipe": "ppesebocu"
          },
          "rot": 180
        },
        {
          "id": "dl2aqf3q",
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
            "pipe": "ppj21u42v"
          },
          "rot": 180
        },
        {
          "id": "ds42mcf0",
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
            "pipe": "ppb9kru3a"
          },
          "rot": 180
        },
        {
          "id": "djpwn7x2",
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
            "pipe": "ppzj2x8ew"
          },
          "rot": 180
        },
        {
          "id": "difs10is",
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
          "id": "d6qb6mxf",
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
          "id": "dvxfe1e8",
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
          "id": "dicftte3",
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
          "id": "dzsxi8r8",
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
          "id": "d4yi2715",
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
          "id": "dsw1d4cs",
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
          "id": "dls2bxax",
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
          "id": "dvdh54sg",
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
          "id": "dy4ms5x7",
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
          "id": "d1ezomso",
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
          "id": "dgxohzq7",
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
          "id": "dqaoab1q",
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
          "id": "d3v16w1r",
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
          "id": "dkae4fio",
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
          "id": "d3akg0si",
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
          "id": "dcl4a4w3",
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
          "id": "d5c1hyy5",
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
          "id": "dwtqhcpd",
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
          "id": "d4w7qmrm",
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
          "id": "dq3af6cn",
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
          "id": "dn4htzyi",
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
          "id": "d4g8y5ed",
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
          "id": "dbx876c4",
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
          "id": "d6x9z4nf",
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
          "id": "d2k2s66j",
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
          "id": "dkm4ybta",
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
          "id": "dwruin7w",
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
          "id": "dzww7llw",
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
          "id": "wqpnd4wbj",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dvxfe1e8",
            "port": "a"
          },
          "to": {
            "device": "d6qb6mxf",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqto9qbjn",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dvxfe1e8",
            "port": "b"
          },
          "to": {
            "device": "dicftte3",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wqeqcr40j",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dzsxi8r8",
            "port": "a"
          },
          "to": {
            "device": "dicftte3",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqn5a6pfw",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d4yi2715",
            "port": "a"
          },
          "to": {
            "device": "dzsxi8r8",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqhe3zg3u",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dsw1d4cs",
            "port": "a"
          },
          "to": {
            "device": "d4yi2715",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqdcznc76",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dsw1d4cs",
            "port": "b"
          },
          "to": {
            "device": "dls2bxax",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wqdoqqjpe",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dvdh54sg",
            "port": "a"
          },
          "to": {
            "device": "dls2bxax",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqvjbl0b7",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dvdh54sg",
            "port": "b"
          },
          "to": {
            "device": "dy4ms5x7",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wqqvh40d2",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d1ezomso",
            "port": "a"
          },
          "to": {
            "device": "dy4ms5x7",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqctitzp8",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d1ezomso",
            "port": "b"
          },
          "to": {
            "device": "dgxohzq7",
            "port": "in"
          },
          "rigid": true
        },
        {
          "id": "wqfif39vu",
          "service": "cold",
          "material": "copper",
          "dn": 35,
          "from": {
            "device": "difs10is",
            "port": "out"
          },
          "to": {
            "device": "d5c1hyy5",
            "port": "a"
          }
        },
        {
          "id": "wqshumuiv",
          "service": "cold",
          "material": "pex-al",
          "dn": 25,
          "from": {
            "device": "dwtqhcpd",
            "port": "a"
          },
          "to": {
            "device": "dubg0yrh",
            "port": "p"
          }
        },
        {
          "id": "wql3o4n28",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3v16w1r",
            "port": "in"
          },
          "to": {
            "device": "dqaoab1q",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqdsxicy1",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "d4w7qmrm",
            "port": "a"
          },
          "to": {
            "device": "dqwejn3i",
            "port": "p"
          }
        },
        {
          "id": "wqxmvqld2",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "dq3af6cn",
            "port": "a"
          },
          "to": {
            "device": "defb8e4c",
            "port": "p"
          }
        },
        {
          "id": "wqvyvqavw",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dn4htzyi",
            "port": "a"
          },
          "to": {
            "device": "d4g8y5ed",
            "port": "a"
          }
        },
        {
          "id": "wq64gf1ul",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dbx876c4",
            "port": "a"
          },
          "to": {
            "device": "d6x9z4nf",
            "port": "a"
          }
        },
        {
          "id": "wq8weix8q",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d2k2s66j",
            "port": "a"
          },
          "to": {
            "device": "dw5i8b65",
            "port": "p"
          }
        },
        {
          "id": "wq7uq1qiw",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dkm4ybta",
            "port": "a"
          },
          "to": {
            "device": "ds42mcf0",
            "port": "p"
          }
        },
        {
          "id": "wq4y3205p",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dwruin7w",
            "port": "a"
          },
          "to": {
            "device": "dl2aqf3q",
            "port": "p"
          }
        },
        {
          "id": "wq40clnwa",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dzww7llw",
            "port": "a"
          },
          "to": {
            "device": "djpwn7x2",
            "port": "p"
          }
        },
        {
          "id": "wqxwdjabq",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d6qb6mxf",
            "port": "a"
          },
          "to": {
            "device": "d5c1hyy5",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqs0dd96m",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dgxohzq7",
            "port": "o1"
          },
          "to": {
            "device": "dwtqhcpd",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqxpt6y1t",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3v16w1r",
            "port": "o1"
          },
          "to": {
            "device": "d4w7qmrm",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqz9wrfda",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3v16w1r",
            "port": "o2"
          },
          "to": {
            "device": "dq3af6cn",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq6lu5hjo",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dcl4a4w3",
            "port": "flow"
          },
          "to": {
            "device": "dn4htzyi",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqqca7ivq",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dkae4fio",
            "port": "in"
          },
          "to": {
            "device": "d4g8y5ed",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqteivhsb",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dcl4a4w3",
            "port": "return"
          },
          "to": {
            "device": "dbx876c4",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq1whp1th",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3akg0si",
            "port": "in"
          },
          "to": {
            "device": "d6x9z4nf",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqrqflhlb",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dkae4fio",
            "port": "o1"
          },
          "to": {
            "device": "d2k2s66j",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqdh1ewji",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dkae4fio",
            "port": "o2"
          },
          "to": {
            "device": "dkm4ybta",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqlou9l93",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3akg0si",
            "port": "o1"
          },
          "to": {
            "device": "dwruin7w",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqveu1od3",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d3akg0si",
            "port": "o2"
          },
          "to": {
            "device": "dzww7llw",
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
