Name:           coderic-repos
Version:        45
Release:        14
Summary:        Repositorios de CodericOS
License:        MIT
URL:            https://github.com/Coderic/CodericOS
BuildArch:      noarch
Source0:        coderic.repo
Requires:       coderic-release = %{version}-%{release}

%description
Definición de repositorios de paquetes propios de CodericOS.

%prep
cp -a %{SOURCE0} .

%install
install -D -m 0644 coderic.repo %{buildroot}/etc/yum.repos.d/coderic.repo

%files
/etc/yum.repos.d/coderic.repo

%changelog
* Thu Dec 10 2026 Coderic <coderic@coderic.org> - 45-14
- Hello World Workstation
