FUNCTION_BLOCK FB_ModeManager
  VAR
  END_VAR
  VAR_INPUT
    xAutoSelector : BOOL;
  END_VAR
  VAR_OUTPUT
    xAutoActive : BOOL;
    xManuelActive : BOOL;
  END_VAR

xAutoActive := xAutoSelector;
xManuelActive := NOT xAutoSelector;

END_FUNCTION_BLOCK