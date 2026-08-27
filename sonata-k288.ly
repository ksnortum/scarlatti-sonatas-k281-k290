%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26"
\include "globals.ily"
\include "initial-clef-engraver.ily"

\header { 
  title  = "Sonata in D major"
  opus   = "K.288"
  source = "https://ks15.imslp.org/files/imglnks/usimg/2/2a/IMSLP914424-PMLP297352-E4444_34-36-Scarlatti_-_Keyboard_Sonatas,_L.046-063.pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((-0.2 . 0.1) (-0.5 . 0) (-0.5 . 0) (-1 . -0.5)) \etc
slurShapeB = \shape #'((0 . 0) (0 . -1) (0 . -0.5) (0 . 0)) \etc
slurShapeC = \shape #'((0 . 0) (0 . 0) (0 . 0) (-0.3 . 0)) \etc
slurShapeD = \shape #'((0 . -0.6) (0 . -0.7) (0 . -0.5) (0 . 0)) \etc
slurShapeE = \shape #'((0 . 0) (0 . -1) (0 . -0.5) (0 . 0)) \etc
slurShapeF = \shape #'((0 . 0) (0 . 0) (0 . 0) (0 . -0.2)) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0.2))
                        ((0 . 0.2) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeI = \shape #'((0 . 0) (0 . 0) (0 . 0) (-0.2 . 0)) \etc
slurShapeJ = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . -1.5) (0.5 . -1.2) (0.5 . -0.2) (0 . 0))
                      ) \etc
