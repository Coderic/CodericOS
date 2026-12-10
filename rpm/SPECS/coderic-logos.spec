Name:           coderic-logos
Version:        45
Release:        1
Summary:        Marca visual mock de CodericOS (fondos, GDM, login, GRUB)
License:        MIT
URL:            https://github.com/Coderic/CodericOS
BuildArch:      noarch
Source0:        wallpaper.svg
Source1:        wallpaper.png
Source2:        logo-gdm.svg
Source3:        logo-gdm.png
Source4:        logo-login.svg
Source5:        logo-login.png
Source6:        logo-grub.png
Source7:        codericos.xml
Source8:        theme.txt
Source9:        zz60-codericos-background.gschema.override

%description
Assets de marca mock para CodericOS: wallpaper, logos de GDM y login,
y tema GRUB mínimo. No sustituye fedora-logos ni usa marcas de Fedora.
Las rutas de instalación son estables; el diseño final reemplaza los
archivos sin cambiar el empaquetado.

%prep
cp -a %{SOURCE0} %{SOURCE1} %{SOURCE2} %{SOURCE3} %{SOURCE4} .
cp -a %{SOURCE5} %{SOURCE6} %{SOURCE7} %{SOURCE8} %{SOURCE9} .

%install
install -D -m 0644 wallpaper.svg %{buildroot}/usr/share/backgrounds/codericos/wallpaper.svg
install -D -m 0644 wallpaper.png %{buildroot}/usr/share/backgrounds/codericos/wallpaper.png
install -D -m 0644 codericos.xml %{buildroot}/usr/share/gnome-background-properties/codericos.xml
install -D -m 0644 logo-gdm.svg %{buildroot}/usr/share/codericos/pixmaps/logo-gdm.svg
install -D -m 0644 logo-gdm.png %{buildroot}/usr/share/codericos/pixmaps/logo-gdm.png
install -D -m 0644 logo-login.svg %{buildroot}/usr/share/codericos/pixmaps/logo-login.svg
install -D -m 0644 logo-login.png %{buildroot}/usr/share/codericos/pixmaps/logo-login.png
install -D -m 0644 logo-grub.png %{buildroot}/usr/share/codericos/pixmaps/logo-grub.png
install -D -m 0644 theme.txt %{buildroot}/usr/share/grub/themes/codericos/theme.txt
install -D -m 0644 logo-grub.png %{buildroot}/usr/share/grub/themes/codericos/logo-grub.png
install -D -m 0644 zz60-codericos-background.gschema.override \
  %{buildroot}/usr/share/glib-2.0/schemas/zz60-codericos-background.gschema.override

%files
/usr/share/backgrounds/codericos/
/usr/share/gnome-background-properties/codericos.xml
/usr/share/codericos/pixmaps/
/usr/share/grub/themes/codericos/
/usr/share/glib-2.0/schemas/zz60-codericos-background.gschema.override

%changelog
* Thu Dec 10 2026 Coderic <coderic@coderic.org> - 45-1
- Paquete mock inicial: wallpaper, GDM, login, GRUB y override gsettings
