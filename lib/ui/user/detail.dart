import 'package:flutter/material.dart';
import 'package:flutter_application_3/models/user.dart';

class UserDetailCard extends StatelessWidget {
  const UserDetailCard({super.key, required this.user});

  final User user;

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 132,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 6),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final address = user.address;
    final geo = address.geo;
    final company = user.company;

    final contactRows = <Widget>[
      if (user.email.isNotEmpty) _row('Correo electrónico', user.email),
      if (user.phone.isNotEmpty) _row('Teléfono', user.phone),
      if (user.website.isNotEmpty) _row('Sitio web', user.website),
    ];

    final addressRows = <Widget>[
      if (address.street.isNotEmpty) _row('Calle', address.street),
      if (address.suite.isNotEmpty) _row('Apartamento', address.suite),
      if (address.city.isNotEmpty) _row('Ciudad', address.city),
      if (address.zipcode.isNotEmpty) _row('Código postal', address.zipcode),
      if (geo.lat.isNotEmpty || geo.lng.isNotEmpty)
        _row('Coordenadas', '${geo.lat}, ${geo.lng}'),
    ];

    final companyRows = <Widget>[
      if (company.name.isNotEmpty) _row('Empresa', company.name),
      if (company.catchPhrase.isNotEmpty) _row('Eslogan', company.catchPhrase),
      if (company.bs.isNotEmpty) _row('Actividad', company.bs),
    ];

    final children = <Widget>[
      _sectionTitle('Contacto'),
      ...contactRows,
      if (addressRows.isNotEmpty) ...[
        const Divider(),
        _sectionTitle('Dirección'),
        ...addressRows,
      ],
      if (companyRows.isNotEmpty) ...[
        const Divider(),
        _sectionTitle('Empresa'),
        ...companyRows,
      ],
    ];

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: children,
        ),
      ),
    );
  }
}
