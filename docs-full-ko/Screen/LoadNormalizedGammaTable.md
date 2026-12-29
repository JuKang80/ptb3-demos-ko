# Screen('LoadNormalizedGammaTable') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-LoadNormalizedGammaTable
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('LoadNormalizedGammaTable') — 정규화 하드웨어 감마 테이블 로드](../../docs/Screen/LoadNormalizedGammaTable.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[oldtable, success] = Screen('LoadNormalizedGammaTable', windowPtrOrScreenNumber, table [, loadOnNextFlip][, physicalDisplay][, ignoreErrors]);
```

지정한 화면 또는 창 `'windowPtrOrScreenNumber'`의 감마 테이블(gamma table)을 로드합니다.

새 하드웨어 감마 테이블 `'table'`은 `'nrows'`행 × `3`열 행렬로 전달해야 합니다. 각 행은 프레임버퍼의 단일 색상 인덱스 값에 대응하며, 출력에 사용할 빨강(Red), 초록(Green), 파랑(Blue) 값을 담습니다. 1열은 빨강 값, 2열은 초록 값, 3열은 파랑 값입니다. 값은 `0.0`(어두운 픽셀)과 `1.0`(최대 출력 강도) 사이 범위에 있어야 합니다. 예를 들어 `table(127,1)=0.67`은 빨강 색상 값 `127`이 최대 빨강 채널 강도의 67%로 표시되어야 함을 의미하며, `table(32, 3)=0.11`은 파랑 색상 값 `32`가 최대 파랑 채널 강도의 11%로 표시되어야 함을 의미합니다. `0`~`1` 범위의 값은 하드웨어 DAC가 달성할 수 있는 정밀도(일반적으로 8~10비트)로 하드웨어에 매핑됩니다.

필요한 행 수 `'nrows'`는 일반 소비자용 그래픽 카드에서 보통 `256`입니다.

그래픽 카드의 감마 테이블을 업데이트하기 위해 `'loadOnNextFlip'` 플래그를 `2` 미만으로 설정한 경우 다음 제한이 적용됩니다. MS-Windows에서는 그래픽 카드용으로 `256`행 감마 테이블만 허용됩니다. OS-X에서는 `256`행 대신 `512`, `1024`, `2048`, …, `65535`행을 전달할 수도 있지만, 이는 극히 일부 특수 용도에서만 의미가 있습니다. Linux/X11에서는 일부 전문가용 그래픽 카드(예: 일부 NVidia QuadroFX 카드)에서 OS-X와 마찬가지로 `256`행보다 많은 행을 전달할 수 있습니다.

`'ScreenNumber'`로 온스크린 창의 인덱스를 제공하고 선택적 플래그 `'loadOnNextFlip'`을 `1`로 설정하면, 감마 테이블 업데이트가 즉시 일어나지 않고 `Screen('Flip', windowPtrOrScreenNumber)` 명령이 실행될 때 수행됩니다. 이를 통해 시각 자극의 변경과 감마 테이블의 변경을 서로 동기화하고 수직 귀선(vertical retrace)에도 맞출 수 있습니다. 플래그가 기본값인 `0`이면 감마 테이블 업데이트는 다음 수직 귀선 시점(그래픽 드라이버가 수직 귀선 동기화를 지원하지 않는 경우 즉시)에 일어납니다. `'loadOnNextFlip'` 플래그를 `2`로 설정하면 제공한 테이블을 그래픽 카드의 하드웨어 테이블이 아니라 Bits++ 박스 같은 특수 디스플레이 장치의 하드웨어 테이블에 로드합니다. 이 값은 색상 룩업 테이블 애니메이션(color lookup table animation)용 CLUT을 로드하는 데에도 사용할 수 있습니다. 색상 룩업 테이블 애니메이션을 활성화하고 사용하는 방법은 `'help PsychImaging'`의 `'EnableCLUTMapping'` 섹션을 참고하십시오.

MacOS-X에서는 선택적 `'physicalDisplay'` 플래그를 `1`로 설정할 수 있으며 기본값은 `0`입니다. 이 경우 `'windowPtrOrScreenNumber'` 인자(이때는 창 인덱스가 아니라 실제 화면 번호여야 함)는 논리적 장치(logical device) 대신 물리적으로 존재하는 디스플레이 장치(physical display device) 중에서 선택합니다. 클론(clone) 또는 미러(mirror) 모드 구성에서는 논리 디스플레이가 하나뿐이지만 서로 미러링하는 물리 디스플레이가 여러 개이므로, 여러 디스플레이에 서로 다른 감마 테이블을 할당하려는 경우 이 설정이 중요합니다. 물리 디스플레이와 논리 디스플레이의 화면 번호 체계는 서로 다르다는 점에 유의하십시오. 물리 디스플레이 인덱스 목록을 확인하려면 `Screen('Screens', 1);`을 호출하십시오.

GNU/Linux X11에서 선택적 `'physicalDisplay'` 매개변수는 다중 디스플레이 모드에서 감마 테이블을 적용할 비디오 출력을 선택합니다. Linux/X11에서는 하나의 화면이 여러 비디오 디스플레이로 출력할 수 있으므로, 이 매개변수를 통해 각 디스플레이에 개별 감마 테이블을 설정할 수 있습니다. 기본값은 `-1`이며, 지정한 화면의 모든 출력에 동일한 감마 테이블을 적용함을 의미합니다.

선택적 `'ignoreErrors'` 매개변수를 `1`로 설정하면, `'loadOnNextFlip' == 0`으로 즉시 업데이트를 요청했을 때 운영체제가 감마 테이블 업데이트를 거부하더라도 스크립트를 중단하지 않고 계속 실행하도록 요청합니다. 선택적 두 번째 반환 인자 `'success'`는 성공 시 `1`, 즉시 업데이트가 거부된 경우 `0`을 반환합니다. `'loadOnNextFlip' > 0`을 통한 지연 업데이트(deferred update)에서는 `'ignoreErrors'`가 무시됩니다.

OSX와 Linux/X11에서는 이 함수가 임의의 감마 테이블을 받아들이므로 CLUT 애니메이션에 적합하지만, 가급적 CLUT 애니메이션을 피하거나 대신 `PsychImaging(...'EnableCLUTMapping'...)` 방식을 사용해야 합니다. 오늘날 CLUT 애니메이션은 거의 항상 잘못된 접근 방식입니다. 정말로 필요하다면 `PsychImaging()` 기반 방식이 크로스 플랫폼 호환성과 신뢰할 수 있는 타이밍을 제공합니다.

Microsoft Windows에서는 단조 증가(monotonically increasing)하는 값을 가진 테이블만 유효한 것으로 간주됩니다. 다른 테이블은 운영체제에 의해 거부되므로 CLUT 애니메이션에는 적합하지 않으며, 디스플레이 장치의 선형화(linearizing) 또는 보정(calibrating) 용도로만 사용할 수 있습니다. Microsoft Windows는 단조성 외에도 알려지지 않은 추가 제약을 부과하므로, 일반적으로 정규 감마 보정 테이블과 유사하지 않은 값은 문제를 일으킬 수 있습니다. 현재 Wayland 디스플레이 서버와 함께 사용하는 Linux에도 유사한 제한이 적용됩니다.

이 함수는 선택적 첫 번째 반환 인자로 기존 감마 테이블을 반환하며, 즉시 업데이트(`'loadOnNextFlip' == 0`)인 경우 선택적 두 번째 반환 인자로 성공 상태 코드(성공 시 `1`, 실패 시 `0`)를 반환합니다.

### 관련 항목 (See also)

`ReadNormalizedGammaTable`
