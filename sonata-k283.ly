%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in G major"
  opus   = "K.283"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/0/07/IMSLP914940-PMLP514409-E4524_9-12-Scarlatti_-_Keyboard_Sonatas,_L.316-330.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . -0.5) (0 . 0) (0 . 0) (0 . -1)) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 1) (0 . -1.5))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . -0.5) (0 . -1))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeF = \shape #'((0 . 0) (0 . 1.5) (-1 . 0) (0 . 0)) \etc
slurShapeG = \shape #'(
                        ((0 . 0.5) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0.5) (0 . 0.5) (0 . 0) (0 . 0))
                      ) \etc
slurShapeH = \shape #'((0 . -1.3) (0 . 0) (0 . 0) (0 . -1)) \etc
slurShapeI = \shape #'(
                        ((0 . 0.5) (0 . 0.5) (0 . -0.5) (0 . -1))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeJ = \shape #'((0.3 . 0) (0.1 . 0) (-0.3 . 0) (-0.3 . 0)) \etc

%
% Music
%

global = {
  \time 2/2
  \key g \major
  \beamTriplets.22
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    b8.(_\prall a16 b8. c16  d4) e-\slurShapeA ( |
    fs4 g a b |
    c8 e4 d16 c  b4. a16 g |
    fs4) e( d c) |
    b8.(_\prall a16 b8. c16  d4) s4 |
    s1 |
    s2 \voiceOne \osp #'(1 . 1) g'2(~^\mf |
    g4 fs8 e d4) \osp #'(2 . 0)a'(~ |
    
    \barNumberCheck 9
    a4 g8 fs b2 |
    \oneVoice \tuplet 3/2 4 { <cs, a'>8) a'( g  fs e d } \tupletOff
      \tuplet 3/2 4 { cs8 b a  g fs e) } |
    fs8.(\prall e16 fs8. g16  a4) b-\slurShapeC ( |
    cs4 d e fs |
    g8 b4 a16 g  fs4. e16 d |
    cs4) \osp #'(-1 . 0) b( a g) |
    fs8.(\prall e16 fs8. g16  a4) b( |
    cs4 d e fs |
    
    \barNumberCheck 17
    g8 b4 a16 g  fs4 e) |
    \voiceOne fs2 fs(~ |
    fs4 e ds) \oneVoice \tupletOn \tuplet 3/2 { a8( b c! } |
    b4) \tupletOff \tuplet 3/2 { fs'8( g a }  g4) f( |
    e4) \tuplet 3/2 { b'8( c d }  c4) bf( |
    a4) \tuplet 3/2 { e8( f g }  f4) e( |
    d4 c bf) d( |
    cs4 d e4. f16 g |
    
    \barNumberCheck 25
    f4) e2 d4( |
    \tuplet 3/2 { e8 d cs) } cs2 d4( |
    \tuplet 3/2 { e8 d cs) } cs2( d4) |
    \appoggiatura { d4 } e2 r4 e-- |
    \tuplet 3/2 4 { e8( d cs  d e fs } a,4-.) e'-- |
    \tuplet 3/2 4 { e8( d cs  d e fs } a,4-.) a'-- |
    \tuplet 3/2 4 { a8( g fs  fs e d } d4-.) d-- |
    \tuplet 3/2 4 { b8( cs d  e fs g } fs4-.) e-. |
    
    \barNumberCheck 33
    \appoggiatura { e4 } d2 r4 e-- |
    \tuplet 3/2 4 { \osp #'(0 . 1) e8( d cs  d e fs } a,4-.) e'-- |
    \tuplet 3/2 4 { \osp #'(0 . 1) e8( d cs  d e fs } a,4-.) a'-- |
    \tuplet 3/2 4 { a8( g fs  fs e d } d4-.) d-- |
    \tuplet 3/2 4 { \osp #'(-2 . 0) d8( e fs  g a b } d,4-.) cs-. |
    d4 <d d'>( <e c'!> <fs a> |
    as4 <b, b'>) d\( \grace { cs16( } \afterGrace 15/16 cs4)\trill { b16 cs } |
    d4\) <d d'>( <e c'!> <fs a> |
    
    \barNumberCheck 41
    as4 <b, b'>) d( \grace { cs16)( } \osp #'(-1.5 . 0) \afterGrace 15/16
      cs4)(\trill { b16 cs) } |
    \appoggiatura { cs4*1/8 } d2 r |
  }
  \repeat volta 2 {
    fs,8.(\prall e16 fs8. g16  a4) b-\slurShapeH ( |
    c!4 a b) c( |
    d4 b c d) |
    e8.(\prall ^\trillNatural d16 e8. f16  g4) f( |
    e4 d c b |
    a4 g f2)-\tag layout \prallprall -\tag midi \prall |
    
    \barNumberCheck 49
    e8.(\prall ^\trillNatural d16 e8. f16  g4) \osp #'(2.5 . 0) a( |
    b4 c d e |
    f8 a4 g16 f  e4 d |
    cs4) bf'( a g |
    fs!4 ef d c |
    b!4) af'( g f |
    e! df c) bf'( |
    a!4 gf f ef |
    
    \barNumberCheck 57
    df4) \voiceOne e!( f2~ |
    f4) e( f2) |
    \oneVoice \osp #'(0 . 1.5) ef4( d-\insideSlur -\tag layout \prallprall
      -\tag midi \prall \voiceOne c4) \osp #'(1.5 . 1.5) g'(~ |
    g4 fs! g2~ |
    g4) \osp #'(0 . -1) fs4( g2~ |
    \oneVoice g4) fs8( g \tuplet 3/2 4 { a g fs  e d cs) } |
    \appoggiatura { cs4 } d2 r4 a'-- |
    \tuplet 3/2 4 { a8( g fs  g a b }  d,4-.) a'-- |
    
    \barNumberCheck 65
    \tuplet 3/2 4 { a8( g fs  g a b }  d,4-.) d'-- |
    \tuplet 3/2 4 { d8( c b  b a g }  g4-.) g-- |
    \tuplet 3/2 4 { e8( fs g  a b c }  b4-.) a-. |
    \appoggiatura { a4 } g2 r4 a,-- |
    \tuplet 3/2 4 { a8( g fs  g a b }  d,4-.) a'-- |
    \tuplet 3/2 4 { a8( g fs  g a b }  d,4-.) d'-- |
    \tuplet 3/2 4 { d8( c b  b a g }  g4-.) g-- |
    \tuplet 3/2 4 { g8( a b  c d e }  g,4-.) fs-. |
    
    \barNumberCheck 73
    g4-. <g g'>( <a f'> <b d> |
    ds4 <e, e'>) g\( \grace { fs!16( } \afterGrace 15/16 fs4)\trill
      { e16 fs } |
    g4\) <g g'>( <a f'> <b d> |
    ds4 <e, e'>) g( \grace { fs!16)-\slurShapeJ ( } \afterGrace 15/16
      fs4)(\trill { e16 fs) } |
    \appoggiatura { fs4*1/8 } g2 r |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s1*4 |
    s2. e'4_( |
    fs4 g a b |
    c8 e4 d16 c \voiceFour b4 cs |
    d2.) cs4( |
    
    \barNumberCheck 9
    b2 e4 d |
    \tupletOff \tuplet 3/2 { \hideNoteHead cs8) s4 } s2. |
    s1*6 |
    
    \barNumberCheck 17
    s1 |
    \osp #'(-2.5 . -2.5) d4( cs b as |
    b2) r4 s |
    s1*5 |
    
    \barNumberCheck 25
    s1*16 |
    
    \barNumberCheck 41
    s1*2 |
  }
  \repeat volta 2 {
    s1*6 |
    
    \barNumberCheck 49
    s1*8 |
    
    \barNumberCheck 57
    s4 c2( bf4 |
    c2. b!4) |
    s2 c |
    d2. c4( |
    d2. c4) |
    s1*3 |
    
    \barNumberCheck 65
    s1*8 |
    
    \barNumberCheck 73
    s1*5 |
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
    s1*16 |
    
    \barNumberCheck 17
    s1*7 |
    s4 \clef treble \voiceThree \hideNoteHead bf'( a2) |
    
    \barNumberCheck 25
    s2 bf,4 g' |
    a,4 a'2->( g4) |
    a,4 a'2->( g4) |
    s1*5 |
    
    \barNumberCheck 33
    s1*6 |
    \clef bass s2 fs,4( e) |
    s1 |
    
    \barNumberCheck 41
    s2 fs4( e) |
    s1 |
  }
  \repeat volta 2 {
    s1*6 |
    
    \barNumberCheck 49
    s1*8 |
    
    \barNumberCheck 57
    s4 c'2( bf4~ |
    bf4 c2 b4) |
    s1 |
    r4 d2( c4~ |
    c4 d2 c4 |
    d2) s |
    s1*2 |
    
    \barNumberCheck 65
    s1*8 |
    
    \barNumberCheck 73
    s1 |
    r4 c b( a) |
    s1 |
    r4 c b( a) |
    s1 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    g8.(\prall fs16 g8. a16  b4) c( |
    d4 b c d |
    e4 fs g c, |
    d4) c4( b a) |
    g8.(\prall fs16 g8. a16  b4) c-\slurShapeB ( |
    d4 b c d |
    e4 fs g e |
    d4 e fs d |
    
    \barNumberCheck 9
    g2 g, |
    a2) r |
    \clef treble d8.(\prall cs16 d8. e16  fs4) g_( |
    a4 fs g a |
    b4 cs d g, |
    a4) g( fs e) |
    d8.(\prall cs16 d8. e16  fs4) g-\slurShapeD _( |
    a4 fs g a |
    
    \barNumberCheck 17
    b4 cs d cs4) |
    \osp #'(-2.5 . 0) b4_( a g fs |
    g2 fs4) e( |
    ds4) b( e) a( |
    gs4) e( a) d-\slurShapeE ( |
    cs4) \osp #'(2.5 . 0) a( d) \osp #'(-1.5 . 0) c( |
    bf4 a g) <f a>-\slurShapeF _( |
    <e g>4 <d bf'> \voiceTwo cs a |
    
    \barNumberCheck 25
    \oneVoice d4) a-\slurShapeG _( \voiceTwo bf2 |
    a2 bf |
    a2 bf |
    \clef bass \oneVoice a2 a,) |
    <d' fs>2. <cs e>4-- |
    <d fs>2. <cs e>4-- |
    \osp #'(-0.5 . 0) d4( e fs-.) d-- |
    g,4( b a-.) a,-. |
    
    \barNumberCheck 33
    d2 r4 <cs' e>-- |
    <d fs>2. <cs e>4-- |
    <d fs>2. <cs e>4-- |
    \osp #'(-0.5 . 0) d4( e fs-.) d-- |
    g,4( b a-.) a,-. |
    d2 r4 \osp #'(-0.5 . 0) d( |
    g4 g,) \voiceTwo a2 |
    \oneVoice <d, d'>2 r4 \osp #'(-0.5 . 0) d'( |
    
    \barNumberCheck 41
    g4 g,) \voiceTwo a2 |
    \oneVoice <d, d'>2 r |
  }
  \repeat volta 2 {
    \clef treble d''8.(\prall cs16 d8. e16  fs4) d( |
    e4 fs g) \osp #'(0 . -2.5) e_( |
    fs4 gs a b) |
    c8.(\prall b16 c8. d16  e4) d_( |
    c4 b a g |
    f4 e d b) |
    
    \barNumberCheck 49
    c8.(\prall b16 c8. d16  e4) f_( |
    g4 e f g |
    a4 b c bf |
    a4) g4( f ef |
    d4) c'-\slurShapeI _( bf af |
    g4 f ef df |
    c4) \osp #'(1.5 . 1) bf'_( af gf |
    f4 ef df c |
    
    \barNumberCheck 57
    \clef bass bf4) \voiceTwo c,( bf2 |
    c2 df) |
    \oneVoice \osp #'(-0.5 . -1) <c c'>4_( d! ef2) |
    \voiceTwo \osp #'(-1 . -1) d2( ef |
    d2 ef |
    d1~ |
    d2) \oneVoice r4 \clef treble <fs' a>4-- |
    <g b>2. <fs a>4-- |
    
    \barNumberCheck 65
    <g b>2. \osp #'(0 . -2.5) <fs a>4_( |
    g4 a b-.) g-- |
    \clef bass c,4( e d-.) d,-. |
    g2 r4 <fs a>-- |
    <g b>2. <fs a>4-- |
    <g b>2. <fs a>4-- |
    g4( a b-.) g-- |
    \osp #'(2 . 0) c,4( e d-.) d,-. |
    
    \barNumberCheck 73
    g2 r |
    \voiceTwo \osp #'(-2.5 . -2.5) c2( d) |
    \oneVoice <g,g'>2 r4 \osp #'(0.5 . -0.5) g_( |
    \voiceTwo c2 d) |
    \oneVoice <g, g'>2 r |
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
    s2.\mf s4-\tweak Y-offset #1 \p |
    s2 s-\tweak Y-offset #2 \< |
    s1\! |
    s4 s2-\tweak Y-offset #0.5 \> s4\! |
    s1\p |
    s1*2 |
    s4 s2-\tweak Y-offset #1.5 \> s4-\tweak Y-offset #1 \mf |
    
    \barNumberCheck 9
    s1 |
    s2 s4\> \tuplet 3/2 { s4 s8\! } |
    s2.\mf s4\p |
    s2 s\< |
    s1\! |
    s4 s2\> s4\! |
    s1\p |
    s2 s\< |
    
    \barNumberCheck 17
    s1\! |
    s2 s-\tweak Y-offset #-1.5 \mf |
    s2\> s4\! s\p |
    s4 s2.\mf |
    s1 |
    s2. s4\p |
    s2 s8 s4.\cresc |
    s1 |
    
    \barNumberCheck 25
    s1\mf |
    s1*2 |
    s2\> s4\! s\p |
    s1 |
    s2. s4-\tweak Y-offset #1 \mf |
    s1*2 |
    
    \barNumberCheck 33
    \grace { s4\> } s2.\! s4\p |
    s1*4 |
    s4 s2.\mf |
    s1 |
    s4 s2.\p |
    
    \barNumberCheck 41
    s1 |
    \grace { s4*1/8\> } s1\! |
  }
  \repeat volta 2 {
    s2.\mf s4\p |
    s1 |
    s4 s2.\< |
    s2.-\tweak X-offset #0.5 \mf s4\p |
    s1*2 |
    
    \barNumberCheck 49
    s2.\mf s4\p |
    s2 s\< |
    s1\! |
    s4 s2.\mf |
    s1\dim |
    s1\p |
    s4 s2.\cresc |
    s1 |
    
    \barNumberCheck 57
    s4 s2.\mf |
    s1*5 |
    s2. s4-\tweak Y-offset #-5.5 \p |
    s1 |
    
    \barNumberCheck 65
    s2. s4\mf |
    s1*2 |
    \grace { s4\> } s2.\! s4\p |
    s1*4 |
    
    \barNumberCheck 73
    s4 s2.\mf |
    s1 |
    s4 s2.\p |
    s1*2 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Andante mosso" 2 = 72
    s1*40 |
    
    \barNumberCheck 41
    \set Score.tempoHideNote = ##t
    s4 \tempo 2 = 66 s \tempo 2 = 60 s \tempo 2 = 56 s |
    s1 |
  }
  \repeat volta 2 {
    \tempo 2 = 72
    s1*6 |
    
    \barNumberCheck 49
    s1*24 |
    
    \barNumberCheck 73
    s1*3 |
    \tag layout { s1*2 | } 
    \tag midi {
      \alternative {
        {
          s4 \tempo 2 = 66 s \tempo 2 = 60 s \tempo 2 = 56 s |
          s1 |
        }
        {
          s4 \tempo 2 = 63 s \tempo 2 = 56 s \tempo 2 = 50 s |
          \tempo 2 = 40 s1 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1*6 \break
  s1*5 \break
  s1*5 \break
  s1*5 \break
  s1*5 \pageBreak
  
  % page 2
  s1*5 \break
  s1*5 \break
  s1*6 \break
  s1*6 \break
  s1*5 \pageBreak
  
  % page 3
  s1*5 \break
  s1*5 \break
  s1*4 \break
  \grace { s4 } s1*5 \break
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
