# InitializeMatlabOpenAL — MATLAB용 OpenAL 래퍼(MOAL) 초기화

> 📘 원문 번역본: [InitializeMatlabOpenAL — 원문 충실 번역](../../docs-full-ko/PsychSound/InitializeMatlabOpenAL.md)

저수준 OpenAL 사운드 명령을 제공하는 MOAL(`moalcore`) 환경을 초기화하고 OpenAL 상수를 MATLAB 작업공간에 올립니다. OpenAL 사운드 명령을 쓰기 전 스크립트 맨 앞에서 호출합니다.

## 자주 쓰는 예시

```matlab
InitializeMatlabOpenAL;
InitializeMatlabOpenAL(1); % 오류 출력 및 OpenAL 오류 발생 시 실행 중단
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `debuglevel` | 디버그 출력 수준 (`0`: 끔, `1`: 오류 출력·중단, `2`: 최적화 정보 추가, `3`: 매우 자세함) | 기본값(선택) |
| `snddevicename` | 사용할 사운드 출력 장치 이름 문자열 | 시스템 기본 출력 장치 자동 선택 |
| `openal_c_style` | 표준 C 스타일 상수(`AL_xxx`) 추가 노출 여부 (`0`: `AL.xxx` 구조체만 사용, `1`: C 스타일 추가) | `0` |

## 주의할 점

- `openal_c_style`을 `0`(기본값)으로 두면 작업공간을 어지럽히지 않도록 상수가 구조체에 담기므로 `AL_TRUE` 대신 `AL.TRUE` 형태로 써야 하며, `1`로 켜더라도 메인 함수에서만 동작하고 서브루틴에서는 동작하지 않습니다.
- macOS(10.4 이상)와 최신 GNU/Linux 배포판은 OpenAL이 기본 포함되어 별도 설치가 필요 없지만, Windows에서는 OpenAL 런타임을 별도로 내려받아 설치해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/InitializeMatlabOpenAL](https://psychtoolbox.org/docs/InitializeMatlabOpenAL) · 확인: 2026-12-23 · 관련: [MOAL](MOAL.md), [moalcore](moalcore.md), [OpenAL](OpenAL.md), [PsychSound](PsychSound.md)</sub>
