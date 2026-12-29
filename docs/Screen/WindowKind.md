# Screen('WindowKind') — 창 핸들의 종류 코드 판별

> 📘 원문 번역본: [Screen('WindowKind') — 원문 충실 번역](../../docs-full-ko/Screen/WindowKind.md)

지정한 창 핸들(또는 창 핸들 배열) `windowPtr`가 온스크린 창인지, 오프스크린 창·텍스처인지, 유효하지 않은 핸들인지 정수 코드 `kind`로 판별해 반환합니다.

## 자주 쓰는 예시

```matlab
windowKind = Screen(window, 'WindowKind');                         % 단일 창 핸들의 종류 판별
allKinds = Screen(Screen('Windows'), 'WindowKind');                % 열린 모든 창의 종류 일괄 조회
onscreenCount = sum(1 == Screen(Screen('Windows'), 'WindowKind')); % 열린 PTB 온스크린 창 개수 세기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 종류를 판별할 단일 창 핸들 또는 창 핸들 배열 | 생략 불가 |

반환값 `kind`는 `0`(유효하지 않은 핸들), `-1`(오프스크린 창 또는 텍스처), `1`(PTB 온스크린 창), `2`(MATLAB 창 — 구버전 호환용), `3`(다시 그릴 수 없는 텍스처 — 미사용), `4`(프록시 창)입니다.

## 주의할 점

- 대다수 `Screen` 하위 명령과 달리 공식 시그니처가 `Screen(windowPtr, 'WindowKind')`처럼 `windowPtr`를 첫 번째 인자로 두는 호출 순서를 사용합니다.
- PTB-3에서는 모든 텍스처를 오프스크린 창으로도 쓸 수 있고 그 반대도 성립하므로 둘 다 `-1`을 반환하며, 유형 `2`와 `3`은 실제로 발생하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-WindowKind](https://psychtoolbox.org/docs/Screen-WindowKind) · 확인: 2026-12-23 · 관련: [Windows](Windows.md), [IsOffscreen](IsOffscreen.md), [OpenWindow](OpenWindow.md)</sub>
