/PROG  A_UNSTACK2
/ATTR
OWNER		= MNEDITOR;
COMMENT		= "";
PROG_SIZE	= 1221;
CREATE		= DATE 26-11-30  TIME 19:44:44;
MODIFIED	= DATE 26-12-02  TIME 00:14:52;
FILE_NAME	= ;
VERSION		= 0;
LINE_COUNT	= 56;
MEMORY_SIZE	= 1629;
PROTECT		= READ_WRITE;
TCD:  STACK_SIZE	= 0,
      TASK_PRIORITY	= 50,
      TIME_SLICE	= 0,
      BUSY_LAMP_OFF	= 0,
      ABORT_REQUEST	= 0,
      PAUSE_REQUEST	= 0;
DEFAULT_GROUP	= 1,*,*,*,*;
CONTROL_CODE	= 00000000 00000000;
/APPL
/APPL

AUTO_SINGULARITY_HEADER;
  ENABLE_SINGULARITY_AVOIDANCE   : FALSE;
  CYCLE_REFERENCE = 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
  CYCLE_TARGET =   0.00 ;
/MN
   1:  UFRAME_NUM=0 ;
   2:  UTOOL_NUM=1 ;
   3:   ;
   4:  PR[47,1:cupoffsety]=0    ;
   5:  PR[47,2:cupoffsety]=0    ;
   6:  PR[47,3:cupoffsety]=0    ;
   7:  PR[47,4:cupoffsety]=0    ;
   8:  PR[47,5:cupoffsety]=0    ;
   9:  PR[47,6:cupoffsety]=0    ;
  10:  PR[48,1:cupoffsetz]=0    ;
  11:  PR[48,2:cupoffsetz]=0    ;
  12:  PR[48,3:cupoffsetz]=0    ;
  13:  PR[48,4:cupoffsetz]=0    ;
  14:  PR[48,5:cupoffsetz]=0    ;
  15:  PR[48,6:cupoffsetz]=0    ;
  16:   ;
  17:   ;
  18:  R[46:cupcounter]=0    ;
  19:   ;
  20:  PR[47,2:cupoffsety]=50    ;
  21:  PR[47,3:cupoffsety]=120    ;
  22:  LBL[2] ;
  23:L PR[55:aboveplace] 1000mm/sec FINE Offset,PR[47:cupoffsety]    ;
  24:L PR[54:place1cup] 200mm/sec FINE Offset,PR[47:cupoffsety]    ;
  25:  RO[3:OFF:Turn Vac On]=ON ;
  26:  WAIT    .25(sec) ;
  27:L PR[55:aboveplace] 200mm/sec FINE Offset,PR[47:cupoffsety]    ;
  28:L PR[49:stackcuphome] 1000mm/sec FINE    ;
  29:L PR[57:unstackabove] 1000mm/sec FINE Offset,PR[48:cupoffsetz]    ;
  30:L PR[58:unstackplace] 200mm/sec FINE Offset,PR[48:cupoffsetz]    ;
  31:  RO[3:OFF:Turn Vac On]=OFF ;
  32:  WAIT    .25(sec) ;
  33:L PR[57:unstackabove] 200mm/sec FINE Offset,PR[48:cupoffsetz]    ;
  34:L PR[49:stackcuphome] 1000mm/sec FINE    ;
  35:  PR[48,3:cupoffsetz]=PR[48,3:cupoffsetz]+15    ;
  36:  R[46:cupcounter]=0    ;
  37:  PR[47,2:cupoffsety]=100    ;
  38:  PR[47,3:cupoffsety]=0    ;
  39:  LBL[1] ;
  40:   ;
  41:L PR[55:aboveplace] 1000mm/sec FINE Offset,PR[47:cupoffsety]    ;
  42:L PR[54:place1cup] 200mm/sec FINE Offset,PR[47:cupoffsety]    ;
  43:  RO[3:OFF:Turn Vac On]=ON ;
  44:  WAIT    .25(sec) ;
  45:L PR[55:aboveplace] 200mm/sec FINE Offset,PR[47:cupoffsety]    ;
  46:L PR[49:stackcuphome] 1000mm/sec FINE    ;
  47:L PR[57:unstackabove] 1000mm/sec FINE Offset,PR[48:cupoffsetz]    ;
  48:L PR[58:unstackplace] 200mm/sec FINE Offset,PR[48:cupoffsetz]    ;
  49:  RO[3:OFF:Turn Vac On]=OFF ;
  50:  WAIT    .25(sec) ;
  51:L PR[57:unstackabove] 200mm/sec FINE Offset,PR[48:cupoffsetz]    ;
  52:L PR[49:stackcuphome] 1000mm/sec FINE    ;
  53:  PR[48,3:cupoffsetz]=PR[48,3:cupoffsetz]+15    ;
  54:  R[46:cupcounter]=R[46:cupcounter]+1    ;
  55:  PR[47,2:cupoffsety]=PR[47,2:cupoffsety]-100    ;
  56:  IF R[46:cupcounter]<=1,JMP LBL[1] ;
/POS
/END
