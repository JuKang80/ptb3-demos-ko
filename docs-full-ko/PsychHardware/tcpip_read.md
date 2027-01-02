# tcpip_read — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/tcpip_read
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [tcpip_read — tcpip 연결에서 바이트·원소 읽기](../../docs/PsychHardware/tcpip_read.md)

---

##### > Psychtoolbox > PsychHardware > iViewXToolbox > tcp_udp_ip > tcpip

```matlab
str=tcpip_read(fid,len,datatype)
str=tcpip_read(fid,len)
```

- `fid`: 파일 ID입니다.
- `len`: 읽을 최대 길이입니다.
- `datatype`: 어떤 데이터 타입으로 읽을지 지정하는 선택적 문자 배열 인자입니다.

지정한 개수만큼의 문자(바이트) 또는 지정된 경우 다른 데이터 타입의 원소를 읽습니다. 데이터는 지정된 데이터 타입으로 반환됩니다. 다양한 데이터 타입의 이름에 대한 자세한 내용은 `fwrite`를 참고하십시오.

현재 더 이상 읽을 문자가 없으면 `len`에 도달하기 전에 연산이 중단됩니다(비차단, non-blocking).

### 문제점 (Problems)

`'char'` 형식의 `tcpip` 스트림에서 타입 변환을 수행하는 것은 매우 느립니다! 이 기능을 사용한다면 더 나은 방법이 있다는 점을 알아 두어야 합니다. MathWorks 사용자 기여 FTP 사이트에서 제공되는 `u8read()`와 `u8write()`를 사용하면 스크립트에서 이후에 이 `char` 스트림을 다른 데이터 타입으로 변환하는 더 나은 방법이 될 수 있습니다.

향후에는 이와 유사한 기능이 툴박스 내부에 포함될 예정입니다.

### 예시 1 (EXAMPLE 1)

```matlab
data=tcpip_read(fid,20,'double');
```

`tcpip` 연결에서 `'double'` 타입의 원소를 (최대) 20개 읽습니다.

### 예시 2 (EXAMPLE 2)

```matlab
data=tcpip_read(fid,20);
```

`tcpip` 연결에서 문자(바이트)를 읽습니다.

### 예시 3 (EXAMPLE 3)

```matlab
data=tcpip_read(fid,1024,'uint16');
```

`uint16` 데이터 타입의 원소를 1024개 읽습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychHardware/iViewXToolbox/tcp_udp_ip/tcpip/tcpip_read.m`
