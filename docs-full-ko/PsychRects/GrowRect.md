# GrowRect — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GrowRect
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GrowRect — 사각형의 네 변을 지정 픽셀만큼 바깥으로 확장](../../docs/PsychRects/GrowRect.md)

---

##### > Psychtoolbox > PsychRects

```matlab
r = GrowRect(r, horizontalPixels, verticalPixels)
```

왼쪽 좌표에서 `horizontalPixels`를 빼고 위쪽 좌표에서 `verticalPixels`를 빼며, 오른쪽 좌표에 `horizontalPixels`를 더하고 아래쪽 좌표에 `verticalPixels`를 더해 사각형(`rect`)을 확장합니다. `ScaleRect`도 함께 참고합니다. 입력은 여러 사각형을 `M×4` 행렬로 이어 붙인 형태일 수 있습니다. 음수 픽셀 값을 지정해 확장하면 사각형이 당연히 축소되지만, 결과 사각형이 유효한지 검사하지 않으므로 주의해야 합니다.

---

### 관련 항목 (See also)

`PsychRects`, `ScaleRect`

- 원문 파일 경로: `Psychtoolbox/PsychRects/GrowRect.m`
