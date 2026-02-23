# Sleep - 眠りのための音楽

use_bpm 60

# ゆったりしたパッド
live_loop :pad do
  use_synth :dark_ambience
  use_synth_defaults amp: 0.3, attack: 4, sustain: 4, release: 4, cutoff: 70

  chords = (ring
    chord(:C3, :major7),
    chord(:Am3, :minor7),
    chord(:F3, :major7),
    chord(:G3, :major7)
  )

  with_fx :reverb, room: 0.9, mix: 0.6 do
    play chords.tick
  end
  sleep 8
end

# 静かなピアノのアルペジオ
live_loop :piano do
  use_synth :piano
  use_synth_defaults amp: 0.15, release: 2

  notes = (ring :C4, :E4, :G4, :B4, :A4, :E4, :C5, :G4,
                :F4, :A4, :C5, :E5, :G4, :B4, :D5, :F4)

  with_fx :reverb, room: 0.8, mix: 0.5 do
    play notes.tick
  end
  sleep 1
end

# 遠くで鳴る鈴のような音
live_loop :bell do
  use_synth :pretty_bell
  use_synth_defaults amp: 0.08, release: 3

  with_fx :reverb, room: 1, mix: 0.7 do
    play (scale :C5, :major).choose
  end
  sleep [2, 3, 4].choose
end
