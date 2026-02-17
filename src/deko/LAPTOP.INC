Comment
==========================================================

This include file exports definitions that create a block menu look and
feel. This is one of several look and feel files that export the same
procedures.

Useful Routines Exported:

LookSetup
   Call this to initialize the screen. Set MenuTitle and StatusLineText
   before calling this routine.

CornerStretchBox (Header,Col,Row)
   Creates a window from the array Choices with the upper left corner at
   Row/Col. LastKey is set to the letter that is chosen.

CenterStretchBox (Header,Col,Row)
   Creates a window from the array Choices with the center at Row/Col.
   if a 0 is passed for either the Row or Col then the center of the
   screen is assumed. LastKey is set to the letter that is chosen.

Leave
   Puts up an exit box.


==========================================================
EndComment


var
  VertLine = "Â³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³"
  VertLine2 = "³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³³"
  VertLine3 = "ÚÄÁÁÁÁÄ¿"
  VertLine4 = "ÀÄÂÂÂÂÄÙ"
  Choices
  MenuTitle
  StatusLineText
  HeightDifference
  Greek = False

var
  BackGroundFG
  BackGroundBG
  TitleBoxBorderFG
  TitleBoxBG
  TitleBoxInsideFG
  ClockColorFG
  StatusLineFG
  StatusLineBG
  MenuInsideFG
  MenuBG
  MenuHeaderFG
  MenuHeaderBG
  MenuBorderFG
  MenuVertLinesFG
  MenuInverseFG
  MenuInverseBG
  MenuCapColorFG
  ConsoleInsideFG
  GreekFG
  GreekBG

;------ This is where you set your favorite colors.

Procedure SetColors
   if ColorScreen

      BackGroundFG     = LGREY;black ;blue
      BackGroundBG     = lgrey ;blue

      TitleBoxBG       = red
      TitleBoxBorderFG = White
      TitleBoxInsideFG = white

      ClockColorFG     = white

      StatusLineFG     = white
      StatusLineBG     = red

      MenuBG           = blue
      MenuInsideFG     = white ;grey
      MenuBorderFG     = lblue

      MenuHeaderFG     = blue
      MenuHeaderBG     = white

      MenuVertLinesFG  = lblue
      MenuInverseFG    = blue
      MenuInverseBG    = white
      MenuCapColorFG   = yellow
      ConsoleInsideFG  = red

      GreekFG          = blue
      GreekBG          = lblue
   else
      BackGroundFG     = Grey
      BackGroundBG     = Black
      TitleBoxBG       = Grey
      TitleBoxBorderFG = Black
      TitleBoxInsideFG = Black
      ClockColorFG     = Black
      StatusLineFG     = Black
      StatusLineBG     = Grey
      MenuBG           = Black
      MenuInsideFG     = Grey
      MenuBorderFG     = Grey
      MenuHeaderFG     = Black
      MenuHeaderBG     = Grey
      MenuVertLinesFG  = White
      MenuInverseFG    = Black
      MenuInverseBG    = Grey
      MenuCapColorFG   = White
      ConsoleInsideFG  = Grey
      GreekFG          = Black
      GreekBG          = Grey
   endif
EndProc


;------ Sets up main window to block look.

Procedure LookSetup
   if MenuInsideFG = 0 then SetColors
   NoExit

   ;------ Clear the screen with a textured background

   TextColor BackGroundFG BackGroundBG
   ClearScreen 176
   ;197

   ;------ If Greek is true then draw greek columns

   if Greek then GreekColumns

   ;------ Draw Status Line

   NoBoxBorder
   Explode Off
   BoxInsideColor StatusLineFG StatusLineBG
   DrawBox 1 ScreenHeight ScreenWidth 1
   WriteCenter(StatusLineText)

   ;------ Draw the Title Box

   SingleLineBox
   Explode Off
   BoxInsideColor TitleBoxInsideFG TitleBoxBG
   BoxBorderColor TitleBoxBorderFG TitleBoxBG
   DrawBox 1 1 ScreenWidth 3
   GotoXY(ScreenWidth - Length(MenuTitle) - 3,1)
   Write MenuTitle

   ;------ Display the clock

   ClockColor ClockColorFG TitleBoxBG
   ClockPos 3 2

   ;------ Setup Console

   ConsolePos 42 5
   ConsoleHeaderColor MenuInverseFG MenuInverseBG
   ConsoleInsideColor ConsoleInsideFG MenuBG

   BoxHeaderColor MenuHeaderFG MenuHeaderBG
   HeightDifference = 3
