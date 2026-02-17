OnKey Task(2)
     |if existfile 'c:\invensa8\zuviel'
     |MESSAGE ( '       Es wurde schon mehr als 20 X eingelesen !!!     ')
     |MESSAGE ( '           ICH HABE JETZT KEINE LUST MEHR !!!          ')
     |else
    |if existfile 'c:\invensa8\d-inv.020'
     |MESSAGE ( '       Dies ist die 21. Ausladung, das ist zu viel !!!    ')
     |MESSAGE ( '       Die Datei wird mit dem Namen "ZUVIEL"  kopiert     ')
     |INV
     |execute 'copy c:\inventu8\d-inv c:\invensa8\zuviel '
     |execute 'del c:\inventu8\d-inv '
   |else 
   |if not existfile 'c:\inventu8\d-inv'
   |MESSAGE ( '              Es wurde keine Datei eingelesen               ')
    |else 
    |if not existfile 'c:\bvvvsp2\ninv01.exe'
    |MESSAGE ( '       Das ben”tigte Programm fehlt: NINV01.EXE            ')
    |else
    |if not existfile 'c:\kasse1\rue928v.exe'
    |MESSAGE ( '       Das ben”tigte Programm fehlt: RUE928V.EXE           ')
    |else
    |password('inv',10,20)
    |if existfile 'c:\invensa8\d-inv.019'
      cd\
      cd\bvvvsp2
      copy c:\inventu8\d-inv c:\bvvvsp2\d-inv2
      c:\bvvvsp2\ninv01
      cd\
      cd\kasse1
      c:\kasse1\rue928v
      del c:\bvvvsp2\d-inv8
      del c:\bvvvsp2\d-inv
      cd\
      cd\inventu8
      ren c:\inventu8\d-inv d-inv.020
      copy c:\inventur8\d-inv.* c:\invensa8\d-art.*
      del c:\inventu8\d-inv.* 
    |else
      |if existfile 'c:\invensa8\d-inv.018'
        cd\
        cd\bvvvsp2
        copy c:\inventu8\d-inv c:\bvvvsp2\d-inv2
        c:\bvvvsp2\ninv01
        cd\
        cd\kasse1
        c:\kasse1\rue928v
        del c:\bvvvsp2\d-inv8
        del c:\bvvvsp2\d-inv
        cd\
        cd\inventu8
        ren c:\inventu8\d-inv d-inv.019
        copy c:\inventur8\d-inv.* c:\invensa8\d-art.*
       del c:\inventu8\d-inv.* 
       |else
      |if existfile 'c:\invensa8\d-inv.017'
      cd\
      cd\bvvvsp2
      copy c:\inventu8\d-inv c:\bvvvsp2\d-inv2
      c:\bvvvsp2\ninv01
      cd\
      cd\kasse1
      c:\kasse1\rue928v
      del c:\bvvvsp2\d-inv8
      del c:\bvvvsp2\d-inv
      cd\
      cd\inventu8
      ren c:\inventu8\d-inv d-inv.018
      copy c:\inventur8\d-inv.* c:\invensa8\d-art.*
      del c:\inventu8\d-inv.* 
      |else
      |if existfile 'c:\invensa8\d-inv.016'
        cd\
        cd\bvvvsp2
        copy c:\inventu8\d-inv c:\bvvvsp2\d-inv2
        c:\bvvvsp2\ninv01
        cd\
        cd\kasse1
        c:\kasse1\rue928v
        del c:\bvvvsp2\d-inv8
        del c:\bvvvsp2\d-inv
        cd\
        cd\inventu8
        ren c:\inventu8\d-inv d-inv.017
       copy c:\inventur8\d-inv.* c:\invensa8\d-art.*
       del c:\inventu8\d-inv.* 
       |else
        |if existfile 'c:\invensa8\d-inv.015'
          cd\
          cd\bvvvsp2
          copy c:\inventu8\d-inv c:\bvvvsp2\d-inv2
          c:\bvvvsp2\ninv01
          cd\
          cd\kasse1
          c:\kasse1\rue928v
          del c:\bvvvsp2\d-inv8
          del c:\bvvvsp2\d-inv
          cd\
          cd\inventu8
          ren c:\inventu8\d-inv d-inv.016
          copy c:\inventur8\d-inv.* c:\invensa8\d-art.*
          del c:\inventu8\d-inv.* 
          |else
          |if existfile 'c:\invensa8\d-inv.014'
            cd\
            cd\bvvvsp2
            copy c:\inventu8\d-inv c:\bvvvsp2\d-inv2
            c:\bvvvsp2\ninv01
            cd\
            cd\kasse1
            c:\kasse1\rue928v
            del c:\bvvvsp2\d-inv8
            del c:\bvvvsp2\d-inv
            cd\
            cd\inventu8
            ren c:\inventu8\d-inv d-inv.015
           copy c:\inventur8\d-inv.* c:\invensa8\d-art.*
           del c:\inventu8\d-inv.* 
           |else
            |if existfile 'c:\invensa8\d-inv.013'
              cd\
              cd\bvvvsp2
              copy c:\inventu8\d-inv c:\bvvvsp2\d-inv2
              c:\bvvvsp2\ninv01
              cd\
              cd\kasse1
              c:\kasse1\rue928v
              del c:\bvvvsp2\d-inv8
              del c:\bvvvsp2\d-inv
              cd\
              cd\inventu8
              ren c:\inventu8\d-inv d-inv.014
             copy c:\inventur8\d-inv.* c:\invensa8\d-art.*
             del c:\inventu8\d-inv.* 
             |else
         |if existfile 'c:\invensa8\d-inv.013'
         cd\
         cd\bvvvsp2
         copy c:\inventu8\d-inv c:\bvvvsp2\d-inv2
         c:\bvvvsp2\ninv01
         cd\
         cd\kasse1
         c:\kasse1\rue928v
         del c:\bvvvsp2\d-inv8
         del c:\bvvvsp2\d-inv
         cd\
         cd\inventu8
         ren c:\inventu8\d-inv d-inv.014
         copy c:\inventur8\d-inv.* c:\invensa8\d-art.*
         del c:\inventu8\d-inv.* 
         |else
      |if existfile 'c:\invensa8\d-inv.012'
        cd\
        cd\bvvvsp2
        copy c:\inventu8\d-inv c:\bvvvsp2\d-inv2
        c:\bvvvsp2\ninv01
        cd\
        cd\kasse1
        c:\kasse1\rue928v
        del c:\bvvvsp2\d-inv8
        del c:\bvvvsp2\d-inv
        cd\
        cd\inventu8
        ren c:\inventu8\d-inv d-inv.013
        copy c:\inventur8\d-inv.* c:\invensa8\d-art.*
        del c:\inventu8\d-inv.* 
        |else
      |if existfile 'c:\invensa8\d-inv.011'
      cd\
      cd\bvvvsp2
      copy c:\inventu8\d-inv c:\bvvvsp2\d-inv2
      c:\bvvvsp2\ninv01
      cd\
      cd\kasse1
      c:\kasse1\rue928v
      del c:\bvvvsp2\d-inv8
      del c:\bvvvsp2\d-inv
      cd\
      cd\inventu8
      ren c:\inventu8\d-inv d-inv.012
      copy c:\inventur8\d-inv.* c:\invensa8\d-art.*
      del c:\inventu8\d-inv.* 
      |else
      |if existfile 'c:\invensa8\d-inv.010'
        cd\
        cd\bvvvsp2
        copy c:\inventu8\d-inv c:\bvvvsp2\d-inv2
        c:\bvvvsp2\ninv01
        cd\
        cd\kasse1
        c:\kasse1\rue928v
        del c:\bvvvsp2\d-inv8
        del c:\bvvvsp2\d-inv
        cd\
        cd\inventu8
        ren c:\inventu8\d-inv d-inv.011
        copy c:\inventur8\d-inv.* c:\invensa8\d-art.*
        del c:\inventu8\d-inv.* 
        |else
        |if existfile 'c:\invensa8\d-inv.009'
          cd\
          cd\bvvvsp2
          copy c:\inventu8\d-inv c:\bvvvsp2\d-inv2
          c:\bvvvsp2\ninv01
          cd\
          cd\kasse1
          c:\kasse1\rue928v
          del c:\bvvvsp2\d-inv8
          del c:\bvvvsp2\d-inv
          cd\
          cd\inventu8
          ren c:\inventu8\d-inv d-inv.010
          copy c:\inventur8\d-inv.* c:\invensa8\d-art.*
          del c:\inventu8\d-inv.* 
          |else
          |if existfile 'c:\invensa8\d-inv.008'
            cd\
            cd\bvvvsp2
            copy c:\inventu8\d-inv c:\bvvvsp2\d-inv2
            c:\bvvvsp2\ninv01
            cd\
            cd\kasse1
            c:\kasse1\rue928v
            del c:\bvvvsp2\d-inv8
            del c:\bvvvsp2\d-inv
            cd\
            cd\inventu8
            ren c:\inventu8\d-inv d-inv.009
            copy c:\inventur8\d-inv.* c:\invensa8\d-art.*
            del c:\inventu8\d-inv.* 
            |else
            |if existfile 'c:\invensa8\d-inv.007'
              cd\
              cd\bvvvsp2
              copy c:\inventu8\d-inv c:\bvvvsp2\d-inv2
              c:\bvvvsp2\ninv01
              cd\
              cd\kasse1
              c:\kasse1\rue928v
              del c:\bvvvsp2\d-inv8
              del c:\bvvvsp2\d-inv
              cd\
              cd\inventu8
              ren c:\inventu8\d-inv d-inv.008
              copy c:\inventur8\d-inv.* c:\invensa8\d-art.*
              del c:\inventu8\d-inv.* 
              |else
              |if existfile 'c:\invensa8\d-inv.006'
                cd\
                cd\bvvvsp2
                copy c:\inventu8\d-inv c:\bvvvsp2\d-inv2
                c:\bvvvsp2\ninv01
                cd\
                cd\kasse1
                c:\kasse1\rue928v
                del c:\bvvvsp2\d-inv8
                del c:\bvvvsp2\d-inv
                cd\
                cd\inventu8
                ren c:\inventu8\d-inv d-inv.007
                copy c:\inventur8\d-inv.* c:\invensa8\d-art.*
                del c:\inventu8\d-inv.* 
                |else
                 |if existfile 'c:\invensa8\d-inv.005'
                 cd\
                 cd\bvvvsp2
                 copy c:\inventu8\d-inv c:\bvvvsp2\d-inv2
                 c:\bvvvsp2\ninv01
                 cd\
                 cd\kasse1
                 c:\kasse1\rue928v
                 del c:\bvvvsp2\d-inv8
                 del c:\bvvvsp2\d-inv
                 cd\
                 cd\inventu8
                 ren c:\inventu8\d-inv d-inv.006
                 copy c:\inventur8\d-inv.* c:\invensa8\d-art.*
                 del c:\inventu8\d-inv.* 
                 |else
                  |if existfile 'c:\invensa8\d-inv.004'
                  cd\
                  cd\bvvvsp2
                  copy c:\inventu8\d-inv c:\bvvvsp2\d-inv2
                  c:\bvvvsp2\ninv01
                  cd\
                  cd\kasse1
                  c:\kasse1\rue928v
                  del c:\bvvvsp2\d-inv8
                  del c:\bvvvsp2\d-inv
                  cd\
                  cd\inventu8
                  ren c:\inventu8\d-inv d-inv.005
                  copy c:\inventur8\d-inv.* c:\invensa8\d-art.*
                  del c:\inventu8\d-inv.* 
                 |else
                   |if existfile 'c:\invensa8\d-inv.003'
                   cd\
                   cd\bvvvsp2
                   copy c:\inventu8\d-inv c:\bvvvsp2\d-inv2
                   c:\bvvvsp2\ninv01
                   cd\
                   cd\kasse1
                   c:\kasse1\rue928v
                   del c:\bvvvsp2\d-inv8
                   del c:\bvvvsp2\d-inv
                   cd\
                   cd\inventu8
                   ren c:\inventu8\d-inv d-inv.004
                   copy c:\inventur8\d-inv.* c:\invensa8\d-art.*
                   del c:\inventu8\d-inv.* 
                   |else
                    |if existfile 'c:\invensa8\d-inv.002'
                    cd\
                    cd\bvvvsp2
                    copy c:\inventu8\d-inv c:\bvvvsp2\d-inv2
                    c:\bvvvsp2\ninv01
                    cd\
                    cd\kasse1
                    c:\kasse1\rue928v
                    del c:\bvvvsp2\d-inv8
                    del c:\bvvvsp2\d-inv
                    cd\
                    cd\inventu8
                    ren c:\inventu8\d-inv d-inv.003
                    copy c:\inventur8\d-inv.* c:\invensa8\d-art.*
                    del c:\inventu8\d-inv.* 
                    |else
                    |if existfile 'c:\invensa8\d-inv.001'
                    cd\
                    cd\bvvvsp2
                    copy c:\inventu8\d-inv c:\bvvvsp2\d-inv2
                    c:\bvvvsp2\ninv01
                    cd\
                    cd\kasse1
                    c:\kasse1\rue928v
                    del c:\bvvvsp2\d-inv8
                    del c:\bvvvsp2\d-inv
                    cd\
                    cd\inventu8
                    ren c:\inventu8\d-inv d-inv.002
                    copy c:\inventur8\d-inv.* c:\invensa8\d-art.*
                    del c:\inventu8\d-inv.* 
                    |else
                     cd\
                     cd\bvvvsp2
                     copy c:\inventu8\d-inv c:\bvvvsp2\d-inv2
                     c:\bvvvsp2\ninv01
                     cd\
                     cd\kasse1
                     c:\kasse1\rue928v
                     del c:\bvvvsp2\d-inv8
                     del c:\bvvvsp2\d-inv
                     cd\
                     cd\inventu8
                     ren c:\inventu8\d-inv d-inv.001
                     copy c:\inventur8\d-inv.* c:\invensa8\d-art.*
                     del c:\inventu8\d-inv.* 
                    |endif
                   |endif
                  |endif
                 |endif
                |endif
               |endif
              |endif
             |endif
            |endif
           |endif
          |endif
         |endif
        |endif
      |endif
     |endif
    |endif
   |endif
 |endif
|endif
|endif
|endif
|endif
|endif
|endif
|endif
