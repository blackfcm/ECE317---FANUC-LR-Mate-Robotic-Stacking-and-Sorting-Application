/PROG  A_STACKVISION
/ATTR
OWNER		= MNEDITOR;
COMMENT		= "";
PROG_SIZE	= 964;
CREATE		= DATE 26-11-17  TIME 00:21:22;
MODIFIED	= DATE 26-11-22  TIME 03:00:18;
FILE_NAME	= ;
VERSION		= 0;
LINE_COUNT	= 24;
MEMORY_SIZE	= 1412;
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
   4:  LBL[10] ;
   5:J P[1] 50% FINE    ;
   6:  WAIT    .20(sec) ;
   7:   ;
   8:  VISION RUN_FIND 'A_STACKACE'    ;
   9:  VISION GET_OFFSET 'A_STACKACE' VR[1] JMP LBL[100] ;
  10:  R[52]=VR[1].MODELID ;
  11:   ;
  12:  IF R[52:cardrecognize]=1,CALL A_STACKCUPS1 ;
  13:  IF R[52:cardrecognize]=2,CALL A_STACKCUPS2 ;
  14:  IF R[52:cardrecognize]=3,CALL A_STACKCUPS3 ;
  15:  IF R[52:cardrecognize]=4,CALL A_STACK_CUP4 ;
  16:  JMP LBL[5] ;
  17:   ;
  18:  LBL[100] ;
  19:  CALL A_SHAKEHEAD    ;
  20:  PAUSE ;
  21:  JMP LBL[10] ;
  22:  LBL[5] ;
  23:  PAUSE ;
  24:  JMP LBL[10] ;
/POS
P[1]{
   GP1:
	UF : 0, UT : 1,		CONFIG : 'N U T, 0, 0, 0',
	X =   579.172  mm,	Y =   112.051  mm,	Z =  -165.779  mm,
	W =   136.369 deg,	P =      .807 deg,	R =   -93.614 deg
};
/END
