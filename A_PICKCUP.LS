/PROG  A_PICKCUP
/ATTR
OWNER		= MNEDITOR;
COMMENT		= "";
PROG_SIZE	= 776;
CREATE		= DATE 26-11-07  TIME 23:47:38;
MODIFIED	= DATE 26-11-22  TIME 01:27:10;
FILE_NAME	= ;
VERSION		= 0;
LINE_COUNT	= 15;
MEMORY_SIZE	= 1088;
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
   4:J PR[49:stackcuphome] 50% FINE    ;
   5:  //WAIT   3.00(sec) ;
   6:  //WAIT DI[54:OFF:Lid Station]=ON    ;
   7:J PR[52:abovecup] 50% FINE    ;
   8:L P[1] 200mm/sec FINE    ;
   9:  RO[3:OFF:Turn Vac On]=ON ;
  10:  WAIT    .25(sec) ;
  11:J PR[52:abovecup] 50% FINE    ;
  12:J PR[49:stackcuphome] 50% FINE    ;
  13:  //WAIT    .50(sec) ;
  14:  //DO[48:OFF:Command Complete]=PULSE,1.0sec ;
  15:J PR[51:above_cup_2] 50% FINE    ;
/POS
P[1]{
   GP1:
	UF : 0, UT : 1,		CONFIG : 'N U T, 0, 0, 0',
	X =    20.456  mm,	Y =  -275.263  mm,	Z =    18.182  mm,
	W =   136.610 deg,	P =     2.205 deg,	R =   144.243 deg
};
/END
