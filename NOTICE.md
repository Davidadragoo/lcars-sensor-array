# Notices and credits

## God's Eye View

Sensor Array Core is packaging only. The application it runs, and nearly all of
the work behind it, is **God's Eye View** by **Bilawal Sidhu** and
**Sameh Khamis** at **[Halfpixel](https://halfpixel.ai)**, together with the
project's contributors.

- Source: <https://github.com/bilawalsidhu/gods-eye-view>
- Official site: <https://godseyeview.ai>
- Version used: commit `2bfa38465311a67ec61015ae8a14cb2393313820`
- This repository contains none of God's Eye View's code. The add-on's
  Dockerfile downloads that commit when Home Assistant builds the add-on, and
  the downloaded copy keeps the project's own `LICENSE`,
  `THIRD_PARTY_NOTICES.md` and `DATA_SOURCES.md`.
- Nothing in God's Eye View's code is changed. At runtime the add-on's proxy
  rewrites URL paths in served responses so the app works under Home
  Assistant Ingress, and allows same-origin framing.

God's Eye View is released under the MIT License:

> MIT License
>
> Copyright (c) 2026 Bilawal Sidhu
>
> Permission is hereby granted, free of charge, to any person obtaining a copy
> of this software and associated documentation files (the "Software"), to deal
> in the Software without restriction, including without limitation the rights
> to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
> copies of the Software, and to permit persons to whom the Software is
> furnished to do so, subject to the following conditions:
>
> The above copyright notice and this permission notice shall be included in all
> copies or substantial portions of the Software.
>
> THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
> IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
> FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
> AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
> LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
> OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
> SOFTWARE.

## Data and services

God's Eye View's MIT license covers its source code only, not data. Its
bundled datasets and the live feeds it reads belong to their providers and
carry their own terms, which are listed in the project's
[DATA_SOURCES.md](https://github.com/bilawalsidhu/gods-eye-view/blob/main/DATA_SOURCES.md)
and LICENSE. Some are **non-commercial only**, including the TeleGeography
submarine cable map (CC BY-NC-SA 3.0) and the Bhote Koshi flood scene imagery
(CC BY-NC 4.0). The free Cesium ion Community plan is for eligible personal,
non-commercial use. This add-on is meant for personal home use. The app's
own "Data attribution" credits stay visible.

Third-party software that God's Eye View depends on is listed in its
`THIRD_PARTY_NOTICES.md` and `package-lock.json`.

## Trademarks

God's Eye View™ is a trademark of Metaversity LLC, used under license by
Halfpixel, Inc. LCARS and Star Trek are trademarks of Paramount / CBS Studios.
This is an unofficial, non-commercial fan project. It is not affiliated with,
sponsored by or endorsed by any of these companies; the names are used only to
describe what the add-on runs and the dashboard style it fits. For the
official God's Eye View, use <https://godseyeview.ai>.

The add-on's icon and logo are original artwork made for this repository.