slurShapeK = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.3 . 0) (0.3 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeL = \shape #'((0 . 0) (0 . -0.5) (1 . 1) (3 . -3)) \etc

%
% Music
%

global = {
  \time 3/8
  \key d \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    a''8-. \osp #'(-0.5 . 0) fs16( g a g |
    fs8-.) \osp #'(-0.5 . 0) d16( e fs e |
    d8-.) cs-. d-. |
    b8( e-.) cs-. |
    d8-. e-. fs-. |
    b,8( e-.) cs-. |
    d8-. e-. <d fs>-. |
    \osp #'(-0.5 . 0) <cs e>4( <d fs>8-.) |
    
    \barNumberCheck 9
    \osp #'(-0.5 . 0) <cs e>4( <d fs>8-.) |
    <e g>8-. <d fs>4( |
    <cs e>16 a' e cs a8-.) |
    \osp #'(-0.5 . 0) <cs e>4( <d fs>8-.) |
    \osp #'(-0.5 . 0) <cs e>4( <d fs>8-.) |
    <e g>8-. \grace { e16-\slurShapeA ( } \afterGrace 15/16
      <cs e)>4)-\slurShapeB (\trill { d32 e } |
    d4.) |
    a'8-.^\aTempo fs16( g a g |
    
    \barNumberCheck 17
    fs8-.) d16-\slurShapeC ( e fs e |
    <d) d'>4.^( |
    <\parenthesize cs cs'>8-.) \osp #'(-0.5 . 0) a'16( b cs b |
    a8-.) fs16( gs a gs |
    fs8-.) d16_( e fs e |
    % upper voice under lower
    \voiceFour d8-.) e( fs) |
    b,4. |
    \oneVoice \osp #'(-0.5 . 0) <gs' b>4( <a cs>8-.) |
    
    \barNumberCheck 25
    \osp #'(-0.5 . 0) <gs b>4( <a cs>8-.) |
    <b d>8-. <a cs>4 |
    b16( gs e b e8-.) |
    \voiceOne e4.~ |
    e4. |
    \oneVoice <b d>8-. \grace { b16-\slurShapeD ^( } \afterGrace 15/16
      <gs b)>4(\trill { a32 b } |
    a4.) |
  }
  \repeat volta 2 {
    e'8-.^\aTempo cs16( ds e ds |
    
    \barNumberCheck 33
    e8-.) fs-. g!-. |
    e8-. b16( cs d cs |
    d8-.) e-. fs-. |
    \osp #'(-0.5 . 0) <fs a>4( <g b>8-.) |
    \osp #'(-0.5 . 0) <e g>4( <fs a>8-.) |
    \osp #'(-0.5 . 0) <d fs>4( <e g>8-.) |
    \voiceOne e8( a-.) fs-. |
    \oneVoice \osp #'(-0.5 . 0) <cs e>4( <d fs>8-.) |
    
    \barNumberCheck 41
    \osp #'(-0.5 . 0) <cs e>4( <d fs>8-.) |
    <e g>8-. <d fs>4( |
    <cs e>16 a' e cs a8-.) |
    \voiceOne a'4.~ |
    a4. |
    \oneVoice <e g>8-. \grace { e16( } \afterGrace 15/16
      <cs e)>4-\slurShapeE (\trill { d32 e } |
    d4.) |
    fs8-.^\aTempo \osp #'(-1 . 0) d16( e fs e |
    
    \barNumberCheck 49
    d8-.) \osp #'(-0.5 . 0) b16( cs d cs |
    b8-.) cs16-\slurShapeF ( d e fs |
    g4.~ |
    g8) \osp #'(-0.5 . 0) fs16( e d cs |
    d8-.) e-. fs->-\slurShapeG (~ |
    fs8 e16 d cs b |
    as16 b cs d cs8-.) |
    \voiceOne fs4.~ |
    
    \barNumberCheck 57
    fs4. |
    \oneVoice <cs e>8-. \grace { cs16-\slurShapeI ^( } \afterGrace 15/16
      <as cs)>4(\trill { b32 cs } |
    <b d>8-.) e-. fs-. |
    \voiceOne g8-. a4~ |
    a8 <e g>4~ |
    \oneVoice <c g'>8-. fs16( e ds e |
    fs16 b fs ds b8-.) |
    \osp #'(-0.5 . 0) <ds fs>4( <e g>8-.) |
    
    \barNumberCheck 65
    \osp #'(-0.5 . 0) <ds fs>4( <e g>8-.) |
    <fs a>8-. <e g>4( |
    <ds fs>16 b' fs ds b8-.) |
    \voiceOne b'4.~ |
    b4. |
    \oneVoice <fs a>8-. \grace { fs16^( } \osp #'(-2.5 . 0) \afterGrace 15/16
      <ds fs)>4(\trill { e32 fs } |
    \voiceOne g8 a b |
    fs4. |
    
    \barNumberCheck 73
    gs4 a8-.) |
    \oneVoice \osp #'(-0.5 . 0) <cs, e>4( <d fs>8-.) |
    \osp #'(-1 . 0) <b d>4( <cs e>8-.) |
    \osp #'(-1 . 0) <a cs>4( <b d>8-.) |
    <gs b>16( e' b gs e8-.) |
    \voiceOne e'4.~ |
    e4. |
    \oneVoice <d fs>8-. <cs e>-. <b d>-. |
    
    \barNumberCheck 81
    \voiceOne g'!8-. g4( |
    fs8 g a~ |
    \oneVoice <b, a'>8 g'16 fs e d |
    cs16 a cs e a8-.) |
    \osp #'(-0.5 . 0) <cs, e>4( <d fs>8-.) |
    \osp #'(-0.5 . 0) <cs e>4( <d fs>8-.) |
    <e g>8-. <d fs>4( |
    <cs e>16 a' e cs a8-.) |
    
    \barNumberCheck 89
    \voiceOne a'4.~ |
    a4. |
    \oneVoice <e g>8-. \grace { e16( } \osp #'(-3 . 0) \afterGrace 15/16
      <cs e)>4)(\trill { d32 e } |
    \voiceOne d8-.) a'4~ |
    a8 g4(~ |
    g8 fs16 e d cs |
    b8-.) cs4( |
    d8) c4~ |
    
    \barNumberCheck 97
    c8 b4~ |
    b8 a16-\slurShapeL ( g fs e) |
    d'4.~ |
    d8 s4 |
    \oneVoice \osp #'(-0.5 . 0) <cs e>4( <d fs>8-.) |
    \osp #'(-0.5 . 0) <cs e>4( <d fs>8-.) |
    <e g>8-. <d fs>4( |
    <cs e>16 a' e cs a8-.) |
    
    \barNumberCheck 105
    \voiceOne a'4.~ |
    a4. |
    <g b>8( <fs a>) <e g>-. |
    \oneVoice fs16( e d cs b a |
    g16 fs e d e cs |
    d4.->)-\tag layout \prallprall -\tag midi \prall |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s4.*16 |
    
    \barNumberCheck 17
    s4.*5 |
    % lower voice over upper
    \voiceOne b''8-. \osp #'(-0.5 . 0) a4->(~ |
    a8 gs16 fs e8-.) |
    s4. |
    
    \barNumberCheck 25
    s4.*3 |
    \voiceFour \osp #'(1 . 0) <gs, b>4( <a cs>8-.) |
    \osp #'(1 . 0) <gs b>4( <a cs>8-.) |
    s4.*2 |
  }
  \repeat volta 2 {
    s4. |
    
    \barNumberCheck 33
    s4.*6 |
    cs4 d8-. |
    s4. |
    
    \barNumberCheck 41
    s4.*3 |
    \osp #'(0.5 . 0) <cs e>4( <d fs>8-.) |
    \osp #'(0.5 . 0) <cs e>4( <d fs>8-.) |
    s4.*3 |
    
    \barNumberCheck 49
    s4.*7 |
    \osp #'(1 . 0) <as cs>4( <b d>8-.) |
    
    \barNumberCheck 57
    \osp #'(1 . 0) <as cs>4( <b d>8-.) |
    s4.*2 |
    e8 fs-\slurShapeJ ( e |
    ds8-.) r b( |
    \hideNoteHead c8) s4 |
    s4.*2 |
    
    \barNumberCheck 65
    s4.*3 |
    <ds fs>4( <e g>8-.) |
    <ds fs>4( <e g>8-.) |
    s8 \hideNoteHead ds4( |
    e4.~ |
    e8 d!4~ |
    
    \barNumberCheck 73
    d4 cs8-.) |
    s4.*4 |
    \osp #'(1 . 0) <gs b>4( <a cs>8-.) |
    \osp #'(1 . 0) <gs b>4( <a cs>8-.) |
    s4. |
    
    \barNumberCheck 81
    cs8-. d( e) |
    a,4.( |
    \hideNoteHead b8) s4 |
    s4.*5 |
    
    \barNumberCheck 89
    <cs e>4( <d fs>8-.) |
    <cs e>4( <d fs>8-.) |
    s4. |
    d8-. c( a |
    b4 cs!8 |
    a4. |
    g4) e8( |
    fs4 a8 |
    
    \barNumberCheck 97
    d,8. fs16 e d |
    cs4. |
    \addStaccato {
      <d fs>8) <e g> <fs a> |
      <g b>8 <a cs> <b d> |
    }
    s4.*4 |
    
    \barNumberCheck 105
    \osp #'(0.5 . 0) <cs e>4( <d fs>8-.) |
    \osp #'(0.5 . 0) <cs e>4( <d fs>8-.) |
    d4 cs8-. |
    s4.*3 |
  }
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
  \clef treble % initial bass clef, see initial-clef-engraver.ily
  \repeat volta 2 {
    d'4. |
    d4. |
    d8-. e-. fs-. |
    g8( e-.) a-. |
    fs8-. e-. d-. |
    g8( e-.) a-. |
    fs8-. e-. d-. |
    a'16( g fs e d8-.) |
    
    \barNumberCheck 9
    a'16( g fs e d8-.) |
    cs8-. d16( e fs g |
    a4.) |
    a16( g fs e d8-.) |
    \clef bass a16( g fs e d8-.) |
    g8-. a( a,) |
    d,4.-> |
    \clef treble d''4. |
    
    \barNumberCheck 17
    d4. |
    e8( fs gs |
    a4 gs8 |
    fs4 e8 |
    d4 cs8 |
    b8-.) cs( d |
    e4.) |
    e'16( d cs b a8-.) |
    
    \barNumberCheck 25
    e'16( d cs b a8-.) |
    gs8-. a16( b cs d |
    e8-.) r r |
    \clef bass e,16( d cs b a8-.) |
    e16( d cs b a8-.) |
    d8-. e( e,) |
    a4.-> \clef treble |
  }
  \repeat volta 2 {
    a''4.( |
    
    \barNumberCheck 33
    g!8-.) fs-. e-. |
    g4.( |
    fs8-.) e-. d-. |
    d'16( cs b a g8-.) |
    cs16( b a g fs8-.) |
    b16( a g fs e8-.) |
    a4. |
    a16( g fs e d8-.) |
    
    \barNumberCheck 41
    a'16( g fs e d8-.) |
    cs8-. d16( e fs g |
    a4.) |
    a16( g fs e d8-.) |
    \clef bass a16( g fs e d8-.) |
    g8-. a( a,) |
    d,4.-> |
    \clef treble d'''4-. \osp #'(-1 . 0) cs8( |
    
    \barNumberCheck 49
    b4-.) \osp #'(1 . 0) a8( |
    g4-.) fs8( |
    e8-.) \osp #'(1 . 0) e'16( d cs b |
    as4.) |
    b8-. cs-. d-\slurShapeH ( |
    <e, g>8-.) fs-. g-. |
    fs4. |
    fs16( e d cs b8-.) |
    
    \barNumberCheck 57
    \clef bass fs16( e d cs b8-.) |
    e8-. fs16( e d cs |
    b8-.) cs-. d-. |
    e8-. a( fs |
    b8-.) e16( d c b |
    a8-.) b( c |
    b4.) |
    \clef treble b'16( a g fs e8-.) |
    
    \barNumberCheck 65
    b'16( a g fs e8-.) |
    ds8-. e16_( fs g a |
    b4.) |
    b16( a g fs e8-.) |
    \clef bass b16( a g fs e8-.) |
    a8-. b( b, |
    e8 fs g |
    a8 b16 a g fs |
    
    \barNumberCheck 73
    e16 d cs b a8-.) |
    \clef treble a''16( gs fs e d8-.) |
    gs16( fs e d cs8-.) |
    fs16( e d cs b8-.) |
    e4. |
    e16( d cs b a8-.) |
    \clef bass e16( d cs b a8-.) |
    d8-. e-. e,-. |
    
    \barNumberCheck 81
    a8-. b-\slurShapeK ( cs |
    d8 e fs |
    g8 a b |
    a4.) |
    \clef treble a'16( g fs e d8-.) |
    a'16( g fs e d8-.) |
    cs8-. d16( e fs g |
    a4.) |
    
    \barNumberCheck 89
    a16( g fs e d8-.) |
    \clef bass a16( g fs e d8-.) |
    g8-. a( a,) |
    <d, d'>4.~ |
    q4.~ |
    q4.~ |
    q4.~ |
    q4.~ |
    
    \barNumberCheck 97
    q4.~ |
    q4.~ |
    q4.~ |
    q4. |
    \clef treble a'''16( g fs e d8-.) |
    a'16( g fs e d8-.) |
    cs8-. d16( e fs g |
    a4.) |
    
    \barNumberCheck 105
    a16( g fs e d8-.) |
    \clef bass a16( g fs e d8-.) |
    g8( a) a,-. |
    d8( e fs |
    g8 a) a,-. |
    d,4.-> |
  }
}

