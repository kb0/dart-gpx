import 'package:gpx/gpx.dart';
import 'package:test/test.dart';

void main() {
  test('empty and padded numbers and times', () {
    final point = GpxReader()
        .fromString(
          '<gpx version="1.1" creator="x"><wpt lat="1" lon="2">'
          '<ele></ele><time> </time><sat>\n  4\n</sat>'
          '<magvar></magvar><dgpsid></dgpsid></wpt></gpx>',
        )
        .wpts
        .single;

    expect(point.ele, isNull);
    expect(point.time, isNull);
    expect(point.magvar, isNull);
    expect(point.dgpsid, isNull);
    expect(point.sat, 4);
  });
}
