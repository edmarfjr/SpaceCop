"""Generates the game's chiptune sound effects and music.

Standard library only. Run from the repo root:

    python tools/gen_audio.py            # everything
    python tools/gen_audio.py sfx        # only the effects
    python tools/gen_audio.py battle win # only these names

Writes 22 kHz mono 16-bit WAVs to assets/audio/sfx/ and assets/audio/music/.
The file names must match lib/game/audio.dart (Sfx and Music).

Sound design notes
- Oscillators are band-limited (PolyBLEP) and every voice goes through a
  low-pass: square waves keep their chip character without the fizz that
  made the old set tiring.
- Effects heard many times per second (shots, hits, taps) are short, mid-
  pitched and quiet; louder, longer sounds are kept for rare events.
- Bass has a filtered pulse layer on top of the triangle, so it is still
  heard on phone speakers that can't play below ~200 Hz.
- Music is a small four-channel arrangement (lead with echo, harmony,
  arpeggio/chords, bass, drums) in 16-24 bar loops with sections and
  fills. Echo and drum tails wrap around, so loops are seamless.
"""

import math
import os
import random
import struct
import sys
import wave

RATE = 22050
ROOT = os.path.join(os.path.dirname(__file__), '..', 'assets', 'audio')
TAU = 2 * math.pi


# ------------------------------------------------------------------ synth

def _blep(t, dt):
    """PolyBLEP residual: removes the aliasing of a hard edge."""
    if t < dt:
        t /= dt
        return t + t - t * t - 1.0
    if t > 1.0 - dt:
        t = (t - 1.0) / dt
        return t * t + t + t + 1.0
    return 0.0


def synth(wave_='pulse', freq=440.0, dur=0.1, *, attack=0.002, decay=0.0,
          sustain=1.0, release=0.04, slide=0.0, drop=(0.0, 0.05),
          vib=(0.0, 0.0, 0.0), arp=(), duty=0.5, duty_slide=0.0, vol=1.0,
          lpf=None, lpf_slide=0.0, hpf=None, crush=None, jitter=0.0,
          delay=0.0, seed=1, min_freq=20.0):
    """One voice.

    dur: gate time before the release. decay: time constant of the fall
    from 1 to [sustain] after the attack (0 = none). slide: octaves per
    second. drop: (octaves, time constant), an exponential fall onto
    [freq] (kicks, zaps). vib: (semitones, Hz, delay before it fades in).
    arp: ((time, semitones), ...). jitter: random semitones per cycle.
    lpf / hpf: one-pole cutoffs in Hz; lpf_slide in octaves per second.
    crush: bit depth.
    """
    rnd = random.Random(seed)
    total = dur + release
    n0 = int(delay * RATE)
    n = n0 + int(total * RATE)
    out = [0.0] * n
    phase = 0.0
    noise = rnd.uniform(-1, 1)
    jit = 0.0
    vdepth, vrate, vdelay = vib
    drop_oct, drop_tc = drop
    for i in range(n0, n):
        t = (i - n0) / RATE
        semis = jit
        for when, s in arp:
            if t >= when:
                semis = jit + s
        if vdepth:
            fade = min(1.0, max(0.0, (t - vdelay) / 0.15)) if vdelay else 1.0
            semis += vdepth * fade * math.sin(TAU * vrate * t)
        octs = slide * t
        if drop_oct:
            octs += drop_oct * math.exp(-t / drop_tc)
        f = max(min_freq, freq * 2 ** (octs + semis / 12))
        dt = f / RATE
        phase += dt
        wrapped = phase >= 1.0
        if wrapped:
            phase -= 1.0
            if jitter:
                jit = rnd.uniform(-jitter, jitter)
        if wave_ == 'pulse':
            d = min(0.9, max(0.06, duty + duty_slide * t))
            v = (1.0 if phase < d else -1.0) + _blep(phase, dt) \
                - _blep((phase - d) % 1.0, dt)
            v -= 2 * d - 1  # no DC offset for narrow duties
        elif wave_ == 'saw':
            v = 2.0 * phase - 1.0 - _blep(phase, dt)
        elif wave_ == 'tri':
            v = 4.0 * phase - 1.0 if phase < 0.5 else 3.0 - 4.0 * phase
        elif wave_ == 'tri4':  # 4-bit stepped triangle, like the NES
            v = 4.0 * phase - 1.0 if phase < 0.5 else 3.0 - 4.0 * phase
            v = round(v * 7.5) / 7.5
        elif wave_ == 'sine':
            v = math.sin(TAU * phase)
        else:  # noise, resampled at [freq]
            if wrapped:
                noise = rnd.uniform(-1, 1)
            v = noise
        if t < attack:
            env = t / attack
        else:
            env = sustain + (1 - sustain) * math.exp(-(t - attack) / decay) \
                if decay else 1.0
            if t > dur:
                env *= max(0.0, 1 - (t - dur) / release) if release else 0
        out[i] = v * env * vol
    if crush:
        q = 2 ** (crush - 1)
        out = [round(v * q) / q for v in out]
    if hpf:
        out = highpass(out, hpf)
    if lpf:
        out = lowpass(out, lpf, lpf_slide, start=n0)
    return out


def lowpass(buf, cutoff, slide=0.0, start=0):
    out = [0.0] * len(buf)
    y = 0.0
    k = 1 - math.exp(-TAU * min(cutoff, RATE * 0.45) / RATE)
    for i, x in enumerate(buf):
        if slide and i >= start:
            c = min(RATE * 0.45, max(40.0, cutoff * 2 ** (
                slide * (i - start) / RATE)))
            k = 1 - math.exp(-TAU * c / RATE)
        y += k * (x - y)
        out[i] = y
    return out


