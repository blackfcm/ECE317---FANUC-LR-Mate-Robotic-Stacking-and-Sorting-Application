/PROG  A_STACK_CUP4
/ATTR
OWNER		= MNEDITOR;
COMMENT		= "";
PROG_SIZE	= 1371;
CREATE		= DATE 26-11-11  TIME 00:48:06;
MODIFIED	= DATE 26-12-02  TIME 00:13:44;
FILE_NAME	= ;
VERSION		= 0;
LINE_COUNT	= 64;
MEMORY_SIZE	= 1899;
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
  24:   ;
  25:  CALL A_4STACKBASE    ;
  26:   ;
  27:  R[46:cupcounter]=0    ;
  28:  PR[47,2:cupoffsety]=50    ;
  29:  PR[47,3:cupoffsety]=120    ;
  30:  LBL[2] ;
  31:  CALL A_PICKCUP    ;
  32:L PR[55:aboveplace] 1000mm/sec FINE Offset,PR[47:cupoffsety]    ;
  33:L PR[54:place1cup] 200mm/sec FINE Offset,PR[47:cupoffsety]    ;
  34:  RO[3:OFF:Turn Vac On]=OFF ;
  35:L PR[55:aboveplace] 200mm/sec FINE Offset,PR[47:cupoffsety]    ;
  36:  R[46:cupcounter]=R[46:cupcounter]+1    ;
  37:  PR[47,2:cupoffsety]=PR[47,2:cupoffsety]+100    ;
  38:  IF R[46:cupcounter]<3,JMP LBL[2] ;
  39:   ;
  40:  R[46:cupcounter]=0    ;
  41:  PR[47,2:cupoffsety]=100    ;
  42:  PR[47,3:cupoffsety]=240    ;
  43:  LBL[3] ;
  44:  CALL A_PICKCUP    ;
  45:L PR[55:aboveplace] 1000mm/sec FINE Offset,PR[47:cupoffsety]    ;
  46:L PR[54:place1cup] 200mm/sec FINE Offset,PR[47:cupoffsety]    ;
  47:  RO[3:OFF:Turn Vac On]=OFF ;
  48:L PR[55:aboveplace] 200mm/sec FINE Offset,PR[47:cupoffsety]    ;
  49:  R[46:cupcounter]=R[46:cupcounter]+1    ;
  50:  PR[47,2:cupoffsety]=PR[47,2:cupoffsety]+100    ;
  51:  IF R[46:cupcounter]<2,JMP LBL[3] ;
  52:   ;
  53:  R[46:cupcounter]=0    ;
  54:  PR[47,2:cupoffsety]=150    ;
  55:  PR[47,3:cupoffsety]=360    ;
  56:  LBL[4] ;
  57:  CALL A_PICKCUP    ;
  58:L PR[55:aboveplace] 200mm/sec FINE Offset,PR[47:cupoffsety]    ;
  59:L PR[54:place1cup] 200mm/sec FINE Offset,PR[47:cupoffsety]    ;
  60:  RO[3:OFF:Turn Vac On]=OFF ;
  61:L PR[55:aboveplace] 200mm/sec FINE Offset,PR[47:cupoffsety]    ;
  62:   ;
  63:  WAIT   5.00(sec) ;
  64:  CALL A_UNSTACK4    ;
/POS
/END
