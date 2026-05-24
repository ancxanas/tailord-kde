Name:          tailord-control
Version:       1.0
Release:       1%{?dist}
Summary:       QML module for tailord keyboard LED control

License:       GPL-2.0-or-later
URL:           https://github.com/YOUR_USER/tailord-kde
Source0:       %{name}-%{version}.tar.gz

BuildRequires: cmake
BuildRequires: extra-cmake-modules
BuildRequires: qt6-qtbase-devel
BuildRequires: qt6-qtdeclarative-devel
BuildRequires: kf6-kirigami-devel

%description
Standalone QML module providing TailordControl (C++) and ProfileGrid (QML)
for controlling keyboard LEDs through tailord's D-Bus API.
Usable from KDE Plasma applets or standalone via qmlscene.
Requires tailord service on the system bus.

%prep
%autosetup

%cmake_kf6

%cmake_build

%install
%cmake_install

%files
%{_qt6_qmldir}/com/tux/tailor/control/
