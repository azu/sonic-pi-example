# Jazz Four on the Floor

use_bpm 120

# 4回ループごとに音階を上げるシフト量
shift = 0

# ドラムパターン - 4つ打ちキック + ジャズ風ハイハット&スネア
live_loop :kick do
  sample :bd_haus, amp: 0.8
  sleep 1
end

live_loop :hihat do
  # スウィング感のあるハイハット
  sample :drum_cymbal_closed, amp: 0.5
  sleep 0.5
  sample :drum_cymbal_closed, amp: 0.3
  sleep 0.25
  sample :drum_cymbal_closed, amp: 0.4
  sleep 0.25
end

live_loop :snare do
  sleep 1
  sample :sn_dub, amp: 0.6
  sleep 0.5
  # ゴーストノート
  sample :sn_dub, amp: 0.15
  sleep 0.5
end

# ジャズ風ベースライン (ウォーキングベース)
# 4回ループごとに半音ずつスライドアップ
live_loop :bass do
  use_synth :fm
  use_synth_defaults release: 0.4, amp: 0.6, divisor: 1, depth: 1

  base_notes = (ring :C2, :E2, :G2, :A2,
                     :F2, :A2, :C3, :D2,
                     :G2, :B2, :D3, :E2,
                     :C2, :D2, :E2, :G2)

  # 16ノート = 1ループ、4ループごとにシフト
  t = tick
  shift = t / (16 * 4)

  play base_notes.look + shift, slide: 0.1
  sleep 1
end

# ジャズピアノ コンピング (コード弾き)
# 4回ループごとにコードも上昇
live_loop :piano_comp do
  use_synth :piano
  use_synth_defaults amp: 0.4, release: 0.3

  # ジャズコード進行: Cm7 - Fm7 - G7 - Cm7
  chords = (ring
    chord(:C4, :minor7),
    chord(:F4, :minor7),
    chord(:G4, :dom7),
    chord(:C4, :minor7)
  )

  t = tick
  s = t / (4 * 4)

  c = chords.look

  # シンコペーションのあるコンピング
  play c.map { |n| n + s }, amp: 0.4
  sleep 0.75
  play c.map { |n| n + s }, amp: 0.25
  sleep 0.25
  sleep 0.5
  play c.map { |n| n + s }, amp: 0.35
  sleep 0.5
end

# ジャズ風メロディ (ペンタトニック + ブルーノート)
# 4回ループごとに音域が滑るように上昇
live_loop :melody do
  use_synth :piano
  use_synth_defaults amp: 0.5

  jazz_scale = (ring :C4, :Eb4, :F4, :Gb4, :G4, :Bb4, :C5)

  # メロディのループ回数をカウント
  t = tick
  mel_shift = t / 4

  8.times do
    play jazz_scale.choose + mel_shift, release: [0.2, 0.4, 0.6].choose
    sleep [0.5, 0.25, 0.75, 1].choose
  end
end
