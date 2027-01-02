# LinuxX11ExampleXorgConfs — Linux X11 설정 예시 폴더

> 📘 원문 번역본: [LinuxX11ExampleXorgConfs — 원문 충실 번역](../../docs-full-ko/PsychHardware/LinuxX11ExampleXorgConfs.md)

Linux X11 환경에서 최적 타이밍, 다중 디스플레이, 고색심도(high color depth) 디스플레이 구성을 위한 `xorg.conf` 샘플 파일 모음 폴더입니다.

## 자주 쓰는 예시

```matlab
confDir = fullfile(PsychtoolboxRoot, 'PsychHardware', 'LinuxX11ExampleXorgConfs');
dir(confDir);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(예시 폴더 안내)* | `Psychtoolbox/PsychHardware/LinuxX11ExampleXorgConfs` 아래 그래픽 카드별 `xorg.conf` 샘플 제공 | — |

## 주의할 점

- 단순한 단일 구성에서는 그래픽 카드에 맞는 샘플 파일을 `/etc/X11/xorg.conf.d/xorg.conf`로 복사한 뒤 로그아웃·재로그인하면 적용됩니다.
- 복잡한 다중 디스플레이 구성에서는 여러 샘플 파일의 설정 조각을 하나의 `xorg.conf`로 합쳐야 하며, 자동 생성이 필요하면 `XOrgConfCreator`를 먼저 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/SyncTrouble](https://psychtoolbox.org/docs/SyncTrouble) · 확인: 2026-12-26 · 관련: [XOrgConfCreator](XOrgConfCreator.md), [XOrgConfSelector](XOrgConfSelector.md), [LegacyXOrgConfCreator](LegacyXOrgConfCreator.md), [SyncTrouble](../SyncTrouble.md)</sub>
