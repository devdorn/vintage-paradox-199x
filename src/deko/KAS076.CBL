P     *@IDENT
P      IDENTIFICATION DIVISION.
       PROGRAM-ID.            KAS076.

      * ruehl d-mc-fb1.dat erzeugen !!!!!!!!!!!

       AUTHOR.		      U.H.
       DATE-WRITTEN.          09.01.94.
P     /
      *@IDENT50
      *.----------------------------------------------------------------
     ?*DOC 003 COBOL
      *.----------------------------------------------------------------
      *.V/PGS
      *.P  G  S   -    P R O G R A M   G E N E R A T I N G   S Y S T E M
      *.RELEASE  2.00		   -				DEZ 1989
      *.----------------------------------------------------------------
      *.
      *.
      *.	 -------------------------------------------------------
      *.	 PROG-ID	 VERSION       V-ART	  AUTHOR
      *.	 -------------------------------------------------------
      *.         KAS075                        NEW        ULI HINKEL
      *!         -------------------------------------------------------
      *.
      *.
      *.	 -------------------------------------------------------
      *.	 GEN-TYPE	 DATE	       TIME	  DDS
      *.	 -------------------------------------------------------
      *.	 BSG/LSG	 24.11.90      17:15:39   OFF
      *.	 -------------------------------------------------------
      *.
      *.
      *.V
      *.----------------------------------------------------------------
P     /
P     *@IDENT60
P#   ?*DOC SAMMELN KREDIT-VERKAEUFE
P     *@ENVIR
P      ENVIRONMENT DIVISION.
P      CONFIGURATION SECTION.
P    #*MAC $COMPUTER.
     # SOURCE-COMPUTER. MICRO-FOCUS-COBOL.
     # OBJECT-COMPUTER. MICRO-FOCUS-COBOL.
     #*****ENDE $COMPUTER
P      SPECIAL-NAMES.
P    #*MAC $SPECIAL.
     #	   SCMSEQ IS STANDARD-1
     #	   CONSOLE IS CRT
     #	   SYSOUT IS TX
     #	   SYSIN IS TY
     #	   DECIMAL-POINT IS COMMA.
     #*****ENDE $SPECIAL
P     *-----------------------------------------------------------------
P#    *2
P      INPUT-OUTPUT SECTION.
P      FILE-CONTROL.
           SELECT INP ASSIGN TO INP-FILE-ID
		  ORGANIZATION IS LINE SEQUENTIAL
                  FILE STATUS IS INP-STATUS.
           SELECT OUT ASSIGN TO OUT-FILE-ID
		  ORGANIZATION IS LINE SEQUENTIAL
                  FILE STATUS IS OUT-STATUS.
P     *-----------------------------------------------------------------
P     /
P     *-----------------------------------------------------------------
P     *@FILE
P      DATA DIVISION.
P     *-----------------------------------------------------------------
P#    *3
P      FILE SECTION.
P#    *E
P     *-----------------------------------------------------------------
       FD  INP
	   LABEL RECORD STANDARD
           RECORD CONTAINS 100 CHARACTERS.
       01  INP-REC-AREA.
           02 FILLER                         PIC  X(100).
009500 01   INP-SATZ.
            05 INP-BELEGNR         PIC 9(0006).
            05 FILLER              PIC X(0010).
            05 INP-ARTNR           PIC X(0010).
            05 FILLER              PIC X(0014).
            05 INP-BETRAG          PIC S9(007)V99.
            05 FILLER              PIC X(0005).
            05 INP-BELART          PIC X(0002).
            05 FILLER              PIC X(0008).
            05 INP-KUNDE           PIC X(0006).
            05 FILLER              PIC X(0030).
P     *-----------------------------------------------------------------
       FD  OUT
	   LABEL RECORD STANDARD
           RECORD CONTAINS 100 CHARACTERS.
       01  OUT-REC-AREA.
           02 FILLER                         PIC  X(100).
009500 01   OUT-SATZ.
            05 OUT-BELEGNR         PIC 9(0006).
            05 FILLER              PIC X(0034).
            05 OUT-BETRAG          PIC S9(007)V99.
            05 FILLER              PIC X(0015).
            05 OUT-KUNDE           PIC X(0006).
            05 FILLER              PIC X(0011).
            05 out-skto            PIC s9(0005)V99.
            05 FILLER              PIC X(0012).
