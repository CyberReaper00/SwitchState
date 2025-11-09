# ===============> Configs for the root user
# Powershell config
rm -rf /root/.config/powershell
mkdir /root/.config/powershell
ln -sf /home/nixos/nixos/user_configs/pwsh_config/* /root/.config/powershell
chown -h root:root /root/.config/powershell

# Nvim config
rm -rf /root/.config/nvim
mkdir /root/.config/nvim
ln -sf /home/nixos/nixos/user_configs/nvim_config/* /root/.config/nvim
chown -h root:root /root/.config/nvim

# GTK config 
rm -rf /root/.config/gtk-3.0
mkdir /root/.config/gtk-3.0
ln -sf /home/nixos/nixos/user_configs/settings.ini /root/.config/gtk-3.0/settings.ini
chown root:root /root/.config/gtk-3.0/settings.ini

# ===============> Configs for the nixos user
# Powershell config
rm -rf /home/nixos/.config/powershell
mkdir /home/nixos/.config/powershell
ln -sf /home/nixos/nixos/user_configs/pwsh_config/* /home/nixos/.config/powershell
chown -h nixos:users /home/nixos/.config/powershell

# Nvim config
rm -rf /home/nixos/.config/nvim
mkdir /home/nixos/.config/nvim
ln -sf /home/nixos/nixos/user_configs/nvim_config/* /home/nixos/.config/nvim
chown -h nixos:users /home/nixos/.config/nvim

install -m 755 -o nixos -g users /home/nixos/nixos/scripts/sysinfo.ps1 /home/nixos/.sysinfo.ps1
install -m 755 -o nixos -g users /home/nixos/nixos/scripts/brightness_controller.ps1 /home/nixos/.brightness_controller.ps1

# Custom .desktop files
mkdir -p /home/nixos/.local/share/applications
ln -sf /home/nixos/nixos/scripts/launcher_scripts/* /home/nixos/.local/share/applications
chown nixos:users /home/nixos/.local/share/applications
