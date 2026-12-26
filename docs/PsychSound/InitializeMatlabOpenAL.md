# InitializeMatlabOpenAL — OpenAL 래퍼 초기화

- 원문: https://psychtoolbox.org/docs/InitializeMatlabOpenAL
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (핵심 전부)

```matlab
InitializeMatlabOpenAL([debuglevel] [, snddevicename] [, openal_c_style])
```

MATLAB용 OpenAL 래퍼 moal을 초기화해요. moalcore 확장으로 제공하는 저수준 OpenAL 사운드 명령을 스크립트에서 쓰려면 실험 스크립트 맨 앞에서 호출해요. moal이 제대로 설치됐는지 확인하고 필요한 OpenAL 상수를 MATLAB 작업공간에 올리며, 외부 OpenAL 코드와 연동할 수 있게 Psychtoolbox를 설정해요.

macOS 사용자는 따로 할 일이 없고 OpenAL이 Tiger(10.4)부터 기본 설치돼 있다고 적어요. 현대 GNU/Linux 배포판도 마찬가지예요. Windows 사용자는 OpenAL 런타임을 내려받아 설치해야 해요. 원문은 운영체제 표기를 "MacOS/X"라고 적어요.
[역주] Mac OS X의 표기 변형이에요.

## 선택 인자

전부 선택 사항이에요.

- `debuglevel` = 0~3. 0이면 디버그 출력을 끄고, 1이면 오류 메시지를 출력하며 OpenAL 오류를 감지하면 스크립트 실행을 중단해요. 2는 코드 최적화에 도움이 될 추가 정보를, 3은 매우 자세한 출력을 제공해요. 원문은 중단 대목을 "scripts execution"이라고 적어요.
[역주] 소유격 아포스트로피가 빠진 표기예요.
- `snddevicename`: 이름으로 특정 사운드 출력 장치를 요청해요. 생략하거나 잘못된 이름을 주면 OpenAL이 시스템에서 가장 유능하고 효율적인 기본 출력 장치를 골라요.
- `openal_c_style` = 0/1. 생략하거나 0이면 상수를 구조체에 담아 작업공간을 어지럽히지 않으므로 `AL_xxx` 대신 `AL.xxx`로 써야 해요(예: `AL_TRUE` → `AL.TRUE`). 1이면 표준 C 스타일 상수도 추가로 제공하지만 메인 함수에서만 동작하고 서브루틴에서는 안 돼요.

moal은 Mario Kleiner가 구현했고, Richard F. Murray 교수가 GPL로 기여한 MOGL에서 파생됐으며, 2011년부터 MIT 라이선스예요.
