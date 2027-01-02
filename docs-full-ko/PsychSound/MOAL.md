# MOAL — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/MOAL
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [MOAL — MATLAB용 OpenAL 래퍼 툴박스 개요](../../docs/PsychSound/MOAL.md)

---

##### > Psychtoolbox > PsychSound > MOAL

`Psychtoolbox:PsychSound:MOAL` — MOAL MATLAB-OpenAL 툴박스 구성 안내

MOAL은 C 프로그래밍 언어에서 사용하는 방식과 마찬가지로 MATLAB에서 모든 OpenAL 명령을 호출할 수 있게 해 주는 M-파일 래퍼와 MEX 파일의 모음입니다.

### 디렉터리 구조 (Directory structure is as follows)

```text
moaldemo.m          -- 툴박스 사용 방법 시연 데모

core/

    (첫 번째 그룹: 주요 툴박스 함수)

    moalcore.mexmac -- OpenAL 함수에 대한 주 MEX 인터페이스
    oalconst.mat    -- OpenAL 루틴에서 사용하는 상수

source/

    (첫 번째 그룹: 인터페이스 코드를 생성하는 파일)

    al_auto_init.c  -- al_auto.c 생성에 사용되는 파일; 파일 상단 부분(#include 등) 포함
    oalconst.m      -- OpenAL 헤더 파일에서 #define 상수를 검색하여 oalconst.mat에
                       변수로 저장하는 MATLAB 스크립트

    (두 번째 그룹: 컴파일하여 moalcore.mexmac을 생성하는 파일)

    al_auto.c       -- OpenAL 함수에 대한 자동 생성 인터페이스
    al_manual.c     -- OpenAL 함수에 대한 수동 생성 인터페이스
    alm.c           -- ALC 유사 함수로 구성된 ALM 라이브러리
    moalcore.c      -- 주 MEX 인터페이스 함수
    moaltypes.h     -- 유용한 데이터 타입 정의
    windowshacks.c  -- Windows 호환성을 위해 필요한 우회 코드(hacks)

    (세 번째 그룹: Makefile 및 빌드 스크립트)
    makefile             -- PPC 환경에서 C 파일을 moalcore.mexmac으로 컴파일하는 makefile
    makefile_intelmac    -- IntelMac용 makefile
    makefile_linux       -- GNU/Linux용 makefile
    makefile_linuxoctave -- Linux + Octave용 makefile
    makefile_windows.m   -- MS-Windows용 makefile

wrap/*              -- 인자 검사 등을 수행한 뒤 moalcore.mexmac을 호출하여
                       OpenAL 함수를 실행하는 래퍼 M-파일
```

다음 세 가지 명령을 실행하면 MOAL을 완전히 재생성할 수 있습니다:

```matlab
>> autocode(1,[],1)     % al_auto.c 및 래퍼 M-파일 생성
>> !make                % C 코드를 컴파일하여 MEX 파일 생성
>> oalconst             % 헤더 파일의 상수를 .mat 파일에 저장
```

---

- 원문 파일 경로: `Psychtoolbox/PsychSound/MOAL/Contents.m`
