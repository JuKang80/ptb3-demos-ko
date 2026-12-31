# IsEmptyRect — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/IsEmptyRect
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [IsEmptyRect — 사각형이 비어 있는지 판별](../../docs/PsychRects/IsEmptyRect.md)

---

##### > Psychtoolbox > PsychRects

```matlab
isEmpty = IsEmptyRect(a)
```

사각형 `a`가 비어 있으면 `1`을 반환하고, 그렇지 않으면 `0`을 반환합니다.

"아래쪽(bottom) 좌표가 위쪽(top) 좌표보다 작거나 같거나, 오른쪽(right) 좌표가 왼쪽(left) 좌표보다 작거나 같으면 그 사각형은 비어 있는 것으로 간주합니다." (Apple, Inside Mac)

---

### 관련 항목 (See also)

`PsychRects`

- 원문 파일 경로: `Psychtoolbox/PsychRects/IsEmptyRect.m`
