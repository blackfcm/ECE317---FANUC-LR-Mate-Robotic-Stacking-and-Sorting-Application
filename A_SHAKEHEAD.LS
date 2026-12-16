/PROG  A_SHAKEHEAD
/ATTR
OWNER		= MNEDITOR;
COMMENT		= "";
PROG_SIZE	= 808;
CREATE		= DATE 26-11-22  TIME 02:18:52;
MODIFIED	= DATE 26-12-02  TIME 00:09:34;
FILE_NAME	= ;
VERSION		= 0;
LINE_COUNT	= 10;
MEMORY_SIZE	= 1140;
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
   3:L PR[49:stackcuphome] 1000mm/sec FINE    ;
   4:J P[1] 50% FINE    ;
   5:J P[2] 50% FINE    ;
   6:J P[3] 50% FINE    ;
   7:J P[2] 50% FINE    ;
   8:J P[3] 50% FINE    ;
   9:J P[1] 50% FINE    ;
  10:L PR[49:stackcuphome] 200mm/sec FINE    ;
/POS
P[1]{
   GP1:
	UF : 0, UT : 1,		CONFIG : 'N U T, 0, 0, 0',
	X =   462.896  mm,	Y =     6.066  mm,	Z =   123.411  mm,
	W =   152.365 deg,	P =    -1.424 deg,	R =   -87.672 deg
};
P[2]{
   GP1:
	UF : 0, UT : 1,		CONFIG : 'N U T, 0, 0, 0',
	X =   462.898  mm,	Y =     6.073  mm,	Z =   123.398  mm,
	W =   156.548 deg,	P =   -15.118 deg,	R =  -115.973 deg
};
P[3]{
   GP1:
	UF : 0, UT : 1,		CONFIG : 'N U T, 0, 0, 0',
	X =   464.010  mm,	Y =     6.176  mm,	Z =   125.515  mm,
	W =   155.526 deg,	P =    13.329 deg,	R =   -58.092 deg
};
/END
