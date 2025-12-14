#!/bin/bash
# WSL에서 Windows용 DLL 빌드를 위한 환경 설정 스크립트

echo "WSL 빌드 환경 설정 중..."

# Ubuntu/Debian 기반인지 확인
if [ -f /etc/debian_version ]; then
    echo "Debian/Ubuntu 기반 WSL 감지됨"
    
    # 패키지 목록 업데이트
    sudo apt-get update
    
    # 빌드 도구 설치
    echo "빌드 도구 설치 중..."
    sudo apt-get install -y build-essential make
    
    # MinGW-w64 크로스 컴파일러 설치 (Windows용 DLL 빌드용)
    echo "MinGW-w64 크로스 컴파일러 설치 중..."
    sudo apt-get install -y mingw-w64
    
    echo ""
    echo "설치 완료!"
    echo ""
    echo "빌드하려면 다음 명령을 실행하세요:"
    echo "  cd /mnt/d/project/blueMSX-libretro"
    echo "  make -f Makefile.libretro platform=win"
    
elif [ -f /etc/redhat-release ] || [ -f /etc/centos-release ]; then
    echo "RedHat/CentOS 기반 WSL 감지됨"
    
    # 빌드 도구 설치
    echo "빌드 도구 설치 중..."
    sudo yum install -y gcc gcc-c++ make
    
    # MinGW-w64 크로스 컴파일러 설치
    echo "MinGW-w64 크로스 컴파일러 설치 중..."
    sudo yum install -y mingw64-gcc mingw64-gcc-c++
    
    echo ""
    echo "설치 완료!"
    echo ""
    echo "빌드하려면 다음 명령을 실행하세요:"
    echo "  cd /mnt/d/project/blueMSX-libretro"
    echo "  make -f Makefile.libretro platform=win"
    
else
    echo "지원되지 않는 Linux 배포판입니다."
    echo "수동으로 다음 패키지를 설치해주세요:"
    echo "  - build-essential (또는 gcc, g++, make)"
    echo "  - mingw-w64 (Windows 크로스 컴파일러)"
fi





