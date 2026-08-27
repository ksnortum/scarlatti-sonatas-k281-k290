%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in G major"
  opus   = "K.290"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/a/aa/IMSLP914906-PMLP515977-E4446_1-3-Scarlatti_-_Keyboard_Sonatas,_L.085-100.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . -1) (0 . 0) (1 . 0.5) (0 . -1)) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0.2))
                        ((0.2 . 0) (0.2 . 0) (1 . 0.5) (0 . -1))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . 2.5) (0 . 1) (0 . -1) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                        ((0.3 . 0) (0.3 . 0) (2.5 . 0) (2.5 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'((0 . -2) (-1 . 1) (1 . 1) (0 . -0.5)) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeG = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -1)) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . -1))
                      ) \etc
slurShapeI = \shape #'((0 . 0) (2 . 0) (0 . 0) (0 . 0)) \etc
slurShapeJ = \shape #'((0 . -0.5) (0 . 0) (0 . 1) (0 . -2)) \etc
slurShapeK = \shape #'((0 . 0) (0 . 0) (0 . 0.5) (0 . -0.5)) \etc
slurShapeL = \shape #'(
                        ((0 . -0.5) (0 . 0.5) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc

%
% Music
%

global = {
  \time 3/8
  \key g \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    g''4. |
    g4. |
    d4.-\slurShapeA (~ |
    d8 c16 b a g |
    fs16 gs a b c d |
    c8-.) b-. a-. |
    b8-. c-. d-\slurShapeB (~ |
    d8 c16 b a g |
    
    \barNumberCheck 9
    fs16 gs a b c d |
    c8-.) b-. a-. |
    b(\prall a) g-. |
    r8 \osp #'(-1 . 0) d'16(\prall c d b' |
    d,8-.) c16(\prall b c a' |
    c,8-.) b16(\prall a b g' |
    b,8-.) a16(\prall g) a8-. |
    r8 \osp #'(-1 . 0) d16(\prall c d b' |
    
    \barNumberCheck 17
    d,8-.) c16(\prall b c a' |
    c,8-.) \osp #'(-1 . 0) b16(\prall a b g' |
    b,8-.) a16(\prall g) a8-. |
    r16 d( cs d e d) |
    r16 e( ds e fs e) |
    r16 fs( e fs g fs) |
    r16 g( fs g a g) |
    r16 g( fs g a g |
    
    \barNumberCheck 25
    fs16 g a fs e d |
    e16 g fs e d cs) |
    \appoggiatura { cs16^> } d4. |
    r16 d( cs d e d) |
    r16 e( ds e fs e) |
    r16 fs( e fs g fs) |
    r16 g( fs g a g) |
    r16 g( fs g a g |
    
    \barNumberCheck 33
    fs16 e fs g a fs |
    b16 a g fs e d) |
    a4.-\tag layout \prallprall -\tag midi \prall |
    r16 g'( f e d cs |
    <d bf'>8-.) <cs a'>-. <d bf'>-. |
    r16 g( f e d cs |
    <bf d>8-.) <a cs>-. <d bf>-. |
    r16 g( f e d cs |
    
    \barNumberCheck 41
    <d bf'>8-.) <cs a'>-. <d bf'>-. |
    r16 g( f e d cs |
    <bf d>8-.) <a cs>-. <d bf>-. |
    r16 a-\slurShapeE ( cs e g e |
    f16 d f a d d,) |
    d8-. d-. cs-. |
    \appoggiatura { cs16 } d4. |
    r16 g( f e d cs |
    
    \barNumberCheck 49
    <d bf'>8-.) <cs a'>-. <d bf'>-. |
    r16 g( f e d cs |
    <bf d>8-.) <a cs>-. <d bf>-. |
    r16 g( f e d cs |
    <d bf'>8-.) <cs a'>-. <d bf'>-. |
    r16 g( f e d cs |
    <bf d>8-.) <a cs>-. <d bf>-. |
    r16 a-\slurShapeF ( cs e g e |
    
    \barNumberCheck 57
    f16 d f a d d,) |
    d8-. d-. cs-. |
    r8 gs'16( a b a) |
    r8 cs,16( d e d) |
    r8 gs,16-\slurShapeG ( a b a |
    g!16 e' fs, d' e, cs' |
    d8-.) gs16( a b a) |
    r8 cs,16( d e d) |
    
    \barNumberCheck 65
    r8 gs,16-\slurShapeG ( a b a |
    g!16 e' fs, d' e, cs' |
    d16-.) a'( fs d a fs |
    \stemDown d8-.) e'8.-\slurShapeI (\trill d32 e |
    d16 a'fs d a fs |
    d8-.) e'8.(\trill d32 e |
    d4.) |
  }
  \repeat volta 2 {
    \stemNeutral r16 g,( fs g a g) |
    
    \barNumberCheck 73
    r16 a( gs a b a) |
    r16 d-\slurShapeJ ( c b e d |
    c8-\insideSlur -\tag layout \prallprall -\tag midi \prall b a) |
    r16 e( ds e fs e) |
    r16 g( fs g a g) |
    r16 \stemUp a( g a fs' a, |
    g8-\tag layout \prallprall -\tag midi \prall fs e) |
    r16 e( ds e fs e) |
    
    \barNumberCheck 81
    r16 fs( e fs g fs) |
    r16 g-\slurShapeK ( fs g a b |
    \stemNeutral c16 d e c b a |
    b8-\insideSlur -\tag layout \prallprall -\tag midi \prall a g) |
    r8 d'16(\prall c d b' |
    d,8-.) \osp #'(-0.5 . 0) c16(\prall b c a' |
    c,8-.) \osp #'(-1 . 0) b16(\prall a b g' |
    b,8-.) a16(\prall g) a8-. |
    
    \barNumberCheck 89
    r8 \osp #'(-1 . 0) d16(\prall c d b' |
    d,8-.) \osp #'(-0.5 . 0) c16(\prall b c a' |
    c,8-.) \osp #'(-1 . 0) b16(\prall a b g' |
    b,8-.) a16(\prall g) a8-. |
    r16 c( bf a g fs |
    <g ef'>8-.) <fs d'>-. <g ef'>-. |
    r16 c( bf a g fs |
    <ef' g>8-.) <d fs>-. <ef g>-. |
    
    \barNumberCheck 97
    r16 c( bf a g fs |
    <g ef'>8-.) <fs d'>-. <g ef'>-. |
    r16 c( bf a g fs |
    <ef' g>8-.) <d fs>-. <ef g>-. |
    r16 a,( c fs a c, |
    bf8-.) c-. d-. |
    ef8-. g,( fs) |
    \appoggiatura { fs16 } g4. |
    
    \barNumberCheck 105
    r16 c( bf a g fs |
    <g ef'>8-.) <fs d'>-. <g ef'>-. |
    r16 c( bf a g fs |
    <ef' g>8-.) <d fs>-. <ef g>-. |
    r16 c( bf a g fs |
    <g ef'>8-.) <fs d'>-. <g ef'>-. |
    r16 c( bf a g fs |
    <ef' g>8-.) <d fs>-. <ef g>-. |
    
    \barNumberCheck 113
    r16 a,( c fs a c, |
    bf8-.) c-. d-. |
    ef8-. g,( fs) |
    r8 fs16( g a g) |
    r8 cs16( d e d) |
    r8 fs16( g a g |
    c,16 a' b, g' a, fs') |
    r8 fs,16( g a g) |
    
    \barNumberCheck 121
    r8 cs16( d e d) |
    r8 \osp #'(-0.5 . 0) fs16( g a g |
    c,16 a' b, g' a, fs' |
    g16 d b g d' g |
    g,8-.) a8.(\trill g32 a |
    b16 g b d g8-.) |
    g,8-. a8.(\trill g32 a |
    g4.) |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    g8( a b |
    c8 d e |
    d8 e fs |
    g4.) |
    c,4.( |
    d4. |
    g,!4. |
    b4. |
    
    \barNumberCheck 9
    c4. |
    d4. |
    g,4.) |
    b4.( |
    a4. |
    g4. |
    d4.) |
    b'4.( |
    
    \barNumberCheck 17
    a4. |
    g4. |
    d4.) |
    \clef treble fs'4.-\slurShapeC ( |
    g4. |
    a4. |
    b4. |
    cs4. |
    
    \barNumberCheck 25
    d4) fs,8-. |
    g8( a) \clef bass a,-.\noBeam |
    d,4. |
    \clef treble fs'4.-\slurShapeD ( |
    g4. |
    a4. |
    b4. |
    cs4. |
    
    \barNumberCheck 33
    d4. |
    g,4. |
    \clef bass a,4.) |
    <a g'>4._( |
    <g g'>4.) |
    <a g'>4._( |
    <g g'>4.) |
    <a g'>4._( |
    
    \barNumberCheck 41
    <g g'>4.) |
    <a g'>4._( |
    <g g'>4.) |
    cs4( a8 |
    d4 f,8 |
    g8-.) a-. a,-. |
    d4. |
    <a' g'>4._( |
    
    \barNumberCheck 49
    <g g'>4.) |
    <a g'>4._( |
    <g g'>4.) |
    <a g'>4._( |
    <g g'>4.) |
    <a g'>4._( |
    <g g'>4.) |
    cs4( a8 |
    
    \barNumberCheck 57
    d4 f,8 |
    g8-.) a-. a,-. |
    d4.-\slurShapeH ( |
    fs!4. |
    g4. |
    a4. |
    d,4. |
    fs4. |
    
    \barNumberCheck 65
    g4. |
    a4. |
    d,4.) |
    d8-. a'-. a,-. |
    d4. |
    d8-. a'-. a,-. |
    <d, d'>4.-> |
  }
  \repeat volta 2 {
    b''4.( |
    
    \barNumberCheck 73
    c4. |
    d4 e8) |
    a,4. |
    c4.( |
    b4. |
    << 
      { \voiceThree a4.) | } 
      \new Voice { \voiceTwo fs4( ds8) | } 
    >>
    \oneVoice e4. |
    <g b>4.( |
    
    \barNumberCheck 81
    <a c>4. |
    <b d>4. |
    c4 d8) |
    g,4. |
    b4.( |
    a4. |
    g4. |
    d4.) |
    
    \barNumberCheck 89
    b'4.( |
    a4. |
    g4. |
    d4.) |
    <d c'>4._( |
    <c c'>4.) |
    <d c'>4._( |
    <c c'>4.) |
    
    \barNumberCheck 97
    <d c'>4._( |
    <c c'>4.) |
    <d c'>4._( |
    <c c'>4.) |
    fs4( d8 |
    g8-.) a-. bf-. |
    c8-. d( d,) |
    g4. |
    
    \barNumberCheck 105
    <d c'>4._( |
    <c c'>4.) |
    <d c'>4._( |
    <c c'>4.) |
    <d c'>4._( |
    <c c'>4.) |
    <d c'>4._( |
    <c c'>4.) |
    
    \barNumberCheck 113
    fs4( d8 |
    g8-.) a-. bf-. |
    c8-. d( d,) |
    g4.-\slurShapeL ( |
    b!4. |
    c4. |
    d4. |
    g,4. |
    
    \barNumberCheck 121
    b4. |
    c4. |
    d4.) |
    <g,, g'>4. |
    g'8-. d'-. d,-. |
    g4. |
    g,8-. d'-. d,-. |
    <g g'>4. |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4-\tweak Y-offset #-1 \p-\tweak Y-offset #-1 \< s8\! |
    s4\mf\> s8\! |
    s4.-\tweak Y-offset #0 \p |
    s4.*3 |
    s4-\tweak Y-offset #-1 \< s8\! |
    s4. |
    
    \barNumberCheck 9
    s4.*3 |
    s4.\f |
    s4.*3 |
    s4.-\tweak Y-offset #0 \p |
    
    \barNumberCheck 17
    s4.*3 |
    s4.\p |
    s4.\cresc |
    s4.*2 |
    s4.-\tweak Y-offset #0 \f |
    
    \barNumberCheck 25
    s4\> s16 s\! |
    s4.\mf |
    s4. |
    s4.\pp |
    s4.-\tweak Y-offset #-0.5 \pocoCresc |
    s4.*2 |
    s4.\p |
    
    \barNumberCheck 33
    s4.*3 |
    s4.\f |
    s4. |
    s4.\p |
    s4. |
    s4.\f |
    
    \barNumberCheck 41
    s4. |
    s4.\p |
    s4. |
    s4.\f |
    s4.*3 |
    s4.\p |
    
    \barNumberCheck 49
    s4. |
    s4.\f |
    s4. |
    s4.\p |
    s4. |
    s4.\f |
    s4.*2 |
    
    \barNumberCheck 57
    s4. |
    s4.\f |
    s4.\mf |
    s4.*3 |
    s8 s4\p |
    s4. |
    
    \barNumberCheck 65
    s4.*2 |
    s4.\cresc |
    s4.*3 |
    s4.\f |
  }
  \repeat volta 2 {
    s4.\p |
    
    \barNumberCheck 73
    s4.-\tweak Y-offset #0.5 \cresc |
    s4.-\tweak Y-offset #0 \mf |
    s4\> s8\! |
    s4.\p |
    s4.\cresc |
    s4.\mf |
    s4-\tweak Y-offset #-1 \> s8\! |
    s4.-\tweak Y-offset #-1 \p |
    
    \barNumberCheck 81
    s4.\cresc |
    s4. |
    s4.\mf |
    s4\> s8\! |
    s4.\f |
    s4.*3 |
    
    \barNumberCheck 89
    s4.-\tweak Y-offset #0 \p |
    s4.*3 |
    s4.\f |
    s4. |
    s4.\p |
    s4. |
    
    \barNumberCheck 97
    s4.\f |
    s4. |
    s4.\p |
    s4. |
    s4.\f |
    s4.*3 |
    
    \barNumberCheck 105
    s4.\p |
    s4. |
    s4.\f |
    s4. |
    s4.\p |
    s4. |
    s4.\f |
    s4. |
    
    \barNumberCheck 113
    s4.*3 |
    s4.-\tweak Y-offset #-1.5 \mf |
    s4.*3 |
    s4.\p |
    
    \barNumberCheck 121
    s4.*3 |
    s4.\cresc |
    s4.*3 |
    s4.\f |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 92
    s4.*64 |
    
    \barNumberCheck 65
    s4.*5 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 84 s8 \tempo 4. = 76 s \tempo 4. = 69 s |
    \tempo 4. = 63 s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 92
    s4. |
    
    \barNumberCheck 73
    s4.*48 |
    
    \barNumberCheck 121
    s4.*6 |
    \tag layout { s4.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 84 s8 \tempo 4. = 76 s \tempo 4. = 69 s |
          \tempo 4. = 63 s4. |
        }
        {
          \tempo 4. = 80 s8 \tempo 4. = 69 s \tempo 4. = 60 s |
          \tempo 4. = 40 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*7 \break
  s4.*6 \break
  s4.*7 \pageBreak
  
  % page 2
  s4.*8 \break
  s4.*7 \break
  s4.*7 \break
  s4.*8 \break
  s4.*7 \break
  s4.*7 \pageBreak
  
  % page 3
  s4.*7 \break
  s4.*7 \break
  s4.*8 \break
  s4.*7 \break
  s4.*7 \break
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
