FUNCTION_BLOCK FB_ProductTracker
  VAR
    rtrigExitSmall : R_TRIG;
    rtrigExitMedium : R_TRIG;
    rtrigExitLarge : R_TRIG;
  END_VAR
  VAR_INPUT
    xEnable : BOOL;
    xReset : BOOL;
    xClassificationValid : BOOL;
    iProductClass : INT;
    xAtPusherA : BOOL;
    xAtPusherB : BOOL;
    xExitSmall : BOOL;
    xExitMedium : BOOL;
    xExitLarge : BOOL;
  END_VAR
  VAR_OUTPUT
    iState : INT;
    iTrackedClass : INT;
    xTrackingBusy : BOOL;
    xSortARequest : BOOL;
    xSortBRequest : BOOL;
    xProductSortedPulse : BOOL;
    iLastSortedClass : INT;
    xTrackingFault : BOOL;
  END_VAR

(* Exit sensor rising edges *)
rtrigExitSmall(CLK := xExitSmall);
rtrigExitMedium(CLK := xExitMedium);
rtrigExitLarge(CLK := xExitLarge);

(* Default command outputs *)
xSortARequest := FALSE;
xSortBRequest := FALSE;
xProductSortedPulse := FALSE;

IF xReset THEN

    iState := 0;
    iTrackedClass := 0;
    iLastSortedClass := 0;

ELSIF xEnable THEN

    (* Reject overlapping products *)
    IF xClassificationValid AND (iState <> 0) THEN
        iState := 90;
    END_IF;

    CASE iState OF

        0: (* IDLE *)

            IF xClassificationValid THEN

                IF (iProductClass >= 1)
                    AND (iProductClass <= 3) THEN

                    iTrackedClass := iProductClass;
                    iState := 10;

                ELSE
                    iState := 90;
                END_IF;

            END_IF;

        10: (* ROUTING *)

            CASE iTrackedClass OF

                1:
                    IF xAtPusherA THEN
                        iState := 20;
                    END_IF;

                2:
                    IF xAtPusherB THEN
                        iState := 30;
                    END_IF;

                3:
                    iState := 40;

                ELSE
                    iState := 90;

            END_CASE;

        20: (* SORT A *)

            xSortARequest := TRUE;

            IF rtrigExitSmall.Q THEN
                xSortARequest := FALSE;
                iState := 50;
            END_IF;

        30: (* SORT B *)

            xSortBRequest := TRUE;

            IF rtrigExitMedium.Q THEN
                xSortBRequest := FALSE;
                iState := 50;
            END_IF;

        40: (* LARGE PRODUCT PASS *)

            IF rtrigExitLarge.Q THEN
                iState := 50;
            END_IF;

        50: (* COMPLETE *)

            iLastSortedClass := iTrackedClass;
            xProductSortedPulse := TRUE;

            iTrackedClass := 0;
            iState := 0;

        90: (* FAULT *)

            xSortARequest := FALSE;
            xSortBRequest := FALSE;

        ELSE

            iState := 90;

    END_CASE;

END_IF;

(* Status outputs *)
xTrackingBusy := (iState <> 0);
xTrackingFault := (iState = 90);

END_FUNCTION_BLOCK