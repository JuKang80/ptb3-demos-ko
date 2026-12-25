# MOAL — Matlab-OpenAL 툴박스 폴더 개요

- 원문: https://psychtoolbox.org/docs/MOAL
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (폴더 구조와 재생성 명령 포함)

PsychSound 아래 MOAL 폴더의 내용 소개예요. MOAL은 C 프로그래밍 언어에서 쓰던 방식대로 모든 OpenAL 명령을 Matlab에서 호출할 수 있게 해 주는 M-파일 래퍼(wrapper)와 MEX 파일의 모음이에요.

디렉터리 구조는 이래요.

- `moaldemo.m` — 툴박스 사용법을 보여 주는 데모예요.
- `core/` — 주요 툴박스 함수 그룹이에요. `moalcore.mexmac`는 OpenAL 함수로 가는 주요 MEX 인터페이스이고, `oalconst.mat`는 OpenAL 루틴이 쓰는 상수예요.
- `source/` — 인터페이스 코드를 생성하는 파일(`al_auto_init.c`, `oalconst.m`), moalcore.mexmac로 컴파일되는 파일(`al_auto.c`, `al_manual.c`, `alm.c`, `moalcore.c`, `moaltypes.h`, `windowshacks.c`), Makefile과 빌드 스크립트(`makefile`, `makefile_intelmac`, `makefile_linux`, `makefile_linuxoctave`, `makefile_windows.m`)가 들어 있어요.
  - `oalconst.m`은 OpenAL 헤더 파일에서 `#define`된 상수를 찾아 `oalconst.mat`에 변수로 쓰는 Matlab 스크립트예요.
  - `al_auto.c`는 자동 생성된 OpenAL 함수 인터페이스, `al_manual.c`는 수동으로 만든 인터페이스, `alm.c`는 ALC류 함수의 ALM 라이브러리, `moalcore.c`는 주요 MEX 인터페이스 함수, `moaltypes.h`는 유용한 데이터 타입, `windowshacks.c`는 Windows 호환에 필요한 해킹 코드예요.
  - `makefile`은 PPC에서 C 파일을 moalcore.mexmac로 컴파일하고, 나머지는 각각 IntelMac, GNU/Linux, Linux + Octave, M$-Windows용이에요.
- `wrap/*` — 인자를 검사한 뒤 moalcore.mexmac를 호출해 OpenAL 함수를 실행하는 래퍼 M-파일이에요.

다음 세 명령으로 moal을 완전히 재생성할 수 있어요.

```matlab
>> autocode(1,[],1) % al_auto.c와 래퍼 M-파일 생성
>> !make % C 코드를 컴파일해 MEX 파일 생성
>> oalconst % 헤더 파일의 상수를 .mat 파일에 저장
```

원본 파일은 `Psychtoolbox/PsychSound/MOAL/Contents.m`예요.

[역주] 원문은 폴더명 `MOAL`과 달리 본문에서 `Moal`, `moal`로도 표기해요. 같은 툴박스를 가리켜요.
