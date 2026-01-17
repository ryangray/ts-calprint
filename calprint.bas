    2 REM Calendar Print 2.1.3
    3 REM by Ryan Gray, Jan 2026
#012345678901234567890123456789  012345678901234567890123456789  012345678901234567890123456789  01234567890123456789012345678901
    4 REM Incorporates CALENDAR  by Chuck Dawson from the Fort   Worth Timex Sinclair User Group 2068 library tape.
    5 REM For the Fuse emulator, find and delete the printout.pbmfile (while Fuse is not running)
    6 REM For Linux/Mac, it's in your home folder, for Windows,  your %USERPROFILE% folder.
    7 REM Launch Fuse and set    Options>Peripherals>General to  Emulate Printers and turn on    ZX Printer.
    8 REM Run this program. It   will make a new printout.pbm    file (portable bitmap) with the printer image of the calendar.
    9 REM The image is 256 pixelswide, and if using 3 blank linesbetween date rows, each month   image is 496 pixels high.
   10 CLS : PRINT "Calendar Print"''
   14 GO SUB 9000: REM Fonts
   15 GO SUB 9200: REM Patch "0"
   16 GO SUB 2100: REM g()
   17 LET p1=1
   19 GO SUB 8000: REM Months
   20 LET A$="SUN MON TUE WED THU FRI SAT"
   21 INPUT "0:Normal size date numbers, or  1:Tiny size? ";tiny
   22 IF tiny THEN GO SUB 3000: REM UDGs
   23 INPUT "Number of blank lines bewteen   rows (3 is recommended):";nl: IF nl<0 THEN GO TO 23
   24 INPUT "1:Cut line between months or    0:No cut line? ";cut
   25 INPUT "Year for calendar (0=exit):";y: IF y=0 THEN STOP 
   26 LET pr=1: IF y<0 THEN LET pr=0: LET y=ABS y: REM negative year for no printing
   27 IF Y<1752 THEN PRINT "YEAR CANNOT BE LESS THAN 1752": GO TO 25
   28 INPUT "Month (1-12, or 0 for all):";sm
   29 CLS 
   30 LET px=4
   31 LET p1=sm=0: LET p2=sm<>0
   32 IF sm=0 THEN GO SUB 600
   34 IF p1 AND pr AND cut THEN GO SUB 580
   35 LET p1=0
   38 CLS 
   39 IF px>1 THEN GO TO 50
   40 PRINT "Prepare images tape, then press a key."
   45 PAUSE 0
   50 FOR m=(1 AND sm=0)+sm TO (12 AND sm=0)+sm
   51 CLS 
   52 IF p2=1 THEN GO SUB 600
   53 IF px=3 THEN GO TO 75
   54 IF px=2 THEN GO SUB 2000: GO TO 70
   56 PRINT '"Prepare tape for SCREEN$ pic for";m$(m, TO n(m));", then press a key."
   57 PRINT '"After loading is finished, therewill be a beep. Press 1 or 2 if you need to scroll the image up 1 or 2 lines, 0 to load a"
   58 PRINT "different SCREEN$, 7 to cycle   tape back before first screen,  otherwise press any other key."
   59 PAUSE 0: CLS 
   60 PRINT AT 8,0;"Loading pic for ";m$(m)
   61 LOAD ""SCREEN$ 
   62 BEEP 0.1,0: BEEP 0.2,10
   63 LET k$=INKEY$: IF k$="" THEN GO TO 63
   64 PRINT AT 21,0
   65 IF k$="7" THEN BEEP 0.1,10: BEEP 0.2,0: PRINT "Please wait...": LOAD "2xBottom"CODE d(2): GO TO 56
   66 IF k$="2" THEN PRINT ''
   67 IF k$="1" THEN PRINT 
   68 IF k$="0" THEN CLS : BEEP 0.1,10: BEEP 0.2,0: GO TO 56
   69 BEEP 0.2,0: BEEP 0.1,10
   70 IF pr THEN LPRINT ''
   72 IF pr THEN COPY : REM Print pic
   75 CLS  
