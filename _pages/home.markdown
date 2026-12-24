---
layout: splash
permalink: /
title: "Brian McLaughlin, N3BMC"
excerpt: >-
  Space systems engineer, ham radio operator, maker, and occasional writer.
  This is where I keep my projects, radio notes, and whatever I'm tinkering
  with lately.
header:
  overlay_color: "#1f3a4d"
  actions:
    - label: "About Me"
      url: "/about/"
    - label: "GitHub"
      url: "https://github.com/SpinStabilized"
feature_row:
  - title: "Amateur Radio"
    excerpt: >-
      My station, my bookmarks, and notes from the shack as N3BMC. Lately
      that means a lot of
      [RTTY](https://en.wikipedia.org/wiki/Radioteletype),
      [Hellschreiber](https://en.wikipedia.org/wiki/Hellschreiber), and other
      digital modes.
    url: "/n3bmc/home.html"
    btn_label: "N3BMC Home"
    btn_class: "btn--primary"
  - title: "Tronbyt Apps"
    excerpt: >-
      Open-source apps for the Tronbyt LED-matrix display: earthquake maps,
      HF band conditions, and space weather.
    url: "/projects/tronbyt/"
    btn_label: "See the Apps"
    btn_class: "btn--primary"
  - title: "Writing & Bio"
    excerpt: >-
      Author of the
      *[BeagleBone Black Primer](https://www.oreilly.com/library/view/the-beaglebone-black/9780133993295/)*,
      former GeekDad contributor, and a couple of decades building spacecraft
      ground and flight systems.
    url: "/about/"
    btn_label: "Read More"
    btn_class: "btn--primary"
featured_project:
  - image_path: /assets/images/bandwatch_bands.gif
    alt: "BandWatch showing HF band conditions on a Tronbyt display"
    title: "Featured: BandWatch"
    excerpt: >-
      HF band conditions and space weather at a glance, right on a Tronbyt
      display. Ratings come from N0NBH, and space weather comes from NOAA's
      Space Weather Prediction Center. Now in the Tronbyt community apps.
    url: "https://github.com/SpinStabilized/tronbyt-bandwatch"
    btn_label: "View on GitHub"
    btn_class: "btn--primary"
---

{% include feature_row %}

{% include feature_row id="featured_project" type="left" %}

{% comment %}
Recent Posts: hidden until there are newer posts.

## Recent Posts

{% for post in site.posts limit:3 %}

- [{{ post.title }}]({{ post.url | relative_url }}) -

  {{ post.date | date: "%B %-d, %Y" }}
{% endfor %}
{% endcomment %}
