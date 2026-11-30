{
  "format": "electrocraft",
  "version": 1,
  "name": "Relay with indicator light",
  "author": "",
  "revision": "A",
  "created": "2026-11-19T17:12:03.951Z",
  "modified": "2026-11-30T17:56:15.504Z",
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
      "id": "prcqxfrr",
      "name": "Control relay",
      "floor": "Ground floor",
      "room": "",
      "code": "K1",
      "rails": [
        {
          "id": "r0",
          "modules": 14
        }
      ],
      "items": [
        {
          "id": "isszj1ov",
          "defId": "supply",
          "x": 40,
          "y": -240,
          "poleConfig": "1P",
          "params": {
            "phases": 1,
            "In": 32,
            "Un": 230,
            "feeder": "5x10 mm²"
          },
          "on": true,
          "description": "Supply",
          "manufacturer": "",
          "model": ""
        },
        {
          "id": "i7qm8sdy",
          "defId": "switch",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 16,
            "Un": 230
          },
          "on": true,
          "description": "Coil switch",
          "manufacturer": "",
          "model": "",
          "railId": "r0",
          "slot": 1
        },
        {
          "id": "i3br69ro",
          "defId": "mod-zduziny",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 10,
            "Un": 230
          },
          "on": true,
          "description": "Control relay (changeover)",
          "manufacturer": "",
          "model": "",
          "railId": "r0",
          "slot": 5
        },
        {
          "id": "in946ouh",
          "defId": "load",
          "x": 40,
          "y": 480,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 100,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lamp",
          "manufacturer": "",
          "model": ""
        }
      ],
      "wires": [
        {
          "id": "wktcdjdm",
          "from": {
            "item": "isszj1ov",
            "terminal": "L1"
          },
          "to": {
            "item": "i7qm8sdy",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w60pmeor",
          "from": {
            "item": "i7qm8sdy",
            "terminal": "B0"
          },
          "to": {
            "item": "i3br69ro",
            "terminal": "T0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wmegonv8",
          "from": {
            "item": "isszj1ov",
            "terminal": "N"
          },
          "to": {
            "item": "i3br69ro",
            "terminal": "B0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w7btrlcv",
          "from": {
            "item": "isszj1ov",
            "terminal": "L1"
          },
          "to": {
            "item": "i3br69ro",
            "terminal": "T0_1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "w121uxow",
          "from": {
            "item": "i3br69ro",
            "terminal": "B0_1"
          },
          "to": {
            "item": "in946ouh",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wfd8sk5y",
          "from": {
            "item": "isszj1ov",
            "terminal": "N"
          },
          "to": {
            "item": "in946ouh",
            "terminal": "N"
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
      "id": "p7serqwy",
      "name": "Impulse relay",
      "floor": "Ground floor",
      "room": "",
      "code": "K2",
      "rails": [
        {
          "id": "r1",
          "modules": 14
        }
      ],
      "items": [
        {
          "id": "iskjcfth",
          "defId": "supply",
          "x": 40,
          "y": -240,
          "poleConfig": "1P",
          "params": {
            "phases": 1,
            "In": 32,
            "Un": 230,
            "feeder": "5x10 mm²"
          },
          "on": true,
          "description": "Supply",
          "manufacturer": "",
          "model": ""
        },
        {
          "id": "iam9rxpa",
          "defId": "switch",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 16,
            "Un": 230
          },
          "on": false,
          "description": "Pulse switch",
          "manufacturer": "",
          "model": "",
          "railId": "r1",
          "slot": 1
        },
        {
          "id": "iikh54lf",
          "defId": "mod-hsqbsa7",
          "x": 0,
          "y": 0,
          "poleConfig": "1P",
          "params": {
            "In": 10,
            "Un": 230
          },
          "on": true,
          "description": "Impulse relay",
          "manufacturer": "",
          "model": "",
          "railId": "r1",
          "slot": 5
        },
        {
          "id": "i61xnde1",
          "defId": "load",
          "x": 40,
          "y": 480,
          "poleConfig": "1P",
          "params": {
            "kind": "lamp",
            "phases": 1,
            "P": 100,
            "cosphi": 1,
            "U": 0
          },
          "on": true,
          "description": "Lamp",
          "manufacturer": "",
          "model": ""
        }
      ],
      "wires": [
        {
          "id": "wcf8wo11",
          "from": {
            "item": "iskjcfth",
            "terminal": "L1"
          },
          "to": {
            "item": "iam9rxpa",
            "terminal": "T0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wkra3gbm",
          "from": {
            "item": "iam9rxpa",
            "terminal": "B0"
          },
          "to": {
            "item": "iikh54lf",
            "terminal": "T0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wg0rxh8n",
          "from": {
            "item": "iskjcfth",
            "terminal": "N"
          },
          "to": {
            "item": "iikh54lf",
            "terminal": "B0_0"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "we6vf8yu",
          "from": {
            "item": "iskjcfth",
            "terminal": "L1"
          },
          "to": {
            "item": "iikh54lf",
            "terminal": "T0_1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wdtslwj4",
          "from": {
            "item": "iikh54lf",
            "terminal": "B0_1"
          },
          "to": {
            "item": "i61xnde1",
            "terminal": "L1"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        },
        {
          "id": "wyavdtbv",
          "from": {
            "item": "iskjcfth",
            "terminal": "N"
          },
          "to": {
            "item": "i61xnde1",
            "terminal": "N"
          },
          "color": "auto",
          "nodes": null,
          "section": 2.5
        }
      ],
      "notes": "",
      "region": "eu",
      "usPhases": 2
    }
  ],
  "modules": [
    {
      "id": "mod-zduziny",
      "name": "Control relay (indicator)",
      "description": "Coil A1/A2 operates one changeover contact. The lamp on the face lights while the coil is energised.",
      "designation": "K",
      "device": {
        "category": "custom",
        "role": "module",
        "icon": "module",
        "mount": "din",
        "poleMode": "none",
        "params": [
          {
            "key": "In",
            "label": "Rated current",
            "type": "number",
            "default": 10,
            "unit": "A",
            "min": 0,
            "max": 1000,
            "step": 1,
            "group": "rating"
          },
          {
            "key": "Un",
            "label": "Rated voltage",
            "type": "number",
            "default": 230,
            "unit": "V",
            "min": 0,
            "max": 1500,
            "step": 1,
            "group": "rating"
          }
        ],
        "art": {
          "tile": {
            "w": 36,
            "h": 90
          },
          "configs": {
            "default": {
              "w": 36,
              "h": 90,
              "d": 65,
              "left": {
                "points": [
                  {
                    "x": 0,
                    "y": 0
                  },
                  {
                    "x": 43,
                    "y": 0
                  },
                  {
                    "x": 43,
                    "y": 22.5
                  },
                  {
                    "x": 63.8,
                    "y": 22.5,
                    "arc": -1
                  },
                  {
                    "x": 65,
                    "y": 23.7
                  },
                  {
                    "x": 65,
                    "y": 66.3,
                    "arc": -1
                  },
                  {
                    "x": 63.8,
                    "y": 67.5
                  },
                  {
                    "x": 43,
                    "y": 67.5
                  },
                  {
                    "x": 43,
                    "y": 90
                  },
                  {
                    "x": 0,
                    "y": 90
                  },
                  {
                    "x": 0,
                    "y": 62.5
                  },
                  {
                    "x": 7.5,
                    "y": 62.5
                  },
                  {
                    "x": 7.5,
                    "y": 27.5
                  },
                  {
                    "x": 0,
                    "y": 27.5
                  }
                ]
              },
              "top": {
                "points": [
                  {
                    "x": 0,
                    "y": 0
                  },
                  {
                    "x": 36,
                    "y": 0
                  },
                  {
                    "x": 36,
                    "y": 65
                  },
                  {
                    "x": 0,
                    "y": 65
                  }
                ]
              },
              "front": {
                "points": [
                  {
                    "x": 1.6,
                    "y": 0
                  },
                  {
                    "x": 34.4,
                    "y": 0,
                    "arc": -1
                  },
                  {
                    "x": 36,
                    "y": 1.6
                  },
                  {
                    "x": 36,
                    "y": 88.4,
                    "arc": -1
                  },
                  {
                    "x": 34.4,
                    "y": 90
                  },
                  {
                    "x": 1.6,
                    "y": 90,
                    "arc": -1
                  },
                  {
                    "x": 0,
                    "y": 88.4
                  },
                  {
                    "x": 0,
                    "y": 1.6,
                    "arc": -1
                  }
                ]
              }
            }
          },
          "faces": {
            "front": {
              "fill": "#e6eaef",
              "stroke": "#69747f",
              "strokeWidth": 0.6,
              "shapes": [
                {
                  "id": "s1",
                  "name": "Text",
                  "kind": "text",
                  "x": 18,
                  "y": 30,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "#1f2630",
                  "stroke": "none",
                  "strokeWidth": 0.6,
                  "opacity": 1,
                  "text": "K",
                  "fontSize": 8,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "s2",
                  "name": "Circle",
                  "kind": "circle",
                  "x": 18,
                  "y": 46,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 3,
                  "fill": "#7a8794",
                  "stroke": "#14631f",
                  "strokeWidth": 0.3,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "!in-kcoil",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "s3",
                  "name": "Circle",
                  "kind": "circle",
                  "x": 18,
                  "y": 46,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 3,
                  "fill": "#2fbf4f",
                  "stroke": "#14631f",
                  "strokeWidth": 0.3,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "in-kcoil",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "s4",
                  "name": "Terminal",
                  "kind": "terminal",
                  "x": 9,
                  "y": 6,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 3,
                  "fill": "#9aa4af",
                  "stroke": "#4c5560",
                  "strokeWidth": 0.5,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0,
                  "terminal": {
                    "name": "T0_0",
                    "dir": "up",
                    "label": "A1",
                    "net": ""
                  }
                },
                {
                  "id": "s5",
                  "name": "Text",
                  "kind": "text",
                  "x": 9,
                  "y": 11.9,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "#2a3138",
                  "stroke": "none",
                  "strokeWidth": 0.6,
                  "opacity": 1,
                  "text": "A1",
                  "fontSize": 2.5,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "s6",
                  "name": "Terminal",
                  "kind": "terminal",
                  "x": 27,
                  "y": 6,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 3,
                  "fill": "#9aa4af",
                  "stroke": "#4c5560",
                  "strokeWidth": 0.5,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0,
                  "terminal": {
                    "name": "T0_1",
                    "dir": "up",
                    "label": "11",
                    "net": ""
                  }
                },
                {
                  "id": "s7",
                  "name": "Text",
                  "kind": "text",
                  "x": 27,
                  "y": 11.9,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "#2a3138",
                  "stroke": "none",
                  "strokeWidth": 0.6,
                  "opacity": 1,
                  "text": "11",
                  "fontSize": 2.5,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "s8",
                  "name": "Terminal",
                  "kind": "terminal",
                  "x": 6,
                  "y": 84,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 3,
                  "fill": "#9aa4af",
                  "stroke": "#4c5560",
                  "strokeWidth": 0.5,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0,
                  "terminal": {
                    "name": "B0_0",
                    "dir": "down",
                    "label": "A2",
                    "net": ""
                  }
                },
                {
                  "id": "s9",
                  "name": "Text",
                  "kind": "text",
                  "x": 6,
                  "y": 79.9,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "#2a3138",
                  "stroke": "none",
                  "strokeWidth": 0.6,
                  "opacity": 1,
                  "text": "A2",
                  "fontSize": 2.5,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "s10",
                  "name": "Terminal",
                  "kind": "terminal",
                  "x": 18,
                  "y": 84,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 3,
                  "fill": "#9aa4af",
                  "stroke": "#4c5560",
                  "strokeWidth": 0.5,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0,
                  "terminal": {
                    "name": "B0_1",
                    "dir": "down",
                    "label": "14",
                    "net": ""
                  }
                },
                {
                  "id": "s11",
                  "name": "Text",
                  "kind": "text",
                  "x": 18,
                  "y": 79.9,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "#2a3138",
                  "stroke": "none",
                  "strokeWidth": 0.6,
                  "opacity": 1,
                  "text": "14",
                  "fontSize": 2.5,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "s12",
                  "name": "Terminal",
                  "kind": "terminal",
                  "x": 30,
                  "y": 84,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 3,
                  "fill": "#9aa4af",
                  "stroke": "#4c5560",
                  "strokeWidth": 0.5,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0,
                  "terminal": {
                    "name": "B0_2",
                    "dir": "down",
                    "label": "12",
                    "net": ""
                  }
                },
                {
                  "id": "s13",
                  "name": "Text",
                  "kind": "text",
                  "x": 30,
                  "y": 79.9,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "#2a3138",
                  "stroke": "none",
                  "strokeWidth": 0.6,
                  "opacity": 1,
                  "text": "12",
                  "fontSize": 2.5,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                }
              ]
            },
            "back": {
              "fill": "#e6eaef",
              "stroke": "#b8bbbf",
              "strokeWidth": 0.3,
              "shapes": [
                {
                  "id": "t1",
                  "name": "Rect",
                  "kind": "rect",
                  "x": 0,
                  "y": 27.5,
                  "w": 36,
                  "points": [],
                  "h": 35,
                  "r": 0,
                  "fill": "#b3b7ba",
                  "stroke": "none",
                  "strokeWidth": 0,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "pole",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "t2",
                  "name": "Rect",
                  "kind": "rect",
                  "x": 6.4799999999999995,
                  "y": 77,
                  "w": 23.04,
                  "points": [],
                  "h": 8,
                  "r": 1,
                  "fill": "#9ca3af",
                  "stroke": "none",
                  "strokeWidth": 0,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "pole",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "t3",
                  "name": "Line",
                  "kind": "line",
                  "x": 0,
                  "y": 27.5,
                  "w": 36,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "none",
                  "stroke": "#68696c",
                  "strokeWidth": 0.35,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "pole",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "t4",
                  "name": "Line",
                  "kind": "line",
                  "x": 0,
                  "y": 62.5,
                  "w": 36,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "none",
                  "stroke": "#68696c",
                  "strokeWidth": 0.35,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "pole",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                }
              ]
            },
            "left": {
              "fill": "#e6eaef",
              "stroke": "#b8bbbf",
              "strokeWidth": 0.3,
              "shapes": [
                {
                  "id": "t5",
                  "name": "Line",
                  "kind": "line",
                  "x": 43,
                  "y": 22.5,
                  "w": 0,
                  "points": [],
                  "h": 45,
                  "r": 0,
                  "fill": "none",
                  "stroke": "#b3b7ba",
                  "strokeWidth": 0.35,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "t6",
                  "name": "Line",
                  "kind": "line",
                  "x": 43,
                  "y": 22.5,
                  "w": 22,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "none",
                  "stroke": "#b3b7ba",
                  "strokeWidth": 0.35,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "t7",
                  "name": "Line",
                  "kind": "line",
                  "x": 43,
                  "y": 67.5,
                  "w": 22,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "none",
                  "stroke": "#b3b7ba",
                  "strokeWidth": 0.35,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                }
              ]
            },
            "right": {
              "fill": "#e6eaef",
              "stroke": "#b8bbbf",
              "strokeWidth": 0.3,
              "shapes": [
                {
                  "id": "rt5",
                  "name": "Line",
                  "kind": "line",
                  "x": 22,
                  "y": 22.5,
                  "w": 0,
                  "points": [],
                  "h": 45,
                  "r": 0,
                  "fill": "none",
                  "stroke": "#b3b7ba",
                  "strokeWidth": 0.35,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "rt6",
                  "name": "Line",
                  "kind": "line",
                  "x": 22,
                  "y": 22.5,
                  "w": -22,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "none",
                  "stroke": "#b3b7ba",
                  "strokeWidth": 0.35,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "rt7",
                  "name": "Line",
                  "kind": "line",
                  "x": 22,
                  "y": 67.5,
                  "w": -22,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "none",
                  "stroke": "#b3b7ba",
                  "strokeWidth": 0.35,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                }
              ]
            },
            "top": {
              "fill": "#e6eaef",
              "stroke": "#b8bbbf",
              "strokeWidth": 0.3,
              "shapes": [
                {
                  "id": "t8",
                  "name": "Circle",
                  "kind": "circle",
                  "x": 18,
                  "y": 41.349999999999994,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 2.7,
                  "fill": "#68696c",
                  "stroke": "none",
                  "strokeWidth": 0,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "pole",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "t9",
                  "name": "Line",
                  "kind": "line",
                  "x": 16.11,
                  "y": 41.349999999999994,
                  "w": 3.780000000000001,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "none",
                  "stroke": "#ffffff",
                  "strokeWidth": 0.5,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "pole",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                }
              ]
            },
            "bottom": {
              "fill": "#e6eaef",
              "stroke": "#b8bbbf",
              "strokeWidth": 0.3,
              "shapes": [
                {
                  "id": "t10",
                  "name": "Circle",
                  "kind": "circle",
                  "x": 18,
                  "y": 23.650000000000002,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 2.7,
                  "fill": "#68696c",
                  "stroke": "none",
                  "strokeWidth": 0,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "pole",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "t11",
                  "name": "Line",
                  "kind": "line",
                  "x": 16.11,
                  "y": 23.650000000000002,
                  "w": 3.780000000000001,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "none",
                  "stroke": "#ffffff",
                  "strokeWidth": 0.5,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "pole",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                }
              ]
            }
          }
        },
        "summary": "{In}A",
        "module": {
          "groups": [],
          "switches": [
            {
              "id": "kcont",
              "name": "K",
              "no": [
                "T0_1",
                "B0_1"
              ],
              "nc": [
                "T0_1",
                "B0_2"
              ]
            }
          ],
          "inputs": [
            {
              "id": "kcoil",
              "name": "COIL",
              "terminal": "T0_0",
              "ref": "B0_0",
              "mode": "momentary",
              "targets": [
                "kcont"
              ]
            }
          ]
        }
      }
    },
    {
      "id": "mod-hsqbsa7",
      "name": "Impulse relay",
      "description": "Each pulse on A1/A2 toggles the contact 11-14 (latching)",
      "designation": "K",
      "device": {
        "category": "custom",
        "role": "module",
        "icon": "module",
        "mount": "din",
        "poleMode": "none",
        "params": [
          {
            "key": "In",
            "label": "Rated current",
            "type": "number",
            "default": 10,
            "unit": "A",
            "min": 0,
            "max": 1000,
            "step": 1,
            "group": "rating"
          },
          {
            "key": "Un",
            "label": "Rated voltage",
            "type": "number",
            "default": 230,
            "unit": "V",
            "min": 0,
            "max": 1500,
            "step": 1,
            "group": "rating"
          }
        ],
        "art": {
          "tile": {
            "w": 36,
            "h": 90
          },
          "configs": {
            "default": {
              "w": 36,
              "h": 90,
              "d": 65,
              "left": {
                "points": [
                  {
                    "x": 0,
                    "y": 0
                  },
                  {
                    "x": 43,
                    "y": 0
                  },
                  {
                    "x": 43,
                    "y": 22.5
                  },
                  {
                    "x": 63.8,
                    "y": 22.5,
                    "arc": -1
                  },
                  {
                    "x": 65,
                    "y": 23.7
                  },
                  {
                    "x": 65,
                    "y": 66.3,
                    "arc": -1
                  },
                  {
                    "x": 63.8,
                    "y": 67.5
                  },
                  {
                    "x": 43,
                    "y": 67.5
                  },
                  {
                    "x": 43,
                    "y": 90
                  },
                  {
                    "x": 0,
                    "y": 90
                  },
                  {
                    "x": 0,
                    "y": 62.5
                  },
                  {
                    "x": 7.5,
                    "y": 62.5
                  },
                  {
                    "x": 7.5,
                    "y": 27.5
                  },
                  {
                    "x": 0,
                    "y": 27.5
                  }
                ]
              },
              "top": {
                "points": [
                  {
                    "x": 0,
                    "y": 0
                  },
                  {
                    "x": 36,
                    "y": 0
                  },
                  {
                    "x": 36,
                    "y": 65
                  },
                  {
                    "x": 0,
                    "y": 65
                  }
                ]
              },
              "front": {
                "points": [
                  {
                    "x": 1.6,
                    "y": 0
                  },
                  {
                    "x": 34.4,
                    "y": 0,
                    "arc": -1
                  },
                  {
                    "x": 36,
                    "y": 1.6
                  },
                  {
                    "x": 36,
                    "y": 88.4,
                    "arc": -1
                  },
                  {
                    "x": 34.4,
                    "y": 90
                  },
                  {
                    "x": 1.6,
                    "y": 90,
                    "arc": -1
                  },
                  {
                    "x": 0,
                    "y": 88.4
                  },
                  {
                    "x": 0,
                    "y": 1.6,
                    "arc": -1
                  }
                ]
              }
            }
          },
          "faces": {
            "front": {
              "fill": "#e6eaef",
              "stroke": "#69747f",
              "strokeWidth": 0.6,
              "shapes": [
                {
                  "id": "s1",
                  "name": "Text",
                  "kind": "text",
                  "x": 18,
                  "y": 30,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "#1f2630",
                  "stroke": "none",
                  "strokeWidth": 0.6,
                  "opacity": 1,
                  "text": "IMPULSE",
                  "fontSize": 5,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "s2",
                  "name": "Circle",
                  "kind": "circle",
                  "x": 18,
                  "y": 46,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 3,
                  "fill": "#d9a83f",
                  "stroke": "#7a5a10",
                  "strokeWidth": 0.3,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "sw-kimp",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "s3",
                  "name": "Circle",
                  "kind": "circle",
                  "x": 18,
                  "y": 46,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 3,
                  "fill": "#7a8794",
                  "stroke": "#4c5560",
                  "strokeWidth": 0.3,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "!sw-kimp",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "s4",
                  "name": "Terminal",
                  "kind": "terminal",
                  "x": 9,
                  "y": 6,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 3,
                  "fill": "#9aa4af",
                  "stroke": "#4c5560",
                  "strokeWidth": 0.5,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0,
                  "terminal": {
                    "name": "T0_0",
                    "dir": "up",
                    "label": "A1",
                    "net": ""
                  }
                },
                {
                  "id": "s5",
                  "name": "Text",
                  "kind": "text",
                  "x": 9,
                  "y": 11.9,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "#2a3138",
                  "stroke": "none",
                  "strokeWidth": 0.6,
                  "opacity": 1,
                  "text": "A1",
                  "fontSize": 2.5,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "s6",
                  "name": "Terminal",
                  "kind": "terminal",
                  "x": 27,
                  "y": 6,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 3,
                  "fill": "#9aa4af",
                  "stroke": "#4c5560",
                  "strokeWidth": 0.5,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0,
                  "terminal": {
                    "name": "T0_1",
                    "dir": "up",
                    "label": "11",
                    "net": ""
                  }
                },
                {
                  "id": "s7",
                  "name": "Text",
                  "kind": "text",
                  "x": 27,
                  "y": 11.9,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "#2a3138",
                  "stroke": "none",
                  "strokeWidth": 0.6,
                  "opacity": 1,
                  "text": "11",
                  "fontSize": 2.5,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "s8",
                  "name": "Terminal",
                  "kind": "terminal",
                  "x": 9,
                  "y": 84,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 3,
                  "fill": "#9aa4af",
                  "stroke": "#4c5560",
                  "strokeWidth": 0.5,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0,
                  "terminal": {
                    "name": "B0_0",
                    "dir": "down",
                    "label": "A2",
                    "net": ""
                  }
                },
                {
                  "id": "s9",
                  "name": "Text",
                  "kind": "text",
                  "x": 9,
                  "y": 79.9,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "#2a3138",
                  "stroke": "none",
                  "strokeWidth": 0.6,
                  "opacity": 1,
                  "text": "A2",
                  "fontSize": 2.5,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "s10",
                  "name": "Terminal",
                  "kind": "terminal",
                  "x": 27,
                  "y": 84,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 3,
                  "fill": "#9aa4af",
                  "stroke": "#4c5560",
                  "strokeWidth": 0.5,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0,
                  "terminal": {
                    "name": "B0_1",
                    "dir": "down",
                    "label": "14",
                    "net": ""
                  }
                },
                {
                  "id": "s11",
                  "name": "Text",
                  "kind": "text",
                  "x": 27,
                  "y": 79.9,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "#2a3138",
                  "stroke": "none",
                  "strokeWidth": 0.6,
                  "opacity": 1,
                  "text": "14",
                  "fontSize": 2.5,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                }
              ]
            },
            "back": {
              "fill": "#e6eaef",
              "stroke": "#b8bbbf",
              "strokeWidth": 0.3,
              "shapes": [
                {
                  "id": "t1",
                  "name": "Rect",
                  "kind": "rect",
                  "x": 0,
                  "y": 27.5,
                  "w": 36,
                  "points": [],
                  "h": 35,
                  "r": 0,
                  "fill": "#b3b7ba",
                  "stroke": "none",
                  "strokeWidth": 0,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "pole",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "t2",
                  "name": "Rect",
                  "kind": "rect",
                  "x": 6.4799999999999995,
                  "y": 77,
                  "w": 23.04,
                  "points": [],
                  "h": 8,
                  "r": 1,
                  "fill": "#9ca3af",
                  "stroke": "none",
                  "strokeWidth": 0,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "pole",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "t3",
                  "name": "Line",
                  "kind": "line",
                  "x": 0,
                  "y": 27.5,
                  "w": 36,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "none",
                  "stroke": "#68696c",
                  "strokeWidth": 0.35,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "pole",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "t4",
                  "name": "Line",
                  "kind": "line",
                  "x": 0,
                  "y": 62.5,
                  "w": 36,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "none",
                  "stroke": "#68696c",
                  "strokeWidth": 0.35,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "pole",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                }
              ]
            },
            "left": {
              "fill": "#e6eaef",
              "stroke": "#b8bbbf",
              "strokeWidth": 0.3,
              "shapes": [
                {
                  "id": "t5",
                  "name": "Line",
                  "kind": "line",
                  "x": 43,
                  "y": 22.5,
                  "w": 0,
                  "points": [],
                  "h": 45,
                  "r": 0,
                  "fill": "none",
                  "stroke": "#b3b7ba",
                  "strokeWidth": 0.35,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "t6",
                  "name": "Line",
                  "kind": "line",
                  "x": 43,
                  "y": 22.5,
                  "w": 22,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "none",
                  "stroke": "#b3b7ba",
                  "strokeWidth": 0.35,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "t7",
                  "name": "Line",
                  "kind": "line",
                  "x": 43,
                  "y": 67.5,
                  "w": 22,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "none",
                  "stroke": "#b3b7ba",
                  "strokeWidth": 0.35,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                }
              ]
            },
            "right": {
              "fill": "#e6eaef",
              "stroke": "#b8bbbf",
              "strokeWidth": 0.3,
              "shapes": [
                {
                  "id": "rt5",
                  "name": "Line",
                  "kind": "line",
                  "x": 22,
                  "y": 22.5,
                  "w": 0,
                  "points": [],
                  "h": 45,
                  "r": 0,
                  "fill": "none",
                  "stroke": "#b3b7ba",
                  "strokeWidth": 0.35,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "rt6",
                  "name": "Line",
                  "kind": "line",
                  "x": 22,
                  "y": 22.5,
                  "w": -22,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "none",
                  "stroke": "#b3b7ba",
                  "strokeWidth": 0.35,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "rt7",
                  "name": "Line",
                  "kind": "line",
                  "x": 22,
                  "y": 67.5,
                  "w": -22,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "none",
                  "stroke": "#b3b7ba",
                  "strokeWidth": 0.35,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "once",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                }
              ]
            },
            "top": {
              "fill": "#e6eaef",
              "stroke": "#b8bbbf",
              "strokeWidth": 0.3,
              "shapes": [
                {
                  "id": "t8",
                  "name": "Circle",
                  "kind": "circle",
                  "x": 18,
                  "y": 41.349999999999994,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 2.7,
                  "fill": "#68696c",
                  "stroke": "none",
                  "strokeWidth": 0,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "pole",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "t9",
                  "name": "Line",
                  "kind": "line",
                  "x": 16.11,
                  "y": 41.349999999999994,
                  "w": 3.780000000000001,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "none",
                  "stroke": "#ffffff",
                  "strokeWidth": 0.5,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "pole",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                }
              ]
            },
            "bottom": {
              "fill": "#e6eaef",
              "stroke": "#b8bbbf",
              "strokeWidth": 0.3,
              "shapes": [
                {
                  "id": "t10",
                  "name": "Circle",
                  "kind": "circle",
                  "x": 18,
                  "y": 23.650000000000002,
                  "w": 0,
                  "points": [],
                  "h": 0,
                  "r": 2.7,
                  "fill": "#68696c",
                  "stroke": "none",
                  "strokeWidth": 0,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "pole",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                },
                {
                  "id": "t11",
                  "name": "Line",
                  "kind": "line",
                  "x": 16.11,
                  "y": 23.650000000000002,
                  "w": 3.780000000000001,
                  "points": [],
                  "h": 0,
                  "r": 0,
                  "fill": "none",
                  "stroke": "#ffffff",
                  "strokeWidth": 0.5,
                  "opacity": 1,
                  "text": "",
                  "fontSize": 3,
                  "anchor": "middle",
                  "bold": false,
                  "rotate": 0,
                  "repeat": "pole",
                  "show": "",
                  "activeWhen": "",
                  "activeFill": "#2e9e44",
                  "anim": "",
                  "animX": 0,
                  "animY": 0
                }
              ]
            }
          }
        },
        "summary": "{In}A",
        "module": {
          "groups": [],
          "switches": [
            {
              "id": "kimp",
              "name": "K",
              "no": [
                "T0_1",
                "B0_1"
              ],
              "nc": []
            }
          ],
          "inputs": [
            {
              "id": "kcoil",
              "name": "PULSE",
              "terminal": "T0_0",
              "ref": "B0_0",
              "mode": "toggle",
              "targets": [
                "kimp"
              ]
            }
          ]
        }
      }
    }
  ],
  "connectors": [],
  "floorPlans": []
}
