#!/bin/bash
# .env Secret Shamer - Because your API keys deserve better than GitHub fame

# Colors for maximum shame visibility
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# The shame-o-meter: patterns that scream "I contain secrets!"
SHAME_PATTERNS=(
    "API_KEY"
    "SECRET_KEY"
    "PASSWORD"
    "TOKEN"
    "PRIVATE_KEY"
    "DATABASE_URL"
    "AWS_"
    "GOOGLE_"
    "FACEBOOK_"
    "TWITTER_"
)

# Check if .env exists (spoiler: it shouldn't in git)
if [[ ! -f ".env" ]]; then
    echo -e "${GREEN}No .env file found. You're safe from public humiliation!${NC}"
    exit 0
fi

# The moment of truth
SHAME_COUNT=0
SHAME_FOUND=false

echo -e "${YELLOW}🔍 Scanning .env for career-limiting secrets...${NC}"
echo ""

while IFS= read -r line || [[ -n "$line" ]]; do
    # Skip empty lines and comments
    [[ -z "$line" ]] && continue
    [[ "$line" =~ ^# ]] && continue
    
    for pattern in "${SHAME_PATTERNS[@]}"; do
        if [[ "$line" =~ ${pattern} ]]; then
            SHAME_FOUND=true
            SHAME_COUNT=$((SHAME_COUNT + 1))
            
            # Extract the key name for extra shame
            key=$(echo "$line" | cut -d'=' -f1)
            
            echo -e "${RED}🚨 SHAME ALERT! Found: ${key}${NC}"
            echo -e "   Your secret wants to stay secret. Git ignore it!"
            echo ""
            break
        fi
    done
done < ".env"

# Deliver the verdict
if [[ "$SHAME_FOUND" = true ]]; then
    echo -e "${RED}════════════════════════════════════════${NC}"
    echo -e "${RED}SHAME LEVEL: ${SHAME_COUNT} secrets exposed${NC}"
    echo -e "${RED}Your .env file is basically a public resume of bad practices.${NC}"
    echo -e "${YELLOW}💡 Pro tip: Add .env to .gitignore before committing!${NC}"
    exit 1
else
    echo -e "${GREEN}✅ No obvious secrets found. But still, add .env to .gitignore!${NC}"
    exit 0
fi
