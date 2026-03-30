#!/bin/bash
# Claude Code Skill Loader — Setup Script
# https://github.com/eppicservices/claude-skill-loader

set -e

SKILLS_DIR="$HOME/.claude/skills"
INACTIVE_DIR="$HOME/.claude/skills-inactive"
LOADER_DIR="$SKILLS_DIR/skill-loader"

echo "╔══════════════════════════════════════╗"
echo "║   Claude Code Skill Loader Setup     ║"
echo "╚══════════════════════════════════════╝"
echo ""

# Check if skills directory exists
if [ ! -d "$SKILLS_DIR" ]; then
    echo "❌ No skills directory found at $SKILLS_DIR"
    echo "   Install some Claude Code skills first, then re-run this script."
    exit 1
fi

# Count current skills
SKILL_COUNT=$(ls -d "$SKILLS_DIR"/*/ 2>/dev/null | wc -l | tr -d ' ')
echo "Found $SKILL_COUNT skills in $SKILLS_DIR"
echo ""

# Create inactive directory
mkdir -p "$INACTIVE_DIR"
echo "✅ Created $INACTIVE_DIR"

# Install the skill loader
mkdir -p "$LOADER_DIR"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
if [ -f "$SCRIPT_DIR/SKILL.md" ]; then
    cp "$SCRIPT_DIR/SKILL.md" "$LOADER_DIR/SKILL.md"
else
    echo "⚠️  SKILL.md not found in script directory. Download it manually:"
    echo "   curl -o $LOADER_DIR/SKILL.md https://raw.githubusercontent.com/eppicservices/claude-skill-loader/main/SKILL.md"
fi
echo "✅ Installed skill-loader"
echo ""

# Interactive deactivation
echo "Which skill categories would you like to deactivate?"
echo "(They'll still be available on-demand via the Skill Loader)"
echo ""

# Google Workspace
GWS_COUNT=$(ls -d "$SKILLS_DIR"/gws-*/ 2>/dev/null | wc -l | tr -d ' ')
if [ "$GWS_COUNT" -gt 0 ]; then
    read -p "  Deactivate Google Workspace skills? ($GWS_COUNT found) [y/N] " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        mv "$SKILLS_DIR"/gws-*/ "$INACTIVE_DIR/" 2>/dev/null && echo "  ✅ Moved $GWS_COUNT gws-* skills"
    fi
fi

# Recipes
RECIPE_COUNT=$(ls -d "$SKILLS_DIR"/recipe-*/ 2>/dev/null | wc -l | tr -d ' ')
if [ "$RECIPE_COUNT" -gt 0 ]; then
    read -p "  Deactivate Google Workspace recipes? ($RECIPE_COUNT found) [y/N] " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        mv "$SKILLS_DIR"/recipe-*/ "$INACTIVE_DIR/" 2>/dev/null && echo "  ✅ Moved $RECIPE_COUNT recipe-* skills"
    fi
fi

# Personas
PERSONA_COUNT=$(ls -d "$SKILLS_DIR"/persona-*/ 2>/dev/null | wc -l | tr -d ' ')
if [ "$PERSONA_COUNT" -gt 0 ]; then
    read -p "  Deactivate persona skills? ($PERSONA_COUNT found) [y/N] " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        mv "$SKILLS_DIR"/persona-*/ "$INACTIVE_DIR/" 2>/dev/null && echo "  ✅ Moved $PERSONA_COUNT persona-* skills"
    fi
fi

# Microsoft/Outlook
MS_COUNT=$(ls -d "$SKILLS_DIR"/outlook-*/ "$SKILLS_DIR"/teams/ 2>/dev/null | wc -l | tr -d ' ')
if [ "$MS_COUNT" -gt 0 ]; then
    read -p "  Deactivate Microsoft/Outlook skills? ($MS_COUNT found) [y/N] " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        mv "$SKILLS_DIR"/outlook-*/ "$INACTIVE_DIR/" 2>/dev/null
        mv "$SKILLS_DIR"/teams/ "$INACTIVE_DIR/" 2>/dev/null
        echo "  ✅ Moved $MS_COUNT Microsoft skills"
    fi
fi

# Individual skills
echo ""
echo "Deactivate individual skills? (enter skill names, or 'done' to finish)"
while true; do
    read -p "  Skill name (or 'done'): " SKILL_NAME
    if [ "$SKILL_NAME" = "done" ] || [ -z "$SKILL_NAME" ]; then
        break
    fi
    if [ -d "$SKILLS_DIR/$SKILL_NAME" ]; then
        mv "$SKILLS_DIR/$SKILL_NAME" "$INACTIVE_DIR/"
        echo "  ✅ Deactivated $SKILL_NAME"
    else
        echo "  ⚠️  Skill '$SKILL_NAME' not found in $SKILLS_DIR"
    fi
done

# Summary
ACTIVE_COUNT=$(ls -d "$SKILLS_DIR"/*/ 2>/dev/null | wc -l | tr -d ' ')
INACTIVE_COUNT=$(ls -d "$INACTIVE_DIR"/*/ 2>/dev/null | wc -l | tr -d ' ')

echo ""
echo "═══════════════════════════════════════"
echo "  Setup complete!"
echo "  Active skills:   $ACTIVE_COUNT"
echo "  Inactive skills: $INACTIVE_COUNT (available on-demand)"
echo ""
echo "  The Skill Loader will auto-detect when you need"
echo "  an inactive skill and load it for you."
echo ""
echo "  Restart Claude Code for changes to take effect."
echo "═══════════════════════════════════════"
