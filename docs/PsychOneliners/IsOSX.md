# IsOSX — 현재 운영체제가 macOS인지 확인

> 📘 원문 번역본: [IsOSX — 원문 충실 번역](../../docs-full-ko/PsychOneliners/IsOSX.md)

현재 실행 환경의 운영체제가 macOS이면 `true`, 아니면 `false`를 반환합니다.

## 자주 쓰는 예시

```matlab
if IsOSX
    disp('macOS 환경에서 실행 중입니다.');
end
isMac64 = IsOSX(1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `is64` | `1`로 지정하면 macOS이면서 64비트 런타임일 때만 `true` 반환 | `0` |

## 주의할 점

- 운영체제별 키보드 장치 처리, 글꼴 이름, 파일 경로, 하드웨어 드라이버 분기를 작성할 때 `IsWin`, `IsLinux`와 함께 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/IsOSX](https://psychtoolbox.org/docs/IsOSX) · 확인: 2026-12-26 · 관련: [IsWin](IsWin.md), [IsLinux](IsLinux.md), [IsOctave](IsOctave.md)</sub>
