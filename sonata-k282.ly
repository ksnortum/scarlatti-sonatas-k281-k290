%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in D major"
  opus   = "K.282"
  source = "https://ks15.imslp.org/files/imglnks/usimg/4/4c/IMSLP914682-PMLP514242-E4553_10-14-Scarlatti_-_Keyboard_Sonatas,_L.481-500.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . -1.5) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ) \etc
slurShapeB = \shape #'(
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0.5) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'((0 . 0) (0 . 0) (0 . 4) (0 . -7.5)) \etc
slurShapeE = \shape #'((0 . 0) (0 . 0) (0 . 0.5) (0 . -1)) \etc
slurShapeF = \shape #'((0 . 2) (0 . -0.5) (0 . 0) (0 . 0)) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeH = \shape #'((0 . -2) (-1 . 2) (0 . 1) (0 . 0)) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . -1))
                      ) \etc
slurShapeJ = \shape #'((0 . 0) (2 . -7) (0 . 18) (0.5 . 5)) \etc

%
% Music
%

global = {
  \time 2/2
  \key d \major
  \set Staff.printKeyCancellation = ##f
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    fs''8( e fs g  fs e d cs |
    d2.) e4-. |
    fs8( g a b  a g fs e |
    d2.) a4-. |
    d8( fs e d  cs b a g |
    fs2) r4 a-. |
    d8( e fs g  a fs e d |
    cs8 a g' fs  e a, a' g |
    
    \barNumberCheck 9
    fs a, g' fs  e a, a' g |
    fs8 d e4-.) r cs( |
    d4 e) r \osp #'(-1 . 0) cs( |
    d4-.) a'2 fs4-. |
    d4-. a'2 fs4-. |
    d8( e16 fs gs a b8) r2\fermata |
    \acciaccatura { a8 } g!( fs e2) d4-. |
    c4( b) a-. g-. |
    
    \barNumberCheck 17
    \acciaccatura { b'8 } a( g fs2) e4-. |
    ds4( c) b-. a-. |
    \acciaccatura { \parenthesize c'8 } b( a gs2) f4-. |
    e4( d) c-. b-. |
    \acciaccatura { \parenthesize d'8 } c( b a2) g4-. |
    f4( e) d-. c-. |
    \acciaccatura { \parenthesize e'8 } d( c b2) a4-. |
    g4( f) e-. d-. |
    
    \barNumberCheck 25
    \voiceOne r4 c'2( b4~ |
    b4 a2 gs4 |
    \oneVoice a4-.) e( f c |
    d2.) c8( d |
    e4-.) \osp #'(-0.5 . 2) gs8( a  b gs a fs |
    gs8 e fs ds  e b gs b |
    e,4) r r2\fermata |
    r4 d'8( cs  \stemDown b e, e' d |
    
    \barNumberCheck 33
    cs8 e, d' cs  b e, e' d |
    cs8 a b4-.) r \stemNeutral gs4( |
    a4 b) r gs4( |
    a4) e'2 cs4-. |
    a4-. a'2 fs4-. |
    d4-. d'2 b4->(~ |
    b8 a gs fs  e d cs b |
    cs8 a' fs d  cs b a gs |
    
    \barNumberCheck 41
    a cs b4) r gs4-\slurShapeB ( |
    a4 b) r gs4( |
    a4) e'2 cs4-. |
    a4-. a'2 fs4-. |
    d4-. d'2 b4->-\slurShapeC (~ |
    b8 a gs fs  e d cs b |
    cs8 e fs d  cs b a b |
    cs8 a) gs'( a  b, cs d b |
    
    \barNumberCheck 49
    cs8 a) gs'( a  b, cs d b |
    cs8 e fs d  cs b a gs |
    a8 e fs d  cs a' b, gs') |
    \appoggiatura { gs4 } a2 r |
  }
  \repeat volta 2 {
    e'8( d e fs  e d cs b) |
    \appoggiatura { b4 } cs2. d4-. |
    e8( d cs b  a g! fs e |
    fs2.) \osp #'(2.5 . 0) a4( |
    
    \barNumberCheck 57
    b4 cs) r d( |
    e4 fs) r g( |
    a2~ a8) a-\slurShapeD ( g fs |
    e8 a cs, e  a, cs e, a |
    cs,8 e a, cs  \staffDown e, a cs, e |
    a,2) s |
    \bar "||"
    \key d \minor
    \time 3/4
    \staffUp a'''8.( f16 e4 d) |
    \appoggiatura { d8 } cs2(\prall d4) |
    
    \barNumberCheck 65
    \grace { e16( f } g2)( f4) |
    \grace { g16( a } b2)( a4) |
    \appoggiatura { d,8 } cs2(\prall d4) |
    g,2\( f4 |
    e4 \grace { d16( } d4.)\trill cs16 d\) |
    \appoggiatura { d4 } e2. |
    a'8.( f16 e4 d) |
    \appoggiatura { d8 } cs2(\prall d4) |
    
    \barNumberCheck 73
    \grace { e16( f } g2)( f4) |
    \grace { g16( a } bf2)( a4) |
    \appoggiatura { d,8 } cs2(\prall d4) |
    g,2( f4 |
    e4 d cs) |
    \appoggiatura { cs4 } d2. |
    d'4-- \voiceOne \osp #'(2.5 . 2.5) a( bf |
    c4 d ef |
    
    \barNumberCheck 81
    d4) \osp #'(2.5 . 2.5) a( bf |
    c4 d ef |
    d4) \osp #'(0.5 . 1) c4.(\trill bf16 c |
    d8 c bf a bf4) |
    \addTenuto {
      \oneVoice r4 f' <ef f> |
      <d f>4 <c f> <bf f'> |
      <a f'>4 <g f'> <f f'> |
      \voiceOne f' <d f> <b f'> |
    }
    
    \barNumberCheck 89
    f'4-\slurShapeF ( ef8 d c b |
    \oneVoice c4) ef-- <d ef>-- |
    \addTenuto {
      <c ef>4 <bf ef> <af ef'> |
      <g ef'>4 <f ef'> \stemDown <ef ef'> |
      \voiceOne ef' c a! |
    }
    f'8( ef d c d4) |
    \addTenuto {
      \oneVoice r4 \stemUp <g, d'> <f d'> |
      <e! d'>4 <g d'> <f d'> |
      
      \barNumberCheck 97
      <e d'>4 \stemNeutral <bf' d> <a d> |
      <g d'>4 <bf d> <a d> |
    }
    <g d'>4-- \voiceOne g'( f |
    e4 g f) |
    f4( e) \osp #'(2 . 2) d( |
    e4 d cs |
    \oneVoice <f, d'>2) r4 |
    \appoggiatura { fs8 } g2. |
    
    \barNumberCheck 105
    \appoggiatura { gs8 } a2. |
    \appoggiatura { a8 } bf2. |
    \appoggiatura { b8 } cs2\( d4 |
    e4 \grace { f16( } f4.)\trill e16 f |
    e4\) bf'\( a |
    g \grace { f16( } f4.)\trill e16 f\) |
    \appoggiatura { f4 } e2 r4\fermata |
    \bar "||"
    \key d \major
    \time 2/2
    r4 g8( fs  e a, a' g |
    
    \barNumberCheck 113
    fs8 a, g' fs  e a, a' g |
    fs8 d e2) cs4( |
    d4 e) r \osp #'(-1 . 0) cs( |
    d4-.) a'2-> fs4-. |
    d4-. d'2-> b4-. |
    g2.-> e4-. |
    cs8( d e fs  g a b cs |
    d8 a b g  fs e d cs |
    
    \barNumberCheck 121
    d8 fs e2) cs4( |
    d4 e) r \osp #'(-1 . 0) cs( |
    d4-.) a'2-> fs4-. |
    d4-. d'2-> b4-. |
    g2.-> e4-. |
    cs8( d e fs  g a b cs |
    d8 a b g  fs e d e |
    fs8 d) \osp #'(-0.5 . 0) cs'( d  e, fs g e |
    
    \barNumberCheck 129
    fs8 d) \osp #'(-0.5 . 0) cs'( d  e, fs g e |
    fs8 d) cs( d  e, fs g e |
    fs8 d) cs'^( d  e, fs g e |
    fs8 d' b g  fs d' e, cs' |
    d8)-\slurShapeJ _( a fs a  d, fs a, d |
    \clef bass fs, a d, fs \staffDown a, d fs, a |
    d,2) s |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s1*24 |
    
    \barNumberCheck 25
    \voiceFour e''2 e |
    e2 e |
    s1*6 |
    
    \barNumberCheck 33
    s1*16 |
    
    \barNumberCheck 49
    s1*4 |
  }
  \repeat volta 2 {
    s1*4 |
    
    \barNumberCheck 57
    s1*4 |
    s2 \oneVoice r |
    R1\fermata |
    \key d \minor
    \time 3/4
    s2.*2 |
    
    \barNumberCheck 65
    s2.*8 |
    
    \barNumberCheck 73
    s2.*6 |
    s4 \voiceFour fs,( g~ |
    g2.~ |
    
    \barNumberCheck 81
    g4) fs( g~ |
    g2.) |
    bf4 a2( |
    bf4) s2 |
    s2.*3 |
    g2. |
    
    \barNumberCheck 89
    g2. |
    s2.*3 |
    f2. |
    f2. |
    s2.*2 |
    
    \barNumberCheck 97
    s2.*2 |
    s4 g2 |
    a2. |
    a2 g4 |
    <g bf>4 << { a2 | } \new Voice { \voiceTwo f4 e | } >> |
    s2.*2 |
    
    \barNumberCheck 105
    s2.*7 |
    \key d \major
    \time 2/2
    s1 |
    
    \barNumberCheck 113
    s1*16 |
    
    \barNumberCheck 129
    s1*5 |
    s2 \oneVoice r |
    R1 |
  }
}

rightHand = {
  \global
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHandUpper = \relative {
  \repeat volta 2 {
    s1*7 |
    s2. cs'4-\slurShapeA ( |
    
    \barNumberCheck 9
    \voiceThree d2. cs4 |
    \oneVoice d4-.) s2. |
    s1*6 |
    
    \barNumberCheck 17
    s1*8 |
    
    \barNumberCheck 25
    s1*7 |
    s2. \oneVoice gs,4( |
    
    \barNumberCheck 33
    \voiceThree a2. gs4 |
    \oneVoice a4-.) s2. |
    s1*6 |
    
    \barNumberCheck 41
    s1*7 |
    \voiceThree a2. gs4( |
    
    \barNumberCheck 49
    a2.) gs4( |
    \oneVoice a4) s2. |
    s1*2 |
  }
  \repeat volta 2 {
    s1*4 |
    
    \barNumberCheck 57
    s1*6 |
    \key d \minor
    \time 3/4
    s2.*2 |
    
    \barNumberCheck 65
    s2.*8 |
    
    \barNumberCheck 73
    s2.*4 |
    \voiceThree g4( f e |
    d4) s2 |
    s2.*2 |
    
    \barNumberCheck 81
    s2.*8 |
    
    \barNumberCheck 89
    s2.*6 |
    s4 d'2 |
    d2. |
    
    \barNumberCheck 97
    d2. |
    d2. |
    d4 g,2 |
    g2. |
    s2.*4 |
    
    \barNumberCheck 105
    s2.*7 |
    \key d \major
    \time 2/2
    s2. \oneVoice \osp #'(-0.5 . 0) cs4( |
    
    \barNumberCheck 113
    \voiceThree d2. cs4 |
    \oneVoice d4) s2. |
    s1*6 |
    
    \barNumberCheck 121
    s1*8 |
    
    \barNumberCheck 129
    s1*7 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    R1 |
    \clef treble fs'8( e fs g  fs e d cs |
    d2) r4 e-. |
    fs8( g a b  a g fs e |
    fs2) r4 a,-. |
    d8( fs e d  \clef bass cs b a g |
    fs2.) g4-. |
    <a d>2. s4 |
    
    \barNumberCheck 9
    \voiceTwo d4( g, a2) |
    s4 \oneVoice g'8( fs  e a, a' g |
    fs a, g' fs  e a, a' g |
    fs8 g fs e  d e d cs |
    b8 cs b a  gs a gs fs |
    e4) r r2\fermata |
    \clef treble <e' g!>4 q q q |
    q4 q e e |
    
    \barNumberCheck 17
    <ds fs a b>4 q q q |
    q4 <ds fs> q q |
    <d! gs b>4 q q q |
    q4 <d gs> q q |
    <c e a>4 q q q |
    q4 q q q |
    <c f g>4 q q q |
    <b f' g>4 q q q |
    
    \barNumberCheck 25
    \clef bass <a c e>4 q <g b e> q |
    <f a e'>4 q <e b' e> q |
    <f e'>4 q q q |
    <f d'>4 q q q |
    <e e'>2 r |
    R1 |
    R1\fermata |
    <e, e'>2. s4 |
    
    \barNumberCheck 33
    \voiceTwo \osp #'(0.5 . 0) a'4( d, e2) |
    s4 \oneVoice d'8( cs  b e, e' d |
    cs8 e, d' cs  b e, e' d |
    cs8 d cs b  a b a gs |
    fs8 gs fs e  d e d cs |
    b8 cs b a  gs a gs fs |
    e2.) gs'4( |
    a4) d,-. e-. e,-. |
    
    \barNumberCheck 41
    a4 d'8( cs  b e, e' d |
    cs8 e, d' cs  b e, e' d |
    cs8 d cs b  a b a gs |
    fs8 gs fs e  d e d cs |
    b8 cs b a  gs a gs fs |
    e2.) gs'4( |
    a4) d,-. e-. e,-. |
    \voiceTwo \osp #'(0.5 . 0) a'4( d, e2) |
    
    \barNumberCheck 49
    \osp #'(0.5 . 0) a4( d, e2) |
    s4 \oneVoice d-. e-. e,-. |
    a'4-. d,-. e-. e,-. |
    <a a'>2 r |
  }
  \repeat volta 2 {
    R1 |
    e''8( d e fs  e d cs b |
    a2.) cs4-. |
    d8( e d cs  b cs b a |
    
    \barNumberCheck 57
    g8 a g fs  e fs e d |
    cs8 d cs b  a b a g |
    fs8 g fs e  d e fs g |
    a1) |
    r2 s |
    s2 r\fermata |
    \key d \minor
    \time 3/4
    R2. |
    a''8.( f16 e4 d |
    
    \barNumberCheck 65
    cs2 d4) |
    g,2( f4 |
    e2 d4 |
    e4 a d, |
    g,4 g' g, |
    a2.) |
    R2. |
    a''8.( f16 e4 d |
    
    \barNumberCheck 73
    cs2 d4) |
    \osp #'(0.5 . 0) g,2_( f4 |
    e2 d4 |
    e4 a d, |
    \voiceTwo g,4 a2 |
    d4 \oneVoice d,) r |
    d''2.-\slurShapeE ( |
    ef4 d c |
    
    \barNumberCheck 81
    d2. |
    ef4 d c |
    f2 f,4 |
    bf4 bf,) r |
    R2. |
    \addTenuto {
      \clef treble bf''4 a g |
      f4 ef d |
    }
    \clef bass c4( b g |
    
    \barNumberCheck 89
    c4) c,( c, |
    c'4) r r |
    \addTenuto {
      \clef treble af''4 g f |
      ef4 d c |
    }
    \clef bass bf4-\slurShapeG ( a! f |
    bf2. |
    bf,4) \voiceTwo \osp #'(-0.5 . -1.5) bf'( a |
    g4 bf a |
    
    \barNumberCheck 97
    g4) \osp #'(-0.5 . -1.5) g( f |
    e4 g f |
    e4) \osp #'(-1 . 0) e( d |
    cs4 e d |
    \oneVoice a2) bf4( |
    g4 a2) |
    d4( a' d) |
    e,4( cs' e) |
    
    \barNumberCheck 105
    f,4( d' f) |
    g,4( e' g) |
    \osp #'(0 . 1) a,4_( g' f |
    e4 d d, |
    a'4 g f |
    e4 d d, |
    a'2) r4\fermata |
    \key d \major
    \time 2/2
    <a a'>2. s4 |
    
    \barNumberCheck 113
    \voiceTwo d'4( g, a2) |
    s4 \oneVoice g'8( fs  e a, a' g |
    fs8 a, g' fs  e a, a' g |
    fs8 g fs e  d e d cs |
    b8 cs b a  g a g fs |
    e8 fs e d  cs d cs b |
    a2.) g'4( |
    fs4) g-. a-. a,-. |
    
    \barNumberCheck 121
    d4-. g'8-\slurShapeI ( fs  e a, a' g |
    fs8 a, g' fs  e a, a' g |
    fs8 g fs e  d e d cs |
    b8 cs b a  g a g fs |
    e8 fs e d  cs d cs b |
    a2.) g'4( |
    fs4) g-. a-. a,-. |
    d4-. g( a) a,-. |
    
    \barNumberCheck 129
    d4-. g( a) a,-. |
    d4-. g( a) a,-. |
    d4-. g( a) a,-. |
    d4-. g( a) a,-. |
    d,2 r |
    r2 s |
    s2 r |
  }
}

leftHand = {
  \global
  \clef bass
  <<
    \new Voice \leftHandUpper
    \new Voice \leftHandLower
  >>
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s1\p |
    s1*6 |
    s2 s\cresc |
    
    \barNumberCheck 9
    s1 |
    s2-\tweak Y-offset #-1 \mf s8. s16\cresc s4 |
    s1 |
    s1\f |
    s1*2 |
    \grace { s8\mf\> } s2 s4\! s\p |
    s4\> s2.\! |
    
    \barNumberCheck 17
    \grace { s8\f\> } s2 s4\! s\p |
    s4\> s2.\! |
    \grace { s8\f\> } s2 s4\! s\p |
    s4\> s2.\! |
    \grace { s8\f } s1 |
    s1*3 |
    
    \barNumberCheck 25
    s1*7 |
    s4\f s\p s2-\tweak Y-offset #-1 \cresc |
    
    \barNumberCheck 33
    s1 |
    s4\mf s2.-\tweak Y-offset #1.5 \cresc |
    s1 |
    s1-\tweak Y-offset #1 \f |
    s1*4 |
    
    \barNumberCheck 41
    s2. s4\p |
    s1\cresc |
    s1\f |
    s1*5 |
    
    \barNumberCheck 49
    s1*4 |
  }
  \repeat volta 2 {
    s1\p |
    s1*3 |
    
    \barNumberCheck 57
    s1\cresc |
    s1*2 |
    s1\f |
    s1*2 |
    % key d minor, time 3/4
    s2.\mf |
    s2. |
    
    \barNumberCheck 65
    s2. |
    \grace { s8\f\> } s2 s4\! |
    s2.\mf |
    s2.*3 |
    s2.\p |
    s2. |
    
    \barNumberCheck 73
    s2. |
    \grace { s8\mf\> } s2 s4\! |
    \grace { s8\p } s2. |
    s2.*2 |
    \grace { s4\> } s2.\! |
    \override DynamicLineSpanner.Y-offset = #-4
    s2.\p |
    s2. |
    
    \barNumberCheck 81
    s2.*4 |
    s4 s2-\tweak Y-offset #-1.5 \p |
    s2. |
    s2\< s4\! |
    s2.\mf |
    
    \barNumberCheck 89
    s2. |
    s4 s2\p |
    s2. |
    s2\< s4\! |
    s2.\mf |
    s2. |
    s4 s2\p |
    s2. |
    
    \barNumberCheck 97
    s4 s2\cresc |
    s2. |
    s4 s2\mf |
    s2.*5 |
    
    \barNumberCheck 105
    s2.*7 |
    % key d major, time 2/2
    s2-\tweak Y-offset #-1 \p s-\tweak Y-offset #-1 \cresc |
    
    \barNumberCheck 113
    s1 |
    s4\mf s2.-\tweak Y-offset #1 \cresc |
    s1 |
    s1-\tweak Y-offset #0.5 \f |
    s1*4 |
    
    \barNumberCheck 121
    s2. s4\p |
    s1\cresc |
    s1\f |
    s1*5 |
    
    \barNumberCheck 129
    s1*7 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 2 = 120
    s1*8 |
    
    \barNumberCheck 9
    s1*4 |
    \set Score.tempoHideNote = ##t
    s2 \tempo 2 = 112 s |
    \tempo 2 = 104 s2 \tempo 4 = 60 s |
    \tempo 2 = 120
    s1*2 |
    
    \barNumberCheck 17
    s1*8 |
    
    \barNumberCheck 25
    s1*5 |
    \tempo 2 = 112 s2 \tempo 2 = 104 s |
    s2 \tempo 4 = 60 s |
    \tempo 2 = 120
    s1 |
    
    \barNumberCheck 33
    s1*16 |
    
    \barNumberCheck 49
    s1*2 |
    s4 \tempo 2 = 112 s \tempo 2 = 104 s \tempo 2 = 96 s |
    \tempo 2 = 88 \grace { s8 } s1 |
  }
  \repeat volta 2 {
    \tempo 2 = 120
    s1*4 |
    
    \barNumberCheck 57
    s1*4 |
    \tempo 2 = 112 s2 \tempo 2 = 104 s |
    s2 \tempo 4 = 60 s |
    \set Score.tempoHideNote = ##f
    \tempo "Andante" 4 = 132
    \time 3/4
    s2.*2 |
    
    \barNumberCheck 65
    s2.*40 |
    
    \barNumberCheck 105
    s2.*6 |
    \set Score.tempoHideNote = ##t
    s2 \tempo 4 = 40 s4 |
    \tempo "Tempo I" 2 = 120
    \time 2/2
    s1 |
    
    \barNumberCheck 113
    s1*16 |
    
    \barNumberCheck 129
    s1*5 |
    \tag layout { s1*2 | }
    \tag midi {
      \alternative {
        {
          s4 \tempo 2 = 112 s \tempo 2 = 104 s \tempo 2 = 96 s |
          \tempo 2 = 88 s1 |
        }
        {
          s4 \tempo 2 = 108 s \tempo 2 = 96 s \tempo 2 = 84 s |
          \tempo 2 = 60 s1 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1*4 \break
  s1*5 \break
  s1*5 \break
  \grace { s8 } s1*6 \break
  \grace { s8 } s1*6 \break
  s1*5 \pageBreak
  
  % page 2
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*6 \break
  s1*5 \break
  s1*5 \pageBreak
  
  % page 3
  s2.*8 \break
  s2.*8 \break
  s2.*8 \break
  s2.*8 \break
  s2.*9 \pageBreak
  
  % page 4
  \grace { s8 } s2.*8 \break
  s1*6 \break
  s1*6 \break
  s1*6 \break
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
