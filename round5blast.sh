#!/data/data/com.termux/files/usr/bin/bash

# Phonebook (updated with all players)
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
  ["Advaith TM"]="919847685202"  # Fixed spelling from PDF
  ["Sreeraj"]="919567383801"
  ["Babbill"]="918606054501"
  ["Shibin"]="919037506635"
)

# Round 5 Matches (corrected pairings)
declare -A pairs=(
  # Group A
  ["Babbill"]="Fazil"
  ["Fazil"]="Babbill" 
  ["Farhan"]="Advaith TM"
  ["Advaith TM"]="Farhan"
  # Group B
  ["Midhlaj"]="Athul"
  ["Athul"]="Midhlaj"
  ["Agraj"]="Mirsab"
  ["Mirsab"]="Agraj"
  # Group C  
  ["Shibin"]="Sreeraj"
  ["Sreeraj"]="Shibin"
  ["Vishnu"]="Razal"
  ["Razal"]="Vishnu"
  # Group D
  ["Arjun"]="Abhinav"
  ["Abhinav"]="Arjun"
  ["Anshad"]="Riswan"
  ["Riswan"]="Anshad"
  # Group E
  ["Shybin"]="Muhsin"
  ["Muhsin"]="Shybin"
  ["Shajeeh"]="Sayooj"
  ["Sayooj"]="Shajeeh"
)

# Send notifications
for player in "${!pairs[@]}"; do
  opponent="${pairs[$player]}"
  number="${players[$player]}"
  
  # Enhanced message with bold formatting
  message=$(echo -e "🎮 *MATCH ALERT* 🎮\n\n⚔️ *$player* vs *$opponent*\n🏆 *Round 5 | Group Stage*\n⏰ *Deadline:* Tomorrow 7:30 PM\n\n🔥 _Last chance to score points!_ \n🎯 Winner gets tournament advantage\n\n⚽ Good luck!\n\n— Tournament HQ")

  url="https://wa.me/$number?text=$(echo "$message" | sed 's/ /%20/g' | sed 's/\n/%0A/g' | sed "s/'/%27/g")"
  termux-open-url "$url"
  sleep 8  # Increased delay to avoid flooding
done
