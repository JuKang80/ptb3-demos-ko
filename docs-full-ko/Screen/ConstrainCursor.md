# Screen('ConstrainCursor') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-ConstrainCursor
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('ConstrainCursor') — 마우스 커서를 창 내부 영역으로 제한](../../docs/Screen/ConstrainCursor.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('ConstrainCursor', windowIndex, addConstraint [, rect]);
```

마우스 커서 위치를 온스크린 창 `'windowIndex'` 내부의 지정한 영역으로 제한합니다.

`'addConstraint'`를 `1`로 설정하면 영역 제한이 추가됩니다. `'rect'`는 마우스 커서를 가둘 사각형 영역을 창 로컬 좌표(window local coordinates)로 지정합니다. `'rect'`를 생략하면 커서는 해당 창 영역 안으로 제한되어 창 밖으로 나갈 수 없게 됩니다. MS-Windows에서는 온스크린 창의 개수와 관계없이 전체적으로 단 하나의 사각형 영역만 정의할 수 있습니다. Linux/X11에서는 여러 개의 개별 창에 적용하거나 한 창에 여러 영역을 적용하는 등 현재 총 최대 1024개의 제한 영역을 정의할 수 있습니다.

추가로 Linux/X11에서는 수평선이나 수직선을 정의하는 빈(폭 또는 높이가 0인) `'rect'`를 지정할 수 있습니다. 이렇게 하면 마우스 커서가 넘어갈 수 없는 수평 또는 수직 경계선이 추가되므로, 예를 들어 커서가 통과해야 하는 복잡한 미로(maze)를 만들 수 있습니다. 다만 이 기능은 향후 Wayland 디스플레이 서버를 사용하는 Linux용 Psychtoolbox 버전에서는 제공되지 않을 것이라는 점에 유의하십시오. Wayland 구현에서도 여러 영역을 정의하는 기능은 제공되겠지만 그 동작 의미(semantic)가 크게 달라질 가능성이 높으므로, 이 Linux/X11 전용 특수 기능을 사용하면 코드가 MS-Windows로 이식되지 않을 뿐 아니라 X11 그래픽 시스템 대신 Wayland를 사용하는 향후 Linux 버전에서도 이식성이 떨어집니다!

`'addConstraint'`를 `0`으로 설정하고 `'rect'`를 지정하면, Linux/X11에서는 지정한 온스크린 창에서 해당 `'rect'` 제한 영역만 제거됩니다. Linux에서 `'rect'`를 생략하면 지정한 온스크린 창의 모든 제한 영역이 제거됩니다. MS-Windows에서는 어차피 전역 사각형이 하나뿐이어서 모호함이나 선택의 여지가 없으므로, `'rect'` 지정 여부와 무관하게 지정한 온스크린 창에 설정되어 있던 전역 단일 제한 영역이 제거됩니다.

커서 제한이 활성화된 온스크린 창을 닫으면 연결된 모든 커서 제한 영역이 자동으로 제거됩니다. 이는 `Screen('Close', windowIndex)`, `Screen('Closeall')` 또는 `sca`를 통한 정상 종료뿐 아니라, 적절한 오류 처리가 포함된 제어된 오류 중단(controlled error abort) 시에도 동일하게 적용됩니다. Linux에서는 Octave/MATLAB을 종료·강제 종료하거나 충돌(crash)이 발생해도 포인터 제한이 해제됩니다. MS-Windows에서는 `ALT+TAB`을 누르면 제한이 해제됩니다.

`'ConstrainCursor'` 함수는 macOS 운영체제의 제약으로 인해 현재 Apple macOS에서는 지원되지 않으며 지원할 수도 없습니다. 일부 응용 프로그램에서 이러한 macOS 제약을 우회할 수 있는 힌트는 `help SetMouse`에서 `'detachFromMouse'` 매개변수를 설명하는 부분을 참고하십시오.

### 관련 항목 (See also)

`HideCursorHelper`
