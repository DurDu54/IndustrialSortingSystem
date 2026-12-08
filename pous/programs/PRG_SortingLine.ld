PROGRAM PRG_SortingLine

VAR
    FB_MODEMANAGER0 : FB_ModeManager;
    xAutoModeSelector : BOOL AT %MX0.2 := TRUE;
    xAutoActive : BOOL AT %QX1.0;
    xManuelActive : BOOL AT %QX1.1;

    FB_CONVEYORCONTROL0 : FB_ConveyorControl;
    xStartPB : BOOL AT %MX0.0;
    xJogPB : BOOL AT %MX0.3;
    xFaultAction : BOOL AT %QX3.0;
    xConveyorMotor : BOOL AT %QX0.0;
    xAutoRunActive : BOOL AT %QX1.2;
    xStopRequest : BOOL AT %MX0.1;

    FB_PRODUCTCLASSIFIER0 : FB_ProductClassifier;
    xProductPresent : BOOL AT %MX1.0;
    xHeighLow : BOOL AT %MX1.1;
    xHeighHigh : BOOL AT %MX1.2;
    xSmallProduct : BOOL AT %QX2.1;
    xMediumProduct : BOOL AT %QX2.2;
    xLargeProduct : BOOL AT %QX2.3;
    xClassificationValid : BOOL AT %QX2.4;
    xSensorCombinatedFault : BOOL AT %QX3.2;
    iProductClass : INT AT %MW0;

    FB_PRODUCTDETECTION0 : FB_ProductDetection;
    xDetectionReset : BOOL AT %MX0.4;
    xProductComplete : BOOL AT %QX2.5;
    xMeasureLow : BOOL AT %QX2.6;
    xMeasureHigh : BOOL AT %QX2.7;
    xMeasurementFault : BOOL AT %QX3.1;
    xProductBusy : BOOL AT %QX1.4;

    FB_PRODUCTTRACKER0 : FB_ProductTracker;
    xAtPusherA : BOOL AT %MX1.3;
    xAtPusherB : BOOL AT %MX1.4;
    xExitSmall : BOOL AT %MX1.5;
    xExitMedium : BOOL AT %MX1.6;
    xExitLarge : BOOL AT %MX1.7;
    iTrackerState : INT AT %MW1;
    iTrackedClass : INT AT %MW2;
    xTrackingBusy : BOOL AT %QX1.3;
    xSortARequest : BOOL AT %QX4.0;
    xSortBRequest : BOOL AT %QX4.1;
    xProductSortedPulse : BOOL AT %QX4.2;
    iLastSortedClass : INT AT %MW3;
    xTrackingFault : BOOL AT %QX3.3;

    fbPusherA : FB_PusherControl;
    fbPusherB : FB_PusherControl;
    tPusherTimeout : TIME := T#60s;
    xPusherReset : BOOL AT %MX0.5 := FALSE;

    xPusherAHome : BOOL AT %MX2.0 := TRUE;
    xPusherAExtended : BOOL AT %MX2.1;
    xPusherAExtend : BOOL AT %QX0.1;
    xPusherARetract : BOOL AT %QX0.2;
    xPusherABusy : BOOL AT %QX1.5;
    xPusherAReady : BOOL AT %QX1.7;
    xPusherAFault : BOOL AT %QX3.4;
    iPusherAState : INT AT %MW4;
    iPusherAFaultCode : INT AT %MW6;

    xPusherBHome : BOOL AT %MX2.2 := TRUE;
    xPusherBExtended : BOOL AT %MX2.3;
    xPusherBExtend : BOOL AT %QX0.3;
    xPusherBRetract : BOOL AT %QX0.4;
    xPusherBReady : BOOL AT %QX2.0;
    xPusherBBusy : BOOL AT %QX1.6;
    xPusherBFAult : BOOL AT %QX3.5;
    iPusherBState : INT AT %MW5;
    iPusherBFaultCode : INT AT %MW7;
END_VAR


