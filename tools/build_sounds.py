#!/usr/bin/env python3
"""Build sound.html: a player for all 38 GSND sounds of Gauntlet (Mac), grouped by how the game uses them.

Reads sounds/*.wav (made by tools/gsnd2wav.py from Gauntlet.snds) and tools/sounds_template.html.
The slot, priority and "played by" notes come from the source: LoadSounds/LoadHeroGraphics
(src/seg02.inc), QueueSpeech (src/seg08.inc), ShowAboutBox/PlayTitleScreen (src/seg07.inc) and
PlayBriefMusic (src/seg12.inc).

  python3 tools/build_sounds.py
"""
import base64, json, os, wave

os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))

# (group, resource name, slot, priority, played by)
GAME = [
    ('Exit', 1, 100, 'Stepping on an exit.'),
    ('Magic', 2, 70, 'A magic potion blasts the monsters on screen (MagicBlast).'),
    ('Hit', 3, 40, 'A melee hit (UpdateMonsters) or a shot hitting something (MoveShots).'),
    ('Ghost', 4, 40, 'A ghost touching a player.'),
    ('Door', 6, 60, 'Opening a door with a key, trap tiles, and the idle timer.'),
    ('key', 7, 50, 'Picking up a key, and one other pick-up branch.'),
    ('Chest', 8, 20, 'Treasure and other pick-ups.'),
    ('Food', 9, 50, 'Eating food.'),
    ('Lobber', 10, 40, 'A lobber throwing a rock.'),
    ('Death', 11, 60, 'Death draining a player.'),
    ('Scream', 12, 100, 'A player dies (PlayerDies).'),
    ('Transporter', 13, 60, 'Using a transporter (UseTransporter).'),
    ('CountDown', 14, 30, 'Repeats in the game loop while a player has less than 100 health.'),
    ('HeartBeat', 15, 60, 'Each second of the treasure-room clock.'),
]
HEROES = [  # class, weapon, ooh, ow (the game's class order: Elf, Valkyrie, Warrior, Wizard)
    ('Elf', 'arrow', 'Eooh', 'Eow'),
    ('Valkyrie', 'sword', 'Vooh', 'Vow'),
    ('Warrior', 'axe', 'Wooh', 'Wow'),
    ('Wizard', 'fireball', 'Zooh', 'Zow'),
]
SPEECH = [
    ('Welcome', 24, 'Said when a player joins: “Welcome”, then the class name.'),
    ('needs food badly', 25, 'Class name, then this. One of three warnings picked at random when health drops below 400.'),
    ('is about to die', 26, 'Class name, then this. One of three warnings picked at random when health drops below 400.'),
    ('your life force is running out', 27, 'Class name, then this. One of three warnings picked at random when health drops below 400.'),
    ('shot the food', 28, 'Class name, then this, when a player shoots food.'),
]
MUSIC = [
    ('Brief Music', 'Played at the start of every level and treasure room (PlayBriefMusic); also the fallback title music.'),
    ('Music', 'The title screen (PlayTitleScreen), while the picture sparkles onto the window.'),
    ('Apprentice', 'The About box (ShowAboutBox), while the two title pictures flash.'),
]

files = {f.split('_', 1)[1][:-4]: f for f in os.listdir('sounds') if f.endswith('.wav')}


def entry(name, group, slot=None, pri=None, use=''):
    f = files.pop(name)
    raw = open('sounds/' + f, 'rb').read()
    with wave.open('sounds/' + f) as w:
        n, hz = w.getnframes(), w.getframerate()
    return {'id': int(f.split('_', 1)[0]), 'name': name, 'group': group, 'slot': slot, 'pri': pri, 'use': use,
            'n': n, 'hz': hz, 'file': f, 'wav': base64.b64encode(raw).decode()}


sounds = [entry(n, 'Game', s, p, u) for n, s, p, u in GAME]
for i, (cls, weapon, ooh, ow) in enumerate(HEROES):
    slots = 'slot 16 for player 1, 17 for player 2'
    sounds.append(entry(weapon, cls, '16/17', 20, f'The {cls}’s shot ({slots}).'))
    sounds.append(entry(ooh, cls, '18/21', 50, f'The {cls} groans: on 1 in 8 hits that do more than 1 damage, '
                        'chosen at random with “ow”, and on drinking poisoned cider.'))
    sounds.append(entry(ow, cls, '19/22', 50, f'The {cls} cries out: on 1 in 8 hits that do more than 1 damage, '
                        'chosen at random with “ooh”.'))
    sounds.append(entry(cls, cls, '20/23', 150, 'The class name, the first half of every spoken sentence.'))
for n, s, u in SPEECH:
    sounds.append(entry(n, 'Speech', s, 150, u))
for n, u in MUSIC:
    sounds.append(entry(n, 'Music', None, None, u))
assert not files, 'sounds without an entry: %s' % sorted(files)

tpl = open('tools/sounds_template.html').read()
out = tpl.replace('/*__DATA__*/null', json.dumps(sounds, ensure_ascii=False, separators=(',', ':')))
open('sound.html', 'w').write(out)
print('sound.html', len(out) // 1024, 'KB,', len(sounds), 'sounds')
