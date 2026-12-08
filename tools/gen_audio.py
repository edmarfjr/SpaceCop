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
- Music aims at a 16-bit console sound: two-operator FM voices (brass,
  electric piano, bells, marimba, slap and synth basses), detuned saw
  leads and strings with chorus, an overdriven guitar, metallic cymbals
  and a reverb send. Arrangements are lead, harmony, arpeggio or chords,
  pad, bass and drums, in 16-24 bar loops with sections and fills.
  Echo, reverb and drum tails wrap around, so loops are seamless.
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


def lowpass(buf, cutoff, slide=0.0, start=0, env=(0.0, 0.1)):
    """One-pole low-pass. slide: octaves per second; env: (octaves,
    time constant), an opening that closes back onto [cutoff]."""
    out = [0.0] * len(buf)
    y = 0.0
    k = 1 - math.exp(-TAU * min(cutoff, RATE * 0.45) / RATE)
    for i, x in enumerate(buf):
        if (slide or env[0]) and i >= start:
            t = (i - start) / RATE
            c = min(RATE * 0.45, max(40.0, cutoff * 2 ** (
                slide * t + env[0] * math.exp(-t / env[1]))))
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


def write(path, samples, fade=True):
    """[fade]: no click at the end. Loops must not fade: their end runs
    straight into their start."""
    samples = list(samples)
    n = min(len(samples), 64) if fade else 0
    for i in range(n):
        samples[-1 - i] *= i / n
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
            pad=True,
            drums={'k': 'k...............', 'c': 'c...............'}),
    ]
    return render_song(160, bars, lead='brass', loop=False, tail=0.8,
                       rms=0.12)


