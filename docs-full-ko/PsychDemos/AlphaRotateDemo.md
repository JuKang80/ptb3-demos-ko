# AlphaRotateDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/AlphaRotateDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [AlphaRotateDemo — 가우시안 마스크 회전 격자 데모](../../docs/PsychDemos/AlphaRotateDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
AlphaRotateDemo(numFrames, ifis)
```

- `numFrames`: 이동하는 격자(drifting grating)에 사용할 격자 텍스처(grating texture) 개수
- `ifis`: 개별 텍스처를 그리는 사이에 대기할 모니터 주사(monitor refresh) 횟수

### OS X

새로운 `Screen('DrawTexture')` 명령을 사용하여 회전하는 격자(rotating grating)를 표시합니다. OS X용 Psychtoolbox에서는 `Screen('DrawTexture')`가 `Screen('CopyWindow')`를 대체합니다.

회전하는 격자를 가우시안 투명도 마스크(gaussian transparency mask)로 가림으로써 Alpha 블렌딩의 활용 예를 보여 줍니다.

각 프레임에서 먼저 격자를 그립니다. 그다음 투명도 마스크 역할을 하는 텍스처를 격자 "위"에 그려 격자의 선택된 영역을 마스킹합니다.

참고 항목(see also): `PsychDemos`, `MovieDemo`

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/AlphaRotateDemo.m`
