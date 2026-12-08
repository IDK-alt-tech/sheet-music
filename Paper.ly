\version "2.18.2"

\header {
  title = "Paper Walls"
  composer = "Original (Marino Style)"
}

global = {
  \key d \minor
  \time 4/4
  \tempo 4 = 120
}

% Progression: Bb - F - A - Dm
harmony = \chordmode {
  % Chorus 1
  bes1 | f1 | a1 | d1:m |
  bes1 | f1 | a1 | d1:m |
  % Verse 1
  bes1 | f1 | a1 | d1:m |
  bes1 | f1 | a1 | d1:m |
  % Chorus 2
  bes1 | f1 | a1 | d1:m |
  bes1 | f1 | a1 | d1:m |
  % Bridge
  bes1 | f1 | a1 | d1:m |
  bes1 | f1 | a1 | d1:m |
  % Chorus 3
  bes1 | f1 | a1 | d1:m |
  bes1 | f1 | a1 | d1:m |
}

melody = \relative c'' {
  \global
  % Chorus 1
  r8 a8 d8 e8 f8 e8 d8 c8 |
  d4 c8 a8~ a4 r8 a8 |
  cis8 e8 cis8 a8 e'8 d8 cis8 a8 |
  d4 a8 f8~ f4 r8 a8 |
  d8 e8 f8 e8 d8 c8 d8 e8 |
  f4 e8 d8 c4 r8 a8 |
  cis8 e8 cis8 a8 e'8 d8 cis8 e8 |
  d2 r2 |

  % Verse 1
  d8 r8 c8 r8 a8 a8 f8 a8 |
  c8 c8 c8 a8 f4 r8 f8 |
  a8 a8 a8 a8 g8 e8 e8 cis8 |
  d4 r4 r8 d8 f8 a8 |
  d8 d8 d8 c8 a8 a8 f8 a8 |
  c8 c8 c8 a8 f4 r8 f8 |
  a8 a8 a8 g8 e8 e8 cis8 e8 |
  d2 r2 |

  % Chorus 2
  r8 a8 d8 e8 f8 e8 d8 c8 |
  d4 c8 a8~ a4 r8 a8 |
  cis8 e8 cis8 a8 e'8 d8 cis8 a8 |
  d4 a8 f8~ f4 r8 a8 |
  d8 e8 f8 e8 d8 c8 d8 e8 |
  f4 e8 d8 c4 r8 a8 |
  cis8 e8 cis8 a8 e'8 d8 cis8 e8 |
  d2 r2 |

  % Bridge
  r8 d8 d8 d8 c8 a8 f8 a8 |
  c8 c8 c8 a8 f4 r8 f8 |
  a8 a8 a8 g8 e8 cis8 e8 a8 |
  d4 r4 r8 a8 d8 e8 |
  f8 f8 e8 d8 c8 a8 f8 a8 |
  c8 c8 a8 f8 a4 r8 a8 |
  cis8 e8 cis8 a8 e'8 d8 cis8 e8 |
  d2 r2 |

  % Chorus 3
  r8 a8 d8 e8 f8 e8 d8 c8 |
  d4 c8 a8~ a4 r8 a8 |
  cis8 e8 cis8 a8 e'8 d8 cis8 a8 |
  d4 a8 f8~ f4 r8 a8 |
  d8 e8 f8 e8 d8 c8 d8 e8 |
  f4 e8 d8 c4 r8 a8 |
  cis8 e8 cis8 a8 e'8 d8 cis8 e8 |
  d2 r2 |
}

words = \lyricmode {
  % Chorus 1
  I built these pa -- per walls to
  keep the noise out -- side my head.
  You smile and say I'm fine, you
  ne -- ver hear a word I said.
  You think that wear -- ing masks is ea -- sy,
  you ne -- ver see the cracks be -- low.
  I'll tear these pa -- per walls right
  down so you can fi -- nal -- ly know.

  % Verse 1
  Four, five, six, a -- noth -- er night, I'm
  sta -- ring at the ceil -- ing fan.
  Told my -- self to -- mor -- row I'll be
  bet -- ter than I ev -- er am.
  Ev -- ery -- bo -- dy says I'm qui -- et,
  tell -- ing me to just let go.
  If they lived a sin -- gle sec -- ond,
  they would nev -- er say it's slow.

  % Chorus 2
  I built these pa -- per walls to
  keep the noise out -- side my head.
  You smile and say I'm fine, you
  ne -- ver hear a word I said.
  You think that wear -- ing masks is ea -- sy,
  you ne -- ver see the cracks be -- low.
  I'll tear these pa -- per walls right
  down so you can fi -- nal -- ly know.

  % Bridge
  And if my voice is not e -- nough,
  let's peel the paint right off the door.
  Yeah, I'm still stan -- ding in the room,
  but I can't take it an -- y -- more.
  All those days I felt in -- vis -- i -- ble,
  I kept on smi -- ling through the ache.
  Now the clock is tick -- ing lou -- der,
  and the glass is bout to break.

  % Chorus 3
  I built these pa -- per walls to
  keep the noise out -- side my head.
  You smile and say I'm fine, you
  ne -- ver hear a word I said.
  You think that wear -- ing masks is ea -- sy,
  you ne -- ver see the cracks be -- low.
  I'll tear these pa -- per walls right
  down so you can fi -- nal -- ly know.
}

pianoLeft = \relative c {
  \clef bass
  \global
  \repeat unfold 20 {
    bes4 f' bes f |
    f,4 c' f c |
    a4 e' a e |
    d,4 a' d a |
  }
}

\score {
  <<
    \new ChordNames { \harmony }
    \new Staff {
      \new Voice = "melody" { \melody }
      \addlyrics { \words }
    }
    \new Staff { \pianoLeft }
  >>
  \layout { }
  \midi { }
}