def sfx_lose():
    bars = [
        bar('Am F', 'E5 . . . D5 . C5 . A4 . . . C5 . . .',
            bass='R.......R.......', drums={'k': 'k.......k.......'},
            pad=True),
        bar('E7 Am', 'B4 . . . G#4 . . . A4 . . . . . . .',
            bass='R.......R.......', drums={'k': '........k.......'},
            pad=True),
    ]
    return render_song(126, bars, lead='flute', bass='softbass',
                       loop=False, tail=0.8, rms=0.12)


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
        drums=None, inst=None, pad=False):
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
      c crash, r ride, t/m/l toms.
    pad: held string chords under everything.
    inst: the lead instrument for this bar.
    """
    tokens = lead.split()
    assert len(tokens) == 16, (lead, len(tokens))
    assert len(bass) == 16, bass
    for lane in (drums or {}).values():
        assert len(lane) == 16, lane
    return dict(chords=chords.split(), lead=tokens, harm=harm, bass=bass,
                arp=arp, drums=drums or {}, inst=inst, pad=pad)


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


# 16-bit palette: FM voices (in the spirit of the YM2612), detuned saw
# strings and leads, a driven guitar, metallic cymbals, a chorus on the
# pads and a reverb send on everything but the bass. Each instrument is
# f(midi note, gate seconds, volume) -> samples.

def fm(freq, dur, *, ratio=1.0, index=2.0, index_end=None, index_tc=0.2,
       fb=0.0, attack=0.005, decay=0.0, sustain=1.0, release=0.08,
       vib=(0.0, 0.0, 0.0), vol=1.0, detune=0.0):
    """Two-operator FM. The modulation index glides from [index] to
    [index_end] with time constant [index_tc]: falling gives plucks and
    pianos, rising gives a brass swell. fb: modulator self-feedback."""
    if index_end is None:
        index_end = index
    f0 = freq * 2 ** (detune / 1200)
    n = int((dur + release) * RATE)
    out = [0.0] * n
    cp = mp = prev = 0.0
    vdepth, vrate, vdelay = vib
    for i in range(n):
        t = i / RATE
        f = f0
        if vdepth:
            fade = min(1.0, max(0.0, (t - vdelay) / 0.2))
            f *= 2 ** (vdepth * fade * math.sin(TAU * vrate * t) / 12)
        mp += f * ratio / RATE
        cp += f / RATE
        mod = math.sin(TAU * mp + fb * prev)
        prev = mod
        idx = index_end + (index - index_end) * math.exp(-t / index_tc)
        v = math.sin(TAU * cp + idx * mod)
        if t < attack:
            env = t / attack
        else:
            env = sustain + (1 - sustain) * math.exp(-(t - attack) / decay) \
                if decay else 1.0
            if t > dur:
                env *= max(0.0, 1 - (t - dur) / release)
        out[i] = v * env * vol
    return out


def saws(freq, dur, *, voices=(-9, 0, 9), attack=0.01, decay=0.0,
         sustain=1.0, release=0.1, lpf=3000, lpf_env=(0.0, 0.1),
         vib=(0.0, 0.0, 0.0), vol=1.0, drop=(0.0, 0.05)):
    """Detuned saws (cents) through a low-pass with an envelope."""
    layers = [synth('saw', freq * 2 ** (c / 1200), dur, attack=attack,
                    decay=decay, sustain=sustain, release=release, vib=vib,
                    drop=drop, vol=vol / len(voices), seed=k)
              for k, c in enumerate(voices)]
    return lowpass(mix(*layers), lpf, env=lpf_env)


def i_flute(m, dur, vol):
    f = hz(m)
    vib = (0.22, 5.2, 0.18)
    return mix(
        synth('sine', f, dur, attack=0.035, decay=0.3, sustain=0.85,
              release=0.12, vib=vib, vol=vol),
        synth('sine', f * 2, dur, attack=0.03, decay=0.15, sustain=0.25,
              release=0.1, vib=vib, vol=vol * 0.18),
        synth('noise', 11000, dur, attack=0.02, decay=0.06, sustain=0.25,
              release=0.08, hpf=1500, lpf=5000, vol=vol * 0.07))


def i_brass(m, dur, vol):
    f = hz(m)
    vib = (0.18, 5.5, 0.25)
    kw = dict(ratio=1.0, index=0.4, index_end=2.4, index_tc=0.07,
              attack=0.03, decay=0.4, sustain=0.8, release=0.1, vib=vib)
    return lowpass(mix(fm(f, dur, vol=vol * 0.6, **kw),
                       fm(f, dur, vol=vol * 0.4, detune=7, **kw)), 4000)


def i_synlead(m, dur, vol):
    return saws(hz(m), dur, voices=(-8, 8), attack=0.006, decay=0.35,
                sustain=0.75, release=0.1, lpf=2600, lpf_env=(1.0, 0.12),
                vib=(0.2, 5.8, 0.22), vol=vol * 1.3)


def i_guitar(m, dur, vol):
    """Overdriven power chord: root and fifth, palm-muted when short."""
    f = hz(m)
    short = dur < 0.15
    kw = dict(attack=0.003, decay=0.08 if short else 0.6,
              sustain=0.0 if short else 0.6, release=0.06,
              vib=(0.0, 0.0, 0.0) if short else (0.15, 5.5, 0.3))
    raw = mix(*[synth('saw', f * r * 2 ** (c / 1200), dur, vol=0.25,
                      seed=k, **kw)
                for k, (r, c) in enumerate([(1, -6), (1, 6), (1.5, -4),
                                            (1.5, 4)])])
    drive = [math.tanh(v * 5) for v in raw]
    return [v * vol * 0.55 for v in lowpass(
        lowpass(drive, 1800 if short else 2800), 3500)]


def i_epiano(m, dur, vol):
    f = hz(m)
    return mix(
        fm(f, dur, ratio=1.0, index=1.6, index_end=0.15, index_tc=0.25,
           decay=0.6, sustain=0.25, release=0.15, vol=vol),
        fm(f, dur, ratio=14.0, index=0.9, index_end=0.0, index_tc=0.02,
           decay=0.05, sustain=0.0, release=0.05, vol=vol * 0.18))


def i_bell(m, dur, vol):
    return fm(hz(m), dur, ratio=3.5, index=2.2, index_end=0.1,
              index_tc=0.12, attack=0.002, decay=0.25, sustain=0.0,
              release=0.25, vol=vol)


def i_marimba(m, dur, vol):
    f = hz(m)
    return mix(
        fm(f, dur, ratio=4.0, index=1.4, index_end=0.0, index_tc=0.02,
           attack=0.002, decay=0.18, sustain=0.0, release=0.12, vol=vol),
        synth('sine', f, dur, attack=0.002, decay=0.25, sustain=0.0,
              release=0.12, vol=vol * 0.5))


def i_strings(m, dur, vol):
    return saws(hz(m), dur, voices=(-11, -3, 5, 12), attack=0.18,
                decay=0.0, release=0.35, lpf=2000, vib=(0.08, 4.5, 0.3),
                vol=vol)


def i_slap(m, dur, vol):
    f = hz(m)
    return lowpass(mix(
        fm(f, dur, ratio=1.0, index=3.2, index_end=0.7, index_tc=0.045,
           attack=0.002, decay=0.35, sustain=0.6, release=0.04, vol=vol),
        synth('sine', f, dur, attack=0.002, decay=0.4, sustain=0.7,
              release=0.04, vol=vol * 0.5)), 2600)


def i_synbass(m, dur, vol):
    f = hz(m)
    return lowpass(mix(
        fm(f, dur, ratio=1.0, index=2.8, index_end=1.4, index_tc=0.08,
           fb=0.7, attack=0.002, decay=0.25, sustain=0.7, release=0.04,
           vol=vol * 0.8),
        synth('sine', f, dur, attack=0.002, release=0.04, vol=vol * 0.6)),
        1700)


def i_softbass(m, dur, vol):
    f = hz(m)
    return lowpass(mix(
        fm(f, dur, ratio=1.0, index=1.2, index_end=0.25, index_tc=0.08,
           attack=0.004, decay=0.45, sustain=0.5, release=0.06, vol=vol),
        synth('sine', f, dur, attack=0.004, decay=0.5, sustain=0.6,
              release=0.06, vol=vol * 0.6)), 1800)


INSTRUMENTS = {
    'flute': i_flute, 'brass': i_brass, 'synlead': i_synlead,
    'guitar': i_guitar, 'epiano': i_epiano, 'bell': i_bell,
    'marimba': i_marimba, 'strings': i_strings, 'slap': i_slap,
    'synbass': i_synbass, 'softbass': i_softbass,
}

_DRUMS = {}

# Inharmonic square partials, as in analog cymbal circuits.
_METAL = (205.3, 304.4, 369.6, 522.7, 540.0, 800.0)


def _metal(length, decay, vol, hp=6500, seed=1):
    tone = mix(*[synth('pulse', f * 1.9, length, attack=0.001, decay=decay,
                       sustain=0.0, release=decay, vol=1 / 6)
                 for f in _METAL])
    air = synth('noise', 11000, length, attack=0.001, decay=decay,
                sustain=0.0, release=decay, vol=0.6, seed=seed)
    return [v * vol for v in highpass(mix(tone, air), hp)]


def drum(kind):
    if kind in _DRUMS:
        return _DRUMS[kind]
    if kind == 'k':
        body = synth('sine', 50, 0.12, drop=(2.3, 0.028), decay=0.12,
                     sustain=0.0, release=0.12, vol=1.0)
        click = synth('noise', 11000, 0.004, release=0.006, lpf=3500,
                      vol=0.35)
        s = [math.tanh(v * 1.6) for v in mix(body, click)]
    elif kind in 'sg':
        s = mix(synth('noise', 11000, 0.02, decay=0.09, sustain=0.0,
                      release=0.18, lpf=7500, hpf=1100, vol=0.6),
                synth('tri', 190, 0.02, drop=(0.6, 0.02), decay=0.05,
                      sustain=0.0, release=0.06, vol=0.55),
                synth('sine', 330, 0.02, decay=0.03, sustain=0.0,
                      release=0.04, vol=0.25))
        if kind == 'g':
            s = [v * 0.25 for v in s]
    elif kind == 'h':
        s = _metal(0.005, 0.025, 0.5, seed=7)
    elif kind == 'o':
        s = _metal(0.02, 0.16, 0.45, seed=8)
    elif kind == 'r':  # ride: metal and a bell ping
        s = mix(_metal(0.02, 0.3, 0.3, hp=5000, seed=10),
                fm(1250, 0.02, ratio=2.7, index=1.2, index_end=0.2,
                   index_tc=0.1, attack=0.001, decay=0.25, sustain=0.0,
                   release=0.3, vol=0.12))
    elif kind == 'c':
        s = lowpass(_metal(0.03, 0.6, 0.6, hp=3500, seed=9), 9000)
    else:  # toms
        base = {'t': 190, 'm': 140, 'l': 100}[kind]
        s = mix(synth('sine', base, 0.05, drop=(0.7, 0.04), decay=0.12,
                      sustain=0.0, release=0.16, vol=0.8),
                synth('noise', 6000, 0.01, decay=0.02, sustain=0.0,
                      release=0.03, lpf=3000, vol=0.15))
    _DRUMS[kind] = s
    return s


DRUM_GAIN = {'k': 0.6, 's': 0.42, 'g': 0.42, 'h': 0.2, 'o': 0.17,
             'r': 0.22, 'c': 0.25, 't': 0.4, 'm': 0.4, 'l': 0.4}

# How much of each drum goes to the reverb.
DRUM_VERB = {'s': 0.35, 'g': 0.2, 't': 0.25, 'm': 0.25, 'l': 0.25,
             'c': 0.15, 'r': 0.1}


def chorus(buf, depth=0.004, base=0.014, rate=0.7, wet=0.5):
    out = list(buf)
    n = len(buf)
    for i in range(n):
        d = (base + depth * math.sin(TAU * rate * i / RATE)) * RATE
        j = i - d
        k = int(j)
        if k >= 0:
            fr = j - k
            out[i] += wet * (buf[k] * (1 - fr) + buf[min(k + 1, n - 1)] * fr)
    return out


def reverb(buf, room=0.82, damp=0.35):
    """A small Schroeder/Freeverb hall: four damped combs, two allpasses."""
    n = len(buf)
    wet = [0.0] * n
    for d in (558, 594, 639, 678):
        line = [0.0] * d
        y = 0.0
        p = 0
        for i in range(n):
            o = line[p]
            y = o * (1 - damp) + y * damp
            line[p] = buf[i] + y * room
            p = (p + 1) % d
            wet[i] += o * 0.25
    for d in (278, 220):
        line = [0.0] * d
        p = 0
        for i in range(n):
            o = line[p]
            x = wet[i]
            line[p] = x + o * 0.5
            wet[i] = o - x * 0.5
            p = (p + 1) % d
    return wet


def _place(buf, samples, start, gain=1.0):
    i0 = int(start * RATE)
    end = min(len(buf), i0 + len(samples))
    for i in range(max(0, i0), end):
        buf[i] += samples[i - i0] * gain


# --- Cyberpunk layer: a resonant filter for sequencer plucks and acid
# lines, CS-80 style swelling brass, a noir sax, claps, risers, rain and
# vinyl texture. render_song adds sidechain pumping, gated reverb on the
# snare and beat-repeat glitches.

def reslow(buf, cutoff, q=2.0):
    """Resonant 2-pole low-pass (TPT state-variable). [cutoff] is a
    number or a function of the sample index."""
    out = [0.0] * len(buf)
    k = 1 / q
    ic1 = ic2 = 0.0
    fixed = not callable(cutoff)
    if fixed:
        g = math.tan(math.pi * min(cutoff, RATE * 0.45) / RATE)
    for i, x in enumerate(buf):
        if not fixed:
            c = min(RATE * 0.45, max(30.0, cutoff(i)))
            g = math.tan(math.pi * c / RATE)
        a1 = 1 / (1 + g * (g + k))
        a2 = g * a1
        a3 = g * a2
        v3 = x - ic2
        v1 = a1 * ic1 + a2 * v3
        v2 = ic2 + a2 * ic1 + a3 * v3
        ic1 = 2 * v1 - ic1
        ic2 = 2 * v2 - ic2
        out[i] = v2
    return out


def _env_cut(base, octs, tc):
    return lambda i: base * 2 ** (octs * math.exp(-i / RATE / tc))


def i_seq(m, dur, vol):
    """The sequencer pluck: saw and pulse through a snappy resonant
    filter."""
    f = hz(m)
    raw = mix(synth('saw', f * 2 ** (-6 / 1200), dur, decay=0.09,
                    sustain=0.15, release=0.05, vol=0.5),
              synth('pulse', f * 2 ** (6 / 1200), dur, duty=0.3,
                    decay=0.09, sustain=0.15, release=0.05, vol=0.4))
    return [v * vol * 1.4 for v in reslow(raw, _env_cut(700, 2.2, 0.05),
                                          3.5)]


def i_acid(m, dur, vol):
    """A squelchy acid line: driven saw, high resonance, fast filter
    envelope."""
    f = hz(m)
    raw = synth('saw', f, dur, decay=0.2, sustain=0.5, release=0.03)
    wet = reslow(raw, _env_cut(320, 3.0, 0.07), 7.0)
    return [math.tanh(v * 2.2) * vol * 0.8 for v in wet]


def i_cs80(m, dur, vol):
    """Swelling, bending brass in the style of the old polysynths."""
    return saws(hz(m), dur, voices=(-8, 0, 8), attack=0.07, decay=0.8,
                sustain=0.8, release=0.3, lpf=2600, lpf_env=(-1.6, 0.18),
                vib=(0.25, 5.0, 0.3), drop=(-0.05, 0.06), vol=vol * 1.4)


def i_sax(m, dur, vol):
    """A noir saxophone: FM with feedback, a reedy swell and breath."""
    f = hz(m)
    body = fm(f, dur, ratio=1.0, index=1.0, index_end=2.4, index_tc=0.06,
              fb=0.45, attack=0.025, decay=0.5, sustain=0.75, release=0.1,
              vib=(0.3, 5.0, 0.22), vol=vol)
    breath = synth('noise', 11000, dur, attack=0.02, decay=0.08,
                   sustain=0.2, release=0.08, hpf=1200, lpf=4000,
                   vol=vol * 0.08)
    return lowpass(mix(body, breath), 3200)


def clap():
    hits = [synth('noise', 11000, 0.004, decay=0.006, sustain=0.0,
                  release=0.01, delay=0.009 * k, seed=20 + k, vol=0.8)
            for k in range(3)]
    tail = synth('noise', 11000, 0.01, decay=0.06, sustain=0.0,
                 release=0.12, delay=0.027, seed=24, vol=0.6)
    return lowpass(highpass(mix(*hits, tail), 900), 3800)


CLAP = clap()


def riser(length, vol):
    """Filtered noise sweeping up into the next downbeat."""
    n = int(length * RATE)
    raw = synth('noise', 11000, length, release=0.0, seed=31)
    swept = reslow(raw, lambda i: 300 * 2 ** (4.5 * i / n), 3.0)
    return [v * vol * (i / n) ** 2 for i, v in enumerate(swept)]


def atmosphere(n, rain=0.0, crackle=0.0):
    """Rain hiss with droplets, and vinyl crackle."""
    out = [0.0] * n
    rnd = random.Random(77)
    if rain:
        hiss = highpass(lowpass([rnd.uniform(-1, 1) for _ in range(n)],
                                2800), 500)
        for i in range(n):
            out[i] += hiss[i] * rain
        drop = synth('noise', 11000, 0.004, decay=0.004, sustain=0.0,
                     release=0.01, hpf=2500, lpf=7000, vol=1.0)
        for _ in range(int(n / RATE * 14)):
            _place(out, drop, rnd.uniform(0, n / RATE),
                   rain * rnd.uniform(0.4, 1.6))
    if crackle:
        for _ in range(int(n / RATE * 6)):
            i = rnd.randrange(n)
            out[i] += crackle * rnd.uniform(-1, 1) * 3
        out = lowpass(out, 5000)
    return out


INSTRUMENTS.update({'seq': i_seq, 'acid': i_acid, 'cs80': i_cs80,
                    'sax': i_sax})


def render_song(bpm, bars, *, lead='brass', swing=0.0, loop=True, tail=2.5,
                lead_vol=0.3, harm='brass', harm_vol=0.13, arp='bell',
                arp_vol=0.1, stab='epiano', stab_vol=0.08, pad='strings',
                pad_vol=0.07, bass='slap', bass_vol=0.45,
                lead_echo=(3, 0.25, 0.18), drum_vol=1.0, verb=0.22,
                rms=0.13, arp_range=(72, 90), arp_sweep=None, pump=0.0,
                pump_bass=0.0, gated=0.0, claps=False, risers=0.0,
                glitch=False, rain=0.0, crackle=0.0):
    """Renders [bars]. Cyberpunk options: arp_sweep (bars per cycle, low
    Hz, high Hz, resonance) slowly opens and closes a resonant filter on
    the arpeggio; pump ducks pads and arpeggio (and pump_bass the bass)
    on every kick; gated: an 80s gated reverb on snares and claps;
    claps: a clap on every snare; risers: a noise sweep into each new
    section; glitch: the last beat before a new section stutters; rain
    and crackle: background texture."""
    step = 60 / bpm / 4
    beat = step * 4
    total_steps = len(bars) * 16
    length = total_steps * step
    n = int((length + tail) * RATE)
    lead_buf = [0.0] * n
    back_buf = [0.0] * n  # harmony, arpeggio, chords
    pad_buf = [0.0] * n
    bass_buf = [0.0] * n
    drum_buf = [0.0] * n
    send_buf = [0.0] * n  # drums into the reverb
    arp_buf = [0.0] * n
    fx_buf = [0.0] * n
    snare_buf = [0.0] * n  # into the gated reverb
    kicks = []
    snares = []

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
        dur = max(0.03, (time(s + steps) - time(s)) * gate)
        _place(buf, INSTRUMENTS[inst](m, dur, vol), time(s))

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
            if b['harm'] and harm:
                under = [m for m in chord_tones(i, 36, 96)
                         if m <= midi(tok) - 3]
                if under:
                    play(back_buf, harm, under[-1], i, j - i, harm_vol)
        i = j

    for bi, b in enumerate(bars):
        base = bi * 16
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
                play(bass_buf, bass, m, base + k, j - k, bass_vol, gate)
            k = j
        if b['pad'] and pad:
            # One held chord per chord symbol, voiced around middle C.
            syms = len(b['chords'])
            for c in range(syms):
                s0 = base + c * 16 // syms
                s1 = base + (c + 1) * 16 // syms
                for m in chord_tones(s0, 55, 72)[:4]:
                    play(pad_buf, pad, m, s0, s1 - s0, pad_vol, gate=1.0)
        if b['arp']:
            mode, pat = b['arp']
            if mode == 'arp' and arp:
                for k in range(16):
                    tones = chord_tones(base + k, *arp_range)
                    idx = int(pat[k % len(pat)])
                    play(arp_buf, arp, tones[idx % len(tones)],
                         base + k, 1, arp_vol, gate=1.5)
            elif mode != 'arp' and stab:
                k = 0
                while k < 16:
                    j = k + 1
                    while j < 16 and pat[j] == '.':
                        j += 1
                    if pat[k] == 'x':
                        for m in chord_tones(base + k, 60, 72)[:4]:
                            play(back_buf, stab, m, base + k, j - k,
                                 stab_vol)
                    k = j
        for lane in b['drums'].values():
            for k, c in enumerate(lane):
                if c != '.':
                    smp = drum(c)
                    g = DRUM_GAIN[c] * drum_vol
                    t0 = time(base + k)
                    _place(drum_buf, smp, t0, g)
                    if c in DRUM_VERB:
                        _place(send_buf, smp, t0, g * DRUM_VERB[c])
                    if c == 'k':
                        kicks.append(t0)
                    if c == 's':
                        snares.append(t0)
                        _place(snare_buf, smp, t0, g)
                        if claps:
                            _place(drum_buf, CLAP, t0, 0.35 * drum_vol)
                            _place(snare_buf, CLAP, t0, 0.35 * drum_vol)
        # A riser into the next section (it opens with a crash).
        nxt = bars[(bi + 1) % len(bars)]
        if risers and 'c' in ''.join(nxt['drums'].values()) and \
                (loop or bi + 1 < len(bars)):
            _place(fx_buf, riser(16 * step, risers), time(base))

    a, fb, wet = lead_echo
    lead_buf = echo(lead_buf, a * step, fb, wet)
    pad_buf = chorus(pad_buf)
    if arp_sweep:
        cycle = arp_sweep[0] * 16 * step * RATE
        lo, hi, q = arp_sweep[1:]
        arp_buf = reslow(arp_buf, lambda i: lo * (hi / lo) ** (
            0.5 - 0.5 * math.cos(TAU * i / cycle)), q)
    if loop:  # kicks of the next pass duck the tails too
        kicks += [t + length for t in kicks[:4]]
    if pump or pump_bass:
        duck = [0.0] * n
        for t0 in kicks:
            i0 = int(t0 * RATE)
            for i in range(i0, min(n, i0 + int(0.35 * RATE))):
                d = math.exp(-(i - i0) / RATE / 0.1)
                duck[i] = max(duck[i], d)
        if pump:
            pad_buf = [v * (1 - pump * d) for v, d in zip(pad_buf, duck)]
            arp_buf = [v * (1 - pump * d) for v, d in zip(arp_buf, duck)]
        if pump_bass:
            bass_buf = [v * (1 - pump_bass * d)
                        for v, d in zip(bass_buf, duck)]
    arp_buf = echo(arp_buf, 3 * step, 0.3, 0.25)
    send = mix([v * 0.35 for v in lead_buf], [v * 0.35 for v in back_buf],
               [v * 0.3 for v in arp_buf], [v * 0.5 for v in pad_buf],
               [v * 0.6 for v in fx_buf], send_buf)
    hall = reverb(highpass(send, 250))
    layers = [lead_buf, back_buf, arp_buf, pad_buf, bass_buf, drum_buf,
              fx_buf, [v * verb for v in hall]]
    if gated:
        big = reverb(highpass(snare_buf, 300), room=0.9, damp=0.2)
        gate = [0.0] * n
        for t0 in snares:
            i0 = int(t0 * RATE)
            for i in range(i0, min(n, i0 + int(0.24 * RATE))):
                r = (i - i0) / RATE
                gate[i] = 1.0 if r < 0.2 else max(gate[i], 1 - (r - 0.2) / 0.04)
        layers.append([v * g * gated for v, g in zip(big, gate)])
    if rain or crackle:
        body = int(length * RATE) if loop else n
        layers.append(atmosphere(body, rain, crackle) + [0.0] * (n - body))
    out = mix(*layers)
    if glitch:
        # Beat-repeat: the last beat before each crash stutters on its
        # first 32nd note.
        for bi in range(len(bars)):
            nxt = bars[(bi + 1) % len(bars)]
            if 'c' not in ''.join(nxt['drums'].values()):
                continue
            if not loop and bi + 1 >= len(bars):
                continue
            i0 = int(time(bi * 16 + 12) * RATE)
            sl = int(step / 2 * RATE)
            grain = out[i0:i0 + sl]
            edge = min(64, sl // 4)
            for r in range(8):
                g = 0.55 + 0.45 * r / 7
                for j, v in enumerate(grain):
                    w = min(1.0, j / edge, (sl - 1 - j) / edge)
                    if i0 + r * sl + j < n:
                        out[i0 + r * sl + j] = v * w * g

    if loop:
        end = int(length * RATE)
        for i in range(end, len(out)):
            out[i - end] += out[i]
        out = out[:end]
        pre = int(0.5 * RATE)
        out = highpass(out[-pre:] + out, 25)[pre:]
    else:
        out = highpass(out, 25)
    level = math.sqrt(sum(v * v for v in out) / len(out))
    return soft_clip([v * rms / level for v in out], 0.9)


# --- Main menu: "patrol". A minor, a rainy rooftop over the city: a
# swelling CS-80 style lead over strings, a sequencer arpeggio whose
# filter slowly opens and closes, gated snares and rain.

def song_menu():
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
        arp=('arp', '0121'), pad=True)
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
        harm=True, bass='R..R..5.o..o..5.', arp=('arp', '0123'),
        pad=True)
    return render_song(104, a + b, lead='cs80', bass='synbass',
                       harm='brass', harm_vol=0.09, arp='seq',
                       arp_vol=0.09, arp_range=(64, 81),
                       arp_sweep=(4, 500, 3200, 3.0), pad_vol=0.08,
                       pump=0.35, gated=0.15, drum_vol=0.8, verb=0.32,
                       rain=0.035, rms=0.11)


# --- The run's map (and its rewards): "on the trail". F# dorian, a
# stealthy marimba motif over strings and a slap bass, opening up into a
# brighter second half with brass and electric piano. Neon streets: a
# filtered sequencer and pumping pads, claps with gated reverb, a riser
# and a glitch into each half. Busier than the menu, calmer than a
# battle.

def song_map():
    a = section(
        ['F#m7', 'B', 'F#m7', 'B', 'Dmaj7', 'E', 'C#m7', 'C#7'],
        ['F#5 - A5 - C#6 . . . B5 . A5 . - . E5 .',
         'F#5 . . . . . . . D#5 . E5 . F#5 . . .',
         'F#5 - A5 - C#6 . . . E6 . C#6 . B5 . A5 .',
         'B5 . . . . . . . - . . . D#6 . C#6 .',
         'A5 . . . . . F#5 . . . A5 . C#6 . . .',
         'B5 . . . G#5 . . . E5 . . . G#5 . B5 .',
         'C#6 . . . B5 . G#5 . . . E5 . . . G#5 .',
         'G#5 . . . . . . . B5 . . . - . . .'],
        groove={'k': 'k..k..k...k.....', 's': '....g.......s...',
                'h': 'h.hhh.hhh.hhh.hh'},
        fill={'k': 'k..k..k.........', 's': '....g.......s.ss',
              'h': 'h.hhh.hhh.......'},
        bass='R..R..R.o..R..5.', arp=('arp', '0213'), inst='marimba',
        pad=True)
    b = section(
        ['Dmaj7', 'E', 'F#m7', 'F#m7', 'Dmaj7', 'E', 'C#m7', 'C#7'],
        ['F#6 . . . . . E6 . C#6 . . . A5 . . .',
         'G#5 . . . B5 . . . E6 . . . D#6 . E6 .',
         'C#6 . . . . . . . A5 . . . F#5 . A5 .',
         'E6 . . . . . C#6 . . . . . - . . .',
         'D6 . . . C#6 . A5 . . . F#5 . A5 . D6 .',
         'E6 . . . . . B5 . . . G#5 . . . B5 .',
         'C#6 . . . E6 . . . G#6 . . . E6 . . .',
         'G#6 . . . F6 . . . C#6 . . . B5 . . .'],
        groove={'k': 'k.....k.k.k.....', 's': '....s.......s...',
                'h': 'h.h.h.h.h.h.h.ho'},
        fill={'k': 'k.....k.........', 's': '....s...s.s.ssss',
              'h': 'h.h.h.h.........'},
        harm=True, bass='R.R..R.oR.R..R5.', arp=('stab', '..x...x...x...x.'),
        inst='brass', pad=True)
    return render_song(116, a + b, lead='brass', arp='seq',
                       arp_vol=0.08, arp_range=(54, 73),
                       arp_sweep=(8, 600, 3500, 3.0), stab_vol=0.07,
                       pad_vol=0.07, pump=0.45, claps=True, gated=0.14,
                       risers=0.08, glitch=True, drum_vol=0.85, rms=0.12)


# --- Battle: E minor, driving and heroic darksynth. A detuned saw lead
# over a pumping synth bass and a filtered sequencer; the repeat adds
# brass harmony and hits, the bridge soars on strings. Gated claps,
# risers and glitches into each section.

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
                 harm=True, arp=('stab', '..x...x...x...x.'))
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
        harm=True, bass='R..R..R.R..R..o.', arp=('arp', '0123'),
        pad=True)
    return render_song(152, a + a2 + b, lead='synlead', stab='brass',
                       stab_vol=0.07, bass='synbass', arp='seq',
                       arp_vol=0.08, arp_range=(64, 81),
                       arp_sweep=(4, 700, 4000, 3.5), pump=0.45,
                       pump_bass=0.3, claps=True, gated=0.18, risers=0.1,
                       glitch=True, rms=0.13)


# --- Boss (the war tank): D minor, heavy and fast, with a phrygian bII.
# An overdriven guitar and brass hits over a growling FM bass riff; a saw
# lead with strings and a squelching acid line in the middle, and a
# four-on-the-floor breakdown. Gated claps, risers and glitches.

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
        inst='guitar')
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
        inst='synlead', pad=True)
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
        bass=riff, arp=('stab', 'x.x.x.x.x.x.x.x.'), inst='guitar')
    return render_song(168, a + b + c, lead='guitar', bass='synbass',
                       stab='brass', stab_vol=0.06, arp='acid',
                       arp_vol=0.1, arp_range=(50, 65),
                       arp_sweep=(2, 500, 3000, 2.0), pad_vol=0.06,
                       pump=0.3, claps=True, gated=0.16, risers=0.1,
                       glitch=True, lead_echo=(2, 0.2, 0.15), verb=0.18,
                       rms=0.14)


# --- Shop, rest and events: F major lounge, swung: a noir bar in the
# rain. A smoky FM sax, electric-piano chords, a round walking bass, a
# ride cymbal, rain on the window and vinyl crackle.

def song_shop():
    groove = {'k': 'k.......k.......', 's': '....g.......g...',
              'h': 'r...r.r.r...r.r.'}
    fill = {'k': 'k.......k.......', 's': '....g.......g.gg',
            'h': 'r...r.r.r.......'}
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
        groove=groove, fill=fill, crash=False, harm=True, pad=True,
        bass='R...3...5...a...', arp=('ep', 'x.....x.....x...'))
    return render_song(96, a + b, lead='sax', swing=1.0, harm='epiano',
                       rain=0.03, crackle=0.03,
                       harm_vol=0.08, stab_vol=0.1, pad_vol=0.04,
                       bass='softbass', bass_vol=0.5, drum_vol=0.7,
                       lead_echo=(3, 0.25, 0.18), verb=0.3, rms=0.11)


MUSIC = {
    'menu': song_menu,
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
            write(os.path.join(ROOT, 'music', name + '.wav'), make(),
                  fade=False)
            made += 1
    print(f'{made} files written')


if __name__ == '__main__':
    main(set(sys.argv[1:]))
