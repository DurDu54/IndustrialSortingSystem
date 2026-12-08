FUNCTION_BLOCK FB_PusherControl
  VAR
    tonExtendTimeout : TON;
    tonRetractTimeout : TON;
    rtrigRequest : R_TRIG;
  END_VAR
  VAR_INPUT
    xEnable : BOOL;
    xRequest : BOOL;
    xReset : BOOL;
    xHomeSensor : BOOL;
    xExtendedSensor : BOOL;
    tMovementTimeout : TIME;
  END_VAR
  VAR_OUTPUT
    xExtendCmd : BOOL;
    xRetractCmd : BOOL;
    xBusy : BOOL;
    xReady : BOOL;
    xFault : BOOL;
    iState : INT;
    iFaultCode : INT;
  END_VAR



(* Detect a new sorting request *)
rtrigRequest(CLK := xRequest);

(* Movement supervision *)
tonExtendTimeout(
    IN := xEnable AND (iState = 10),
    PT := tMovementTimeout
);

tonRetractTimeout(
    IN := xEnable AND (iState = 30),
    PT := tMovementTimeout
);

(* Default command outputs *)
xExtendCmd := FALSE;
xRetractCmd := FALSE;

(* Sensor plausibility check *)
IF xHomeSensor AND xExtendedSensor THEN
    iState := 90;
    iFaultCode := 3;

ELSIF xReset AND NOT xEnable
    AND xHomeSensor
    AND NOT xExtendedSensor
    AND NOT xRequest THEN

    iState := 0;
    iFaultCode := 0;

ELSIF NOT xEnable THEN

    (* Interrupted actuator cycle *)
    IF (iState = 10) OR
       (iState = 20) OR
       (iState = 30) THEN

        iState := 90;
        iFaultCode := 5;

    END_IF;

ELSE

    CASE iState OF

        0: (* IDLE *)

            IF NOT xHomeSensor THEN

                iState := 90;
                iFaultCode := 4;

            ELSIF rtrigRequest.Q THEN

                iState := 10;

            END_IF;

        10: (* EXTENDING *)

            IF NOT xRequest THEN

                iState := 30;

            ELSIF xExtendedSensor THEN

                iState := 20;

            ELSIF tonExtendTimeout.Q THEN

                iState := 90;
                iFaultCode := 1;

            ELSE

                xExtendCmd := TRUE;

            END_IF;

        20: (* EXTENDED *)

            IF NOT xRequest THEN

                iState := 30;

            ELSIF NOT xExtendedSensor THEN

                iState := 90;
                iFaultCode := 4;

            ELSE

                xExtendCmd := TRUE;

            END_IF;

        30: (* RETRACTING *)

            IF xHomeSensor THEN

                iState := 0;

            ELSIF tonRetractTimeout.Q THEN

                iState := 90;
                iFaultCode := 2;

            ELSE

                xRetractCmd := TRUE;

            END_IF;

        90: (* FAULT *)

            xExtendCmd := FALSE;
            xRetractCmd := FALSE;

        ELSE

            iState := 90;
            iFaultCode := 6;

    END_CASE;

END_IF;

(* Status outputs *)
xFault := (iState = 90);

xBusy := (iState = 10) OR
         (iState = 20) OR
         (iState = 30);

xReady := xEnable
          AND (iState = 0)
          AND xHomeSensor
          AND NOT xExtendedSensor
          AND NOT xRequest;


END_FUNCTION_BLOCK