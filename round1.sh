#!/data/data/com.termux/files/usr/bin/bash

# Define matches and player numbers
declare -A players=(
  ["Agraj"]="919207516227"
  ["Razal"]="919946899892"
  ["Sayooj"]="918848367352"
  ["Anshad"]="918078714327"
  ["Athul"]="919744398012"
  ["Vishnu"]="919562346077"
  ["Abhinav"]="918075320930"
  ["Shajeeh"]="919995661924"
  ["Muhsin"]="918848363602"
  ["Midhlaj"]="918075774367"
  ["Shybin"]="917994956722"
  ["Fazil"]="916238577968"
  ["Riswan"]="918590281093"
  ["Mirsab"]="918590951651"
  ["Farhan"]="918606710605"
  ["Arjun"]="918590184877"
  ["Adwaith TM"]="919847685202"
  ["Sreeraj"]="919567383801"
  ["Babbill"]="918606054501"
  ["Shibin"]="919037506635"
)

# Define match pairs for Round 1
declare -A pairs=(
  ["Babbill"]="Farhan"
  ["Farhan"]="Babbill"
  ["Adwaith TM"]="Fazil"
  ["Fazil"]="Adwaith TM"
  ["Midhlaj"]="Agraj"
  ["Agraj"]="Midhlaj"
  ["Mirsab"]="Athul"
  ["Athul"]="Mirsab"
  ["Shibin"]="Vishnu"
  ["Vishnu"]="Shibin"
  ["Razal"]="Sreeraj"
  ["Sreeraj"]="Razal"
  ["Arjun"]="Anshad"
  ["Anshad"]="Arjun"
  ["Riswan"]="Abhinav"
  ["Abhinav"]="Riswan"
  ["Shybin"]="Shajeeh"
  ["Shajeeh"]="Shybin"
  ["Sayooj"]="Muhsin"
  ["Muhsin"]="Sayooj"
)

# Loop through each player
for player in "${!pairs[@]}"; do
  opponent="${pairs[$player]}"
  number="${players[$player]}"

  # Construct the message
  message=$(echo -e "🏆 *Tournament Match Alert!*\n\n👤 *Hello $player!*\n🎯 *Round 1 Match - Today vs $opponent*\n🕒 *Deadline: Before 7:00 PM*\n\n📢 *Match Rules:*\n\n⚔️ *Duration:* 8 minutes\n🎮 *Player Cards:* All types allowed\n⏳ *No Response:* Opponent inactive = forfeit\n📷 *Result Proof:* Send screenshot to group\n\n🔄 *Disconnect Policy:*\n• If 0–0 → Full rematch\n• If someone is leading → Resume match with same score (screenshot required)\n\n⚖️ *Note:* Admin decisions are final\n\n💪 *Good Luck & Play Fair!* ⚽")

  # Encode message and open WhatsApp
  url="https://wa.me/$number?text=$(echo $message | sed 's/ /%20/g' | sed 's/\n/%0A/g')"
  termux-open-url "$url"

  sleep 5
done
