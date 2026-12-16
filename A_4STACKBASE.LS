/PROG  A_4STACKBASE
/ATTR
OWNER		= MNEDITOR;
COMMENT		= "";
PROG_SIZE	= 688;
CREATE		= DATE 26-12-01  TIME 00:42:48;
MODIFIED	= DATE 26-12-02  TIME 00:18:36;
FILE_NAME	= ;
VERSION		= 0;
LINE_COUNT	= 10;
MEMORY_SIZE	= 1028;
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
   1:   ;
   2:   ;
   3:   ;
   4:  CALL A_PICKCUP    ;
   5:   ;
   6:L P[21] 1000mm/sec FINE    ;
   7:   ;
   8:L PR[54:place1cup] 200mm/sec FINE Offset,PR[47:cupoffsety]    ;
   9:  RO[3:OFF:Turn Vac On]=OFF ;
  10:L P[21] 200mm/sec FINE    ;
/POS
P[21]{
   GP1:
	UF : 0, UT : 1,		CONFIG : 'N U T, 0, 0, 0',
	X =   360.235  mm,	Y =   157.200  mm,	Z =     7.785  mm,
	W =   138.630 deg,	P =     1.268 deg,	R =   -87.292 deg
};
/END
