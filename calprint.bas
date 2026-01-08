    2 REM Calendar Print 2.0
    3 REM  by Ryan Gray, Dec 2022
    4 REM Incorporates CALENDAR  from Fort Worth Timex Sinclair  User Group 2068 library tape.
    5 REM For the Fuse emulator, find the printout.pbm file
    6 REM For Linux/Mac, it's    your home folder, for Windows,  it's your %USERPROFILE% folder.
    7 REM Delete printout.pbm,   then launch Fuse. Set Options>Peripherals>General to Emulate Printers and turn on ZX Printer.
    8 REM Run this program. It   will make printout.pbm (portable bitmap) with printer image of  the pix and calendars.
    9 CLS : PRINT "Calendar Print"''
   19 GO SUB 8000: REM Months
   20 LET A$="SUN MON TUE WED THU FRI SAT"
   25 INPUT "Year for calendar: ";y
   30 IF Y<1752 THEN PRINT "YEAR CANNOT BE LESS THAN 1752": GO TO 30
   31 LET p1=1: LET p2=0
   32 GO SUB 600
   33 RANDOMIZE 0
   38 CLS 
   39 IF px>1 THEN GO TO 50
   40 PRINT "Prepare images tape, then press a key."
   45 PAUSE 0
   50 FOR m=1 TO 12
   51 CLS 
   52 IF p2=1 THEN GO SUB 600
   53 IF px=3 THEN GO TO 80
   54 IF px=2 THEN GO SUB 2000: GO TO 70
   55 IF px=4 THEN GO TO 590
   56 IF px=0 THEN GO TO 591
   57 PRINT '"Prepare tape for SCREEN$ pic for";m$(m, TO n(m));", then press a key."
   58 PAUSE 0
   59 CLS 
   60 PRINT AT 8,0;"Loading pic for ";m$(m)
   65 LOAD ""SCREEN$ 
   66 BEEP 0.1,10: BEEP 0.2,0
   70 COPY : REM Print pic
   75 CLS  
   80 LET f=1: GO SUB 9100: REM Font 1
   85 LET b=INT ((32-n(m)-5)/2)
   90 PRINT AT 3,b;m$(m, TO n(m));" ";y
   95 LPRINT 'TAB b;m$(m, TO n(m));" ";y
  100 LET f=2: GO SUB 9100: REM Font 2
  105 PRINT AT 4,b;m$(m, TO n(m));" ";y
  110 LPRINT TAB b;m$(m, TO n(m));" ";y
  115 LET f=0: GO SUB 9100: REM ROM font
  120 LET mo=m
  125 REM Gen and print month
  130 PRINT AT 6,3;A$
  131 LPRINT : LPRINT TAB 3;A$
  140 GO SUB 250
  150 PRINT AT 8,Z*4+3;
  151 LPRINT : LPRINT TAB Z*4+3;
  160 LET mo=mo+1
  170 GO SUB 250
  180 LET Z=Z+7*(Z=0)
  190 LET c=1
  200 FOR I=1 TO 31
  210 PRINT " " AND I<10;I;"  ";
  211 LPRINT " " AND I<10;I;"  ";
  220 IF I>27 AND 30-PEEK 23688=Z*4 THEN GO TO 500
  230 IF PEEK 23688=2 THEN PRINT ''"   ";: LPRINT ''"   ";: LET c=c+1
  240 NEXT I
  245 GO TO 500
  250 LET X=(mo=1)+(mo=2)
  260 LET Q=Y-X
  270 LET X=mo+X*12
  280 LET P=INT (Q/100)
  290 LET Z=INT (13*(X+1)/5)+INT (5*Q/4)+INT (P/4)-P
  300 LET Z=Z-7*INT (Z/7)
  310 RETURN 
  500 REM Done with month 
  501 REM Print blank lines for a consistent number of rows for each month.
  505 PRINT : LPRINT 
  510 FOR I=c TO 6
  520 PRINT '': LPRINT ''
  530 NEXT I
  580 LPRINT '''': REM Print extra space between months
  590 NEXT m
  599 STOP 
  600 REM Picture choices
  601 REM p1=1 for first time
  602 REM p2=1 to ask each time
  610 IF p1=1 THEN PRINT '"Choice for monthly pictures:"
  612 IF p1=0 THEN PRINT '"Picture for ";m$(m, TO n(m));":"
  620 PRINT '"1: Load SCREEN$ picture"'"2: Generate graphic picture"'"3: No picture"
  630 IF p1=1 THEN PRINT "4: Ask for each month"
  631 IF p2=1 THEN PRINT "4: Skip month"'"0: Skip the rest"
  640 INPUT px
  650 IF px<1-p2 OR px>3+p2+p1 THEN BEEP 0.5,0: GO TO 640
  660 LET p1=0
  670 IF px=4 THEN LET p2=1
  690 RETURN 
 2000 REM Random picture
 2010 CLS 
 2019 REM Largish odd integer
 2020 LET g=INT (RND*1500)*2+101
 2022 IF g/3=INT (g/3) THEN GO TO 2020
 2030 PLOT 127,0
 2040 DRAW OVER 1;0,175,g*PI
 2099 RETURN 
 8000 REM Init vars
 8005 DIM m$(12,9): DIM n(12)
 8010 RESTORE 8900
 8020 FOR a=1 TO 12
 8030 READ z$
 8040 LET n(a)=LEN z$
 8050 LET m$(a)=z$
 8060 NEXT a
 8099 RETURN 
 8900 DATA "January","February","March","April","May","June","July","August","September","October","November","December"
 9000 REM Font load & init
 9010 GO SUB 9300: REM Get rt
 9015 POKE rt+1,123: POKE rt+2,231: REM Signature we moved RAMTOP
 9016 DIM d(2): DIM l(2): DIM h(2)
 9017 LET d(1)=rt+3: REM Font 1
 9018 LET d(2)=d(1)+768: REM #2
 9020 PRINT "Loading fonts..."
 9025 LOAD "2xTop"CODE d(1)
 9030 LOAD "2xBottom"CODE d(2)
 9040 FOR a=1 TO 2
 9041 REM Calc font addresses low and high bytes
 9050 LET h(a)=INT (d(a)/256)-1
 9060 LET l(a)=d(a)-(h(a)+1)*256
 9061 PRINT "Font ";a;" at ";d(a)
 9070 NEXT a
 9090 RETURN 
 9100 REM Font select
 9110 IF f=0 THEN LET lo=0: LET hi=60: GO TO 9180
 9120 LET lo=l(f): LET hi=h(f)
 9180 POKE 23606,lo: POKE 23607,hi
 9190 RETURN 
 9200 REM Patch "0" for no /
 9202 RESTORE 9290
 9210 LET o=8*(CODE "0"-32)
 9220 FOR b=1 TO 2
 9230 FOR a=0 TO 7
 9240 READ x
 9245 REM PRINT d(b)+o+a,x
 9250 POKE d(b)+o+a,x
 9260 NEXT a
 9270 NEXT b
 9290 DATA 0,56,68,68,130,130,130,130
 9291 DATA 130,130,130,68,68,56,0,0
 9299 RETURN 
 9300 LET rt=PEEK 23730+256*PEEK 23731: REM RAMTOP
 9310 RETURN 
 9500 REM Autostart here
 9510 GO SUB 9300: REM Set rt
 9520 IF PEEK (rt+1)<>123 OR PEEK (rt+2)<>231 THEN CLEAR rt-768*2-2
 9530 REM Can't do CLEAR in a GO SUB or we get RETURN w/o GO SUB
 9540 GO SUB 9000: REM Fonts
 9550 GO SUB 9200: REM Patch "0"
 9599 GO TO 1
