# Screen('WindowKind') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-WindowKind
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('WindowKind') — 창 핸들의 종류 코드 판별](../../docs/Screen/WindowKind.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
kind=Screen(windowPtr, 'WindowKind');
```

지정한 `windowPtr`가 어떤 종류의 창인지 판별합니다. 유효하지 않은 핸들이면 `0`, 오프스크린(offscreen) 창이나 일반 Texture이면 `-1`, Psychtoolbox 온스크린(onscreen) 창이면 `1`, MATLAB 온스크린 창이면 `2`, 다시 그릴 수 없는 Texture(non-redrawable texture)이면 `3`, 프록시(proxy) 창이면 `4`를 반환합니다. `"windowPtr"`에는 창 포인터 배열을 전달할 수 있습니다(예: `Screen(Screen('Windows'),'WindowKind')`). `Screen`의 온스크린 창 개수를 세려면 `sum(1==Screen(Screen('Windows'),'WindowKind'))`와 같이 실행합니다.

현재 PTB에는 타입 `'3'`에 해당하는 Texture가 없다는 점에 유의하세요. 즉, 모든 Texture는 오프스크린 창으로도 사용할 수 있으며 그 반대도 마찬가지입니다. 또한 Psychtoolbox-3에서는 MATLAB 창 자체를 참조할 수 없으므로 `'2'` 값은 실제로 반환되지 않으며, 구버전 Psychtoolbox와의 하위 호환성을 위해서만 남아 있습니다.

### 관련 항목 (See also)

원문 기준 별도 관련 항목이 없습니다.