def highpass(buf, cutoff):
    low = lowpass(buf, cutoff)
    return [x - l for x, l in zip(buf, low)]


def echo(buf, delay, feedback=0.35, wet=0.3, tone=2500.0, tail=0.0):
    """Feedback delay with a darkening repeat; [tail] seconds are added."""
    d = int(delay * RATE)
    n = len(buf) + int(tail * RATE)
    dry = buf + [0.0] * (n - len(buf))
    line = [0.0] * n
    k = 1 - math.exp(-TAU * tone / RATE)
    y = 0.0
    out = [0.0] * n
    for i in range(n):
        src = line[i - d] if i >= d else 0.0
        y += k * (src - y)
        line[i] = dry[i] + y * feedback
        out[i] = dry[i] + y * wet
    return out


def mix(*layers):
    n = max(len(layer) for layer in layers)
    out = [0.0] * n
    for layer in layers:
        for i, v in enumerate(layer):
            out[i] += v
    return out


def seq(*parts):
    out = []
    for part in parts:
        out.extend(part)
    return out


def at(samples, seconds):
    return [0.0] * int(seconds * RATE) + samples


def soft_clip(buf, ceiling=0.95):
    return [ceiling * math.tanh(v / ceiling) for v in buf]


def write(path, samples):
    samples = list(samples)
    fade = min(len(samples), 64)
    for i in range(fade):  # no click at the end
        samples[-1 - i] *= i / fade
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with wave.open(path, 'wb') as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(RATE)
        w.writeframes(b''.join(
            struct.pack('<h', int(max(-1, min(1, s)) * 32767))
            for s in samples))


NOTE_NAMES = {'C': 0, 'D': 2, 'E': 4, 'F': 5, 'G': 7, 'A': 9, 'B': 11}


def midi(name):
    """'C#5' -> 73."""
    semi = NOTE_NAMES[name[0]]
    rest = name[1:]
    if rest.startswith('#'):
        semi += 1
        rest = rest[1:]
    elif rest.startswith('b'):
        semi -= 1
        rest = rest[1:]
    return 12 * (int(rest) + 1) + semi


def hz(m):
    return 440.0 * 2 ** ((m - 69) / 12)


def note(name):
    return hz(midi(name))


# -------------------------------------------------------------------- sfx

def blips(names, step, wave_='pulse', duty=0.25, vol=0.3, last=0.18,
          lpf=4000, vib=(0.0, 0.0, 0.0), overlap=1.6):
    """Quick notes, each ringing a little under the next."""
    parts = []
    for i, n in enumerate(names):
        final = i == len(names) - 1
        parts.append(at(synth(wave_, note(n), step * (2 if final else
                                                       overlap),
                              attack=0.002, decay=last if final else step,
                              sustain=0.0, release=last if final else 0.02,
                              duty=duty, vol=vol, lpf=lpf, vib=vib),
                        i * step))
    return mix(*parts)


def thump(freq=55, vol=0.5, length=0.12):
    """Low body under an impact."""
    return synth('sine', freq, length, attack=0.001, decay=length / 3,
                 sustain=0.0, release=0.02, drop=(1.5, 0.02), vol=vol)


def sfx_win():
    bars = [
        bar('C G', 'G4 . C5 . E5 . G5 . . . E5 . G5 . . .',
            bass='R.R.R.R.R.R.R.R.',
            drums={'s': '..........g.ssss', 'k': 'k...k...k...k...',
                   'h': 'h.h.h.h.h.h.....'}),
        bar('C', 'C6 . . . . . . . . . . . - . . .', bass='R.......-.......',
            drums={'k': 'k...............', 'c': 'c...............'}),
    ]
    return render_song(160, bars, lead='p25', loop=False, tail=0.6)


def sfx_lose():
    bars = [
        bar('Am F', 'E5 . . . D5 . C5 . A4 . . . C5 . . .',
            bass='R.......R.......', drums={'k': 'k.......k.......'}),
        bar('E7 Am', 'B4 . . . G#4 . . . A4 . . . . . . .',
            bass='R.......R.......', drums={'k': '........k.......'}),
    ]
    return render_song(126, bars, lead='sad', loop=False, tail=0.5,
                       arp_inst=None)


# The designs above set the balance between effects; this sets them
# against the music.
SFX_GAIN = 1.5

