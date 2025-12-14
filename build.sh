#!/bin/bash
# WSL에서 Windows DLL 빌드 스크립트

set -e

cd "$(dirname "$0")"

echo "=== blueMSX-libretro Windows DLL 빌드 ==="
echo ""

# MinGW-w64 확인
if ! command -v x86_64-w64-mingw32-gcc &> /dev/null; then
    echo "❌ MinGW-w64가 설치되어 있지 않습니다."
    echo ""
    echo "다음 명령으로 설치하세요:"
    echo "  sudo apt-get update"
    echo "  sudo apt-get install -y build-essential mingw-w64"
    echo ""
    exit 1
fi

# make 확인
if ! command -v make &> /dev/null; then
    echo "❌ make가 설치되어 있지 않습니다."
    echo ""
    echo "다음 명령으로 설치하세요:"
    echo "  sudo apt-get install -y build-essential"
    echo ""
    exit 1
fi

echo "✅ 빌드 환경 확인 완료"
echo ""

# 빌드 시작
echo "빌드 시작..."
echo ""

CC=x86_64-w64-mingw32-gcc \
CXX=x86_64-w64-mingw32-g++ \
make -f Makefile.libretro platform=win

echo ""
echo "=== 빌드 완료 ==="

