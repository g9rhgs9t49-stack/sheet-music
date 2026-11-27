\version "2.26.0"

\header {
  title = "Untitled"
  composer = "Composer"
}

\score {
  \relative c' {
    
  }

  \layout {}
  \midi {}
}\version "2.24.0"

\header {
  title = "ASEDA DWOM"
  arranger = "arr: Agyapong Sylvester (SLY)"
}

global = {
  \key f \major
  \time 6/8
  \tempo 4. = 85
}

sopranoVoice = {
  \global
  % Section A
  f'4. g'4 a'8 | c''4.~ c''4 bes'8 | a'4 g'8 f'4 g'8 | a'4. g'4. |
  a'4 bes'8 c''4 d''8 | c''4. a'4. | g'4 f'8 e'4 d'8 | c'2. |
  % Section B
  \repeat volta 2 {
    c''4. d''4 c''8 | c''4 bes'8 a'4. | bes'4. c''4 bes'8 | bes'4 b'8 c''4. |
    f''4 e''8 d''4 c''8 | bes'4 a'8 g'4. | a'4 bes'8 c''4 g'8 | a'2. |
  }
  % Section C
  f'4. g'4 a'8 | c''4.~ c''4 bes'8 | a'4 g'8 f'4 g'8 | a'4. g'4. |
  d''4 c''8 bes'4 a'8 | g'4. f'4 g'8 | a'4 g'8 f'4 e'8 | f'2. |
}

altoVoice = {
  \global
  % Section A
  c'4. e'4 f'8 | f'4.~ a'4 g'8 | f'4 e'8 d'4 e'8 | f'4. e'4. |
  f'4 g'8 a'4 bes'8 | a'4. f'4. | e'4 d'8 c'4 b8 | c'2. |
  % Section B
  \repeat volta 2 {
    a'4. bes'4 a'8 | f'4 g'8 a'4. | g'4. a'4 f'8 f'4 | f'8 e'4. |
    f'4 f'8 f'4 f'8 | g'4 f'8 e'4. | f'4 g'8 a'4 e'8 | f'2. |
  }
  % Section C
  c'4. e'4 f'8 | f'4.~ a'4 g'8 | f'4 e'8 d'4 e'8 | f'4. e'4. |
  f'4 g'8 f'4 f'8 | e'4. c'4 e'8 | f'4 e'8 d'4 c'8 | c'2. |
}

tenorVoice = {
  \global
  % Section A
  a4. c'4 c'8 | f4.~ f4 bes8 | c'4 c'8 bes4 c'8 | c'4. c'4. |
  c'4 bes8 a4 bes8 | c'4. c'4. | c'4 bes8 a4 g8 | a2. |
  % Section B
  \repeat volta 2 {
    a4. d'4 c'8 | c'4 bes8 a4. | bes4. c'4 d'8 | d'4 d'8 c'4. |
    a4 c'8 bes4 c'8 | d'4 c'8 c'4. | c'4 d'8 c'4 c'8 | c'2. |
  }
  % Section C
  a4. c'4 c'8 | f4.~ f4 bes8 | c'4 c'8 bes4 c'8 | c'4. c'4. |
  a4 g8 f4 c'8 | c'4. a4 c'8 | c'4 bes8 a4 g8 | a2. |
}

bassVoice = {
  \global
  % Section A
  f4. f4 f8 | f4.~ f4 | bes,8 c4 c8 d4 c8 | f4. c4. |
  f4 g8 a4 g8 | f4. c4. | c4 f8 a4 g8 | f2. |
  % Section B
  \repeat volta 2 {
    f4. bes4 | a8 f4 | g8 a4. f4. f4 | f8 f4 d8 c4. |
    d4 c8 bes,4 c8 | g,4 a,8 g,4. | f4 bes8 a4 g8 | f2. |
  }
  % Section C
  f4. f4 f8 | f4.~ f4 | bes,8 c4 c8 d4 c8 | f4. c4. |
  d4 e8 bes,4 a,8 | g,4. f,4 c8 | f4 g8 a4 g8 | f2. |
}

\score {
  \new ChoirStaff <<
    \new Staff = "sa" \with {
      instrumentName = \markup \column { "Soprano" "Alto" }
      shortInstrumentName = \markup \column { "S" "A" }
    } <<
      \new Voice = "soprano" { \voiceOne \sopranoVoice }
      \new Voice = "alto" { \voiceTwo \altoVoice }
    >>
    \new Staff = "tb" \with {
      instrumentName = \markup \column { "Tenor" "Bass" }
      shortInstrumentName = \markup \column { "T" "B" }
    } {
      \clef bass
      <<
        \new Voice = "tenor" { \voiceOne \tenorVoice }
        \new Voice = "bass" { \voiceTwo \bassVoice }
      >>
    }
  >>
  \layout {}
  \midi {}
}
