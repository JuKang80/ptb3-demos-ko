# SimpleHDRLinuxStereoDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/SimpleHDRLinuxStereoDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [SimpleHDRLinuxStereoDemo — Linux HDR 스테레오 표시 데모](../../docs/PsychDemos/SimpleHDRLinuxStereoDemo.md)

---

##### > Psychtoolbox > PsychDemos

```matlab
SimpleHDRLinuxStereoDemo([imfilename])
```

호환되는 HDR 스테레오 디스플레이 구성에서 HDR 이미지를 불러와 표시합니다.

아무 키나 누르면 데모가 종료됩니다.

- `imfilename`: 불러올 HDR 이미지의 선택적 파일 이름입니다. 생략하면 MATLAB에 기본 포함된 표준 HDR 데모 이미지를 불러오며, 기본 데모 이미지가 없으면 중단됩니다. 현재는 `'.hdr'` RGBE 이미지만 지원합니다.

기본 설명은 `SimpleHDRDemo`를 참고하십시오. 이 데모는 `SimpleHDRDemo`와 동일하지만, Linux 전용 `PsychImaging` 작업인 다음 설정으로 활성화되는 특수 Linux 우회 기능(hack)을 통해 Linux + X11에서 입체(stereoscopically) 표시를 수행합니다:

```matlab
PsychImaging('AddTask', 'General', 'UseStaticHDRHack', hdrMeta);
```

설명, 배경 정보 및 설정 안내는 `help PsychImaging`의 `'UseStaticHDRHack'` 절을 참고하십시오.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/SimpleHDRLinuxStereoDemo.m`
