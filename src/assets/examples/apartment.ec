{
  "format": "homecraft",
  "version": 2,
  "name": "Apartment",
  "author": "HomeCraft examples",
  "revision": "A",
  "created": "2026-12-08T18:30:58.691Z",
  "modified": "2026-12-08T18:30:59.313Z",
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
      "id": "pftt40qu",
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
          "id": "inl8o16n",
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
            "circuit": "cchwc6ti"
          }
        },
        {
          "id": "if5gq7f0",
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
            "circuit": "c9pz1ilu"
          }
        },
        {
          "id": "ipvmwsft",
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
            "circuit": "c92ifaso"
          }
        },
        {
          "id": "irvarge2",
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
            "circuit": "c8gtztz6"
          }
        },
        {
          "id": "in7vz5sp",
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
            "circuit": "c44b1ovv"
          }
        },
        {
          "id": "i7xsj64n",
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
            "circuit": "cfg1ahyl"
          }
        },
        {
          "id": "ibhkzp3u",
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
            "circuit": "cqtuu3t0"
          }
        },
        {
          "id": "il7m1w85",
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
            "circuit": "cnqxp3pg"
          }
        },
        {
          "id": "i2s89dj5",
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
            "circuit": "cf2s9i4t"
          }
        },
        {
          "id": "ihsi98y6",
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
            "circuit": "c5tag7v7"
          }
        },
        {
          "id": "ii3bgmpz",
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
            "circuit": "ckxdvz3w"
          }
        },
        {
          "id": "izdtpe46",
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
            "circuit": "cyzr5gdb"
          }
        },
        {
          "id": "ifcttgyu",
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
            "circuit": "cxg4y05w"
          }
        },
        {
          "id": "i5cgej7s",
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
            "circuit": "ci006q2c"
          }
        },
        {
          "id": "iajhasb9",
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
            "circuit": "cfun4r0p"
          }
        },
        {
          "id": "iqex3gw8",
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
            "circuit": "plumb:d6xs2ca4"
          }
        },
        {
          "id": "iq0dda9j",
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
          "id": "if7765pz",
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
          "id": "ixhzcg4j",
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
          "id": "ie4hiq0o",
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
          "id": "i5nbtyoz",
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
          "id": "ir2jihhz",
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
          "id": "i4ibael5",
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
          "id": "i1rytpn6",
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
          "id": "ijqreiz3",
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
          "id": "ij5g2fl5",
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
          "id": "izzlff1h",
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
          "id": "ir1xj85v",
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
          "id": "i4ri44qv",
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
          "id": "im5se3tx",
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
          "id": "ifsp4ka2",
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
          "id": "i26iddc5",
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
          "id": "ipn81hu9",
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
          "id": "ix53r3mj",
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
          "id": "ifbwfzxe",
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
          "id": "iw9jq1wu",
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
          "id": "i9nv16uc",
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
          "id": "il8eibpi",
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
          "id": "w6x592ue",
          "from": {
            "item": "iq0dda9j",
            "terminal": "L1"
          },
          "to": {
            "item": "if7765pz",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wkf890pk",
          "from": {
            "item": "iq0dda9j",
            "terminal": "L2"
          },
          "to": {
            "item": "if7765pz",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w5o0y75b",
          "from": {
            "item": "iq0dda9j",
            "terminal": "L3"
          },
          "to": {
            "item": "if7765pz",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wql1lx73",
          "from": {
            "item": "iq0dda9j",
            "terminal": "N"
          },
          "to": {
            "item": "if7765pz",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wt587r82",
          "from": {
            "item": "iq0dda9j",
            "terminal": "PE"
          },
          "to": {
            "item": "ie4hiq0o",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wu9kjyha",
          "from": {
            "item": "if7765pz",
            "terminal": "B0"
          },
          "to": {
            "item": "i5nbtyoz",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wh84iiag",
          "from": {
            "item": "if7765pz",
            "terminal": "B1"
          },
          "to": {
            "item": "i5nbtyoz",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "we63m2qt",
          "from": {
            "item": "if7765pz",
            "terminal": "B2"
          },
          "to": {
            "item": "i5nbtyoz",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wptd9o5h",
          "from": {
            "item": "if7765pz",
            "terminal": "B3"
          },
          "to": {
            "item": "i5nbtyoz",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "woh6koux",
          "from": {
            "item": "i5nbtyoz",
            "terminal": "B3"
          },
          "to": {
            "item": "ixhzcg4j",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w6tt0z97",
          "from": {
            "item": "i5nbtyoz",
            "terminal": "B0"
          },
          "to": {
            "item": "ir2jihhz",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wlofk74g",
          "from": {
            "item": "ir2jihhz",
            "terminal": "B0"
          },
          "to": {
            "item": "inl8o16n",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wyu64kf6",
          "from": {
            "item": "ixhzcg4j",
            "terminal": "B1"
          },
          "to": {
            "item": "inl8o16n",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wanfl9hl",
          "from": {
            "item": "ie4hiq0o",
            "terminal": "B1"
          },
          "to": {
            "item": "inl8o16n",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wviqhnzi",
          "from": {
            "item": "i5nbtyoz",
            "terminal": "B1"
          },
          "to": {
            "item": "i4ibael5",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w8qynhoc",
          "from": {
            "item": "i4ibael5",
            "terminal": "B0"
          },
          "to": {
            "item": "if5gq7f0",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w2suh65s",
          "from": {
            "item": "ixhzcg4j",
            "terminal": "B2"
          },
          "to": {
            "item": "if5gq7f0",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w54x7gx4",
          "from": {
            "item": "ie4hiq0o",
            "terminal": "B2"
          },
          "to": {
            "item": "if5gq7f0",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w509mnek",
          "from": {
            "item": "i5nbtyoz",
            "terminal": "B2"
          },
          "to": {
            "item": "i1rytpn6",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w5l3j50i",
          "from": {
            "item": "i1rytpn6",
            "terminal": "B0"
          },
          "to": {
            "item": "ipvmwsft",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wgjfdu7u",
          "from": {
            "item": "ixhzcg4j",
            "terminal": "B3"
          },
          "to": {
            "item": "ipvmwsft",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wl2c20hb",
          "from": {
            "item": "ie4hiq0o",
            "terminal": "B3"
          },
          "to": {
            "item": "ipvmwsft",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wga4m3ts",
          "from": {
            "item": "i5nbtyoz",
            "terminal": "B0"
          },
          "to": {
            "item": "ijqreiz3",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w61tnybn",
          "from": {
            "item": "ijqreiz3",
            "terminal": "B0"
          },
          "to": {
            "item": "irvarge2",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wqpzy5x5",
          "from": {
            "item": "ixhzcg4j",
            "terminal": "B4"
          },
          "to": {
            "item": "irvarge2",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wiuyb1z5",
          "from": {
            "item": "ie4hiq0o",
            "terminal": "B4"
          },
          "to": {
            "item": "irvarge2",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wv70zl7e",
          "from": {
            "item": "i5nbtyoz",
            "terminal": "B1"
          },
          "to": {
            "item": "ij5g2fl5",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "w7crmsha",
          "from": {
            "item": "ij5g2fl5",
            "terminal": "B0"
          },
          "to": {
            "item": "in7vz5sp",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wte8jjnu",
          "from": {
            "item": "ixhzcg4j",
            "terminal": "B5"
          },
          "to": {
            "item": "in7vz5sp",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "ww3pnoj6",
          "from": {
            "item": "ie4hiq0o",
            "terminal": "B5"
          },
          "to": {
            "item": "in7vz5sp",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 1.5
        },
        {
          "id": "wofgqmho",
          "from": {
            "item": "i5nbtyoz",
            "terminal": "B2"
          },
          "to": {
            "item": "izzlff1h",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wprvsb2v",
          "from": {
            "item": "izzlff1h",
            "terminal": "B0"
          },
          "to": {
            "item": "i7xsj64n",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wilzh10v",
          "from": {
            "item": "ixhzcg4j",
            "terminal": "B6"
          },
          "to": {
            "item": "i7xsj64n",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w7xakxkl",
          "from": {
            "item": "ie4hiq0o",
            "terminal": "B6"
          },
          "to": {
            "item": "i7xsj64n",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wj2jijdw",
          "from": {
            "item": "i5nbtyoz",
            "terminal": "B0"
          },
          "to": {
            "item": "ir1xj85v",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wq9vpmge",
          "from": {
            "item": "ir1xj85v",
            "terminal": "B0"
          },
          "to": {
            "item": "ibhkzp3u",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wu68rdc3",
          "from": {
            "item": "ixhzcg4j",
            "terminal": "B7"
          },
          "to": {
            "item": "ibhkzp3u",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w9m8sgzf",
          "from": {
            "item": "ie4hiq0o",
            "terminal": "B7"
          },
          "to": {
            "item": "ibhkzp3u",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wewdasax",
          "from": {
            "item": "i5nbtyoz",
            "terminal": "B1"
          },
          "to": {
            "item": "i4ri44qv",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wdz96let",
          "from": {
            "item": "i4ri44qv",
            "terminal": "B0"
          },
          "to": {
            "item": "il7m1w85",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wch4i9vz",
          "from": {
            "item": "ixhzcg4j",
            "terminal": "B8"
          },
          "to": {
            "item": "il7m1w85",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wogwk6qu",
          "from": {
            "item": "ie4hiq0o",
            "terminal": "B8"
          },
          "to": {
            "item": "il7m1w85",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wt2ejfk4",
          "from": {
            "item": "if7765pz",
            "terminal": "B0"
          },
          "to": {
            "item": "im5se3tx",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wsbza8nd",
          "from": {
            "item": "if7765pz",
            "terminal": "B1"
          },
          "to": {
            "item": "im5se3tx",
            "terminal": "T1"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wuxqkk3h",
          "from": {
            "item": "if7765pz",
            "terminal": "B2"
          },
          "to": {
            "item": "im5se3tx",
            "terminal": "T2"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wbdw0745",
          "from": {
            "item": "if7765pz",
            "terminal": "B3"
          },
          "to": {
            "item": "im5se3tx",
            "terminal": "T3"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "w36ay5j8",
          "from": {
            "item": "im5se3tx",
            "terminal": "B3"
          },
          "to": {
            "item": "ixhzcg4j",
            "terminal": "B0"
          },
          "color": "auto",
          "nodes": null,
          "section": 10
        },
        {
          "id": "wpuuibmb",
          "from": {
            "item": "im5se3tx",
            "terminal": "B2"
          },
          "to": {
            "item": "ifsp4ka2",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wxrx4mkg",
          "from": {
            "item": "ifsp4ka2",
            "terminal": "B0"
          },
          "to": {
            "item": "i2s89dj5",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wae6a5ia",
          "from": {
            "item": "ixhzcg4j",
            "terminal": "B9"
          },
          "to": {
            "item": "i2s89dj5",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wdqnv56u",
          "from": {
            "item": "ie4hiq0o",
            "terminal": "B9"
          },
          "to": {
            "item": "i2s89dj5",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wbxj66uq",
          "from": {
            "item": "im5se3tx",
            "terminal": "B0"
          },
          "to": {
            "item": "i26iddc5",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wy0pd8by",
          "from": {
            "item": "i26iddc5",
            "terminal": "B0"
          },
          "to": {
            "item": "ihsi98y6",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wyyp7t5n",
          "from": {
            "item": "ixhzcg4j",
            "terminal": "B10"
          },
          "to": {
            "item": "ihsi98y6",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wpsjyk1f",
          "from": {
            "item": "ie4hiq0o",
            "terminal": "B10"
          },
          "to": {
            "item": "ihsi98y6",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wfseukrn",
          "from": {
            "item": "im5se3tx",
            "terminal": "B1"
          },
          "to": {
            "item": "ipn81hu9",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wqhnddhw",
          "from": {
            "item": "ipn81hu9",
            "terminal": "B0"
          },
          "to": {
            "item": "ii3bgmpz",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wpnu39z3",
          "from": {
            "item": "ixhzcg4j",
            "terminal": "B11"
          },
          "to": {
            "item": "ii3bgmpz",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w3obk8qf",
          "from": {
            "item": "ie4hiq0o",
            "terminal": "B11"
          },
          "to": {
            "item": "ii3bgmpz",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wr09u8tt",
          "from": {
            "item": "im5se3tx",
            "terminal": "B2"
          },
          "to": {
            "item": "ix53r3mj",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wkw7svwn",
          "from": {
            "item": "ix53r3mj",
            "terminal": "B0"
          },
          "to": {
            "item": "izdtpe46",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w1ps6u9i",
          "from": {
            "item": "ixhzcg4j",
            "terminal": "B12"
          },
          "to": {
            "item": "izdtpe46",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w2d2375z",
          "from": {
            "item": "ie4hiq0o",
            "terminal": "B12"
          },
          "to": {
            "item": "izdtpe46",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wwc80h04",
          "from": {
            "item": "im5se3tx",
            "terminal": "B0"
          },
          "to": {
            "item": "ifbwfzxe",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wyqcoz2n",
          "from": {
            "item": "ifbwfzxe",
            "terminal": "B0"
          },
          "to": {
            "item": "ifcttgyu",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wyjrx1h9",
          "from": {
            "item": "ixhzcg4j",
            "terminal": "B13"
          },
          "to": {
            "item": "ifcttgyu",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wxc6dpw3",
          "from": {
            "item": "ie4hiq0o",
            "terminal": "B13"
          },
          "to": {
            "item": "ifcttgyu",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wpl9pslf",
          "from": {
            "item": "im5se3tx",
            "terminal": "B1"
          },
          "to": {
            "item": "iw9jq1wu",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w0fql634",
          "from": {
            "item": "iw9jq1wu",
            "terminal": "B0"
          },
          "to": {
            "item": "i5cgej7s",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w7t6hmnc",
          "from": {
            "item": "ixhzcg4j",
            "terminal": "B14"
          },
          "to": {
            "item": "i5cgej7s",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wxoqx5zw",
          "from": {
            "item": "ie4hiq0o",
            "terminal": "B14"
          },
          "to": {
            "item": "i5cgej7s",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wggbjlfe",
          "from": {
            "item": "im5se3tx",
            "terminal": "B2"
          },
          "to": {
            "item": "i9nv16uc",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wvab7bzw",
          "from": {
            "item": "i9nv16uc",
            "terminal": "B0"
          },
          "to": {
            "item": "iajhasb9",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wmfwggo0",
          "from": {
            "item": "ixhzcg4j",
            "terminal": "B15"
          },
          "to": {
            "item": "iajhasb9",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wc5a4bir",
          "from": {
            "item": "ie4hiq0o",
            "terminal": "B15"
          },
          "to": {
            "item": "iajhasb9",
            "terminal": "PE"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w2jely76",
          "from": {
            "item": "im5se3tx",
            "terminal": "B0"
          },
          "to": {
            "item": "il8eibpi",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "we8in5ng",
          "from": {
            "item": "il8eibpi",
            "terminal": "B0"
          },
          "to": {
            "item": "iqex3gw8",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w8lub2p5",
          "from": {
            "item": "ixhzcg4j",
            "terminal": "B16"
          },
          "to": {
            "item": "iqex3gw8",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wb0hgrrc",
          "from": {
            "item": "ie4hiq0o",
            "terminal": "B16"
          },
          "to": {
            "item": "iqex3gw8",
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
      "id": "pn6zksqw",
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
          "id": "ijw9qdqu",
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
          "id": "ib7n3hpm",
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
            "circuit": "cj31tl4k",
            "point": "piqgdc4k",
            "port": 0
          }
        },
        {
          "id": "ix4xs66z",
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
            "circuit": "cj31tl4k",
            "point": "pix3amql",
            "port": 0
          }
        },
        {
          "id": "ixu3naqo",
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
            "circuit": "cj31tl4k",
            "point": "pvlsw4ws",
            "port": 0
          }
        },
        {
          "id": "ie79bna8",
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
            "circuit": "cos0iclw",
            "point": "pc7jtzha",
            "port": 0
          }
        }
      ],
      "wires": [
        {
          "id": "w9q9s7gr",
          "from": {
            "item": "ib7n3hpm",
            "terminal": "port"
          },
          "to": {
            "item": "ijw9qdqu",
            "terminal": "P0_0"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ1"
        },
        {
          "id": "wtv51q8x",
          "from": {
            "item": "ix4xs66z",
            "terminal": "port"
          },
          "to": {
            "item": "ijw9qdqu",
            "terminal": "P0_1"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ2"
        },
        {
          "id": "wqiaeya9",
          "from": {
            "item": "ixu3naqo",
            "terminal": "port"
          },
          "to": {
            "item": "ijw9qdqu",
            "terminal": "P0_2"
          },
          "color": "blue",
          "nodes": null,
          "section": 0.5,
          "label": "RJ3"
        },
        {
          "id": "wis3vrhx",
          "from": {
            "item": "ie79bna8",
            "terminal": "port"
          },
          "to": {
            "item": "ijw9qdqu",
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
      "id": "fmbb50lb",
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
          "id": "pejf7ngr",
          "kind": "socket",
          "x": 450,
          "y": 28,
          "label": "S1",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "oblx8n3k",
            "need": "sockets"
          },
          "note": "beside the sofa"
        },
        {
          "id": "pl65trsf",
          "kind": "socket",
          "x": 150,
          "y": 355,
          "label": "S2",
          "layer": "walls",
          "count": 3,
          "watts": 150,
          "heightMm": 1000,
          "source": {
            "object": "oe1f3ytm",
            "need": "tv-power"
          },
          "note": "behind the TV"
        },
        {
          "id": "piqgdc4k",
          "kind": "network",
          "x": 165,
          "y": 355,
          "label": "RJ1",
          "layer": "walls",
          "heightMm": 1000,
          "source": {
            "object": "oe1f3ytm",
            "need": "tv-net"
          },
          "note": "TV / media network"
        },
        {
          "id": "pc7jtzha",
          "kind": "tv",
          "x": 135,
          "y": 355,
          "label": "TV1",
          "layer": "walls",
          "heightMm": 1000,
          "source": {
            "object": "oe1f3ytm",
            "need": "tv-coax"
          },
          "note": "aerial"
        },
        {
          "id": "pf3v7i3t",
          "kind": "socket",
          "x": 90,
          "y": 355,
          "label": "S3",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "oe1f3ytm",
            "need": "unit-power"
          },
          "note": "for the media devices in the unit"
        },
        {
          "id": "pw6mrby0",
          "kind": "socket",
          "x": 28,
          "y": 330,
          "label": "S4",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "omgms1ff",
            "need": "lamp-power"
          },
          "note": "beside the lamp"
        },
        {
          "id": "pzj6wnhz",
          "kind": "socket",
          "x": 555,
          "y": 28,
          "label": "S5",
          "layer": "walls",
          "watts": 150,
          "heightMm": 400,
          "source": {
            "object": "o67z8anl",
            "need": "fridge-power"
          },
          "note": "fridge socket (never switched off)"
        },
        {
          "id": "p42eumd0",
          "kind": "socket",
          "x": 604,
          "y": 28,
          "label": "S6",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 1100,
          "source": {
            "object": "o2f7ndsj",
            "need": "counter-power"
          },
          "note": "worktop sockets"
        },
        {
          "id": "p3ocijo7",
          "kind": "socket",
          "x": 758,
          "y": 28,
          "label": "S7",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "ovsgywnf",
            "need": "dw-power"
          },
          "note": "beside the dishwasher"
        },
        {
          "id": "pctmvuem",
          "kind": "socket",
          "x": 780,
          "y": 28,
          "label": "S8",
          "layer": "walls",
          "watts": 150,
          "heightMm": 600,
          "source": {
            "object": "o04u8oqd",
            "need": "hob-power"
          },
          "note": "cooker connection (three phase hobs: 5 x 2.5 mm²), behind the hob"
        },
        {
          "id": "ps0q2n4m",
          "kind": "socket",
          "x": 813,
          "y": 205,
          "label": "S9",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "oxm8jobt",
            "need": "table-power"
          },
          "note": "floor or wall point for the table"
        },
        {
          "id": "pn0dbfbj",
          "kind": "light",
          "x": 700,
          "y": 240,
          "label": "L1",
          "layer": "ceiling",
          "watts": 60,
          "source": {
            "object": "ovjmqoaw",
            "need": "pendant-point"
          },
          "note": "ceiling light point"
        },
        {
          "id": "plao5gh7",
          "kind": "socket",
          "x": 53,
          "y": 365,
          "label": "S10",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 650,
          "source": {
            "object": "o7teciuh",
            "need": "sockets"
          },
          "note": "bedside sockets"
        },
        {
          "id": "psq3j5gf",
          "kind": "switch",
          "x": 53,
          "y": 365,
          "label": "SW1",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "source": {
            "object": "o7teciuh",
            "need": "switch"
          },
          "note": "light switch within reach of the bed"
        },
        {
          "id": "pix3amql",
          "kind": "network",
          "x": 53,
          "y": 365,
          "label": "RJ2",
          "layer": "walls",
          "heightMm": 650,
          "source": {
            "object": "o7teciuh",
            "need": "usb"
          },
          "note": "optional data point for a bedside hub"
        },
        {
          "id": "pt12im8f",
          "kind": "socket",
          "x": 258,
          "y": 365,
          "label": "S11",
          "layer": "walls",
          "count": 2,
          "watts": 150,
          "heightMm": 650,
          "source": {
            "object": "o0l9j71b",
            "need": "sockets"
          },
          "note": "bedside sockets"
        },
        {
          "id": "px3ii39f",
          "kind": "switch",
          "x": 258,
          "y": 365,
          "label": "SW2",
          "layer": "walls",
          "watts": 0,
          "heightMm": 1100,
          "source": {
            "object": "o0l9j71b",
            "need": "switch"
          },
          "note": "light switch within reach of the bed"
        },
        {
          "id": "pvlsw4ws",
          "kind": "network",
          "x": 258,
          "y": 365,
          "label": "RJ3",
          "layer": "walls",
          "heightMm": 650,
          "source": {
            "object": "o0l9j71b",
            "need": "usb"
          },
          "note": "optional data point for a bedside hub"
        },
        {
          "id": "pbgnptgc",
          "kind": "socket",
          "x": 813,
          "y": 528,
          "label": "S12",
          "layer": "walls",
          "watts": 150,
          "heightMm": 300,
          "source": {
            "object": "ow9e1yca",
            "need": "wm-power"
          },
          "note": "beside the washing machine"
        },
        {
          "id": "pgf5swkm",
          "kind": "socket",
          "x": 595,
          "y": 673,
          "label": "S13",
          "layer": "walls",
          "watts": 150,
          "heightMm": 1100,
          "source": {
            "object": "o7onr3r0",
            "need": "wb-power"
          },
          "note": "shaver / hair dryer socket (not within 0.6 m of the basin)"
        },
        {
          "id": "pa8n0am8",
          "kind": "light",
          "x": 650,
          "y": 673,
          "label": "L2",
          "layer": "ceiling",
          "watts": 60,
          "heightMm": 1900,
          "source": {
            "object": "o7onr3r0",
            "need": "wb-light"
          },
          "note": "mirror light"
        },
        {
          "id": "pvo6d59s",
          "kind": "socket",
          "x": 563,
          "y": 475,
          "label": "S14",
          "layer": "walls",
          "watts": 150,
          "heightMm": 2500,
          "source": {
            "object": "oowthzin",
            "need": "dh-power"
          },
          "note": "controller and meter supply"
        },
        {
          "id": "p9fqgp6u",
          "kind": "socket",
          "x": 585,
          "y": 468,
          "label": "S15",
          "layer": "walls",
          "watts": 150,
          "heightMm": 400,
          "source": {
            "object": "oq9trjvz",
            "need": "wh-power"
          },
          "note": "heater supply"
        },
        {
          "id": "pprbt1n0",
          "kind": "light",
          "x": 140,
          "y": 190,
          "label": "L3",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "p6eimw6a",
          "kind": "light",
          "x": 380,
          "y": 190,
          "label": "L4",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "p4j5vtby",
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
          "id": "pw0c2d3q",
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
          "id": "pwfi6awm",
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
          "id": "pbp1xycm",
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
          "id": "ps82ni2l",
          "kind": "light",
          "x": 115,
          "y": 520,
          "label": "L5",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "piy19nsl",
          "kind": "light",
          "x": 305,
          "y": 520,
          "label": "L6",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "pw6p6qiq",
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
          "id": "prkcatan",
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
          "id": "pci6nc8b",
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
          "id": "ppi6g5ih",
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
          "id": "px3iaz5s",
          "kind": "light",
          "x": 490,
          "y": 520,
          "label": "L7",
          "layer": "ceiling",
          "watts": 60,
          "note": "the usual light of the room"
        },
        {
          "id": "p7mh6lzz",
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
          "id": "pg8l4hjs",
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
          "id": "pab6w6uv",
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
          "id": "pa7ybdba",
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
          "id": "ptwtkrof",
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
          "id": "mvij7dcj",
          "panelId": "pftt40qu",
          "x": 408,
          "y": 630
        },
        {
          "id": "m91m1dc3",
          "panelId": "pn6zksqw",
          "x": 408,
          "y": 430
        }
      ],
      "circuits": [
        {
          "id": "cchwc6ti",
          "name": "Lighting: Kitchen",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pn0dbfbj"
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
              "point": "pwfi6awm"
            }
          ],
          "layer": "ceiling",
          "panel": "mvij7dcj",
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
                "wall": "wyme1x5i",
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
                "wall": "wyme1x5i",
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
                "wall": "w2yuqbi0",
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
          "id": "c9pz1ilu",
          "name": "Lighting: Bedroom",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "psq3j5gf"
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
              "point": "ps82ni2l"
            },
            {
              "point": "piy19nsl"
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
              "point": "pw6p6qiq"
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
              "point": "prkcatan"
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
              "point": "px3ii39f"
            }
          ],
          "layer": "walls",
          "panel": "mvij7dcj",
          "feed": "pw6p6qiq",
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
                "wall": "wyme1x5i",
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
                "wall": "w2yuqbi0",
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
                "wall": "w2yuqbi0",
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
                "wall": "wyme1x5i",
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
                "wall": "wyme1x5i",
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
                "wall": "w2yuqbi0",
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
          "id": "c92ifaso",
          "name": "Lighting: Bathroom",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "pa7ybdba"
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
              "point": "ptwtkrof"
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
              "point": "pa8n0am8"
            }
          ],
          "layer": "walls",
          "panel": "mvij7dcj",
          "feed": "pa7ybdba",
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
                "wall": "wgn6pq97",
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
                "wall": "wyme1x5i",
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
                "wall": "wyme1x5i",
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
                "wall": "wgn6pq97",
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
                "wall": "wcsatspb",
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
                "wall": "wgn6pq97",
                "p": [
                  [
                    320,
                    1900
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wcsatspb",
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
                "wall": "wgn6pq97",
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
                "wall": "w2yuqbi0",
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
          "id": "c8gtztz6",
          "name": "Lighting: Living room",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "p4j5vtby"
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
              "point": "p6eimw6a"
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
              "point": "pprbt1n0"
            }
          ],
          "layer": "walls",
          "panel": "mvij7dcj",
          "feed": "p4j5vtby",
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
                "wall": "wyme1x5i",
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
                "wall": "wyme1x5i",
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
                "wall": "w2yuqbi0",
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
          "id": "c44b1ovv",
          "name": "Lighting: Hall",
          "medium": "lighting",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#f5c400",
          "nodes": [
            {
              "point": "p7mh6lzz"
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
              "point": "pg8l4hjs"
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
              "point": "px3iaz5s"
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
              "point": "pab6w6uv"
            }
          ],
          "layer": "walls",
          "panel": "mvij7dcj",
          "feed": "pg8l4hjs",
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
                "wall": "wcsatspb",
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
                "wall": "w2yuqbi0",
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
                "wall": "wcsatspb",
                "p": [
                  [
                    420,
                    1100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2yuqbi0",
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
                "wall": "w2yuqbi0",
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
                "wall": "wgn6pq97",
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
                "wall": "w2yuqbi0",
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
          "id": "cfg1ahyl",
          "name": "Appliance: S5",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pzj6wnhz"
            }
          ],
          "layer": "walls",
          "panel": "mvij7dcj",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wz1z7w4h",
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
                "wall": "w5gmtn4z",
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
                "wall": "wz1z7w4h",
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
                "wall": "w5gmtn4z",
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
                "wall": "w2yuqbi0",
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
          "id": "cqtuu3t0",
          "name": "Appliance: S7",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p3ocijo7"
            }
          ],
          "layer": "walls",
          "panel": "mvij7dcj",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wz1z7w4h",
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
                "wall": "w5gmtn4z",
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
                "wall": "wz1z7w4h",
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
                "wall": "w5gmtn4z",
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
                "wall": "w2yuqbi0",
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
          "id": "cnqxp3pg",
          "name": "Appliance: S8",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pctmvuem"
            }
          ],
          "layer": "walls",
          "panel": "mvij7dcj",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wz1z7w4h",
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
                "wall": "w5gmtn4z",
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
                "wall": "wz1z7w4h",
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
                "wall": "w5gmtn4z",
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
                "wall": "w2yuqbi0",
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
          "id": "cf2s9i4t",
          "name": "Appliance: S12",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pbgnptgc"
            }
          ],
          "layer": "walls",
          "panel": "mvij7dcj",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wn2ptmy2",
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
                "wall": "wcsatspb",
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
                "wall": "wn2ptmy2",
                "p": [
                  [
                    660,
                    100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wcsatspb",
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
                "wall": "wcsatspb",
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
                "wall": "w2yuqbi0",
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
                "wall": "wcsatspb",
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
                "wall": "w2yuqbi0",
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
          "id": "c5tag7v7",
          "name": "Appliance: S14",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pvo6d59s"
            }
          ],
          "layer": "walls",
          "panel": "mvij7dcj",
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
                "wall": "w2yuqbi0",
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
          "id": "ckxdvz3w",
          "name": "Appliance: S15",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p9fqgp6u"
            }
          ],
          "layer": "walls",
          "panel": "mvij7dcj",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wgn6pq97",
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
                "wall": "w2yuqbi0",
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
          "id": "cyzr5gdb",
          "name": "Sockets: Living room",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pejf7ngr"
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
              "point": "pw0c2d3q"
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
              "point": "pl65trsf"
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
              "point": "pf3v7i3t"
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
              "point": "pw6mrby0"
            }
          ],
          "layer": "walls",
          "panel": "mvij7dcj",
          "feed": "pl65trsf",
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
                "wall": "wz1z7w4h",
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
                "wall": "wz1z7w4h",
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
                "wall": "wi0vic3n",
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
                "wall": "wyme1x5i",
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
                "wall": "wi0vic3n",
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
                "wall": "wyme1x5i",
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
                "wall": "wyme1x5i",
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
                "wall": "wyme1x5i",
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
                "wall": "wi0vic3n",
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
                "wall": "wyme1x5i",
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
                "wall": "wi0vic3n",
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
                "wall": "wyme1x5i",
                "p": [
                  [
                    0,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wi0vic3n",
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
                "wall": "wcsatspb",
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
                "wall": "w2yuqbi0",
                "p": [
                  [
                    320,
                    700
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wcsatspb",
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
                "wall": "w2yuqbi0",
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
          "id": "cxg4y05w",
          "name": "Sockets: Kitchen",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "p42eumd0"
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
              "point": "ps0q2n4m"
            }
          ],
          "layer": "walls",
          "panel": "mvij7dcj",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wz1z7w4h",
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
                "wall": "wn2ptmy2",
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
                "wall": "wn2ptmy2",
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
                "wall": "wcsatspb",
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
                "wall": "wn2ptmy2",
                "p": [
                  [
                    660,
                    100
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wcsatspb",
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
                "wall": "wcsatspb",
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
                "wall": "w2yuqbi0",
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
                "wall": "wcsatspb",
                "p": [
                  [
                    420,
                    1000
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "w2yuqbi0",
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
          "id": "ci006q2c",
          "name": "Sockets: Bedroom",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "plao5gh7"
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
              "point": "ppi6g5ih"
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
              "point": "pci6nc8b"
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
              "point": "pt12im8f"
            }
          ],
          "layer": "walls",
          "panel": "mvij7dcj",
          "feed": "pci6nc8b",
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
                "wall": "wyme1x5i",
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
                "wall": "wi0vic3n",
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
                "wall": "wyme1x5i",
                "p": [
                  [
                    0,
                    300
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wi0vic3n",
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
                "wall": "wi0vic3n",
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
                "wall": "wcsatspb",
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
                "wall": "wcsatspb",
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
                "wall": "wyme1x5i",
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
                "wall": "wcsatspb",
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
                "wall": "w2yuqbi0",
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
                "wall": "wcsatspb",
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
                "wall": "w2yuqbi0",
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
          "id": "cfun4r0p",
          "name": "Sockets: Bathroom",
          "medium": "power",
          "topology": "chain",
          "cable": "3x1.5 mm²",
          "color": "#e8710a",
          "nodes": [
            {
              "point": "pgf5swkm"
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
              "point": "pbp1xycm"
            }
          ],
          "layer": "walls",
          "panel": "mvij7dcj",
          "feed": "pgf5swkm",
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
                "wall": "wcsatspb",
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
                "wall": "wn2ptmy2",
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
                "wall": "wyme1x5i",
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
                "wall": "wcsatspb",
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
                "wall": "w2yuqbi0",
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
          "id": "cj31tl4k",
          "name": "Network cables",
          "medium": "network",
          "topology": "star",
          "cable": "Cat6",
          "color": "#2563eb",
          "nodes": [
            {
              "point": "piqgdc4k"
            },
            {
              "point": "pix3amql"
            },
            {
              "point": "pvlsw4ws"
            }
          ],
          "layer": "walls",
          "panel": "m91m1dc3",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wyme1x5i",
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
                "wall": "w2yuqbi0",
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
                "wall": "wyme1x5i",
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
                "wall": "w2yuqbi0",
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
                "wall": "wyme1x5i",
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
                "wall": "w2yuqbi0",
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
            "piqgdc4k": [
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
            "pix3amql": [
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
            "pvlsw4ws": [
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
          "id": "cos0iclw",
          "name": "TV cables",
          "medium": "coax",
          "topology": "star",
          "cable": "RG6",
          "color": "#9333ea",
          "nodes": [
            {
              "point": "pc7jtzha"
            }
          ],
          "layer": "walls",
          "panel": "m91m1dc3",
          "legs": [
            [
              {
                "k": "w",
                "wall": "wyme1x5i",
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
                "wall": "w2yuqbi0",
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
            "pc7jtzha": [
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
          "id": "wz1z7w4h",
          "x1": 20,
          "y1": 20,
          "x2": 820,
          "y2": 20,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wn2ptmy2",
          "x1": 820,
          "y1": 20,
          "x2": 820,
          "y2": 680,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wcsatspb",
          "x1": 820,
          "y1": 680,
          "x2": 20,
          "y2": 680,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wi0vic3n",
          "x1": 20,
          "y1": 680,
          "x2": 20,
          "y2": 20,
          "thicknessMm": 150,
          "heightMm": 2500
        },
        {
          "id": "wyme1x5i",
          "x1": 20,
          "y1": 360,
          "x2": 820,
          "y2": 360,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "w5gmtn4z",
          "x1": 500,
          "y1": 20,
          "x2": 500,
          "y2": 360,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "w2yuqbi0",
          "x1": 400,
          "y1": 360,
          "x2": 400,
          "y2": 680,
          "thicknessMm": 100,
          "heightMm": 2500
        },
        {
          "id": "wgn6pq97",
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
          "id": "oawj3e05",
          "wallId": "wcsatspb",
          "kind": "door",
          "t": 0.4125,
          "widthMm": 900,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "oqyjpvd6",
          "wallId": "w2yuqbi0",
          "kind": "door",
          "t": 0.65625,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "left"
        },
        {
          "id": "owcec4xk",
          "wallId": "wgn6pq97",
          "kind": "door",
          "t": 0.65625,
          "widthMm": 700,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "o3s1wig8",
          "wallId": "wyme1x5i",
          "kind": "door",
          "t": 0.5375,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "right"
        },
        {
          "id": "o6n1v8en",
          "wallId": "wyme1x5i",
          "kind": "door",
          "t": 0.65,
          "widthMm": 800,
          "heightMm": 2100,
          "sillMm": 0,
          "swing": "left"
        },
        {
          "id": "omb00vtm",
          "wallId": "wz1z7w4h",
          "kind": "window",
          "t": 0.175,
          "widthMm": 1800,
          "heightMm": 1400,
          "sillMm": 900
        },
        {
          "id": "oqdov8ae",
          "wallId": "wi0vic3n",
          "kind": "window",
          "t": 0.696969696969697,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "o1wp4ffr",
          "wallId": "wz1z7w4h",
          "kind": "window",
          "t": 0.825,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "olq15trr",
          "wallId": "wn2ptmy2",
          "kind": "window",
          "t": 0.25757575757575757,
          "widthMm": 1000,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "oe82dvs7",
          "wallId": "wi0vic3n",
          "kind": "window",
          "t": 0.21212121212121213,
          "widthMm": 1400,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "oqre62ep",
          "wallId": "wcsatspb",
          "kind": "window",
          "t": 0.775,
          "widthMm": 1200,
          "heightMm": 1200,
          "sillMm": 900
        },
        {
          "id": "owdyvilf",
          "wallId": "wcsatspb",
          "kind": "window",
          "t": 0.15,
          "widthMm": 600,
          "heightMm": 600,
          "sillMm": 1300
        }
      ],
      "objects": [
        {
          "id": "oblx8n3k",
          "def": "sofa",
          "x": 320,
          "y": 72.5,
          "rot": 0,
          "label": "Sofa 1",
          "attach": {
            "wall": "wz1z7w4h",
            "side": -1
          }
        },
        {
          "id": "oe1f3ytm",
          "def": "tv-unit",
          "x": 150,
          "y": 335,
          "rot": 180,
          "label": "TV 1",
          "attach": {
            "wall": "wyme1x5i",
            "side": 1
          }
        },
        {
          "id": "opyuxbvh",
          "def": "coffee-table",
          "x": 320,
          "y": 200,
          "rot": 0,
          "label": "Coffee 1"
        },
        {
          "id": "o9eknot0",
          "def": "bookshelf",
          "x": 480,
          "y": 90,
          "rot": 90,
          "label": "Bookshelf 1",
          "attach": {
            "wall": "w5gmtn4z",
            "side": -1
          }
        },
        {
          "id": "oy8f0zlb",
          "def": "hvac-radiator",
          "x": 32.5,
          "y": 220,
          "rot": 270,
          "label": "Panel 1",
          "params": {
            "width": 1000
          },
          "attach": {
            "wall": "wi0vic3n",
            "side": -1
          }
        },
        {
          "id": "omgms1ff",
          "def": "lamp-floor",
          "x": 45,
          "y": 330,
          "rot": 270,
          "label": "Floor 1",
          "attach": {
            "wall": "wi0vic3n",
            "side": -1
          }
        },
        {
          "id": "o67z8anl",
          "def": "fridge",
          "x": 540,
          "y": 60,
          "rot": 0,
          "label": "Fridge-freez 1",
          "attach": {
            "wall": "wz1z7w4h",
            "side": -1
          }
        },
        {
          "id": "o2f7ndsj",
          "def": "kitchen-sink",
          "x": 630,
          "y": 57.5,
          "rot": 0,
          "label": "Kitchen 1",
          "attach": {
            "wall": "wz1z7w4h",
            "side": -1
          }
        },
        {
          "id": "ovsgywnf",
          "def": "dishwasher",
          "x": 720,
          "y": 57.5,
          "rot": 0,
          "label": "Dishwasher 1",
          "attach": {
            "wall": "wz1z7w4h",
            "side": -1
          }
        },
        {
          "id": "o04u8oqd",
          "def": "hob",
          "x": 780,
          "y": 53.5,
          "rot": 0,
          "label": "Hob 1",
          "attach": {
            "wall": "wz1z7w4h",
            "side": -1
          }
        },
        {
          "id": "oxm8jobt",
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
          "id": "ov055abh",
          "def": "chair",
          "x": 675,
          "y": 175,
          "rot": 0,
          "label": "Chair 1"
        },
        {
          "id": "o8eets67",
          "def": "chair",
          "x": 725,
          "y": 175,
          "rot": 0,
          "label": "Chair 2"
        },
        {
          "id": "ook7tisu",
          "def": "hvac-radiator",
          "x": 807.5,
          "y": 190,
          "rot": 90,
          "label": "Panel 2",
          "params": {
            "width": 800
          },
          "attach": {
            "wall": "wn2ptmy2",
            "side": -1
          }
        },
        {
          "id": "ovjmqoaw",
          "def": "pendant",
          "x": 700,
          "y": 240,
          "rot": 0,
          "label": "Pendant 1"
        },
        {
          "id": "o7teciuh",
          "def": "nightstand",
          "x": 53,
          "y": 385,
          "rot": 0,
          "label": "Nightstand 1",
          "attach": {
            "wall": "wyme1x5i",
            "side": -1
          }
        },
        {
          "id": "oo80dadj",
          "def": "bed",
          "x": 155,
          "y": 465,
          "rot": 0,
          "label": "Bed 1",
          "attach": {
            "wall": "wyme1x5i",
            "side": -1
          }
        },
        {
          "id": "o0l9j71b",
          "def": "nightstand",
          "x": 258,
          "y": 385,
          "rot": 0,
          "label": "Nightstand 2",
          "attach": {
            "wall": "wyme1x5i",
            "side": -1
          }
        },
        {
          "id": "o940zasl",
          "def": "wardrobe",
          "x": 365,
          "y": 425,
          "rot": 90,
          "label": "Wardrobe 1",
          "params": {
            "width": 1000
          },
          "attach": {
            "wall": "w2yuqbi0",
            "side": -1
          }
        },
        {
          "id": "ovxgbrpm",
          "def": "hvac-radiator",
          "x": 32.5,
          "y": 550,
          "rot": 270,
          "label": "Panel 3",
          "params": {
            "width": 1000
          },
          "attach": {
            "wall": "wi0vic3n",
            "side": -1
          }
        },
        {
          "id": "o4t516lp",
          "def": "bath",
          "x": 675,
          "y": 402.5,
          "rot": 0,
          "label": "Bath 1",
          "attach": {
            "wall": "wyme1x5i",
            "side": -1
          }
        },
        {
          "id": "ow9e1yca",
          "def": "washer",
          "x": 782.5,
          "y": 490,
          "rot": 90,
          "label": "Washing 1",
          "attach": {
            "wall": "wn2ptmy2",
            "side": -1
          }
        },
        {
          "id": "o7onr3r0",
          "def": "basin",
          "x": 650,
          "y": 649.5,
          "rot": 180,
          "label": "Wash 1",
          "attach": {
            "wall": "wcsatspb",
            "side": -1
          }
        },
        {
          "id": "okc87k73",
          "def": "wc",
          "x": 719,
          "y": 640,
          "rot": 180,
          "label": "WC 1",
          "attach": {
            "wall": "wcsatspb",
            "side": -1
          }
        },
        {
          "id": "o442ohra",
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
            "wall": "wn2ptmy2",
            "side": -1
          }
        },
        {
          "id": "oebhdkgv",
          "def": "hvac-radiator",
          "x": 410,
          "y": 500,
          "rot": 270,
          "label": "Panel 4",
          "params": {
            "width": 600
          },
          "attach": {
            "wall": "w2yuqbi0",
            "side": 1
          }
        },
        {
          "id": "oowthzin",
          "def": "hvac-district-unit",
          "x": 562.5,
          "y": 475,
          "rot": 90,
          "label": "District 1",
          "attach": {
            "wall": "wgn6pq97",
            "side": -1
          }
        },
        {
          "id": "oq9trjvz",
          "def": "water-heater",
          "x": 607.5,
          "y": 468,
          "rot": 270,
          "label": "Water 1",
          "attach": {
            "wall": "wgn6pq97",
            "side": 1
          }
        }
      ],
      "plumbing": {
        "fixtures": [
          {
            "id": "xqbboeso",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 175,
            "label": "RA1",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oy8f0zlb",
              "need": "rad-flow"
            },
            "flowLpm": 0.8
          },
          {
            "id": "xzvov5ws",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 265,
            "label": "RA2",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oy8f0zlb",
              "need": "rad-return"
            },
            "flowLpm": 0.8
          },
          {
            "id": "xmt3hb1t",
            "kind": "faucet",
            "appliance": "kitchen-sink",
            "x": 611,
            "y": 28,
            "label": "KS1",
            "heightMm": 550,
            "source": {
              "object": "o2f7ndsj",
              "need": "sink-cold"
            }
          },
          {
            "id": "xpma7prf",
            "kind": "siphon",
            "appliance": "kitchen-sink",
            "x": 611,
            "y": 28,
            "label": "KS2",
            "heightMm": 450,
            "source": {
              "object": "o2f7ndsj",
              "need": "sink-waste"
            }
          },
          {
            "id": "xtqu04ug",
            "kind": "valve",
            "appliance": "dishwasher",
            "x": 758,
            "y": 28,
            "label": "DW1",
            "heightMm": 300,
            "source": {
              "object": "ovsgywnf",
              "need": "dw-cold"
            }
          },
          {
            "id": "xij1ozuv",
            "kind": "siphon",
            "appliance": "dishwasher",
            "x": 758,
            "y": 28,
            "label": "DW2",
            "heightMm": 300,
            "source": {
              "object": "ovsgywnf",
              "need": "dw-waste"
            }
          },
          {
            "id": "x4bpgxri",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 226,
            "label": "RA3",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "ook7tisu",
              "need": "rad-flow"
            },
            "flowLpm": 0.6
          },
          {
            "id": "xuwfkcol",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 154,
            "label": "RA4",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "ook7tisu",
              "need": "rad-return"
            },
            "flowLpm": 0.6
          },
          {
            "id": "xdfd8mav",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 505,
            "label": "RA5",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "ovxgbrpm",
              "need": "rad-flow"
            },
            "flowLpm": 0.8
          },
          {
            "id": "xq173fnx",
            "kind": "valve",
            "appliance": "radiator",
            "x": 28,
            "y": 595,
            "label": "RA6",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "ovxgbrpm",
              "need": "rad-return"
            },
            "flowLpm": 0.8
          },
          {
            "id": "x2p8i2rh",
            "kind": "faucet",
            "appliance": "bath",
            "x": 745,
            "y": 365,
            "label": "BT1",
            "heightMm": 650,
            "source": {
              "object": "o4t516lp",
              "need": "bath-cold"
            }
          },
          {
            "id": "xiwjuy2s",
            "kind": "siphon",
            "appliance": "bath",
            "x": 745,
            "y": 365,
            "label": "BT2",
            "heightMm": 120,
            "source": {
              "object": "o4t516lp",
              "need": "bath-waste"
            }
          },
          {
            "id": "x6xfy6vr",
            "kind": "valve",
            "appliance": "washer",
            "x": 813,
            "y": 528,
            "label": "WM1",
            "heightMm": 600,
            "source": {
              "object": "ow9e1yca",
              "need": "wm-cold"
            }
          },
          {
            "id": "xz1a2i6d",
            "kind": "siphon",
            "appliance": "washer",
            "x": 813,
            "y": 528,
            "label": "WM2",
            "heightMm": 600,
            "source": {
              "object": "ow9e1yca",
              "need": "wm-waste"
            }
          },
          {
            "id": "xba46hjx",
            "kind": "faucet",
            "appliance": "basin",
            "x": 650,
            "y": 673,
            "label": "WB1",
            "heightMm": 550,
            "source": {
              "object": "o7onr3r0",
              "need": "wb-cold"
            }
          },
          {
            "id": "xtpg146v",
            "kind": "siphon",
            "appliance": "basin",
            "x": 650,
            "y": 673,
            "label": "WB2",
            "heightMm": 500,
            "source": {
              "object": "o7onr3r0",
              "need": "wb-waste"
            }
          },
          {
            "id": "x73pm22r",
            "kind": "valve",
            "appliance": "wc",
            "x": 719,
            "y": 673,
            "label": "WC1",
            "heightMm": 250,
            "source": {
              "object": "okc87k73",
              "need": "wc-cold"
            }
          },
          {
            "id": "x518ccun",
            "kind": "siphon",
            "appliance": "wc",
            "x": 719,
            "y": 673,
            "label": "WC2",
            "heightMm": 180,
            "source": {
              "object": "okc87k73",
              "need": "wc-waste"
            }
          },
          {
            "id": "xn18aunw",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 585,
            "label": "RA7",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "o442ohra",
              "need": "tow-flow"
            },
            "flowLpm": 0.7
          },
          {
            "id": "xsfp1mil",
            "kind": "valve",
            "appliance": "radiator",
            "x": 813,
            "y": 545,
            "label": "RA8",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "o442ohra",
              "need": "tow-return"
            },
            "flowLpm": 0.7
          },
          {
            "id": "x68u8o77",
            "kind": "valve",
            "appliance": "radiator",
            "x": 405,
            "y": 473,
            "label": "RA9",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oebhdkgv",
              "need": "rad-flow"
            },
            "flowLpm": 0.5
          },
          {
            "id": "xf4h6382",
            "kind": "valve",
            "appliance": "radiator",
            "x": 405,
            "y": 514,
            "label": "RA10",
            "service": "heat",
            "heightMm": 60,
            "source": {
              "object": "oebhdkgv",
              "need": "rad-return"
            },
            "flowLpm": 0.5
          },
          {
            "id": "xsntf3qk",
            "kind": "valve",
            "appliance": "heat-interface",
            "x": 405,
            "y": 465,
            "label": "DH1",
            "service": "heat",
            "heightMm": 0,
            "source": {
              "object": "oowthzin",
              "need": "dh-flow"
            },
            "flowLpm": 8.6
          },
          {
            "id": "xkj1nej7",
            "kind": "valve",
            "appliance": "heat-interface",
            "x": 405,
            "y": 480,
            "label": "DH2",
            "service": "heat",
            "heightMm": 0,
            "source": {
              "object": "oowthzin",
              "need": "dh-return"
            },
            "flowLpm": 8.6
          },
          {
            "id": "xbu1fnyj",
            "kind": "faucet",
            "appliance": "water-heater",
            "x": 585,
            "y": 468,
            "label": "WH1",
            "heightMm": 120,
            "source": {
              "object": "oq9trjvz",
              "need": "wh-cold"
            }
          }
        ],
        "nodes": [
          {
            "id": "naw6tlzi",
            "kind": "exit",
            "service": "waste",
            "x": 760,
            "y": 675
          },
          {
            "id": "nwkua766",
            "kind": "junction",
            "service": "waste",
            "x": 719,
            "y": 688.4
          },
          {
            "id": "nvpzswpp",
            "kind": "junction",
            "service": "waste",
            "x": 813,
            "y": 543.4
          },
          {
            "id": "n4f4kqaz",
            "kind": "junction",
            "service": "waste",
            "x": 745,
            "y": 380.4
          },
          {
            "id": "ne4kvn1n",
            "kind": "junction",
            "service": "waste",
            "x": 757.78,
            "y": 49.06
          },
          {
            "id": "nde76lda",
            "kind": "junction",
            "service": "cold",
            "x": 570.66,
            "y": 445.45
          },
          {
            "id": "npizp5e9",
            "kind": "junction",
            "service": "cold",
            "x": 575.2,
            "y": 453.3
          },
          {
            "id": "njeznfka",
            "kind": "junction",
            "service": "cold",
            "x": 715.52,
            "y": 361.68
          },
          {
            "id": "n5w5xlkj",
            "kind": "junction",
            "service": "cold",
            "x": 640.2,
            "y": 658.3
          },
          {
            "id": "nhbdt2h4",
            "kind": "junction",
            "service": "cold",
            "x": 735.2,
            "y": 350.3
          },
          {
            "id": "nu59xeu6",
            "kind": "junction",
            "service": "cold",
            "x": 621.27,
            "y": 63.77
          },
          {
            "id": "n1kztudp",
            "kind": "junction",
            "service": "hot",
            "x": 594.8,
            "y": 453.3
          },
          {
            "id": "njkjwk0g",
            "kind": "junction",
            "service": "hot",
            "x": 746.88,
            "y": 353.24
          },
          {
            "id": "n9w3xshd",
            "kind": "junction",
            "service": "heat",
            "x": 405,
            "y": 480.4
          },
          {
            "id": "n0xlkeuz",
            "kind": "junction",
            "service": "heat",
            "x": 405,
            "y": 495.4
          },
          {
            "id": "nwwim7x5",
            "kind": "junction",
            "service": "heat",
            "x": 651.11,
            "y": 343.37
          },
          {
            "id": "nbac0ya2",
            "kind": "junction",
            "service": "heat",
            "x": 629.88,
            "y": 433.35
          },
          {
            "id": "nxtyk9c7",
            "kind": "junction",
            "service": "heat",
            "x": 405,
            "y": 495.4
          },
          {
            "id": "nn7xmy68",
            "kind": "junction",
            "service": "heat",
            "x": 405,
            "y": 488.4
          },
          {
            "id": "n8svf6pl",
            "kind": "junction",
            "service": "heat",
            "x": 55.81,
            "y": 518.04
          },
          {
            "id": "n7y4dty0",
            "kind": "junction",
            "service": "heat",
            "x": 170.01,
            "y": 361.39
          }
        ],
        "pipes": [
          {
            "id": "pp879deg2",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "fixture": "x518ccun",
              "service": "waste"
            },
            "b": {
              "node": "nwkua766"
            },
            "route": [
              {
                "k": "w",
                "wall": "wcsatspb",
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
            "id": "pptfvpw4w",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 110,
            "a": {
              "node": "nwkua766"
            },
            "b": {
              "node": "naw6tlzi"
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
            "id": "ppua9q1eg",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "xtpg146v",
              "service": "waste"
            },
            "b": {
              "node": "nwkua766"
            },
            "route": [
              {
                "k": "w",
                "wall": "wcsatspb",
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
            "id": "ppnl9vx39",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xz1a2i6d",
              "service": "waste"
            },
            "b": {
              "node": "nvpzswpp"
            },
            "route": [
              {
                "k": "w",
                "wall": "wn2ptmy2",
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
            "id": "pp1pyty1l",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 75,
            "a": {
              "node": "nvpzswpp"
            },
            "b": {
              "node": "naw6tlzi"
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
            "id": "ppx2hkf4x",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xiwjuy2s",
              "service": "waste"
            },
            "b": {
              "node": "n4f4kqaz"
            },
            "route": [
              {
                "k": "w",
                "wall": "wyme1x5i",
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
            "id": "ppqecxuzh",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 75,
            "a": {
              "node": "n4f4kqaz"
            },
            "b": {
              "node": "nvpzswpp"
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
            "id": "pp7c9cgg7",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 40,
            "a": {
              "fixture": "xij1ozuv",
              "service": "waste"
            },
            "b": {
              "node": "ne4kvn1n"
            },
            "route": [
              {
                "k": "w",
                "wall": "wz1z7w4h",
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
            "id": "ppcz5f7fw",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "node": "ne4kvn1n"
            },
            "b": {
              "node": "n4f4kqaz"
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
            "id": "ppql3f9c6",
            "service": "waste",
            "material": "pvc-waste",
            "dn": 50,
            "a": {
              "fixture": "xpma7prf",
              "service": "waste"
            },
            "b": {
              "node": "ne4kvn1n"
            },
            "route": [
              {
                "k": "w",
                "wall": "wz1z7w4h",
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
            "id": "ppd6suu22",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "xbu1fnyj",
              "service": "cold"
            },
            "b": {
              "node": "npizp5e9"
            },
            "route": [
              {
                "k": "w",
                "wall": "wgn6pq97",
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
            "id": "ppw1s8395",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "nde76lda"
            },
            "b": {
              "marker": "pm41g7lxa"
            },
            "route": [
              {
                "k": "w",
                "wall": "wgn6pq97",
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
            "id": "pp9aqu9bp",
            "service": "cold",
            "material": "pex",
            "dn": 25,
            "a": {
              "fixture": "x2p8i2rh",
              "service": "cold"
            },
            "b": {
              "node": "nhbdt2h4"
            },
            "route": [
              {
                "k": "w",
                "wall": "wyme1x5i",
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
            "id": "ppn0x0ah0",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "npizp5e9"
            },
            "b": {
              "node": "nde76lda"
            },
            "route": [
              {
                "k": "w",
                "wall": "wgn6pq97",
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
            "id": "ppp9xqu6y",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xba46hjx",
              "service": "cold"
            },
            "b": {
              "node": "n5w5xlkj"
            },
            "route": [
              {
                "k": "w",
                "wall": "wcsatspb",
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
            "id": "pp2c49agr",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "njeznfka"
            },
            "b": {
              "node": "nde76lda"
            },
            "route": [
              {
                "k": "w",
                "wall": "wyme1x5i",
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
                "wall": "wgn6pq97",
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
            "id": "ppvafpi0b",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "x6xfy6vr",
              "service": "cold"
            },
            "b": {
              "node": "njeznfka"
            },
            "route": [
              {
                "k": "w",
                "wall": "wn2ptmy2",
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
                "wall": "wyme1x5i",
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
                "wall": "wn2ptmy2",
                "p": [
                  [
                    340,
                    400
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wyme1x5i",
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
            "id": "ppw50hzdv",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "node": "n5w5xlkj"
            },
            "b": {
              "node": "npizp5e9"
            },
            "route": [
              {
                "k": "w",
                "wall": "wcsatspb",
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
                "wall": "wgn6pq97",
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
                "wall": "wcsatspb",
                "p": [
                  [
                    240,
                    0
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wgn6pq97",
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
                "wall": "wgn6pq97",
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
            "id": "ppm572ntx",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "x73pm22r",
              "service": "cold"
            },
            "b": {
              "node": "n5w5xlkj"
            },
            "route": [
              {
                "k": "w",
                "wall": "wcsatspb",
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
            "id": "ppt679xdp",
            "service": "cold",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "nhbdt2h4"
            },
            "b": {
              "node": "njeznfka"
            },
            "route": [
              {
                "k": "w",
                "wall": "wyme1x5i",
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
            "id": "ppjj3lp2e",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xmt3hb1t",
              "service": "cold"
            },
            "b": {
              "node": "nu59xeu6"
            },
            "route": [
              {
                "k": "w",
                "wall": "wz1z7w4h",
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
            "id": "ppy31t8td",
            "service": "cold",
            "material": "pex",
            "dn": 20,
            "a": {
              "node": "nu59xeu6"
            },
            "b": {
              "node": "nhbdt2h4"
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
                "wall": "wyme1x5i",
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
            "id": "ppazl5dky",
            "service": "cold",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xtqu04ug",
              "service": "cold"
            },
            "b": {
              "node": "nu59xeu6"
            },
            "route": [
              {
                "k": "w",
                "wall": "wz1z7w4h",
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
            "id": "pprma9a6t",
            "service": "hot",
            "material": "pex",
            "dn": 20,
            "a": {
              "fixture": "xbu1fnyj",
              "service": "hot"
            },
            "b": {
              "node": "n1kztudp"
            },
            "route": [
              {
                "k": "w",
                "wall": "wgn6pq97",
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
            "id": "pp56gj45m",
            "service": "hot",
            "material": "pex",
            "dn": 25,
            "a": {
              "fixture": "x2p8i2rh",
              "service": "hot"
            },
            "b": {
              "node": "njkjwk0g"
            },
            "route": [
              {
                "k": "w",
                "wall": "wyme1x5i",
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
            "id": "pp9kz3dw4",
            "service": "hot",
            "material": "pex",
            "dn": 25,
            "a": {
              "node": "n1kztudp"
            },
            "b": {
              "marker": "pm41g7lxa"
            },
            "route": [
              {
                "k": "w",
                "wall": "wgn6pq97",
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
            "id": "ppaj81seo",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xba46hjx",
              "service": "hot"
            },
            "b": {
              "node": "n1kztudp"
            },
            "route": [
              {
                "k": "w",
                "wall": "wcsatspb",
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
                "wall": "wgn6pq97",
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
            "id": "ppq9k38u9",
            "service": "hot",
            "material": "pex",
            "dn": 32,
            "a": {
              "node": "njkjwk0g"
            },
            "b": {
              "marker": "pm41g7lxa"
            },
            "route": [
              {
                "k": "w",
                "wall": "wyme1x5i",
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
                "wall": "wgn6pq97",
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
            "id": "ppt1hz0cs",
            "service": "hot",
            "material": "pex",
            "dn": 16,
            "a": {
              "fixture": "xmt3hb1t",
              "service": "hot"
            },
            "b": {
              "node": "njkjwk0g"
            },
            "route": [
              {
                "k": "w",
                "wall": "wz1z7w4h",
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
                "wall": "wn2ptmy2",
                "p": [
                  [
                    0,
                    600
                  ]
                ]
              },
              {
                "k": "w",
                "wall": "wz1z7w4h",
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
                "wall": "wn2ptmy2",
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
                "wall": "wyme1x5i",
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
            "id": "ppd5i2g0a",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "fixture": "xsntf3qk",
              "service": "heat"
            },
            "b": {
              "node": "n9w3xshd"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w2yuqbi0",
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
            "id": "ppqcwnazz",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "n9w3xshd"
            },
            "b": {
              "marker": "pm41g7lxa"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w2yuqbi0",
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
                "wall": "wgn6pq97",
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
            "id": "pppm3wehl",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x68u8o77",
              "service": "heat"
            },
            "b": {
              "node": "nn7xmy68"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w2yuqbi0",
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
            "id": "pp8jbh9np",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "fixture": "xkj1nej7",
              "service": "heat"
            },
            "b": {
              "node": "nxtyk9c7"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w2yuqbi0",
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
            "id": "pp43w4amk",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "n0xlkeuz"
            },
            "b": {
              "marker": "pm41g7lxa"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w2yuqbi0",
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
                "wall": "wgn6pq97",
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
            "id": "ppti6sc84",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xf4h6382",
              "service": "heat"
            },
            "b": {
              "node": "n0xlkeuz"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w2yuqbi0",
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
            "id": "ppasjchq1",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "x4bpgxri",
              "service": "heat"
            },
            "b": {
              "node": "nwwim7x5"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wn2ptmy2",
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
                "wall": "wyme1x5i",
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
            "id": "ppham3w51",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xsfp1mil",
              "service": "heat"
            },
            "b": {
              "node": "nbac0ya2"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wn2ptmy2",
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
            "id": "pp8zwwe6x",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nwwim7x5"
            },
            "b": {
              "marker": "pm41g7lxa"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wyme1x5i",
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
                "wall": "wgn6pq97",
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
            "id": "ppko26o0e",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xn18aunw",
              "service": "heat"
            },
            "b": {
              "node": "nwwim7x5"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wn2ptmy2",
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
                "wall": "wyme1x5i",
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
            "id": "ppp1a7df7",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nbac0ya2"
            },
            "b": {
              "marker": "pm41g7lxa"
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
                "wall": "wgn6pq97",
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
            "id": "ppxdjtg7b",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xuwfkcol",
              "service": "heat"
            },
            "b": {
              "node": "nbac0ya2"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wn2ptmy2",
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
            "id": "pp3wy1fhc",
            "service": "heat",
            "material": "pert",
            "dn": 25,
            "a": {
              "node": "nxtyk9c7"
            },
            "b": {
              "node": "n0xlkeuz"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "w2yuqbi0",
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
            "id": "ppxe3h6q8",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xzvov5ws",
              "service": "heat"
            },
            "b": {
              "node": "n7y4dty0"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wi0vic3n",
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
                "wall": "wyme1x5i",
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
            "id": "pph4cuapg",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "nn7xmy68"
            },
            "b": {
              "node": "n9w3xshd"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "w2yuqbi0",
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
            "id": "ppnwocifb",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xdfd8mav",
              "service": "heat"
            },
            "b": {
              "node": "n8svf6pl"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wi0vic3n",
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
            "id": "ppc3nnypc",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n8svf6pl"
            },
            "b": {
              "node": "nn7xmy68"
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
                "wall": "w2yuqbi0",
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
            "id": "ppjvpmo31",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xqbboeso",
              "service": "heat"
            },
            "b": {
              "node": "n8svf6pl"
            },
            "label": "Supply",
            "route": [
              {
                "k": "w",
                "wall": "wi0vic3n",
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
            "id": "pp82p6u2w",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "node": "n7y4dty0"
            },
            "b": {
              "node": "nxtyk9c7"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wyme1x5i",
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
                "wall": "w2yuqbi0",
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
            "id": "ppqrxmyy6",
            "service": "heat",
            "material": "pert",
            "dn": 16,
            "a": {
              "fixture": "xq173fnx",
              "service": "heat"
            },
            "b": {
              "node": "n7y4dty0"
            },
            "label": "Return",
            "route": [
              {
                "k": "w",
                "wall": "wi0vic3n",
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
                "wall": "wyme1x5i",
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
            "id": "pm41g7lxa",
            "panelId": "wpd4i8oeb",
            "x": 572,
            "y": 410
          }
        ]
      },
      "suggestions": [
        {
          "id": "smxf1bzis0cw7",
          "key": "oblx8n3k:sockets",
          "kind": "power",
          "x": 450,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 2,
          "label": "Sofa 1: socket",
          "note": "beside the sofa",
          "object": "oblx8n3k",
          "need": "sockets",
          "wall": "wz1z7w4h",
          "status": "accepted",
          "made": {
            "point": "pejf7ngr"
          }
        },
        {
          "id": "smxf1bzis1vky",
          "key": "oe1f3ytm:tv-power",
          "kind": "power",
          "x": 150,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1000,
          "count": 3,
          "label": "TV 1: socket",
          "note": "behind the TV",
          "object": "oe1f3ytm",
          "need": "tv-power",
          "wall": "wyme1x5i",
          "status": "accepted",
          "made": {
            "point": "pl65trsf"
          }
        },
        {
          "id": "smxf1bzis22vz",
          "key": "oe1f3ytm:tv-net",
          "kind": "network",
          "x": 165,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1000,
          "count": 1,
          "label": "TV 1: network outlet",
          "note": "TV / media network",
          "object": "oe1f3ytm",
          "need": "tv-net",
          "wall": "wyme1x5i",
          "status": "accepted",
          "made": {
            "point": "piqgdc4k"
          }
        },
        {
          "id": "smxf1bzis3va4",
          "key": "oe1f3ytm:tv-coax",
          "kind": "coax",
          "x": 135,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1000,
          "count": 1,
          "label": "TV 1: tv outlet",
          "note": "aerial",
          "object": "oe1f3ytm",
          "need": "tv-coax",
          "wall": "wyme1x5i",
          "status": "accepted",
          "made": {
            "point": "pc7jtzha"
          }
        },
        {
          "id": "smxf1bzis4rq6",
          "key": "oe1f3ytm:unit-power",
          "kind": "power",
          "x": 90,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 300,
          "count": 1,
          "label": "TV 1: socket",
          "note": "for the media devices in the unit",
          "object": "oe1f3ytm",
          "need": "unit-power",
          "wall": "wyme1x5i",
          "status": "accepted",
          "made": {
            "point": "pf3v7i3t"
          }
        },
        {
          "id": "smxf1bzis5k7p",
          "key": "oy8f0zlb:rad-flow",
          "kind": "heat",
          "x": 27.5,
          "y": 175,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 1: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oy8f0zlb",
          "need": "rad-flow",
          "wall": "wi0vic3n",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xqbboeso"
            ]
          }
        },
        {
          "id": "smxf1bzis6a4r",
          "key": "oy8f0zlb:rad-return",
          "kind": "heat",
          "x": 27.5,
          "y": 265,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 1: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oy8f0zlb",
          "need": "rad-return",
          "wall": "wi0vic3n",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xzvov5ws"
            ]
          }
        },
        {
          "id": "smxf1bzis7xjs",
          "key": "omgms1ff:lamp-power",
          "kind": "power",
          "x": 27.5,
          "y": 330,
          "nx": 1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Floor 1: socket",
          "note": "beside the lamp",
          "object": "omgms1ff",
          "need": "lamp-power",
          "wall": "wi0vic3n",
          "status": "accepted",
          "made": {
            "point": "pw6mrby0"
          }
        },
        {
          "id": "smxf1bzis8kv3",
          "key": "o67z8anl:fridge-power",
          "kind": "power",
          "x": 555,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 400,
          "count": 1,
          "label": "Fridge-freez 1: socket",
          "note": "fridge socket (never switched off)",
          "object": "o67z8anl",
          "need": "fridge-power",
          "wall": "wz1z7w4h",
          "status": "accepted",
          "made": {
            "point": "pzj6wnhz"
          }
        },
        {
          "id": "smxf1bzis9p1k",
          "key": "o2f7ndsj:sink-cold",
          "kind": "cold",
          "x": 618,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 550,
          "count": 1,
          "label": "Kitchen 1: cold water",
          "note": "tap, cold - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "o2f7ndsj",
          "need": "sink-cold",
          "wall": "wz1z7w4h",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xmt3hb1t"
            ]
          }
        },
        {
          "id": "smxf1bzisawcz",
          "key": "o2f7ndsj:sink-hot",
          "kind": "hot",
          "x": 603,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 550,
          "count": 1,
          "label": "Kitchen 1: hot water",
          "note": "tap, hot - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "o2f7ndsj",
          "need": "sink-hot",
          "wall": "wz1z7w4h",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xmt3hb1t"
            ]
          }
        },
        {
          "id": "smxf1bzisbbyy",
          "key": "o2f7ndsj:sink-waste",
          "kind": "waste",
          "x": 610.5,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 450,
          "count": 1,
          "label": "Kitchen 1: waste",
          "note": "trap - fitting: waste socket (push-fit), Ø50",
          "object": "o2f7ndsj",
          "need": "sink-waste",
          "wall": "wz1z7w4h",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xpma7prf"
            ]
          }
        },
        {
          "id": "smxf1bziscgrd",
          "key": "o2f7ndsj:counter-power",
          "kind": "power",
          "x": 604,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 2,
          "label": "Kitchen 1: socket",
          "note": "worktop sockets",
          "object": "o2f7ndsj",
          "need": "counter-power",
          "wall": "wz1z7w4h",
          "status": "accepted",
          "made": {
            "point": "p42eumd0"
          }
        },
        {
          "id": "smxf1bzisdaae",
          "key": "ovsgywnf:dw-power",
          "kind": "power",
          "x": 758,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: socket",
          "note": "beside the dishwasher",
          "object": "ovsgywnf",
          "need": "dw-power",
          "wall": "wz1z7w4h",
          "status": "accepted",
          "made": {
            "point": "p3ocijo7"
          }
        },
        {
          "id": "smxf1bzisec3u",
          "key": "ovsgywnf:dw-cold",
          "kind": "cold",
          "x": 758,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: cold water",
          "note": "water inlet - fitting: wall elbow (female) G 3/4\", Ø16",
          "object": "ovsgywnf",
          "need": "dw-cold",
          "wall": "wz1z7w4h",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xtqu04ug"
            ]
          }
        },
        {
          "id": "smxf1bzisfu9q",
          "key": "ovsgywnf:dw-waste",
          "kind": "waste",
          "x": 758,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 300,
          "count": 1,
          "label": "Dishwasher 1: waste",
          "note": "drain hose connection - fitting: waste spigot for the hose connector, Ø40",
          "object": "ovsgywnf",
          "need": "dw-waste",
          "wall": "wz1z7w4h",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xij1ozuv"
            ]
          }
        },
        {
          "id": "smxf1bzisgjjt",
          "key": "o04u8oqd:hob-power",
          "kind": "power",
          "x": 780,
          "y": 27.5,
          "nx": 0,
          "ny": 1,
          "heightMm": 600,
          "count": 1,
          "label": "Hob 1: socket",
          "note": "cooker connection (three phase hobs: 5 x 2.5 mm²), behind the hob",
          "object": "o04u8oqd",
          "need": "hob-power",
          "wall": "wz1z7w4h",
          "status": "accepted",
          "made": {
            "point": "pctmvuem"
          }
        },
        {
          "id": "smxf1bzishafz",
          "key": "oxm8jobt:table-power",
          "kind": "power",
          "x": 812.5,
          "y": 204.99999999999997,
          "nx": -1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Dining 1: socket",
          "note": "floor or wall point for the table",
          "object": "oxm8jobt",
          "need": "table-power",
          "wall": "wn2ptmy2",
          "status": "accepted",
          "made": {
            "point": "ps0q2n4m"
          }
        },
        {
          "id": "smxf1bzisibcm",
          "key": "ook7tisu:rad-flow",
          "kind": "heat",
          "x": 812.5,
          "y": 226,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 2: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "ook7tisu",
          "need": "rad-flow",
          "wall": "wn2ptmy2",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x4bpgxri"
            ]
          }
        },
        {
          "id": "smxf1bzisjrgq",
          "key": "ook7tisu:rad-return",
          "kind": "heat",
          "x": 812.5,
          "y": 154,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 2: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "ook7tisu",
          "need": "rad-return",
          "wall": "wn2ptmy2",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xuwfkcol"
            ]
          }
        },
        {
          "id": "smxf1bzisk719",
          "key": "ovjmqoaw:pendant-point",
          "kind": "light",
          "x": 700,
          "y": 240,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "Pendant 1: light",
          "note": "ceiling light point",
          "object": "ovjmqoaw",
          "need": "pendant-point",
          "status": "accepted",
          "made": {
            "point": "pn0dbfbj"
          }
        },
        {
          "id": "smxf1bzisl8dn",
          "key": "o7teciuh:sockets",
          "kind": "power",
          "x": 53,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 2,
          "label": "Nightstand 1: socket",
          "note": "bedside sockets",
          "object": "o7teciuh",
          "need": "sockets",
          "wall": "wyme1x5i",
          "status": "accepted",
          "made": {
            "point": "plao5gh7"
          }
        },
        {
          "id": "smxf1bzismyqu",
          "key": "o7teciuh:switch",
          "kind": "switch",
          "x": 53,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Nightstand 1: light switch",
          "note": "light switch within reach of the bed",
          "object": "o7teciuh",
          "need": "switch",
          "wall": "wyme1x5i",
          "status": "accepted",
          "made": {
            "point": "psq3j5gf"
          }
        },
        {
          "id": "smxf1bzisn3fq",
          "key": "o7teciuh:usb",
          "kind": "network",
          "x": 53,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Nightstand 1: network outlet",
          "note": "optional data point for a bedside hub",
          "object": "o7teciuh",
          "need": "usb",
          "wall": "wyme1x5i",
          "status": "accepted",
          "made": {
            "point": "pix3amql"
          }
        },
        {
          "id": "smxf1bzisoi11",
          "key": "o0l9j71b:sockets",
          "kind": "power",
          "x": 258,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 2,
          "label": "Nightstand 2: socket",
          "note": "bedside sockets",
          "object": "o0l9j71b",
          "need": "sockets",
          "wall": "wyme1x5i",
          "status": "accepted",
          "made": {
            "point": "pt12im8f"
          }
        },
        {
          "id": "smxf1bzispucy",
          "key": "o0l9j71b:switch",
          "kind": "switch",
          "x": 258,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Nightstand 2: light switch",
          "note": "light switch within reach of the bed",
          "object": "o0l9j71b",
          "need": "switch",
          "wall": "wyme1x5i",
          "status": "accepted",
          "made": {
            "point": "px3ii39f"
          }
        },
        {
          "id": "smxf1bzisqode",
          "key": "o0l9j71b:usb",
          "kind": "network",
          "x": 258,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Nightstand 2: network outlet",
          "note": "optional data point for a bedside hub",
          "object": "o0l9j71b",
          "need": "usb",
          "wall": "wyme1x5i",
          "status": "accepted",
          "made": {
            "point": "pvlsw4ws"
          }
        },
        {
          "id": "smxf1bzisrbmi",
          "key": "ovxgbrpm:rad-flow",
          "kind": "heat",
          "x": 27.5,
          "y": 505,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 3: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "ovxgbrpm",
          "need": "rad-flow",
          "wall": "wi0vic3n",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xdfd8mav"
            ]
          }
        },
        {
          "id": "smxf1bzissins",
          "key": "ovxgbrpm:rad-return",
          "kind": "heat",
          "x": 27.5,
          "y": 595,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 3: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "ovxgbrpm",
          "need": "rad-return",
          "wall": "wi0vic3n",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xq173fnx"
            ]
          }
        },
        {
          "id": "smxf1bzistjml",
          "key": "o4t516lp:bath-cold",
          "kind": "cold",
          "x": 752.5,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Bath 1: cold water",
          "note": "bath tap, cold - fitting: wall elbow for the mixer eccentrics (female) G 3/4\", Ø20",
          "object": "o4t516lp",
          "need": "bath-cold",
          "wall": "wyme1x5i",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x2p8i2rh"
            ]
          }
        },
        {
          "id": "smxf1bzisu2qc",
          "key": "o4t516lp:bath-hot",
          "kind": "hot",
          "x": 737.5,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 650,
          "count": 1,
          "label": "Bath 1: hot water",
          "note": "bath tap, hot - fitting: wall elbow for the mixer eccentrics (female) G 3/4\", Ø20",
          "object": "o4t516lp",
          "need": "bath-hot",
          "wall": "wyme1x5i",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x2p8i2rh"
            ]
          }
        },
        {
          "id": "smxf1bzisvo16",
          "key": "o4t516lp:bath-waste",
          "kind": "waste",
          "x": 745,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 120,
          "count": 1,
          "label": "Bath 1: waste",
          "note": "waste and overflow - fitting: waste socket (push-fit), Ø50",
          "object": "o4t516lp",
          "need": "bath-waste",
          "wall": "wyme1x5i",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xiwjuy2s"
            ]
          }
        },
        {
          "id": "smxf1bziswngu",
          "key": "ow9e1yca:wm-power",
          "kind": "power",
          "x": 812.5,
          "y": 528,
          "nx": -1,
          "ny": 0,
          "heightMm": 300,
          "count": 1,
          "label": "Washing 1: socket",
          "note": "beside the washing machine",
          "object": "ow9e1yca",
          "need": "wm-power",
          "wall": "wn2ptmy2",
          "status": "accepted",
          "made": {
            "point": "pbgnptgc"
          }
        },
        {
          "id": "smxf1bzisxaxg",
          "key": "ow9e1yca:wm-cold",
          "kind": "cold",
          "x": 812.5,
          "y": 528,
          "nx": -1,
          "ny": 0,
          "heightMm": 600,
          "count": 1,
          "label": "Washing 1: cold water",
          "note": "water inlet tap - fitting: wall elbow (female) G 3/4\", Ø16",
          "object": "ow9e1yca",
          "need": "wm-cold",
          "wall": "wn2ptmy2",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x6xfy6vr"
            ]
          }
        },
        {
          "id": "smxf1bzisydli",
          "key": "ow9e1yca:wm-waste",
          "kind": "waste",
          "x": 812.5,
          "y": 528,
          "nx": -1,
          "ny": 0,
          "heightMm": 600,
          "count": 1,
          "label": "Washing 1: waste",
          "note": "standpipe / drain - fitting: waste spigot for the hose connector, Ø50",
          "object": "ow9e1yca",
          "need": "wm-waste",
          "wall": "wn2ptmy2",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xz1a2i6d"
            ]
          }
        },
        {
          "id": "smxf1bzisz06c",
          "key": "o7onr3r0:wb-cold",
          "kind": "cold",
          "x": 642.5,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 550,
          "count": 1,
          "label": "Wash 1: cold water",
          "note": "basin tap, cold - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "o7onr3r0",
          "need": "wb-cold",
          "wall": "wcsatspb",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xba46hjx"
            ]
          }
        },
        {
          "id": "smxf1bzis10q0j",
          "key": "o7onr3r0:wb-hot",
          "kind": "hot",
          "x": 657.5,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 550,
          "count": 1,
          "label": "Wash 1: hot water",
          "note": "basin tap, hot - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "o7onr3r0",
          "need": "wb-hot",
          "wall": "wcsatspb",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xba46hjx"
            ]
          }
        },
        {
          "id": "smxf1bzis11sip",
          "key": "o7onr3r0:wb-waste",
          "kind": "waste",
          "x": 650,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 500,
          "count": 1,
          "label": "Wash 1: waste",
          "note": "trap - fitting: waste socket (push-fit), Ø40",
          "object": "o7onr3r0",
          "need": "wb-waste",
          "wall": "wcsatspb",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xtpg146v"
            ]
          }
        },
        {
          "id": "smxf1bzis12h0q",
          "key": "o7onr3r0:wb-power",
          "kind": "power",
          "x": 595,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Wash 1: socket",
          "note": "shaver / hair dryer socket (not within 0.6 m of the basin)",
          "object": "o7onr3r0",
          "need": "wb-power",
          "wall": "wcsatspb",
          "status": "accepted",
          "made": {
            "point": "pgf5swkm"
          }
        },
        {
          "id": "smxf1bzis13gr1",
          "key": "o7onr3r0:wb-light",
          "kind": "light",
          "x": 650,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1900,
          "count": 1,
          "label": "Wash 1: light",
          "note": "mirror light",
          "object": "o7onr3r0",
          "need": "wb-light",
          "wall": "wcsatspb",
          "status": "accepted",
          "made": {
            "point": "pa8n0am8"
          }
        },
        {
          "id": "smxf1bzis14ncc",
          "key": "okc87k73:wc-cold",
          "kind": "cold",
          "x": 719,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 250,
          "count": 1,
          "label": "WC 1: cold water",
          "note": "angle valve for the cistern - fitting: wall elbow (female) G 1/2\", Ø16",
          "object": "okc87k73",
          "need": "wc-cold",
          "wall": "wcsatspb",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x73pm22r"
            ]
          }
        },
        {
          "id": "smxf1bzis1540z",
          "key": "okc87k73:wc-waste",
          "kind": "waste",
          "x": 719,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 180,
          "count": 1,
          "label": "WC 1: waste",
          "note": "110 mm outlet to the wall or floor - fitting: waste socket (push-fit), for the wc outlet, Ø110",
          "object": "okc87k73",
          "need": "wc-waste",
          "wall": "wcsatspb",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x518ccun"
            ]
          }
        },
        {
          "id": "smxf1bzis16a3q",
          "key": "o442ohra:tow-flow",
          "kind": "heat",
          "x": 812.5,
          "y": 585,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Towel 1: heating water",
          "note": "towel radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "o442ohra",
          "need": "tow-flow",
          "wall": "wn2ptmy2",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xn18aunw"
            ]
          }
        },
        {
          "id": "smxf1bzis17p1p",
          "key": "o442ohra:tow-return",
          "kind": "heat",
          "x": 812.5,
          "y": 545,
          "nx": -1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Towel 1: heating water",
          "note": "towel radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "o442ohra",
          "need": "tow-return",
          "wall": "wn2ptmy2",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xsfp1mil"
            ]
          }
        },
        {
          "id": "smxf1bzis18pu2",
          "key": "oebhdkgv:rad-flow",
          "kind": "heat",
          "x": 405,
          "y": 473,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 4: heating water",
          "note": "radiator flow - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oebhdkgv",
          "need": "rad-flow",
          "wall": "w2yuqbi0",
          "status": "accepted",
          "made": {
            "fixtures": [
              "x68u8o77"
            ]
          }
        },
        {
          "id": "smxf1bzis19ljb",
          "key": "oebhdkgv:rad-return",
          "kind": "heat",
          "x": 405,
          "y": 514,
          "nx": 1,
          "ny": 0,
          "heightMm": 60,
          "count": 1,
          "label": "Panel 4: heating water",
          "note": "radiator return - fitting: wall elbow for the radiator valve (female) G 1/2\", Ø16",
          "object": "oebhdkgv",
          "need": "rad-return",
          "wall": "w2yuqbi0",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xf4h6382"
            ]
          }
        },
        {
          "id": "smxf1bzis1a25j",
          "key": "oowthzin:dh-power",
          "kind": "power",
          "x": 562.5,
          "y": 475,
          "nx": 0,
          "ny": 0,
          "heightMm": "ceiling",
          "count": 1,
          "label": "District 1: socket",
          "note": "controller and meter supply",
          "object": "oowthzin",
          "need": "dh-power",
          "status": "accepted",
          "made": {
            "point": "pvo6d59s"
          }
        },
        {
          "id": "smxf1bzis1bu28",
          "key": "oowthzin:dh-flow",
          "kind": "heat",
          "x": 405,
          "y": 465,
          "nx": 1,
          "ny": 0,
          "heightMm": 0,
          "count": 1,
          "label": "District 1: heating water",
          "note": "heating flow - fitting: male nipple G 1\", Ø25",
          "object": "oowthzin",
          "need": "dh-flow",
          "wall": "w2yuqbi0",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xsntf3qk"
            ]
          }
        },
        {
          "id": "smxf1bzis1c6sv",
          "key": "oowthzin:dh-return",
          "kind": "heat",
          "x": 405,
          "y": 480,
          "nx": 1,
          "ny": 0,
          "heightMm": 0,
          "count": 1,
          "label": "District 1: heating water",
          "note": "heating return - fitting: male nipple G 1\", Ø25",
          "object": "oowthzin",
          "need": "dh-return",
          "wall": "w2yuqbi0",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xkj1nej7"
            ]
          }
        },
        {
          "id": "smxf1bzis1d6bu",
          "key": "oq9trjvz:wh-cold",
          "kind": "cold",
          "x": 585,
          "y": 460.5,
          "nx": 1,
          "ny": 0,
          "heightMm": 120,
          "count": 1,
          "label": "Water 1: cold water",
          "note": "cold in, with safety group - fitting: male nipple G 3/4\", Ø20",
          "object": "oq9trjvz",
          "need": "wh-cold",
          "wall": "wgn6pq97",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xbu1fnyj"
            ]
          }
        },
        {
          "id": "smxf1bzis1eyow",
          "key": "oq9trjvz:wh-hot",
          "kind": "hot",
          "x": 585,
          "y": 475.5,
          "nx": 1,
          "ny": 0,
          "heightMm": 120,
          "count": 1,
          "label": "Water 1: hot water",
          "note": "hot out - fitting: male nipple G 3/4\", Ø20",
          "object": "oq9trjvz",
          "need": "wh-hot",
          "wall": "wgn6pq97",
          "status": "accepted",
          "made": {
            "fixtures": [
              "xbu1fnyj"
            ]
          }
        },
        {
          "id": "smxf1bzis1f86k",
          "key": "oq9trjvz:wh-power",
          "kind": "power",
          "x": 585,
          "y": 468,
          "nx": 1,
          "ny": 0,
          "heightMm": 400,
          "count": 1,
          "label": "Water 1: socket",
          "note": "heater supply",
          "object": "oq9trjvz",
          "need": "wh-power",
          "wall": "wgn6pq97",
          "status": "accepted",
          "made": {
            "point": "p9fqgp6u"
          }
        },
        {
          "id": "smxf1bzis1g9b4",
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
            "point": "pprbt1n0"
          }
        },
        {
          "id": "smxf1bzis1huzj",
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
            "point": "p6eimw6a"
          }
        },
        {
          "id": "smxf1bzis1iuyg",
          "key": "room:r20,20|20,360|400,360|500,20|500,360:switch:o3s1wig8",
          "kind": "switch",
          "x": 395,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Living room: light switch",
          "note": "at the door, on the latch side",
          "wall": "wyme1x5i",
          "status": "accepted",
          "made": {
            "point": "p4j5vtby"
          }
        },
        {
          "id": "smxf1bzis1jcxu",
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
          "wall": "wz1z7w4h",
          "status": "accepted",
          "made": {
            "point": "pw0c2d3q"
          }
        },
        {
          "id": "smxf1bzis1k9di",
          "key": "room:r500,20|500,360|580,360|820,20|820,360:switch:o6n1v8en",
          "kind": "switch",
          "x": 595,
          "y": 355,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Kitchen: light switch",
          "note": "at the door, on the latch side",
          "wall": "wyme1x5i",
          "status": "accepted",
          "made": {
            "point": "pwfi6awm"
          }
        },
        {
          "id": "smxf1bzis1lhn9",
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
          "wall": "wn2ptmy2",
          "status": "accepted",
          "made": {
            "point": "pbp1xycm"
          }
        },
        {
          "id": "smxf1bzis1m8ot",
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
            "point": "ps82ni2l"
          }
        },
        {
          "id": "smxf1bzis1nli6",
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
            "point": "piy19nsl"
          }
        },
        {
          "id": "smxf1bzis1o31v",
          "key": "room:r20,360|20,680|400,360|400,680:switch:oqyjpvd6",
          "kind": "switch",
          "x": 395,
          "y": 625,
          "nx": -1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Bedroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "w2yuqbi0",
          "status": "accepted",
          "made": {
            "point": "pw6p6qiq"
          }
        },
        {
          "id": "smxf1bzis1pvd7",
          "key": "room:r20,360|20,680|400,360|400,680:switch:o3s1wig8",
          "kind": "switch",
          "x": 395,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Bedroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "wyme1x5i",
          "status": "accepted",
          "made": {
            "point": "prkcatan"
          }
        },
        {
          "id": "smxf1bzis1qxbu",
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
          "wall": "wcsatspb",
          "status": "accepted",
          "made": {
            "point": "pci6nc8b"
          }
        },
        {
          "id": "smxf1bzis1rwd9",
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
          "wall": "wi0vic3n",
          "status": "accepted",
          "made": {
            "point": "ppi6g5ih"
          }
        },
        {
          "id": "smxf1bzis1shm6",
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
            "point": "px3iaz5s"
          }
        },
        {
          "id": "smxf1bzis1tlyc",
          "key": "room:r400,360|400,680|500,360|580,360|580,680:switch:oawj3e05",
          "kind": "switch",
          "x": 550,
          "y": 672.5,
          "nx": 0,
          "ny": -1,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "wcsatspb",
          "status": "accepted",
          "made": {
            "point": "p7mh6lzz"
          }
        },
        {
          "id": "smxf1bzis1u5tc",
          "key": "room:r400,360|400,680|500,360|580,360|580,680:switch:oqyjpvd6",
          "kind": "switch",
          "x": 405,
          "y": 625,
          "nx": 1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "w2yuqbi0",
          "status": "accepted",
          "made": {
            "point": "pg8l4hjs"
          }
        },
        {
          "id": "smxf1bzis1vq03",
          "key": "room:r400,360|400,680|500,360|580,360|580,680:switch:owcec4xk",
          "kind": "switch",
          "x": 575,
          "y": 520,
          "nx": -1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Hall: light switch",
          "note": "at the door, on the latch side",
          "wall": "wgn6pq97",
          "status": "accepted",
          "made": {
            "point": "pab6w6uv"
          }
        },
        {
          "id": "smxf1bzis1w5k5",
          "key": "room:r580,360|580,680|820,360|820,680:switch:owcec4xk",
          "kind": "switch",
          "x": 585,
          "y": 520,
          "nx": 1,
          "ny": 0,
          "heightMm": 1100,
          "count": 1,
          "label": "Bathroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "wgn6pq97",
          "status": "accepted",
          "made": {
            "point": "pa7ybdba"
          }
        },
        {
          "id": "smxf1bzis1xb2a",
          "key": "room:r580,360|580,680|820,360|820,680:switch:o6n1v8en",
          "kind": "switch",
          "x": 595,
          "y": 365,
          "nx": 0,
          "ny": 1,
          "heightMm": 1100,
          "count": 1,
          "label": "Bathroom: light switch",
          "note": "at the door, on the latch side",
          "wall": "wyme1x5i",
          "status": "accepted",
          "made": {
            "point": "ptwtkrof"
          }
        }
      ]
    }
  ],
  "plumbingPanels": [
    {
      "id": "wpd4i8oeb",
      "name": "Water panel",
      "code": "WP1",
      "floor": "3rd floor",
      "room": "Hall",
      "devices": [
        {
          "id": "d1zxunes",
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
            "pipe": "ppw1s8395"
          },
          "rot": 180
        },
        {
          "id": "d4x9s8gw",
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
            "pipe": "pp9kz3dw4"
          },
          "rot": 180
        },
        {
          "id": "dqx0w133",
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
            "pipe": "ppq9k38u9"
          },
          "rot": 180
        },
        {
          "id": "drdgtcs1",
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
            "pipe": "ppqcwnazz"
          },
          "rot": 180
        },
        {
          "id": "dtud5kax",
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
            "pipe": "pp43w4amk"
          },
          "rot": 180
        },
        {
          "id": "d6s9689q",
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
            "pipe": "pp8zwwe6x"
          },
          "rot": 180
        },
        {
          "id": "dg1ama4i",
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
            "pipe": "ppp1a7df7"
          },
          "rot": 180
        },
        {
          "id": "dgirog7f",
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
          "id": "dk38jvu8",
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
          "id": "d8msevbc",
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
          "id": "d6xs2ca4",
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
          "id": "dy39d93v",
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
          "id": "ducehcqs",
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
          "id": "d1m11ir9",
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
          "id": "dwjstxjn",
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
          "id": "dpnx47u4",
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
          "id": "dl6gvckm",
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
          "id": "dc9glrt9",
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
          "id": "dono1zc0",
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
          "id": "djjms8ay",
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
          "id": "d55ly2ii",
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
          "id": "di22sfga",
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
          "id": "dik6mof6",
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
          "id": "d1mq9mlz",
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
          "id": "ddbvtfdc",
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
          "id": "dmhbpwwn",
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
          "id": "dj8wcw0f",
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
          "id": "d6ht1rcz",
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
          "id": "dgfarq3e",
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
          "id": "dybbiynj",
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
          "id": "datp9pal",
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
          "id": "dr88v0lt",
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
          "id": "d4s8dp4s",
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
          "id": "d1x43i2z",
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
          "id": "d1hc7n17",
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
          "id": "dxusl6nv",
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
          "id": "wqeuxr98s",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d8msevbc",
            "port": "a"
          },
          "to": {
            "device": "dk38jvu8",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqkrapfhb",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d8msevbc",
            "port": "b"
          },
          "to": {
            "device": "d6xs2ca4",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wq9g5xtyh",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dy39d93v",
            "port": "a"
          },
          "to": {
            "device": "d6xs2ca4",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqd7e9qrr",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "ducehcqs",
            "port": "a"
          },
          "to": {
            "device": "dy39d93v",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqv428oau",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d1m11ir9",
            "port": "a"
          },
          "to": {
            "device": "ducehcqs",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqbdptleg",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d1m11ir9",
            "port": "b"
          },
          "to": {
            "device": "dwjstxjn",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wqynns23n",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dpnx47u4",
            "port": "a"
          },
          "to": {
            "device": "dwjstxjn",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqyjejdj9",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dpnx47u4",
            "port": "b"
          },
          "to": {
            "device": "dl6gvckm",
            "port": "a"
          },
          "rigid": true
        },
        {
          "id": "wq5rppx6g",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dc9glrt9",
            "port": "a"
          },
          "to": {
            "device": "dl6gvckm",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq46uo9qh",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dc9glrt9",
            "port": "b"
          },
          "to": {
            "device": "dono1zc0",
            "port": "in"
          },
          "rigid": true
        },
        {
          "id": "wq63kzzh8",
          "service": "cold",
          "material": "copper",
          "dn": 35,
          "from": {
            "device": "dgirog7f",
            "port": "out"
          },
          "to": {
            "device": "ddbvtfdc",
            "port": "a"
          }
        },
        {
          "id": "wq945h7r7",
          "service": "cold",
          "material": "pex-al",
          "dn": 25,
          "from": {
            "device": "dmhbpwwn",
            "port": "a"
          },
          "to": {
            "device": "d1zxunes",
            "port": "p"
          }
        },
        {
          "id": "wqr3goirc",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d55ly2ii",
            "port": "in"
          },
          "to": {
            "device": "djjms8ay",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqddbmige",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "dj8wcw0f",
            "port": "a"
          },
          "to": {
            "device": "d4x9s8gw",
            "port": "p"
          }
        },
        {
          "id": "wq42j38f1",
          "service": "hot",
          "material": "copper",
          "dn": 22,
          "from": {
            "device": "d6ht1rcz",
            "port": "a"
          },
          "to": {
            "device": "dqx0w133",
            "port": "p"
          }
        },
        {
          "id": "wqw301mb2",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dgfarq3e",
            "port": "a"
          },
          "to": {
            "device": "dybbiynj",
            "port": "a"
          }
        },
        {
          "id": "wqcuod0cy",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "datp9pal",
            "port": "a"
          },
          "to": {
            "device": "dr88v0lt",
            "port": "a"
          }
        },
        {
          "id": "wqqicy5iz",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d4s8dp4s",
            "port": "a"
          },
          "to": {
            "device": "drdgtcs1",
            "port": "p"
          }
        },
        {
          "id": "wq1tn43z3",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d1x43i2z",
            "port": "a"
          },
          "to": {
            "device": "d6s9689q",
            "port": "p"
          }
        },
        {
          "id": "wqwg8li4m",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "d1hc7n17",
            "port": "a"
          },
          "to": {
            "device": "dtud5kax",
            "port": "p"
          }
        },
        {
          "id": "wq1m97yrp",
          "service": "heat",
          "material": "pert",
          "dn": 20,
          "from": {
            "device": "dxusl6nv",
            "port": "a"
          },
          "to": {
            "device": "dg1ama4i",
            "port": "p"
          }
        },
        {
          "id": "wqhs92rb3",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dk38jvu8",
            "port": "a"
          },
          "to": {
            "device": "ddbvtfdc",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqgfi31tl",
          "service": "cold",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dono1zc0",
            "port": "o1"
          },
          "to": {
            "device": "dmhbpwwn",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqppmkn4k",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d55ly2ii",
            "port": "o1"
          },
          "to": {
            "device": "dj8wcw0f",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqltqx7zc",
          "service": "hot",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d55ly2ii",
            "port": "o2"
          },
          "to": {
            "device": "d6ht1rcz",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqlqssht1",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d1mq9mlz",
            "port": "flow"
          },
          "to": {
            "device": "dgfarq3e",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqk2snrrd",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "di22sfga",
            "port": "in"
          },
          "to": {
            "device": "dybbiynj",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq4fhwrks",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "d1mq9mlz",
            "port": "return"
          },
          "to": {
            "device": "datp9pal",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq7tdylb2",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dik6mof6",
            "port": "in"
          },
          "to": {
            "device": "dr88v0lt",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqu4z5q4f",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "di22sfga",
            "port": "o1"
          },
          "to": {
            "device": "d4s8dp4s",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wqgj3pq6t",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "di22sfga",
            "port": "o2"
          },
          "to": {
            "device": "d1x43i2z",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq2fu8p1r",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dik6mof6",
            "port": "o1"
          },
          "to": {
            "device": "d1hc7n17",
            "port": "b"
          },
          "rigid": true
        },
        {
          "id": "wq453nzxb",
          "service": "heat",
          "material": "pex",
          "dn": 16,
          "from": {
            "device": "dik6mof6",
            "port": "o2"
          },
          "to": {
            "device": "dxusl6nv",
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
