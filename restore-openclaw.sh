#!/bin/bash
# OpenClaw Restore Script
# Usage: ./restore-openclaw.sh

REPO_URL="https://github.com/bjonesww/openclaw-backup.git"
BACKUP_DIR="/tmp/openclaw-restore"
WORKSPACE_DIR="$HOME/.openclaw/workspace"
SCRIPTS_DIR="$HOME/.openclaw/scripts"

echo "Cloning backup repository..."
git clone "$REPO_URL" "$BACKUP_DIR"

echo "Restoring workspace files..."
mkdir -p "$WORKSPACE_DIR"
cp -r "$BACKUP_DIR"/* "$WORKSPACE_DIR"/

echo "Restoring scripts..."
mkdir -p "$SCRIPTS_DIR"

# Recreate email script
cat > "$SCRIPTS_DIR/send-email-graph.sh" << 'EOF'
#!/bin/bash
SUBJECT="$1"
BODY="$2"
TO="$3"

TENANT_ID="${TENANT_ID}"
CLIENT_ID="${CLIENT_ID}"
CLIENT_SECRET="${CLIENT_SECRET}"

TOKEN_RESPONSE=$(curl -s -X POST "https://login.microsoftonline.com/${TENANT_ID}/oauth2/v2.0/token" \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "client_id=${CLIENT_ID}" \
  -d "scope=https://graph.microsoft.com/.default" \
  -d "client_secret=${CLIENT_SECRET}" \
  -d "grant_type=client_credentials")

ACCESS_TOKEN=$(echo "$TOKEN_RESPONSE" | jq -r .access_token)

curl -s -X POST "https://graph.microsoft.com/v1.0/users/bjones@wavewelcome.com/sendMail" \
  -H "Authorization: Bearer ${ACCESS_TOKEN}" \
  -H "Content-Type: application/json" \
  -d "{
    \"message\": {
      \"subject\": \"${SUBJECT}\",
      \"body\": {
        \"contentType\": \"HTML\",
        \"content\": \"${BODY}\"
      },
      \"toRecipients\": [
        {
          \"emailAddress\": {
            \"address\": \"${TO}\"
          }
        }
      ]
    }
  }"
echo "Email sent"
EOF

chmod +x "$SCRIPTS_DIR/send-email-graph.sh"

# Recreate credentials file
mkdir -p "$HOME/.openclaw/credentials"
echo '{"api_key":"'${FRESHDESK_API_KEY}'"}' > "$HOME/.openclaw/credentials/freshdesk.json"

echo "Restore complete!"