SFX = {
    # Battle: the player's cards. Neutral buster: a short, round "pew".
    'shot': lambda: mix(
        synth('pulse', 900, 0.07, slide=-9, duty=0.25, decay=0.05,
              sustain=0.2, release=0.03, lpf=3800, vol=0.32),
        thump(90, 0.25, 0.06)),
    # Fire: a crackling whoosh that darkens.
    'shot_fire': lambda: mix(
        synth('noise', 9000, 0.16, attack=0.01, decay=0.08, sustain=0.3,
              release=0.08, lpf=5000, lpf_slide=-7, vol=0.45, crush=6),
        synth('saw', 160, 0.12, slide=-3, decay=0.06, sustain=0.2,
              release=0.05, lpf=1200, vol=0.3),
        thump(70, 0.3, 0.1)),
    # Aqua: two bubbles and a soft splash.
    'shot_aqua': lambda: mix(
        synth('sine', 380, 0.05, slide=14, decay=0.04, sustain=0.4,
              release=0.02, vol=0.4),
        synth('sine', 520, 0.05, slide=14, decay=0.04, sustain=0.4,
              release=0.02, vol=0.3, delay=0.06),
        synth('noise', 6000, 0.05, decay=0.04, sustain=0.0, release=0.06,
              lpf=2200, vol=0.15, delay=0.02)),
    # Elec: a jittery buzz with a static crackle.
    'shot_elec': lambda: mix(
        synth('pulse', 620, 0.1, duty=0.125, jitter=5, decay=0.06,
              sustain=0.3, release=0.04, lpf=4000, vol=0.3),
        synth('noise', 11000, 0.06, decay=0.03, sustain=0.0, release=0.05,
              hpf=3000, vol=0.18, seed=3)),
    # Wood: a hollow "thock" and a seed click.
    'shot_wood': lambda: mix(
        synth('tri', 330, 0.05, drop=(0.8, 0.01), slide=-2, decay=0.04,
              sustain=0.0, release=0.04, vol=0.6),
        synth('noise', 4000, 0.01, decay=0.01, sustain=0.0, release=0.02,
              lpf=3000, vol=0.25)),
    # Melee: a swoosh that lands on a low hit.
    'melee': lambda: mix(
        synth('noise', 11000, 0.09, attack=0.03, decay=0.05, sustain=0.2,
              release=0.05, lpf=1500, lpf_slide=8, vol=0.4),
        at(thump(65, 0.4, 0.09), 0.06),
        at(synth('noise', 5000, 0.02, decay=0.02, sustain=0.0,
                 release=0.03, lpf=2500, vol=0.2), 0.06)),
    # Toss: a lob that rises and drifts.
    'toss': lambda: synth('pulse', 300, 0.16, slide=3, duty=0.25,
                          vib=(0.5, 18, 0), decay=0.1, sustain=0.4,
                          release=0.05, lpf=2500, vol=0.3),
    'support': lambda: echo(blips(['G5', 'B5', 'D6', 'G6'], 0.04,
                                  duty=0.125, vol=0.3, lpf=4500),
                            0.09, 0.3, 0.3, tail=0.25),
    'heal': lambda: echo(mix(
        blips(['C5', 'E5', 'G5', 'C6', 'E6'], 0.06, wave_='tri', vol=0.45,
              last=0.3, lpf=None, vib=(0.15, 6, 0.1)),
        blips(['C6', 'E6', 'G6', 'C7', 'E7'], 0.06, duty=0.125, vol=0.06,
              last=0.25)), 0.12, 0.3, 0.25, tail=0.3),
    'chain2': lambda: blips(['E6', 'B6'], 0.045, duty=0.25, vol=0.2,
                            last=0.12, lpf=4500),
    'chain3': lambda: echo(blips(['E6', 'G#6', 'B6', 'E7'], 0.04,
                                 duty=0.25, vol=0.2, last=0.15, lpf=5000),
                           0.08, 0.3, 0.3, tail=0.2),
    # A big but rounded boom: no harsh top end.
    'explosion': lambda: mix(
        synth('noise', 7000, 0.12, decay=0.15, sustain=0.0, release=0.3,
              lpf=3500, lpf_slide=-4, vol=0.6, crush=5),
        synth('sine', 45, 0.15, drop=(2.0, 0.03), decay=0.1, sustain=0.0,
              release=0.15, vol=0.6),
        synth('pulse', 70, 0.1, slide=-2, duty=0.5, decay=0.06,
              sustain=0.0, release=0.06, lpf=700, vol=0.25)),
    # Enemy blade: a fast, thin cut.
    'slash': lambda: synth('noise', 11000, 0.06, attack=0.015, decay=0.04,
                           sustain=0.1, release=0.05, lpf=2500,
                           lpf_slide=10, hpf=1200, vol=0.55),
    # Battle: hits and outcomes. Hitting an enemy happens all the time:
    # a short, crunchy tick.
    'hit_enemy': lambda: mix(
        synth('noise', 8000, 0.02, decay=0.02, sustain=0.0, release=0.03,
              lpf=3000, vol=0.3, crush=4),
        synth('pulse', 260, 0.03, slide=-12, duty=0.5, decay=0.02,
              sustain=0.0, release=0.02, lpf=1800, vol=0.22)),
    # Getting hit: heavier, lower, unmistakable.
    'hit_player': lambda: mix(
        synth('pulse', 300, 0.1, slide=-6, duty=0.5, vib=(1.5, 30, 0),
              decay=0.08, sustain=0.3, release=0.08, lpf=2200, vol=0.35),
        synth('noise', 5000, 0.06, decay=0.05, sustain=0.0, release=0.08,
              lpf=2500, lpf_slide=-4, vol=0.3, crush=5),
        thump(60, 0.45, 0.12)),
    # A shield: a short metallic ring.
    'block': lambda: mix(
        synth('pulse', 1046, 0.02, duty=0.5, decay=0.06, sustain=0.0,
              release=0.12, lpf=3500, vol=0.16),
        synth('pulse', 1480, 0.02, duty=0.25, decay=0.04, sustain=0.0,
              release=0.09, lpf=3500, vol=0.1),
        synth('noise', 9000, 0.01, decay=0.01, sustain=0.0, release=0.02,
              hpf=2000, vol=0.15)),
    # Dizzy wobble.
    'stun': lambda: synth('tri', 880, 0.28, slide=-1.8, vib=(2.5, 13, 0),
                          decay=0.25, sustain=0.5, release=0.08, vol=0.35),
    'enemy_death': lambda: mix(
        synth('noise', 6000, 0.15, decay=0.12, sustain=0.0, release=0.25,
              lpf=3000, lpf_slide=-3, vol=0.4, crush=4),
        echo(blips(['B5', 'F5', 'D5', 'B4'], 0.045, duty=0.5, vol=0.16,
                   last=0.12, lpf=2800), 0.07, 0.25, 0.25, tail=0.1),
        thump(50, 0.4, 0.15)),
    # Enemy fire: lower and buzzier than the player's, easy to tell apart.
    'enemy_shot': lambda: synth('saw', 520, 0.07, slide=-8, decay=0.05,
                                sustain=0.2, release=0.04, lpf=2400,
                                vol=0.22),
    # Warning before an attack: two clear mid beeps, not a whistle.
    'telegraph': lambda: mix(*[
        at(mix(synth('pulse', 740, 0.04, duty=0.5, release=0.02, lpf=2600,
                     vol=0.16),
               synth('tri', 740, 0.04, release=0.02, vol=0.16)), 0.075 * i)
        for i in range(2)]),
    'new_hand': lambda: mix(
        *[synth('noise', 9000, 0.008, decay=0.006, sustain=0.0,
                release=0.015, hpf=2500, vol=0.18, delay=0.035 * i,
                seed=i + 1) for i in range(3)],
        at(blips(['G5', 'D6'], 0.06, wave_='tri', vol=0.3, last=0.12,
                 lpf=None), 0.09)),
    'win': sfx_win,
    'lose': sfx_lose,
    # UI. The tap is heard on every press: a soft, low click.
    'tap': lambda: synth('tri', 660, 0.012, decay=0.01, sustain=0.0,
                         release=0.015, vol=0.22),
    'confirm': lambda: blips(['A5', 'E6'], 0.045, duty=0.25, vol=0.18,
                             last=0.08, lpf=3500),
    'cancel': lambda: blips(['E5', 'A4'], 0.05, duty=0.5, vol=0.16,
                            last=0.08, lpf=2000),
    'buy': lambda: echo(blips(['B5', 'E6'], 0.06, duty=0.5, vol=0.2,
                              last=0.2, lpf=3500),
                        0.1, 0.25, 0.25, tail=0.2),
    'reward': lambda: echo(blips(['C6', 'E6', 'G6', 'C7'], 0.05, duty=0.125,
                                 vol=0.28, last=0.2, lpf=5000),
                           0.1, 0.3, 0.3, tail=0.3),
    'deck': lambda: mix(*[
        synth('noise', 9000, 0.01, decay=0.008, sustain=0.0, release=0.02,
              hpf=1800, lpf=6000, vol=0.35, delay=0.03 * i, seed=i + 1)
        for i in range(5)]),
    'pause': lambda: blips(['E6', 'B5', 'E6'], 0.05, duty=0.5, vol=0.14,
                           last=0.1, lpf=3000),
    'node': lambda: synth('pulse', 440, 0.06, slide=5, duty=0.25,
                          decay=0.05, sustain=0.3, release=0.04, lpf=3000,
                          vol=0.22),
    'upgrade': lambda: echo(mix(
        synth('pulse', 220, 0.25, slide=3, duty=0.125, duty_slide=1.5,
              decay=0.2, sustain=0.6, release=0.05, lpf=2500, vol=0.15),
        at(blips(['C6', 'G6', 'C7'], 0.07, duty=0.25, vol=0.2, last=0.25,
                 lpf=4500), 0.22)), 0.1, 0.3, 0.25, tail=0.3),
}


