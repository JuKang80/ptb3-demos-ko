# PsychGPURasterizerOffsets — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychGPURasterizerOffsets
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychGPURasterizerOffsets — GPU 공간 배치 오차 검사](../../docs/PsychHardware/PsychGPURasterizerOffsets.md)

---

##### > Psychtoolbox > PsychHardware

`PsychGPURasterizerOffsets` — GPU 드라이버에서 콘텐츠의 공간 배치 오차(spatial misplacement)가 발생하는지 테스트합니다.

이 함수는 GPU가 지정한 정확한 위치에 콘텐츠를 배치하는지 검사합니다. 그렇지 않은 경우 경고를 출력하고, 이 문제를 보상하기 위한 교정 오프셋(corrective offsets)을 반환합니다.

서로 다른 배치 방식들을 테스트하며, 방식에 따라 서로 다른 오프셋이 보고될 수 있습니다.

### 입력 인자 (Input args)

- `'win'`: 열려 있는 온스크린 창(onscreen window)의 창 핸들.
- `'drivername'`: 출력 메시지 앞에 붙일 드라이버 이름 문자열.

### 반환 인자 (Returns args)

드라이버의 부정확성으로 인해 발생한 `(x, y)` 오프셋입니다. 드라이버의 위치 어긋남을 교정하려면 이 값들의 부호를 반전(negation)하여 적용해야 합니다!

- `(rpfx, rpfy)`: `glRasterPos2f()`용 교정 오프셋
- `(rpix, rpiy)`: `glRasterPos2i()`용 교정 오프셋
- `(vix, viy)`: `glVertex2i()`용 교정 오프셋
- `(vfx, vfy)`: `glVertex2f()`용 교정 오프셋

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/PsychGPURasterizerOffsets.m` ([GitHub 최신 버전](https://raw.github.com/Psychtoolbox-3/Psychtoolbox-3/beta/Psychtoolbox/PsychHardware/PsychGPURasterizerOffsets.m) | [변경 이력](https://github.com/Psychtoolbox-3/Psychtoolbox-3/commits/beta/Psychtoolbox/PsychHardware/PsychGPURasterizerOffsets.m))
