# nianfo

![the opening](screenshots/opening.png)

A wall of loop boxes for norns, after the little Buddha Machines that play
one drone, round and round, through a coin-sized speaker. Eight boxes, each
with any of the loops of six editions, each at its own pitch and volume —
played together, through the box's speaker, tape wobble, a tired battery,
echo and a large room.

## Install

- **norns-js**: open the scripts store (the bag button, top right), find it on the *made for
  norns-js* shelf, press **get**, then **restart** when the page asks.
- **norns**: in maiden, `;install https://github.com/pinktentacle/nianfo`,
  then SYSTEM > RESTART once so its engine is loaded.

## Play

| | |
|---|---|
| E1 | choose a box |
| E2 | its pitch |
| E3 | its volume |
| K2 | its next loop |
| K3 | switch it on or off |
| K1 + E1 | its edition |
| K1 + E2 | its pan |
| K1 + K3 | the next view: the wall, one box close, the effects |

On the wall, the first view, each box stands on a shelf. A box is lit when it
is playing and darker when it is off. The small light at its top left is its
switch, the number at its top right is the loop it plays, and the mark under
its grille is its edition. The corner brackets are on the box you have chosen.

![the wall](screenshots/wall.png)

The close view of a box shows the box on the left. On the right, at the top,
are its edition and its number. Under them are the name of the loop it plays,
and the loop's place among those of the edition, such as 1/9. A bar shows
where the loop is, with its length in seconds and whether the box is on. Below are its pitch on a
ruler, its volume and its pan. The eight small squares at the bottom are the
wall in small: the lit ones are on, and the line under one marks this box.

![one box](screenshots/box.png)

On the effects view, E1 chooses a knob and E2 / E3 turn it.

**Grid** (optional): two columns a box, from the top its switch, its nine
loops (the tenth key is the next edition), its pitch down and up, its
volume down and up. On a grid of 256, eight more rows: the box's volume on
the left, the lowest key twice for silence, and its pitch on the right, from
two octaves down to one up by fifths, fourths and octaves. On a grid of 64,
a column a box: the first row switches it, the second chooses it without
switching it. Then, for the box chosen: its loops (rows 4 and 5, the last
key of row 5 is the next edition), its pitch (row 7) and its volume (row 8).

## Credits

The loops of editions I and II are **FM3**'s (Christiaan Virant and Zhang
Jian), from their first and second Buddha Machines, under the Creative
Commons Attribution-NonCommercial-ShareAlike 3.0 licence, adapted here and
shared under the same licence. Editions III to SE are made for this script.
Not affiliated with FM3.

Licences: see [LICENSE](LICENSE) — MIT for the script, CC BY-NC-SA 3.0 for
FM3's loops.
