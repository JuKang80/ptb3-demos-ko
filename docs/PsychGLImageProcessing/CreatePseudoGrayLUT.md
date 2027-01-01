# CreatePseudoGrayLUT — PseudoGray(비트 스틸링) 고휘도 해상도용 LUT 생성

> 📘 원문 번역본: [CreatePseudoGrayLUT — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/CreatePseudoGrayLUT.md)

표준 8비트(또는 10·12비트) RGB 프레임버퍼에서 색상 채널 미세 차이를 활용해 지각 휘도 단계를 높이는 PseudoGray(Bit-Stealing)용 `uint16` RGB16 룩업 테이블을 생성합니다.

## 자주 쓰는 예시

```matlab
% 일반 스크립트에서는 직접 호출 대신 PsychImaging 작업으로 활성화합니다
PsychImaging('PrepareConfiguration');
PsychImaging('AddTask', 'General', 'EnablePseudoGrayOutput');
win = PsychImaging('OpenWindow', screenid);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `nativeBpc` | 출력 프레임버퍼의 채널당 기본 비트 깊이 (예: `8`, `10`, `12`) | 생략 불가 |

반환값 `[lut, numuniquelevels]`는 `3 × 2^(nativeBpc + 4)` 크기의 `uint16` RGB16 룩업 테이블과 고유 휘도 단계 수입니다.

## 주의할 점

- `PsychImaging()`의 내부 도우미 함수이므로 일반 사용자 코드에서 직접 호출할 일은 거의 없습니다.
- 8비트 표준 그래픽카드에서 약 1,786단계(약 10.7비트)의 지각 휘도를 흉내 내지만, 잘 보정·감마 선형화된 모니터가 필요하며 미세한 색 아티팩트가 생길 수 있습니다.
- 정밀하게 제어된 고비트 휘도 출력이 필요하면 Bits++([BitsPlusPlus](BitsPlusPlus.md)), VideoSwitcher([PsychVideoSwitcher](PsychVideoSwitcher.md)) 또는 10비트 네이티브 프레임버퍼 드라이버를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/CreatePseudoGrayLUT](https://psychtoolbox.org/docs/CreatePseudoGrayLUT) · 확인: 2026-12-26 · 관련: [PsychImaging](../PsychImaging.md), [BitsPlusPlus](BitsPlusPlus.md), [PsychVideoSwitcher](PsychVideoSwitcher.md)</sub>
