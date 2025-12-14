# WSL에서 Windows DLL 빌드 가이드

## 1. 빌드 도구 설치

WSL 터미널에서 다음 명령을 실행하세요:

```bash
sudo apt-get update
sudo apt-get install -y build-essential mingw-w64
```

## 2. 빌드 실행

### 방법 1: 빌드 스크립트 사용 (권장)

```bash
cd /mnt/d/project/blueMSX-libretro
./build.sh
```

### 방법 2: 직접 make 명령 실행

```bash
cd /mnt/d/project/blueMSX-libretro
CC=x86_64-w64-mingw32-gcc CXX=x86_64-w64-mingw32-g++ make -f Makefile.libretro platform=win
```

## 3. 빌드 결과

빌드가 성공하면 `bluemsx_libretro.dll` 파일이 생성됩니다.

이 파일을 RetroArch의 cores 디렉토리에 복사하여 사용하세요.

## 문제 해결

### MinGW-w64를 찾을 수 없는 경우

```bash
# 설치 확인
which x86_64-w64-mingw32-gcc

# 설치되지 않은 경우
sudo apt-get install -y mingw-w64
```

### make를 찾을 수 없는 경우

```bash
# 설치 확인
which make

# 설치되지 않은 경우
sudo apt-get install -y build-essential
```





