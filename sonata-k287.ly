%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in D major"
  opus   = "K.287"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/3/3f/IMSLP914599-PMLP336103-E4611_34-36-Scarlatti_-_Keyboard_Sonatas,_Supp_01-16.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . 2) (0 . 1.5) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . -1))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . -2) (0 . -1.5) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . -1))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . -0.3) (0 . -0.3) (0 . -0.3) (0 . -0.3))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeF = \shape #'((0 . 0.1) (0 . 0.4) (0 . 0) (0 . 0)) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . -1.5) (0 . -2))
                      ) \etc
slurShapeH = \shape #'(
                        ((0 . 0.5) (0 . -0.5) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . -0.5) (0 . -0.5) (0 . 0.5))
                      ) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 2) (0 . 2.8))
                      ) \etc
slurShapeJ = \shape #'((0 . -0.5) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeK = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0.3))
                        ((0 . 0.3) (0 . 1) (0 . 1) (0 . -1))
                      ) \etc
slurShapeL = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0.3))
                        ((0 . 0.2) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeM = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . -1.5) (0 . -2.3))
                      ) \etc
slurShapeN = \shape #'((0 . 0) (0 . -0.5) (0 . -0.5) (0 . 2.7)) \etc
slurShapeO = \shape #'((0 . 0) (0 . -1) (0 . 0) (0 . 0)) \etc

%
% Music
%

global = {
  \time 2/2
  \key d \major
  \beamEighths.22
}

rightHandUpper = \relative { 
  \partial 8 r8 |
  R1*2 |
  r4 r8 a' a-\slurShapeA ( fs g a |
  b8 a g b  a g fs e |
  d4) a'4.( gs16 fs gs4 |
  a4) r8 d  d( cs d e |
  fs8 e d fs  e d cs b |
  a4) d4.( cs16 b cs4 |
  
  \barNumberCheck 9
  d4) \voiceOne fs-\slurShapeC ( e a~ |
  a4 g fs b~ |
  b4 a4. g16 fs  e8 d |
  \oneVoice cs4 d2 cs4 |
  b2 a4) \voiceOne cs( |
  b4 e2 d4 |
  cs4 fs2 e8 d |
  cs4 d2 cs4 |
  
  \barNumberCheck 17
  d8 cs16 b a4) \oneVoice r4 r8 d |
  \osp #'(0 . 2.5) d8( cs d a  g4.) e'8 |
  \osp #'(0 . 2.5) e8( d e g,  fs4) fs'( |
  \voiceOne e2 fs4 g~ |
  g8 fs16 e  fs8 e16 d \oneVoice e8 fs16 g a4) |
  r2 r4 r8 d, |
  d8-\slurShapeI ( cs d e  fs e d fs |
  e8 d cs b  a4 d |
  
  \barNumberCheck 25
  g,2 fs4) a'8\( d, |
  cs4 \grace { d16( } \afterGrace 15/16 d4)\trill { cs32 d } e4\) a8\( d, |
  cs4 \grace { d16( } \afterGrace 15/16 d4)\trill { cs32 d } e4\) b'8\( e, |
  ds4 \grace { e16( } \afterGrace 15/16 e4)\trill { ds32 e } fs4\) b8\( e, |
  ds4 \grace { e16( } \afterGrace 15/16 e4)\trill { ds32 e } fs4\)
    \osp #'(-0.5 . 0) fs32( g a8. |
  g8 e ds fs  e4) fs32( g a8. |
  g8 e ds fs  e4) b'-\slurShapeJ (~ |
  b16 a g fs  e8 d!  cs a) a'( fs |
  
  \barNumberCheck 33
  g8 e fs e16 d  e4) a8( fs |
  g8 e fs e16 d  e4) e-\slurShapeK (~ |
  e8 g16 fs e8 ds  e b cs d |
  e8 d16 cs b8 as  b4) \osp #'(-1 . -0.5) e(~ |
  e8 g16 fs e8 ds  e b cs d |
  e8 d16 cs b8 as  b4) b'-\slurShapeL (~ |
  b16 a! g fs  e8 d  cs a) a'( fs |
  g8 e fs e16 d  e8 fs16 g  a8) d,( |
  
  \barNumberCheck 41
  cs4 d  e8 fs16 g a4) |
  r4 r8 d,  d( b cs d |
  e8 cs d e  fs4) \voiceOne d(~ |
  d4 cs b e~ |
  e4 d cs fs~ |
  fs8 e) e( d  cs4) d(~ |
  d4 cs d) \oneVoice fs8( g16 a |
  <e g>8) <d fs>4( <cs e>8  <d fs>4) fs8( g16 a |
  
  \barNumberCheck 49
  <e g>8) <d fs>4( <cs e>8  <d fs>4) a'8( g16 fs |
  e8 b cs4  d4) a'8( g16 fs |
  e8 b cs4  d4) a'8( g16 fs |
  b8 a16 g  cs8 b16 a  d8) a\( b e, |
  fs8 g16 a \grace { cs,16( } \afterGrace 15/16 cs4)\trill { b32 cs }
    d4\) a'8( g16 fs |
  b8 a16 g  cs8 b16 a  d8) a\( b e, |
  fs8 g16 a \grace { cs,16( } \afterGrace 15/16 cs4)\trill { b32 cs }
    d8\) cs16-\slurShapeN ( b \voiceOne a8 g |
  fs4 e d2) |
  \bar "|."
}

