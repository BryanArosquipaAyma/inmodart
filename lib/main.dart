// Definimos los tipos de propiedades de forma sellada
sealed class Inmueble {}

class Casa extends Inmueble {
  final int habitaciones;
  final double metrosCuadrados;

  Casa(this.habitaciones, this.metrosCuadrados);
}

class Apartamento extends Inmueble {
  final int piso;
  final bool tieneAscensor;

  Apartamento(this.piso, this.tieneAscensor);
}

// Record para representar la ubicacion y el precio base
// (Latitud, Longitud, Zona, Precio)
typedef InfoFinanciera = (double lat, double lng, {String zona, double precio});

void procesarCatalogo(List<(Inmueble, InfoFinanciera)> catalogo) {
  print('--- REPORTE DE PROPIEDADES INMODART ---\n');

  for (var (inmueble, info) in catalogo) {

    // Destructuring del record
    var (lat, lng, zona: zonaNombrada, precio: precioBase) = info;

    // Pattern matching para determinar categoria
    String categoria = switch (inmueble) {
      Casa(habitaciones: > 4) => 'Mansion Familiar',
      Casa() => 'Casa Estandar',
      Apartamento(piso: > 10, tieneAscensor: true) => 'Penthouse / Atico',
      Apartamento(tieneAscensor: false) => 'Dep. Acceso por Escalera',
      _ => 'Propiedad General',
    };

    // Ajuste de precio usando relational patterns
    double precioFinal = switch (precioBase) {
      < 50000 => precioBase * 0.95,
      >= 50000 && <= 150000 => precioBase,
      _ => precioBase * 1.10,
    };

    print('Tipo: $categoria');
    print('Ubicacion: [$lat, $lng] en Zona: $zonaNombrada');
    print('Precio Final: \$${precioFinal.toStringAsFixed(2)}\n');
  }
}

void main() {

  // Lista de tuplas (Inmueble, InfoFinanciera)
  var listaPropiedades = [

    (
      Casa(5, 250.0),
      (-12.04, -77.03, zona: 'Miraflores', precio: 180000.0)
    ),

    (
      Apartamento(12, true),
      (-12.08, -76.99, zona: 'San Isidro', precio: 120000.0)
    ),

    (
      Apartamento(2, false),
      (-12.12, -77.01, zona: 'Surquillo', precio: 45000.0)
    ),

  ];

  procesarCatalogo(listaPropiedades);
}