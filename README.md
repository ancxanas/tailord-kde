# tailord-kde

Standalone QML module for controlling keyboard LEDs through tailord's D-Bus API,
with a minimal KDE Plasma integration layer.

## Architecture

```
tailord-kde/
├── module/com.tux.tailor.control/   ← standalone QML module (any app can import it)
├── patches/powerdevil/              ← thin QML-only KDE Plasma patch (~30 lines)
└── packaging/                       ← Fedora RPM spec
```

## Components

### `TailordControl` (C++, QML_ELEMENT)

- `profiles` — list of available profile names (fetched from tailord via `ListProfiles()`)
- `activeProfile` — currently active profile (fetched via `GetActiveProfileName()`)
- `setActiveProfile(name)` — switch profile + `Reload()` to apply to hardware
- `reload()` — push current profile to hardware (useful for external changes)
- `overrideColor(r, g, b)` — override LEDs with custom RGB (JSON)

### `ProfileGrid` (QML)

Pure-presentation 3-column tile grid. Renders each profile name with a color strip.
No D-Bus dependency.

```
ProfileGrid {
    model: tailord.profiles          // string[] of profile names
    activeProfile: tailord.activeProfile
    onProfileClicked: (name) => tailord.setActiveProfile(name)
}
```

### KDE patch

Just 2 QML files patched — no C++ changes to KDE code:

- `KeyboardColorItem.qml` (~30 lines) — imports `com.tux.tailor.control`, instantiates `TailordControl` + `ProfileGrid`
- `PopupDialog.qml` — same 2 separators (Kirigami.Separator) between sections

## Build & Install

### Standalone module

```bash
mkdir build && cd build
cmake /path/to/module/com.tux.tailor.control \
  -DCMAKE_INSTALL_PREFIX=/usr \
  -DCMAKE_BUILD_TYPE=Release \
  -DBUILD_SHARED_LIBS=ON
cmake --build .
sudo cmake --install .
```

Or via RPM:

```bash
rpmbuild -ba packaging/tailord-control.spec
```

### KDE patch

```bash
cp patches/powerdevil/*.patch ~/rpmbuild/SOURCES/
rpmbuild -ba powerdevil.spec  # after adding Patch references
sudo rpm -Uvh --force ~/rpmbuild/RPMS/.../powerdevil-*.rpm
kquitapp6 plasmashell && sleep 2 && kstart plasmashell
```

## Dependencies

- tailord (system service — Tuxedo hardware control)
- Qt6 Core, DBus, Qml, Quick
- KF6 Kirigami
- Extra CMake Modules (build only)

## Credits

Based on integration work for Acer Aspire A715-79G (Tongfang/Clevo keyboard)
running Fedora 44 with KDE Plasma 6.
