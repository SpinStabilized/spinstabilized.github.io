---
layout: single
title: fldigi Tools
subtitle: Macros, a macro syntax checker, and helper scripts for fldigi.
excerpt: "Macro files, a VS Code macro syntax checker, and helper scripts for the fldigi digital mode program."
permalink: /projects/fldigi-tools/
classes: wide
feature_row:
  - title: "Macros"
    excerpt: >-
      The macro files I use on the air: routine sets for RTTY, PSK, Olivia, and Feld Hell, plus sets for RTTY contests
      and Feld Hell sprints.
    url: "https://github.com/SpinStabilized/fldigi_macros"
    btn_label: "Get the Macros"
    btn_class: "btn--primary"
  - title: "Macro Syntax Checker"
    excerpt: >-
      A VS Code extension that highlights fldigi macro files and flags the mistakes that fldigi handles silently. Its
      grammar is generated from fldigi's own source code.
    url: "https://github.com/SpinStabilized/fldigi-macro-syntax"
    btn_label: "Get the Extension"
    btn_class: "btn--primary"
  - title: "fltools"
    excerpt: >-
      Extra jobs for macro keys: upload the selected log entry to QRZ or Club Log, or drop local weather into the
      transmit buffer. Linux and macOS only, and still at the alpha stage.
    url: "https://github.com/SpinStabilized/fltools"
    btn_label: "Get fltools"
    btn_class: "btn--primary"
tags: [amateur-radio, fldigi]
---

[fldigi][fldigi] is the program I use for most of my digital mode operating as [N3BMC](/n3bmc/home.html). Its macros can
run most of a QSO from a few buttons, and I've ended up building some tools around them.

{% include feature_row %}

## Things I've Learned About fldigi Macros

I edit my macro files by hand, and fldigi has surprised me a few times. These are the ones most worth knowing about.
There are more in the [macros README][macro-notes].

### A Bad Path Can Replace Your Macros

This is the one genuinely worth worrying about. If the file in a `<MACROS:>` tag can't be opened, fldigi doesn't skip the
tag. It goes back to its stock macros and saves them over your macro file. A single typo in a path is enough, so keep a
backup.

### Idle Without Transmit Locks Up The Macro

Using `<IDLE:n>` in a macro that doesn't also have a `<TX>` locks up the macro and leaves the transceiver keyed, sending
the idle pattern. For the longest time I thought I had a problem with my FSK setup, but it was just this. For RTTY, set
the idle characters in flrig (FSK) or in fldigi's TTY modem settings (AFSK) instead.

### The Closing Exec Tag Must Be Uppercase

Macro tags work in any mix of upper and lower case, with one exception: `</EXEC>`. Write it as `</exec>` and the block
never closes.

### Line Breaks Have To Be Explicit

If a line in a macro file doesn't end with `\n`, fldigi joins it to the next one with nothing in between. `CQ CQ` on one
line and `de N3BMC` on the next goes out as `CQ CQde N3BMC`.

### Duplicate Macro Numbers Run Together

If two macros in a file have the same number, the second doesn't replace the first. The button gets the second label, but
pressing it sends both. It's an easy mistake to make after copying and pasting a macro.

The [syntax checker][checker] flags lowercase `</exec>` tags, duplicate macro numbers, and `<MACROS:>` paths that fldigi
can't expand. It can't tell whether the file a path points to is really there, so check those yourself.

[fldigi]: http://www.w1hkj.com/
[checker]: https://github.com/SpinStabilized/fldigi-macro-syntax
[macro-notes]: https://github.com/SpinStabilized/fldigi_macros#fldigi-macro-notes
