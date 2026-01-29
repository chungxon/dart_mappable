import 'package:dart_mappable/dart_mappable.dart';
import 'package:test/test.dart';

part 'factory_constructors_test.mapper.dart';

@MappableClass(discriminatorKey: 'type')
abstract class Vehicle with VehicleMappable {
  String brand;
  Vehicle(this.brand);

  // Factory constructors pointing to subclasses
  factory Vehicle.car(String brand) = Car;
  factory Vehicle.truck(String brand, int cargoCapacity) = Truck;
  factory Vehicle.bike(String brand) = Bike;
}

@MappableClass()
class Car extends Vehicle with CarMappable {
  Car(super.brand);
}

@MappableClass(discriminatorValue: 'heavy-truck')
class Truck extends Vehicle with TruckMappable {
  int cargoCapacity;
  Truck(super.brand, this.cargoCapacity);
}

@MappableClass()
class Bike extends Vehicle with BikeMappable {
  Bike(super.brand);
}

@MappableClass(ignoreNull: true)
class Garage with GarageMappable {
  List<Vehicle> vehicles;

  Garage(this.vehicles);
}

void main() {
  group('Factory Constructors', () {
    test('Create car via factory', () {
      var car = Vehicle.car('Toyota');
      expect(car, isA<Car>());
      expect(car.brand, equals('Toyota'));
    });

    test('Create truck via factory', () {
      var truck = Vehicle.truck('Volvo', 5000);
      expect(truck, isA<Truck>());
      expect(truck.brand, equals('Volvo'));
      expect((truck as Truck).cargoCapacity, equals(5000));
    });

    test('Create bike via factory', () {
      var bike = Vehicle.bike('Harley');
      expect(bike, isA<Bike>());
      expect(bike.brand, equals('Harley'));
    });

    test('Encode car via factory', () {
      var car = Vehicle.car('Honda');
      var json = car.toJson();
      expect(json, equals('{"brand":"Honda","type":"Car"}'));
    });

    test('Decode car', () {
      var car = VehicleMapper.fromJson('{"brand":"Toyota","type":"Car"}');
      expect(car, isA<Car>());
      expect(car.brand, equals('Toyota'));
    });

    test('Decode truck with custom discriminator value', () {
      var truck = VehicleMapper.fromJson(
        '{"brand":"Volvo","cargoCapacity":5000,"type":"heavy-truck"}',
      );
      expect(truck, isA<Truck>());
      expect(truck.brand, equals('Volvo'));
      expect((truck as Truck).cargoCapacity, equals(5000));
    });

    test('Encode truck via factory', () {
      var truck = Vehicle.truck('MAN', 3000);
      var json = truck.toJson();
      expect(
        json,
        equals('{"brand":"MAN","cargoCapacity":3000,"type":"heavy-truck"}'),
      );
    });

    test('Decode bike', () {
      var bike = VehicleMapper.fromJson('{"brand":"Yamaha","type":"Bike"}');
      expect(bike, isA<Bike>());
      expect(bike.brand, equals('Yamaha'));
    });

    test('Encode bike via factory', () {
      var bike = Vehicle.bike('Ducati');
      var json = bike.toJson();
      expect(json, equals('{"brand":"Ducati","type":"Bike"}'));
    });

    test('Decode in collection', () {
      var garage = GarageMapper.fromMap({
        'vehicles': [
          {'brand': 'Tesla', 'type': 'Car'},
          {'brand': 'Scania', 'cargoCapacity': 4000, 'type': 'heavy-truck'},
          {'brand': 'Honda', 'type': 'Bike'},
        ],
      });

      expect(garage.vehicles.length, equals(3));
      expect(garage.vehicles[0], isA<Car>());
      expect(garage.vehicles[1], isA<Truck>());
      expect(garage.vehicles[2], isA<Bike>());
    });

    test('Encode collection with factory-created vehicles', () {
      var garage = Garage([
        Vehicle.car('BMW'),
        Vehicle.truck('Renault', 2500),
        Vehicle.bike('KTM'),
      ]);

      var map = garage.toMap();
      expect(map['vehicles'].length, equals(3));
      expect(map['vehicles'][0]['type'], equals('Car'));
      expect(map['vehicles'][1]['type'], equals('heavy-truck'));
      expect(map['vehicles'][2]['type'], equals('Bike'));
    });
  });
}
