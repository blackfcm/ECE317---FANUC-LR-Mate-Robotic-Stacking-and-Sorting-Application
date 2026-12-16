/PROG  A_STACKCUPS3
/ATTR
OWNER		= MNEDITOR;
COMMENT		= "";
PROG_SIZE	= 1209;
CREATE		= DATE 26-11-16  TIME 23:31:26;
MODIFIED	= DATE 26-12-02  TIME 00:12:34;
FILE_NAME	= ;
VERSION		= 0;
LINE_COUNT	= 54;
MEMORY_SIZE	= 1641;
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
  ENABLE_SINGULARITY_AVOIDANCE   : TRUE;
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
  10:  R[46:cupcounter]=0    ;
  11:   ;
  12:  LBL[1] ;
  13:   ;
  14:  CALL A_PICKCUP    ;
  15:   ;
  16:L PR[55:aboveplace] 1000mm/sec FINE Offset,PR[47:cupoffsety]    ;
  17:   ;
  18:L PR[54:place1cup] 200mm/sec FINE Offset,PR[47:cupoffsety]    ;
  19:  RO[3:OFF:Turn Vac On]=OFF ;
  20:L PR[55:aboveplace] 200mm/sec FINE Offset,PR[47:cupoffsety]    ;
  21:  R[46:cupcounter]=R[46:cupcounter]+1    ;
  22:  PR[47,2:cupoffsety]=PR[47,2:cupoffsety]+100    ;
  23:  IF R[46:cupcounter]<=2,JMP LBL[1] ;
  24:  R[46:cupcounter]=0    ;
  25:  PR[47,2:cupoffsety]=50    ;
  26:  PR[47,3:cupoffsety]=120    ;
  27:  LBL[2] ;
  28:  CALL A_PICKCUP    ;
  29:L PR[55:aboveplace] 1000mm/sec FINE Offset,PR[47:cupoffsety]    ;
  30:L PR[54:place1cup] 200mm/sec FINE Offset,PR[47:cupoffsety]    ;
  31:  RO[3:OFF:Turn Vac On]=OFF ;
  32:L PR[55:aboveplace] 200mm/sec FINE Offset,PR[47:cupoffsety]    ;
  33:  R[46:cupcounter]=R[46:cupcounter]+1    ;
  34:  PR[47,2:cupoffsety]=PR[47,2:cupoffsety]+100    ;
  35:  IF R[46:cupcounter]<2,JMP LBL[2] ;
  36:   ;
  37:  R[46:cupcounter]=0    ;
  38:  PR[47,2:cupoffsety]=100    ;
  39:  PR[47,3:cupoffsety]=240    ;
  40:  LBL[3] ;
  41:  CALL A_PICKCUP    ;
  42:L PR[55:aboveplace] 1000mm/sec FINE Offset,PR[47:cupoffsety]    ;
  43:L PR[54:place1cup] 200mm/sec FINE Offset,PR[47:cupoffsety]    ;
  44:  RO[3:OFF:Turn Vac On]=OFF ;
  45:L PR[55:aboveplace] 200mm/sec FINE Offset,PR[47:cupoffsety]    ;
  46:  R[46:cupcounter]=R[46:cupcounter]+1    ;
  47:  PR[47,2:cupoffsety]=PR[47,2:cupoffsety]+100    ;
  48:  IF R[46:cupcounter]<1,JMP LBL[3] ;
  49:   ;
  50:  R[46:cupcounter]=0    ;
  51:  PR[47,2:cupoffsety]=150    ;
  52:  PR[47,3:cupoffsety]=360    ;
  53:  WAIT   5.00(sec) ;
  54:  CALL A_UNSTACK3    ;
/POS
/END
