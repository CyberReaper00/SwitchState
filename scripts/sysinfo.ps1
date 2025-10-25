xset s off
xset -dpms
xset s noblank

while ($true) {
    $wifi = (nmcli -t -f active,ssid dev wifi | grep '^yes' | ForEach-Object {
		($_ -split ':')[1]
	})
    if ($wifi -eq $null) { $wifi = "N\A" }

	$date = date +'%A ═╬═ %d-%m-%y ═╬═ %I:%M:%S'
	$battery = cat /sys/class/power_supply/BAT0/capacity
	$bat_status = cat /sys/class/power_supply/BAT0/status
	$avg_cpu_temp = $(cat /sys/class/hwmon/hwmon4/temp1_input) / 1000

	$lang_value = xkb-switch
	if ($lang_value -match "pk") {
		$language = "URDU"
	} elseif ($lang_value -match "us") {
		$language = "ENG"
	}

    xsetroot -name "╠═══ $wifi ═══╬═══ $date ═══╣;╠═══ Battery: $battery% ═══╬═══ CPU: $avg_cpu_temp°C ═══╬═══ Language: $language ═══╣"

    Start-Sleep -Milliseconds 400
}
