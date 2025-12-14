#!/bin/bash
# WSL에서 Windows용 DLL 빌드 스크립트

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "=== blueMSX-libretro Windows DLL 빌드 ==="
echo ""

# MinGW-w64 확인
if ! command -v x86_64-w64-mingw32-gcc &> /dev/null; then
    echo "MinGW-w64가 설치되어 있지 않습니다."
    echo ""
    echo "Ubuntu/Debian 기반 WSL의 경우 다음 명령으로 설치하세요:"
    echo "  sudo apt-get update"
    echo "  sudo apt-get install -y build-essential mingw-w64"
    echo ""
    echo "설치 후 이 스크립트를 다시 실행하세요."
    exit 1
fi

echo "빌드 환경 확인 완료"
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