{
  "name": "PRG_SortingLine",
  "rungs": [
    {
      "id": "rung_PRG_SortingLine_daba4b04-1fd7-47a5-b204-30408975bacf",
      "comment": "",
      "defaultBounds": [
        485.6,
        139.2
      ],
      "reactFlowViewport": [
        485.6,
        159.2
      ],
      "nodes": [
        {
          "id": "left-rail-rung_PRG_SortingLine_daba4b04-1fd7-47a5-b204-30408975bacf",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "8835768",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 139.2,
          "measured": {
            "width": 0,
            "height": 139.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_c8ddc7a2-12d9-4ad5-94fe-67df97f1dbab",
          "type": "block",
          "position": {
            "x": 153.39999999999998,
            "y": 24.200000000000003
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 153.39999999999998,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 153.39999999999998,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "xAutoSelector",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 361,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 207.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 361,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 207.6,
                  "y": 46
                },
                "id": "xAutoActive",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 361,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 207.6,
                  "y": 77
                },
                "id": "xManuelActive",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 153.39999999999998,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 153.39999999999998,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "xAutoSelector",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 361,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 207.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 361,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 207.6,
                  "y": 46
                },
                "id": "xAutoActive",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 361,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 207.6,
                  "y": 77
                },
                "id": "xManuelActive",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 153.39999999999998,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 361,
                "y": 52.2
              },
              "relPosition": {
                "x": 207.6,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "4984682",
            "variant": {
              "name": "FB_ModeManager",
              "type": "function-block",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "xAutoSelector",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "xAutoActive",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "xManuelActive",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "id": "36ed347f-289d-4064-92f1-0d7c9b1e52d3",
              "name": "FB_MODEMANAGER0",
              "type": {
                "definition": "derived",
                "value": "FB_ModeManager"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "xAutoSelector",
                "type": "input",
                "variable": {
                  "id": "281459fd-0ecd-43b1-b31a-5951427ca0f9",
                  "name": "xAutoModeSelector",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "xAutoActive",
                "type": "output",
                "variable": {
                  "id": "b17366a3-dcf7-4f71-9c50-e71ec49b381d",
                  "name": "xAutoActive",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "xManuelActive",
                "type": "output",
                "variable": {
                  "name": "xManuelActive",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 207.6,
          "height": 103,
          "measured": {
            "width": 207.6,
            "height": 103
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_PRG_SortingLine_daba4b04-1fd7-47a5-b204-30408975bacf",
          "type": "powerRail",
          "position": {
            "x": 485.6,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 485.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                },
                "x": 619
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 485.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 485.6,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "3734914",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 139.2,
          "measured": {
            "width": 0,
            "height": 139.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_848e16f8-def6-48cf-8892-5b3c9b34ea68",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 61.2
          },
          "width": 127.39999999999998,
          "height": 31,
          "measured": {
            "width": 127.39999999999998,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 141.39999999999998,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 127.39999999999998,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 141.39999999999998,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 127.39999999999998,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 141.39999999999998,
                "y": 70.2
              },
              "relPosition": {
                "x": 127.39999999999998,
                "y": 9
              }
            },
            "numericId": "4983070",
            "variable": {
              "id": "281459fd-0ecd-43b1-b31a-5951427ca0f9",
              "name": "xAutoModeSelector",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_c8ddc7a2-12d9-4ad5-94fe-67df97f1dbab",
              "handleId": "xAutoSelector",
              "variableType": {
                "name": "xAutoSelector",
                "class": "input",
                "type": {
                  "definition": "base-type",
                  "value": "BOOL"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_41112c8e-d174-40d4-8a72-468e1448d7d4",
          "type": "variable",
          "position": {
            "x": 373,
            "y": 61.2
          },
          "width": 98.6,
          "height": 31,
          "measured": {
            "width": 98.6,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 373,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 373,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 373,
                "y": 70.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "9217179",
            "variable": {
              "id": "b17366a3-dcf7-4f71-9c50-e71ec49b381d",
              "name": "xAutoActive",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_c8ddc7a2-12d9-4ad5-94fe-67df97f1dbab",
              "handleId": "xAutoActive",
              "variableType": {
                "name": "xAutoActive",
                "class": "output",
                "type": {
                  "definition": "base-type",
                  "value": "BOOL"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_7baf08a6-33e6-4264-b21d-ad8a7707a1f8",
          "type": "variable",
          "position": {
            "x": 373,
            "y": 92.2
          },
          "width": 98.6,
          "height": 31,
          "measured": {
            "width": 98.6,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 373,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 373,
                  "y": 101.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 373,
                "y": 101.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "4379581",
            "variable": {
              "name": "xManuelActive",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "",
              "initialValue": null,
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_c8ddc7a2-12d9-4ad5-94fe-67df97f1dbab",
              "handleId": "xManuelActive",
              "variableType": {
                "name": "xManuelActive",
                "class": "output",
                "type": {
                  "definition": "base-type",
                  "value": "BOOL"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_PRG_SortingLine_daba4b04-1fd7-47a5-b204-30408975bacf_BLOCK_c8ddc7a2-12d9-4ad5-94fe-67df97f1dbab__left-rail_???",
          "source": "left-rail-rung_PRG_SortingLine_daba4b04-1fd7-47a5-b204-30408975bacf",
          "target": "BLOCK_c8ddc7a2-12d9-4ad5-94fe-67df97f1dbab",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_c8ddc7a2-12d9-4ad5-94fe-67df97f1dbab_right-rail-rung_PRG_SortingLine_daba4b04-1fd7-47a5-b204-30408975bacf__ENO_right-rail",
          "source": "BLOCK_c8ddc7a2-12d9-4ad5-94fe-67df97f1dbab",
          "target": "right-rail-rung_PRG_SortingLine_daba4b04-1fd7-47a5-b204-30408975bacf",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_848e16f8-def6-48cf-8892-5b3c9b34ea68_BLOCK_c8ddc7a2-12d9-4ad5-94fe-67df97f1dbab__output_xAutoSelector",
          "source": "VARIABLE_848e16f8-def6-48cf-8892-5b3c9b34ea68",
          "target": "BLOCK_c8ddc7a2-12d9-4ad5-94fe-67df97f1dbab",
          "sourceHandle": "output",
          "targetHandle": "xAutoSelector"
        },
        {
          "id": "e_BLOCK_c8ddc7a2-12d9-4ad5-94fe-67df97f1dbab_VARIABLE_41112c8e-d174-40d4-8a72-468e1448d7d4__xAutoActive_input",
          "source": "BLOCK_c8ddc7a2-12d9-4ad5-94fe-67df97f1dbab",
          "target": "VARIABLE_41112c8e-d174-40d4-8a72-468e1448d7d4",
          "sourceHandle": "xAutoActive",
          "targetHandle": "input"
        },
        {
          "id": "e_BLOCK_c8ddc7a2-12d9-4ad5-94fe-67df97f1dbab_VARIABLE_7baf08a6-33e6-4264-b21d-ad8a7707a1f8__xManuelActive_input",
          "source": "BLOCK_c8ddc7a2-12d9-4ad5-94fe-67df97f1dbab",
          "target": "VARIABLE_7baf08a6-33e6-4264-b21d-ad8a7707a1f8",
          "sourceHandle": "xManuelActive",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_PRG_SortingLine_d12ea8d9-f2f5-49cc-81bb-3539dbfdb66d",
      "comment": "",
      "defaultBounds": [
        751,
        382.2
      ],
      "reactFlowViewport": [
        751,
        402.2
      ],
      "nodes": [
        {
          "id": "left-rail-rung_PRG_SortingLine_d12ea8d9-f2f5-49cc-81bb-3539dbfdb66d",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 235.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 235.2
                },
                "id": "branch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xManuelActive",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 235.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 174.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 174.2
                },
                "id": "branch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xAutoActive",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 174.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 296.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 296.2
                },
                "id": "branch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xJogPB",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 296.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 357.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 357.2
                },
                "id": "branch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xFaultActive",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 357.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 113.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 113.2
                },
                "id": "branch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xStopRequest",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 103.2,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 235.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 235.2
                },
                "id": "branch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xManuelActive",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 235.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 174.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 174.2
                },
                "id": "branch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xAutoActive",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 174.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 296.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 296.2
                },
                "id": "branch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xJogPB",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 296.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 357.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 357.2
                },
                "id": "branch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xFaultActive",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 357.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 113.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 113.2
                },
                "id": "branch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xStopRequest",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 103.2,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "6834527",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 382.2,
          "measured": {
            "width": 0,
            "height": 382.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_45ba4a47-ef39-4dc8-9afd-856eaa71a403",
          "type": "contact",
          "position": {
            "x": 47.8,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 47.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 69.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 47.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 69.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 47.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 69.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "3532259",
            "variable": {
              "id": "18b0b1bc-f60f-4be5-ad9d-6e6e8097d8b4",
              "name": "xStartPB",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e",
          "type": "block",
          "position": {
            "x": 261.2,
            "y": 24.200000000000003
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 261.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "xStartPb",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 261.2,
                  "y": 113.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 89
                },
                "id": "xStopRequest",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 261.2,
                  "y": 174.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 150
                },
                "id": "xAutoActive",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 261.2,
                  "y": 235.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 211
                },
                "id": "xManuelActive",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 261.2,
                  "y": 296.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 272
                },
                "id": "xJogPB",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 261.2,
                  "y": 357.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 333
                },
                "id": "xFaultActive",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 475.4,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 28
                },
                "id": "xMotorRun",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 475.4,
                  "y": 113.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 89
                },
                "id": "xAutoRunActive",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 261.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "xStartPb",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 261.2,
                  "y": 113.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 89
                },
                "id": "xStopRequest",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 261.2,
                  "y": 174.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 150
                },
                "id": "xAutoActive",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 261.2,
                  "y": 235.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 211
                },
                "id": "xManuelActive",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 261.2,
                  "y": 296.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 272
                },
                "id": "xJogPB",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 261.2,
                  "y": 357.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 333
                },
                "id": "xFaultActive",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 475.4,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 28
                },
                "id": "xMotorRun",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 475.4,
                  "y": 113.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 89
                },
                "id": "xAutoRunActive",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 261.2,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "xStartPb",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 475.4,
                "y": 52.2
              },
              "relPosition": {
                "x": 214.2,
                "y": 28
              },
              "id": "xMotorRun",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "4484282",
            "variant": {
              "name": "FB_ConveyorControl",
              "documentation": "",
              "type": "function-block",
              "variables": [
                {
                  "name": "xStartPb",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xStopRequest",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xAutoActive",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xManuelActive",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xJogPB",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xFaultActive",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xMotorRun",
                  "class": "output",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xAutoRunActive",
                  "class": "output",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xRunRequest",
                  "class": "local",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xAutoStartAllowed",
                  "class": "local",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xManuelRunAllowed",
                  "class": "local",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "rtrigStart",
                  "class": "local",
                  "type": {
                    "definition": "user-data-type",
                    "value": "R_TRIG"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false,
                  "initialValue": ""
                },
                {
                  "name": "xStartPulse",
                  "class": "local",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false,
                  "initialValue": ""
                }
              ]
            },
            "variable": {
              "id": "8980bddb-53af-45ef-9812-2d92dd005731",
              "name": "FB_CONVEYORCONTROL0",
              "type": {
                "definition": "derived",
                "value": "FB_ConveyorControl"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "executionControl": false,
            "lockExecutionControl": false,
            "connectedVariables": [],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 214.2,
          "height": 346,
          "measured": {
            "width": 214.2,
            "height": 346
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_c4065092-2c8f-4471-b3c5-426da3843593",
          "type": "coil",
          "position": {
            "x": 677.5999999999999,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 677.5999999999999,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 699.5999999999999,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 677.5999999999999,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 699.5999999999999,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 677.5999999999999,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 699.5999999999999,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "2362553",
            "variable": {
              "id": "b4c4f533-52ac-479d-9b82-cbe9543f91a8",
              "name": "xConveyorMotor",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_PRG_SortingLine_d12ea8d9-f2f5-49cc-81bb-3539dbfdb66d",
          "type": "powerRail",
          "position": {
            "x": 751,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 751,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 751,
                  "y": 113.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 113.2
                },
                "id": "branch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xAutoRunActive",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 113.2,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 751,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 751,
                  "y": 113.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 113.2
                },
                "id": "branch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xAutoRunActive",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 113.2,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 751,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "5904315",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 382.2,
          "measured": {
            "width": 0,
            "height": 382.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_5101b9bd-8a18-4563-a795-c0493d4ae878",
          "type": "contact",
          "position": {
            "x": 47.8,
            "y": 228.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 47.8,
                  "y": 235.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 69.8,
                  "y": 235.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 47.8,
                  "y": 235.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 69.8,
                  "y": 235.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 47.8,
                "y": 235.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 69.8,
                "y": 235.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "3102091",
            "variable": {
              "id": "",
              "name": "xManuelActive",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e",
              "handleId": "xManuelActive",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_122d71d9-f594-455f-ba33-c18a1e077e11",
          "type": "contact",
          "position": {
            "x": 47.8,
            "y": 167.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 47.8,
                  "y": 174.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 69.8,
                  "y": 174.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 47.8,
                  "y": 174.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 69.8,
                  "y": 174.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 47.8,
                "y": 174.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 69.8,
                "y": 174.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "5596655",
            "variable": {
              "id": "",
              "name": "xAutoActive",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e",
              "handleId": "xAutoActive",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_02984ca4-c808-4b5f-930d-08bec90d660b",
          "type": "contact",
          "position": {
            "x": 47.8,
            "y": 289.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 47.8,
                  "y": 296.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 69.8,
                  "y": 296.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 47.8,
                  "y": 296.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 69.8,
                  "y": 296.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 47.8,
                "y": 296.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 69.8,
                "y": 296.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "5436875",
            "variable": {
              "id": "56111bf0-1fc3-4625-9e5b-ea50d510bc73",
              "name": "xJogPB",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e",
              "handleId": "xJogPB",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_a8119b06-7875-4b90-bd43-b2f825a259b2",
          "type": "contact",
          "position": {
            "x": 47.8,
            "y": 350.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 47.8,
                  "y": 357.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 69.8,
                  "y": 357.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 47.8,
                  "y": 357.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 69.8,
                  "y": 357.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 47.8,
                "y": 357.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 69.8,
                "y": 357.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "3161081",
            "variable": {
              "id": "bebde2d3-9f1a-49df-912d-f13f3c935e97",
              "name": "xFaultAction",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e",
              "handleId": "xFaultActive",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_02b4a358-3121-4e4c-a686-19d665198d88",
          "type": "coil",
          "position": {
            "x": 677.5999999999999,
            "y": 106.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 677.5999999999999,
                  "y": 113.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 699.5999999999999,
                  "y": 113.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 677.5999999999999,
                  "y": 113.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 699.5999999999999,
                  "y": 113.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 677.5999999999999,
                "y": 113.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 699.5999999999999,
                "y": 113.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "2425666",
            "variable": {
              "id": "21120f38-8c36-4c45-afe8-5362d13af7b2",
              "name": "xAutoRunActive",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e",
              "handleId": "xAutoRunActive",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_76e22a05-f1a4-4f8b-945c-f57575bc463a",
          "type": "contact",
          "position": {
            "x": 47.8,
            "y": 106.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 47.8,
                  "y": 113.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 69.8,
                  "y": 113.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 47.8,
                  "y": 113.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 69.8,
                  "y": 113.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 47.8,
                "y": 113.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 69.8,
                "y": 113.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "8521991",
            "variable": {
              "id": "",
              "name": "xStopRequest",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e",
              "handleId": "xStopRequest",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_PRG_SortingLine_d12ea8d9-f2f5-49cc-81bb-3539dbfdb66d_CONTACT_45ba4a47-ef39-4dc8-9afd-856eaa71a403__left-rail_input",
          "source": "left-rail-rung_PRG_SortingLine_d12ea8d9-f2f5-49cc-81bb-3539dbfdb66d",
          "target": "CONTACT_45ba4a47-ef39-4dc8-9afd-856eaa71a403",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_45ba4a47-ef39-4dc8-9afd-856eaa71a403_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e__output_xStartPb",
          "source": "CONTACT_45ba4a47-ef39-4dc8-9afd-856eaa71a403",
          "target": "BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e",
          "sourceHandle": "output",
          "targetHandle": "xStartPb"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_d12ea8d9-f2f5-49cc-81bb-3539dbfdb66dbranch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xManuelActive-CONTACT_5101b9bd-8a18-4563-a795-c0493d4ae878input",
          "source": "left-rail-rung_PRG_SortingLine_d12ea8d9-f2f5-49cc-81bb-3539dbfdb66d",
          "target": "CONTACT_5101b9bd-8a18-4563-a795-c0493d4ae878",
          "sourceHandle": "branch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xManuelActive",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_d12ea8d9-f2f5-49cc-81bb-3539dbfdb66dbranch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xAutoActive-CONTACT_122d71d9-f594-455f-ba33-c18a1e077e11input",
          "source": "left-rail-rung_PRG_SortingLine_d12ea8d9-f2f5-49cc-81bb-3539dbfdb66d",
          "target": "CONTACT_122d71d9-f594-455f-ba33-c18a1e077e11",
          "sourceHandle": "branch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xAutoActive",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_122d71d9-f594-455f-ba33-c18a1e077e11output-BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0exAutoActive",
          "source": "CONTACT_122d71d9-f594-455f-ba33-c18a1e077e11",
          "target": "BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e",
          "sourceHandle": "output",
          "targetHandle": "xAutoActive"
        },
        {
          "id": "reactflow__edge-CONTACT_5101b9bd-8a18-4563-a795-c0493d4ae878output-BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0exManuelActive",
          "source": "CONTACT_5101b9bd-8a18-4563-a795-c0493d4ae878",
          "target": "BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e",
          "sourceHandle": "output",
          "targetHandle": "xManuelActive"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_d12ea8d9-f2f5-49cc-81bb-3539dbfdb66dbranch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xJogPB-CONTACT_02984ca4-c808-4b5f-930d-08bec90d660binput",
          "source": "left-rail-rung_PRG_SortingLine_d12ea8d9-f2f5-49cc-81bb-3539dbfdb66d",
          "target": "CONTACT_02984ca4-c808-4b5f-930d-08bec90d660b",
          "sourceHandle": "branch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xJogPB",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_02984ca4-c808-4b5f-930d-08bec90d660boutput-BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0exJogPB",
          "source": "CONTACT_02984ca4-c808-4b5f-930d-08bec90d660b",
          "target": "BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e",
          "sourceHandle": "output",
          "targetHandle": "xJogPB"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_d12ea8d9-f2f5-49cc-81bb-3539dbfdb66dbranch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xFaultActive-CONTACT_a8119b06-7875-4b90-bd43-b2f825a259b2input",
          "source": "left-rail-rung_PRG_SortingLine_d12ea8d9-f2f5-49cc-81bb-3539dbfdb66d",
          "target": "CONTACT_a8119b06-7875-4b90-bd43-b2f825a259b2",
          "sourceHandle": "branch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xFaultActive",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_a8119b06-7875-4b90-bd43-b2f825a259b2output-BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0exFaultActive",
          "source": "CONTACT_a8119b06-7875-4b90-bd43-b2f825a259b2",
          "target": "BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e",
          "sourceHandle": "output",
          "targetHandle": "xFaultActive"
        },
        {
          "id": "e_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_COIL_c4065092-2c8f-4471-b3c5-426da3843593__xMotorRun_input",
          "source": "BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e",
          "target": "COIL_c4065092-2c8f-4471-b3c5-426da3843593",
          "sourceHandle": "xMotorRun",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_c4065092-2c8f-4471-b3c5-426da3843593_right-rail-rung_PRG_SortingLine_d12ea8d9-f2f5-49cc-81bb-3539dbfdb66d__output_right-rail",
          "source": "COIL_c4065092-2c8f-4471-b3c5-426da3843593",
          "target": "right-rail-rung_PRG_SortingLine_d12ea8d9-f2f5-49cc-81bb-3539dbfdb66d",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        },
        {
          "id": "reactflow__edge-BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0exAutoRunActive-COIL_02b4a358-3121-4e4c-a686-19d665198d88input",
          "source": "BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e",
          "target": "COIL_02b4a358-3121-4e4c-a686-19d665198d88",
          "sourceHandle": "xAutoRunActive",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-COIL_02b4a358-3121-4e4c-a686-19d665198d88output-right-rail-rung_PRG_SortingLine_d12ea8d9-f2f5-49cc-81bb-3539dbfdb66dbranch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xAutoRunActive",
          "source": "COIL_02b4a358-3121-4e4c-a686-19d665198d88",
          "target": "right-rail-rung_PRG_SortingLine_d12ea8d9-f2f5-49cc-81bb-3539dbfdb66d",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xAutoRunActive"
        },
        {
          "id": "e_left-rail-rung_PRG_SortingLine_d12ea8d9-f2f5-49cc-81bb-3539dbfdb66d_CONTACT_76e22a05-f1a4-4f8b-945c-f57575bc463a__branch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xStopRequest_input",
          "source": "left-rail-rung_PRG_SortingLine_d12ea8d9-f2f5-49cc-81bb-3539dbfdb66d",
          "target": "CONTACT_76e22a05-f1a4-4f8b-945c-f57575bc463a",
          "sourceHandle": "branch_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e_xStopRequest",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_76e22a05-f1a4-4f8b-945c-f57575bc463a_BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e__output_xStopRequest",
          "source": "CONTACT_76e22a05-f1a4-4f8b-945c-f57575bc463a",
          "target": "BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e",
          "sourceHandle": "output",
          "targetHandle": "xStopRequest"
        }
      ],
      "selectedNodes": [],
      "handleBranches": [
        {
          "blockId": "BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e",
          "handleId": "xManuelActive",
          "direction": "input",
          "nodeIds": [
            "CONTACT_5101b9bd-8a18-4563-a795-c0493d4ae878"
          ]
        },
        {
          "blockId": "BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e",
          "handleId": "xAutoActive",
          "direction": "input",
          "nodeIds": [
            "CONTACT_122d71d9-f594-455f-ba33-c18a1e077e11"
          ]
        },
        {
          "blockId": "BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e",
          "handleId": "xJogPB",
          "direction": "input",
          "nodeIds": [
            "CONTACT_02984ca4-c808-4b5f-930d-08bec90d660b"
          ]
        },
        {
          "blockId": "BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e",
          "handleId": "xFaultActive",
          "direction": "input",
          "nodeIds": [
            "CONTACT_a8119b06-7875-4b90-bd43-b2f825a259b2"
          ]
        },
        {
          "blockId": "BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e",
          "handleId": "xAutoRunActive",
          "direction": "output",
          "nodeIds": [
            "COIL_02b4a358-3121-4e4c-a686-19d665198d88"
          ]
        },
        {
          "blockId": "BLOCK_6738d4cf-930b-4a67-917c-8fcb36c64f0e",
          "handleId": "xStopRequest",
          "direction": "input",
          "nodeIds": [
            "CONTACT_76e22a05-f1a4-4f8b-945c-f57575bc463a"
          ]
        }
      ]
    },
    {
      "id": "rung_PRG_SortingLine_9ae0c9e2-4ed9-4091-ac0e-c949f79bf663",
      "comment": "",
      "defaultBounds": [
        558.5999999999999,
        372.2
      ],
      "reactFlowViewport": [
        558.5999999999999,
        392.2
      ],
      "nodes": [
        {
          "id": "left-rail-rung_PRG_SortingLine_9ae0c9e2-4ed9-4091-ac0e-c949f79bf663",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "4997507",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 372.2,
          "measured": {
            "width": 0,
            "height": 372.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
          "type": "block",
          "position": {
            "x": 139,
            "y": 24.200000000000003
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 139,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 139,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
                },
                "id": "xProductPresent",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 139,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 140
                },
                "id": "xHeightLow",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 139,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 201
                },
                "id": "xHeightHigh",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 139,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 262
                },
                "id": "xReset",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 386.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 247.2,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 386.2,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 247.2,
                  "y": 79
                },
                "id": "xProductComplete",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 386.2,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 247.2,
                  "y": 140
                },
                "id": "xMeasuredLow",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 386.2,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 247.2,
                  "y": 201
                },
                "id": "xMeasuredHigh",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 386.2,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 247.2,
                  "y": 262
                },
                "id": "xMeasurementFault",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 386.2,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 247.2,
                  "y": 323
                },
                "id": "xProductBusy",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 139,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 139,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
                },
                "id": "xProductPresent",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 139,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 140
                },
                "id": "xHeightLow",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 139,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 201
                },
                "id": "xHeightHigh",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 139,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 262
                },
                "id": "xReset",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 386.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 247.2,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 386.2,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 247.2,
                  "y": 79
                },
                "id": "xProductComplete",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 386.2,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 247.2,
                  "y": 140
                },
                "id": "xMeasuredLow",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 386.2,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 247.2,
                  "y": 201
                },
                "id": "xMeasuredHigh",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 386.2,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 247.2,
                  "y": 262
                },
                "id": "xMeasurementFault",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 386.2,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 247.2,
                  "y": 323
                },
                "id": "xProductBusy",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 139,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 386.2,
                "y": 52.2
              },
              "relPosition": {
                "x": 247.2,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "4097770",
            "variant": {
              "name": "FB_ProductDetection",
              "type": "function-block",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "xProductPresent",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "xHeightLow",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "xHeightHigh",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "xReset",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "xProductComplete",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "xMeasuredLow",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "xMeasuredHigh",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "xMeasurementFault",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "xProductBusy",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "xWasPresent",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "xSeenLow",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "xSeenHigh",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "xInvalidCombinationSeen",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "xInvalidCombinationSeen0",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "id": "7138ebc2-4380-4931-98ec-c89e897c4fa4",
              "name": "FB_PRODUCTDETECTION0",
              "type": {
                "definition": "derived",
                "value": "FB_ProductDetection"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "xProductPresent",
                "type": "input",
                "variable": {
                  "id": "",
                  "name": "xProductPresent",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "xHeightLow",
                "type": "input",
                "variable": {
                  "name": "xHeighLow",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "xHeightHigh",
                "type": "input",
                "variable": {
                  "name": "xHeighHigh",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "xReset",
                "type": "input",
                "variable": {
                  "id": "a8ea5978-1243-40d1-ab7e-75132e42a547",
                  "name": "xDetectionReset",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 247.2,
          "height": 336,
          "measured": {
            "width": 247.2,
            "height": 336
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_PRG_SortingLine_9ae0c9e2-4ed9-4091-ac0e-c949f79bf663",
          "type": "powerRail",
          "position": {
            "x": 558.5999999999999,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 558.5999999999999,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 558.5999999999999,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "id": "branch_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_xProductComplete",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 70.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 558.5999999999999,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "id": "branch_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_xMeasuredLow",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 134.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 558.5999999999999,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 225.2
                },
                "id": "branch_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_xMeasuredHigh",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 195.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 558.5999999999999,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 286.2
                },
                "id": "branch_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_xMeasurementFault",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 256.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 558.5999999999999,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 347.2
                },
                "id": "branch_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_xProductBusy",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 317.2,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 558.5999999999999,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 558.5999999999999,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "id": "branch_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_xProductComplete",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 70.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 558.5999999999999,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "id": "branch_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_xMeasuredLow",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 134.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 558.5999999999999,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 225.2
                },
                "id": "branch_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_xMeasuredHigh",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 195.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 558.5999999999999,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 286.2
                },
                "id": "branch_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_xMeasurementFault",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 256.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 558.5999999999999,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 347.2
                },
                "id": "branch_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_xProductBusy",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 317.2,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 558.5999999999999,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "8406810",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 372.2,
          "measured": {
            "width": 0,
            "height": 372.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_88136e9e-0f73-42cd-8308-addb7be0bb63",
          "type": "coil",
          "position": {
            "x": 474.4,
            "y": 96.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 474.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 496.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 474.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 496.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 474.4,
                "y": 103.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 496.4,
                "y": 103.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "9665118",
            "variable": {
              "id": "64fc8207-feb6-4778-9a8a-b96f5fcafb48",
              "name": "xProductComplete",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
              "handleId": "xProductComplete",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_976fd2c6-7d5d-475f-afda-5c5e3fe979b0",
          "type": "coil",
          "position": {
            "x": 474.4,
            "y": 157.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 474.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 496.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 474.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 496.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 474.4,
                "y": 164.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 496.4,
                "y": 164.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "2229712",
            "variable": {
              "id": "ccf38b17-e38c-4c29-bb50-911f72cf80d2",
              "name": "xMeasureLow",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
              "handleId": "xMeasuredLow",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_11946e31-59a7-409a-9862-3c6d82efcddf",
          "type": "coil",
          "position": {
            "x": 474.4,
            "y": 218.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 474.4,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 496.4,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 474.4,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 496.4,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 474.4,
                "y": 225.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 496.4,
                "y": 225.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "3440813",
            "variable": {
              "id": "733f9c91-67db-4b03-9eae-2d0af14305b0",
              "name": "xMeasureHigh",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
              "handleId": "xMeasuredHigh",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_0981a11e-48a7-4da6-ba3d-b8c16407ac77",
          "type": "coil",
          "position": {
            "x": 474.4,
            "y": 279.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 474.4,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 496.4,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 474.4,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 496.4,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 474.4,
                "y": 286.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 496.4,
                "y": 286.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "10829978",
            "variable": {
              "id": "cd9a3e7d-0b4b-41b5-97e1-5b836c0b2bb9",
              "name": "xMeasurementFault",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
              "handleId": "xMeasurementFault",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_c8b70cb5-dc3a-42e2-a3c8-8ba6e59f4156",
          "type": "coil",
          "position": {
            "x": 474.4,
            "y": 340.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 474.4,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 496.4,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 474.4,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 496.4,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 474.4,
                "y": 347.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 496.4,
                "y": 347.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "10215607",
            "variable": {
              "id": "084f5a11-02c1-4d17-8d3e-049c71cac92c",
              "name": "xProductBusy",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
              "handleId": "xProductBusy",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_922b4419-4d51-4e27-bddd-b2be13f8a3cd",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 94.2
          },
          "width": 113,
          "height": 31,
          "measured": {
            "width": 113,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 127,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 113,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 127,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 113,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 127,
                "y": 103.2
              },
              "relPosition": {
                "x": 113,
                "y": 9
              }
            },
            "numericId": "10514049",
            "variable": {
              "id": "",
              "name": "xProductPresent",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
              "handleId": "xProductPresent",
              "variableType": {
                "name": "xProductPresent",
                "class": "input",
                "type": {
                  "definition": "base-type",
                  "value": "BOOL"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_7322819e-ec70-4ccf-b63a-263fe93ced62",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 155.2
          },
          "width": 113,
          "height": 31,
          "measured": {
            "width": 113,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 127,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 113,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 127,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 113,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 127,
                "y": 164.2
              },
              "relPosition": {
                "x": 113,
                "y": 9
              }
            },
            "numericId": "8672815",
            "variable": {
              "name": "xHeighLow",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "",
              "initialValue": null,
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
              "handleId": "xHeightLow",
              "variableType": {
                "name": "xHeightLow",
                "class": "input",
                "type": {
                  "definition": "base-type",
                  "value": "BOOL"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_193b1478-b144-4b09-b28a-9b29e4a84e29",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 216.2
          },
          "width": 113,
          "height": 31,
          "measured": {
            "width": 113,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 127,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 113,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 127,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 113,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 127,
                "y": 225.2
              },
              "relPosition": {
                "x": 113,
                "y": 9
              }
            },
            "numericId": "3225146",
            "variable": {
              "name": "xHeighHigh",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "location": "",
              "initialValue": null,
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
              "handleId": "xHeightHigh",
              "variableType": {
                "name": "xHeightHigh",
                "class": "input",
                "type": {
                  "definition": "base-type",
                  "value": "BOOL"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_3c7b6ef6-f53e-463c-8db8-baf390513864",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 277.2
          },
          "width": 113,
          "height": 31,
          "measured": {
            "width": 113,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 127,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 113,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 127,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 113,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 127,
                "y": 286.2
              },
              "relPosition": {
                "x": 113,
                "y": 9
              }
            },
            "numericId": "5996464",
            "variable": {
              "id": "a8ea5978-1243-40d1-ab7e-75132e42a547",
              "name": "xDetectionReset",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
              "handleId": "xReset",
              "variableType": {
                "name": "xReset",
                "class": "input",
                "type": {
                  "definition": "base-type",
                  "value": "BOOL"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_PRG_SortingLine_9ae0c9e2-4ed9-4091-ac0e-c949f79bf663_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1__left-rail_???",
          "source": "left-rail-rung_PRG_SortingLine_9ae0c9e2-4ed9-4091-ac0e-c949f79bf663",
          "target": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_right-rail-rung_PRG_SortingLine_9ae0c9e2-4ed9-4091-ac0e-c949f79bf663__???_right-rail",
          "source": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
          "target": "right-rail-rung_PRG_SortingLine_9ae0c9e2-4ed9-4091-ac0e-c949f79bf663",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_COIL_88136e9e-0f73-42cd-8308-addb7be0bb63__xProductComplete_input",
          "source": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
          "target": "COIL_88136e9e-0f73-42cd-8308-addb7be0bb63",
          "sourceHandle": "xProductComplete",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_88136e9e-0f73-42cd-8308-addb7be0bb63_right-rail-rung_PRG_SortingLine_9ae0c9e2-4ed9-4091-ac0e-c949f79bf663__output_branch_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_xProductComplete",
          "source": "COIL_88136e9e-0f73-42cd-8308-addb7be0bb63",
          "target": "right-rail-rung_PRG_SortingLine_9ae0c9e2-4ed9-4091-ac0e-c949f79bf663",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_xProductComplete"
        },
        {
          "id": "e_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_COIL_976fd2c6-7d5d-475f-afda-5c5e3fe979b0__xMeasuredLow_input",
          "source": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
          "target": "COIL_976fd2c6-7d5d-475f-afda-5c5e3fe979b0",
          "sourceHandle": "xMeasuredLow",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_976fd2c6-7d5d-475f-afda-5c5e3fe979b0_right-rail-rung_PRG_SortingLine_9ae0c9e2-4ed9-4091-ac0e-c949f79bf663__output_branch_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_xMeasuredLow",
          "source": "COIL_976fd2c6-7d5d-475f-afda-5c5e3fe979b0",
          "target": "right-rail-rung_PRG_SortingLine_9ae0c9e2-4ed9-4091-ac0e-c949f79bf663",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_xMeasuredLow"
        },
        {
          "id": "e_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_COIL_11946e31-59a7-409a-9862-3c6d82efcddf__xMeasuredHigh_input",
          "source": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
          "target": "COIL_11946e31-59a7-409a-9862-3c6d82efcddf",
          "sourceHandle": "xMeasuredHigh",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_11946e31-59a7-409a-9862-3c6d82efcddf_right-rail-rung_PRG_SortingLine_9ae0c9e2-4ed9-4091-ac0e-c949f79bf663__output_branch_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_xMeasuredHigh",
          "source": "COIL_11946e31-59a7-409a-9862-3c6d82efcddf",
          "target": "right-rail-rung_PRG_SortingLine_9ae0c9e2-4ed9-4091-ac0e-c949f79bf663",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_xMeasuredHigh"
        },
        {
          "id": "e_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_COIL_0981a11e-48a7-4da6-ba3d-b8c16407ac77__xMeasurementFault_input",
          "source": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
          "target": "COIL_0981a11e-48a7-4da6-ba3d-b8c16407ac77",
          "sourceHandle": "xMeasurementFault",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_0981a11e-48a7-4da6-ba3d-b8c16407ac77_right-rail-rung_PRG_SortingLine_9ae0c9e2-4ed9-4091-ac0e-c949f79bf663__output_branch_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_xMeasurementFault",
          "source": "COIL_0981a11e-48a7-4da6-ba3d-b8c16407ac77",
          "target": "right-rail-rung_PRG_SortingLine_9ae0c9e2-4ed9-4091-ac0e-c949f79bf663",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_xMeasurementFault"
        },
        {
          "id": "e_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_COIL_c8b70cb5-dc3a-42e2-a3c8-8ba6e59f4156__xProductBusy_input",
          "source": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
          "target": "COIL_c8b70cb5-dc3a-42e2-a3c8-8ba6e59f4156",
          "sourceHandle": "xProductBusy",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_c8b70cb5-dc3a-42e2-a3c8-8ba6e59f4156_right-rail-rung_PRG_SortingLine_9ae0c9e2-4ed9-4091-ac0e-c949f79bf663__output_branch_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_xProductBusy",
          "source": "COIL_c8b70cb5-dc3a-42e2-a3c8-8ba6e59f4156",
          "target": "right-rail-rung_PRG_SortingLine_9ae0c9e2-4ed9-4091-ac0e-c949f79bf663",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1_xProductBusy"
        },
        {
          "id": "e_VARIABLE_922b4419-4d51-4e27-bddd-b2be13f8a3cd_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1__output_xProductPresent",
          "source": "VARIABLE_922b4419-4d51-4e27-bddd-b2be13f8a3cd",
          "target": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
          "sourceHandle": "output",
          "targetHandle": "xProductPresent"
        },
        {
          "id": "e_VARIABLE_7322819e-ec70-4ccf-b63a-263fe93ced62_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1__output_xHeightLow",
          "source": "VARIABLE_7322819e-ec70-4ccf-b63a-263fe93ced62",
          "target": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
          "sourceHandle": "output",
          "targetHandle": "xHeightLow"
        },
        {
          "id": "e_VARIABLE_193b1478-b144-4b09-b28a-9b29e4a84e29_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1__output_xHeightHigh",
          "source": "VARIABLE_193b1478-b144-4b09-b28a-9b29e4a84e29",
          "target": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
          "sourceHandle": "output",
          "targetHandle": "xHeightHigh"
        },
        {
          "id": "e_VARIABLE_3c7b6ef6-f53e-463c-8db8-baf390513864_BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1__output_xReset",
          "source": "VARIABLE_3c7b6ef6-f53e-463c-8db8-baf390513864",
          "target": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
          "sourceHandle": "output",
          "targetHandle": "xReset"
        }
      ],
      "selectedNodes": [],
      "handleBranches": [
        {
          "blockId": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
          "handleId": "xProductComplete",
          "direction": "output",
          "nodeIds": [
            "COIL_88136e9e-0f73-42cd-8308-addb7be0bb63"
          ]
        },
        {
          "blockId": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
          "handleId": "xMeasuredLow",
          "direction": "output",
          "nodeIds": [
            "COIL_976fd2c6-7d5d-475f-afda-5c5e3fe979b0"
          ]
        },
        {
          "blockId": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
          "handleId": "xMeasuredHigh",
          "direction": "output",
          "nodeIds": [
            "COIL_11946e31-59a7-409a-9862-3c6d82efcddf"
          ]
        },
        {
          "blockId": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
          "handleId": "xMeasurementFault",
          "direction": "output",
          "nodeIds": [
            "COIL_0981a11e-48a7-4da6-ba3d-b8c16407ac77"
          ]
        },
        {
          "blockId": "BLOCK_75f78ef7-0e91-4c5c-b148-9afeb99780b1",
          "handleId": "xProductBusy",
          "direction": "output",
          "nodeIds": [
            "COIL_c8b70cb5-dc3a-42e2-a3c8-8ba6e59f4156"
          ]
        }
      ]
    },
    {
      "id": "rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18",
      "comment": "",
      "defaultBounds": [
        680.8,
        416.2
      ],
      "reactFlowViewport": [
        680.8,
        436.2
      ],
      "nodes": [
        {
          "id": "left-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "id": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xProductPresent",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 103.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "id": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xHeightLow",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 164.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 225.2
                },
                "id": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xHeightHigh",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 225.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 286.2
                },
                "id": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xMeasurementFault",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 286.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 347.2
                },
                "id": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xReset",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 347.2,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "id": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xProductPresent",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 103.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "id": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xHeightLow",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 164.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 225.2
                },
                "id": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xHeightHigh",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 225.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 286.2
                },
                "id": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xMeasurementFault",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 286.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 347.2
                },
                "id": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xReset",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 347.2,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "4283330",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 416.2,
          "measured": {
            "width": 0,
            "height": 416.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "type": "block",
          "position": {
            "x": 172.39999999999998,
            "y": 24.200000000000003
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 172.39999999999998,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 172.39999999999998,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
                },
                "id": "xProductPresent",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 172.39999999999998,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 140
                },
                "id": "xHeightLow",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 172.39999999999998,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 201
                },
                "id": "xHeightHigh",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 172.39999999999998,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 262
                },
                "id": "xMeasurementFault",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 172.39999999999998,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 323
                },
                "id": "xReset",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 472.4,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 300,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 472.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 300,
                  "y": 79
                },
                "id": "xSmallProduct",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 472.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 300,
                  "y": 140
                },
                "id": "xMediumProduct",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 472.4,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 300,
                  "y": 201
                },
                "id": "xLargeProduct",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 472.4,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 300,
                  "y": 262
                },
                "id": "xClassificationValid",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 472.4,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 300,
                  "y": 323
                },
                "id": "xSensorCombinationFault",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 472.4,
                  "y": 378.2
                },
                "relPosition": {
                  "x": 300,
                  "y": 354
                },
                "id": "iProductClass",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 276,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 172.39999999999998,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 172.39999999999998,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
                },
                "id": "xProductPresent",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 172.39999999999998,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 140
                },
                "id": "xHeightLow",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 172.39999999999998,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 201
                },
                "id": "xHeightHigh",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 172.39999999999998,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 262
                },
                "id": "xMeasurementFault",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 172.39999999999998,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 323
                },
                "id": "xReset",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 472.4,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 300,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 472.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 300,
                  "y": 79
                },
                "id": "xSmallProduct",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 472.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 300,
                  "y": 140
                },
                "id": "xMediumProduct",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 472.4,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 300,
                  "y": 201
                },
                "id": "xLargeProduct",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 472.4,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 300,
                  "y": 262
                },
                "id": "xClassificationValid",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 472.4,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 300,
                  "y": 323
                },
                "id": "xSensorCombinationFault",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 472.4,
                  "y": 378.2
                },
                "relPosition": {
                  "x": 300,
                  "y": 354
                },
                "id": "iProductClass",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 276,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 172.39999999999998,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 472.4,
                "y": 52.2
              },
              "relPosition": {
                "x": 300,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "4212662",
            "variant": {
              "name": "FB_ProductClassifier",
              "documentation": "",
              "type": "function-block",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "xProductPresent",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xHeightLow",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xHeightHigh",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xSmallProduct",
                  "class": "output",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xMediumProduct",
                  "class": "output",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xLargeProduct",
                  "class": "output",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xClassificationValid",
                  "class": "output",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xSensorCombinationFault",
                  "class": "output",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "iProductClass",
                  "class": "output",
                  "type": {
                    "value": "INT",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "0 = Sınıflandırma yok 1 = Küçük 2 = Orta 3 = Büyük",
                  "debug": false
                },
                {
                  "name": "xMeasurementFault",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xReset",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              ]
            },
            "variable": {
              "name": "FB_PRODUCTCLASSIFIER0",
              "class": "local",
              "type": {
                "definition": "derived",
                "value": "FB_ProductClassifier"
              },
              "location": "",
              "initialValue": null,
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "iProductClass",
                "type": "output",
                "variable": {
                  "id": "bcd33299-370b-4bcf-a9e5-e70e0de42cde",
                  "name": "iProductClass",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 300,
          "height": 380,
          "measured": {
            "width": 300,
            "height": 380
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18",
          "type": "powerRail",
          "position": {
            "x": 680.8,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 680.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 680.8,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "id": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xSmallProduct",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 103.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 680.8,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "id": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xMediumProduct",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 164.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 680.8,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 225.2
                },
                "id": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xLargeProduct",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 225.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 680.8,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 286.2
                },
                "id": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xClassificationValid",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 286.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 680.8,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 347.2
                },
                "id": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xSensorCombinationFault",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 347.2,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 680.8,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 680.8,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "id": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xSmallProduct",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 103.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 680.8,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "id": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xMediumProduct",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 164.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 680.8,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 225.2
                },
                "id": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xLargeProduct",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 225.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 680.8,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 286.2
                },
                "id": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xClassificationValid",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 286.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 680.8,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 347.2
                },
                "id": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xSensorCombinationFault",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 347.2,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 680.8,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "6836697",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 416.2,
          "measured": {
            "width": 0,
            "height": 416.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_8ff6ba8d-628e-4a97-a964-3d2a2e50ac19",
          "type": "contact",
          "position": {
            "x": 58.599999999999994,
            "y": 96.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 58.599999999999994,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 80.6,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 58.599999999999994,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 80.6,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 58.599999999999994,
                "y": 103.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 80.6,
                "y": 103.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "7981842",
            "variable": {
              "id": "",
              "name": "xProductComplete",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
              "handleId": "xProductPresent",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_3fb34fbf-94da-4657-a845-7e2bc5fd33f2",
          "type": "contact",
          "position": {
            "x": 40.599999999999994,
            "y": 157.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 40.599999999999994,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 62.599999999999994,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 40.599999999999994,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 62.599999999999994,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 40.599999999999994,
                "y": 164.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 62.599999999999994,
                "y": 164.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "2732307",
            "variable": {
              "id": "",
              "name": "xMeasureLow",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
              "handleId": "xHeightLow",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_3a5a5bf0-3523-4886-9929-22e82a277c6c",
          "type": "contact",
          "position": {
            "x": 44.199999999999996,
            "y": 218.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 44.199999999999996,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 66.19999999999999,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 44.199999999999996,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 66.19999999999999,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 44.199999999999996,
                "y": 225.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 66.19999999999999,
                "y": 225.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "2704493",
            "variable": {
              "id": "",
              "name": "xMeasureHigh",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
              "handleId": "xHeightHigh",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_fd968d1f-64d9-43a2-8c2d-74733e2c5448",
          "type": "coil",
          "position": {
            "x": 578.5999999999999,
            "y": 96.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 578.5999999999999,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 600.5999999999999,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 578.5999999999999,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 600.5999999999999,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 578.5999999999999,
                "y": 103.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 600.5999999999999,
                "y": 103.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "4792145",
            "variable": {
              "id": "feaf078b-e0b4-4982-850c-872c907fb03c",
              "name": "xSmallProduct",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
              "handleId": "xSmallProduct",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_736d1138-d4d8-4fc0-ac9f-8a550c2907d2",
          "type": "coil",
          "position": {
            "x": 578.5999999999999,
            "y": 157.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 578.5999999999999,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 600.5999999999999,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 578.5999999999999,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 600.5999999999999,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 578.5999999999999,
                "y": 164.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 600.5999999999999,
                "y": 164.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "7563187",
            "variable": {
              "id": "438446d5-0e73-4cf9-8576-da2eee746e35",
              "name": "xMediumProduct",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
              "handleId": "xMediumProduct",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_f8e95795-7937-4ca3-8ee3-61c5e86a6cfa",
          "type": "coil",
          "position": {
            "x": 578.5999999999999,
            "y": 218.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 578.5999999999999,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 600.5999999999999,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 578.5999999999999,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 600.5999999999999,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 578.5999999999999,
                "y": 225.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 600.5999999999999,
                "y": 225.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "7070589",
            "variable": {
              "id": "698be154-34fd-4516-bb53-108981a2803d",
              "name": "xLargeProduct",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
              "handleId": "xLargeProduct",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_814b7e20-e7c7-43d0-b58b-6a80ab4844e4",
          "type": "coil",
          "position": {
            "x": 578.5999999999999,
            "y": 279.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 578.5999999999999,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 600.5999999999999,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 578.5999999999999,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 600.5999999999999,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 578.5999999999999,
                "y": 286.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 600.5999999999999,
                "y": 286.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "2898565",
            "variable": {
              "id": "02c94e61-5ff5-4c4f-808a-702c9b67eecc",
              "name": "xClassificationValid",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
              "handleId": "xClassificationValid",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_21ebca36-3b9b-4aa6-873e-bbae7445b49c",
          "type": "coil",
          "position": {
            "x": 578.5999999999999,
            "y": 340.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 578.5999999999999,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 600.5999999999999,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 578.5999999999999,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 600.5999999999999,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 578.5999999999999,
                "y": 347.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 600.5999999999999,
                "y": 347.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "6877497",
            "variable": {
              "id": "ad371d17-dcb0-469b-bb38-5da5a66d18ba",
              "name": "xSensorCombinatedFault",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
              "handleId": "xSensorCombinationFault",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_78c4cda9-7fc6-463f-a523-09042a58b498",
          "type": "contact",
          "position": {
            "x": 62.19999999999999,
            "y": 279.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 62.19999999999999,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 84.19999999999999,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 62.19999999999999,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 84.19999999999999,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 62.19999999999999,
                "y": 286.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 84.19999999999999,
                "y": 286.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "7412232",
            "variable": {
              "id": "",
              "name": "xMeasurementFault",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
              "handleId": "xMeasurementFault",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_62c158ad-b0c4-4301-a270-698018ded7bf",
          "type": "contact",
          "position": {
            "x": 55,
            "y": 340.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 55,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 77,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 55,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 77,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 55,
                "y": 347.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 77,
                "y": 347.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "2642937",
            "variable": {
              "id": "",
              "name": "xDetectionReset",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
              "handleId": "xReset",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_8093d06b-de63-4fb3-8c2a-8f2408f70d16",
          "type": "variable",
          "position": {
            "x": 484.4,
            "y": 369.2
          },
          "width": 182.39999999999998,
          "height": 31,
          "measured": {
            "width": 182.39999999999998,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 484.4,
                  "y": 378.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 484.4,
                  "y": 378.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 484.4,
                "y": 378.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "4492617",
            "variable": {
              "id": "bcd33299-370b-4bcf-a9e5-e70e0de42cde",
              "name": "iProductClass",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
              "handleId": "iProductClass",
              "variableType": {
                "name": "iProductClass",
                "class": "output",
                "type": {
                  "value": "INT",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "0 = Sınıflandırma yok 1 = Küçük 2 = Orta 3 = Büyük",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e__left-rail_???",
          "source": "left-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18",
          "target": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_right-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18__???_right-rail",
          "source": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "target": "right-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xProductPresent-CONTACT_8ff6ba8d-628e-4a97-a964-3d2a2e50ac19input",
          "source": "left-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18",
          "target": "CONTACT_8ff6ba8d-628e-4a97-a964-3d2a2e50ac19",
          "sourceHandle": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xProductPresent",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_8ff6ba8d-628e-4a97-a964-3d2a2e50ac19output-BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2exProductPresent",
          "source": "CONTACT_8ff6ba8d-628e-4a97-a964-3d2a2e50ac19",
          "target": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "sourceHandle": "output",
          "targetHandle": "xProductPresent"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xHeightLow-CONTACT_3fb34fbf-94da-4657-a845-7e2bc5fd33f2input",
          "source": "left-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18",
          "target": "CONTACT_3fb34fbf-94da-4657-a845-7e2bc5fd33f2",
          "sourceHandle": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xHeightLow",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_3fb34fbf-94da-4657-a845-7e2bc5fd33f2output-BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2exHeightLow",
          "source": "CONTACT_3fb34fbf-94da-4657-a845-7e2bc5fd33f2",
          "target": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "sourceHandle": "output",
          "targetHandle": "xHeightLow"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xHeightHigh-CONTACT_3a5a5bf0-3523-4886-9929-22e82a277c6cinput",
          "source": "left-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18",
          "target": "CONTACT_3a5a5bf0-3523-4886-9929-22e82a277c6c",
          "sourceHandle": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xHeightHigh",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_3a5a5bf0-3523-4886-9929-22e82a277c6coutput-BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2exHeightHigh",
          "source": "CONTACT_3a5a5bf0-3523-4886-9929-22e82a277c6c",
          "target": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "sourceHandle": "output",
          "targetHandle": "xHeightHigh"
        },
        {
          "id": "reactflow__edge-BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2exSmallProduct-COIL_fd968d1f-64d9-43a2-8c2d-74733e2c5448input",
          "source": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "target": "COIL_fd968d1f-64d9-43a2-8c2d-74733e2c5448",
          "sourceHandle": "xSmallProduct",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-COIL_fd968d1f-64d9-43a2-8c2d-74733e2c5448output-right-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xSmallProduct",
          "source": "COIL_fd968d1f-64d9-43a2-8c2d-74733e2c5448",
          "target": "right-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xSmallProduct"
        },
        {
          "id": "reactflow__edge-BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2exMediumProduct-COIL_736d1138-d4d8-4fc0-ac9f-8a550c2907d2input",
          "source": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "target": "COIL_736d1138-d4d8-4fc0-ac9f-8a550c2907d2",
          "sourceHandle": "xMediumProduct",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-COIL_736d1138-d4d8-4fc0-ac9f-8a550c2907d2output-right-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xMediumProduct",
          "source": "COIL_736d1138-d4d8-4fc0-ac9f-8a550c2907d2",
          "target": "right-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xMediumProduct"
        },
        {
          "id": "reactflow__edge-BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2exLargeProduct-COIL_f8e95795-7937-4ca3-8ee3-61c5e86a6cfainput",
          "source": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "target": "COIL_f8e95795-7937-4ca3-8ee3-61c5e86a6cfa",
          "sourceHandle": "xLargeProduct",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-COIL_f8e95795-7937-4ca3-8ee3-61c5e86a6cfaoutput-right-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xLargeProduct",
          "source": "COIL_f8e95795-7937-4ca3-8ee3-61c5e86a6cfa",
          "target": "right-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xLargeProduct"
        },
        {
          "id": "reactflow__edge-BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2exClassificationValid-COIL_814b7e20-e7c7-43d0-b58b-6a80ab4844e4input",
          "source": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "target": "COIL_814b7e20-e7c7-43d0-b58b-6a80ab4844e4",
          "sourceHandle": "xClassificationValid",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-COIL_814b7e20-e7c7-43d0-b58b-6a80ab4844e4output-right-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xClassificationValid",
          "source": "COIL_814b7e20-e7c7-43d0-b58b-6a80ab4844e4",
          "target": "right-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xClassificationValid"
        },
        {
          "id": "reactflow__edge-BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2exSensorCombinationFault-COIL_21ebca36-3b9b-4aa6-873e-bbae7445b49cinput",
          "source": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "target": "COIL_21ebca36-3b9b-4aa6-873e-bbae7445b49c",
          "sourceHandle": "xSensorCombinationFault",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-COIL_21ebca36-3b9b-4aa6-873e-bbae7445b49coutput-right-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xSensorCombinationFault",
          "source": "COIL_21ebca36-3b9b-4aa6-873e-bbae7445b49c",
          "target": "right-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xSensorCombinationFault"
        },
        {
          "id": "e_left-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18_CONTACT_78c4cda9-7fc6-463f-a523-09042a58b498__branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xMeasurementFault_input",
          "source": "left-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18",
          "target": "CONTACT_78c4cda9-7fc6-463f-a523-09042a58b498",
          "sourceHandle": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xMeasurementFault",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_78c4cda9-7fc6-463f-a523-09042a58b498_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e__output_xMeasurementFault",
          "source": "CONTACT_78c4cda9-7fc6-463f-a523-09042a58b498",
          "target": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "sourceHandle": "output",
          "targetHandle": "xMeasurementFault"
        },
        {
          "id": "e_left-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18_CONTACT_62c158ad-b0c4-4301-a270-698018ded7bf__branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xReset_input",
          "source": "left-rail-rung_PRG_SortingLine_d81914b3-2761-4f56-ba17-2b4c69a39b18",
          "target": "CONTACT_62c158ad-b0c4-4301-a270-698018ded7bf",
          "sourceHandle": "branch_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_xReset",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_62c158ad-b0c4-4301-a270-698018ded7bf_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e__output_xReset",
          "source": "CONTACT_62c158ad-b0c4-4301-a270-698018ded7bf",
          "target": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "sourceHandle": "output",
          "targetHandle": "xReset"
        },
        {
          "id": "e_BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e_VARIABLE_8093d06b-de63-4fb3-8c2a-8f2408f70d16__iProductClass_input",
          "source": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "target": "VARIABLE_8093d06b-de63-4fb3-8c2a-8f2408f70d16",
          "sourceHandle": "iProductClass",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": [],
      "handleBranches": [
        {
          "blockId": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "handleId": "xProductPresent",
          "direction": "input",
          "nodeIds": [
            "CONTACT_8ff6ba8d-628e-4a97-a964-3d2a2e50ac19"
          ]
        },
        {
          "blockId": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "handleId": "xHeightLow",
          "direction": "input",
          "nodeIds": [
            "CONTACT_3fb34fbf-94da-4657-a845-7e2bc5fd33f2"
          ]
        },
        {
          "blockId": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "handleId": "xHeightHigh",
          "direction": "input",
          "nodeIds": [
            "CONTACT_3a5a5bf0-3523-4886-9929-22e82a277c6c"
          ]
        },
        {
          "blockId": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "handleId": "xSmallProduct",
          "direction": "output",
          "nodeIds": [
            "COIL_fd968d1f-64d9-43a2-8c2d-74733e2c5448"
          ]
        },
        {
          "blockId": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "handleId": "xMediumProduct",
          "direction": "output",
          "nodeIds": [
            "COIL_736d1138-d4d8-4fc0-ac9f-8a550c2907d2"
          ]
        },
        {
          "blockId": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "handleId": "xLargeProduct",
          "direction": "output",
          "nodeIds": [
            "COIL_f8e95795-7937-4ca3-8ee3-61c5e86a6cfa"
          ]
        },
        {
          "blockId": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "handleId": "xClassificationValid",
          "direction": "output",
          "nodeIds": [
            "COIL_814b7e20-e7c7-43d0-b58b-6a80ab4844e4"
          ]
        },
        {
          "blockId": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "handleId": "xSensorCombinationFault",
          "direction": "output",
          "nodeIds": [
            "COIL_21ebca36-3b9b-4aa6-873e-bbae7445b49c"
          ]
        },
        {
          "blockId": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "handleId": "xMeasurementFault",
          "direction": "input",
          "nodeIds": [
            "CONTACT_78c4cda9-7fc6-463f-a523-09042a58b498"
          ]
        },
        {
          "blockId": "BLOCK_3faa0c51-624c-4c66-b771-8acbf8a34d2e",
          "handleId": "xReset",
          "direction": "input",
          "nodeIds": [
            "CONTACT_62c158ad-b0c4-4301-a270-698018ded7bf"
          ]
        }
      ]
    },
    {
      "id": "rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544",
      "comment": "",
      "defaultBounds": [
        674.2,
        652.2
      ],
      "reactFlowViewport": [
        674.2,
        672.2
      ],
      "nodes": [
        {
          "id": "left-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xEnable",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 103.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xReset",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 164.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 237.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 237.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xClassificationValid",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 225.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 371.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 371.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xAtPusherA",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 347.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 432.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 432.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xAtPusherB",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 408.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 493.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 493.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xExitSmall",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 469.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 566.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 566.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xExitMedium",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 530.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 627.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 627.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xExitLarge",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 591.2,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xEnable",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 103.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xReset",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 164.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 237.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 237.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xClassificationValid",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 225.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 371.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 371.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xAtPusherA",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 347.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 432.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 432.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xAtPusherB",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 408.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 493.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 493.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xExitSmall",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 469.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 566.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 566.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xExitMedium",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 530.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 627.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 627.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xExitLarge",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 591.2,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "6793278",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 652.2,
          "measured": {
            "width": 0,
            "height": 652.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "type": "block",
          "position": {
            "x": 194,
            "y": 24.200000000000003
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 194,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 194,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
                },
                "id": "xEnable",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 194,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 140
                },
                "id": "xReset",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 194,
                  "y": 237.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 213
                },
                "id": "xClassificationValid",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 194,
                  "y": 298.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 274
                },
                "id": "iProductClass",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 194,
                  "y": 371.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 347
                },
                "id": "xAtPusherA",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 194,
                  "y": 432.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 408
                },
                "id": "xAtPusherB",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 276,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 194,
                  "y": 493.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 469
                },
                "id": "xExitSmall",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 316,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 194,
                  "y": 566.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 542
                },
                "id": "xExitMedium",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 356,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 194,
                  "y": 627.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 603
                },
                "id": "xExitLarge",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 396,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 487.4,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 293.4,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 487.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 293.4,
                  "y": 79
                },
                "id": "iState",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 487.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 293.4,
                  "y": 140
                },
                "id": "iTrackedClass",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 487.4,
                  "y": 237.2
                },
                "relPosition": {
                  "x": 293.4,
                  "y": 213
                },
                "id": "xTrackingBusy",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 487.4,
                  "y": 298.2
                },
                "relPosition": {
                  "x": 293.4,
                  "y": 274
                },
                "id": "xSortARequest",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 487.4,
                  "y": 371.2
                },
                "relPosition": {
                  "x": 293.4,
                  "y": 347
                },
                "id": "xSortBRequest",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 487.4,
                  "y": 432.2
                },
                "relPosition": {
                  "x": 293.4,
                  "y": 408
                },
                "id": "xProductSortedPulse",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 276,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 487.4,
                  "y": 493.2
                },
                "relPosition": {
                  "x": 293.4,
                  "y": 469
                },
                "id": "iLastSortedClass",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 316,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 487.4,
                  "y": 566.2
                },
                "relPosition": {
                  "x": 293.4,
                  "y": 542
                },
                "id": "xTrackingFault",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 356,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 194,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 194,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
                },
                "id": "xEnable",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 194,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 140
                },
                "id": "xReset",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 194,
                  "y": 237.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 213
                },
                "id": "xClassificationValid",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 194,
                  "y": 298.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 274
                },
                "id": "iProductClass",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 194,
                  "y": 371.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 347
                },
                "id": "xAtPusherA",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 194,
                  "y": 432.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 408
                },
                "id": "xAtPusherB",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 276,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 194,
                  "y": 493.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 469
                },
                "id": "xExitSmall",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 316,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 194,
                  "y": 566.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 542
                },
                "id": "xExitMedium",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 356,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 194,
                  "y": 627.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 603
                },
                "id": "xExitLarge",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 396,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 487.4,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 293.4,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 487.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 293.4,
                  "y": 79
                },
                "id": "iState",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 487.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 293.4,
                  "y": 140
                },
                "id": "iTrackedClass",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 487.4,
                  "y": 237.2
                },
                "relPosition": {
                  "x": 293.4,
                  "y": 213
                },
                "id": "xTrackingBusy",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 487.4,
                  "y": 298.2
                },
                "relPosition": {
                  "x": 293.4,
                  "y": 274
                },
                "id": "xSortARequest",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 487.4,
                  "y": 371.2
                },
                "relPosition": {
                  "x": 293.4,
                  "y": 347
                },
                "id": "xSortBRequest",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 487.4,
                  "y": 432.2
                },
                "relPosition": {
                  "x": 293.4,
                  "y": 408
                },
                "id": "xProductSortedPulse",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 276,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 487.4,
                  "y": 493.2
                },
                "relPosition": {
                  "x": 293.4,
                  "y": 469
                },
                "id": "iLastSortedClass",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 316,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 487.4,
                  "y": 566.2
                },
                "relPosition": {
                  "x": 293.4,
                  "y": 542
                },
                "id": "xTrackingFault",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 356,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 194,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 487.4,
                "y": 52.2
              },
              "relPosition": {
                "x": 293.4,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "8483616",
            "variant": {
              "name": "FB_ProductTracker",
              "documentation": "",
              "type": "function-block",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "rtrigExitSmall",
                  "class": "local",
                  "type": {
                    "value": "R_TRIG",
                    "definition": "derived"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "rtrigExitMedium",
                  "class": "local",
                  "type": {
                    "value": "R_TRIG",
                    "definition": "derived"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "rtrigExitLarge",
                  "class": "local",
                  "type": {
                    "value": "R_TRIG",
                    "definition": "derived"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xEnable",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xReset",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xClassificationValid",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "iProductClass",
                  "class": "input",
                  "type": {
                    "value": "INT",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xAtPusherA",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xAtPusherB",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xExitSmall",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xExitMedium",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xExitLarge",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "iState",
                  "class": "output",
                  "type": {
                    "value": "INT",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "iTrackedClass",
                  "class": "output",
                  "type": {
                    "value": "INT",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xTrackingBusy",
                  "class": "output",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xSortARequest",
                  "class": "output",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xSortBRequest",
                  "class": "output",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xProductSortedPulse",
                  "class": "output",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "iLastSortedClass",
                  "class": "output",
                  "type": {
                    "value": "INT",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xTrackingFault",
                  "class": "output",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              ]
            },
            "variable": {
              "id": "a540da2d-d96b-469d-a3f0-62922ca516a6",
              "name": "FB_PRODUCTTRACKER0",
              "type": {
                "definition": "derived",
                "value": "FB_ProductTracker"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "iProductClass",
                "type": "input",
                "variable": {
                  "name": "iProductClass",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "iState",
                "type": "output",
                "variable": {
                  "id": "57afcc21-0f00-40e1-a059-3b23c1f02b7a",
                  "name": "iTrackerState",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "iTrackedClass",
                "type": "output",
                "variable": {
                  "id": "5e1a1849-42a2-4240-bd24-5e0e79634783",
                  "name": "iTrackedClass",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "iLastSortedClass",
                "type": "output",
                "variable": {
                  "id": "5f64c976-38ae-4491-adeb-bd53111bee42",
                  "name": "iLastSortedClass",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 293.4,
          "height": 616,
          "measured": {
            "width": 293.4,
            "height": 616
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544",
          "type": "powerRail",
          "position": {
            "x": 674.2,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 674.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 674.2,
                  "y": 237.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 237.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xTrackingBusy",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 225.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 674.2,
                  "y": 298.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 298.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xSortARequest",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 286.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 674.2,
                  "y": 371.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 371.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xSortBRequest",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 347.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 674.2,
                  "y": 432.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 432.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xProductSortedPulse",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 408.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 674.2,
                  "y": 566.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 566.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xTrackingFault",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 530.2,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 674.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 674.2,
                  "y": 237.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 237.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xTrackingBusy",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 225.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 674.2,
                  "y": 298.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 298.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xSortARequest",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 286.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 674.2,
                  "y": 371.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 371.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xSortBRequest",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 347.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 674.2,
                  "y": 432.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 432.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xProductSortedPulse",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 408.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 674.2,
                  "y": 566.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 566.2
                },
                "id": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xTrackingFault",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 530.2,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 674.2,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "7308719",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 652.2,
          "measured": {
            "width": 0,
            "height": 652.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_b98aeea9-0982-4b99-b676-0052309c3651",
          "type": "contact",
          "position": {
            "x": 51.400000000000006,
            "y": 96.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 51.400000000000006,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 73.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 51.400000000000006,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 73.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 51.400000000000006,
                "y": 103.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 73.4,
                "y": 103.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "6777352",
            "variable": {
              "id": "",
              "name": "xAutoRunActive",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
              "handleId": "xEnable",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_0acda192-f8ef-4ba9-822b-0c4ae00f22f8",
          "type": "contact",
          "position": {
            "x": 55,
            "y": 157.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 55,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 77,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 55,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 77,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 55,
                "y": 164.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 77,
                "y": 164.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "1639302",
            "variable": {
              "id": "",
              "name": "xDetectionReset",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
              "handleId": "xReset",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_64574b9f-c4fa-4d53-98a1-615379d065c9",
          "type": "contact",
          "position": {
            "x": 73,
            "y": 230.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 73,
                  "y": 237.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 95,
                  "y": 237.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 73,
                  "y": 237.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 95,
                  "y": 237.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 73,
                "y": 237.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 95,
                "y": 237.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "9739891",
            "variable": {
              "id": "",
              "name": "xClassificationValid",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
              "handleId": "xClassificationValid",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_e6c981ec-0c36-42d0-82a7-350784873c8e",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 364.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 37,
                  "y": 371.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 59,
                  "y": 371.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 37,
                  "y": 371.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 59,
                  "y": 371.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 37,
                "y": 371.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 59,
                "y": 371.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "9129509",
            "variable": {
              "id": "26b5d2f6-cbe7-4029-853d-7cb9e44ad257",
              "name": "xAtPusherA",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
              "handleId": "xAtPusherA",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_33369de4-6827-492b-8226-0a1757c116f1",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 425.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 37,
                  "y": 432.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 59,
                  "y": 432.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 37,
                  "y": 432.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 59,
                  "y": 432.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 37,
                "y": 432.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 59,
                "y": 432.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "10035118",
            "variable": {
              "id": "596603da-2259-4c11-bd2e-84752ac3737d",
              "name": "xAtPusherB",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
              "handleId": "xAtPusherB",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_b52f74ea-74d1-4c26-bafc-ad2f03867abe",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 486.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 37,
                  "y": 493.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 59,
                  "y": 493.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 37,
                  "y": 493.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 59,
                  "y": 493.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 37,
                "y": 493.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 59,
                "y": 493.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "9515285",
            "variable": {
              "id": "6b2bb116-c59c-4fe9-bda9-15565853f371",
              "name": "xExitSmall",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
              "handleId": "xExitSmall",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_a74c2433-41a3-4297-8d1e-e25caab63193",
          "type": "contact",
          "position": {
            "x": 40.599999999999994,
            "y": 559.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 40.599999999999994,
                  "y": 566.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 62.599999999999994,
                  "y": 566.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 40.599999999999994,
                  "y": 566.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 62.599999999999994,
                  "y": 566.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 40.599999999999994,
                "y": 566.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 62.599999999999994,
                "y": 566.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "5506116",
            "variable": {
              "id": "61a3bb5a-8cc9-4671-a291-4dc79b3f5beb",
              "name": "xExitMedium",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
              "handleId": "xExitMedium",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_c143c0c8-d797-4445-a7eb-60d06aed9eea",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 620.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 37,
                  "y": 627.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 59,
                  "y": 627.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 37,
                  "y": 627.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 59,
                  "y": 627.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 37,
                "y": 627.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 59,
                "y": 627.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "5531905",
            "variable": {
              "id": "b56591b8-7358-4868-a4fc-0ecfeadee063",
              "name": "xExitLarge",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
              "handleId": "xExitLarge",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_d9bd5570-cf18-4451-8628-ce7b6225458f",
          "type": "coil",
          "position": {
            "x": 582.8,
            "y": 230.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 582.8,
                  "y": 237.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 604.8,
                  "y": 237.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 582.8,
                  "y": 237.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 604.8,
                  "y": 237.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 582.8,
                "y": 237.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 604.8,
                "y": 237.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "1443540",
            "variable": {
              "id": "4ef88d78-aaa7-4ee6-b376-d79df70bf78f",
              "name": "xTrackingBusy",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
              "handleId": "xTrackingBusy",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_d0efb2eb-56fa-4178-9cb4-67b02d984661",
          "type": "coil",
          "position": {
            "x": 582.8,
            "y": 291.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 582.8,
                  "y": 298.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 604.8,
                  "y": 298.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 582.8,
                  "y": 298.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 604.8,
                  "y": 298.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 582.8,
                "y": 298.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 604.8,
                "y": 298.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "5874774",
            "variable": {
              "id": "6c1c174a-63ae-4790-a648-07caa4f3a88b",
              "name": "xSortARequest",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
              "handleId": "xSortARequest",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_5946f3b8-070c-4739-aed0-101782941b53",
          "type": "coil",
          "position": {
            "x": 582.8,
            "y": 364.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 582.8,
                  "y": 371.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 604.8,
                  "y": 371.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 582.8,
                  "y": 371.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 604.8,
                  "y": 371.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 582.8,
                "y": 371.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 604.8,
                "y": 371.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "6032246",
            "variable": {
              "id": "4d4e766c-dc77-4a90-b6dd-76c30b0b71a3",
              "name": "xSortBRequest",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
              "handleId": "xSortBRequest",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_38851555-21c9-4c43-8a08-2da11b1f1978",
          "type": "coil",
          "position": {
            "x": 582.8,
            "y": 425.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 582.8,
                  "y": 432.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 604.8,
                  "y": 432.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 582.8,
                  "y": 432.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 604.8,
                  "y": 432.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 582.8,
                "y": 432.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 604.8,
                "y": 432.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "1726361",
            "variable": {
              "id": "cab0ea68-a2d3-4c30-b295-c9b9909d5d1c",
              "name": "xProductSortedPulse",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
              "handleId": "xProductSortedPulse",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_d9089b6a-46d1-4a02-bfed-5ee103c606ee",
          "type": "coil",
          "position": {
            "x": 582.8,
            "y": 559.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 582.8,
                  "y": 566.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 604.8,
                  "y": 566.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 582.8,
                  "y": 566.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 604.8,
                  "y": 566.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 582.8,
                "y": 566.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 604.8,
                "y": 566.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "6253845",
            "variable": {
              "id": "a1e93dfb-de23-49d4-b6cf-bfa16162e2cd",
              "name": "xTrackingFault",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
              "handleId": "xTrackingFault",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_123cf317-5bab-4ff2-8fdb-7eb8c24fed66",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 289.2
          },
          "width": 168,
          "height": 31,
          "measured": {
            "width": 168,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 182,
                  "y": 298.2
                },
                "relPosition": {
                  "x": 168,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 182,
                  "y": 298.2
                },
                "relPosition": {
                  "x": 168,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 182,
                "y": 298.2
              },
              "relPosition": {
                "x": 168,
                "y": 9
              }
            },
            "numericId": "9115828",
            "variable": {
              "name": "iProductClass",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "location": "",
              "initialValue": null,
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
              "handleId": "iProductClass",
              "variableType": {
                "name": "iProductClass",
                "class": "input",
                "type": {
                  "value": "INT",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_5e01f72d-68f9-4d27-97a9-90b50534dc07",
          "type": "variable",
          "position": {
            "x": 499.4,
            "y": 94.2
          },
          "width": 160.8,
          "height": 31,
          "measured": {
            "width": 160.8,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 499.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 499.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 499.4,
                "y": 103.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "6610411",
            "variable": {
              "id": "57afcc21-0f00-40e1-a059-3b23c1f02b7a",
              "name": "iTrackerState",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
              "handleId": "iState",
              "variableType": {
                "name": "iState",
                "class": "output",
                "type": {
                  "value": "INT",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_105ef8c0-805d-408b-8e5a-ed9ed305927e",
          "type": "variable",
          "position": {
            "x": 499.4,
            "y": 155.2
          },
          "width": 160.8,
          "height": 31,
          "measured": {
            "width": 160.8,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 499.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 499.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 499.4,
                "y": 164.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "10023569",
            "variable": {
              "id": "5e1a1849-42a2-4240-bd24-5e0e79634783",
              "name": "iTrackedClass",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
              "handleId": "iTrackedClass",
              "variableType": {
                "name": "iTrackedClass",
                "class": "output",
                "type": {
                  "value": "INT",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_da60d30b-58be-4ea2-ab5f-bbfd7c3e3e4e",
          "type": "variable",
          "position": {
            "x": 499.4,
            "y": 484.2
          },
          "width": 160.8,
          "height": 31,
          "measured": {
            "width": 160.8,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 499.4,
                  "y": 493.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 499.4,
                  "y": 493.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 499.4,
                "y": 493.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "8587401",
            "variable": {
              "id": "5f64c976-38ae-4491-adeb-bd53111bee42",
              "name": "iLastSortedClass",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
              "handleId": "iLastSortedClass",
              "variableType": {
                "name": "iLastSortedClass",
                "class": "output",
                "type": {
                  "value": "INT",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82__left-rail_???",
          "source": "left-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544",
          "target": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_right-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544__???_right-rail",
          "source": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "target": "right-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xEnable-CONTACT_b98aeea9-0982-4b99-b676-0052309c3651input",
          "source": "left-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544",
          "target": "CONTACT_b98aeea9-0982-4b99-b676-0052309c3651",
          "sourceHandle": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xEnable",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_b98aeea9-0982-4b99-b676-0052309c3651output-BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82xEnable",
          "source": "CONTACT_b98aeea9-0982-4b99-b676-0052309c3651",
          "target": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "sourceHandle": "output",
          "targetHandle": "xEnable"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xReset-CONTACT_0acda192-f8ef-4ba9-822b-0c4ae00f22f8input",
          "source": "left-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544",
          "target": "CONTACT_0acda192-f8ef-4ba9-822b-0c4ae00f22f8",
          "sourceHandle": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xReset",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_0acda192-f8ef-4ba9-822b-0c4ae00f22f8output-BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82xReset",
          "source": "CONTACT_0acda192-f8ef-4ba9-822b-0c4ae00f22f8",
          "target": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "sourceHandle": "output",
          "targetHandle": "xReset"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xClassificationValid-CONTACT_64574b9f-c4fa-4d53-98a1-615379d065c9input",
          "source": "left-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544",
          "target": "CONTACT_64574b9f-c4fa-4d53-98a1-615379d065c9",
          "sourceHandle": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xClassificationValid",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_64574b9f-c4fa-4d53-98a1-615379d065c9output-BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82xClassificationValid",
          "source": "CONTACT_64574b9f-c4fa-4d53-98a1-615379d065c9",
          "target": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "sourceHandle": "output",
          "targetHandle": "xClassificationValid"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xAtPusherA-CONTACT_e6c981ec-0c36-42d0-82a7-350784873c8einput",
          "source": "left-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544",
          "target": "CONTACT_e6c981ec-0c36-42d0-82a7-350784873c8e",
          "sourceHandle": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xAtPusherA",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_e6c981ec-0c36-42d0-82a7-350784873c8eoutput-BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82xAtPusherA",
          "source": "CONTACT_e6c981ec-0c36-42d0-82a7-350784873c8e",
          "target": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "sourceHandle": "output",
          "targetHandle": "xAtPusherA"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xAtPusherB-CONTACT_33369de4-6827-492b-8226-0a1757c116f1input",
          "source": "left-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544",
          "target": "CONTACT_33369de4-6827-492b-8226-0a1757c116f1",
          "sourceHandle": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xAtPusherB",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_33369de4-6827-492b-8226-0a1757c116f1output-BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82xAtPusherB",
          "source": "CONTACT_33369de4-6827-492b-8226-0a1757c116f1",
          "target": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "sourceHandle": "output",
          "targetHandle": "xAtPusherB"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xExitSmall-CONTACT_b52f74ea-74d1-4c26-bafc-ad2f03867abeinput",
          "source": "left-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544",
          "target": "CONTACT_b52f74ea-74d1-4c26-bafc-ad2f03867abe",
          "sourceHandle": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xExitSmall",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_b52f74ea-74d1-4c26-bafc-ad2f03867abeoutput-BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82xExitSmall",
          "source": "CONTACT_b52f74ea-74d1-4c26-bafc-ad2f03867abe",
          "target": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "sourceHandle": "output",
          "targetHandle": "xExitSmall"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xExitMedium-CONTACT_a74c2433-41a3-4297-8d1e-e25caab63193input",
          "source": "left-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544",
          "target": "CONTACT_a74c2433-41a3-4297-8d1e-e25caab63193",
          "sourceHandle": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xExitMedium",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_a74c2433-41a3-4297-8d1e-e25caab63193output-BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82xExitMedium",
          "source": "CONTACT_a74c2433-41a3-4297-8d1e-e25caab63193",
          "target": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "sourceHandle": "output",
          "targetHandle": "xExitMedium"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xExitLarge-CONTACT_c143c0c8-d797-4445-a7eb-60d06aed9eeainput",
          "source": "left-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544",
          "target": "CONTACT_c143c0c8-d797-4445-a7eb-60d06aed9eea",
          "sourceHandle": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xExitLarge",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_c143c0c8-d797-4445-a7eb-60d06aed9eeaoutput-BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82xExitLarge",
          "source": "CONTACT_c143c0c8-d797-4445-a7eb-60d06aed9eea",
          "target": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "sourceHandle": "output",
          "targetHandle": "xExitLarge"
        },
        {
          "id": "reactflow__edge-BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82xSortARequest-COIL_d0efb2eb-56fa-4178-9cb4-67b02d984661input",
          "source": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "target": "COIL_d0efb2eb-56fa-4178-9cb4-67b02d984661",
          "sourceHandle": "xSortARequest",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-COIL_d0efb2eb-56fa-4178-9cb4-67b02d984661output-right-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xSortARequest",
          "source": "COIL_d0efb2eb-56fa-4178-9cb4-67b02d984661",
          "target": "right-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xSortARequest"
        },
        {
          "id": "reactflow__edge-BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82xSortBRequest-COIL_5946f3b8-070c-4739-aed0-101782941b53input",
          "source": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "target": "COIL_5946f3b8-070c-4739-aed0-101782941b53",
          "sourceHandle": "xSortBRequest",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-COIL_5946f3b8-070c-4739-aed0-101782941b53output-right-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xSortBRequest",
          "source": "COIL_5946f3b8-070c-4739-aed0-101782941b53",
          "target": "right-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xSortBRequest"
        },
        {
          "id": "reactflow__edge-BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82xProductSortedPulse-COIL_38851555-21c9-4c43-8a08-2da11b1f1978input",
          "source": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "target": "COIL_38851555-21c9-4c43-8a08-2da11b1f1978",
          "sourceHandle": "xProductSortedPulse",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-COIL_38851555-21c9-4c43-8a08-2da11b1f1978output-right-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xProductSortedPulse",
          "source": "COIL_38851555-21c9-4c43-8a08-2da11b1f1978",
          "target": "right-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xProductSortedPulse"
        },
        {
          "id": "reactflow__edge-BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82xTrackingBusy-COIL_d9bd5570-cf18-4451-8628-ce7b6225458finput",
          "source": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "target": "COIL_d9bd5570-cf18-4451-8628-ce7b6225458f",
          "sourceHandle": "xTrackingBusy",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-COIL_d9bd5570-cf18-4451-8628-ce7b6225458foutput-right-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xTrackingBusy",
          "source": "COIL_d9bd5570-cf18-4451-8628-ce7b6225458f",
          "target": "right-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xTrackingBusy"
        },
        {
          "id": "e_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_COIL_d9089b6a-46d1-4a02-bfed-5ee103c606ee__xTrackingFault_input",
          "source": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "target": "COIL_d9089b6a-46d1-4a02-bfed-5ee103c606ee",
          "sourceHandle": "xTrackingFault",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_d9089b6a-46d1-4a02-bfed-5ee103c606ee_right-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544__output_branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xTrackingFault",
          "source": "COIL_d9089b6a-46d1-4a02-bfed-5ee103c606ee",
          "target": "right-rail-rung_PRG_SortingLine_6c7e5189-1a63-45dd-9e7d-d420110bd544",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_xTrackingFault"
        },
        {
          "id": "e_VARIABLE_123cf317-5bab-4ff2-8fdb-7eb8c24fed66_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82__output_iProductClass",
          "source": "VARIABLE_123cf317-5bab-4ff2-8fdb-7eb8c24fed66",
          "target": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "sourceHandle": "output",
          "targetHandle": "iProductClass"
        },
        {
          "id": "e_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_VARIABLE_5e01f72d-68f9-4d27-97a9-90b50534dc07__iState_input",
          "source": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "target": "VARIABLE_5e01f72d-68f9-4d27-97a9-90b50534dc07",
          "sourceHandle": "iState",
          "targetHandle": "input"
        },
        {
          "id": "e_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_VARIABLE_105ef8c0-805d-408b-8e5a-ed9ed305927e__iTrackedClass_input",
          "source": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "target": "VARIABLE_105ef8c0-805d-408b-8e5a-ed9ed305927e",
          "sourceHandle": "iTrackedClass",
          "targetHandle": "input"
        },
        {
          "id": "e_BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82_VARIABLE_da60d30b-58be-4ea2-ab5f-bbfd7c3e3e4e__iLastSortedClass_input",
          "source": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "target": "VARIABLE_da60d30b-58be-4ea2-ab5f-bbfd7c3e3e4e",
          "sourceHandle": "iLastSortedClass",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": [],
      "handleBranches": [
        {
          "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "handleId": "xEnable",
          "direction": "input",
          "nodeIds": [
            "CONTACT_b98aeea9-0982-4b99-b676-0052309c3651"
          ]
        },
        {
          "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "handleId": "xReset",
          "direction": "input",
          "nodeIds": [
            "CONTACT_0acda192-f8ef-4ba9-822b-0c4ae00f22f8"
          ]
        },
        {
          "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "handleId": "xClassificationValid",
          "direction": "input",
          "nodeIds": [
            "CONTACT_64574b9f-c4fa-4d53-98a1-615379d065c9"
          ]
        },
        {
          "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "handleId": "xAtPusherA",
          "direction": "input",
          "nodeIds": [
            "CONTACT_e6c981ec-0c36-42d0-82a7-350784873c8e"
          ]
        },
        {
          "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "handleId": "xAtPusherB",
          "direction": "input",
          "nodeIds": [
            "CONTACT_33369de4-6827-492b-8226-0a1757c116f1"
          ]
        },
        {
          "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "handleId": "xExitSmall",
          "direction": "input",
          "nodeIds": [
            "CONTACT_b52f74ea-74d1-4c26-bafc-ad2f03867abe"
          ]
        },
        {
          "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "handleId": "xExitMedium",
          "direction": "input",
          "nodeIds": [
            "CONTACT_a74c2433-41a3-4297-8d1e-e25caab63193"
          ]
        },
        {
          "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "handleId": "xExitLarge",
          "direction": "input",
          "nodeIds": [
            "CONTACT_c143c0c8-d797-4445-a7eb-60d06aed9eea"
          ]
        },
        {
          "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "handleId": "xTrackingBusy",
          "direction": "output",
          "nodeIds": [
            "COIL_d9bd5570-cf18-4451-8628-ce7b6225458f"
          ]
        },
        {
          "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "handleId": "xSortARequest",
          "direction": "output",
          "nodeIds": [
            "COIL_d0efb2eb-56fa-4178-9cb4-67b02d984661"
          ]
        },
        {
          "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "handleId": "xSortBRequest",
          "direction": "output",
          "nodeIds": [
            "COIL_5946f3b8-070c-4739-aed0-101782941b53"
          ]
        },
        {
          "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "handleId": "xProductSortedPulse",
          "direction": "output",
          "nodeIds": [
            "COIL_38851555-21c9-4c43-8a08-2da11b1f1978"
          ]
        },
        {
          "blockId": "BLOCK_255ab293-6ebe-4ab1-9c07-5304d6e15f82",
          "handleId": "xTrackingFault",
          "direction": "output",
          "nodeIds": [
            "COIL_d9089b6a-46d1-4a02-bfed-5ee103c606ee"
          ]
        }
      ]
    },
    {
      "id": "rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358",
      "comment": "",
      "defaultBounds": [
        537.4,
        447.2
      ],
      "reactFlowViewport": [
        537.4,
        467.2
      ],
      "nodes": [
        {
          "id": "left-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "id": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xEnable",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 103.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "id": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xRequest",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 164.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 225.2
                },
                "id": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xReset",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 225.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 286.2
                },
                "id": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xHomeSensor",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 286.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 347.2
                },
                "id": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xExtendedSensor",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 347.2,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "id": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xEnable",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 103.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "id": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xRequest",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 164.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 225.2
                },
                "id": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xReset",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 225.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 286.2
                },
                "id": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xHomeSensor",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 286.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 347.2
                },
                "id": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xExtendedSensor",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 347.2,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "9216362",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 447.2,
          "measured": {
            "width": 0,
            "height": 447.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "type": "block",
          "position": {
            "x": 165.2,
            "y": 24.200000000000003
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
                },
                "id": "xEnable",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 140
                },
                "id": "xRequest",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 201
                },
                "id": "xReset",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 262
                },
                "id": "xHomeSensor",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 323
                },
                "id": "xExtendedSensor",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 378.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 354
                },
                "id": "tMovementTimeout",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 276,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 79
                },
                "id": "xExtendCmd",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 140
                },
                "id": "xRetractCmd",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 201
                },
                "id": "xBusy",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 262
                },
                "id": "xReady",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 323
                },
                "id": "xFault",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 378.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 354
                },
                "id": "iState",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 276,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 409.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 385
                },
                "id": "iFaultCode",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 316,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
                },
                "id": "xEnable",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 140
                },
                "id": "xRequest",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 201
                },
                "id": "xReset",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 262
                },
                "id": "xHomeSensor",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 323
                },
                "id": "xExtendedSensor",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 378.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 354
                },
                "id": "tMovementTimeout",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 276,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 79
                },
                "id": "xExtendCmd",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 140
                },
                "id": "xRetractCmd",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 201
                },
                "id": "xBusy",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 262
                },
                "id": "xReady",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 323
                },
                "id": "xFault",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 378.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 354
                },
                "id": "iState",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 276,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 409.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 385
                },
                "id": "iFaultCode",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 316,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 165.2,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 379.4,
                "y": 52.2
              },
              "relPosition": {
                "x": 214.2,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "4540845",
            "variant": {
              "name": "FB_PusherControl",
              "documentation": "",
              "type": "function-block",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "tonExtendTimeout",
                  "class": "local",
                  "type": {
                    "value": "TON",
                    "definition": "derived"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "tonRetractTimeout",
                  "class": "local",
                  "type": {
                    "value": "TON",
                    "definition": "derived"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "rtrigRequest",
                  "class": "local",
                  "type": {
                    "value": "R_TRIG",
                    "definition": "derived"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xEnable",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xRequest",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xReset",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xHomeSensor",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xExtendedSensor",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "tMovementTimeout",
                  "class": "input",
                  "type": {
                    "value": "TIME",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xExtendCmd",
                  "class": "output",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xRetractCmd",
                  "class": "output",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xBusy",
                  "class": "output",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xReady",
                  "class": "output",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xFault",
                  "class": "output",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "iState",
                  "class": "output",
                  "type": {
                    "value": "INT",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "iFaultCode",
                  "class": "output",
                  "type": {
                    "value": "INT",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              ]
            },
            "variable": {
              "id": "ef098858-44b4-4fa8-a657-9cd51d0df096",
              "name": "fbPusherA",
              "type": {
                "definition": "derived",
                "value": "FB_PusherControl"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false,
              "initialValue": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "tMovementTimeout",
                "type": "input",
                "variable": {
                  "id": "b98582ea-3dac-46c4-a7ed-7e636c6dee62",
                  "name": "tPusherTimeout",
                  "type": {
                    "definition": "base-type",
                    "value": "TIME"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false,
                  "initialValue": "T#3s"
                }
              },
              {
                "handleId": "iState",
                "type": "output",
                "variable": {
                  "id": "3a39621e-a11f-4ea4-a379-73e1074407c7",
                  "name": "iPusherAState",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "iFaultCode",
                "type": "output",
                "variable": {
                  "id": "092f8a58-7ac6-4a45-8168-b2d79f627194",
                  "name": "iPusherAFaultCode",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 214.2,
          "height": 411,
          "measured": {
            "width": 214.2,
            "height": 411
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358",
          "type": "powerRail",
          "position": {
            "x": 537.4,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "id": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xExtendCmd",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 103.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "id": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xRetractCmd",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 164.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 225.2
                },
                "id": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xBusy",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 225.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 286.2
                },
                "id": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xReady",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 286.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 347.2
                },
                "id": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xFault",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 347.2,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "id": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xExtendCmd",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 103.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "id": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xRetractCmd",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 164.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 225.2
                },
                "id": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xBusy",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 225.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 286.2
                },
                "id": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xReady",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 286.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 347.2
                },
                "id": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xFault",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 347.2,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 537.4,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "7151267",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 447.2,
          "measured": {
            "width": 0,
            "height": 447.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_048b6d1e-8528-486b-b021-340df98b534d",
          "type": "contact",
          "position": {
            "x": 51.400000000000006,
            "y": 96.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 51.400000000000006,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 73.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 51.400000000000006,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 73.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 51.400000000000006,
                "y": 103.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 73.4,
                "y": 103.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "3862581",
            "variable": {
              "id": "",
              "name": "xAutoRunActive",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
              "handleId": "xEnable",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_449ed07d-8834-43c8-bc44-fe791036bc3e",
          "type": "contact",
          "position": {
            "x": 47.8,
            "y": 157.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 47.8,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 69.8,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 47.8,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 69.8,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 47.8,
                "y": 164.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 69.8,
                "y": 164.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "3662515",
            "variable": {
              "id": "",
              "name": "xSortARequest",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
              "handleId": "xRequest",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_a73d4945-c428-4bed-8225-a4dee240f6b9",
          "type": "contact",
          "position": {
            "x": 44.199999999999996,
            "y": 218.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 44.199999999999996,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 66.19999999999999,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 44.199999999999996,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 66.19999999999999,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 44.199999999999996,
                "y": 225.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 66.19999999999999,
                "y": 225.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "999432",
            "variable": {
              "id": "",
              "name": "xPusherReset",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
              "handleId": "xReset",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_3deba6c5-5be2-45dc-8978-8a538be12c40",
          "type": "contact",
          "position": {
            "x": 44.199999999999996,
            "y": 279.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 44.199999999999996,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 66.19999999999999,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 44.199999999999996,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 66.19999999999999,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 44.199999999999996,
                "y": 286.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 66.19999999999999,
                "y": 286.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "1750110",
            "variable": {
              "id": "4aaee593-e3f5-451c-b3a3-ef11b072c92e",
              "name": "xPusherAHome",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
              "handleId": "xHomeSensor",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_a0904fc6-cc56-4eb4-b101-46b478e452d5",
          "type": "contact",
          "position": {
            "x": 58.599999999999994,
            "y": 340.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 58.599999999999994,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 80.6,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 58.599999999999994,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 80.6,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 58.599999999999994,
                "y": 347.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 80.6,
                "y": 347.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "4046422",
            "variable": {
              "id": "e26785de-d513-471f-858b-4f22e2c96dcb",
              "name": "xPusherAExtended",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
              "handleId": "xExtendedSensor",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_f51bc7a2-fb37-43e1-915d-3d9c6d4f2962",
          "type": "coil",
          "position": {
            "x": 460.4,
            "y": 96.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 460.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 482.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 460.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 482.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 460.4,
                "y": 103.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 482.4,
                "y": 103.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "9045956",
            "variable": {
              "id": "",
              "name": "xPusherAExtend",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
              "handleId": "xExtendCmd",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_b53147f3-f096-4841-ad23-dee15de5db6e",
          "type": "coil",
          "position": {
            "x": 460.4,
            "y": 157.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 460.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 482.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 460.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 482.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 460.4,
                "y": 164.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 482.4,
                "y": 164.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "6764228",
            "variable": {
              "id": "91d6826a-5f40-48e7-99a3-270ea2967437",
              "name": "xPusherARetract",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
              "handleId": "xRetractCmd",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_f1ff1efb-fe8f-46ff-bdb1-927f53c2bbca",
          "type": "coil",
          "position": {
            "x": 460.4,
            "y": 218.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 460.4,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 482.4,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 460.4,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 482.4,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 460.4,
                "y": 225.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 482.4,
                "y": 225.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "3632229",
            "variable": {
              "id": "b2c22fa9-5ece-4a61-8f9f-9180548f826b",
              "name": "xPusherABusy",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
              "handleId": "xBusy",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_e2225aad-7aed-44d9-b127-bc0c6392623c",
          "type": "coil",
          "position": {
            "x": 460.4,
            "y": 279.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 460.4,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 482.4,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 460.4,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 482.4,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 460.4,
                "y": 286.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 482.4,
                "y": 286.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "608198",
            "variable": {
              "id": "c7722043-fcef-4028-ab49-47e0df0920d1",
              "name": "xPusherAReady",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
              "handleId": "xReady",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_c7c15cb8-55f4-4ed8-93d1-a01cd5b02174",
          "type": "coil",
          "position": {
            "x": 460.4,
            "y": 340.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 460.4,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 482.4,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 460.4,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 482.4,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 460.4,
                "y": 347.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 482.4,
                "y": 347.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "9152157",
            "variable": {
              "id": "a4e7b18d-fe2a-4c08-af15-021e3a288333",
              "name": "xPusherAFault",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
              "handleId": "xFault",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_9f3d868e-43af-41d9-8430-34ebc7733393",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 369.2
          },
          "width": 139.2,
          "height": 18,
          "measured": {
            "width": 139.2,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 153.2,
                  "y": 378.2
                },
                "relPosition": {
                  "x": 139.2,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 153.2,
                  "y": 378.2
                },
                "relPosition": {
                  "x": 139.2,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 153.2,
                "y": 378.2
              },
              "relPosition": {
                "x": 139.2,
                "y": 9
              }
            },
            "numericId": "2738409",
            "variable": {
              "id": "b98582ea-3dac-46c4-a7ed-7e636c6dee62",
              "name": "tPusherTimeout",
              "type": {
                "definition": "base-type",
                "value": "TIME"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false,
              "initialValue": "T#3s"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
              "handleId": "tMovementTimeout",
              "variableType": {
                "name": "tMovementTimeout",
                "class": "input",
                "type": {
                  "value": "TIME",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_b1cadc05-f8a9-4815-a04f-9013384863e8",
          "type": "variable",
          "position": {
            "x": 391.4,
            "y": 369.2
          },
          "width": 132,
          "height": 31,
          "measured": {
            "width": 132,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 391.4,
                  "y": 378.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 391.4,
                  "y": 378.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 391.4,
                "y": 378.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "2870671",
            "variable": {
              "id": "3a39621e-a11f-4ea4-a379-73e1074407c7",
              "name": "iPusherAState",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
              "handleId": "iState",
              "variableType": {
                "name": "iState",
                "class": "output",
                "type": {
                  "value": "INT",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_cf25254f-5ab2-43e3-a0b9-ceb260107a58",
          "type": "variable",
          "position": {
            "x": 391.4,
            "y": 400.2
          },
          "width": 132,
          "height": 31,
          "measured": {
            "width": 132,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 391.4,
                  "y": 409.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 391.4,
                  "y": 409.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 391.4,
                "y": 409.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "5993089",
            "variable": {
              "id": "092f8a58-7ac6-4a45-8168-b2d79f627194",
              "name": "iPusherAFaultCode",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
              "handleId": "iFaultCode",
              "variableType": {
                "name": "iFaultCode",
                "class": "output",
                "type": {
                  "value": "INT",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215__left-rail_???",
          "source": "left-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358",
          "target": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_right-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358__???_right-rail",
          "source": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "target": "right-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xEnable-CONTACT_048b6d1e-8528-486b-b021-340df98b534dinput",
          "source": "left-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358",
          "target": "CONTACT_048b6d1e-8528-486b-b021-340df98b534d",
          "sourceHandle": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xEnable",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_048b6d1e-8528-486b-b021-340df98b534doutput-BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215xEnable",
          "source": "CONTACT_048b6d1e-8528-486b-b021-340df98b534d",
          "target": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "sourceHandle": "output",
          "targetHandle": "xEnable"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xRequest-CONTACT_449ed07d-8834-43c8-bc44-fe791036bc3einput",
          "source": "left-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358",
          "target": "CONTACT_449ed07d-8834-43c8-bc44-fe791036bc3e",
          "sourceHandle": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xRequest",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_449ed07d-8834-43c8-bc44-fe791036bc3eoutput-BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215xRequest",
          "source": "CONTACT_449ed07d-8834-43c8-bc44-fe791036bc3e",
          "target": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "sourceHandle": "output",
          "targetHandle": "xRequest"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xReset-CONTACT_a73d4945-c428-4bed-8225-a4dee240f6b9input",
          "source": "left-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358",
          "target": "CONTACT_a73d4945-c428-4bed-8225-a4dee240f6b9",
          "sourceHandle": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xReset",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_a73d4945-c428-4bed-8225-a4dee240f6b9output-BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215xReset",
          "source": "CONTACT_a73d4945-c428-4bed-8225-a4dee240f6b9",
          "target": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "sourceHandle": "output",
          "targetHandle": "xReset"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xHomeSensor-CONTACT_3deba6c5-5be2-45dc-8978-8a538be12c40input",
          "source": "left-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358",
          "target": "CONTACT_3deba6c5-5be2-45dc-8978-8a538be12c40",
          "sourceHandle": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xHomeSensor",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_3deba6c5-5be2-45dc-8978-8a538be12c40output-BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215xHomeSensor",
          "source": "CONTACT_3deba6c5-5be2-45dc-8978-8a538be12c40",
          "target": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "sourceHandle": "output",
          "targetHandle": "xHomeSensor"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xExtendedSensor-CONTACT_a0904fc6-cc56-4eb4-b101-46b478e452d5input",
          "source": "left-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358",
          "target": "CONTACT_a0904fc6-cc56-4eb4-b101-46b478e452d5",
          "sourceHandle": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xExtendedSensor",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_a0904fc6-cc56-4eb4-b101-46b478e452d5output-BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215xExtendedSensor",
          "source": "CONTACT_a0904fc6-cc56-4eb4-b101-46b478e452d5",
          "target": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "sourceHandle": "output",
          "targetHandle": "xExtendedSensor"
        },
        {
          "id": "reactflow__edge-BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215xExtendCmd-COIL_f51bc7a2-fb37-43e1-915d-3d9c6d4f2962input",
          "source": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "target": "COIL_f51bc7a2-fb37-43e1-915d-3d9c6d4f2962",
          "sourceHandle": "xExtendCmd",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-COIL_f51bc7a2-fb37-43e1-915d-3d9c6d4f2962output-right-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xExtendCmd",
          "source": "COIL_f51bc7a2-fb37-43e1-915d-3d9c6d4f2962",
          "target": "right-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xExtendCmd"
        },
        {
          "id": "reactflow__edge-BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215xRetractCmd-COIL_b53147f3-f096-4841-ad23-dee15de5db6einput",
          "source": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "target": "COIL_b53147f3-f096-4841-ad23-dee15de5db6e",
          "sourceHandle": "xRetractCmd",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-COIL_b53147f3-f096-4841-ad23-dee15de5db6eoutput-right-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xRetractCmd",
          "source": "COIL_b53147f3-f096-4841-ad23-dee15de5db6e",
          "target": "right-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xRetractCmd"
        },
        {
          "id": "reactflow__edge-BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215xBusy-COIL_f1ff1efb-fe8f-46ff-bdb1-927f53c2bbcainput",
          "source": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "target": "COIL_f1ff1efb-fe8f-46ff-bdb1-927f53c2bbca",
          "sourceHandle": "xBusy",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-COIL_f1ff1efb-fe8f-46ff-bdb1-927f53c2bbcaoutput-right-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xBusy",
          "source": "COIL_f1ff1efb-fe8f-46ff-bdb1-927f53c2bbca",
          "target": "right-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xBusy"
        },
        {
          "id": "reactflow__edge-BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215xReady-COIL_e2225aad-7aed-44d9-b127-bc0c6392623cinput",
          "source": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "target": "COIL_e2225aad-7aed-44d9-b127-bc0c6392623c",
          "sourceHandle": "xReady",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-COIL_e2225aad-7aed-44d9-b127-bc0c6392623coutput-right-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xReady",
          "source": "COIL_e2225aad-7aed-44d9-b127-bc0c6392623c",
          "target": "right-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xReady"
        },
        {
          "id": "reactflow__edge-BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215xFault-COIL_c7c15cb8-55f4-4ed8-93d1-a01cd5b02174input",
          "source": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "target": "COIL_c7c15cb8-55f4-4ed8-93d1-a01cd5b02174",
          "sourceHandle": "xFault",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-COIL_c7c15cb8-55f4-4ed8-93d1-a01cd5b02174output-right-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xFault",
          "source": "COIL_c7c15cb8-55f4-4ed8-93d1-a01cd5b02174",
          "target": "right-rail-rung_PRG_SortingLine_17b581a6-c268-44d6-8c7e-c45f79651358",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_xFault"
        },
        {
          "id": "e_VARIABLE_9f3d868e-43af-41d9-8430-34ebc7733393_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215__output_tMovementTimeout",
          "source": "VARIABLE_9f3d868e-43af-41d9-8430-34ebc7733393",
          "target": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "sourceHandle": "output",
          "targetHandle": "tMovementTimeout"
        },
        {
          "id": "e_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_VARIABLE_b1cadc05-f8a9-4815-a04f-9013384863e8__iState_input",
          "source": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "target": "VARIABLE_b1cadc05-f8a9-4815-a04f-9013384863e8",
          "sourceHandle": "iState",
          "targetHandle": "input"
        },
        {
          "id": "e_BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215_VARIABLE_cf25254f-5ab2-43e3-a0b9-ceb260107a58__iFaultCode_input",
          "source": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "target": "VARIABLE_cf25254f-5ab2-43e3-a0b9-ceb260107a58",
          "sourceHandle": "iFaultCode",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": [],
      "handleBranches": [
        {
          "blockId": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "handleId": "xEnable",
          "direction": "input",
          "nodeIds": [
            "CONTACT_048b6d1e-8528-486b-b021-340df98b534d"
          ]
        },
        {
          "blockId": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "handleId": "xRequest",
          "direction": "input",
          "nodeIds": [
            "CONTACT_449ed07d-8834-43c8-bc44-fe791036bc3e"
          ]
        },
        {
          "blockId": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "handleId": "xReset",
          "direction": "input",
          "nodeIds": [
            "CONTACT_a73d4945-c428-4bed-8225-a4dee240f6b9"
          ]
        },
        {
          "blockId": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "handleId": "xHomeSensor",
          "direction": "input",
          "nodeIds": [
            "CONTACT_3deba6c5-5be2-45dc-8978-8a538be12c40"
          ]
        },
        {
          "blockId": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "handleId": "xExtendedSensor",
          "direction": "input",
          "nodeIds": [
            "CONTACT_a0904fc6-cc56-4eb4-b101-46b478e452d5"
          ]
        },
        {
          "blockId": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "handleId": "xExtendCmd",
          "direction": "output",
          "nodeIds": [
            "COIL_f51bc7a2-fb37-43e1-915d-3d9c6d4f2962"
          ]
        },
        {
          "blockId": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "handleId": "xRetractCmd",
          "direction": "output",
          "nodeIds": [
            "COIL_b53147f3-f096-4841-ad23-dee15de5db6e"
          ]
        },
        {
          "blockId": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "handleId": "xBusy",
          "direction": "output",
          "nodeIds": [
            "COIL_f1ff1efb-fe8f-46ff-bdb1-927f53c2bbca"
          ]
        },
        {
          "blockId": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "handleId": "xReady",
          "direction": "output",
          "nodeIds": [
            "COIL_e2225aad-7aed-44d9-b127-bc0c6392623c"
          ]
        },
        {
          "blockId": "BLOCK_703577b6-bfa3-48bd-ba18-cc1ed9b21215",
          "handleId": "xFault",
          "direction": "output",
          "nodeIds": [
            "COIL_c7c15cb8-55f4-4ed8-93d1-a01cd5b02174"
          ]
        }
      ]
    },
    {
      "id": "rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4",
      "comment": "",
      "defaultBounds": [
        537.4,
        447.2
      ],
      "reactFlowViewport": [
        537.4,
        467.2
      ],
      "nodes": [
        {
          "id": "left-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "id": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xEnable",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 103.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "id": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xRequest",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 164.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 225.2
                },
                "id": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xReset",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 225.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 286.2
                },
                "id": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xHomeSensor",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 286.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 347.2
                },
                "id": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xExtendedSensor",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 347.2,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "id": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xEnable",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 103.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "id": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xRequest",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 164.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 225.2
                },
                "id": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xReset",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 225.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 286.2
                },
                "id": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xHomeSensor",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 286.2,
                  "right": -3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 347.2
                },
                "id": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xExtendedSensor",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 347.2,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "7458271",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 447.2,
          "measured": {
            "width": 0,
            "height": 447.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "type": "block",
          "position": {
            "x": 165.2,
            "y": 24.200000000000003
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
                },
                "id": "xEnable",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 140
                },
                "id": "xRequest",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 201
                },
                "id": "xReset",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 262
                },
                "id": "xHomeSensor",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 323
                },
                "id": "xExtendedSensor",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 378.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 354
                },
                "id": "tMovementTimeout",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 276,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 79
                },
                "id": "xExtendCmd",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 140
                },
                "id": "xRetractCmd",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 201
                },
                "id": "xBusy",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 262
                },
                "id": "xReady",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 323
                },
                "id": "xFault",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 378.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 354
                },
                "id": "iState",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 276,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 409.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 385
                },
                "id": "iFaultCode",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 316,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
                },
                "id": "xEnable",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 140
                },
                "id": "xRequest",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 201
                },
                "id": "xReset",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 262
                },
                "id": "xHomeSensor",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 323
                },
                "id": "xExtendedSensor",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 165.2,
                  "y": 378.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 354
                },
                "id": "tMovementTimeout",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 276,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 79
                },
                "id": "xExtendCmd",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 140
                },
                "id": "xRetractCmd",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 201
                },
                "id": "xBusy",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 156,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 262
                },
                "id": "xReady",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 196,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 323
                },
                "id": "xFault",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 236,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 378.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 354
                },
                "id": "iState",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 276,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 379.4,
                  "y": 409.2
                },
                "relPosition": {
                  "x": 214.2,
                  "y": 385
                },
                "id": "iFaultCode",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 316,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 165.2,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 379.4,
                "y": 52.2
              },
              "relPosition": {
                "x": 214.2,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "2948604",
            "variant": {
              "name": "FB_PusherControl",
              "documentation": "",
              "type": "function-block",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "tonExtendTimeout",
                  "class": "local",
                  "type": {
                    "value": "TON",
                    "definition": "derived"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "tonRetractTimeout",
                  "class": "local",
                  "type": {
                    "value": "TON",
                    "definition": "derived"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "rtrigRequest",
                  "class": "local",
                  "type": {
                    "value": "R_TRIG",
                    "definition": "derived"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xEnable",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xRequest",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xReset",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xHomeSensor",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xExtendedSensor",
                  "class": "input",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "tMovementTimeout",
                  "class": "input",
                  "type": {
                    "value": "TIME",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xExtendCmd",
                  "class": "output",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xRetractCmd",
                  "class": "output",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xBusy",
                  "class": "output",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xReady",
                  "class": "output",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "xFault",
                  "class": "output",
                  "type": {
                    "value": "BOOL",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "iState",
                  "class": "output",
                  "type": {
                    "value": "INT",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                },
                {
                  "name": "iFaultCode",
                  "class": "output",
                  "type": {
                    "value": "INT",
                    "definition": "base-type"
                  },
                  "location": "",
                  "initialValue": null,
                  "documentation": "",
                  "debug": false
                }
              ]
            },
            "variable": {
              "id": "b98582ea-3dac-46c4-a7ed-7e636c6dee62",
              "name": "fbPusherB",
              "type": {
                "definition": "derived",
                "value": "FB_PusherControl"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false,
              "initialValue": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "tMovementTimeout",
                "type": "input",
                "variable": {
                  "id": "b98582ea-3dac-46c4-a7ed-7e636c6dee62",
                  "name": "tPusherTimeout",
                  "type": {
                    "definition": "base-type",
                    "value": "TIME"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false,
                  "initialValue": "T#3s"
                }
              },
              {
                "handleId": "iState",
                "type": "output",
                "variable": {
                  "id": "908a25b6-7db1-404b-afc3-b5094916d13f",
                  "name": "iPusherBState",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "iFaultCode",
                "type": "output",
                "variable": {
                  "id": "88ec7657-f555-48fd-8bdb-bc7b5e9dc753",
                  "name": "iPusherBFaultCode",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 214.2,
          "height": 411,
          "measured": {
            "width": 214.2,
            "height": 411
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4",
          "type": "powerRail",
          "position": {
            "x": 537.4,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "id": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xExtendCmd",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 103.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "id": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xRetractCmd",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 164.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 225.2
                },
                "id": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xBusy",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 225.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 286.2
                },
                "id": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xReady",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 286.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 347.2
                },
                "id": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xFault",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 347.2,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 103.2
                },
                "id": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xExtendCmd",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 103.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 164.2
                },
                "id": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xRetractCmd",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 164.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 225.2
                },
                "id": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xBusy",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 225.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 286.2
                },
                "id": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xReady",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 286.2,
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 537.4,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 347.2
                },
                "id": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xFault",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 347.2,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 537.4,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "9155168",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 447.2,
          "measured": {
            "width": 0,
            "height": 447.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_54ca3db4-01ed-49c3-8dc1-f1b69e7ff272",
          "type": "contact",
          "position": {
            "x": 51.400000000000006,
            "y": 96.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 51.400000000000006,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 73.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 51.400000000000006,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 73.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 51.400000000000006,
                "y": 103.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 73.4,
                "y": 103.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "2121419",
            "variable": {
              "id": "",
              "name": "xAutoRunActive",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
              "handleId": "xEnable",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_ba80b790-b6b9-42ac-935e-f10eacc537f2",
          "type": "contact",
          "position": {
            "x": 47.8,
            "y": 157.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 47.8,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 69.8,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 47.8,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 69.8,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 47.8,
                "y": 164.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 69.8,
                "y": 164.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "4463456",
            "variable": {
              "id": "",
              "name": "xSortBRequest",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
              "handleId": "xRequest",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_b0ab5a0e-0cc1-4f1d-911a-e38624f031a6",
          "type": "contact",
          "position": {
            "x": 44.199999999999996,
            "y": 218.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 44.199999999999996,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 66.19999999999999,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 44.199999999999996,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 66.19999999999999,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 44.199999999999996,
                "y": 225.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 66.19999999999999,
                "y": 225.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "6995829",
            "variable": {
              "id": "",
              "name": "xPusherReset",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
              "handleId": "xReset",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_b2dd2cda-3fb0-4139-99dc-59ee2146cc22",
          "type": "contact",
          "position": {
            "x": 44.199999999999996,
            "y": 279.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 44.199999999999996,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 66.19999999999999,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 44.199999999999996,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 66.19999999999999,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 44.199999999999996,
                "y": 286.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 66.19999999999999,
                "y": 286.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "3370912",
            "variable": {
              "id": "16609285-c498-4899-b5bd-0911370c9d37",
              "name": "xPusherBHome",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
              "handleId": "xHomeSensor",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_39441237-1f88-4635-ad03-0f357d9b00a8",
          "type": "contact",
          "position": {
            "x": 58.599999999999994,
            "y": 340.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 58.599999999999994,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 80.6,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 58.599999999999994,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 80.6,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 58.599999999999994,
                "y": 347.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 80.6,
                "y": 347.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "9098813",
            "variable": {
              "id": "aa8e8ad4-95e6-4844-8308-bfda7a5229cb",
              "name": "xPusherBExtended",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
              "handleId": "xExtendedSensor",
              "direction": "input"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_097c12b3-0878-44e6-8f28-511c301d0dea",
          "type": "coil",
          "position": {
            "x": 460.4,
            "y": 96.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 460.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 482.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 460.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 482.4,
                  "y": 103.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 460.4,
                "y": 103.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 482.4,
                "y": 103.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "6925478",
            "variable": {
              "id": "",
              "name": "xPusherBExtend",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
              "handleId": "xExtendCmd",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_b5ce9984-7b1d-4124-ac16-a5d6e589eb31",
          "type": "coil",
          "position": {
            "x": 460.4,
            "y": 157.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 460.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 482.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 460.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 482.4,
                  "y": 164.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 460.4,
                "y": 164.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 482.4,
                "y": 164.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "6129463",
            "variable": {
              "id": "941fc0ed-371b-45f5-80b1-30ddb7e853e2",
              "name": "xPusherBRetract",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
              "handleId": "xRetractCmd",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_38129cfe-d003-4ef8-a4ac-26c0d221537a",
          "type": "coil",
          "position": {
            "x": 460.4,
            "y": 218.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 460.4,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 482.4,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 460.4,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 482.4,
                  "y": 225.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 460.4,
                "y": 225.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 482.4,
                "y": 225.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "1346295",
            "variable": {
              "id": "8a2fd6d0-a875-46c2-819d-b2dd31c47cad",
              "name": "xPusherBBusy",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
              "handleId": "xBusy",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_33f88f07-f624-4980-8fa1-b46cad145a50",
          "type": "coil",
          "position": {
            "x": 460.4,
            "y": 279.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 460.4,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 482.4,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 460.4,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 482.4,
                  "y": 286.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 460.4,
                "y": 286.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 482.4,
                "y": 286.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "6649016",
            "variable": {
              "id": "",
              "name": "xPusherBReady",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
              "handleId": "xReady",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_5ced1678-03fc-4fdf-8df0-08e17f75fb34",
          "type": "coil",
          "position": {
            "x": 460.4,
            "y": 340.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 460.4,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 482.4,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 460.4,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 482.4,
                  "y": 347.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 460.4,
                "y": 347.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 482.4,
                "y": 347.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "6844933",
            "variable": {
              "id": "22a8396f-60e4-494a-8731-cb6364384103",
              "name": "xPusherBFAult",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
              "handleId": "xFault",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_b8a955a8-acaa-431b-97d2-c9e2035d59cc",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 369.2
          },
          "width": 139.2,
          "height": 18,
          "measured": {
            "width": 139.2,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 153.2,
                  "y": 378.2
                },
                "relPosition": {
                  "x": 139.2,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 153.2,
                  "y": 378.2
                },
                "relPosition": {
                  "x": 139.2,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 153.2,
                "y": 378.2
              },
              "relPosition": {
                "x": 139.2,
                "y": 9
              }
            },
            "numericId": "9959021",
            "variable": {
              "id": "b98582ea-3dac-46c4-a7ed-7e636c6dee62",
              "name": "tPusherTimeout",
              "type": {
                "definition": "base-type",
                "value": "TIME"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false,
              "initialValue": "T#3s"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
              "handleId": "tMovementTimeout",
              "variableType": {
                "name": "tMovementTimeout",
                "class": "input",
                "type": {
                  "value": "TIME",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_92aeb5ec-4a7a-47fd-89e2-64ec5978fceb",
          "type": "variable",
          "position": {
            "x": 391.4,
            "y": 369.2
          },
          "width": 132,
          "height": 31,
          "measured": {
            "width": 132,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 391.4,
                  "y": 378.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 391.4,
                  "y": 378.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 391.4,
                "y": 378.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "1489652",
            "variable": {
              "id": "908a25b6-7db1-404b-afc3-b5094916d13f",
              "name": "iPusherBState",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
              "handleId": "iState",
              "variableType": {
                "name": "iState",
                "class": "output",
                "type": {
                  "value": "INT",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_2c5b269d-4c80-4cb9-92e4-7764f71e3208",
          "type": "variable",
          "position": {
            "x": 391.4,
            "y": 400.2
          },
          "width": 132,
          "height": 31,
          "measured": {
            "width": 132,
            "height": 31
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 391.4,
                  "y": 409.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 391.4,
                  "y": 409.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 391.4,
                "y": 409.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "8910486",
            "variable": {
              "id": "88ec7657-f555-48fd-8bdb-bc7b5e9dc753",
              "name": "iPusherBFaultCode",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
              "handleId": "iFaultCode",
              "variableType": {
                "name": "iFaultCode",
                "class": "output",
                "type": {
                  "value": "INT",
                  "definition": "base-type"
                },
                "location": "",
                "initialValue": null,
                "documentation": "",
                "debug": false
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17__left-rail_???",
          "source": "left-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4",
          "target": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_right-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4__???_right-rail",
          "source": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "target": "right-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xEnable-CONTACT_54ca3db4-01ed-49c3-8dc1-f1b69e7ff272input",
          "source": "left-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4",
          "target": "CONTACT_54ca3db4-01ed-49c3-8dc1-f1b69e7ff272",
          "sourceHandle": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xEnable",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_54ca3db4-01ed-49c3-8dc1-f1b69e7ff272output-BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17xEnable",
          "source": "CONTACT_54ca3db4-01ed-49c3-8dc1-f1b69e7ff272",
          "target": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "sourceHandle": "output",
          "targetHandle": "xEnable"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xRequest-CONTACT_ba80b790-b6b9-42ac-935e-f10eacc537f2input",
          "source": "left-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4",
          "target": "CONTACT_ba80b790-b6b9-42ac-935e-f10eacc537f2",
          "sourceHandle": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xRequest",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_ba80b790-b6b9-42ac-935e-f10eacc537f2output-BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17xRequest",
          "source": "CONTACT_ba80b790-b6b9-42ac-935e-f10eacc537f2",
          "target": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "sourceHandle": "output",
          "targetHandle": "xRequest"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xReset-CONTACT_b0ab5a0e-0cc1-4f1d-911a-e38624f031a6input",
          "source": "left-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4",
          "target": "CONTACT_b0ab5a0e-0cc1-4f1d-911a-e38624f031a6",
          "sourceHandle": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xReset",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_b0ab5a0e-0cc1-4f1d-911a-e38624f031a6output-BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17xReset",
          "source": "CONTACT_b0ab5a0e-0cc1-4f1d-911a-e38624f031a6",
          "target": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "sourceHandle": "output",
          "targetHandle": "xReset"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xHomeSensor-CONTACT_b2dd2cda-3fb0-4139-99dc-59ee2146cc22input",
          "source": "left-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4",
          "target": "CONTACT_b2dd2cda-3fb0-4139-99dc-59ee2146cc22",
          "sourceHandle": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xHomeSensor",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_b2dd2cda-3fb0-4139-99dc-59ee2146cc22output-BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17xHomeSensor",
          "source": "CONTACT_b2dd2cda-3fb0-4139-99dc-59ee2146cc22",
          "target": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "sourceHandle": "output",
          "targetHandle": "xHomeSensor"
        },
        {
          "id": "reactflow__edge-left-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xExtendedSensor-CONTACT_39441237-1f88-4635-ad03-0f357d9b00a8input",
          "source": "left-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4",
          "target": "CONTACT_39441237-1f88-4635-ad03-0f357d9b00a8",
          "sourceHandle": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xExtendedSensor",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-CONTACT_39441237-1f88-4635-ad03-0f357d9b00a8output-BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17xExtendedSensor",
          "source": "CONTACT_39441237-1f88-4635-ad03-0f357d9b00a8",
          "target": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "sourceHandle": "output",
          "targetHandle": "xExtendedSensor"
        },
        {
          "id": "reactflow__edge-BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17xExtendCmd-COIL_097c12b3-0878-44e6-8f28-511c301d0deainput",
          "source": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "target": "COIL_097c12b3-0878-44e6-8f28-511c301d0dea",
          "sourceHandle": "xExtendCmd",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-COIL_097c12b3-0878-44e6-8f28-511c301d0deaoutput-right-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xExtendCmd",
          "source": "COIL_097c12b3-0878-44e6-8f28-511c301d0dea",
          "target": "right-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xExtendCmd"
        },
        {
          "id": "reactflow__edge-BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17xRetractCmd-COIL_b5ce9984-7b1d-4124-ac16-a5d6e589eb31input",
          "source": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "target": "COIL_b5ce9984-7b1d-4124-ac16-a5d6e589eb31",
          "sourceHandle": "xRetractCmd",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-COIL_b5ce9984-7b1d-4124-ac16-a5d6e589eb31output-right-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xRetractCmd",
          "source": "COIL_b5ce9984-7b1d-4124-ac16-a5d6e589eb31",
          "target": "right-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xRetractCmd"
        },
        {
          "id": "reactflow__edge-BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17xBusy-COIL_38129cfe-d003-4ef8-a4ac-26c0d221537ainput",
          "source": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "target": "COIL_38129cfe-d003-4ef8-a4ac-26c0d221537a",
          "sourceHandle": "xBusy",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-COIL_38129cfe-d003-4ef8-a4ac-26c0d221537aoutput-right-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xBusy",
          "source": "COIL_38129cfe-d003-4ef8-a4ac-26c0d221537a",
          "target": "right-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xBusy"
        },
        {
          "id": "reactflow__edge-BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17xReady-COIL_33f88f07-f624-4980-8fa1-b46cad145a50input",
          "source": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "target": "COIL_33f88f07-f624-4980-8fa1-b46cad145a50",
          "sourceHandle": "xReady",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-COIL_33f88f07-f624-4980-8fa1-b46cad145a50output-right-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xReady",
          "source": "COIL_33f88f07-f624-4980-8fa1-b46cad145a50",
          "target": "right-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xReady"
        },
        {
          "id": "reactflow__edge-BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17xFault-COIL_5ced1678-03fc-4fdf-8df0-08e17f75fb34input",
          "source": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "target": "COIL_5ced1678-03fc-4fdf-8df0-08e17f75fb34",
          "sourceHandle": "xFault",
          "targetHandle": "input"
        },
        {
          "id": "reactflow__edge-COIL_5ced1678-03fc-4fdf-8df0-08e17f75fb34output-right-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xFault",
          "source": "COIL_5ced1678-03fc-4fdf-8df0-08e17f75fb34",
          "target": "right-rail-rung_PRG_SortingLine_fd1e52ed-b9ac-4e4a-8cbc-7785765e6cb4",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_xFault"
        },
        {
          "id": "e_VARIABLE_b8a955a8-acaa-431b-97d2-c9e2035d59cc_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17__output_tMovementTimeout",
          "source": "VARIABLE_b8a955a8-acaa-431b-97d2-c9e2035d59cc",
          "target": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "sourceHandle": "output",
          "targetHandle": "tMovementTimeout"
        },
        {
          "id": "e_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_VARIABLE_92aeb5ec-4a7a-47fd-89e2-64ec5978fceb__iState_input",
          "source": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "target": "VARIABLE_92aeb5ec-4a7a-47fd-89e2-64ec5978fceb",
          "sourceHandle": "iState",
          "targetHandle": "input"
        },
        {
          "id": "e_BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17_VARIABLE_2c5b269d-4c80-4cb9-92e4-7764f71e3208__iFaultCode_input",
          "source": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "target": "VARIABLE_2c5b269d-4c80-4cb9-92e4-7764f71e3208",
          "sourceHandle": "iFaultCode",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": [],
      "handleBranches": [
        {
          "blockId": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "handleId": "xEnable",
          "direction": "input",
          "nodeIds": [
            "CONTACT_54ca3db4-01ed-49c3-8dc1-f1b69e7ff272"
          ]
        },
        {
          "blockId": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "handleId": "xRequest",
          "direction": "input",
          "nodeIds": [
            "CONTACT_ba80b790-b6b9-42ac-935e-f10eacc537f2"
          ]
        },
        {
          "blockId": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "handleId": "xReset",
          "direction": "input",
          "nodeIds": [
            "CONTACT_b0ab5a0e-0cc1-4f1d-911a-e38624f031a6"
          ]
        },
        {
          "blockId": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "handleId": "xHomeSensor",
          "direction": "input",
          "nodeIds": [
            "CONTACT_b2dd2cda-3fb0-4139-99dc-59ee2146cc22"
          ]
        },
        {
          "blockId": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "handleId": "xExtendedSensor",
          "direction": "input",
          "nodeIds": [
            "CONTACT_39441237-1f88-4635-ad03-0f357d9b00a8"
          ]
        },
        {
          "blockId": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "handleId": "xExtendCmd",
          "direction": "output",
          "nodeIds": [
            "COIL_097c12b3-0878-44e6-8f28-511c301d0dea"
          ]
        },
        {
          "blockId": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "handleId": "xRetractCmd",
          "direction": "output",
          "nodeIds": [
            "COIL_b5ce9984-7b1d-4124-ac16-a5d6e589eb31"
          ]
        },
        {
          "blockId": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "handleId": "xBusy",
          "direction": "output",
          "nodeIds": [
            "COIL_38129cfe-d003-4ef8-a4ac-26c0d221537a"
          ]
        },
        {
          "blockId": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "handleId": "xReady",
          "direction": "output",
          "nodeIds": [
            "COIL_33f88f07-f624-4980-8fa1-b46cad145a50"
          ]
        },
        {
          "blockId": "BLOCK_0779b446-bc3f-4200-8c77-9a88aecbbb17",
          "handleId": "xFault",
          "direction": "output",
          "nodeIds": [
            "COIL_5ced1678-03fc-4fdf-8df0-08e17f75fb34"
          ]
        }
      ]
    }
  ]
}
END_PROGRAM