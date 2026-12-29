# Screen('ReadNormalizedGammaTable') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-ReadNormalizedGammaTable
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('ReadNormalizedGammaTable') — 정규화 감마 테이블 조회](../../docs/Screen/ReadNormalizedGammaTable.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[gammatable, dacbits, reallutsize] = Screen('ReadNormalizedGammaTable', windowPtrOrScreenNumber [, physicalDisplay]);
```

지정한 화면 또는 창 `'windowPtrOrScreenNumber'`의 감마 테이블 `'gammatable'`을 읽어 반환합니다.

선택적 두 번째 반환 인자 `'dacbits'`로 비디오 DAC의 출력 해상도를 반환합니다. 실제 DAC 해상도를 조회할 수 없는 경우 "알 수 없음(Don't know)"을 의미하는 값으로 `dacbits=0`을 반환합니다. 현재 신뢰할 수 있는 `'dacbits'` 값을 보고하는 운영체제는 없습니다.

선택적 반환 인자 `'reallutsize'`로 하드웨어 룩업 테이블(LUT)의 실제 슬롯 수를 반환합니다. 현재 실제 LUT 크기를 보고하는 운영체제는 OS-X와 Linux뿐입니다.

MacOS-X에서는 선택적 `'physicalDisplay'` 플래그를 `1`로 설정할 수 있으며 기본값은 `0`입니다. 이 경우 `'windowPtrOrScreenNumber'` 인자(이때는 창 인덱스가 아니라 실제 화면 번호여야 함)는 논리적 장치(logical device) 대신 물리적으로 존재하는 디스플레이 장치(physical display device) 중에서 선택합니다. 클론(clone) 또는 미러(mirror) 모드 구성에서는 논리 디스플레이가 하나뿐이지만 서로 미러링하는 물리 디스플레이가 여러 개이므로, 여러 디스플레이에 서로 다른 감마 테이블을 할당하려는 경우 이 설정이 중요합니다. 물리 디스플레이와 논리 디스플레이의 화면 번호 체계는 서로 다르다는 점에 유의하십시오. 물리 디스플레이 인덱스 목록을 확인하려면 `Screen('Screens', 1);`을 호출하십시오.

GNU/Linux에서 선택적 `'physicalDisplay'` 매개변수는 다중 디스플레이 모드에서 감마 테이블을 읽어 올 비디오 출력을 선택합니다. Linux에서는 하나의 화면이 여러 비디오 디스플레이로 출력할 수 있으므로, 이 매개변수를 통해 각 디스플레이의 개별 감마 테이블을 조회할 수 있습니다. 기본값은 `-1`이며, 지정한 화면의 주 출력(primary output)에서 감마 테이블을 읽음을 의미합니다.

반환되는 테이블의 형식과 감마 테이블에 대한 추가 설명은 `Screen('LoadNormalizedGammaTable');`의 도움말을 참고하십시오.

### 관련 항목 (See also)

원문 기준 별도 관련 항목이 없습니다.
