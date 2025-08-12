#!/data/data/com.termux/files/usr/bin/bash

# Enhanced Phonebook with validation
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

# Round 4 Match Pairings from PDF
declare -A pairs=(
  # Group A
  ["Farhan"]="Babbill"
  ["Babbill"]="Farhan"
  ["Fazil"]="Adwaith TM"
  ["Adwaith TM"]="Fazil"
  # Group B
  ["Agraj"]="Midhlaj"
  ["Midhlaj"]="Agraj"
  ["Athul"]="Mirsab"
  ["Mirsab"]="Athul"
  # Group C
  ["Vishnu"]="Shibin"
  ["Shibin"]="Vishnu"
  ["Sreeraj"]="Razal"
  ["Razal"]="Sreeraj"
  # Group D
  ["Anshad"]="Arjun"
  ["Arjun"]="Anshad"
  ["Abhinav"]="Riswan"
  ["Riswan"]="Abhinav"
  # Group E
  ["Shajeeh"]="Shybin"
  ["Shybin"]="Shajeeh"
  ["Muhsin"]="Sayooj"
  ["Sayooj"]="Muhsin"
)

# Configuration
WAIT_TIME=15  # Seconds between messages to avoid rate limiting
MAX_RETRIES=3  # Maximum retry attempts for failed sends
LOG_FILE="round4_send.log"  # Log file path

# Initialize log file
echo "Round 4 Match Notification Log - $(date)" > "$LOG_FILE"
echo "======================================" >> "$LOG_FILE"

# Function to send message with retries
send_message() {
  local player=$1
  local opponent=$2
  local number=$3
  local attempt=1
  local success=0
  
  # Format message with proper escaping
  local message=$(printf "🎮 *MATCH ALERT* (Round 4)\n\n👑 *%s* vs *%s*\n\n⚔️ Time to battle! Submit your result when ready.\n\nGood luck! 🍀" "$player" "$opponent")
  local encoded_message=$(echo "$message" | sed 's/ /%20/g;s/\\n/%0A/g;s/*/%2A/g;s/🎮/%F0%9F%8E%AE/g;s/👑/%F0%9F%91%91/g;s/⚔️/%E2%9A%94%EF%B8%8F/g;s/🍀/%F0%9F%8D%80/g')
  local url="https://wa.me/$number?text=$encoded_message"
  
  while [ $attempt -le $MAX_RETRIES ] && [ $success -eq 0 ]; do
    echo "Attempt $attempt for $player..." | tee -a "$LOG_FILE"
    
    if termux-open-url "$url"; then
      echo "SUCCESS: Sent to $player ($number) at $(date)" >> "$LOG_FILE"
      success=1
      sleep "$WAIT_TIME"
    else
      echo "FAILED attempt $attempt for $player" >> "$LOG_FILE"
      ((attempt++))
      sleep 10  # Wait before retry
    fi
  done
  
  if [ $success -eq 0 ]; then
    echo "CRITICAL: Failed all attempts for $player" >> "$LOG_FILE"
  fi
}

# Main sending loop with validation
for player in "${!pairs[@]}"; do
  opponent="${pairs[$player]}"
  number="${players[$player]}"
  
  # Validate player exists in phonebook
  if [ -z "$number" ]; then
    echo "WARNING: No number found for player '$player'" | tee -a "$LOG_FILE"
    continue
  fi
  
  # Validate opponent exists
  if [ -z "$opponent" ]; then
    echo "WARNING: No opponent found for player '$player'" | tee -a "$LOG_FILE"
    continue
  fi
  
  echo "Processing $player vs $opponent..." | tee -a "$LOG_FILE"
  send_message "$player" "$opponent" "$number"
done

echo "Notification process completed. Check $LOG_FILE for details."