# Print month and year in large font
   80 LET f=1: GO SUB 9100: REM Font 1
   85 LET b=16-INT ((n(m)+5)/2)
   90 PRINT TAB b;m$(m, TO n(m));" ";y
   92 IF NOT pr THEN GO TO 100
   94 FOR j=1 TO nl+(nl<2): LPRINT : NEXT j
   95 LPRINT TAB b;m$(m, TO n(m));" ";y
  100 LET f=2: GO SUB 9100: REM Font 2
  105 PRINT TAB b;m$(m, TO n(m));" ";y
  110 IF pr THEN LPRINT TAB b;m$(m, TO n(m));" ";y
  115 LET f=0: GO SUB 9100: REM ROM font
  120 LET mo=m
  125 REM Gen and print month
# Print configured blank rows before weekdays
  126 FOR j=1 TO nl: PRINT : IF pr THEN LPRINT 
  127 NEXT j
# Z is the weekday of the first day of the month (0=Sunday)
# Our weekday print starts in col 3
# Each day is printed 4 columns wide
  130 PRINT TAB 3;A$
  131 IF pr THEN LPRINT TAB 3;A$
# Print configured blank rows after weekdays 
  132 FOR j=1 TO nl: PRINT : IF pr THEN LPRINT 
  133 NEXT j
  140 GO SUB 250
  150 PRINT TAB Z*4+3;
  151 IF pr THEN LPRINT TAB Z*4+3;
# Get the values for the next month to get its start day.
  160 LET mo=mo+1
  170 GO SUB 250
# The end day for this month is then Z-1
# If next month starts on Sunday, add a week so Z-1 stays >= 0
  180 LET Z=Z+7*(Z=0)
# c is the week row we are on (1-6)
  190 LET c=1
# I = day number
  200 FOR I=1 TO 31
  201 POKE 23692,24: REM Avoid scroll?
  202 IF NOT tiny THEN GO TO 210
# Compose and print the tiny date
  204 GO SUB 400: PRINT " \u  ";: IF pr THEN LPRINT " \u  ";
  206 GO TO 220
# Print the normal size date
  210 PRINT " " AND I<10;I;"  ";
  212 IF pr THEN LPRINT " " AND I<10;I;"  ";
# 23688 S POSN: 33 minus the column number of the PRINT position
# Check if done with the month
  220 IF I>27 AND 30-PEEK 23688=Z*4 THEN GO TO 500
  230 IF PEEK 23688<>2 THEN GO TO 240
  231 REM End of week
  232 LET c=c+1
# Print configured blank rows after date row
  234 FOR j=0 TO nl
  236 PRINT : IF pr THEN LPRINT 
  238 NEXT j
  239 PRINT "   ";: IF pr THEN LPRINT "   ";
  240 NEXT I
  245 GO TO 500