P     *-----------------------------------------------------------------
P     *@WORK
P      WORKING-STORAGE SECTION.
P     *-----------------------------------------------------------------
P      01  B-BEDINGUNGSFELDER.
P	   02 B99-D-DUMMY		     PIC  X(001).
P     *-----------------------------------------------------------------
P     /
P     *-----------------------------------------------------------------
P      01  E-ERROR-MESSAGES.
P	   02 E99-D-DUMMY		     PIC  X(001).
P     *-----------------------------------------------------------------
P     /
P     *-----------------------------------------------------------------
P      01  I-INDEX-FELDER.
P	   02 I99-D-DUMMY		     PIC  X(001).
P     *-----------------------------------------------------------------
P     /
P     *-----------------------------------------------------------------
P      01  K-KONSTANTEN-FELDER.
P	   02 K99-D-DUMMY		     PIC  X(001).

P     *-----------------------------------------------------------------
P     /
P     *-----------------------------------------------------------------
P      01  R-RECHENFELDER.
P	   02 R99-D-DUMMY		     PIC  X(001).
P     *-----------------------------------------------------------------
P     /
P     *-----------------------------------------------------------------
P      01  T-TABELLEN.
P	   02 T99-D-DUMMY		     PIC  X(001).
P     *-----------------------------------------------------------------
P     /
P     *-----------------------------------------------------------------
P      01  Z-ZWISCHENFELDER.
P          02 Z99-D-DUMMY                    pic  x(001).
P     *-----------------------------------------------------------------
P     /
P     *-----------------------------------------------------------------
       01  INP-STATUS.
           02 INP-STATUS-1                   PIC  X(001).
              88 INP-NORMAL-EXIT                  VALUE "0".
              88 INP-EOF                          VALUE "1".
              88 INP-NOT-FOUND                    VALUE "2".
              88 INP-PERMANENT-ERROR              VALUE "3".
           02 INP-STATUS-2                   PIC  X(001).
       01  INP-COND                          PIC  9(004) COMP.
           88 INP-NOT-READY                       VALUE 0.
           88 INP-READY                           VALUE 1 THRU 3.
           88 INP-READY-FOR-READ                  VALUE 1.
           88 INP-READY-FOR-WRITE                 VALUE 2.
           88 INP-READY-FOR-READ-WRITE            VALUE 3.
           88 INP-END-OF-FILE                     VALUE 90.
           88 INP-ERROR                           VALUE 99.
       01  INP-FILE-ID                       PIC  X(035)
                                           VALUE "c:\kasse1\d-mc-pr1".
P     *-----------------------------------------------------------------
       01  OUT-STATUS.
           02 OUT-STATUS-1                   PIC  X(001).
              88 OUT-NORMAL-EXIT                  VALUE "0".
              88 OUT-EOF                          VALUE "1".
              88 OUT-NOT-FOUND                    VALUE "2".
              88 OUT-PERMANENT-ERROR              VALUE "3".
           02 OUT-STATUS-2                   PIC  X(001).
       01  OUT-COND                          PIC  9(004) COMP.
           88 OUT-NOT-READY                       VALUE 0.
           88 OUT-READY                           VALUE 1 THRU 3.
           88 OUT-READY-FOR-READ                  VALUE 1.
           88 OUT-READY-FOR-WRITE                 VALUE 2.
           88 OUT-READY-FOR-READ-WRITE            VALUE 3.
           88 OUT-END-OF-FILE                     VALUE 90.
           88 OUT-ERROR                           VALUE 99.
       01  OUT-FILE-ID                       PIC  X(035)
                                      VALUE "c:\kasse1\d-mc-fb1.dat".
P     *-----------------------------------------------------------------
P     /
P     *@PROC
P      PROCEDURE DIVISION.
P      MAIN SECTION.
P      O-PROG.
P#    *A
           PERFORM INP-OPEN-INPUT THRU INP-EXIT.
           PERFORM OUT-OPEN-OUTPUT THRU OUT-EXIT.
P#    *E
P      P-PROG.
P#    *C
           MOVE 0 TO OUT-BELEGNR.
           PERFORM INP-READ-NEXT THRU INP-EXIT.
           PERFORM A1-VERARBEITUNG THRU A1-EXIT
              UNTIL NOT INP-NORMAL-EXIT.
           IF OUT-BELEGNR NOT = 0
              PERFORM OUT-WRITE THRU OUT-EXIT.
P#    *E
P      C-PROG.
P#    *D
           PERFORM INP-CLOSE THRU INP-EXIT.
           PERFORM OUT-CLOSE THRU OUT-EXIT.
