# Gestalt — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Gestalt
> 확인 날짜: 2026-12-30
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Gestalt — OS X 시스템 기능·버전 비트 조회](../../docs/PsychBasic/Gestalt.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
gestaltBits = Gestalt(selector)
```

### OS X

`Gestalt`는 컴퓨터의 특정 기능을 보고하는 동명의 Macintosh 시스템 범용 함수 `Gestalt`를 호출합니다. `Gestalt`는 조회하려는 기능을 식별하는 4문자 문자열 `"selector"`를 입력으로 받아, 조회 결과를 담은 32요소 논리 배열(`logical` array) `"gestaltBits"`를 반환합니다.

### 예시 (For example)

```matlab
gestaltbits = gestalt('sysa')
```

- 680x0 기반 Macintosh에서 실행하면 `gestaltbits(32)`가 `1`이 되고, PowerPC 기반 Macintosh에서 실행하면 `gestaltbits(31)`이 `1`이 됩니다.

4문자 셀렉터 코드(selector codes) 목록은 Carbon Gestalt Manager Reference(`web http://developer.apple.com/ ;`)를 참고하세요.

Carbon `Gestalt` 호출이 오류를 반환하면 MATLAB `Gestalt`는 논리 배열인 `gestaltBits` 대신 `double` 형식으로 오류 코드를 반환합니다. `Gestalt` 오류 코드는 다음과 같습니다:

- `gestaltUnknownErr` (`-5550`): 알 수 없는 오류입니다.
- `gestaltUndefSelectorErr` (`-5551`): 정의되지 않은 셀렉터가 Gestalt Manager에 전달되었습니다.
- `gestaltDupSelectorErr` (`-5552`): 이미 존재하는 항목을 추가하려고 시도했습니다.
- `gestaltLocationErr` (`-5553`): gestalt 함수 포인터가 시스템 힙(system heap)에 있지 않습니다.

MATLAB 6.0 이상에서는 Psychtoolbox가 `Gestalt`를 제공합니다. `Gestalt`는 이전 버전의 MATLAB에서 제공하던 동명의 함수를 동일하게 동작하도록 구현한 것입니다. Psychtoolbox `Gestalt`와 MATLAB `Gestalt`의 차이점은 다음 두 가지뿐입니다:

1. Psychtoolbox `Gestalt`는 `'Version'`을 전달받으면 자체 정보를 담은 구조체를 반환합니다. 예를 들면 다음과 같습니다:

```matlab
>> Gestalt('Version')

ans =

     version: '1.0.3.62269826'
       major: 1
       minor: 0
       point: 3
       build: 62269826
        date: 'Dec  7 2004'
        time: '17:10:26'
      module: 'Gestalt'
     project: 'OpenGL Psychtoolbox'
          os: 'Apple OS X'
    language: 'MATLAB'
     authors: [1x1 struct]
```

2. Psychtoolbox `Gestalt`는 어떤 `Gestalt` 오류가 발생하더라도 오류 코드를 반환합니다. MATLAB `Gestalt`는 오류 코드 `-5551`일 때 오류 코드를 반환하며, 다른 오류 코드에서의 동작은 알려져 있지 않습니다.

### OS 9

MATLAB 6.0 미만 버전에서는 MATLAB이 `Gestalt`를 제공합니다.

### WINDOWS

`Gestalt`는 Windows에는 존재하지 않습니다.

---

### 관련 항목 (See also)

`Screen('Computer?')`, `MacModelName`, `AppleVersion`

- 원문 파일 경로: `Psychtoolbox/PsychBasic/Gestalt.m`