# ------------------------------------------------------------------ music

CHORD_QUALITIES = {
    '': [0, 4, 7], 'm': [0, 3, 7], '7': [0, 4, 7, 10], 'm7': [0, 3, 7, 10],
    'maj7': [0, 4, 7, 11], '6': [0, 4, 7, 9], 'dim': [0, 3, 6],
    'sus4': [0, 5, 7], 'aug': [0, 4, 8],
}


def chord(sym):
    """'Bbm7' -> (root pitch class, intervals)."""
    root = NOTE_NAMES[sym[0]]
    rest = sym[1:]
    if rest[:1] == '#':
        root += 1
        rest = rest[1:]
    elif rest[:1] == 'b':
        root -= 1
        rest = rest[1:]
    return root % 12, CHORD_QUALITIES[rest]


def bar(chords, lead, *, harm=False, bass='R.......R.......', arp=None,
        drums=None, inst=None):
    """One 16-step bar.

    chords: one or more symbols splitting the bar evenly.
    lead: 16 tokens: a note, '.' (hold) or '-' (rest); held across bars.
    harm: a harmony voice under the lead, on chord tones.
    bass: 16 chars: R root, o octave, 3/5/7 chord tones, m +3, 4 +5,
      b +1, x +10, a (approach the next root from a semitone below),
      '.' hold, '-' rest.
    arp: (mode, pattern): ('arp', '0123') plays chord tones each 16th;
      ('stab', 'x..x....') plays the chord on each x.
    drums: {lane: 16 chars}, k kick, s snare, g ghost, h hat, o open hat,
      c crash, t/m/l toms.
    """
    tokens = lead.split()
    assert len(tokens) == 16, (lead, len(tokens))
    assert len(bass) == 16, bass
    for lane in (drums or {}).values():
        assert len(lane) == 16, lane
    return dict(chords=chords.split(), lead=tokens, harm=harm, bass=bass,
                arp=arp, drums=drums or {}, inst=inst)


