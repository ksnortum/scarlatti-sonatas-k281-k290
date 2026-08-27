%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"

\header { 
  title  = "Sonata in D major"
  opus   = "K.281"
  source = "https://ks15.imslp.org/files/imglnks/usimg/2/25/IMSLP914824-PMLP514076-E4444_31-33-Scarlatti_-_Keyboard_Sonatas,_L.046-063.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0) (0 . 0) (0 . 0.5) (0 . -1)) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 2) (0 . 2.3))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'((0 . 0) (0 . -0.5) (0 . -1) (0 . 0)) \etc
slurShapeF = \shape #'(
                        ((0 . 2) (0 . 0) (0 . -1) (0 . 0))
                        ((0 . 1.5) (0 . 1.5) (0 . 1.5) (0 . 1.5))
                      ) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . -1.5) (0 . -2))
                      ) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 1.5) (0 . 1.5) (0 . 1.5) (0 . 1.5))
                      ) \etc
slurShapeJ = \shape #'((0.4 . 0) (0.4 . 0) (0 . 0) (0 . 0)) \etc

tieShapeA = \shape #'((0 . 3) (0 . 3) (0.5 . 3) (0.5 . 3)) \etc

%
% Music
%

global = {
  \time 3/4
  \key d \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    d''4 a'8( fs d a |
    b8 g' cs, e a, <e' g> |
    <d fs>4) fs8( d a fs |
    g8 e' cs g e <g cs> |
    <fs d'>4) a'8( fs d a |
    b8 g' cs, e a, <e' g> |
    <d fs>4) fs8( d a fs |
    g8 e' cs g e <g cs> |
    
    \barNumberCheck 9
    <fs d'>4) a'4.( d,8) |
    \acciaccatura { e8 } d( cs) g'4.( e8) |
    e8( fs) a4.( d,8) |
    \acciaccatura { e8 } d( cs) g'4.( e8) |
    e8([ fs)] fs,-\slurShapeA ( d gs e |
    a8 fs b gs cs a |
    d4) \osp #'(0 . -0.5) gs,8( e a fs |
    b8 gs cs a d b |
    
    \barNumberCheck 17
    e4) a,8( fs b gs |
    cs8 a d b e cs |
    fs8 d gs e a) a,( |
    d8 e16 fs  e8 d cs b |
    cs8. d16 e4) a,~ |
    a4 d4.(\trill cs16 b |
    cs8. d16 e4) a,~ |
    a4 d4.(\trill cs16 b |
    
    \barNumberCheck 25
    cs4 e8) gs,( a b |
    cs4. d16 e d8 cs |
    b4 e8) gs,-\slurShapeB ( a b |
    cs4. d16 e d8 cs |
    b4) \osp #'(0 . -0.5) gs8( e a fs |
    b8 gs cs a d b |
    e4) a,8( fs b gs |
    cs8 a d b e cs |
    
    \barNumberCheck 33
    fs8 d gs e a) a,-\slurShapeC ( |
    b8 cs16 d  \stemDown cs8 b a gs |
    \stemNeutral a4) e'4.( fs8 |
    a,8 gs) d'4. d8 |
    \acciaccatura { e8 } d( cs) e4.( fs8 |
    a,8 gs) d'4. d8-\slurShapeD ( |
    cs8-.) gs'4( a b,8~ |
    b8 cs16 d  cs8 b a b |
    
    \barNumberCheck 41
    cs8-.) gs'4( a b,8~ |
    b8 cs16 d  cs8 b a b |
    \alternative {
      { a4) r r | }
      { a2.-\tieShapeA ^\repeatTie | }
    }
  }
  \repeat volta 2 {
    \bar "||.|:"
    a4 cs8( a d b |
    e8 cs fs d g e |
    a4) \osp #'(0 . -0.5) ds,8( b e cs |
    fs8 ds fs e a fs |
    
    \barNumberCheck 49
    b8 g e) b( c c' |
    b8 fs ds) b( e a |
    b8 fs ds) b-\slurShapeE ( c c' |
    b8 fs ds) \osp #'(0 . 1) b( e a |
    << 
      { 
        \voiceOne gs2~ gs8) a-\slurShapeF (^\f |
        b2.~ |
        b8) \osp #'(0 . 1) b(^\mf a fs! g! e |
        fs2.~ |
        
        \barNumberCheck 57
        fs8) \osp #'(0 . -2) d( g fs e d |
      } 
      \new Voice {
        \voiceFour g8( d! b e f4~ |
        f8) d-\slurShapeG ( e c d b |
        c2.~ |
        c8) \osp #'(0 . 0.5) c( d b c a |
        
        \barNumberCheck 57
        b4) r r |
      } 
    >>
    \oneVoice e8 c d b c a |
    b4) d( g,~ |
    g4) c4.-\slurShapeH (\trill \stemDown b16 a |
    b8. c16 d4) \stemNeutral g,4~ |
    g4 c4.(\trill \stemDown b16 a |
    b4 \stemNeutral d8) fs,( g a |
    b4. c16 d c8 b |
    
    \barNumberCheck 65
    a4 d8) fs,-\slurShapeI ( g a |
    << 
      { 
        b4. cs!16 d \voiceOne e4->~ |
        e8) \osp $'(1.5 . 0) e_( d cs \voiceFour b[ a] |
        b4) s4 \voiceOne b'4-> |
        s4 \oneVoice a4.( d,8) |
      } 
      \new Voice {
        s2 \voiceFour a8( g |
        fs4) s \voiceOne a'->~ |
        a8 \osp #'(2 . 0) a_( g fs \voiceFour e[ d] |
        cs8 b16 a) s2 |
      } 
    >>
    \acciaccatura { e'8 } d( cs) g'4. g8 |
    \acciaccatura { a8 } g( fs) a4.( d,8) |
    \acciaccatura { e8 } d( cs) g'4. g8( |
    
    \barNumberCheck 73
    fs8) cs'4( d e,8~ |
    e8 fs16 g  fs8 e d cs |
    d4) a'4.( d,8) |
    \acciaccatura { e8 } d( cs) g'4. g8 |
    \acciaccatura { a8 } g( fs) a4.( d,8) |
    \acciaccatura { e8 } d( cs) g4. g8( |
    fs8-.) \osp #'(0 . 2.5) cs'4( d e,8~ |
    e8 fs16 g  fs8 e d e |
    
    \barNumberCheck 81
    fs8-.) \osp #'(0 . 2) cs'4( d e,8~ |
    e8 fs16 g  fs8 e d cs |
    d2.) |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    <d, d'>2.~ |
    q2. |
    q2.~ |
    q2. |
    q2.~ |
    q2. |
    q2.~ |
    q2. |
    
    \barNumberCheck 9
    q4 fs''8( d g e |
    a4) b,8( g cs a |
    d4) fs8( d g e |
    a4) b,8( g cs a |
    d4) d-.( d-. |
    \addStaccato {
      cs4 cs cs |
      b4) e( e |
      d4 d d |
      
      \barNumberCheck 17
      cs4) fs( fs |
      e4 e e |
    }
    d4-.) \osp #'(0 . 2.5) d( cs |
    b4 gs e |
    a,4) a''8( e fs cs |
    d8 a b fs gs e |
    a4) a'8( e fs cs |
    d8 a b fs gs e |
    
    \barNumberCheck 25
    a4) e'8( b cs gs |
    a8 e fs cs d a |
    e'4) e'8( b cs gs |
    a8 e fs cs d a |
    e'4) e'-.( e-. |
    \addStaccato {
      d4 d d |
      cs4) fs( fs |
      e4 e e |
    }
    
    \barNumberCheck 33
    d4-.) d( cs |
    d4 e e, |
    a4) cs8( a d b |
    e4) fs,8( d gs e |
    a4) cs8( a d b |
    e4) fs,8( d gs e |
    <a cs>4) <b d>( <cs e> |
    d4 e e, |
    
    \barNumberCheck 41
    <a cs>4) <b d>( <cs e> |
    d4 e e, |
    \alternative {
      { a8) b( a g! fs e) | }
      { a2.\repeatTie | }
    }
  }
  \repeat volta 2 {
    a,4 \clef treble a''-.( a-. |
    \addStaccato {
      g4 g g |
      fs4) b_( b |
      a4 a a |
    }
    
    \barNumberCheck 49
    g4-.) g( a |
    <b, b'>4) q <c a'>( |
    <b b'>4) q <a a'>( |
    <b b'>4) q <c a'>_( |
    \clef bass <b d>4) q q_( |
    <gs d'>4) q q_( |
    << 
      { 
        <a c>4) s2 |
        \voiceTwo \osp #'(0 . -1) d,4( e fs |
      } 
      \new Voice {
        s4 <b d>( <c e> |
        \voiceThree d2.) |
      } 
    >>
    
    \barNumberCheck 57
    \oneVoice <g, b>4 <a c> <b d> |
    <c e> fs d |
    g,4) g'8( d e b |
    c8 g a e fs d |
    g4) g'8( d e b |
    c8 g a e fs d |
    g4) \osp #'(0 . -0.5) d'8( a b fs |
    g8 d e b c g |
    
    \barNumberCheck 65
    d'4) d'8( a b fs |
    g8 d e b cs! a |
    d4)-\slurShapeJ ( e fs |
    g4 a b |
    a4) fs'8( d g e |
    a4) b,8( g cs a |
    d4) fs,8( d g e |
    a4) b,8( g cs a |
    
    \barNumberCheck 73
    <d fs>4) <e g>( <fs a> |
    g4 a a, |
    d4) fs'8( d g e |
    a4) b,8( g cs a |
    d4) fs,8( d g e |
    a4) b,8( g cs a |
    <d fs>4) <e g>( <fs a> |
    g4 a a, |
    
    \barNumberCheck 81
    <d fs>4) <e g>( <fs a> |
    g4 a) a,( |
    <d, d'>2.) |
  }
}

