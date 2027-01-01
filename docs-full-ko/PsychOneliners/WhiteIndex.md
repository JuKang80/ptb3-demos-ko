# WhiteIndex — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/WhiteIndex
> 확인 날짜: 2027-01-01
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [WhiteIndex — 현재 화면의 흰색 색상값 조회](../../docs/PsychOneliners/WhiteIndex.md)

---

##### > Psychtoolbox > PsychOneliners

```matlab
color = WhiteIndex(windowPtrOrScreenNumber)
```

현재 화면 색 깊이(screen depth)의 표준 색상표(CLUT, color lookup table)를 가정할 때 흰색을 출력하기 위한 강도값(intensity value)을 반환합니다. 예:

```matlab
white = WhiteIndex(w);
Screen(w, 'FillRect', white);
```

`windowPtrOrScreenNumber`는 반드시 화면 번호이거나 온스크린 창(onscreen window)의 핸들이어야 합니다. 오프스크린 창(offscreen window)이나 텍스처(texture)에서는 동작하지 않습니다.

`BlackIndex`를 참고합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychOneliners/WhiteIndex.m`