def section(chords, leads, *, groove, fill=None, crash=True, **kw):
    """Bars sharing a groove; [fill] replaces the drums of the last bar."""
    out = []
    for i, (c, lead) in enumerate(zip(chords, leads)):
        drums = dict(groove)
        if fill and i == len(chords) - 1:
            drums = dict(fill)
        if crash and i == 0:
            drums['c'] = 'c...............'
        out.append(bar(c, lead, drums=drums, **kw))
    return out


INSTRUMENTS = {
    # Leads.
    'p25': dict(wave_='pulse', duty=0.25, attack=0.004, decay=0.3,
                sustain=0.6, release=0.06, vib=(0.18, 5.5, 0.2), lpf=4200),
    'p50': dict(wave_='pulse', duty=0.5, attack=0.004, decay=0.3,
                sustain=0.55, release=0.06, vib=(0.18, 5.5, 0.2), lpf=3200),
    'p12': dict(wave_='pulse', duty=0.125, attack=0.004, decay=0.25,
                sustain=0.6, release=0.06, vib=(0.15, 6, 0.2), lpf=4500),
    'flute': dict(wave_='tri', attack=0.02, decay=0.4, sustain=0.8,
                  release=0.08, vib=(0.22, 5, 0.15)),
    'sad': dict(wave_='pulse', duty=0.5, attack=0.01, decay=0.5,
                sustain=0.6, release=0.15, vib=(0.3, 4.5, 0.1), lpf=1800),
    # Harmony, arpeggio, chords.
    'harm': dict(wave_='pulse', duty=0.125, attack=0.004, decay=0.3,
                 sustain=0.5, release=0.05, lpf=3000),
    'pluck': dict(wave_='pulse', duty=0.125, attack=0.002, decay=0.06,
                  sustain=0.0, release=0.03, lpf=3500),
    'stab': dict(wave_='pulse', duty=0.5, attack=0.003, decay=0.12,
                 sustain=0.25, release=0.05, lpf=1800),
    'ep': dict(wave_='tri', attack=0.004, decay=0.25, sustain=0.3,
               release=0.1),
    # Bass: a triangle plus a filtered pulse that small speakers can play.
    'bass': dict(wave_='tri', attack=0.003, decay=0.25, sustain=0.75,
                 release=0.03),
    'bite': dict(wave_='pulse', duty=0.5, attack=0.003, decay=0.12,
                 sustain=0.4, release=0.03, lpf=900),
    'growl': dict(wave_='pulse', duty=0.25, attack=0.003, decay=0.1,
                  sustain=0.5, release=0.03, lpf=1300),
}

_DRUMS = {}


def drum(kind):
    if kind in _DRUMS:
        return _DRUMS[kind]
    if kind == 'k':
        s = mix(synth('sine', 48, 0.1, drop=(2.0, 0.025), decay=0.07,
                      sustain=0.0, release=0.06, vol=0.9),
                synth('noise', 9000, 0.003, release=0.006, lpf=4000,
                      vol=0.3))
    elif kind in 'sg':
        s = mix(synth('noise', 11000, 0.02, decay=0.07, sustain=0.0,
                      release=0.12, lpf=6500, hpf=700, vol=0.55),
                synth('tri', 200, 0.02, drop=(0.5, 0.02), decay=0.04,
                      sustain=0.0, release=0.05, vol=0.45))
        if kind == 'g':
            s = [v * 0.25 for v in s]
    elif kind == 'h':
        s = synth('noise', 11000, 0.005, decay=0.012, sustain=0.0,
                  release=0.03, hpf=6000, vol=0.35, seed=7)
    elif kind == 'o':
        s = synth('noise', 11000, 0.02, decay=0.08, sustain=0.0,
                  release=0.15, hpf=5000, vol=0.3, seed=8)
    elif kind == 'c':
        s = synth('noise', 11000, 0.02, decay=0.35, sustain=0.0,
                  release=0.9, hpf=3500, lpf=9000, vol=0.3, seed=9)
    else:  # toms
        base = {'t': 200, 'm': 150, 'l': 105}[kind]
        s = synth('tri', base, 0.04, drop=(0.6, 0.03), decay=0.08,
                  sustain=0.0, release=0.12, vol=0.6)
    _DRUMS[kind] = s
    return s


DRUM_GAIN = {'k': 0.55, 's': 0.38, 'g': 0.38, 'h': 0.16, 'o': 0.14,
             'c': 0.22, 't': 0.35, 'm': 0.35, 'l': 0.35}


def _place(buf, samples, start, gain=1.0):
    i0 = int(start * RATE)
    end = min(len(buf), i0 + len(samples))
    for i in range(max(0, i0), end):
        buf[i] += samples[i - i0] * gain


