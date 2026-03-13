# TOOLS.md - Local Notes

Skills define _how_ tools work. This file is for _your_ specifics — the stuff that's unique to your setup.

## What Goes Here

Things like:

- Camera names and locations
- SSH hosts and aliases
- Preferred voices for TTS
- Speaker/room names
- Device nicknames
- Anything environment-specific

## Examples

```markdown
### Cameras

- living-room → Main area, 180° wide angle
- front-door → Entrance, motion-triggered

### SSH

- home-server → 192.168.1.100, user: admin

### TTS

- Preferred voice: "Nova" (warm, slightly British)
- Default speaker: Kitchen HomePod
```

## Why Separate?

Skills are shared. Your setup is yours. Keeping them apart means you can update skills without losing your notes, and share skills without leaking your infrastructure.

---

### Email / Microsoft Graph API

User: bjones@wavewelcome.com

**Reading emails:**
- Can access emails via Microsoft Graph API
- Can search, read emails

**Sending emails:**
- Use script: `~/.openclaw/scripts/send-email-graph.sh`
- Usage: `./send-email-graph.sh "Subject" "<html>body</html>" "to@email.com"`
- Or execute via curl to Graph API /sendMail endpoint

### Freshdesk

- API Key available in credentials
- Can read tickets, companies, create tickets
- Company ID for Corenic Construction Group: 157001299483

### Credentials Location
- `~/.openclaw/credentials/freshdesk.json` - Freshdesk API key