rightHandLower = \relative {
  \partial 8 s8 |
  s1*8 |
  
  \barNumberCheck 9
  s4 \voiceFour d''2-\slurShapeD ( cs4 |
  b4 e2 d4 |
  cs2 b) |
  s1 |
  s2. a4-\slurShapeE (~ |
  a4 g! fs b~ |
  b4 a b2 |
  a2 g |
  
  \barNumberCheck 17
  fs4) s2. |
  s1*2 |
  \osp #'(-1 . -1) d'4( c2 b4 |
  cs!4 d) s2 |
  s1*3 |
  
  \barNumberCheck 25
  s1*16 |
  
  \barNumberCheck 41
  s1*2 |
  s2. fs,4-\slurShapeM ( |
  e4 a2 g4 |
  fs4 b2 a4~ |
  a4 g2) fs8( e16 d |
  e2 fs4) s |
  s1 |
  
  \barNumberCheck 49
  s1*6 |
  s2. d4(~ |
  d4 cs d2) |
}

rightHand = {
  \global
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHand = \relative {
  \global
  \clef bass
  \partial 8 d'8 |
  d8( cs d e  fs e d fs |
  e8 d cs b  a4) d(~ |
  d8 cs16 b cs4 d2 |
  g,2 a |
  d,4.) fs'8-\slurShapeB (  e d e b |
  cs8 a b g!  a4 a, |
  d4 fs g a8 g |
  fs8 e fs d  \stemDown e d e a, |
  
  \barNumberCheck 9
  d4) r \clef treble \stemNeutral a''2_( |
  e2 b' |
  fs2 g~ |
  g8 e fs d  gs e a4~ |
  a4 gs a) \clef bass a,( |
  <e e'>2) <b b'> |
  <fs' fs'>2 <g g'>-\slurShapeF (~ |
  g'8 e fs d  e d e a, |
  
  \barNumberCheck 17
  d4) r8 d,  d-\slurShapeG _( cs d e |
  fs8 e d fs  e d cs b |
  a4. b16 cs  d4) \clef treble \osp #'(-2 . 0) d''_( |
  a2. g4 |
  a4 d, a4.) a'8 |
  a8-\slurShapeH ( fs g a  b a g b |
  a8 g fs e  d4. e16 fs |
  g8 b a g  fs e fs d |
  
  \barNumberCheck 25
  e8 d e a,  d4) fs( |
  e8 g fs e16 d  a4) \clef bass \osp #'(0 . 2.5) fs( |
  e8 g fs e16 d  a4) \clef treble g''( |
  fs8 a g fs16 e  b4) \clef bass \osp #'(0 . 2.5) g( |
  fs8 a g fs16 e  b4) ds'( |
  e4 fs g) <ds, ds'>( |
  <e e'>4 <fs fs'> <g g'>) r |
  g'2.( fs4 |
  
  \barNumberCheck 33
  e4 d a) <fs fs'>( |
  <e e'> <d d'> <a a'>4) r |
  g''1( |
  fs2 g4) r |
  <g, g'>1( |
  <fs fs'>2 <g g'>4) r |
  g'2.-\slurShapeO ( fs4 |
  e4 d a' fs |
  
  \barNumberCheck 41
  e8 g fs e16 d  a4) r8 a |
  a8( fs g a  b a g b |
  a8 g fs e d2)( |
  a'2 e |
  b'2 fs |
  g2 a) |
  <a, a'>2( d4) \clef treble d''( |
  g,4 a d, d') |
  
  \barNumberCheck 49
  \clef bass <g,, g'>4( <a a'> <d, d'>4) \clef treble fs'( |
  g4 a8 g  fs4) fs( |
  g4 a8 g  fs4) fs( |
  g4 e fs g |
  a4. g8 fs4) \clef bass <fs, fs'>( |
  <g g'>4 <e e'> <fs fs'> <g g'>) |
  << 
    { \voiceTwo a2( d8) d,( fs g } 
    \new Voice { \voiceThree a'4.( g8 fs) s4. | } 
  >>
  \oneVoice a,4 a, d,2) |
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \partial 8 s8-\tweak Y-offset #-2 \mf |
  s1*2 |
  s4. s8\p s2 |
  s1 |
  s4 s2.\mf |
  s1*3 |
  
  \barNumberCheck 9
  s4 s\p s2\cresc |
  s2. s4-\tweak Y-offset #-1.5 \mf |
  s1 |
  s8 s4.\p s4\< s\! |
  s2-\tag midi \f \> s4\! s\f |
  s1*3 |
  
  \barNumberCheck 17
  s4. s8-\tweak Y-offset #-6 \mf s2 |
  s1 |
  s2. s4\p |
  s2 s4-\tweak Y-offset #-1 \< s\! |
  s2..-\tweak Y-offset #-1.5 \mf s8\p |
  s2. s16 s8.\cresc |
  s1*2 |
  
  \barNumberCheck 25
  s2. s4\mf |
  s2. s4\p |
  s2. s4\mf |
  s2. s4-\tweak Y-offset #-1 \p |
  s2. s4\mf |
  s2. s4\f |
  s1 |
  s2. s4\p |
  
  \barNumberCheck 33
  s2. s4\f |
  s2. s4-\tweak Y-offset #-2 \mf |
  s1 |
  s2. s4\p |
  s1 |
  s2. s4\f |
  s2. s4\mf |
  s1 |
  
  \barNumberCheck 41
  s1*7 |
  s2. s4\p |
  
  \barNumberCheck 49
  s2. s4\mf |
  s2. s4\p |
  s2. s4\cresc |
  s2 s\f |
}

tempi = {
  \tempo "Andante mosso" 2 = 58
  \partial 8 s8 |
  s1*48 |
  
  \barNumberCheck 49
  s1*6 |
  \set Score.tempoHideNote = ##t
  s2 \tempo 2 = 52 s4 \tempo 2 = 46 s |
  \tempo 2 = 40 s4 \tempo 2 = 34 s \tempo 2 = 28 s2 |
}

forceBreaks = {
  % page 1
  s8 s1*3 \break
  s1*3 \break
  s1*3 \break
  s1*4 \break
  s1*4 \pageBreak
  
  % page 2
  s1*4 \break
  s1*3 \break
  s1*3 \break
  s1*3 \break
  s1*4 \break
  s1*4 \pageBreak
  
  % page 3
  s1*3 \break
  s1*4 \break
  s1*4 \break
  s1*3 \break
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