P#    *E
P      E-PROG.
P	   STOP RUN.
P     *-----------------------------------------------------------------
P     /
P     *@SUBR01
P     *-----------------------------------------------------------------
       A1-VERARBEITUNG.
           IF INP-KUNDE = "000000" OR
              INP-KUNDE = "      "
              GO TO A1-READ-NEXT.

           IF INP-BELEGNR = OUT-BELEGNR
              IF INP-ARTNR = "150"
      * gibt es nicht bei ruehl !
                 IF INP-BELART = "VQ" or "vq"
      * damit der Bruttobetrag um Skonto reduziert wird !
                    add INP-BETRAG to OUT-BETRAG
                    move zero to out-skto
                    add inp-betrag to out-skto
                    GO TO A1-READ-NEXT
                 else
                    move inp-betrag to out-skto
                    GO TO A1-READ-NEXT
              ELSE
                 ADD INP-BETRAG TO OUT-BETRAG
                 GO TO A1-READ-NEXT.

           IF OUT-BELEGNR NOT = 0
              PERFORM OUT-WRITE THRU OUT-EXIT.
           MOVE INP-SATZ TO OUT-SATZ.
       A1-READ-NEXT.
           PERFORM INP-READ-NEXT THRU INP-EXIT.
       A1-EXIT.
           EXIT.
P     *-----------------------------------------------------------------
P     *@MODUL
P      MODULE SECTION.
P     *-----------------------------------------------------------------
       INP-OPEN-INPUT.
           IF INP-READY
              DISPLAY "INP DUPLICATE OPEN" UPON TX
              MOVE 99 TO INP-COND
              GO TO INP-EXIT.
           OPEN INPUT INP.
           MOVE 1 TO INP-COND.
           GO TO INP-EXIT.
       INP-OPEN-OUTPUT.
           IF INP-READY
              DISPLAY "INP DUPLICATE OPEN" UPON TX
              MOVE 99 TO INP-COND
              GO TO INP-EXIT.
           OPEN OUTPUT INP.
           MOVE 2 TO INP-COND.
           GO TO INP-EXIT.
       INP-CLOSE.
           IF INP-NOT-READY
              DISPLAY "INP DUPLICATE CLOSE" UPON TX
              MOVE 99 TO INP-COND
              GO TO INP-EXIT.
           CLOSE INP.
           MOVE 0 TO INP-COND.
           GO TO INP-EXIT.
       INP-READ-NEXT.
           IF INP-NOT-READY
              DISPLAY "INP FILE NOT READY FOR USE" UPON TX
              MOVE 99 TO INP-COND
              GO TO INP-EXIT.
           IF INP-READY-FOR-WRITE
              DISPLAY "INP NOT READY FOR READ" UPON TX
              MOVE 99 TO INP-COND
              GO TO INP-EXIT.
           READ INP AT END
             MOVE 90 TO INP-COND
             GO TO INP-EXIT.
           GO TO INP-EXIT.
       INP-WRITE.
           IF INP-NOT-READY
              DISPLAY "INP NOT READY FOR USE" UPON TX
              MOVE 99 TO INP-COND
              GO TO INP-EXIT.
           IF INP-READY-FOR-READ
              DISPLAY "INP NOT READY FOR WRITE" UPON TX
              MOVE 99 TO INP-COND
              GO TO INP-EXIT.
           WRITE INP-REC-AREA
             GO TO INP-EXIT.
           GO TO INP-EXIT.
       INP-EXIT.
           EXIT.
      *--------------------------------------------------
       OUT-OPEN-OUTPUT.
           IF OUT-READY
              DISPLAY "OUT DUPLICATE OPEN" UPON TX
              MOVE 99 TO OUT-COND
              GO TO OUT-EXIT.
           OPEN OUTPUT OUT.
           MOVE 2 TO OUT-COND.
           GO TO OUT-EXIT.
       OUT-CLOSE.
           IF OUT-NOT-READY
              DISPLAY "OUT DUPLICATE CLOSE" UPON TX
              MOVE 99 TO OUT-COND
              GO TO OUT-EXIT.
           CLOSE OUT.
           MOVE 0 TO OUT-COND.
           GO TO OUT-EXIT.
       OUT-WRITE.
           IF OUT-NOT-READY
              DISPLAY "OUT NOT READY FOR USE" UPON TX
              MOVE 99 TO OUT-COND
              GO TO OUT-EXIT.
           IF OUT-READY-FOR-READ
              DISPLAY "OUT NOT READY FOR WRITE" UPON TX
              MOVE 99 TO OUT-COND
              GO TO OUT-EXIT.
           WRITE OUT-REC-AREA
             GO TO OUT-EXIT.
           GO TO OUT-EXIT.
       OUT-EXIT.
           EXIT.
      *--------------------------------------------------
      *
      *--------------------------------------------------
      *LAUFZEIT SCM   : 00:00:27
      *--------------------------------------------------
      *PASS-1	      : 17:16:00
      *PASS-2	      : 17:16:10
      *PASS-3	      : 17:16:14
      *PASS-4	      : 17:16:15
      *PASS-5	      : 17:16:20
      *PASS-6	      : 17:16:27
      *END	      : 17:16:27
      *--------------------------------------------------