dynamics = {
  \override TextScript.Y-offset = #-0.5
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4.\f |
    s4. |
    s8 s4\p |
    \tag layout { s4.\sf } \tag midi { s8\f s4\p } |
    s4. |
    \tag layout { s4.\sf } \tag midi { s8\f s4\p } |
    s4. |
    s4.\f |
    
    \barNumberCheck 9
    s4.*3 |
    s4.\p |
    s4. |
    s8\f \grace { s16^\sostenuto } s4 |
    s4. |
    s4.\mf |
    
    \barNumberCheck 17
    s4. |
    s4\f\> s8\! |
    s4.\p |
    s4.*2 |
    s8 s4\f |
    s4. |
    s4.\p |
    
    \barNumberCheck 25
    s4.*3 |
    s4.-\tweak X-offset #-1 -\tweak Y-offset #-1  \f |
    s4. |
    s8 \grace { s16^\sostenuto } s4 |
    s4. |
  }
  \repeat volta 2 {
    s8\f s4\p |
    
    \barNumberCheck 33
    s4. |
    s8\f s4\p |
    s4. |
    \tag layout { s4.\sf } \tag midi { s8\f s4\p } |
    \tag layout { s4.-\tweak Y-offset #0.5 \sf } \tag midi { s8\f s4\p } |
    \tag layout { s4.\sf } \tag midi { s8\f s4\p } |
    s4.\f |
    s4. |
    
    \barNumberCheck 41
    s4.*3 |
    s4.\p |
    s4. |
    s8\f \grace { s16^\sostenuto } s4 |
    s4. |
    s8\f s4\p |
    
    \barNumberCheck 49
    s4. |
    s8 s8.\< s16\! |
    s4.\f\> |
    s8 s4\p\< |
    s8\! s4\p |
    s4.*2 |
    s4.-\tweak Y-offset #-2 \f |
    
    \barNumberCheck 57
    s4.*2 |
    s8 s4\p |
    s8 s4\f |
    s4.*3 |
    s4.\p |
    
    \barNumberCheck 65
    s4.*3 |
    s4.\f |
    s4.*4 |
    
    \barNumberCheck 73
    s4. |
    s4.\p |
    s4.*3 |
    s4.\f |
    s4.*2 |
    
    \barNumberCheck 81
    s4.*8 |
    
    \barNumberCheck 89
    s4.*7 |
    s8 s4\mf |
    
    \barNumberCheck 97
    s4.*2 |
    s4.-\tweak Y-offset #-0.5 \dim |
    s4.\p |
    s4.*4 |
    
    \barNumberCheck 105
    s4.\f |
    s4.*5 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 92
    s4.*8 |
    
    \barNumberCheck 9
    s4.*5 |
    \set Score.tempoHideNote = ##t
    s8 \tempo 4. = 84 s \tempo 4. = 76 s |
    \tempo 4. = 69 s4. |
    \tempo 4. = 92
    s4. |
    
    \barNumberCheck 17
    s4.*8 |
    
    \barNumberCheck 25
    s4.*5 |
    \tempo 4. = 84 s8 \tempo 4. = 76 s \tempo 4. = 69 s |
    \tempo 4. = 63 s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 92
    s4. |
    
    \barNumberCheck 33
    s4.*8 |
    
    \barNumberCheck 41
    s4.*5 |
    s8 \tempo 4. = 84 s \tempo 4. = 76 s |
    \tempo 4. = 69 s4. |
    \tempo 4. = 92
    s4. |
    
    \barNumberCheck 49
    s4.*56 |
    
    \barNumberCheck 105
    s4.*4 |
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
  s4.*8 \break
  s4.*8 \break
  s4.*8 \break
  s4.*7 \break
  s4.*7 \pageBreak
  
  % page 2
  s4.*7 \break
  s4.*8 \break
  s4.*7 \break
  s4.*7 \break
  s4.*7 \pageBreak
  
  % page 3
  s4.*7 \break
  s4.*7 \break
  s4.*8 \break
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
    \new Staff = "lower" \with { \clef bass } \leftHand
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {
    \context {
      \Staff
      \consists #initial-clef-change-engraver
    }  
  }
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
