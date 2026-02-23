# Modern R&B Groove

use_bpm 110

# モダンR&Bベースライン - タイトで跳ねるシンセベース
live_loop :bass do
  use_synth :tb303
  use_synth_defaults cutoff: 80, release: 0.2, amp: 0.7, res: 0.4, wave: 1

  # Cm - Fm - Ab - Gm モダンR&B進行
  pattern = (ring
    [:C2, 0.5], [:C3, 0.25], [nil, 0.25], [:C2, 0.25], [:Eb2, 0.25], [nil, 0.25], [:C2, 0.25],
    [:F2, 0.5], [:F3, 0.25], [nil, 0.25], [:F2, 0.25], [:Ab2, 0.25], [:F2, 0.25], [nil, 0.25],
    [:Ab2, 0.5], [:Ab2, 0.25], [:C3, 0.25], [nil, 0.25], [:Ab2, 0.25], [:Bb2, 0.25], [nil, 0.25],
    [:G2, 0.5], [:G2, 0.25], [nil, 0.25], [:Bb2, 0.25], [:G2, 0.25], [:D3, 0.25], [nil, 0.25]
  )

  n, d = pattern.tick
  if n
    play n, release: d + 0.1
  end
  sleep d
end