EndProc


Procedure CenterStretchBox (Header,Col,Row)
   MakeBox(Header,Col,Row,True)
EndProc


Procedure CornerStretchBox (Header,Col,Row)
   MakeBox(Header,Col,Row,False)
EndProc


Procedure MakeBox(Header,Col,Row,Center)
var NumElem Height Width

   Width = Length(Header) + 1
   NumElem = NumberOfElements(Choices)

     ;Get the widest element in the Choices Array

   if Length(Choices[1]) > 0
      loop NumElem
         Trim(Choices[LoopIndex])
         Choices[LoopIndex] = " " + Char(64 + LoopIndex) + ". " + Choices[LoopIndex]
         Width = Max(Width,Length(Choices[LoopIndex]))
      endloop
   else
      Width = ScreenWidth - 9
   endif
   Height = NumElem + 2
   if Header > '' then Height = NumElem + 3
   Width = Width + 5
   if Center
      if Row = 0

         ;Center window verticaly

         Row = ((ScreenHeight - Height) / 2) + 2
      else

         ;Center window with X Coordinate

         Row = (Row - (Height / 2) + 1)
      endif
      if Col = 0

         ;Center window horizonitly

         Col = (ScreenWidth - Width) / 2 + 1
      else

         ;Center window with Y Coordinate

         Col = (Col - (Width / 2) + 1)
      endif
   endif

   ;Make Sure Row and Col are within their range

   Row = Max(Row,5)
   Row = Min(Row,ScreenHeight - Height - 1)
   Col = Max(Col,2)
   Col = Min(Col,ScreenWidth - Width)

   DrawTheBox(Col,Row,Width,Height,Header)

     ;Write the menu choices

   loop(NumElem - 1)
      Writeln(Choices[LoopIndex])
   endloop

   Write Choices[NumElem]
   UseArrows On
   Dispose(Choices)
EndProc

;------ Draw the Box

Procedure DrawTheBox (Col,Row,Width,Height,Header)

     ;Draw the main window

   BlockBox
   BoxInsideColor(MenuInsideFG,MenuBG)
   BoxBorderColor(MenuBorderFG,MenuBG)
   if Header > '' then Header = ' ' + Header + ' '
   BoxHeader = Header
   DrawBox(Col, Row, Width, Height)

   if Header > ''

      TextColor LCyan MenuBG
      ClearLine 205
      TextColor MenuInsideFG MenuBG
      CapsColor(MenuCapColorFG,MenuBG)
      InverseColor(MenuInverseFG,MenuInverseBG)
      Window(Col + 2, Row + 2, Width - 4, Height - 3)
   else
      CapsColor Black Black
   endif
EndProc

Procedure GreekColumns
   TextColor GreekFG GreekBG
   GotoXY 4,4
   WriteVertical VertLine2
   GotoXY 5,4
   WriteVertical VertLine2
   GotoXY 6,4
   WriteVertical VertLine2
   GotoXY 7,4
   WriteVertical VertLine2
   GotoXY ScreenWidth - 6,4
   WriteVertical VertLine2
   GotoXY ScreenWidth - 5,4
   WriteVertical VertLine2
   GotoXY ScreenWidth - 4,4
   WriteVertical VertLine2
   GotoXY ScreenWidth - 3,4
   WriteVertical VertLine2
   GotoXY 2,4
   Write VertLine4
   GotoXY ScreenWidth - 8,4
   Write VertLine4
   GotoXY 2,ScreenHeight - 1
   Write VertLine3
   GotoXY ScreenWidth - 8,ScreenHeight - 1
   Write VertLine3
EndProc

Procedure Login 
   
   BoxBorderColor green blue
   BoxHeaderColor white red
   BoxInsideColor white Blue
   BoxHeader = " LOGIN "
   DrawBox(1, 1, 79, 25)
   |password('bubbles',30,10)
   WriteCenter 
   EraseTopWindow
   OnScreenOnly Off
:   jump ('dorn.mnu')

EndProc ;Login 
