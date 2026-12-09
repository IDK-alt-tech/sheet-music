\version "2.18.2"

\header {
  title = "Pulse In Motion"
  composer = "Piano Instrumental"
}

global = {
  \key c \major
  \time 4/4
  \tempo 4 = 148
}

% Right Hand: Strictly quarter (4), half (2), and whole (1) notes ONLY
pianoRight = \relative c' {
  \global
  % Intro (4 bars)
  e4 g4 d4 f4 |
  c4 e4 g2 |
  f4 a4 e4 g4 |
  d4 f4 c2 |

  % Section A - Main Driving Theme (8 bars)
  g'4 f4 e4 c4 |
  e4 g4 a4 g4 |
  f4 e4 d4 c4 |
  d4 e4 d2 |
  g4 f4 e4 c4 |
  e4 g4 a4 g4 |
  f4 e4 d4 g4 |
  c,2 r2 |

  % Section B - Melodic Hook (8 bars)
  e4 g4 f4 e4 |
  d4 c4 e2 |
  d4 g4 f4 d4 |
  e4 d4 c2 |
  e4 g4 a4 g4 |
  f4 e4 d2 |
  d4 e4 f4 g4 |
  c,2 r2 |

  % Section C - Contrasting Bridge (8 bars)
  c4 e4 g4 e4 |
  d4 f4 a4 f4 |
  e4 g4 f4 e4 |
  d4 g4 d2 |
  c4 e4 g4 e4 |
  d4 f4 a4 f4 |
  g4 f4 e4 d4 |
  g1 |

  % Section D - High-Energy Finale (8 bars)
  g4 f4 e4 c4 |
  e4 g4 a4 g4 |
  f4 e4 d4 c4 |
  d4 e4 d2 |
  g4 a4 g4 f4 |
  e4 f4 g4 a4 |
  g4 f4 e4 d4 |
  c2 r2 |

  % Outro (4 bars)
  e4 g4 d4 f4 |
  c4 e4 g2 |
  f4 e4 d4 g4 |
  c,1 |
}

% Left Hand: Strictly quarter (4), half (2), and whole (1) notes inside C-G
pianoLeft = \relative c {
  \clef bass
  \global
  % Intro (4 bars)
  c2 g'2 |
  c,2 e2 |
  f2 c2 |
  g'2 c,2 |

  % Section A (8 bars)
  \repeat unfold 2 {
    f4 c4 f4 c4 |
    c4 g'4 e4 g4 |
    g4 d4 g4 d4 |
    c4 g'4 e4 c4 |
  }

  % Section B (8 bars)
  \repeat unfold 2 {
    f4 c4 f4 c4 |
    c4 g'4 e4 g4 |
    g4 d4 g4 d4 |
    c4 g'4 c,2 |
  }

  % Section C - Bridge (8 bars)
  c2 g'2 |
  d2 f2 |
  e2 c2 |
  g'4 d4 g4 d4 |
  c2 g'2 |
  d2 f2 |
  g4 f4 e4 d4 |
  g1 |

  % Section D - Finale (8 bars)
  \repeat unfold 2 {
    f4 c4 f4 c4 |
    c4 g'4 e4 g4 |
    g4 d4 g4 d4 |
    c4 g'4 e4 c4 |
  }

  % Outro (4 bars)
  c2 f2 |
  c2 e2 |
  f4 c4 g'4 d4 |
  c1 |
}

\score {
  \new PianoStaff <<
    \new Staff = "right" { \pianoRight }
    \new Staff = "left" { \pianoLeft }
  >>
  \layout { }
  \midi { }
}