def render_song(bpm, bars, *, lead='p25', swing=0.0, loop=True, tail=1.5,
                lead_vol=0.26, harm_vol=0.12, arp_vol=0.08, bass_vol=0.4,
                bite_vol=0.1, bite='bite', arp_inst='pluck',
                lead_echo=(3, 0.32, 0.28), drum_vol=1.0, rms=0.13):
    step = 60 / bpm / 4
    beat = step * 4
    total_steps = len(bars) * 16
    length = total_steps * step
    n = int((length + tail) * RATE)
    lead_buf = [0.0] * n
    back_buf = [0.0] * n  # harmony, arpeggio, chords
    bass_buf = [0.0] * n
    drum_buf = [0.0] * n

    # Swing moves the second eighth of each beat later.
    late = 0.5 + swing / 6
    within = [0.0, late / 2, late, late + (1 - late) / 2]

    def time(s):
        b, p = divmod(s, 4)
        return b * beat + within[p] * beat

    def chord_at(s):
        b, p = divmod(s, 16)
        syms = bars[b % len(bars)]['chords']
        return chord(syms[p * len(syms) // 16])

    def chord_tones(s, lo, hi):
        root, ivs = chord_at(s)
        pcs = {(root + i) % 12 for i in ivs}
        return [m for m in range(lo, hi + 1) if m % 12 in pcs]

    def play(buf, inst, m, s, steps, vol, gate=0.92):
        spec = dict(INSTRUMENTS[inst])
        dur = max(0.02, (time(s + steps) - time(s)) * gate)
        _place(buf, synth(freq=hz(m), dur=dur, vol=vol, **spec), time(s))

    # Lead and its harmony: a note lasts through its holds.
    tokens = [t for b in bars for t in b['lead']]
    i = 0
    while i < len(tokens):
        j = i + 1
        while j < len(tokens) and tokens[j] == '.':
            j += 1
        tok = tokens[i]
        if tok not in '.-':
            b = bars[i // 16]
            accent = 1.0 if i % 4 == 0 else 0.88
            play(lead_buf, b['inst'] or lead, midi(tok), i, j - i,
                 lead_vol * accent)
            if b['harm']:
                under = [m for m in chord_tones(i, 36, 96)
                         if m <= midi(tok) - 3]
                if under:
                    play(back_buf, 'harm', under[-1], i, j - i, harm_vol)
        i = j

    for bi, b in enumerate(bars):
        base = bi * 16
        # Bass.
        pat = b['bass']
        k = 0
        while k < 16:
            c = pat[k]
            j = k + 1
            while j < 16 and pat[j] == '.':
                j += 1
            if c not in '.-':
                root, ivs = chord_at(base + k)
                r = 40 + (root - 4) % 12  # E2..Eb3
                if c == 'a':
                    nroot, _ = chord_at(base + 16)
                    m = 40 + (nroot - 4) % 12 - 1
                else:
                    off = {'R': 0, 'o': 12, 'm': 3, '4': 5, 'b': 1,
                           'x': 10, '3': ivs[1], '5': ivs[2],
                           '7': ivs[3] if len(ivs) > 3 else 12}[c]
                    m = r + off
                gate = 0.9 if j - k > 1 else 0.75
                play(bass_buf, 'bass', m, base + k, j - k, bass_vol, gate)
                if bite:
                    play(bass_buf, bite, m + 12, base + k, j - k, bite_vol,
                         gate)
            k = j
        # Arpeggio or chords.
        if b['arp'] and arp_inst:
            mode, pat = b['arp']
            if mode == 'arp':
                for k in range(16):
                    tones = chord_tones(base + k, 72, 90)
                    idx = int(pat[k % len(pat)])
                    play(back_buf, arp_inst, tones[idx % len(tones)],
                         base + k, 1, arp_vol, gate=1.5)
            else:
                k = 0
                while k < 16:
                    j = k + 1
                    while j < 16 and pat[j] == '.':
                        j += 1
                    if pat[k] == 'x':
                        for m in chord_tones(base + k, 60, 72)[:4]:
                            play(back_buf, 'stab' if mode == 'stab' else
                                 'ep', m, base + k, j - k, arp_vol)
                    k = j
        # Drums.
        for lane in b['drums'].values():
            for k, c in enumerate(lane):
                if c != '.':
                    _place(drum_buf, drum(c), time(base + k),
                           DRUM_GAIN[c] * drum_vol)

    a, fb, wet = lead_echo
    lead_buf = echo(lead_buf, a * step, fb, wet)
    back_buf = echo(back_buf, 2 * step, 0.2, 0.15)
    out = mix(lead_buf, back_buf, bass_buf, drum_buf)

    if loop:
        # Tails of the last bar sound over the first one.
        end = int(length * RATE)
        for i in range(end, len(out)):
            out[i - end] += out[i]
        out = out[:end]
        # Filter as if the loop had already played once: no click at the
        # seam.
        pre = int(0.5 * RATE)
        out = highpass(out[-pre:] + out, 25)[pre:]
    else:
        out = highpass(out, 25)
    level = math.sqrt(sum(v * v for v in out) / len(out))
    out = soft_clip([v * rms / level for v in out], 0.9)
    return out


# --- Map and menu: "patrol". A minor, calm and spacious, with a sparkly
# arpeggio over a melodic bass.

def song_map():
    groove = {'k': 'k.........k.....', 's': '....g.......g...',
              'h': '..h...h...h...h.'}
    fill = {'k': 'k.........k.....', 's': '....g.......g.gg',
            'h': '..h...h...h.....'}
    a = section(
        ['Am7', 'Fmaj7', 'C', 'G', 'Am7', 'Fmaj7', 'Dm7', 'E7'],
        ['E5 . . . . . . . A5 . . . G5 . E5 .',
         'C5 . . . . . . . - . A4 . C5 . E5 .',
         'G5 . . . . . E5 . . . C5 . D5 . E5 .',
         'D5 . . . . . . . . . . . - . . .',
         'E5 . . . . . . . A5 . . . B5 . C6 .',
         'A5 . . . . . G5 . . . F5 . E5 . . .',
         'F5 . . . E5 . D5 . . . C5 . D5 . . .',
         'E5 . . . . . . . G#4 . . . B4 . D5 .'],
        groove=groove, fill=fill, bass='R.....5.o.....5.',
        arp=('arp', '0121'))
    b = section(
        ['Fmaj7', 'G', 'Em7', 'Am7', 'Dm7', 'G', 'Cmaj7', 'E7'],
        ['C6 . . . . . . . A5 . . . F5 . A5 .',
         'B5 . . . . . . . G5 . . . D5 . G5 .',
         'B5 . . . A5 . G5 . . . E5 . . . G5 .',
         'A5 . . . . . . . . . . . E5 . . .',
         'F5 . . . . . A5 . . . D6 . . . C6 .',
         'B5 . . . . . G5 . . . D5 . . . B4 .',
         'C5 . . . E5 . G5 . B5 . . . . . A5 .',
         'G#5 . . . . . . . B5 . . . D6 . . .'],
        groove={'k': 'k.....k...k.....', 's': '....s.......s...',
                'h': 'h.h.h.h.h.h.h.h.'},
        fill={'k': 'k.....k.........', 's': '....s.....s.ssss',
              'h': 'h.h.h.h.h.......'},
        harm=True, bass='R..R..5.o..o..5.', arp=('arp', '0123'), inst='p12')
    return render_song(104, a + b, lead='p25', lead_vol=0.24, arp_vol=0.06,
                       drum_vol=0.8, rms=0.11)


# --- Battle: E minor, driving and heroic. A, A with harmony, then a
# soaring bridge.

def song_battle():
    groove = {'k': 'k.....k...k.....', 's': '....s.......s...',
              'h': 'h.h.h.h.h.h.h.ho'}
    fill = {'k': 'k.....k.........', 's': '....s.......s.ss',
            't': '........t.m.l...', 'h': 'h.h.h.h.........'}
    a_lead = ['E5 . . . B4 . E5 . G5 . . . F#5 . E5 .',
              'D5 . E5 . . . . . B4 . . . - . - .',
              'C5 . . . G4 . C5 . E5 . . . D5 . C5 .',
              'D5 . . . . . A4 . D5 . F#5 . A5 . . .',
              'B5 . . . A5 . G5 . A5 . . . G5 . F#5 .',
              'E5 . . . . . . . G5 . F#5 . E5 . D5 .',
              'E5 . . . C5 . E5 . G5 . . . A5 . G5 .']
    a_chords = ['Em', 'Em', 'C', 'D', 'Em', 'Em', 'C', 'B7']
    a = section(a_chords,
                a_lead + ['F#5 . . . . . . . D#5 . F#5 . B5 . . .'],
                groove=groove, fill=fill, bass='R.Ro.RoRR.Ro.5o.',
                arp=('arp', '0123'))
    a2 = section(a_chords[:7] + ['D'],
                 a_lead[:6] + ['E5 . G5 . C6 . B5 . A5 . G5 . E5 . G5 .',
                               'F#5 . . . A5 . . . D6 . . . C6 . A5 .'],
                 groove=groove, fill=fill, bass='R.Ro.RoRR.Ro.5o.',
                 harm=True, arp=('stab', '..x...x...x...x.'), inst='p50')
    b = section(
        ['Am', 'Em', 'C', 'G', 'Am', 'Em', 'C', 'B7'],
        ['A5 . . . . . . . E5 . . . A5 . B5 .',
         'G5 . . . . . . . E5 . . . B4 . . .',
         'C6 . . . . . . . G5 . . . E5 . G5 .',
         'D6 . . . . . B5 . . . G5 . . . . .',
         'C6 . . . B5 . A5 . . . E5 . A5 . C6 .',
         'B5 . . . G5 . E5 . . . . . G5 . B5 .',
         'C6 . . . . . B5 . A5 . . . G5 . A5 .',
         'B5 . . . . . . . A5 . . . F#5 . D#5 .'],
        groove={'k': 'k.k...k.k.k...k.', 's': '....s.......s...',
                'h': 'h.hhh.hhh.hhh.hh'},
        fill={'k': 'k.......k.......', 's': '....s...ssssssss',
              'h': 'h.hhh.hh........'},
        harm=True, bass='R..R..R.R..R..o.', arp=('arp', '0123'))
    return render_song(152, a + a2 + b, lead='p25', rms=0.13)


# --- Boss (the war tank): D minor, heavy and fast, with a phrygian bII,
# a growling bass riff and a four-on-the-floor breakdown.

def song_boss():
    groove = {'k': 'k.k...k.k.k...k.', 's': '....s.......s...',
              'h': 'h.h.h.h.h.h.h.h.'}
    fill = {'k': 'k.k...k.k.......', 's': '....s...s.ssssss',
            'h': 'h.h.h.h.........'}
    riff = 'R.Ro.RRm.R4.mR.o'
    a = section(
        ['Dm', 'Dm', 'Bb', 'A', 'Dm', 'Dm', 'Eb', 'A7'],
        ['D5 . . . . . A4 . D5 . E5 . F5 . . .',
         'E5 . D5 . C#5 . D5 . . . . . - . A4 .',
         'Bb4 . . . D5 . F5 . Bb5 . . . A5 . G5 .',
         'A5 . . . . . E5 . C#5 . . . E5 . . .',
         'D6 . . . C6 . A5 . . . F5 . A5 . C6 .',
         'D6 . . . . . . . - . F5 . E5 . D5 .',
         'Eb5 . . . G5 . Bb5 . . . G5 . Eb5 . G5 .',
         'A5 . . . G5 . . . E5 . . . C#5 . . .'],
        groove=groove, fill=fill, bass=riff, arp=('stab', 'x..x..x...x..x..'),
        inst='p50')
    b = section(
        ['Gm', 'Gm', 'Dm', 'Dm', 'Bb', 'C', 'A', 'A7'],
        ['G5 . . . Bb5 . D6 . . . C6 . Bb5 . A5 .',
         'G5 . . . . . D5 . G5 . A5 . Bb5 . . .',
         'A5 . . . . . F5 . D5 . . . F5 . A5 .',
         'D6 . . . . . . . C6 . . . A5 . . .',
         'Bb5 . . . A5 . Bb5 . D6 . . . Bb5 . F5 .',
         'C6 . . . Bb5 . C6 . E6 . . . C6 . G5 .',
         'A5 . . . . . . . C#6 . . . . . . .',
         'E6 . . . D6 . C#6 . Bb5 . A5 . G5 . E5 .'],
        groove={'k': 'kkk...k.kkk...k.', 's': '....s.......s..g',
                'h': 'hhhhhhhhhhhhhhhh'},
        fill={'k': 'k.k...k.k.......', 's': '....s...t.t.m.l.',
              'h': 'h.h.h.h.........'},
        harm=True, bass='RRoRRRoRRRoRRoRo', arp=('arp', '0123'),
        inst='p25')
    c_lead = ['D5 - D5 - F5 - D5 - A5 . G5 . F5 . E5 .',
              'F5 - F5 - Bb5 - F5 - D6 . C6 . Bb5 . A5 .',
              'G5 - G5 - Bb5 - G5 - D6 . C6 . Bb5 . G5 .',
              'A5 . . . E5 . . . C#5 . . . E5 . A5 .']
    c = section(
        ['Dm', 'Bb', 'Gm', 'A', 'Dm', 'Bb', 'Eb', 'A'],
        c_lead + c_lead[:2] + [
            'G5 - G5 - Bb5 - G5 - Eb6 . D6 . C6 . Bb5 .',
            'A5 . . . . . . . C#6 . E6 . G6 . . .'],
        groove={'k': 'k...k...k...k...', 's': '....s.......s...',
                'h': '..o...o...o...o.'},
        fill={'k': 'k...k...k...k...', 's': '....s...ssssssss',
              'h': '..o...o.........'},
        bass=riff, arp=('stab', 'x.x.x.x.x.x.x.x.'), inst='p50')
    return render_song(168, a + b + c, lead='p50', bite='growl',
                       bite_vol=0.14, lead_vol=0.24, arp_vol=0.05,
                       lead_echo=(2, 0.25, 0.2), rms=0.14)


# --- Shop, rest and events: F major lounge, swung, with a flute-like lead,
# soft electric-piano chords and a walking bass.

def song_shop():
    groove = {'k': 'k.......k.......', 's': '....g.......g...',
              'h': 'h...h.h.h...h.h.'}
    fill = {'k': 'k.......k.......', 's': '....g.......g.gg',
            'h': 'h...h.h.h.......'}
    a = section(
        ['Fmaj7', 'Dm7', 'Gm7', 'C7', 'Am7', 'D7', 'Gm7', 'C7'],
        ['A5 . . . . . G5 . A5 . C6 . . . A5 .',
         'F5 . . . . . . . - . . . D5 . F5 .',
         'Bb5 . . . A5 . G5 . F5 . . . D5 . . .',
         'E5 . . . G5 . Bb5 . . . . . - . . .',
         'C6 . . . . . B5 . C6 . E6 . . . C6 .',
         'A5 . . . . . F#5 . . . . . - . . .',
         'G5 . A5 . Bb5 . D6 . . . C6 . Bb5 . A5 .',
         'G5 . . . . . . . - . . . C5 . E5 .'],
        groove=groove, fill=fill, crash=False,
        bass='R...5...o...a...', arp=('ep', '..x...x...x...x.'))
    b = section(
        ['Bbmaj7', 'Bbm7 Eb7', 'Am7', 'D7', 'Gm7', 'C7', 'F6', 'C7'],
        ['F5 . . . . . A5 . . . D6 . . . C6 .',
         'Db6 . . . . . Bb5 . G5 . . . . . F5 .',
         'E5 . . . . . . . G5 . A5 . C6 . . .',
         'F#5 . . . . . A5 . . . C6 . . . D6 .',
         'D6 . . . . . Bb5 . . . G5 . . . F5 .',
         'E5 . . . G5 . C6 . . . Bb5 . . . G5 .',
         'A5 . . . . . . . F5 . . . D5 . C5 .',
         'E5 . . . G5 . . . Bb5 . . . . . . .'],
        groove={'k': 'k.......k.......', 's': '....g.......g...',
                'h': 'h...h.h.h...h.h.'},
        fill=fill, crash=False, harm=True,
        bass='R...3...5...a...', arp=('ep', 'x.....x.....x...'))
    return render_song(96, a + b, lead='flute', swing=1.0, lead_vol=0.3,
                       harm_vol=0.08, arp_vol=0.07, bass_vol=0.42,
                       bite_vol=0.07, drum_vol=0.7,
                       lead_echo=(3, 0.3, 0.22), rms=0.11)


MUSIC = {
    'map': song_map,
    'battle': song_battle,
    'boss': song_boss,
    'shop': song_shop,
}


def main(names):
    made = 0
    for name, make in SFX.items():
        if not names or name in names or 'sfx' in names:
            write(os.path.join(ROOT, 'sfx', name + '.wav'),
                  soft_clip([v * SFX_GAIN for v in make()]))
            made += 1
    for name, make in MUSIC.items():
        if not names or name in names or 'music' in names:
            write(os.path.join(ROOT, 'music', name + '.wav'), make())
            made += 1
    print(f'{made} files written')


if __name__ == '__main__':
    main(set(sys.argv[1:]))