dynamics = {
  \override TextScript.Y-offset = #-0.5
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s2.\mf |
    s2.*3 |
    s4 s2\p |
    s2.*3 |
    
    \barNumberCheck 9
    s4 s2\mf |
    s2. |
    s4 s2\p |
    s2. |
    s4 s2-\tweak Y-offset #-1 \cresc |
    s2. |
    s4-\tweak Y-offset #-1.5 \mf s2\p\cresc |
    s2. |
    
    \barNumberCheck 17
    s4-\tweak Y-offset #-1 \mf s2\p\cresc |
    s2. |
    s2.\mf |
    s2.*3 |
    s4\> s2\p |
    s2. |
    
    \barNumberCheck 25
    s2.*2 |
    s4 s2\mf |
    s2. |
    s4 s2\p\cresc |
    s2. |
    s4\mf s2\p\cresc |
    s2. |
    
    \barNumberCheck 33
    s2.\mf |
    s2.*3 |
    s4 s2\p |
    s2. |
    s8 s\mf s2 |
    s2. |
    
    \barNumberCheck 41
    s8 s\p s2 |
    s2. |
    \alternative {
      { s2. | }
      { s2. | }
    }
  }
  \repeat volta 2 {
    s4\mf s2\p\cresc |
    s2. |
    s4\mf s2\p\cresc |
    s2. |
    
    \barNumberCheck 49
    s2\mf\> s4\mf |
    s2\> s4\mf |
    s2\> s4\mf |
    s2\> s4\mf |
    s8 s\p s2 |
    s8 s\p s2 |
    s2. |
    s8 s-\tweak Y-offset #-2 \p s2 |
    
    \barNumberCheck 57
    s2.*2 |
    s4 s2\mf |
    s2. |
    s4\> s2\p |
    s2. |
    s4 s2\p |
    s2. |
    
    \barNumberCheck 65
    s4 s2\pp |
    s2 s4\p |
    s8 s\cresc s2 |
    s2. |
    s4 s2-\tweak Y-offset #0.5 \f |
    s2. |
    s4 s2\p |
    s2. |
    
    \barNumberCheck 73
    s8 s\mf s2 |
    s2.*3 |
    s4 s2\p |
    s2. |
    s8 s\mf s2 |
    s2. |
    
    \barNumberCheck 81
    s8 s\p s2 |
    s4 s2^\rall |
    s2. |
  }
}

