%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in G major"
  opus   = "K.284"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/9/96/IMSLP914721-PMLP514613-E4446_16-19-Scarlatti_-_Keyboard_Sonatas,_L.085-100.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc
slurShapeB = \shape #'((-0.3 . 0) (-0.3 . 0) (-0.3 . 0) (-0.3 . 0)) \etc
slurShapeC = \shape #'((0 . 0) (-0.3 . -0.5) (-0.3 . -1.2) (-0.2 . -1)) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'((0 . 0.5) (-0.3 . 0) (0 . 0) (0 . 0)) Slur
slurShapeF = \shape #'((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0)) \etc

%
% Music
%

global = {
  \time 3/8
  \key g \major
  \set Staff.printKeyCancellation = ##f
}

rightHandUpper = \relative { 
  \voiceOne d''8( g) e-. |
  d8( g) c,-. |
  b8( d) a-. |
  \oneVoice <g b>8-. <a c>-. <b d>-. |
  \voiceOne d8( g) e-. |
  d8( g) c,-. |
  b8( c) a-. |
  \oneVoice \appoggiatura { <fs a>16 } g4. |
  
  \barNumberCheck 9
  b4 c8-. |
  \appoggiatura { c16 } d4 e8-. |
  d8-. c-. b-. |
  b8-. a16(\prall g) a8-. |
  b4 c8-. |
  \appoggiatura { c16 } d4 e8-. |
  d8-. c-. b-. |
  \appoggiatura { b16 } a4.-\tag layout \prallprall -\tag midi \prall |
  
  \barNumberCheck 17
  c4(\prall ^\aTempo b8) |
  e4(\prall d8) |
  fs4(\prall g8) |
  c4(\prall b8) |
  e,8( a) fs-. |
  g8-. d-. e-. |
  g,8-. \grace { fs32( } \afterGrace 15/16 fs4)-\slurShapeA (\trill
    { e32 fs) } |
  \appoggiatura { fs8*1/4 } g4. |
  
  \barNumberCheck 25
  c4(\prall b8) |
  e4(\prall d8) |
  fs4(\prall g8) |
  c4(\prall b8) |
  e,8( a) fs-. |
  g8-. d-. e-. |
  g,8-. \grace { fs32( } \afterGrace 15/16 fs4)-\slurShapeA (\trill
    { e32 fs) } |
  \appoggiatura { fs8*1/4 } g4. |
  
  \barNumberCheck 33
  \bar "||"
  \key g \minor
  \voiceOne d'8( g) ef-. |
  d( g) c,-. |
  bf8( d) a-. |
  \oneVoice <g bf>8-. <a c>-. <bf d>-. |
  \voiceOne d8( g) ef-. |
  d( g) c,-. |
  bf8( c) a-. |
  \oneVoice \appoggiatura { <fs a>16 } g4. |
  
  \barNumberCheck 41
  <bf d>4 <c ef>8-. |
  \appoggiatura { ef16 } f4 g8-. |
  f8( ef) d-. |
  \acciaccatura { d8 } c-. bf-. c-. |
  c4(\prall d8) |
  \graceSpacing \acciaccatura { g8 } <ef fs>4( <d g>8) |
  \voiceOne \acciaccatura { bf'8 } a4( bf8) |
  \acciaccatura { \parenthesize d8 } c4( bf8) |
  
  \barNumberCheck 49
  \oneVoice \slashedGrace { bf8-\slurShapeB ( } <ef, a)>4( <d g>8) |
  \slashedGrace { g8-\slurShapeC ( } <c, fs)>4 <bf g'>8-. |
  <a c>8-. <g bf>-. <fs a>-. |
  \appoggiatura { q16 } g4. |
  <bf d>4 <c ef>8-. |
  \appoggiatura { ef16 } f4 g8-. |
  f8( ef) d-. |
  \acciaccatura { d8 } c-. bf-. c-. |
  
  \barNumberCheck 57
  c4(\prall d8) |
  \graceSpacing \acciaccatura { g8 } <ef fs>4( <d g>8) |
  \voiceOne \acciaccatura { bf'8 } a4( bf8) |
  \acciaccatura { \parenthesize d8 } c4( bf8) |
  \oneVoice \slashedGrace { bf8-\slurShapeB ( } <ef, a)>4( <d g>8) |
  \slashedGrace { g8-\slurShapeC ( } <c, fs)>4 <bf g'>8-. |
  <a c>8-. <g bf>-. <fs a>-. |
  \appoggiatura { q16 } g4. |
  
  \barNumberCheck 65
  \bar "||"
  \key g \major
  \voiceOne d'8( g) e-. |
  d8( g) c,-. |
  b8( d) a-. |
  \oneVoice <g b>8-. <a c>-. <b d>-. |
  \voiceOne d8( g) e-. |
  d8( g) c,-. |
  b8( c) a-. |
  \oneVoice \appoggiatura { <fs a>16 } g4. |
  
  \barNumberCheck 73
  \voiceOne b'4.~ |
  b4 a8-. |
  \oneVoice \acciaccatura { a8 } g-. fs-. g-. |
  \appoggiatura { \slurShapeE g16 } fs4. |
  \voiceOne b4.~ |
  b4 a8-. |
  \oneVoice \acciaccatura { a8 } g-. fs-. g-. |
  \appoggiatura { \slurShapeE g16 } fs4. |
  
  \barNumberCheck 81
  \voiceOne b4 c8-. |
  b4 a8-. |
  g4 fs8-. |
  \acciaccatura { a8 } g-. fs-. e-. |
  b'4 c8-. |
  b4 <fs a>8-. |
  <e g>8-. q-. <ds fs>-. |
  \oneVoice \appoggiatura { q16 } e4. |
  
  \barNumberCheck 89
  <e, e'>4.^\aTempo |
  q4. |
  \voiceOne d'8-. c-. b-. |
  \oneVoice \appoggiatura { d16 } c8(\trill b) a-. |
  <d, d'>4. |
  q4. |
  \voiceOne c'8-. b-. a-. |
  \oneVoice \appoggiatura { c32 } b8-\slurShapeF (\trill a) g-. |
  
  \barNumberCheck 97
  <g g'>4. |
  q4. |
  \voiceOne f'8-. e-. d-. |
  \oneVoice \appoggiatura { f32 } e8(\trill d-.) c-. |
  e8( fs!) g-. |
  d8( c) b-. |
  a8( e') g,-. |
  \appoggiatura { g16 } fs4.-\tag layout \prallprall -\tag midi \prall |
  
  \barNumberCheck 105
  c'4(\prall ^\aTempo b8) |
  e4(\prall d8) |
  fs4(\prall g8) |
  c4(\prall b8) |
  e,8( a) fs-. |
  g8-. d-. e-. |
  g,8-. \grace { fs32( } \afterGrace 15/16 fs4)-\slurShapeA (\trill
    { e32 fs) } |
  \appoggiatura { fs8*1/4 } g4. |
  
  \barNumberCheck 113
  c4(\prall b8) |
  e4(\prall d8) |
  fs4(\prall g8) |
  c4(\prall b8) |
  e,8( a) fs-. |
  g8-. d-. e-. |
  g,8-. \grace { fs32( } \afterGrace 15/16 fs4)-\slurShapeA (\trill
    { e32 fs) } |
  \appoggiatura { fs8*1/4 } g4. |
  
  \barNumberCheck 121
  \bar "||"
  \key g \minor
  \voiceOne d'8( g) ef-. |
  d( g) c,-. |
  bf8( d) a-. |
  \oneVoice <g bf>8-. <a c>-. <bf d>-. |
  \voiceOne d8( g) ef-. |
  d( g) c,-. |
  bf8( c) a-. |
  \oneVoice \appoggiatura { <fs a>16 } g4. |
  
  \barNumberCheck 129
  <bf d>4 <c ef>8-. |
  \appoggiatura { ef16 } f4 g8-. |
  f8( ef) d-. |
  \acciaccatura { d8 } c-. bf-. c-. |
  c4(\prall d8) |
  \graceSpacing \acciaccatura { g8 } <ef fs>4( <d g>8) |
  \voiceOne \acciaccatura { bf'8 } a4( bf8) |
  \acciaccatura { \parenthesize d8 } c4( bf8) |
  
  \barNumberCheck 137
  \oneVoice \slashedGrace { bf8-\slurShapeB ( } <ef, a)>4( <d g>8) |
  \slashedGrace { g8-\slurShapeC ( } <c, fs)>4 <bf g'>8-. |
  <a c>8-. <g bf>-. <fs a>-. |
  \appoggiatura { q16 } g4. |
  <bf d>4 <c ef>8-. |
  \appoggiatura { ef16 } f4 g8-. |
  f8( ef) d-. |
  \acciaccatura { d8 } c-. bf-. c-. |
  
  \barNumberCheck 145
  c4(\prall d8) |
  \acciaccatura { g8 } <ef fs>4( <d g>8) |
  \voiceOne \acciaccatura { bf'8 } a4( bf8) |
  \acciaccatura { \parenthesize d8 } c4( bf8) |
  \oneVoice \slashedGrace { bf8-\slurShapeB ( } <ef, a)>4( <d g>8) |
  \slashedGrace { g8-\slurShapeC ( } <c, fs)>4 <bf g'>8-. |
  <a c>8-. <g bf>-. <fs a>-. |
  \appoggiatura { q16 } g4. |
  
  \barNumberCheck 153
  \bar "||"
  \key g \major
  \voiceOne d'8( g) e-. |
  d8( g) c,-. |
  b8( d) a-. |
  \oneVoice <g b>8-. <a c>-. <b d>-. |
  \voiceOne d8( g) e-. |
  d8( g) c,-. |
  b8( c) a-. |
  \oneVoice \appoggiatura { <fs a>16 } g4. |
  
  \barNumberCheck 161
  d'4. |
  d4. |
  d4( \tuplet 3/2 { e16 fs g } |
  \omit TupletBracket
  g8-.) \tuplet 3/2 { fs16( e d } d8-.) |
  d4. |
  d4. |
  d4( \tuplet 3/2 { e16 fs g } |
  g8-.) \tuplet 3/2 { fs16( e d } d8-.) |
  
  \barNumberCheck 169
  c4(\prall b8) |
  e4(\prall d8) |
  fs4(\prall g8) |
  c4(\prall b8) |
  e,8( a) fs-. |
  g8-. d-. e-. |
  g,8-. \grace { fs32( } \afterGrace 15/16 fs4)-\slurShapeA (\trill
    { e32 fs) } |
  \appoggiatura { fs8*1/4 } g4. |
  
  \barNumberCheck 177
  c4(\prall b8) |
  e4(\prall d8) |
  fs4(\prall g8) |
  c4(\prall b8) |
  e,8( a) fs-. |
  g8-. d-. e-. |
  g,8-. \grace { fs32( } \afterGrace 15/16 fs4)-\slurShapeA (\trill
    { e32 fs) } |
  \addStaccato {
    g8 g' <a, c> |
    
    \barNumberCheck 185
    <g b>8 q <fs a> |
  }
  <g b>8( <d d'>) <e c'>-. |
  <g b>8-. q-. <fs a>-. |
  \appoggiatura { q8 } g4. |
  \bar "|."
}

rightHandLower = \relative {
  \voiceFour b'4 c8-. |
  b4 a8-. |
  g4 fs8-. |
  s4. |
  b4 c8-. |
  b4 a8-. |
  g4 fs8-. |
  s4. |
  
  \barNumberCheck 9
  s4.*24 |
  
  \barNumberCheck 33
  \key g \minor
  bf4 c8-. |
  bf4 a8-. |
  g4 fs8-. |
  s4. |
  bf4 c8-. |
  bf4 a8-. |
  g4 fs8-. |
  s4. |
  
  \barNumberCheck 41
  s4.*6 |
  d'4. |
  d4. |
  
  \barNumberCheck 49
  s4.*8 |
  
  \barNumberCheck 57
  s4.*2 |
  d4. |
  d4. |
  s4.*4 |
  
  \barNumberCheck 65
  b4 c8-. |
  b4 a8-. |
  g4 fs8-. |
  s4. |
  b4 c8-. |
  b4 a8-. |
  g4 fs8-. |
  s4. |
  
  \barNumberCheck 73
  b'8( b, cs |
  ds8 e) fs-. |
  s4.*2 |
  b8( b, cs |
  ds8 e) fs-. |
  s4.*2 |
  
  \barNumberCheck 81
  g8( e) a-. |
  g8( e) fs-. |
  e8( b) ds-. |
  b4. |
  g'8( e) a-. |
  g8( e) c-. |
  b4. |
  s4. |
  
  \barNumberCheck 89
  s4.*2 |
  e,4. |
  s4.*3 |
  d4. |
  s4. |
  
  \barNumberCheck 97
  s4.*2 |
  g4. |
  s4.*5 |
  
  \barNumberCheck 105
  s4.*16 |
  
  \barNumberCheck 121
  \key g \minor
  bf4 c8-. |
  bf4 a8-. |
  g4 fs8-. |
  s4. |
  bf4 c8-. |
  bf4 a8-. |
  g4 fs8-. |
  s4. |
  
  \barNumberCheck 129
  s4.*6 |
  d'4. |
  d4. |
  
  \barNumberCheck 137
  s4.*8 |
  
  \barNumberCheck 145
  s4.*2 |
  d4. |
  d4. |
  s4.*4 |
  
  \barNumberCheck 153
  b4 c8-. |
  b4 a8-. |
  g4 fs8-. |
  s4. |
  b4 c8-. |
  b4 a8-. |
  g4 fs8-. |
}

rightHand = {
  \global
  \mergeDifferentlyDottedOn
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHand = \relative {
  \global
  \clef bass 
  <g, g'>4. |
  q4. |
  q4. |
  q4. |
  q4. |
  q4 c8-. |
  d4 d,8-. |
  g4. |
  
  \barNumberCheck 9
  g'8( d) a'-. |
  b8( d,) c'-. |
  d8-. fs,-. g-. |
  d4 d,8-. |
  g'8( d) a'-. |
  b8( d,) c'-. |
  d8-. fs,-. g-. |
  <d, d'>4. |
  
  \barNumberCheck 17
  e''8( g) d-. |
  c8( e) b-. |
  a8( c) g-. |
  fs8( d') g,-. |
  c4 a8-. |
  b4 c8-. |
  d4 d,8-. |
  g4. |
  
  \barNumberCheck 25
  e'8( g) d-. |
  c8( e) b-. |
  a8( c) g-. |
  fs8( d') g,-. |
  c4 a8-. |
  b4 c8-. |
  d4 d,8-. |
  g4. |
  
  \barNumberCheck 33
  \key g \minor
  <g, g'>4. |
  q4. |
  q4. |
  q4. |
  q4. |
  q4 ef'8-. |
  d4 d,8-. |
  g4. |
  
  \barNumberCheck 41
  g''8( f) ef-. |
  d8( c) bf-. |
  << { f'4. } \\ { <a, c>4 bf8-. } >> |
  f4. |
  ef'8( g) d-. |
  c8( ef) bf-. |
  a8( c) g-. |
  fs8( d') g,-. |
  
  \barNumberCheck 49
  c,8( c') bf-. |
  a4 g8-. |
  c,8-. d-. d,-. |
  g4.-> |
  g''8( f) ef-. |
  d8( c) bf-. |
  << { f'4. } \\ { <a, c>4 bf8-. } >> |
  f4. |
  
  \barNumberCheck 57
  ef'8( g) d-. |
  c8( ef) bf-. |
  a8( c) g-. |
  fs8( d') g,-. |
  c,8( c') bf-. |
  a4 g8-. |
  c,8-. d-. d,-. |
  g4.-> |
  
  \barNumberCheck 65
  \key g \major
  <g g'>4. |
  q4. |
  q4. |
  q4. |
  q4. |
  q4 c8-. |
  d4 d,8-. |
  g4. |
  
  \barNumberCheck 73
  g'4-\slurShapeD ( e'8 |
  fs,4) ds'8-. |
  << { e8-. ds-. e-. } \\ { e,4. } >> |
  b'4( b,8-.) |
  g'4( e'8 |
  fs,4) ds'8-. |
  << { e8-. ds-. e-. } \\ { e,4. } >> |
  <b b'>4. |
  
  \barNumberCheck 81
  <e, e'>4. |
  q4. |
  q4. |
  q4. |
  q4. |
  q4 c'8-. |
  b4 b,8-. |
  <e e'>4.-> |
  
  \barNumberCheck 89
  \addStaccato {
    d''8 e, d' |
    c8 e, c' |
  }
  << { b8-. a-. gs-. } \\ { e4. } >> |
  <a, a'>4. |
  \addStaccato {
    c'8 d, c' |
    b8 d, b' |
  }
  << { a8-. g-. fs-. } \\ { d4. } >> |
  <g, g'>4. |
  
  \barNumberCheck 97
  \addStaccato {
    f''8 g, f' |
    e8 g, e' |
  }
  << { d8-. c-. b-. } \\ { g4. } >> |
  <c, c'>4. |
  c'4.( |
  b4. |
  c4) cs8-. |
  d4. |
  
  \barNumberCheck 105
  e8( g) d-. |
  c8( e) b-. |
  a8( c) g-. |
  fs8( d' g,8-.)
  c4 a8-. |
  b4 c8-. |
  d4 d,8-. |
  g4. |
  
  \barNumberCheck 113
  e'8( g) d-. |
  c8( e) b-. |
  a8( c) g-. |
  fs8( d' g,8-.)
  c4 a8-. |
  b4 c8-. |
  d4 d,8-. |
  g4. |
  
  \barNumberCheck 121
  \key g \minor
  <g, g'>4. |
  q4. |
  q4. |
  q4. |
  q4. |
  q4 ef'8-. |
  d4 d,8-. |
  g4. |
  
  \barNumberCheck 129
  g''8( f) ef-. |
  d8( c) bf-. |
  << { f'4. } \\ { <a, c>4 bf8-. } >> |
  f4. |
  ef'8( g) d-. |
  c8( ef) bf-. |
  a8( c) g-. |
  fs8( d') g,-. |
  
  \barNumberCheck 137
  c,8( c') bf-. |
  a4 g8-. |
  c,8-. d-. d,-. |
  g4.-> |
  g''8( f) ef-. |
  d8( c) bf-. |
  << { f'4. } \\ { <a, c>4 bf8-. } >> |
  f4. |
  
  \barNumberCheck 145
  ef'8( g) d-. |
  c8( ef) bf-. |
  a8( c) g-. |
  fs8( d') g,-. |
  c,8( c') bf-. |
  a4 g8-. |
  c,8-. d-. d,-. |
  g4.-> |
  
  \barNumberCheck 153
  \key g \major
  <g g'>4. |
  q4. |
  q4. |
  q4. |
  q4. |
  q4 c8-. |
  d4 d,8-. |
  g4. |
  
  \barNumberCheck 161
  \mergeDifferentlyDottedOn
  << 
    { 
      \voiceTwo g'4.( |
      fs4. |
      g4. |
    } 
    \new Voice {
      \voiceThree g8( b d) |
      fs,8( a d) |
      g,8( b d) |
    } 
  >>
  \oneVoice d,4.) |
  << 
    { 
      \voiceTwo g4.( |
      fs4. |
      g4. |
    } 
    \new Voice {
      \voiceThree g8( b d) |
      fs,8( a d) |
      g,8( b d) |
    } 
  >>
  \oneVoice d,4.) |
  
  \barNumberCheck 169
  e'8( g) d-. |
  c8( e) b-. |
  a8( c) g-. |
  fs8( d' g,8-.)
  c4 a8-. |
  b4 c8-. |
  d4 d,8-. |
  g4. |
  
  \barNumberCheck 177
  e'8( g) d-. |
  c8( e) b-. |
  a8( c) g-. |
  fs8( d' g,8-.)
  c4 a8-. |
  b4 c8-. |
  d4 d,8-. |
  g,4 c8-. |
  
  \barNumberCheck 185
  d4 d,8-. |
  g4 c8-. |
  d4 d,8-. |
  <g g'>4.-> |
}

dynamics = {
  \override TextScript.Y-offset = #-0.5
  \override DynamicTextSpanner.style = #'none
  s4\f\> s8\p |
  s4.*3 |
  s4\f\> s8\p |
  s4.*3 |
  
  \barNumberCheck 9
  s4.\f |
  s4.*3 |
  s4.\p |
  s4. |
  s8 s4^\pocoRitWO 
  s4. |
  
  \barNumberCheck 17
  s4.-\tweak Y-offset #1 \f |
  s4.*7 |
  
  \barNumberCheck 25
  s4.\p |
  s4.\cresc |
  s4. |
  s4.-\tweak Y-offset #0.5 \mf |
  s4.\dim |
  s4.*2 |
  s4.\p |
  
  \barNumberCheck 33
  % key g minor
  s4\f\> s8\p |
  s4.*3 |
  s4\f\> s8\p |
  s4.*3 |
  
  \barNumberCheck 41
  s4.-\tweak Y-offset #1 \mf |
  s4.*3 |
  s4.\cresc |
  s4.*2 |
  s4.-\tweak Y-offset #-1.5 \f |
  
  \barNumberCheck 49
  s4.*4 |
  s4.\mf |
  s4.*3 |
  
  \barNumberCheck 57
  s4.\cresc |
  s4.*2 |
  s4.-\tweak Y-offset #-1.5 \f |
  s4.*4 |
  
  \barNumberCheck 65
  s4\f\> s8\p |
  s4.*3 |
  s4\f\> s8\p |
  s4.*3 |
  
  \barNumberCheck 73
  s4.-\tweak Y-offset #-1.5 \f |
  s4.*3 |
  s4.\f |
  s4.*3 |
  
  \barNumberCheck 81
  s4.\f |
  s4.*3 |
  s4.\f |
  s4. |
  s8 s4^\pocoRitWO |
  s4. |
  
  \barNumberCheck 89
  s4.-\tweak Y-offset #0.5 \p |
  s4.*2 |
  s4.-\tweak Y-offset #-1 \f |
  s4.\p |
  s4.*2 |
  s4.\f |
  
  \barNumberCheck 97
  s4.-\tweak X-offset #0.5 -\tweak Y-offset #0.5 \f |
  s4.*3 |
  s4.\mf |
  s4. |
  s4.-\tweak X-offset #-0.5 ^\pocoRit |
  s4. |
  
  \barNumberCheck 105
  s4.\f |
  s4.*7 |
  
  \barNumberCheck 113
  s4.\p |
  s4.-\tweak extra-offset #'(0 . 0.5) \cresc |
  s4. |
  s4.\mf |
  s4.\dim |
  s4.*2 |
  s4.\p |
  
  \barNumberCheck 121
  % key of g minor
  s4\f\> s8\p |
  s4.*3 |
  s4\f\> s8\p |
  s4.*3 |
  
  \barNumberCheck 129
  s4.-\tweak Y-offset #1 \mf |
  s4.*3 |
  s4.-\tweak Y-offset #1 \cresc |
  s4.*2 |
  s4.\f |
  
  \barNumberCheck 137
  s4.*4 |
  s4.\mf |
  s4.*3 |
  
  \barNumberCheck 145
  s4.\cresc |
  s4.*2 |
  s4.-\tweak Y-offset #-1.5 \f |
  s4.*4 |
  
  \barNumberCheck 153
  s4\f\> s8\p |
  s4.*3 |
  s4\f\> s8\p |
  s4.*3 |
  
  \barNumberCheck 161
  s4.\p |
  s4. |
  s4-\tweak Y-offset #1 \< \tuplet 3/2 { s8 s16\! } |
  s4-\tag layout \sf -\tag midi \f \> s8\! |
  s4.-\tweak Y-offset #0.5 \p |
  s4. |
  s4-\tweak Y-offset #1 \< \tuplet 3/2 { s8 s16\! } |
  s4-\tag layout \sf -\tag midi \f \> s8\! |
  
  \barNumberCheck 169
  s4.-\tweak Y-offset #0.5 \f |
  s4.*7 |
  
  \barNumberCheck 177
  s4.\p |
  s4.*2 |
  s4.-\tweak Y-offset #1 \mf |
  s4.*2 |
  s8 s4\< |
  s4.-\tweak X-offset #0.5 \f |
}

tempi = {
  \tempo "Allegro" 4. = 104
  s4.*8 |
  
  \barNumberCheck 9
  s4.*6 |
  \set Score.tempoHideNote = ##t
  s8 \tempo 4. = 96 s \tempo 4. = 88 s |
  \tempo 4. = 80 s4. |
  
  \barNumberCheck 17
  \tempo 4. = 104
  s4.*64 |
  
  \barNumberCheck 81
  s4.*6 |
   s8 \tempo 4. = 96 s \tempo 4. = 88 s |
  \tempo 4. = 80 s4. |
  
  \barNumberCheck 89
  \tempo 4. = 104
  s4.*8 |
  
  \barNumberCheck 97
  s4.*6 |
  s8 \tempo 4. = 96 s \tempo 4. = 88 s |
  \tempo 4. = 80 s4. |
  
  \barNumberCheck 105
  \tempo 4. = 104
  s4.*80 |
  
  \barNumberCheck 185
  s4.*2 |
  \tempo 4. = 92 s8 \tempo 4. = 80 s \tempo 4. = 69 s |
  \tempo 4. = 40 s4. |
}

forceBreaks = {
  % page 1
  s4.*9 \break
  \grace { s16 } s4.*9 \break
  s4.*9 \break
  s4.*8 \break
  s4.*9 \pageBreak
  
  % page 2
  s4.*10 \break
  s4.*9 \break
  \grace { s16 } s4.*10 \break
  s4.*10 \break
  \grace { s8 } s4.*10 \pageBreak
  
  % page 3
  s4.*10 \break
  \grace { s16 } s4.*10 \break
  s4.*9 \break
  s4.*9 \break
  \grace { s8 } s4.*9 \pageBreak
  
  % page 4
  s4.*10 \break
  s4.*10 \break
  s4.*9 \break
  s4.*10 \break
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
