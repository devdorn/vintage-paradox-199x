       IDENTIFICATION DIVISION.
       PROGRAM-ID.            kas076B.

      * Minus-Werte entfernen !!!!!!!!!!!!!!!!!!!!!!ruehl)
      * aus d-mc-fb1.dat

       AUTHOR.                HINKEL.
       DATE-WRITTEN.          26.10.94.
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SOURCE-COMPUTER.       MICRO-FOCUS.
       OBJECT-COMPUTER.       MICRO-FOCUS.
       SPECIAL-NAMES.
           DECIMAL-POINT IS COMMA.
D     ******************************************************************
D      INPUT-OUTPUT SECTION.
D      FILE-CONTROL.
           SELECT INP ASSIGN TO INP-FILE-ID
                  ORGANIZATION IS line sequential
                  FILE STATUS IS INP-STATUS.
           SELECT OUT ASSIGN TO OUT-FILE-ID
                  ORGANIZATION IS LINE SEQUENTIAL
                  FILE STATUS IS OUT-STATUS.
      ******************************************************************
       DATA DIVISION.
      ******************************************************************
       FILE SECTION.
       FD  INP.
       01  INP-REC-AREA.
009600      05 mch-BELEGNUMMER     PIC 9(0006).
009700      05 mch-VERKNUMMER      PIC 9(0004).
009800      05 mch-TAG             PIC 9(0002).
            05 mch-MONAT           PIC 9(0002).
            05 mch-JAHR            PIC 9(0002).
            05 mch-ARTIKELNUMMER   PIC X(0010).
            05 mch-MENGE           PIC S9(0005)V99.
            05 mch-EINZELPREIS     PIC 9(0005)V99.
            05 mch-GESAMTPREIS     PIC S9(0007)V99.
            05 mch-KENNZEICHEN     PIC X(0001).
            05 mch-KASSNUMMER      PIC 9(0004).
            05 mch-VERKART.
              07 mch-VERKART1      PIC X(0001).
              07 mch-VERKART2      PIC X(0001).
            05 mch-LAGER-NR        PIC 9(0002).
            05 mch-vertreter-nr    pic 9(0004).
            05 filler              pic X(0002).
            05 mch-KUNDEN-NR       PIC X(0006).
            05 mch-kunde redefines mch-kunden-nr.
               07 mch-kd5          pic x(0005).
               07 mch-kd1          pic x(0001).
            05 mch-faktor          pic 9(0006).
            05 mch-KASSEN-NR       PIC 9(0001).
            05 mch-uhrzeit         pic 9(0004).
            05 mch-rabatt          pic S9(0005)v99.
            05 mch-konstante       pic 9(0003).
            05 kuerzel             pic x(0001).
            05 mch-marktnummer     pic 9(0006).
      *------------------------------------------------------------
       FD  OUT.
       01  OUT-REC-AREA.
009600      05 mch-BELEGNUMMER     PIC 9(0006).
009700      05 mck-VERKNUMMER      PIC 9(0004).
009800      05 mck-TAG             PIC 9(0002).
            05 mck-MONAT           PIC 9(0002).
            05 mck-JAHR            PIC 9(0002).
            05 mck-ARTIKELNUMMER   PIC X(0010).
            05 mck-MENGE           PIC 9(0005)V99.
            05 mck-EINZELPREIS     PIC 9(0005)V99.
            05 mck-GESAMTPREIS     PIC 9(0007)V99.
            05 mck-KENNZEICHEN     PIC X(0001).
            05 mck-KASSNUMMER      PIC 9(0004).
            05 mck-VERKART.
              07 mck-VERKART1      PIC X(0001).
              07 mck-VERKART2      PIC X(0001).
            05 mck-LAGER-NR        PIC 9(0002).
            05 mck-vertreter-nr    pic 9(0004).
            05 filler              pic X(0002).
            05 mck-KUNDEN-NR       PIC X(0006).
            05 mck-kunde redefines mck-kunden-nr.
               07 mck-kd5          pic x(0005).
               07 mck-kd1          pic x(0001).
            05 mck-faktor          pic 9(0006).
            05 mck-KASSEN-NR       PIC 9(0001).
            05 mck-uhrzeit         pic 9(0004).
            05 mck-rabatt          pic 9(0005)v99.
            05 mck-konstante       pic 9(0003).
            05 kuerzel             pic x(0001).
            05 mck-marktnummer     pic 9(0006).
      *------------------------------------------------------------
      ******************************************************************
      /
       WORKING-STORAGE SECTION.
      ******************************************************************

       01  kh-gesamtpreis        pic 9(0007)V99.
       01  kh-rabatt             pic 9(0005)V99.
       01  kh-menge              pic 9(0005)V99.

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
       01  INP-FILE-ID                       PIC  X(0025)
                                    VALUE "c:\kasse1\d-mc-fb1.dat".
      ******************************************************************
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
       01  OUT-FILE-ID                       PIC  X(0025)
                                    VALUE "c:\kasse1\d-mc-fb2.dat".
      ******************************************************************
D     /
D     ******************************************************************
D      PROCEDURE DIVISION.
D      PROGRAMM  SECTION.
D      P-PROG.
D          PERFORM P-PROG-WORK THRU P-PROG-EXIT.
D      C-PROG.
           close inp.
           close out.
D          STOP RUN.
D     ******************************************************************
D     /
D     ******************************************************************
D      P-PROG-WORK.

           open input inp.
           open output out.
       hd.
           read inp at end move 90 to inp-cond.
           if inp-end-of-file
              go to c-prog.

           move inp-rec-area to out-rec-area.

           move mch-gesamtpreis to kh-gesamtpreis.
           move mch-rabatt      to kh-rabatt.
           move mch-menge      to kh-menge.

           move kh-gesamtpreis to mck-gesamtpreis.
           move kh-rabatt      to mck-rabatt.
           move kh-menge       to mck-menge.

           write out-rec-area.
           go to hd.

D      P-PROG-EXIT.
D          EXIT.
D     ******************************************************************
