PROGRAM Lottozahlen;
USES crt;
Var
  feld      : array[0..7] of string;
  n, anzahl : byte;
  x, y, z, a: byte;
  ch        : array[0..7] of char;
  ein       : string;
  ziffern   : set of char;
  {$I c:\dosprog\tpav\zahlen.inc}
  {$I c:\dosprog\tpav\Kopf.inc}
  {$I c:\dosprog\tpav\zahlen2.inc}
PROCEDURE Zusatz;
BEGIN
 inc(n);inc(z);
  gotoxy(z*3*2,6);
  highvideo; write('Zusatzzahl :');
  feld[n]:=''; a:=0;
  REPEAT
    ch[n]:= READKEY;
    IF ch[n]=#27 THEN BEGIN
    window(38,25,80,25);
    highvideo;write('ENDE');
      EXIT;
      END;
      IF ch[n] IN ziffern  THEN BEGIN
        IF(a=0) OR ((a=1) AND(ch[n]>'0'))OR((a=1)AND(feld[n]>'0')) THEN BEGIN
          IF NOT ((a=0) AND (ch[n]>'4')) THEN BEGIN
          inc(a);
          lowvideo;write(ch[n]);
          feld[n]:=feld[n]+ch[n];
          END;
        END;
      END;
    IF (ch[n]=^H) And (Length(feld[n]) > 0) THEN BEGIN
      Write(^H,' ',^H);
      feld[n]:=Copy(feld[n],1,Length(feld[n])-1);
      Dec(a);
    END;

  UNTIL (ch[n]=#27)
  OR ((length(feld[n])=2)AND(ch[n]=#13))

END;

PROCEDURE eingabe;
BEGIN

REPEAT
  inc(n);inc(z);
  gotoxy(z*3*3,5);
  highvideo; write(n,':');  
  feld[n]:=''; a:=0;
  REPEAT
    ch[n]:= READKEY;
    IF ch[n]=#27 THEN BEGIN
    window(38,25,80,25);
    highvideo;write('ENDE');
      EXIT;
      END;
      IF ch[n] IN ziffern  THEN BEGIN
        IF(a=0) OR ((a=1) AND(ch[n]>'0'))OR((a=1)AND(feld[n]>'0')) THEN BEGIN
          IF NOT ((a=0) AND (ch[n]>'4')) THEN BEGIN
          inc(a);
          lowvideo;write(ch[n]);
          feld[n]:=feld[n]+ch[n];
          END;
        END;
      END;
    IF (ch[n]=^H) And (Length(feld[n]) > 0) THEN BEGIN
      Write(^H,' ',^H);
      feld[n]:=Copy(feld[n],1,Length(feld[n])-1);
      Dec(a);
    END;

  UNTIL (ch[n]=#27)
  OR ((length(feld[n])=2)AND(ch[n]=#13));

UNTIL
 (n>=6);
END;

BEGIN
  clrscr;
  kopf;
  BEGIN
  ziffern:=['0'..'9'];
  eingabe;

    REPEAT
      IF ch[n]=#27 THEN BEGIN
        window(26,20,80,25);
        highvideo;write('Das war''s !!! TSCHššššššSS!!!!');
        window(37,21,80,25);
        write(^j^m,'<ENTER>');
        readln;
        window(1,1,80,25);
        lowvideo;
        clrscr;
        EXIT;
      END;
    UNTIL (n>=6) or(ch=#27);
  END;
   Zusatz;
  Auswertung;
  Auswertung2;
  window(26,20,80,25);
  highvideo;write('Das war''s !!! TSCHššššššSS!!!!');
  window(37,21,80,25);
  write(^j^m,'<ENTER>');
  readln;
  window(1,1,80,25);
  lowvideo;
  clrscr;
END.
