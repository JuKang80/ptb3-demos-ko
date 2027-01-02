# SimpleHDRLinuxStereoDemo — Linux HDR 스테레오 표시 데모

> 📘 원문 번역본: [SimpleHDRLinuxStereoDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/SimpleHDRLinuxStereoDemo.md)

Linux와 X11 환경의 호환 HDR 스테레오 디스플레이에서 고동적범위(HDR) 이미지를 불러와 입체로 표시하는 데모입니다. 아무 키나 누르면 종료합니다.

## 자주 쓰는 예시

```matlab
SimpleHDRLinuxStereoDemo;                % MATLAB 번들 기본 HDR 데모 이미지 표시
SimpleHDRLinuxStereoDemo('office.hdr');  % 지정한 RGBE .hdr 이미지 파일 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `imfilename` | 불러올 HDR 이미지 파일 경로(현재 `.hdr` RGBE 형식만 지원) | MATLAB 번들 기본 HDR 데모 이미지(없으면 중단) |

## 주의할 점

- 기본 동작과 설명은 `SimpleHDRDemo`와 같지만, Linux 전용 `PsychImaging('AddTask', 'General', 'UseStaticHDRHack', hdrMeta)` 태스크로 Linux·X11 환경의 스테레오 HDR 출력을 활성화합니다.
- 배경 정보와 상세 설정 방법은 `help PsychImaging`의 `UseStaticHDRHack` 절과 `SimpleHDRDemo` 문서를 참고합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/SimpleHDRLinuxStereoDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/SimpleHDRLinuxStereoDemo](https://psychtoolbox.org/docs/SimpleHDRLinuxStereoDemo) · 확인: 2026-12-26 · 관련: [SimpleHDRDemo](SimpleHDRDemo.md), [PsychImaging](../PsychImaging.md), [PsychHDR](../PsychGLImageProcessing/PsychHDR.md), [HDRViewer](HDRViewer.md)</sub>
