PROCEDURE Auswertung;
BEGIN
     IF ch[n]=#27 THEN EXIT;
     window(1,7,80,25);           {KASTEN 1}
     anzahl:=n-1;
     y:=0;a:=0;
         REPEAT
           inc(y);
           IF  (feld[y]='07')
             or(feld[y]='10')
             or(feld[y]='18')
             or(feld[y]='23')
             or(feld[y]='38')
             or(feld[y]='41') THEN BEGIN
             inc(a);
           END;
         UNTIL y=anzahl;
         write(' 1. Kasten:',a,' Richtige');





     window(1,8,80,25);            {KASTEN 2}
     anzahl:=n-1;
     y:=0;a:=0;
         REPEAT
           inc(y);
           IF  (feld[y]='02')
             or(feld[y]='18')
             or(feld[y]='19')
             or(feld[y]='29')
             or(feld[y]='36')
             or(feld[y]='49') THEN BEGIN
             inc(a);
           END;
         UNTIL y=anzahl;
         write(' 2. Kasten:',a,' Richtige');





     window(1,9,80,25);            {KASTEN 3}
     anzahl:=n-1;
     y:=0;a:=0;
         REPEAT
           inc(y);
           IF  (feld[y]='11')
             or(feld[y]='18')
             or(feld[y]='24')
             or(feld[y]='25')
             or(feld[y]='26')
             or(feld[y]='32') THEN BEGIN
             inc(a);
           END;
         UNTIL y=anzahl;
         write(' 3. Kasten:',a,' Richtige');





     window(1,10,80,25);            {KASTEN 4}
     anzahl:=n-1;
     y:=0;a:=0;
         REPEAT
           inc(y);
           IF  (feld[y]='03')
             or(feld[y]='05')
             or(feld[y]='16')
             or(feld[y]='30')
             or(feld[y]='34')
             or(feld[y]='46') THEN BEGIN
             inc(a);
           END;
         UNTIL y=anzahl;
         write(' 4. Kasten:',a,' Richtige');





     window(1,11,80,25);           {KASTEN 5}
     anzahl:=n-1;
     y:=0;a:=0;
         REPEAT
           inc(y);
           IF  (feld[y]='02')
             or(feld[y]='12')
             or(feld[y]='17')
             or(feld[y]='28')
             or(feld[y]='29')
             or(feld[y]='39') THEN BEGIN
             inc(a);
           END;
         UNTIL y=anzahl;
         write(' 5. Kasten:',a,' Richtige');





     window(1,12,80,25);           {KASTEN 6}
     anzahl:=n-1;
     y:=0;a:=0;
         REPEAT
           inc(y);
           IF  (feld[y]='01')
             or(feld[y]='08')
             or(feld[y]='15')
             or(feld[y]='35')
             or(feld[y]='42')
             or(feld[y]='49') THEN BEGIN
             inc(a);
           END;
         UNTIL y=anzahl;
         write(' 6. Kasten:',a,' Richtige');





     window(1,13,80,25);           {KASTEN 7}
     anzahl:=n-1;
     y:=0;a:=0;
         REPEAT
           inc(y);
           IF  (feld[y]='03')
             or(feld[y]='09')
             or(feld[y]='14')
             or(feld[y]='18')
             or(feld[y]='30')
             or(feld[y]='36') THEN BEGIN
             inc(a);
           END;
         UNTIL y=anzahl;
         write(' 7. Kasten:',a,' Richtige');





     window(1,14,80,25);           {KASTEN 8}
     anzahl:=n-1;
     y:=0;a:=0;
         REPEAT
           inc(y);
           IF  (feld[y]='03')
             or(feld[y]='13')
             or(feld[y]='15')
             or(feld[y]='31')
             or(feld[y]='32')
             or(feld[y]='47') THEN BEGIN
             inc(a);
           END;
         UNTIL y=anzahl;
         write(' 8. Kasten:',a,' Richtige');





     window(1,15,80,25);           {KASTEN 9}
     anzahl:=n-1;
     y:=0;a:=0;
         REPEAT
           inc(y);
           IF  (feld[y]='12')
             or(feld[y]='20')
             or(feld[y]='28')
             or(feld[y]='34')
             or(feld[y]='40')
             or(feld[y]='46') THEN BEGIN
             inc(a);
           END;
         UNTIL y=anzahl;
         write(' 9. Kasten:',a,' Richtige');





     window(1,16,80,25);           {KASTEN 10}
     anzahl:=n-1;
     y:=0;a:=0;
         REPEAT
           inc(y);
           IF  (feld[y]='16')
             or(feld[y]='22')
             or(feld[y]='24')
             or(feld[y]='30')
             or(feld[y]='42')
             or(feld[y]='48') THEN BEGIN
             inc(a);
           END;
         UNTIL y=anzahl;
         write('10. Kasten:',a,' Richtige');





     window(1,17,80,25);           {KASTEN 11}
     anzahl:=n-1;
     y:=0;a:=0;
         REPEAT
           inc(y);
           IF  (feld[y]='01')
             or(feld[y]='07')
             or(feld[y]='16')
             or(feld[y]='27')
             or(feld[y]='32')
             or(feld[y]='49') THEN BEGIN
             inc(a);
           END;
         UNTIL y=anzahl;
         write('11. Kasten:',a,' Richtige');





     window(1,18,80,25);           {KASTEN 12}
     anzahl:=n-1;
     y:=0;a:=0;
         REPEAT
           inc(y);
           IF  (feld[y]='10')
             or(feld[y]='12')
             or(feld[y]='22')
             or(feld[y]='28')
             or(feld[y]='31')
             or(feld[y]='42') THEN BEGIN
             inc(a);
           END;
         UNTIL y=anzahl;
         write('12. Kasten:',a,' Richtige');
END;
