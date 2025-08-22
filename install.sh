#!/bin/bash

# ---------------- CONFIGURAÇÃO ----------------

APP_NAME="OmniDiskSweeper"
DMG_FILE="${APP_NAME}.dmg"
GITHUB_USER="heltonsales1982"
REPO="Cockpit_Installer"
TAG="v1.0.0"
DMG_URL="https://github.com/${GITHUB_USER}/${REPO}/releases/download/${TAG}/${APP_NAME}-1.15.1b.dmg"
MOUNT_POINT="/Volumes/${APP_NAME}"
TMP_DMG="/tmp/${DMG_FILE}"

# ---------------- EXIBIR TÍTULO ----------------
echo ""
echo "🚀 Instalador automático para ${APP_NAME}"
echo "📦 Baixando de: $DMG_URL"
echo ""

# ---------------- DOWNLOAD ----------------
echo "🔽 Baixando .dmg..."
curl -L "$DMG_URL" -o "$TMP_DMG"
if [ $? -ne 0 ]; then
  echo "❌ Falha ao baixar o DMG. Verifique a URL."
  exit 1
fi

# ---------------- MONTAGEM ----------------
echo "💿 Montando imagem..."
hdiutil attach "$TMP_DMG" -mountpoint "$MOUNT_POINT" -nobrowse -quiet
if [ $? -ne 0 ]; then
  echo "❌ Falha ao montar a imagem."
  exit 1
fi

# ---------------- INSTALAÇÃO ----------------
echo "📂 Copiando ${APP_NAME}.app para /Applications..."
APP_SOURCE=$(find "$MOUNT_POINT" -maxdepth 1 -type d -name "${APP_NAME}.app" | head -n 1)

if [ -d "$APP_SOURCE" ]; then
  cp -R "$APP_SOURCE" /Applications/
  echo "✅ Aplicativo instalado com sucesso!"
else
  echo "❌ ${APP_NAME}.app não encontrado no DMG."
  hdiutil detach "$MOUNT_POINT" -quiet
  exit 1
fi

# ---------------- DESMONTAGEM ----------------
echo "🧹 Desmontando imagem..."
hdiutil detach "$MOUNT_POINT" -quiet

# ---------------- LIMPEZA ----------------
echo "🧼 Removendo o DMG temporário..."
rm -f "$TMP_DMG"

echo ""
echo "🎉 Instalação concluída! Você pode abrir o ${APP_NAME} pelo Launchpad ou Spotlight."
