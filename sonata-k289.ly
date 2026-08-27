%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in G major"
  opus   = "K.289"
  source = "https://s9.imslp.org/files/imglnks/usimg/e/ee/IMSLP915020-PMLP515724-E4445_41-42-Scarlatti_-_Keyboard_Sonatas,_L.064-084.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeB = \shape #'((0 . 0) (0 . -1) (0 . -0.5) (0 . 0)) \etc
slurShapeC = \shape #'(
                        ((0 . 0.2) (0 . 0.3) (0 . 0.3) (0 . 0.2))
                        ((0.2 . 0) (0.2 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'((0 . 0.2) (0 . 0.2) (0 . 0) (0 . 0)) \etc

tieShapeA = \shape #'(
                       ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                       ((0 . 0.5) (0 . 0.5) (0 . 0.5) (0 . 0.5))
                     ) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc

%
% Music
%

global = {
  \time 2/4
  \key g \major
  \beamEighths.24
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    g''8-. b16( a  g8-.) fs-. |
    g8( d) b-. g-. |
    \osp #'(-0.5 . 0) g'4( d'-.) |
    b4( g-.) |
    g8 e16( fs  g8-.) a-. |
    d,8-. g-. \grace { c,16( } \afterGrace 15/16 c4)-\slurShapeA (\trill
      { b16 c } |
    b8-.) \osp #'(-0.5 . 0) b16( c  d8-.) e-. |
    c4-> \grace { b16( } \afterGrace 15/16 b4)-\slurShapeB (\trill { a16 b } |
    
    \barNumberCheck 9
    a8-.) \osp #'(-0.5 . 0) b16( c  d8-.) e-. |
    c4-> \grace { b16( } \afterGrace 15/16 b4)-\slurShapeB (\trill { a16 b } |
    a8) \osp #'(-2 . 0) a( a'-.) g-. |
    f8-. e-. d-. c-. |
    b8-. a( gs4-\tieShapeA ~ |
    gs8) a-. b-. c-. |
    d8( c16 d  e8-.) b-. |
    c8( b16 c  d8-.) e-. |
    
    \barNumberCheck 17
    b8-. \osp #'(-2 . 0) b( b'-.) a-. |
    g8-. fs-. e-. d-. |
    cs8-. b( as4~ |
    as8) b-. cs-. d-. |
    e8( d16 e  fs8-.) cs-. |
    d8( cs16 d  e8-.) fs-. |
    \osp #'(-0.5 . 1) cs8( fs16 cs  as8-.) fs-. |
    cs8-. as-. r4 |
    
    \barNumberCheck 25
    <g' g'>2~ |
    q8 \osp #'(-1 . 0) fs'16( e  d8-.) cs-. |
    d8( cs16 d  e8-.) cs-\slurShapeC (~ |
    cs8 b16 cs  d8-.) cs-\slurShapeE (~ |
    cs8 b16 as  b8 cs16 d |
    e8 d) cs-. b-. |
    \osp #'(-2 . 1) as8( fs'16 cs  as8-.) fs-. |
    cs8-. as-. r4 |
    
    \barNumberCheck 33
    <g' g'>2~ |
    q8 \osp #'(-1 . 0) fs'16( e  d8-.) cs-. |
    d8( b'16 g  e8-.) cs-. |
    \osp #'(0 . 1) d8( e16 fs  b,8-.) as-. |
    \osp #'(-1 . 0) b8( b'16 g  e8-.) cs-. |
    \osp #'(0 . 1) d8( e16 fs  b,8-.) as-. |
    \alternative {
      { b4-> r | }
      { b4-> r | \bar "||.|:" }
    }
  }
  \repeat volta 2 {
    \barNumberCheck 41
    b8-. \osp #'(-0.5 . 0) fs'16( e  ds8-.) cs-. |
    << { a'8( g) fs-. e-. } \\ { b2 } >> |
    << { ds4.( e8) } \\ { b2 } >> |
    << { fs'8-. g16( a  b8-.) a-. } \\ { b,2 } >> |
    g'8( fs) e-. d!-. |
    \appoggiatura { d16 } c8( b16 c  d8-.) c-. |
    b8( b'16 a  g8-.) fs-. |
    e8-. d-. cs4( |
    
    \barNumberCheck 49
    d8-.) a-. d-. e-. |
    fs8( e16 fs  g8-.) fs-. |
    e8-. \osp #'(-1 . 0) a,( d-.) e-. |
    fs8( g16 a  g8-.) fs-. |
    e8-. c'16( b  a8-.) g-. |
    f8-. e-. ds4-\slurShapeF ( |
    e8-.) b'16( a  g8-.) fs-. |
    e8-. d-. cs4( |
    
    \barNumberCheck 57
    d8-.) a'16( g  f8-.) e-. |
    d8-. c!-. b4( |
    c8-.) g'16( f  e8-.) d-. |
    c8-. b-. \osp #'(1 . 0) a4( |
    b8-.) b16( c  d8-.) e-. |
    c4-> \grace { b16( } \afterGrace 15/16 b4)-\slurShapeB (\trill { a16 b } |
    a8-.) b16( c  d8-.) e-. |
    c4-> \grace { b16( } \afterGrace 15/16 b4)-\slurShapeB (\trill { a16 b } |
    
    \barNumberCheck 65
    a8) d16( a  fs8-.) d-. |
    a8-. fs-. r4 |
    <c'' c'>2~ |
    q8 a'( d,) c'-. |
    b8( a16 b  c8-.) e,-. |
    \appoggiatura { a16 } g8( fs16 g  a8-.) fs-. |
    g8([ d)] d8.(\trill cs32 d |
    e8[ g,)] g8.(\trill fs32 g |
    
    \barNumberCheck 73
    fs8-.) d'16( a  fs8-.) d-. |
    a8-. fs-. r4 |
    <c'' c'>2~ |
    q8 a'( d,) c'-. |
    b8( a16 b  c8-.) e,-. |
    \appoggiatura { a16 } g8( fs16 g  a8-.) fs-. |
    g8( d) e-. c-. |
    c8.(\trill b32 c  d8-.) a-. |
    
    \barNumberCheck 81
    b8.(\trill a32 b  c8-.) e,-. |
    g16([ a32 g fs g a16)] \afterGrace 15/16 a4(\trill { g16 a } |
    g4) r |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    \once \override Parentheses.font-size = #5
    \parenthesize <g, g'>8 r r4 |
    R2 |
    g''8-. b16( a  g8-.) fs-. |
    g8( d) b-. g-. |
    c4. a8-. |
    b8-. g-. a( d, |
    g4-.) r8 g-. |
    a8-. fs-. g( c, |
    
    \barNumberCheck 9
    d4-.) r8 g-. |
    a8-. fs-. g( c, |
    d4-.) r |
    R2 |
    r8 d'( f-.) e-. |
    d8-. c-. b-. a-. |
    gs4( e |
    a4 d, |
    
    \barNumberCheck 17
    e4) r |
    R2 |
    r8 e'( g-.) fs-. |
    e8-. d-. cs-. b-. |
    as4( fs |
    b4 e, |
    fs4) r |
    r4 fs8-. fs,-. |
    
    \barNumberCheck 25
    r8 e''16( d  cs8-.) b-. |
    as4-\slurShapeD ( fs |
    b4 e, |
    fs4) fs( |
    g4) g( |
    e4) e'-. |
    fs,4 r |
    r4 fs8-. fs,-. |
    
    \barNumberCheck 33
    r8 e''16( d  cs8-.) b-. |
    as4( fs |
    b4 e, |
    fs4 fs,) |
    g'4( e |
    fs4 fs,) |
    \alternative {
      { \osp #'(1 . 0) b8( d16 c!  b8-.) a-. | }
      { b4-> r | }
    }
  }
  \repeat volta 2 {
    \barNumberCheck 41
    b4 r |
    R2 |
    r8 a''16( g  fs8-.) e-. |
    ds4( b) |
    e,2 |
    \osp #'(-0.5 . 0) e'4( fs-.) |
    g4 r |
    \addStaccato {
      r8 b a g |
      
      \barNumberCheck 49
      fs8 e d cs |
    }
    d4( g,) |
    a8-. fs'16( e  d8-.) cs-. |
    d4( g,) |
    a4 r |
    \addStaccato {
      \clef treble r8 c' b a |
      g8 fs e r |
      r8 b' a g |
      
      \barNumberCheck 57
      fs8 e d r |
      r8 a' g f |
      e8 d c r |
    }
    r8 g'-. fs!( d |
    g4-.) r8 g-. |
    a8-. fs-. g( c, |
    d4-.) r8 \clef bass g,-. |
    a8-. fs-. g( c, |
    
    \barNumberCheck 65
    d4-.) r |
    r4 d8-. d,-. |
    r8 a'''16( g  fs8-.) e-. |
    d4. d8-. |
    g4( c,-.) |
    d4( d,-.) |
    e'4 e |
    e4 e( |
    
    \barNumberCheck 73
    d4-.) r |
    r4 d,8-. d,-. |
    r8 a'''16( g  fs8-.) e-. |
    d4. d8 |
    g4( c,-.) |
    d4( d,-.) |
    g4 c |
    fs,4( d-.) |
    
    \barNumberCheck 81
    g4( c,-.) |
    d4 d, |
    <g g'>4 r |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s2\f |
    s8\> s4.\! |
    s2-\tweak Y-offset #1 \f |
    s8-\tweak Y-offset #1.5 \> s4.\! |
    s2\p |
    s4 \afterGrace 15/16 s4\< { s16 s\! } |
    s2\mf |
    s2 |
    
    \barNumberCheck 9
    s8 s4.\p |
    s2 |
    s8 s4\f s8\p |
    s2 |
    s8 s4-\tweak Y-offset #1 \f s8-\tweak Y-offset #1 \p |
    s2*3 |
    
    \barNumberCheck 17
    s8 s4\f s8\p |
    s2 |
    s8 s4.-\tweak Y-offset #1 \f |
    s8 s4.-\tweak Y-offset #1 \p |
    s2 |
    s4.\< s8\! |
    s2\f |
    s4.-\tweak Y-offset #-1 \> s8\! |
    
    \barNumberCheck 25
    s2\f |
    s4\> s\p |
    s2*2 |
    s2\cresc
    s2 |
    s2-\tweak Y-offset #-1.5 \f |
    s4.-\tweak Y-offset #-1 \> s8\! |
    
    \barNumberCheck 33
    s2\f |
    s4\> s\p |
    s2*2 |
    s2-\tweak Y-offset #-1.5 \f |
    s2 |
    \alternative {
      { s2 | }
      { s2 | }
    }
  }
  \repeat volta 2 {
    \barNumberCheck 41
    s2\p |
    s4.\f\> s8\! |
    s2\p |
    s2-\tweak Y-offset #1 \f |
    s4.\> s8\! |
    s2-\tweak X-offset #-1 -\tweak Y-offset #1 \p |
    s2*2 |
    
    \barNumberCheck 49
    s2*2 |
    s8 s4.\f |
    s2 |
    s4 s-\tweak Y-offset #-1 \> |
    s8 s4.\! |
    s8 s\mf s4\> |
    s8 s4.\! |
    
    \barNumberCheck 57
    s8 s\p s4\> |
    s8 s4.-\tag midi \pp \! |
    s2*4 |
    s8 s4.\f |
    s2 |
    
    \barNumberCheck 65
    s2 |
    s4.-\tweak Y-offset #-1.5 \> s8\! |
    s2\f |
    s2*5 |
    
    \barNumberCheck 73
    s2 |
    s4.-\tweak Y-offset #-1.5 \> s8\! |
    s2\f |
    s2*5 |
    
    \barNumberCheck 81
    s2*3 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4 = 138
    s2*32 |
    
    \barNumberCheck 33
    s2*5 |
    \set Score.tempoHideNote = ##t
    s8 \tempo 4 = 126 s \tempo 4 = 116 s \tempo 4 = 108 s |
    \alternative {
      { s2 | }
      { s2 | }
    }
  }
  \repeat volta 2 {
    \barNumberCheck 41
    \tempo 4 = 138
    s2*40 |
    
    \barNumberCheck 81
    s2 |
    \tag layout { s2*2 | }
    \tag midi {
      \alternative {
        {
          s8 \tempo 4 = 126 s \tempo 4 = 116 s \tempo 4 = 108 s |
          \tempo 4 = 100 s2 |
        }
        {
          s8 \tempo 4 = 120 s \tempo 4 = 108 s \tempo 4 = 96 s |
          \tempo 4 = 40 s2 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2*6 \break
  s2*7 \break
  s2*7 \break
  s2*7 \break
  s2*6 \break
  s2*7 \pageBreak
  
  % page 2
  s2*7 \break
  s2*7 \break
  s2*7 \break
  s2*7 \break
  s2*7 \break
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
