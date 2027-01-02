# SimpleHDRDemo — HDR 이미지 표시 기본 데모

> 📘 원문 번역본: [SimpleHDRDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/SimpleHDRDemo.md)

호환되는 HDR 디스플레이 구성에서 고동적범위(HDR) 이미지를 불러와 전체화면으로 표시하는 입문 데모입니다. 기존 PTB 스크립트를 HDR 표시용으로 전환하는 최소 절차를 보여 주며 아무 키나 누르면 종료합니다.

## 자주 쓰는 예시

```matlab
SimpleHDRDemo;                % MATLAB 기본 번들 HDR 데모 이미지 표시
SimpleHDRDemo('office.hdr');  % 지정한 RGBE .hdr 이미지 파일 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `imfilename` | 불러올 HDR 이미지 파일 경로(현재 `.hdr` RGBE 형식만 지원) | MATLAB 기본 번들 HDR 데모 이미지(없으면 중단) |

## 주의할 점

- HDR 시스템 요구 사항과 설정 방법은 `help PsychHDR`를 먼저 확인합니다.
- 표준 스크립트를 HDR로 전환하려면 ① `Screen('OpenWindow')` 대신 `PsychImaging('PrepareConfiguration')`, `PsychImaging('AddTask', 'General', 'EnableHDR')`, `window = PsychImaging('OpenWindow', screenId)`로 전체화면 창을 열고, ② `imread` 대신 `HDRRead`로 `double` 정밀도 행렬을 불러오며, ③ 필요 시 `Screen('MakeTexture')`의 `floatprecision`을 `1` 또는 `2`(기본값 `2`, 단정밀도 fp32 최대 정밀도)로 지정합니다.
- HDR 초기 모드 맞춤 설정은 `help PsychImaging`의 `EnableHDR` 절을, 실행 중 HDR 디스플레이 제어는 `help PsychHDR`를 참고합니다. 파일 위치는 `Psychtoolbox/PsychDemos/SimpleHDRDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/SimpleHDRDemo](https://psychtoolbox.org/docs/SimpleHDRDemo) · 확인: 2026-12-26 · 관련: [PsychHDR](../PsychGLImageProcessing/PsychHDR.md), [PsychImaging](../PsychImaging.md), [HDRViewer](HDRViewer.md), [SimpleHDRLinuxStereoDemo](SimpleHDRLinuxStereoDemo.md), [MakeTexture](../Screen/MakeTexture.md)</sub>
