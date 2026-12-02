mkdir -p /mnt/rhel
mount -o ro /dev/sr0 /mnt/rhel
cat > /etc/yum.repos.d/rhel-dvd.repo <<'EOF'
[dvd-BaseOS]
name=RHEL 9.6 DVD BaseOS
baseurl=file:///mnt/rhel/BaseOS
gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-redhat-release
[dvd-AppStream]
name=RHEL 9.6 DVD AppStream
baseurl=file:///mnt/rhel/AppStream
gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-redhat-release
EOF
dnf repolist
dnf install -y ansible-core git vim-enhanced
ansible --version
