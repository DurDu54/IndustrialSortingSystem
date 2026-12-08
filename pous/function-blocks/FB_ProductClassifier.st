FUNCTION_BLOCK FB_ProductClassifier
  VAR
  END_VAR
  VAR_INPUT
    xProductPresent : BOOL;
    xHeightLow : BOOL;
    xHeightHigh : BOOL;
    xMeasurementFault : BOOL;
    xReset : BOOL;
  END_VAR
  VAR_OUTPUT
    xSmallProduct : BOOL;
    xMediumProduct : BOOL;
    xLargeProduct : BOOL;
    xClassificationValid : BOOL;
    xSensorCombinationFault : BOOL;
    iProductClass : INT; (* 0 = Sınıflandırma yok 1 = Küçük 2 = Orta 3 = Büyük *)
  END_VAR

(* One-scan classification event *)
xClassificationValid := FALSE;

IF xReset THEN

    xSmallProduct := FALSE;
    xMediumProduct := FALSE;
    xLargeProduct := FALSE;
    xSensorCombinationFault := FALSE;
    iProductClass := 0;

ELSIF xProductPresent THEN

    (* Clear previous classification *)
    xSmallProduct := FALSE;
    xMediumProduct := FALSE;
    xLargeProduct := FALSE;
    xSensorCombinationFault := FALSE;
    iProductClass := 0;

    IF xMeasurementFault THEN

        xSensorCombinationFault := TRUE;

    ELSIF NOT xHeightLow AND NOT xHeightHigh THEN

        xSmallProduct := TRUE;
        iProductClass := 1;
        xClassificationValid := TRUE;

    ELSIF xHeightLow AND NOT xHeightHigh THEN

        xMediumProduct := TRUE;
        iProductClass := 2;
        xClassificationValid := TRUE;

    ELSIF xHeightLow AND xHeightHigh THEN

        xLargeProduct := TRUE;
        iProductClass := 3;
        xClassificationValid := TRUE;

    ELSE

        xSensorCombinationFault := TRUE;

    END_IF;

END_IF;

END_FUNCTION_BLOCK