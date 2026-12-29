import 'package:gpx/gpx.dart';
import 'package:test/test.dart';

Gpx _read(String body) => GpxReader().fromString(
  '<gpx version="1.1" creator="x"><wpt lat="1" lon="2">'
  '<extensions>$body</extensions></wpt></gpx>',
);

void main() {
  test('attributes and text inside extensions survive a round trip', () {
    for (final body in [
      '<a unit="m">5</a>',
      '<a x="1"><b>2</b></a>',
      '<a x="1"/>',
    ]) {
      final xml = GpxWriter().asString(_read(body));

      expect(xml, contains('<extensions>$body</extensions>'));
    }
  });

  test('self-closing Garmin autoroute points keep their coordinates', () {
    final gpx = _read(
      '<gpxx:RoutePointExtension><gpxx:rpt lat="3" lon="4"/>'
      '</gpxx:RoutePointExtension>',
    );
    final point =
        gpx.wpts.single.typedExtensions!.garmin!.routePoint!.routePoints.single;

    expect(point.lat, 3);
    expect(point.lon, 4);
  });
}
