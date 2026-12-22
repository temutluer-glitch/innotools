#!/usr/bin/env python3
"""Gibt der Bau-Kopie Namen, Kennung und Symbol von InnoTools.

Laeuft nur auf der Kopie im Bau-Ordner, nie im Repo selbst. So bleibt der
Quelltext nah an der Vorlage und neue Versionen lassen sich leicht einspielen.
"""
import os, pathlib, re, shutil, sys

wurzel = pathlib.Path(sys.argv[1]).resolve()
symbol = pathlib.Path(__file__).resolve().parent / "symbol"
if (wurzel / ".git").exists():
    sys.exit("Abbruch: umbenennen.py darf nur auf einer Kopie ohne .git laufen.")

# Urheberangaben und Links auf das Original bleiben stehen (GPL-3.0).
GESCHUETZT = ["Copyright (C) 2026 Vorssaint", "© 2026 Vorssaint", "Fassung von Vorssaint",
              "github.com/vorssaint/vorssaint-utils", "vorssaint.com", "buymeacoffee.com/vorssaint", "x.com/vorssaint"]
ERSETZEN = [("com.vorssaint.utils", "de.innosolv.innotools"), ("com.vorssaint", "de.innosolv.innotools"),
            ("VORSSAINT", "INNOTOOLS"), ("Vorssaint", "InnoTools"), ("vorssaint", "innotools")]
AUSLASSEN = {"CHANGELOG.md", "LICENSE", "TRADEMARKS.md"}


def ersetze(text):
    for i, g in enumerate(GESCHUETZT):
        text = text.replace(g, f"\ue000{i}\ue001")
    for alt, neu in ERSETZEN:
        text = text.replace(alt, neu)
    for i, g in enumerate(GESCHUETZT):
        text = text.replace(f"\ue000{i}\ue001", g)
    return text


ziel = wurzel / "Resources/Brand"
shutil.copy(symbol / "logo.png", ziel / "logo.png")
shutil.copy(symbol / "AppIcon-Default.png", ziel / "AppIcon-Default.png")
(ziel / "AppIcon.icon/Assets/vorssaint-brandmark.svg").unlink()
shutil.copy(symbol / "innotools-brandmark.svg", ziel / "AppIcon.icon/Assets/innotools-brandmark.svg")

for ordner, _, dateien in os.walk(wurzel):
    for name in dateien:
        pfad = pathlib.Path(ordner) / name
        if name in AUSLASSEN or pfad.is_symlink():
            continue
        try:
            alt = pfad.read_bytes().decode("utf-8")
        except UnicodeDecodeError:
            continue
        neu = ersetze(alt)
        if neu != alt:
            pfad.write_bytes(neu.encode("utf-8"))

for ordner, unter, dateien in os.walk(wurzel, topdown=False):
    for name in dateien + unter:
        neu = ersetze(name)
        if neu != name:
            (pathlib.Path(ordner) / name).rename(pathlib.Path(ordner) / neu)