pedal = {
  \repeat volta 2 {
    s2.\sd |
    s2.\su |
    s2.\sd |
    s2.\su |
    s2.\sd |
    s2.\su |
    s2.\sd |
    s2.\su |
    
    \barNumberCheck 9
    s4\sd s2\su |
    s2.*3 |
    s4 s2\sd |
    s2.\su |
    s4 s2\sd |
    s2.\su |
    
    \barNumberCheck 17
    s4 s2\sd |
    s2.\su |
    s2.*6 |
    
    \barNumberCheck 25
    s2.*4 |
    s4 s2\sd |
    s2.\su |
    s4 s2\sd |
    s2.\su |
    
    \barNumberCheck 33
    s2.*8 |
    
    \barNumberCheck 41
    s2.*2 |
    \alternative {
      { s2. | }
      { s2. | }
    }
  }
  \repeat volta 2 {
    s4 s2\sd |
    s2.\su |
    s4 s2\sd |
    s2.\su |
    
    \barNumberCheck 49
    s2. |
    s4\sd s2\su |
    s4\sd s2\su |
    s4\sd s2\su |
    s2.*4 |
    
    \barNumberCheck 57
    s2.*24 |
    
    \barNumberCheck 81
    s2.*3 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Andante" 4 = 126
    s2.*40 |
    
    \barNumberCheck 41
    s2. |
    \set Score.tempoHideNote = ##t
    \tempo 4 = 116 s4 \tempo 4 = 108 s \tempo 4 = 100 s |
    \alternative {
      { s2. | }
      { s2. | }
    }
  }
  \repeat volta 2 {
    \tempo 4 = 126
    s2.*4 |
    
    \barNumberCheck 49
    s2.*32 |
    
    \barNumberCheck 81
    s2. |
    \tag layout { s2.*2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4 = 116 s4 \tempo 4 = 108 s \tempo 4 = 100 s |
          s2. |
        }
        {
          \tempo 4 = 112 s4 \tempo 4 = 100 s \tempo 4 = 88 s |
          s2. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2.*6 \break
  s2.*6 \break
  s2.*6 \break
  s2.*5 \break
  s2.*5 \pageBreak
  
  % page 2
  s2.*5 \break
  s2.*5 \break
  s2.*6 \break
  s2.*5 \break
  s2.*5 \pageBreak
  
  % page 3
  s2.*6 \break
  s2.*6 \break
  s2.*5 \break
  \grace { s8 } s2.*6 \break
  \grace { s8 } 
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
    \new Dynamics \pedal
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

% Can't use articluate.ly because of the grace note bug
% \include "articulate.ly"

\score {
  \keepWithTag midi
  \unfoldRepeats <<
    \new Staff = "upper" << \rightHand \dynamics \pedal \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \pedal \tempi >>
  >>
  \midi {}
}
