# Windows용 DLL 빌드 방법

## HDD 지원 추가 완료

`libretro.c`에 HDD 이미지 지원이 추가되었습니다. 미디어 이름이 "IDE_"로 시작하는 경우 자동으로 IDE 하드 드라이브로 인식됩니다.

## 빌드 방법

### 방법 1: MinGW/MSYS2 사용

1. MSYS2를 설치하고 MinGW-w64 툴체인을 설치합니다:
```bash
pacman -S mingw-w64-x86_64-gcc mingw-w64-x86_64-make
```

2. MSYS2 MinGW 64-bit 터미널에서 빌드:
```bash
cd /d/project/blueMSX-libretro
make -f Makefile.libretro platform=win
```

### 방법 2: Visual Studio 사용

1. Visual Studio 2017 이상 설치
2. "Developer Command Prompt for VS" 열기
3. 빌드:
```bash
cd D:\project\blueMSX-libretro
make -f Makefile.libretro platform=windows_msvc2017_x64
```

### 방법 3: WSL (Windows Subsystem for Linux) 사용

1. WSL에서 Linux 빌드 환경 설정
2. 빌드:
```bash
make -f Makefile.libretro platform=win
```

## 빌드 결과

빌드가 성공하면 `bluemsx_libretro.dll` 파일이 생성됩니다.

## 사용 방법

1. RetroArch의 cores 디렉토리에 `bluemsx_libretro.dll`을 복사
2. HDD 이미지 파일 이름을 "IDE_"로 시작하도록 변경 (예: `IDE_Snatcher.hdd`)
3. RetroArch에서 해당 파일을 로드

**참고**: HDD를 사용하려면 MSX 머신에 Sunrise IDE 카트리지가 설정되어 있어야 합니다.





