#!/bin/bash
# WSL에서 Windows용 DLL 빌드 스크립트

set -e

# WSL 환경 확인
if [ -z "$WSL_DISTRO_NAME" ] && [ ! -f /proc/version ] || ! grep -q Microsoft /proc/version 2>/dev/null; then
    echo "이 스크립트는 WSL 환경에서 실행해야 합니다."
    echo "WSL 터미널을 열고 다시 시도하세요."
    exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "=== blueMSX-libretro Windows DLL 빌드 (WSL) ==="
echo ""

# MinGW-w64 확인
if ! command -v x86_64-w64-mingw32-gcc &> /dev/null; then
    echo "MinGW-w64가 설치되어 있지 않습니다."
    echo ""
    echo "다음 명령으로 설치하세요:"
    echo "  sudo apt-get update"
    echo "  sudo apt-get install -y build-essential mingw-w64"
    echo ""
    exit 1
fi

echo "빌드 환경 확인 완료"
echo "현재 디렉토리: $(pwd)"
echo "libretro.c 파일 확인:"
if [ -f "libretro.c" ]; then
    echo "  ✓ libretro.c 존재함"
    ls -lh libretro.c
else
    echo "  ✗ libretro.c 없음"
    echo "  파일 검색 중..."
    find . -name "libretro.c" -type f 2>/dev/null | head -5
fi
echo ""

# 빌드 시작
echo "빌드 시작..."
make -f Makefile.libretro platform=win

echo ""
echo "=== 빌드 완료 ==="
if [ -f "bluemsx_libretro.dll" ]; then
    echo "생성된 파일: bluemsx_libretro.dll"
    ls -lh bluemsx_libretro.dll
else
    echo "경고: bluemsx_libretro.dll 파일을 찾을 수 없습니다."
fi

