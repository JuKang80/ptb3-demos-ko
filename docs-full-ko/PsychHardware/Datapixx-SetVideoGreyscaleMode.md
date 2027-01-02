# Datapixx('SetVideoGreyscaleMode') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Datapixx-SetVideoGreyscaleMode
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Datapixx('SetVideoGreyscaleMode') — 단일 색상 채널 회색조 표시 설정](../../docs/PsychHardware/Datapixx-SetVideoGreyscaleMode.md)

---

##### Psychtoolbox > Datapixx.{mex*} 하위 함수

```matlab
Datapixx('SetVideoGreyscaleMode' [, mode=1]);
```

디스플레이가 하나의 색상 채널만 회색조(grayscale) 이미지로 표시하도록 설정합니다. 회색조 `mode`는 어느 색상 채널을 사용할지 결정합니다. `mode`는 다음 값 중 하나를 가질 수 있습니다.

- `0`: 회색조 모드를 비활성화하고 일반 RGB 색상을 표시합니다.
- `1`: 빨강(red) 색상 채널로 정의된 회색조 이미지를 표시합니다.
- `2`: 초록(green) 색상 채널로 정의된 회색조 이미지를 표시합니다.
- `3`: 파랑(blue) 색상 채널로 정의된 회색조 이미지를 표시합니다.

### 관련 항목 (See also)

`SetVideoMode`
