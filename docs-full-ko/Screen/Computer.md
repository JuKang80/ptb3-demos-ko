# Screen('Computer') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-Computer
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('Computer') — 현재 컴퓨터와 OS 환경 정보 조회](../../docs/Screen/Computer.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
comp=Screen('Computer')
```

컴퓨터에 대한 정보를 가져옵니다. 결과는 컴퓨터 정보를 담고 있는 구조체(`struct`)입니다. 반환되는 구조체의 최상위 플래그는 모든 운영체제에서 사용할 수 있으며 운영체제를 식별합니다: `'macintosh'`, `'windows'`, `'osx'`, `'linux'`. `'system'`은 운영체제 버전에 대한 정보를 담고 있습니다. `'gstreamer'`는 `Screen()`에 GStreamer 지원이 컴파일되어 포함되었는지 여부를 알려 줍니다. `'supported'`는 해당 Psychtoolbox 릴리스 시점에 해당 운영체제가 지원되었는지 여부를 알려 줍니다. 즉 해당 시스템이 해당 Psychtoolbox와 함께 테스트되어 동작함이 확인되었는지, 따라서 이 시스템에서 Psychtoolbox가 동작할 것으로 어느 정도 기대할 수 있는지를 뜻합니다. 그러나 충분히 최신 시스템이 아니라면 지원이 이미 종료되었을 수 있으므로, 이 값이 문제가 발생했을 때 지원을 받을 수 있음을 의미하지는 않습니다. `'MACAddress'`에는 이더넷 어댑터의 MAC 주소가 들어 있을 수 있습니다.

다른 모든 필드나 추가 하위 구조체는 플랫폼에 따라 다르므로 그 존재에 의존할 수 없습니다.

`SCREEN 'Computer'`는 더 이상 다음의 구식(obsolete) 사용법을 지원하지 않습니다.

```matlab
[model,owner,system,processor,cache,fpu,hz,busHz,vm,pci,emulating]=SCREEN('Computer')
```

### 관련 항목 (See also)

원문 기준 별도 관련 항목이 없습니다.
