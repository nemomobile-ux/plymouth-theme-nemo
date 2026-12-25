# SPDX-License-Identifier: CC-BY-SA-3.0
"""Write the spinner frames as SVG: four dots, a blue one moving clockwise (the Manjaro-era Nemo spinner)."""
import sys

FRAMES = 32
SIZE = 64
RADIUS = 12
CENTERS = [(14, 14), (50, 14), (50, 50), (14, 50)]  # clockwise from the top left
IDLE = (0xFF, 0xFF, 0xFF)
ACTIVE = (0x01, 0x91, 0xE5)


def blend(amount):
    channels = [round(i + (a - i) * amount) for i, a in zip(IDLE, ACTIVE)]
    return "#%02x%02x%02x" % tuple(channels)


def frame(number):
    position = number * len(CENTERS) / FRAMES
    current = int(position)
    progress = position - current
    amounts = [0.0] * len(CENTERS)
    amounts[current] = 1.0 - progress
    amounts[(current + 1) % len(CENTERS)] = progress
    dots = "".join(f'  <circle cx="{x}" cy="{y}" r="{RADIUS}" fill="{blend(a)}"/>\n'
                   for (x, y), a in zip(CENTERS, amounts))
    return f'<svg xmlns="http://www.w3.org/2000/svg" width="{SIZE}" height="{SIZE}">\n{dots}</svg>\n'


if __name__ == "__main__":
    for n in range(FRAMES):
        with open(f"{sys.argv[1]}/throbber-{n + 1:04d}.svg", "w") as f:
            f.write(frame(n))
