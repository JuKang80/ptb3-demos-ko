# SpriteDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/SpriteDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [SpriteDemo — 마우스를 따라가는 스프라이트 데모](../../docs/PsychDemos/SpriteDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
SpriteDemo
```

화면을 가로질러 스프라이트(sprite)를 애니메이션으로 움직입니다. 이 이미지는 거대한 커서처럼 마우스를 따라다닙니다.

애니메이션을 만드는 방법은 여러 가지가 있습니다. 가장 간단한 방법은 `MovieDemo`처럼 모든 프레임을 미리 계산해 동영상으로 보여 주는 것입니다. 비교적 작은 물체가 예측할 수 없게 움직이는 장면을 보여 주고 싶을 때는 스프라이트 방식이 더 나을 수 있습니다. 여기서는 스프라이트 이미지를 담고 있는 오프스크린 윈도우(offscreen window) 하나를 생성하고, 애니메이션의 각 프레임마다 `Screen('CopyWindow')`의 대상 사각형(destination rect) 인자로 화면 위치를 지정해 화면에 복사합니다.

관련 항목: `MovieDemo`.

구현 방법을 질문해 준 tj (`thomasjerde@hotmail.com`)에게 감사드립니다.

`web https://groups.yahoo.com/group/psychtoolbox/message/1101 ;`

### 변경 이력 (History)

- `6/20/02 awi`: `TargetDemo`라는 이름으로 작성.
- `6/20/02 dgp`: 코드 정리. `SpriteDemo`로 이름 변경.
- `8/25/06 rhh`: 스프라이트에 노이즈 추가. 주석 보강.
- `10/14/06 dhb`: 변경한 환경설정(prefs)을 저장 및 복원하도록 수정하고 관련 주석 보강.
- `09/20/09 mk`: Peter April의 제안에 따라 `screenNumber` 선택 방식 개선.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/SpriteDemo.m`
