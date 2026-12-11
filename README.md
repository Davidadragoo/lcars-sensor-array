# LCARS Sensor Array

Home Assistant add-on repository for an LCARS-style dashboard.

## Add-ons

- **Sensor Array Core** *(0.1.0)*: runs **[God's Eye View](https://github.com/bilawalsidhu/gods-eye-view)**,
  a live 3D globe of public flight, ship, satellite and weather data, on the Home Assistant host. It's
  served through Ingress so it can be embedded in a dashboard panel. See
  [the add-on docs](sensor_array_core/DOCS.md).

## Credits

All of the hard work is God's Eye View, by **Bilawal Sidhu** and **Sameh Khamis** at
[Halfpixel](https://halfpixel.ai) and the project's contributors (MIT License). This repository only
packages it for Home Assistant. Official site: <https://godseyeview.ai>.

## Install

In Home Assistant: **Settings → Apps → App store → ⋮ → Repositories**, add
`https://github.com/Davidadragoo/lcars-sensor-array`.

## Terms

- The packaging in this repository is MIT-licensed ([LICENSE](LICENSE)). God's Eye View and the data
  it shows keep their own licenses and terms; some datasets are non-commercial only. See
  [NOTICE.md](NOTICE.md).
- Unofficial fan project. God's Eye View™ is a trademark of Metaversity LLC, used under license by
  Halfpixel, Inc.; LCARS and Star Trek are trademarks of Paramount / CBS Studios. This project isn't
  affiliated with or endorsed by any of them.
- God's Eye View is an exploratory visualization of public data. Data can be delayed, incomplete or
  wrong. Don't use it for navigation, emergencies or other safety decisions.
