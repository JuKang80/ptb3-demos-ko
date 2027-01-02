# InitializeMatlabOpenAL — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/InitializeMatlabOpenAL
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [InitializeMatlabOpenAL — MATLAB용 OpenAL 래퍼(MOAL) 초기화](../../docs/PsychSound/InitializeMatlabOpenAL.md)

---

##### > Psychtoolbox > PsychSound > MOAL > core

```matlab
InitializeMatlabOpenAL([debuglevel] [,snddevicename] [, openal_c_style])
```

`InitializeMatlabOpenAL` — MATLAB용 OpenAL 래퍼 `'moal'`을 초기화합니다.

실험 스크립트에서 `moalcore` 확장이 제공하는 저수준 OpenAL 사운드 명령을 사용하려는 경우 스크립트 시작 부분에서 이 함수를 호출하십시오.

이 함수는 `moal`이 올바르게 설치되어 있는지 확인하고 필요한 모든 OpenAL 상수를 MATLAB 작업 공간(workspace)에 불러옵니다. 또한 외부 OpenAL 코드와 연동할 수 있도록 Psychtoolbox를 설정합니다.

MacOS/X 사용자는 별도의 조치를 취할 필요가 없습니다. OpenAL은 Tiger(10.4)부터 기본으로 설치되어 있습니다. 최신 GNU/Linux 배포판도 마찬가지입니다. Microsoft Windows 사용자는 무료로 제공되는 Windows용 OpenAL 런타임을 다운로드하여 설치해야 합니다. OpenAL 홈페이지의 `'Downloads'` 섹션에 있는 Windows용 런타임 링크를 따르십시오:

https://www.openal.org

### 옵션 (Options)

모든 옵션은 선택적입니다.

- `debuglevel` (`0`~`3`): `debuglevel == 0`으로 설정하면 디버그 출력이 비활성화됩니다. 레벨 `1`은 OpenAL 오류가 감지될 경우 MOAL이 오류 메시지를 출력하고 스크립트 실행을 중단하도록 합니다. 레벨 `2`는 코드 최적화에 도움이 될 수 있는 추가 정보를 제공합니다. 레벨 `3`은 매우 상세한(verbose) 출력을 활성화합니다.
- `snddevicename` (선택): 특정 사운드 출력 장치를 이름으로 요청합니다. 생략하거나 유효하지 않은 이름을 지정하면 OpenAL이 기본 출력 장치(시스템에서 가장 성능이 뛰어나고 효율적인 장치)를 선택합니다.
- `openal_c_style` (`0` / `1`, 선택): 생략하거나 `0`으로 설정하면 MATLAB 작업 공간이 지나치게 어지러워지지 않도록 모든 상수가 구조체(struct) 안에 로드됩니다. 이 경우 모든 `AL_xxx` 호출을 `AL.xxx` 호출로 바꿔 써야 합니다(예: `AL_TRUE`는 `AL.TRUE`가 됩니다). `1`로 설정하면 모든 상수가 표준 C 스타일 구문(예: `AL_TRUE`)으로도 추가 제공되지만, 이 방식은 주 함수(main function)에서만 동작하고 하위 루틴(subroutine)에서는 동작하지 않습니다.

'OpenAL for Matlab' 저수준 래퍼 `moal`은 Mario Kleiner가 구현했으며, 캐나다 요크 대학교(University of York)의 Richard F. Murray 교수와 Mario Kleiner가 GPL 라이선스로 개발하여 Psychtoolbox에 기여한 MOGL(Matlab for OpenGL) 래퍼에서 파생되었습니다. MOAL은 Richard Murray의 허락을 받아 2011년부터 더 관대한 MIT 라이선스로 변경되었습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychSound/MOAL/core/InitializeMatlabOpenAL.m`
