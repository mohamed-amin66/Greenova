part of 'plant_dashboard.dart';

const _ink = GreenovaColors.ink, _green = GreenovaColors.forest;
const _tones = [
  Color(0xffe0f6e5),
  Color(0xfffff1d2),
  Color(0xffe4efff),
  Color(0xfff4eaff)
];
const _accents = [
  GreenovaColors.leaf,
  GreenovaColors.wheat,
  GreenovaColors.water,
  GreenovaColors.terracotta
];

TextStyle _type(double size,
        {Color color = _ink, FontWeight weight = FontWeight.w700}) =>
    TextStyle(
        fontSize: size,
        fontFamily: size >= 19 ? AppTheme.displayFont : null,
        fontWeight: weight,
        height: 1.16,
        color: color,
        letterSpacing: -.25);

// The transparent atlas has four columns and two rows.
Widget _art(int index, double size) => SizedBox.square(
    dimension: size,
    child: ClipRect(
        child: OverflowBox(
            alignment: Alignment((index % 4) * 2 / 3 - 1, index < 4 ? -1 : 1),
            minWidth: 4 * size,
            maxWidth: 4 * size,
            minHeight: 2 * size,
            maxHeight: 2 * size,
            child: Image.asset('assets/images/health_icons.png',
                cacheWidth: 800,
                fit: BoxFit.fill,
                excludeFromSemantics: true))));

Widget _panel(Widget child,
        {Color color = Colors.white, VoidCallback? tap, double radius = 17}) =>
    Card(
        margin: EdgeInsets.zero,
        color: color,
        surfaceTintColor: Colors.transparent,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius)),
        elevation: 3,
        shadowColor: const Color(0x44145025),
        clipBehavior: Clip.antiAlias,
        child: tap == null ? child : InkWell(onTap: tap, child: child));

Widget _pill(String text, VoidCallback tap,
        {Widget? icon,
        Color color = _green,
        Color foreground = Colors.white}) =>
    ElevatedButton(
        style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: foreground,
            minimumSize: const Size(0, 34),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            shape: const StadiumBorder(),
            elevation: 2),
        onPressed: tap,
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (icon != null) ...[icon, const SizedBox(width: 4)],
          Flexible(
              child: Text(text,
                  textAlign: TextAlign.center,
                  style: _type(11.5, color: foreground)))
        ]));

Widget _banner(VoidCallback plants, VoidCallback add) =>
    _panel(LayoutBuilder(builder: (context, c) {
      final scale = (c.maxWidth / 390).clamp(.88, 1.27);
      final large = MediaQuery.textScalerOf(context).scale(12) > 15;
      return Stack(children: [
        Positioned.fill(
            child: Image.asset('assets/images/health_art.png',
                cacheWidth: 1200,
                fit: BoxFit.cover,
                alignment: const Alignment(.63, 0),
                excludeFromSemantics: true)),
        if (large)
          const Positioned.fill(child: ColoredBox(color: Color(0x99ffffff))),
        Padding(
            padding: EdgeInsets.fromLTRB(16 * scale, 17 * scale, 8, 10 * scale),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                  width: 32 * scale,
                  height: 3,
                  decoration: BoxDecoration(
                      color: const Color(0xff49af35),
                      borderRadius: BorderRadius.circular(8))),
              SizedBox(height: 7 * scale),
              Text('Prenez soin\nde vos cultures',
                  style: _type(23 * scale, weight: FontWeight.w900)),
              SizedBox(height: 6 * scale),
              Text('Une agriculture plus saine,\nune récolte plus abondante',
                  style: _type(11.5 * scale, weight: FontWeight.w600)),
              SizedBox(height: 9 * scale),
              Wrap(spacing: 7, children: [
                _pill('Mes plantes', plants,
                    icon: _art(4, 18), color: Colors.white, foreground: _ink),
                _pill('Ajouter une plante', add,
                    icon: const Icon(Icons.add, size: 18),
                    color: const Color(0xff008d39)),
              ])
            ]))
      ]);
    }));

typedef _Link = ({
  String title,
  String short,
  int count,
  int art,
  VoidCallback tap
});

