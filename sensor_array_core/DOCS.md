# Sensor Array Core

Runs [God's Eye View](https://github.com/bilawalsidhu/gods-eye-view) on the
Home Assistant host. God's Eye View is by Bilawal Sidhu and Sameh Khamis at
Halfpixel and the project's contributors (MIT License); this add-on only
packages it. Official site: <https://godseyeview.ai>. It's a
live 3D globe of public flights, ships, satellites, earthquakes, fires,
weather and public cameras. The add-on serves it through **Ingress**, so it
works anywhere you can open Home Assistant, including through Home Assistant
Cloud, and it can be embedded in a dashboard.

## Use

- Open it from the sidebar (**Long Range Sensors**) or the add-on's
  **Open Web UI** button.
- To embed it in a dashboard, use a Webpage card pointed at this add-on's
  Ingress address (the address the Open Web UI button opens).

## Options

All keys are optional. With none set you get satellite imagery, live flights,
military traffic, satellites, earthquakes, weather, radio and public cameras.

| Option | Turns on |
| --- | --- |
| `cesium_ion_token` | Google Photorealistic 3D cities and world terrain (free Cesium ion account, personal non-commercial use) |
| `aisstream_api_key` | Live ships |
| `firms_map_key` | Live active fires (NASA FIRMS) |
| `tomtom_api_key` | Live traffic flow speeds |
| `opensky_client_id` / `opensky_client_secret` | More flight-polling credits |
| `node_memory_mb` | Heap cap for the app's Node server (default 1024 MB) |

The Cesium token is compiled into the app's web bundle. When you set or
change it, the next start rebuilds the app, which takes several minutes on a
Raspberry Pi. The result is cached, so later restarts are fast.

The app's in-app **POWER UP** key panel isn't available in this add-on. Set
keys here instead.

## How it works

The add-on runs God's Eye View's production preview server on
`127.0.0.1:4173` behind an nginx proxy on the Ingress port. God's Eye View
requests its files and API routes from the site root, so the proxy rewrites
those paths to include the Ingress prefix. It also relaxes the app's framing
rule from "never" to "same origin", so a Home Assistant dashboard can embed
it. Only the Supervisor's Ingress proxy can reach the add-on, so only users
signed in to Home Assistant can use it.

## Caveats

- God's Eye View is an exploratory visualization of public and third-party
  data. Data can be delayed, incomplete, modeled or wrong. Don't use it for
  navigation, emergencies or other safety decisions.
- Each data provider has its own terms; see the project's DATA_SOURCES.md.
  Some bundled datasets, and the free Cesium ion plan, are for personal,
  non-commercial use only.
- Unofficial fan project. God's Eye View™ is a trademark of Metaversity LLC,
  used under license by Halfpixel, Inc.; LCARS and Star Trek are trademarks of
  Paramount / CBS Studios. Not affiliated with or endorsed by any of them. See
  NOTICE.md in the repository for the full credits and license notices.
- The globe renders in your browser with WebGL. Wall tablets and older phones
  may struggle.
