%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in A major"
  opus   = "K.286"
  source = "https://ks15.imslp.org/files/imglnks/usimg/f/fe/IMSLP914196-PMLP514790-E4529_1-3-Scarlatti_-_Keyboard_Sonatas,_L.394-400.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0.2 . 0) (0.2 . 0) (0 . 0) (0 . 0)) \etc
slurShapeB = \shape #'(
                        ((0 . 0.5) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . -2.5) (0 . -2.5) (0 . -2.5) (0 . -2.5))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'((0 . 0) (0 . 0) (1 . 1) (0 . -1)) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . -0.5) (0 . -1) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeG = \shape #'((0 . 0) (0 . -0.5) (0 . -1) (0 . 0)) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeJ = \shape #'((0 . -2) (0 . 1.5) (0 . 0.5) (0 . 0)) \etc
slurShapeK = \shape #'((0 . 0) (0 . -0.5) (0 . -1) (0 . 0)) \etc
slurShapeL = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeM = \shape #'((0 . 0) (0 . -0.5) (0 . -2) (0 . 0)) \etc
slurShapeN = \shape #'((0 . 0) (0 . -0.5) (0 . -1) (0 . 0)) \etc
slurShapeO = \shape #'((0 . 0) (0 . -0.3) (0 . -2) (0 . 0)) \etc
slurShapeP = \shape #'((0 . 0) (0 . -0.3) (0 . -2) (0 . 0)) \etc
slurShapeQ = \shape #'(
                        ((0 . -1) (0 . 1) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeR = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeS = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 2.5) (0.3 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeT = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 2.5) (0.3 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeU = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeV = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeW = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc

%
% Music
%

global = {
  \time 6/8
  \key a \major
  \set Score.extraNatural = ##f
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    \partial 4. a''8( e cs |
    d8 e fs~  fs e d |
    cs8 d e)  a( e cs |
    b8 cs d~  d cs b) |
    \acciaccatura { b8 } a8-\slurShapeA ( gs a)  gs( a e' |
    as,8 b d~  d cs a'!) |
    \appoggiatura { cs,8 } b4.\prall gs8( a e' |
    as,8 b d~  d cs a'!) |
    \appoggiatura { cs,8 } b4.\prall ds,8( e b' |
    
    \barNumberCheck 9
    e,8 fs cs'  fs, gs ds' |
    gs,8 a e'  a, b fs' |
    gs8 a b) \acciaccatura { b } a-\slurShapeC ( gs fs |
    e4.)-\tag layout \prallprall -\tag midi \prall  ds,8( e b' |
    e,8 fs cs'  fs, gs ds' |
    gs,8 a e'  a, b fs' |
    gs8 a b) \acciaccatura { b } a( gs fs |
    e4.)-\tag layout \prallprall -\tag midi \prall  as,8-\slurShapeF ( b g' |
    
    \barNumberCheck 17
    as,8 b fs'  gs, a e' |
    ds8 e fs) as,8-\slurShapeG ( b g' |
    as,8 b fs'  a! ds, e) |
    \appoggiatura { e8 } fs4.  ds,8-\slurShapeH ( e b' |
    ds,8 e cs'  ds, e ds' |
    ds,8 e e'  as, b fs' |
    gs8 a b) \acciaccatura { b } a( gs fs |
    e4.)-\tag layout \prallprall -\tag midi \prall  as,8-\slurShapeJ ( b g' |
    
    \barNumberCheck 25
    as,8 b fs'  gs, a e' |
    ds8 e fs) as,8-\slurShapeK ( b g' |
    as,8 b fs'  a! ds, e) |
    \appoggiatura { e8 } fs4.  ds,8( e b' |
    ds,8 e cs'  ds, e ds' |
    ds,8 e e'  as, b fs' |
    gs8 a b) \acciaccatura { b } a( gs fs |
    e8 b) b'8->~  b <e, gs>-. <ds fs>-. |
    
    \barNumberCheck 33
    e8( b) b'8->~  b <e, gs>-. <ds fs>-. |
    e8( b) b'8->~  b <e, gs>-. <ds fs>-. |
    gs8( a b) \acciaccatura { b } a( gs fs |
    e8 b) b'8->~  b <e, gs>-. <ds fs>-. |
    e8( b) b'8->~  b <e, gs>-. <ds fs>-. |
    gs8( a b) \acciaccatura { b } a( gs fs |
    e4.)-\tag layout \prallprall -\tag midi \prall
  } 
  \repeat volta 2 {
    fss,8-\slurShapeM ( gs fs'! |
    gs,8 a e'  as,? b d |
    
    \barNumberCheck 41
    cs8 d e)  bs-\slurShapeN ( cs b'! |
    cs,8 d a'  ds, e g) |
    \acciaccatura { g8 } fs( e d)  gss,-\slurShapeO ( as g'! |
    as,8 b fs'  b,? cs e) |
    \acciaccatura { e8 } d( cs b)  fss-\slurShapeP ( gs fs'! |
    gs,8 a e'  as,? b d) |
    \acciaccatura { d8 } cs( b a)  gs( a e' |
    as,?8 b fs'  bs,? cs gs' |
    
    \barNumberCheck 49
    cs,8 d a'  d, b' d, |
    cs8 d e  \stemDown fs, d' cs |
    b4.)-\tag layout \prallprall -\tag midi \prall  gs8-\slurShapeQ ( a e' |
    as,?8 b fs'  bs,? cs gs' |
    cs,8 d a'  d, b' d, |
    cs8 d e) \acciaccatura { e8 } d( cs b |
    \stemNeutral a4.)-\tag layout \prallprall -\tag midi \prall  \osp #'(-1 . -0.5) ds,8^( e c' |
    ds,8 e b'  cs, d a' |
    
    \barNumberCheck 57
    gs8 a b)  ds,8-\slurShapeR  ^( e c' |
    ds,8 e b'  d! gs, a) |
    \appoggiatura { a8 } b4.  \osp #'(-1 . 0) gs8( a e' |
    gs,8 a fs'  gs, a gs' |
    gs,8 a a')  as,( b d |
    cs8 d e) \acciaccatura { e8 } d-\slurShapeS ( cs b |
    a4.)-\tag layout \prallprall -\tag midi \prall  ds,8( e c' |
    ds,8 e b'  cs, d a' |
    
    \barNumberCheck 65
    gs8 a b)  ds,8( e c' |
    ds,8 e b'  d! gs, a) |
    \appoggiatura { a8 } b4.  gs8-\slurShapeV ( a e' |
    gs,8 a fs'  gs, a gs' |
    gs,8 a a')  as,( b d |
    cs8 d e) \acciaccatura { e8 } d( cs b |
    \stemDown a8 e) e'->~  e <a, cs>-. <gs b>-. |
    a8( e) e'->~  e <a, cs>-. <gs b>-. |
    
    \barNumberCheck 73
    a8( e) e'->~  e <a, cs>-. <gs b>-. |
    cs8( d e) \acciaccatura { e } d cs b |
    a8( e) e'->~  e <a, cs>-. <gs b>-. |
    a8( e) e'->~  e <a, cs>-. <gs b>-. |
    cs8( d e) \acciaccatura { e } d( cs b |
    \stemNeutral a4.)-\tag layout \prallprall -\tag midi \prall
  } 
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    \partial 4. a'4.( |
    fs4. gs |
    a4.) cs,( |
    d4. e4. |
    a,4.) <cs e>-\slurShapeB _(~ |
    <gs e'>4. <a e'> |
    e4.) \osp #'(0.5 . -1.5) <cs' e>_(~ |
    <gs e'>4. <a e'> |
    e4.) <gs b>-\slurShapeD ( |
    
    \barNumberCheck 9
    <a cs>4. <b ds> |
    <cs e>4. <ds fs> |
    e4. a,4 b8 |
    e,4.) <gs b>-\slurShapeE ( |
    <a cs>4. <b ds> |
    <cs e>4. <ds fs> |
    e4. a,4 b8 |
    e,4.) <e' g>( |
    
    \barNumberCheck 17
    <d fs>4. <c e> |
    <b fs'>4.) <e g>( |
    <d fs>4. <c e> |
    <b \parenthesize fs'>4.) <gs b>-\slurShapeI ( |
    <a cs>4. <fs a> |
    <gs b>4. <ds b'> |
    e4 gs8 a4 b8 |
    e,4.) <e' g>( |
    
    \barNumberCheck 25
    <d fs>4. <c e> |
    <b fs'>4.) <e g>( |
    <d fs>4. <c e> |
    <b \parenthesize fs'>4.) <gs b>( |
    <a cs>4. <fs a> |
    <gs b>4. <ds b'> |
    e4 gs8 a4 b8) |
    <e, b'>4.( b |
    
    \barNumberCheck 33
    <e b'>4. b |
    <e b'>4. b |
    e4 gs8 a4 b8) |
    <e, b'>4.-\slurShapeL ( b |
    <e b'>4. b |
    e4 gs8 a4 b8) |
    <e,, e'>4.
  }
  \repeat volta 2 {
    <e' d'>4._( |
    <e cs'>4. <e b'> |
    
    \barNumberCheck 41
    <a, a'>4.) <g' e'>_( |
    <fs d'>4. <cs a'> |
    <d a'>4.) \osp #'(0.5 . 0) <e' g>_( |
    <d fs>4. <as fs'> |
    <b fs'>4.) \osp #'(0.5 . 0) <d e>_( |
    <cs e>4. <gs e'> |
    <a e'>4.) <cs, a'>_( |
    <d b'>4. <e cs'> |
    
    \barNumberCheck 49
    <fs d'>4. <gs e'> |
    <a e'>4.) d,( |
    e4.) <cs a'>_( |
    <d b'>4. <e cs'> |
    <fs d'>4. <gs e'> |
    <a e'>4.) d,4( e8 |
    a,4.) <a' c>( |
    <g b>4. <f a> |
    
    \barNumberCheck 57
    <e b'>4.) <a c>( |
    <g b>4. <f a> |
    <e b'>4.) <cs! e>( |
    <d fs>4. <b d> |
    <cs e>4.) <gs e'>-\slurShapeT ( |
    a4 cs8 d4 e8 |
    a,4.) <a' c>( |
    <g b>4. <f a> |
    
    \barNumberCheck 65
    <e b'>4.) <a c>( |
    <g b>4. <f a> |
    <e b'>4.) <cs! e>-\slurShapeU ( |
    <d fs>4. <b d> |
    <cs e>4.) <gs e'>_( |
    a4 cs8 d4 e8 |
    <a, a'>4.)^( e' |
    <a, a'>4. e' |
    
    \barNumberCheck 73
    <a, a'>4. e' |
    a4 cs,8 d4 e8 |
    <a, a'>4.)-\slurShapeW  ^( e' |
    <a, a'>4. e' |
    a4 cs,8 d4 e8 |
    a,4.)
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    \partial 4. s4.-\tweak Y-offset #1 \p |
    s2.*3 |
    s4.\mf\> s\p |
    s4\< s8\! s4. |
    s4.\mf s\p |
    s2. |
    s4. s\cresc |
    
    \barNumberCheck 9
    s2.*2 |
    s2.-\tweak Y-offset #0.5 \f |
    s4. s-\tweak Y-offset #-1 \p-\tweak Y-offset #-0.5 \cresc |
    s2.*2 |
    s2.\f |
    s4. s\p |
    
    \barNumberCheck 17
    s2. |
    s4. s-\tweak Y-offset #0.5 \cresc |
    s2. |
    s4.\mf s\p |
    s2.\cresc |
    s2. |
    s2.-\tweak Y-offset #-1.5 \f |
    s4. s\p |
    
    \barNumberCheck 25
    s2. |
    s4. s\cresc |
    s2. |
    s4.-\tweak Y-offset #0.5 \mf s\p |
    s2.\cresc |
    s2. |
    s2.-\tweak Y-offset #0 \f |
    s2. |
    
    \barNumberCheck 33
    s2.*3 |
    s4\> s8\p s4. |
    s2.\cresc |
    s2. |
    s4.\f
  }
  \repeat volta 2 {
    s4.\p |
    s2. |
    
    \barNumberCheck 41
    s4. s-\tweak Y-offset #0.5 \cresc |
    s2. |
    s4.\mf\> s\p |
    s2. |
    s4.\mf\> s\p |
    s2. |
    s4.\mf\> s\p |
    s2.\cresc |
    
    \barNumberCheck 49
    s2.*2 |
    s4.\f s\p |
    s2.\cresc |
    s2.*2 |
    s4.\f s\p |
    s2. |
    
    \barNumberCheck 57
    s4. s\cresc |
    s2. |
    \grace { s8\mf } s4. s\p |
    s2. |
    s4. s\cresc |
    s2. |
    s4.\mf s\p |
    s2. |
    
    \barNumberCheck 65
    s4. s\cresc |
    s2. |
    \grace { s8\mf } s4. s\p |
    s2. |
    s4. s\cresc |
    s2. |
    s2.-\tweak Y-offset #-1.5 \f |
    s2. |
    
    \barNumberCheck 73
    s2.*2 |
    s4\> s8\p s4. |
    s2.\cresc |
    s2. |
    s4.-\tweak Y-offset #0 \f
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 126
    \partial 4. s4. |
    s2.*32 |
    
    \barNumberCheck 33
    s2.*5 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 116 s4 \tempo 4. = 108 s \tempo 4. = 100 s |
    \tempo 4. = 80 s4.
  }
  \repeat volta 2 {
    \tempo 4. = 126
    s4. |
    s2. |
    
    \barNumberCheck 41
    s2.*32 |
    
    \barNumberCheck 73
    s2.*4 |
    \tag layout { s2. s4. }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 116 s4 \tempo 4. = 108 s \tempo 4. = 100 s |
          \tempo 4. = 80 s4.
        }
        {
          \tempo 4. = 112 s4 \tempo 4. = 100 s \tempo 4. = 88 s |
          \tempo 4. = 40 s4.
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4. s2.*5 \break
  \grace { s8 } s2.*6 \break
  s2.*6 \break
  s2.*5 \break
  s2.*5 \pageBreak
  
  % page 2
  \grace { s8 } s2.*5 \break
  s2.*5 \break
  s2.*5 \break
  \grace { s8 } s2.*5 \break
  s2.*5 \pageBreak
  
  % page 3
  s2.*5 \break
  s2.*5 \break
  s2.*5 \break
  s2.*5 \break
}

\score {
  \keepWithTag layout  
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = 
      #'((basic-distance . 9)
         (padding . 1))
  } <<
    \new Staff = "upper" \rightHand
    \new Dynamics \dynamics
    \new Staff = "lower" \leftHand
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \tempi >>
  >>
  \midi {}
}
