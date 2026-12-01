# RoadRunner에서 GIST 맵 열기

## 요구 사항

- RoadRunner R2025b Update 1 권장
- 구매했거나 소속 기관에서 제공한 유효한 MathWorks RoadRunner 라이선스. 장면을 열거나 편집하려면 설치 후 라이선스를 활성화한다. [MathWorks 설치 및 활성화 안내](https://www.mathworks.com/help/roadrunner/ug/install-and-activate-roadrunner.html)
- 충분한 메모리와 GPU 메모리

프로젝트 파일의 메타데이터에는 `RoadRunner R2025b Update 1`로 저장된 것으로 기록되어 있다. 다른 버전에서 열 경우 원본 저장소를 직접 덮어쓰지 말고 복사본을 사용한다.

## GIST 전체 맵 열기

1. [README의 다운로드 명령](../README.md#대용량-파일)으로 저장소를 받는다.
2. RoadRunner를 실행한다.
3. 시작 화면에서 **Open Project**를 선택하고 다음 프로젝트 폴더를 지정한다.

   ```text
   maps/GIST_MAP/roadrunner_project
   ```

4. 프로젝트가 열리면 **File → Open Scene**에서 다음 장면을 선택한다.

   ```text
   Scenes/GIST_MAP.rrscene
   ```

5. asset 누락 경고가 발생하면 RoadRunner 기본 asset library가 설치되어 있는지 확인한다.

## OSM 원본

초기 도로 모델링에 사용한 OSM 자료는 다음 위치에 있다.

```text
maps/GIST_MAP/roadrunner_project/Source/map.osm
maps/GIST_MAP/roadrunner_project/Source/map.osm.rrmeta
```

## 최신 장면 재-export 권장 절차

현재 제공되는 export snapshot은 최신 `.rrscene`보다 앞선 시점에 생성되었다. 라이선스가 준비되면 최신 장면을 연 뒤 다음 파일을 같은 revision에서 다시 생성한다.

- `GIST_MAP.fbx`
- `GIST_MAP.xodr`
- `GIST_MAP.rrdata.xml`
- 필요시 `GIST_MAP.geojson`

FBX와 XODR의 기준 좌표, 이름 및 export 시점이 일치하는지 확인한다. export 결과는 기존 파일을 즉시 덮어쓰지 말고 새 revision 폴더에 저장한 뒤 비교한다.

## asset 관련 주의점

원래 RoadRunner 프로젝트에는 건물, 수목 및 샘플 asset이 다수 포함되어 있었으나 저장소에는 전체 asset library를 포함하지 않았다. 이는 다음 이유 때문이다.

- 전체 프로젝트 용량이 약 5GB 이상임
- RoadRunner 기본 asset과 외부 asset의 재배포 권한 확인 필요
- CARLA import 과정에서 대형 asset이 오류와 불완전한 변환을 유발함

필요한 asset이 누락된 경우 사용 중인 RoadRunner 설치의 asset library에서 다시 연결해야 한다.

## GIST 후문 장면 열기

후문 실패 구간 장면은 다음 위치에 있다.

```text
maps/GIST_REAR_GATE/roadrunner/source/GIST_REAR_GATE.rrscene
```

원본 파일명은 `failure_case_03.rrscene`이었으나 저장소의 외부 명칭을 명확하게 하기 위해 복사본을 `GIST_REAR_GATE.rrscene`으로 정리하였다.

1. RoadRunner에서 `GIST_MAP`과 동일한 프로젝트 또는 호환되는 프로젝트를 연다.
2. `GIST_REAR_GATE.rrscene`을 프로젝트의 `Scenes` 폴더로 복사한다.
3. **File → Open Scene**에서 `GIST_REAR_GATE.rrscene`을 연다.
4. asset 누락 경고가 나오면 기본 RoadRunner asset library 경로를 다시 연결한다.

CARLA용 export snapshot은 다음 위치에 있다.

```text
maps/GIST_REAR_GATE/roadrunner/export/
```

이 export에는 FBX, XODR, RoadRunner metadata, GeoJSON 및 도로 재질 텍스처가 포함된다.

