# The Sway configuration file in ~/.config/sway/config calls this script.
# You should see changes to the status bar after saving this script.
# If not, do "killall swaybar" and $mod+Shift+c to reload the configuration.

# Produces "21 days", for example
uptime_formatted=$(uptime | cut -d ',' -f1  | cut -d ' ' -f4,5)

# The abbreviated weekday (e.g., "Sat"), followed by the ISO-formatted date
# like 2018-10-06 and the time (e.g., 14:01)
date_formatted=$(date "+%a %F %H:%M")

# Get the Linux version but remove the "-1-ARCH" part
linux_version=$(uname -r | cut -d '-' -f1)

# Returns the battery status: "Full", "Discharging", or "Charging".
battery_status_percentage=$(upower -i $(upower -e | grep 'BAT') | grep -E "percentage" | awk '{print $2}')

echo_battery() {
	if [ "$1" = "Charging" ]; then
		echo 🗲
	elif [ "$1" = "Discharging" ]; then
		if [ $battery_status_percentage -gt 40 ]; then
			echo 🔋 
		else
			echo 🪫
		fi
	fi
}

echo_audio_volume() {
	if [ $1 -gt 50 ]; then
		echo 🕪
	elif [ $1 -gt 0 ]; then
		echo 🕩
	else
		echo 🕨 
	fi
}

battery_status=$( echo_battery $(cat /sys/class/power_supply/BAT0/status))

audio_volume=$(pamixer --get-volume)

audio_volume_icon=$(echo_audio_volume $audio_volume)

internet=$(ip l show | grep wlp4s0 | awk '{print $9}')

brightness=$(brightnessctl | grep -oP '\([0-9]+%\)' | tr -d '()')

# Emojis and characters for the status bar
# 💎 💻 💡 🔌 ⚡ 📁 \|
echo $internet 🌐 '|' $uptime_formatted ↑ '|' $linux_version 🐧 '|' $audio_volume% $audio_volume_icon '|' $brightness 🔆 '|' $battery_status_percentage $battery_status '|' $date_formatted

