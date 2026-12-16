/PROG  A_UNSTACK1
/ATTR
OWNER		= MNEDITOR;
COMMENT		= "";
PROG_SIZE	= 589;
CREATE		= DATE 26-11-28  TIME 21:23:54;
MODIFIED	= DATE 26-12-02  TIME 00:14:16;
FILE_NAME	= ;
VERSION		= 0;
LINE_COUNT	= 22;
MEMORY_SIZE	= 873;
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
  10:   ;
  11:   ;
  12:  R[46:cupcounter]=0    ;
  13:L PR[55:aboveplace] 1000mm/sec FINE    ;
  14:L PR[54:place1cup] 200mm/sec FINE    ;
  15:  RO[3:OFF:Turn Vac On]=ON ;
  16:  WAIT    .25(sec) ;
  17:L PR[55:aboveplace] 200mm/sec FINE    ;
  18:L PR[49:stackcuphome] 1000mm/sec FINE    ;
  19:L PR[57:unstackabove] 1000mm/sec FINE    ;
  20:L PR[58:unstackplace] 200mm/sec FINE    ;
  21:  RO[3:OFF:Turn Vac On]=OFF ;
  22:L PR[49:stackcuphome] 1000mm/sec FINE    ;
/POS
/END
