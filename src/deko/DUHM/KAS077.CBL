       IDENTIFICATION DIVISION.
       PROGRAM-ID.            kas077.

      * umformatieren d-mc-fb1.dat in d-mc-fib.dat (ruehl)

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
            05 mch-rabatt          pic 9(0005)v99.
            05 mch-konstante       pic 9(0003).
            05 kuerzel             pic x(0001).
            05 mch-marktnummer     pic 9(0006).
      *------------------------------------------------------------
       FD  OUT.
       01  OUT-REC-AREA.
009600      05 mco-firma           PIC 9(0004) value 0008.
            05 mco-KUNDEN-NR.
               07 mco-k1           pic x(0001).
               07 mco-k5           pic x(0005).
            05 mco-filale          PIC 9(0002).
            05 mco-vorzeichen      PIC 9(0001).
            05 mco-brutto-dm       PIC 9(0009)V99.
            05 mco-netto-dm        PIC 9(0009)V99.
            05 mco-mwst-prozent    PIC 9(0004).
            05 mco-mwst-dm         PIC 9(0007)V99.
009600      05 mco-BELEGNUMMER     PIC x(0006).
            05 mco-belout redefines mco-belegnummer.
               07 mco-bel-eins     pic 9(0006).
009800      05 mco-TAG             PIC 9(0002).
            05 mco-MONAT           PIC 9(0002).
            05 mco-JAHR1           PIC 9(0002).
            05 mco-erloeskonto     PIC 9(0006) value 0.
            05 mco-zahlungsziel    PIC 9(0002) value 0.
            05 mco-VERKART1        PIC 9(0001).
            05 mco-valutadatum     PIC 9(0006) value 0.
            05 mco-kostenstelle    PIC 9(0006) value 0.
            05 mco-mm              PIC 9(0002) value 0.
            05 mco-jahr.
               07 mco-19           pic 9(0002) value 19.
               07 mco-jj           pic 9(0002).
      *------------------------------------------------------------
      ******************************************************************
      /
       WORKING-STORAGE SECTION.
      ******************************************************************

       01  nettopreis                        pic 9(0009)V99.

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
                                    VALUE "c:\kasse1\d-mc-fb2.dat".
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
                                    VALUE "c:\kasse1\d-mc-fib.dat".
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

           move 0008 to mco-firma.
           move 19 to mco-19.
           move zero to mco-erloeskonto.
           move zero to mco-zahlungsziel.
           move zero to mco-valutadatum.
           move zero to mco-kostenstelle.

           move mch-belegnummer to mco-bel-eins.

           if mch-kd1 = space
              move mch-kd5 to mco-k5
              move 0 to mco-k1
           else
              move mch-kunden-nr to mco-kunden-nr.

           move mch-lager-nr to mco-filale.
           if mch-verkart2 = "S"
              move 0 to mco-vorzeichen mco-verkart1.
           if mch-verkart2 = "H"
              move 1 to mco-vorzeichen mco-verkart1.
           if mch-rabatt not = 0
              subtract mch-rabatt from mch-gesamtpreis.
           move mch-gesamtpreis to mco-brutto-dm.

           move zero to nettopreis
           move mco-brutto-dm to nettopreis
           compute nettopreis rounded = nettopreis * 100 /
                                                (15,00 + 100)
           move nettopreis to mco-netto-dm.

           compute mco-mwst-dm  = mco-brutto-dm -
                                         mco-netto-dm.

           move 1500 to mco-mwst-prozent.
           move mch-tag to mco-tag.
           move mch-monat to mco-monat.
           move mch-monat to mco-mm.
           move mch-jahr to mco-jahr1.
           move mch-jahr to mco-jj.




           write out-rec-area.
           go to hd.

D      P-PROG-EXIT.
D          EXIT.
D     ******************************************************************
