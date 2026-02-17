PROCEDURE Auswertung2;
BEGIN
     IF ch[n]=#27 THEN EXIT;
     window(22,7,80,25);           {KASTEN 1}
     y:=7;
           IF  (feld[y]='07')
             or(feld[y]='10')
             or(feld[y]='18')
             or(feld[y]='23')
             or(feld[y]='38')
             or(feld[y]='41') THEN BEGIN
             write(' + Zusatzzahl');
           END;




     window(22,8,80,25);           {KASTEN 2}
     y:=7;
           IF  (feld[y]='02')
             or(feld[y]='18')
             or(feld[y]='19')
             or(feld[y]='29')
             or(feld[y]='36')
             or(feld[y]='49') THEN BEGIN
             write(' + Zusatzzahl');
           END;

         


     window(22,9,80,25);           {KASTEN 3}
     y:=7;
           IF  (feld[y]='11')
             or(feld[y]='18')
             or(feld[y]='24')
             or(feld[y]='25')
             or(feld[y]='26')
             or(feld[y]='32') THEN BEGIN
             write(' + Zusatzzahl');
           END;




     window(22,10,80,25);          {KASTEN 4}
     y:=7;
           IF  (feld[y]='03')
             or(feld[y]='05')
             or(feld[y]='16')
             or(feld[y]='30')
             or(feld[y]='34')
             or(feld[y]='46') THEN BEGIN            
             write(' + Zusatzzahl');
           END;




     window(22,11,80,25);          {KASTEN 5}
     y:=7;
           IF  (feld[y]='02')
             or(feld[y]='12')
             or(feld[y]='17')
             or(feld[y]='28')
             or(feld[y]='29')
             or(feld[y]='39') THEN BEGIN        
             write(' + Zusatzzahl');
           END;




     window(22,12,80,25);          {KASTEN 6}
     y:=7;
           IF  (feld[y]='01')
             or(feld[y]='08')
             or(feld[y]='15')
             or(feld[y]='35')
             or(feld[y]='42')
             or(feld[y]='49') THEN BEGIN
             write(' + Zusatzzahl');
           END;
        



     window(22,13,80,25);          {KASTEN 7}
     y:=7;
           IF  (feld[y]='03')
             or(feld[y]='09')
             or(feld[y]='14')
             or(feld[y]='18')
             or(feld[y]='30')
             or(feld[y]='36') THEN BEGIN
             write(' + Zusatzzahl');
           END;
        
         


     window(22,14,80,25);          {KASTEN 8}
     y:=7;
           IF  (feld[y]='03')
             or(feld[y]='13')
             or(feld[y]='15')
             or(feld[y]='31')
             or(feld[y]='32')
             or(feld[y]='47') THEN BEGIN
             write(' + Zusatzzahl');
           END;
        



     window(22,15,80,25);          {KASTEN 9}
     y:=7;
           IF  (feld[y]='12')
             or(feld[y]='20')
             or(feld[y]='28')
             or(feld[y]='34')
             or(feld[y]='40')
             or(feld[y]='46') THEN BEGIN
             write(' + Zusatzzahl');
           END;
         



     window(22,16,80,25);          {KASTEN 10}
     y:=7;
           IF  (feld[y]='16')
             or(feld[y]='22')
             or(feld[y]='24')
             or(feld[y]='30')
             or(feld[y]='42')
             or(feld[y]='48') THEN BEGIN
             write(' + Zusatzzahl');
           END;
        
         


     window(22,17,80,25);          {KASTEN 11}
     y:=7;
           IF  (feld[y]='01')
             or(feld[y]='07')
             or(feld[y]='16')
             or(feld[y]='27')
             or(feld[y]='32')
             or(feld[y]='49') THEN BEGIN
             write(' + Zusatzzahl');
           END;
         
        


     window(22,18,80,25);          {KASTEN 12}
     y:=7;
           IF  (feld[y]='10')
             or(feld[y]='12')
             or(feld[y]='22')
             or(feld[y]='28')
             or(feld[y]='31')
             or(feld[y]='42') THEN BEGIN
             write(' + Zusatzzahl');
           END;
END;
