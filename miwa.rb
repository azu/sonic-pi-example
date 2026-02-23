# miwa風 アコースティックポップ
# 構成: Aメロ(8小節) → Bメロ(8小節) → サビ(8小節) のループ

use_bpm 145

# セクション管理: 0=Aメロ, 1=Bメロ, 2=サビ
set :section, 0

live_loop :conductor do
  # 各セクション8小節 (8 * 2拍 = 16拍)
  s = get[:section]
  set :section, (s + 1) % 3
  sleep 16
end

with_fx :compressor, threshold: 0.3, slope_above: 0.5, relax_time: 0.1 do
  with_fx :lpf, cutoff: 110 do

    # ---- ギター ----
    live_loop :guitar do
      use_synth :pluck
      s = get[:section]

      if s == 0
        # Aメロ: C - G - Am - F
        use_synth_defaults amp: 0.5, release: 0.8, coef: 0.08
        chords = (ring chord(:C4, :major), chord(:G3, :major),
                       chord(:A3, :minor), chord(:F3, :major))
      elsif s == 1
        # Bメロ: Am - F - C - G (少し抑えめ)
        use_synth_defaults amp: 0.4, release: 0.7, coef: 0.08
        chords = (ring chord(:A3, :minor), chord(:F3, :major),
                       chord(:C4, :major), chord(:G3, :major))
      else
        # サビ: F - G - C - Am → F - G - Am - C (開放感)
        use_synth_defaults amp: 0.6, release: 0.9, coef: 0.08
        chords = (ring chord(:F3, :major), chord(:G3, :major),
                       chord(:C4, :major), chord(:A3, :minor),
                       chord(:F3, :major), chord(:G3, :major),
                       chord(:A3, :minor), chord(:C4, :major))
      end

      c = chords.tick

      play c
      use_synth :blade
      play c, amp: (s == 2 ? 0.15 : 0.1), release: 0.6, vibrato_rate: 0

      sleep 0.5
      use_synth :pluck
      play c, amp: 0.45
      sleep 0.5
      play c, amp: 0.35
      sleep 0.25
      play c, amp: 0.5
      sleep 0.5
      play c, amp: 0.35
      sleep 0.25
    end

    # ---- アルペジオ ----
    live_loop :arpeggio do
      use_synth :pluck
      s = get[:section]

      if s == 0
        use_synth_defaults amp: 0.3, release: 1.0, coef: 0.06, sustain: 0.2
        arps = (ring [:C4, :E4, :G4, :E4], [:G3, :B3, :D4, :B3],
                     [:A3, :C4, :E4, :C4], [:F3, :A3, :C4, :A3])
      elsif s == 1
        # Bメロ: 音数減らして空間を作る
        use_synth_defaults amp: 0.25, release: 1.2, coef: 0.06, sustain: 0.3
        arps = (ring [:A3, :C4, :E4, :C4], [:F3, :A3, :C4, :A3],
                     [:C4, :E4, :G4, :E4], [:G3, :B3, :D4, :B3])
      else
        # サビ: オクターブ上げて華やかに
        use_synth_defaults amp: 0.35, release: 1.0, coef: 0.06, sustain: 0.2
        arps = (ring [:F4, :A4, :C5, :A4], [:G4, :B4, :D5, :B4],
                     [:C5, :E5, :G5, :E5], [:A4, :C5, :E5, :C5])
      end

      notes = arps.tick
      with_fx :reverb, room: 0.4, mix: 0.25 do
        notes.each do |n|
          play n
          sleep 0.5
        end
      end
    end

    # ---- ベース ----
    live_loop :bass do
      s = get[:section]

      if s == 0
        notes = (ring :C2, :C2, :G2, :G2, :A2, :A2, :F2, :F2)
      elsif s == 1
        # Bメロ: 動きを抑える
        notes = (ring :A2, :A2, :F2, :F2, :C2, :C2, :G2, :G2)
      else
        # サビ: ルート動かしてドライブ感
        notes = (ring :F2, :F2, :G2, :G2, :C2, :C2, :A2, :A2,
                      :F2, :F2, :G2, :G2, :A2, :A2, :C2, :C2)
      end

      n = notes.tick

      use_synth :fm
      play n, amp: (s == 2 ? 0.55 : 0.45), release: 0.5, divisor: 1, depth: 1.5
      use_synth :pluck
      play n, amp: 0.35, release: 0.5, coef: 0.04

      sleep 1
    end

    # ---- メロディ ----
    live_loop :melody do
      use_synth :pluck
      s = get[:section]

      if s == 0
        # Aメロ
        use_synth_defaults amp: 0.4, release: 0.7, coef: 0.1, sustain: 0.1
        phrases = (ring
          [:E5, 0.5], [:E5, 0.25], [:D5, 0.25], [:C5, 0.5], [:D5, 0.5],
          [:E5, 0.75], [:D5, 0.25], [:C5, 0.5], [nil, 0.5],
          [:C5, 0.5], [:D5, 0.5], [:E5, 0.5], [:G5, 0.5],
          [:A5, 1], [:G5, 0.5], [nil, 0.5]
        )
      elsif s == 1
        # Bメロ: 低めから助走、だんだん上がる
        use_synth_defaults amp: 0.35, release: 0.6, coef: 0.1, sustain: 0.1
        phrases = (ring
          [:A4, 0.5], [:C5, 0.5], [:B4, 0.5], [nil, 0.5],
          [:A4, 0.5], [:G4, 0.25], [:A4, 0.25], [:C5, 0.5], [nil, 0.5],
          [:D5, 0.5], [:E5, 0.5], [:D5, 0.25], [:C5, 0.25], [:D5, 0.5], [nil, 0.5],
          [:E5, 0.75], [:F5, 0.25], [:G5, 0.5], [nil, 0.5]
        )
      else
        # サビ: 高音で伸びやかに
        use_synth_defaults amp: 0.5, release: 0.9, coef: 0.1, sustain: 0.2
        phrases = (ring
          [:A5, 0.75], [:G5, 0.25], [:A5, 0.5], [:C6, 0.5],
          [:B5, 1], [nil, 0.5], [:G5, 0.5],
          [:A5, 0.5], [:G5, 0.5], [:E5, 0.5], [:D5, 0.5],
          [:C5, 1.5], [nil, 0.5],
          [:A5, 0.75], [:G5, 0.25], [:A5, 0.5], [:C6, 0.5],
          [:B5, 0.75], [:A5, 0.25], [:G5, 0.5], [nil, 0.5],
          [:E5, 0.5], [:G5, 0.5], [:A5, 0.5], [:G5, 0.5],
          [:C5, 1.5], [nil, 0.5]
        )
      end

      with_fx :reverb, room: (s == 2 ? 0.5 : 0.35), mix: 0.25 do
        n, d = phrases.tick
        if n
          play n
        end
        sleep d
      end
    end

    # ---- ドラム ----
    live_loop :drums do
      s = get[:section]

      if s == 1
        # Bメロ: ハイハット控えめ、タメを作る
        sample :bd_wood, amp: 0.7
        sleep 0.75
        sample :drum_cymbal_closed, amp: 0.1, rate: 1.3
        sleep 0.25
        sample :perc_snap, amp: 0.4
        sleep 0.75
        sample :drum_cymbal_closed, amp: 0.1, rate: 1.3
        sleep 0.25
      elsif s == 2
        # サビ: フル、オープンハイハット混ぜて華やかに
        sample :bd_haus, amp: 0.7
        sleep 0.5
        sample :drum_cymbal_closed, amp: 0.25, rate: 1.2
        sleep 0.25
        sample :drum_cymbal_closed, amp: 0.2, rate: 1.2
        sleep 0.25
        sample :sn_dub, amp: 0.4
        sample :perc_snap, amp: 0.5
        sleep 0.5
        sample :drum_cymbal_open, amp: 0.15, rate: 1.5
        sleep 0.25
        sample :drum_cymbal_closed, amp: 0.2, rate: 1.2
        sleep 0.25
      else
        # Aメロ
        sample :bd_wood, amp: 0.8
        sleep 0.5
        sample :drum_cymbal_closed, amp: 0.2, rate: 1.3
        sleep 0.25
        sample :drum_cymbal_closed, amp: 0.15, rate: 1.3
        sleep 0.25
        sample :perc_snap, amp: 0.5
        sample :sn_dub, amp: 0.2
        sleep 0.5
        sample :drum_cymbal_closed, amp: 0.2, rate: 1.3
        sleep 0.25
        sample :drum_cymbal_closed, amp: 0.15, rate: 1.3
        sleep 0.25
      end
    end

  end
end