# Calendar calulation from Chuck Dawson (Don't know where he got it)
# It computes the weekday (0-6) of the first day of the month in Z
  250 LET X=(mo=1)+(mo=2)
  260 LET Q=Y-X
  270 LET X=mo+X*12
  280 LET P=INT (Q/100)
  290 LET Z=INT (13*(X+1)/5)+INT (5*Q/4)+INT (P/4)-P
  300 LET Z=Z-7*INT (Z/7)
  310 RETURN 
  400 REM Tiny date number
  401 REM Tens from UDG A-J
  402 REM Ones from UDG K-T
  403 REM Compose them into UDG U
  410 LET i1=INT (I/10)
  411 LET i2=I-10*i1
  412 LET u=USR "u": GO SUB 460
  420 IF i1<1 THEN GO TO 430
  421 LET c=USR "k"+8*i1
  422 GO SUB 450
  430 LET c=USR "a"+8*i2
  431 GO SUB 450
  440 RETURN 
  450 FOR a=0 TO 7
  451 POKE u+a,PEEK (u+a)+PEEK (c+a): REM combine
  452 NEXT a
  453 RETURN 
  460 FOR a=0 TO 7
  461 POKE u+a,0: REM clear
  462 NEXT a
  463 RETURN 
  500 REM Done with year or a onemonth print
  501 REM Print blank lines for a consistent six week rows for each   month.
  505 FOR I=c TO 6
  510 FOR j=0 TO nl
  520 PRINT : IF pr THEN LPRINT 
  525 NEXT j
  530 NEXT I
  540 IF NOT pr THEN GO TO 560
  542 LPRINT 
  544 IF cut THEN GO SUB 580: GO TO 548
  546 LPRINT 
  550 NEXT m
  560 GO TO 25
  580 LPRINT "_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _"
  582 RETURN 
  600 REM Picture choices
  601 REM p1=1 for first time
  602 REM p2=1 to ask each time
  610 IF p1=1 THEN PRINT '"Choice for monthly pictures:"
  612 IF p1=0 THEN PRINT '"Picture for ";m$(m, TO n(m));":"
  620 PRINT '"1: Load SCREEN$ picture"'"2: Generated graphic picture"'"3: No picture"
  630 IF p1=1 THEN PRINT "4: Ask for each month"
  632 PRINT "0: Stop"
  640 INPUT px
  642 IF px=0 THEN GO TO 25
  650 IF px<0 OR px>3+p1 THEN BEEP 0.5,0: GO TO 640
  660 LET p1=0
  670 IF px=4 THEN LET p2=1
  690 RETURN 
 2000 REM Generated picture
 2020 CLS 
 2030 PLOT 127,0
 2040 DRAW OVER 1;0,175,g(m)*PI
 2099 RETURN 
 2100 RESTORE 2200
 2105 DIM g(12)
 2110 FOR a=1 TO 12
 2120 READ g(a)
 2130 NEXT a
 2140 RETURN 
 2200 DATA 1771,729,789,3333,715,1753,2773,721,1629,753,1237,771
 3000 REM UDGs for tiny dates
 3005 PRINT "UDG init ... ";
 3010 RESTORE 3090
 3020 FOR a=0 TO 9
 3030 LET c=USR "a"+8*a
 3040 FOR b=0 TO 7
 3050 READ i: POKE c+b,i
 3060 POKE c+b+80,i*16
 3070 NEXT b: NEXT a
 3080 PRINT "Done": RETURN 
 3087 REM Little numbers UDGs
 3088 REM \a\b\c\d\e\f\g\h\i\j\k\l\m\n\o\p\q\r\s\t
 3089 REM ABCDEFGHIJKLMNOPQRST
 3090 DATA 0,4,10,10,10,10,4,0
 3091 DATA 0,4,12,4,4,4,14,0
 3092 DATA 0,4,10,2,4,8,14,0
 3093 DATA 0,14,2,4,2,10,4,0
 3094 DATA 0,2,10,10,14,2,2,0
 3095 DATA 0,14,8,12,2,2,12,0
 3096 DATA 0,6,8,12,10,10,4,0
 3097 DATA 0,14,10,2,4,4,4,0
 3098 DATA 0,14,10,4,10,10,14,0
 3099 DATA 0,4,10,10,6,2,4,0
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
 9012 POKE rt+1,123: POKE rt+2,231: REM Signature that we moved  RAMTOP
 9014 DIM d(2): DIM l(2): DIM h(2)
 9016 LET d(1)=rt+3: REM Font 1
 9017 LET d(2)=d(1)+768: REM #2
 9018 IF PEEK (rt+3)<>213 THEN GO TO 9040: REM Fonts have been loaded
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
 9200 REM Patch "0" for no slash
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
 9399 REM Save program GOTO 9400
 9400 PRINT '"Saving program"
 9402 SAVE "calprint" LINE 9500
 9410 PRINT '"Saving font 1"
 9412 SAVE "2xTop"CODE d(1),768
 9420 PRINT '"Saving font 2"
 9422 SAVE "2xBottom"CODE d(2),768
 9499 REM Autorun line 9500
 9500 REM Initialize
 9510 GO SUB 9300: REM Get rt
# If our signature bytes are not at rt+1 and rt+2, then we've not moved it down for the fonts yet.
# 213 is poked to the first font byte before we load the font to signal that rt was moved but the font hasn't been loaded yet.
 9520 IF PEEK (rt+1)<>123 OR PEEK (rt+2)<>231 THEN CLEAR rt-768*2-2: GO SUB 9300: POKE rt+3,213
 9530 REM Can't do CLEAR in a GO SUB or we get RETURN w/o GO SUB
 9599 RUN 1
