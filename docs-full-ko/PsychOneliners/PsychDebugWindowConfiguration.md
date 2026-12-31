# PsychDebugWindowConfiguration — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychDebugWindowConfiguration
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychDebugWindowConfiguration — 디버깅용 반투명 온스크린 창 설정](../../docs/PsychOneliners/PsychDebugWindowConfiguration.md)

---

##### > Psychtoolbox > PsychOneliners

단일 모니터(single-screen) 환경에서 손쉽게 디버깅할 수 있도록 PTB 온스크린 창을 전용 표시 모드로 전환합니다.

이 함수를 사용하면 `Screen` 온스크린 창을 반투명하게 설정하여, 자극 표시 화면과 MATLAB 창 및 기타 GUI 창을 동시에 볼 수 있습니다.

```matlab
PsychDebugWindowConfiguration([opaqueForHID=0][, opacity=0.5])
```

- 활성화하려면: `Screen('OpenWindow', ...)`를 호출하기 전에 `PsychDebugWindowConfiguration`을 호출합니다!
- 비활성화하려면: `"clear Screen"` 또는 `"clear all"`을 입력합니다.

선택적 매개변수 `opaqueForHID`를 `0`이 아닌 값으로 설정하면 마우스 클릭 및 기타 마우스 동작이 뒤쪽 GUI로 "통과(get through)"하지 못하도록 차단합니다. 즉, 온스크린 창이 마우스 포인터에 대해 불투명하게 동작합니다.

`-1`로 설정하면 투명도만 다시 비활성화하지만, *모든 타이밍 테스트와 타임스탬핑은 비활성화된 상태로 유지됩니다*.

선택적 매개변수 `opacity`는 온스크린 창의 불투명도를 제어하며, `0.0`에서 `1.0` 사이의 범위로 0%에서 100% 불투명도를 나타냅니다. 기본값은 50% 불투명(또는 표현에 따라 50% 투명)입니다.

이 모드에서는 자극 시작 시각(stimulus onset) 타이밍과 타임스탬핑이 부정확해지고 그래픽 성능도 저하됩니다! 타이밍 테스트나 실제 실험 세션 중에는 사용하지 마십시오!

이 기능은 운영체제에 합성 창 관리자(compositing window manager)가 설치되어 활성화되어 있을 때만 안정적으로(또는 아예) 동작합니다. Windows Vista, Windows 7/8 및 이후 Microsoft 운영체제와 MacOS/X, 그리고 KDE, GNOME-2/3, Compiz, Unity 등 합성 데스크톱이 설치·활성화된 대부분의 GNU/Linux 배포판이 이에 해당합니다.

모든 조건에서 키보드와 마우스 입력이 기대한 대로 동작하지 않을 수 있으며, 즉 Psychtoolbox 또는 실행 중인 다른 응용 프로그램에서 입력이 정상적으로 처리되지 않을 수 있습니다. 행운을 빕니다!

---

- 원문 파일 경로: `Psychtoolbox/PsychOneliners/PsychDebugWindowConfiguration.m`
