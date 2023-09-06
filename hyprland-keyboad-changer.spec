%global srcname checkupdate
%define debug_package %{nil}

Name:           hyprland-keyboard-changer
Version:        0.0.0
Release:        1%{?dist}
Summary:        Monitors and change the keyboard layout on Hyprland
Url:            https://pagure.io/%{srcname}
# Sources can be obtained by
# git clone https://pagure.io/checkupdate
# cd checkupdate
# tito build --tgz
License:        GPLv3


BuildRequires: systemd-rpm-macros

BuildArch:      noarch
Requires:	python3

Source0:        %{name}-%{version}.tar.gz

%description
Monitors and change the keyboard layout on Hyprlan

%prep
%autosetup

%build

%install
install -d $RPM_BUILD_ROOT%{_bindir}
install -m 755 hypr-change-keyboard-layout %{buildroot}%{_bindir}
install -m 755 hypr-get-keyboard-layout %{buildroot}%{_bindir}
install -m 755 wol-change-key-bright %{buildroot}%{_bindir}

%files
%{_bindir}/hypr-change-keyboard-layout
%{_bindir}/hypr-get-keyboard-layout

%post

%changelog
