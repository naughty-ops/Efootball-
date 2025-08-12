#!/data/data/com.termux/files/usr/bin/bash

# Phonebook (consistent with previous rounds)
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
  ["Advaith TM"]="919847685202"
  ["Sreeraj"]="919567383801"
  ["Babbill"]="918606054501"
  ["Shibin"]="919037506635"
)

# Hypothetical Round 6 Matches (rotated pairings)
declare -A pairs=(
  # Group A
  ["Babbill"]="Advaith TM"
  ["Advaith TM"]="Babbill"
  ["Fazil"]="Farhan"
  ["Farhan"]="Fazil"
  # Group B
  ["Midhlaj"]="Mirsab"
  ["Mirsab"]="Midhlaj"
  ["Athul"]="Agraj"
  ["Agraj"]="Athul"
  # Group C
  ["Shibin"]="Vishnu"
  ["Vishnu"]="Shibin"
  ["Sreeraj"]="Razal"
  ["Razal"]="Sreeraj"
  # Group D
  ["Arjun"]="Riswan"
  ["Riswan"]="Arjun"
  ["Abhinav"]="Anshad"
  ["Anshad"]="Abhinav"
  # Group E
  ["Shybin"]="Sayooj"
  ["Sayooj"]="Shybin"
  ["Muhsin"]="Shajeeh"
  ["Shajeeh"]="Muhsin"
)

# Tournament-style message
for player in "${!pairs[@]}"; do
  opponent="${pairs[$player]}"
  number="${players[$player]}"

  message=$(echo -e "🎮 *KNOCKOUT PHASE* 🎮\n\n⚔️ *$player* vs *$opponent*\n🏆 *Round 6 | Elimination*\n⏰ *Deadline:* 48 Hours\n\n🔥 _Lose and you're out!_ \n💎 Winner advances to finals\n\n⚽ Give it your all!\n\n— Tournament HQ")

  url="https://wa.me/$number?text=$(echo "$message" | sed 's/ /%20/g' | sed 's/\n/%0A/g')"
  termux-open-url "$url"
  sleep 10  # Extra delay for critical round
done
