%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in A major"
  opus   = "K.285"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/7/74/IMSLP915049-PMLP514785-E4446_20-22-Scarlatti_-_Keyboard_Sonatas,_L.085-100.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0.3) (0 . 0.3) (0 . 0) (0 . 0)) \etc
slurShapeB = \shape #'(
                        ((0 . -0.3) (0 . 0.3) (0 . 0.3) (0 . 0.3))
                        ((0.2 . 0.2) (0.2 . 0.2) (0 . 0.2) (0 . .20))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0.5) (0 . 2) (0 . 2.5))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0.2) (0 . 0.2))
                        ((0.2 . 0) (0.2 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.2 . 0) (0.2 . 0) (0 . 0) (0 . -1.5))
                      ) \etc
slurShapeF = \shape #'(
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                        ) \etc
slurShapeG = \shape #'((0 . -2.5) (0 . 1.5) (0 . 1.5) (0 . -2)) \etc
slurShapeH = \shape #'((0 . -2.5) (0 . 1.5) (0 . 1.5) (0 . -2)) \etc

%
% Music
%

global = {
  \time 2/2
  \key a \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    e''8( cs d b  a4-.) gs-. |
    <e a>2 a'-\slurShapeA (~ |
    a8 e fs4~  fs8 d e b |
    cs8 a fs b) \appoggiatura { b8 } a2 |
    e'8( cs d b  a4-.) gs-. |
    <e a>2 e'(~ |
    e4 d2 cs4~ |
    cs4) b8(\prall a) \appoggiatura { a4 } b2 |
    
    \barNumberCheck 9
    e8( cs d b  a4-.) gs-. |
    <e a>2 a'-\slurShapeB (~ |
    a8 gs fs e  d4 cs~ |
    cs4) b8(\prall a8) \appoggiatura { a4 } b2(~ |
    b8 gs a fs  e4-.) e'-. |
    \acciaccatura { fs8 } e4-. ds-. a2(~ |
    a8 fs gs e  ds4-.) fs'-. |
    \acciaccatura { gs8 } fs4-. e-. \osp #'(0 . 0.5) b2~( |
    
    \barNumberCheck 17
    b8 gs a fs  e4-.) gs'-. |
    \acciaccatura { a8 } gs4( fs) \acciaccatura { gs8 } fs4( e) |
    \acciaccatura { fs8 } e4( ds) e4.(\trill ds16 e) |
    \appoggiatura { e4 } fs1 |
    fs8(ds e cs  b4-.) a-. |
    \osp #'(2.5 . 0) gs4( e') \osp #'(2.5 . 0) as,( cs) |
    fs8(ds e cs  b4-.) a-. |
    \osp #'(2.5 . 0) gs4( e') \osp #'(2.5 . 0) as,( cs) |
    
    \barNumberCheck 25
    fs8( ds e cs  ds b cs as |
    fs'8 ds e cs  ds b cs as) |
    \appoggiatura { as4 } b2. b'8( b, |
    b4-.) b-. b-. b-. |
    \voiceOne g'1 |
    g1 |
    a1 |
    a1 |
    
    \barNumberCheck 33
    a1 |
    \oneVoice fs8( ds e cs  b4-.) a-. |
    b8( gs a fs  e4-.) \osp #'(-0.5 . 0) e'(~ |
    e8 ds cs4~  cs8 b a4~ |
    a8 gs fs e) \afterGrace 15/16 fs2(\trill { e16 fs } |
    e2) r4 b''8( b, |
    b4-.) b-. b-. b-. |
    \voiceOne g'1 |
    
    \barNumberCheck 41
    g1 |
    a1 |
    a1 |
    a1 |
    \oneVoice fs8( ds e cs  b4-.) a-. |
    b8( gs a fs  e4-.) \osp #'(-0.5 . 0) e'(~ |
    e8 ds cs4~  cs8 b a4~ |
    a8 gs fs e) \afterGrace 15/16 fs2(\trill { e16 fs } |
    
    \barNumberCheck 49
    e8 gs b e) e2-\slurShapeD (~ |
    e8 ds cs4~  cs8 b a4~ |
    a8 gs fs e) \afterGrace 15/16 fs2(\trill { e16 fs } |
    e2) r |
  }
  \repeat volta 2 {
    b'8( gs a fs  e4-.) \osp #'(2 . 0) fs-.( |
    gs4-. a-. b-. cs-.) |
    d8( b cs a  gs4-.) a-.-\slurShapeF ( |
    b4-. cs-. d-. ds-.) |
    
    \barNumberCheck 57
    e8( cs d! b  a4-.) b-.( |
    cs4-. d-. e-. fs-.) |
    g8( e fs d  cs4-.) d-.( |
    e4-. fs-. g-. gs-.) |
    a8( e fs d  cs4-.) d-. |
    e8( cs d b  a4-.) g-. |
    \osp #'(2.5 . 0) fs4( d') \osp #'(2.5 . 0) gs,!( b) |
    e8( cs d b  a4-.) g-. |
    
    \barNumberCheck 65
    \osp #'(2.5 . 0) fs4( d') \osp #'(2.5 . 0) gs,!( b) |
    e8( cs d b  a4-.) e'-. |
    ds4( b)  \osp #'(2.5 . 0) a( ds) |
    e8( b cs a  gs4-.) e'-. |
    ds4( b) \osp #'(2.5 . 0) a( ds) |
    e8( b cs a  b gs a fs |
    b8 gs a fs  gs e fs ds) |
    \appoggiatura { ds4 } e2. \osp #'(1.5 . 0) e'8( e, |
    
    \barNumberCheck 73
    e4-.) e-. e-. e-. |
    \voiceOne c'1 |
    c1 |
    d!1 |
    d1 |
    \oneVoice b'8( gs a fs  gs4-.) a-. |
    b8( gs a fs  e4-.) d-. |
    cs8-\slurShapeG ( a cs e a2~ |
    
    \barNumberCheck 81
    a8 gs fs4~  fs8 e d4~ |
    d8 cs b a) \osp #'(-1 . 1.5) \afterGrace 15/16 b2(\trill { a16 b } |
    a2.) \osp #'(1.5 . 0) e'8( e, |
    e4-.) e-. e-. e-. |
    \voiceOne c'1 |
    c1 |
    d!1 |
    d1 |
    
    \barNumberCheck 89
    \oneVoice b'8( gs a fs  gs4-.) a-. |
    b8( gs a fs  e4-.) d-. |
    cs8-\slurShapeH ( a cs e a2~ |
    a8 gs fs4~  fs8 e d4~ |
    d8 cs b a) \osp #'(-0.5 . 0) \afterGrace 15/16 b2(\trill { a16 b } |
    a8 cs e a) a2(~ |
    a8 gs fs4~  fs8 e d4~ |
    d8 cs b a) \osp #'(-1 . 1.5) \afterGrace 15/16 b2(\trill { a16 b } |
    
    \barNumberCheck 97
    a2) r |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s1*24 |
    
    \barNumberCheck 25
    s1*4 |
    \voiceFour g''8( cs, d b  as4-.) b-. |
    g'8( cs, d b  as4-.) b-. |
    a'8( fs g e  ds4-.) e-. |
    a8( fs g e  ds4-.) e-. |
    
    \barNumberCheck 33
    a8( fs gs! e  ds4-.) e-. |
    s1*6 |
    g8( cs, d b  as4-.) b-. |
    
    \barNumberCheck 41
    g'8( cs, d b  as4-.) b-. |
    a'8( fs g e  ds4-.) e-. |
    a8( fs g e  ds4-.) e-. |
    a8( fs gs! e  ds4-.) e-. |
    s1*4 |
    
    \barNumberCheck 49
    s1*4 |
  }
  \repeat volta 2 {
    s1*4 |
    
    \barNumberCheck 57
    s1*16 |
    
    \barNumberCheck 73
    s1 |
    c8( fs, g e  ds4-.) e-. |
    c'8( fs, g e  ds4-.) e-. |
    d'8( b c a  gs!4-.) a-. |
    d8( b c a  gs4-.) a-. |
    s1*3 |
    
    \barNumberCheck 81
    s1*4 |
    c8( fs, g e  ds4-.) e-. |
    c'8( fs, g e  ds4-.) e-. |
    d'8( b c a  gs!4-.) a-. |
    d8( b c a  gs4-.) a-. |
    
    \barNumberCheck 89
    s1*8 |
    
    \barNumberCheck 97
    s1 |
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
    s1*4 |
    \voiceThree ds'2. ds4-. |
    e2( cs) |
    ds2. ds4-. |
    e2( cs) |
    
    \barNumberCheck 25
    s1*8 |
    
    \barNumberCheck 33
    s1 |
    fs2. ds4-. |
    \override Parentheses.font-size = #-3
    \parenthesize e4-. s2. |
    s1*5 |
    
    \barNumberCheck 41
    s1*4 |
    fs2. ds4-. |
    \parenthesize e4-. s2. |
    s1*2 |
    
    \barNumberCheck 49
    s1*4 |
  }
  \repeat volta 2 {
    s1*4 |
    
    \barNumberCheck 57
    s1*6 |
    d2( b) |
    s1 |
    
    \barNumberCheck 65
    d2( b) |
    s1*2 |
    gs2( b) |
    s1*4 |
    
    \barNumberCheck 73
    s1*24 |
    
    \barNumberCheck 97
    s1 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    <a cs>2. <b d>4-. |
    cs4( b cs a |
    d2 gs, |
    a4 e a,2) |
    <a' cs>2. <b d>4-. |
    \osp #'(0 . 0.5) cs4( b cs a |
    b4 gs a ds, |
    e2 e,4) r |
    
    \barNumberCheck 9
    <a' cs>2. <b d>4-. |
    cs4-\slurShapeC ( b cs a |
    d2 gs,4 a |
    e2 e,4) r |
    <e' gs>2. q4-. |
    <fs a>2. q4-. |
    <b, fs' a>1 |
    <gs' b>2. q4-. |
    
    \barNumberCheck 17
    <e b'>1 |
    a2 a' |
    a2 \osp #'(0 . 2.5) gs4( fs8 e |
    b2 b,) |
    \voiceTwo b'1 |
    b1 |
    b1 |
    b1 |
    
    \barNumberCheck 25
    \oneVoice b1_( |
    b,1 |
    b,2) r |
    R1 |
    <cs'' e>1 |
    q1 |
    <c e>1 |
    q1 |
    
    \barNumberCheck 33
    <b fs'>1 |
    \voiceTwo b1 |
    gs2. \oneVoice gs4( |
    a2 cs |
    b2 b, |
    e4 e, e'-.) r |
    R1 |
    <cs' e>1 |
    
    \barNumberCheck 41
    q1 |
    <c e>1 |
    q1 |
    <b fs'>1 |
    \voiceTwo b1 |
    gs2. \oneVoice gs4( |
    a2 cs |
    b2 b, |
    
    \barNumberCheck 49
    e2) r4 gs-\slurShapeE ( |
    a2 a, |
    b2 b,) |
    <e e'>2 r |
  }
  \repeat volta 2 {
    <e' b'>1 |
    q2 q |
    <d b'>1 |
    q2 q |
    
    \barNumberCheck 57
    <cs a'>1 |
    q2 q |
    <b g'>1 |
    q2 q |
    <a e'>1 |
    <a' \parenthesize cs>2. <a cs>4-. |
    \voiceTwo a1 |
    \oneVoice <a \parenthesize cs>2. <a cs>4-. |
    
    \barNumberCheck 65
    \voiceTwo a1 |
    \oneVoice <a cs>1 |
    <fs a>2 q |
    \voiceTwo e1 |
    \oneVoice <fs a>2 q |
    <e gs b>1 |
    e,1 |
    e2 r |
    
    \barNumberCheck 73
    R1 |
    <fs' a>1 |
    q1 |
    <f a>1 |
    q1 |
    <e gs b>1 |
    <e b'>2. gs4-. |
    a2. cs4( |
    
    \barNumberCheck 81
    d2 d, |
    e2 e, |
    a4) a'( a,-.) r |
    R1 |
    <fs' a>1 |
    q1 |
    <f a>1 |
    q1 |
    
    \barNumberCheck 89
    <e gs b>1 |
    <e b'>2. gs4-. |
    a2. \osp #'(-0.5 . 2.5) cs4( |
    d2 d, |
    e2 e, |
    a2.) \osp #'(-0.5 . 2.5) cs'4( |
    d2 d, |
    e2 e,) |
    
    \barNumberCheck 97
    <a a'>2 r |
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
    s2 s-\tweak Y-offset #0 \mf |
    s1*2 |
    s1\p |
    s2 s\mf |
    s1 |
    s2 \grace { s4\> } s2\! |
    
    \barNumberCheck 9
    s1-\tweak Y-offset #-1 \p |
    s2 s\f |
    s1*2 |
    s1-\tweak Y-offset #0 \p |
    s1*3 |
    
    \barNumberCheck 17
    s1 |
    s1-\tweak Y-offset #-2 \mf |
    s1*2 |
    s1\p |
    s1*3 |
    
    \barNumberCheck 25
    s1\cresc |
    s1 |
    s1\f |
    s1 |
    s2\> s\p |
    s1\cresc |
    s1*2 |
    
    \barNumberCheck 33
    s1-\tweak Y-offset #1 \f |
    s1*4 |
    s2. s4\p |
    s1*2 |
    
    \barNumberCheck 41
    s1\cresc
    s1*2 |
    s1-\tweak Y-offset #1 \f |
    s1*4 |
    
    \barNumberCheck 49
    s2. s4\p |
    s1*3 |
  }
  \repeat volta 2 {
    s2.\mf s4\p |
    s2.\< s4\! |
    s2.\mf s4\p |
    s2.\< s4\! |
    
    \barNumberCheck 57
    s2.\mf s4\p |
    s2.\< s4\! |
    s2.\f s4\mf |
    s2.\< s4\! |
    s2.\f s4\mf |
    s1*2 |
    s2.\> s4\p |
    
    \barNumberCheck 65
    s1 |
    s1\cresc |
    s1*3 |
    s1\f |
    s1*2 |
    
    \barNumberCheck 73
    s1 |
    s2\> s\p |
    s1\cresc |
    s1*2 |
    s1-\tweak Y-offset #1 \f |
    s1*2 |
    
    \barNumberCheck 81
    s1*2 |
    s2. s4\p |
    s1*2 |
    s1-\tweak Y-offset #-2 \cresc |
    s1*2 |
    
    \barNumberCheck 89
    s1\f |
    s1*4 |
    s2. s4-\tweak Y-offset #0.5 \p |
    s1 |
    s1\cresc |
    
    \barNumberCheck 97
    s1-\tweak Y-offset #0 \f |
  }
}
tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 2 = 116
    s1*48 |
    
    \barNumberCheck 49
    s1*2 |
    \set Score.tempoHideNote = ##t
    s4 \tempo 2 = 108 s \tempo 2 = 100 s \tempo 2 = 92 s |
    \tempo 2 = 84 s1 |
  }
  \repeat volta 2 {
    \tempo 2 = 116
    s1*4 |
    
    \barNumberCheck 57
    s1*32 |
    
    \barNumberCheck 89
    s1*7 |
    \tag layout { s1*2 | }
    \tag midi {
      \alternative {
        {
          s4 \tempo 2 = 108 s \tempo 2 = 100 s \tempo 2 = 92 s |
          
          \barNumberCheck 97
          \tempo 2 = 84 s1 |
        }
        {
          s4 \tempo 2 = 104 s \tempo 2 = 92 s \tempo 2 = 80 s |
          
          \barNumberCheck 97
          \tempo 2 = 60 s1 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1*5 \break
  s1*6 \break
  s1*6 \break
  \grace { s8 } s1*6 \break
  s1*5 \pageBreak
  
  % page 2
  s1*5 \break
  s1*6 \break
  s1*5 \break
  s1*5 \break
  s1*6 \break
  s1*6 \pageBreak
  
  % page 3
  s1*6 \break
  s1*6 \break
  s1*5 \break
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