Widget _metrics(List<_Link> links) => LayoutBuilder(builder: (context, c) {
      final scaled = MediaQuery.textScalerOf(context).scale(12);
      final columns = c.maxWidth < 270 || scaled > 18
          ? 1
          : c.maxWidth >= 700 && scaled < 15
              ? 4
              : 2;
      final width = (c.maxWidth - 8 * (columns - 1)) / columns;
      final size = (width * .255).clamp(34.0, 58.0);
      return Wrap(spacing: 8, runSpacing: 8, children: [
        for (final link in links)
          SizedBox(
              width: width,
              child: _panel(
                  Padding(
                      padding: const EdgeInsets.fromLTRB(10, 9, 9, 7),
                      child: Column(children: [
                        Row(children: [
                          Container(
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: _accents[link.art]
                                      .withValues(alpha: .13)),
                              child: _art(link.art, size)),
                          const SizedBox(width: 8),
                          Expanded(
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                Row(children: [
                                  Expanded(
                                      child: Text('${link.count}',
                                          style: _type(25,
                                              weight: FontWeight.w900))),
                                  Container(
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: _accents[link.art]
                                              .withValues(alpha: .12)),
                                      child: Icon(Icons.chevron_right_rounded,
                                          size: 20, color: _accents[link.art]))
                                ]),
                                Text(link.title,
                                    style: _type(11.5, weight: FontWeight.w600))
                              ]))
                        ]),
                        const SizedBox(height: 5),
                        Container(
                            height: 3,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                gradient: LinearGradient(colors: [
                                  _accents[link.art],
                                  _accents[link.art].withValues(alpha: .08)
                                ])))
                      ])),
                  color: _tones[link.art],
                  tap: link.tap))
      ]);
    });

Widget _heading(IconData icon, String title, String action, VoidCallback tap) =>
    Row(children: [
      if (icon == Icons.bolt_rounded)
        const CircleAvatar(
            radius: 12,
            backgroundColor: _green,
            child: Icon(Icons.bolt_rounded, color: Colors.white, size: 19))
      else
        Icon(icon, color: _green, size: 24),
      const SizedBox(width: 7),
      Expanded(child: Text(title, style: _type(16))),
      Flexible(
          child: Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                  onPressed: tap,
                  style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      foregroundColor: _green,
                      minimumSize: const Size(0, 36)),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Flexible(
                        child: Text(action, style: _type(11.5, color: _green))),
                    const Icon(Icons.arrow_forward, size: 16)
                  ]))))
    ]);

Widget _quick(List<_Link> links, VoidCallback more) => _panel(Padding(
    padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
    child: Column(children: [
      _heading(Icons.bolt_rounded, 'Accès rapide', 'Tout voir', more),
      LayoutBuilder(builder: (context, c) {
        final columns =
            c.maxWidth < 305 || MediaQuery.textScalerOf(context).scale(12) > 14
                ? 2
                : 4;
        final order = [links[0], links[2], links[1], links[3]];
        return Wrap(spacing: 8, runSpacing: 8, children: [
          for (final (i, link) in order.indexed)
            SizedBox(
                width: (c.maxWidth + 8) / columns - 8,
                child: _panel(
                    Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 7, horizontal: 2),
                        child: Column(children: [
                          _art([0, 2, 6, 7][i], 34),
                          Text(link.short,
                              textAlign: TextAlign.center, style: _type(10.5))
                        ])),
                    color: _tones[i % 3],
                    radius: 12,
                    tap: link.tap))
        ]);
      })
    ])));

Widget _demo(VoidCallback tap) => _panel(LayoutBuilder(builder: (context, c) {
      final narrow =
          c.maxWidth < 330 || MediaQuery.textScalerOf(context).scale(12) > 14;
      final button = _pill('Charger les exemples', tap,
          icon: const Icon(Icons.play_arrow, size: 17));
      return Padding(
          padding: const EdgeInsets.all(8),
          child: Row(children: [
            _art(5, (c.maxWidth * .21).clamp(52.0, 90.0)),
            const SizedBox(width: 5),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text('Données de démonstration', style: _type(12.5)),
                  const SizedBox(height: 4),
                  Text('Explorez les fonctionnalités avec des exemples.',
                      style: _type(10.5, weight: FontWeight.w500)),
                  if (narrow) button
                ])),
            if (!narrow) ...[
              const SizedBox(width: 6),
              SizedBox(width: 104, child: button)
            ]
          ]));
    }), color: const Color(0xffdef5bd));

Widget _activity(
        Plant p, db.Observation? obs, HealthOverview info, VoidCallback tap) =>
    InkWell(
        onTap: tap,
        child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(children: [
              _art(obs == null ? 4 : 3, 38),
              const SizedBox(width: 8),
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text(
                        obs == null
                            ? 'Nouvelle plante ajoutée'
                            : 'Nouvelle observation',
                        style: _type(12.5)),
                    const SizedBox(height: 3),
                    Text(
                        '${info.crops[p.cropId] ?? p.cropId} · ${info.plots[p.plotId] ?? p.plotId} · ${plantDate(obs?.observedAt ?? p.createdAt)}',
                        style: _type(11,
                            color: const Color(0xff486357),
                            weight: FontWeight.w500))
                  ])),
              const SizedBox(width: 5),
              Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  decoration: BoxDecoration(
                      color: _tones[0],
                      borderRadius: BorderRadius.circular(24)),
                  child:
                      const Icon(Icons.chevron_right, size: 16, color: _green))
            ])));
