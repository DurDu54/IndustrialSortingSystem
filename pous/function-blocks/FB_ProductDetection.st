FUNCTION_BLOCK FB_ProductDetection
  VAR
    xWasPresent : BOOL;
    xSeenLow : BOOL;
    xSeenHigh : BOOL;
    xInvalidCombinationSeen : BOOL;
    xInvalidCombinationSeen0 : BOOL;
  END_VAR
  VAR_INPUT
    xProductPresent : BOOL;
    xHeightLow : BOOL;
    xHeightHigh : BOOL;
    xReset : BOOL;
  END_VAR
  VAR_OUTPUT
    xProductComplete : BOOL;
    xMeasuredLow : BOOL;
    xMeasuredHigh : BOOL;
    xMeasurementFault : BOOL;
    xProductBusy : BOOL;
  END_VAR

(* One-scan completion pulse *)
xProductComplete := FALSE;

IF xReset THEN
    xWasPresent := FALSE;
    xSeenLow := FALSE;
    xSeenHigh := FALSE;
    xInvalidCombinationSeen := FALSE;

    xMeasuredLow := FALSE;
    xMeasuredHigh := FALSE;
    xMeasurementFault := FALSE;
    xProductBusy := FALSE;

ELSE
    IF xProductPresent THEN

        (* Accumulate sensor observations *)
        xSeenLow := xSeenLow OR xHeightLow;
        xSeenHigh := xSeenHigh OR xHeightHigh;

        IF xHeightHigh AND NOT xHeightLow THEN
            xInvalidCombinationSeen := TRUE;
        END_IF;

    END_IF;

    (* Product leaves the measurement zone *)
    IF xWasPresent AND NOT xProductPresent THEN
        xMeasuredLow := xSeenLow;
        xMeasuredHigh := xSeenHigh;
        xMeasurementFault := xInvalidCombinationSeen;

        xProductComplete := TRUE;

        xSeenLow := FALSE;
        xSeenHigh := FALSE;
        xInvalidCombinationSeen := FALSE;
    END_IF;

    xProductBusy := xProductPresent;
    xWasPresent := xProductPresent;

END_IF;

END_FUNCTION_BLOCK