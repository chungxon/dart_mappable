// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'factory_constructors_test.dart';

class VehicleMapper extends ClassMapperBase<Vehicle> {
  VehicleMapper._();

  static VehicleMapper? _instance;
  static VehicleMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = VehicleMapper._());
      CarMapper.ensureInitialized();
      TruckMapper.ensureInitialized();
      BikeMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'Vehicle';

  static String _$brand(Vehicle v) => v.brand;
  static const Field<Vehicle, String> _f$brand = Field('brand', _$brand);

  @override
  final MappableFields<Vehicle> fields = const {#brand: _f$brand};

  static Vehicle _instantiate(DecodingData data) {
    throw MapperException.missingSubclass(
      'Vehicle',
      'type',
      '${data.value['type']}',
    );
  }

  @override
  final Function instantiate = _instantiate;

  static Vehicle fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<Vehicle>(map);
  }

  static Vehicle fromJson(String json) {
    return ensureInitialized().decodeJson<Vehicle>(json);
  }
}

mixin VehicleMappable {
  String toJson();
  Map<String, dynamic> toMap();
  VehicleCopyWith<Vehicle, Vehicle, Vehicle> get copyWith;
}

abstract class VehicleCopyWith<$R, $In extends Vehicle, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({String? brand});
  VehicleCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class CarMapper extends SubClassMapperBase<Car> {
  CarMapper._();

  static CarMapper? _instance;
  static CarMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = CarMapper._());
      VehicleMapper.ensureInitialized().addSubMapper(_instance!);
    }
    return _instance!;
  }

  @override
  final String id = 'Car';

  static String _$brand(Car v) => v.brand;
  static const Field<Car, String> _f$brand = Field('brand', _$brand);

  @override
  final MappableFields<Car> fields = const {#brand: _f$brand};

  @override
  final String discriminatorKey = 'type';
  @override
  final dynamic discriminatorValue = 'Car';
  @override
  late final ClassMapperBase superMapper = VehicleMapper.ensureInitialized();

  static Car _instantiate(DecodingData data) {
    return Car(data.dec(_f$brand));
  }

  @override
  final Function instantiate = _instantiate;

  static Car fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<Car>(map);
  }

  static Car fromJson(String json) {
    return ensureInitialized().decodeJson<Car>(json);
  }
}

mixin CarMappable {
  String toJson() {
    return CarMapper.ensureInitialized().encodeJson<Car>(this as Car);
  }

  Map<String, dynamic> toMap() {
    return CarMapper.ensureInitialized().encodeMap<Car>(this as Car);
  }

  CarCopyWith<Car, Car, Car> get copyWith =>
      _CarCopyWithImpl<Car, Car>(this as Car, $identity, $identity);
  @override
  String toString() {
    return CarMapper.ensureInitialized().stringifyValue(this as Car);
  }

  @override
  bool operator ==(Object other) {
    return CarMapper.ensureInitialized().equalsValue(this as Car, other);
  }

  @override
  int get hashCode {
    return CarMapper.ensureInitialized().hashValue(this as Car);
  }
}

extension CarValueCopy<$R, $Out> on ObjectCopyWith<$R, Car, $Out> {
  CarCopyWith<$R, Car, $Out> get $asCar =>
      $base.as((v, t, t2) => _CarCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class CarCopyWith<$R, $In extends Car, $Out>
    implements VehicleCopyWith<$R, $In, $Out> {
  @override
  $R call({String? brand});
  CarCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _CarCopyWithImpl<$R, $Out> extends ClassCopyWithBase<$R, Car, $Out>
    implements CarCopyWith<$R, Car, $Out> {
  _CarCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<Car> $mapper = CarMapper.ensureInitialized();
  @override
  $R call({String? brand}) =>
      $apply(FieldCopyWithData({if (brand != null) #brand: brand}));
  @override
  Car $make(CopyWithData data) => Car(data.get(#brand, or: $value.brand));

  @override
  CarCopyWith<$R2, Car, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _CarCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

class TruckMapper extends SubClassMapperBase<Truck> {
  TruckMapper._();

  static TruckMapper? _instance;
  static TruckMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = TruckMapper._());
      VehicleMapper.ensureInitialized().addSubMapper(_instance!);
    }
    return _instance!;
  }

  @override
  final String id = 'Truck';

  static String _$brand(Truck v) => v.brand;
  static const Field<Truck, String> _f$brand = Field('brand', _$brand);
  static int _$cargoCapacity(Truck v) => v.cargoCapacity;
  static const Field<Truck, int> _f$cargoCapacity = Field(
    'cargoCapacity',
    _$cargoCapacity,
  );

  @override
  final MappableFields<Truck> fields = const {
    #brand: _f$brand,
    #cargoCapacity: _f$cargoCapacity,
  };

  @override
  final String discriminatorKey = 'type';
  @override
  final dynamic discriminatorValue = 'heavy-truck';
  @override
  late final ClassMapperBase superMapper = VehicleMapper.ensureInitialized();

  static Truck _instantiate(DecodingData data) {
    return Truck(data.dec(_f$brand), data.dec(_f$cargoCapacity));
  }

  @override
  final Function instantiate = _instantiate;

  static Truck fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<Truck>(map);
  }

  static Truck fromJson(String json) {
    return ensureInitialized().decodeJson<Truck>(json);
  }
}

mixin TruckMappable {
  String toJson() {
    return TruckMapper.ensureInitialized().encodeJson<Truck>(this as Truck);
  }

  Map<String, dynamic> toMap() {
    return TruckMapper.ensureInitialized().encodeMap<Truck>(this as Truck);
  }

  TruckCopyWith<Truck, Truck, Truck> get copyWith =>
      _TruckCopyWithImpl<Truck, Truck>(this as Truck, $identity, $identity);
  @override
  String toString() {
    return TruckMapper.ensureInitialized().stringifyValue(this as Truck);
  }

  @override
  bool operator ==(Object other) {
    return TruckMapper.ensureInitialized().equalsValue(this as Truck, other);
  }

  @override
  int get hashCode {
    return TruckMapper.ensureInitialized().hashValue(this as Truck);
  }
}

extension TruckValueCopy<$R, $Out> on ObjectCopyWith<$R, Truck, $Out> {
  TruckCopyWith<$R, Truck, $Out> get $asTruck =>
      $base.as((v, t, t2) => _TruckCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class TruckCopyWith<$R, $In extends Truck, $Out>
    implements VehicleCopyWith<$R, $In, $Out> {
  @override
  $R call({String? brand, int? cargoCapacity});
  TruckCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _TruckCopyWithImpl<$R, $Out> extends ClassCopyWithBase<$R, Truck, $Out>
    implements TruckCopyWith<$R, Truck, $Out> {
  _TruckCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<Truck> $mapper = TruckMapper.ensureInitialized();
  @override
  $R call({String? brand, int? cargoCapacity}) => $apply(
    FieldCopyWithData({
      if (brand != null) #brand: brand,
      if (cargoCapacity != null) #cargoCapacity: cargoCapacity,
    }),
  );
  @override
  Truck $make(CopyWithData data) => Truck(
    data.get(#brand, or: $value.brand),
    data.get(#cargoCapacity, or: $value.cargoCapacity),
  );

  @override
  TruckCopyWith<$R2, Truck, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _TruckCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

class BikeMapper extends SubClassMapperBase<Bike> {
  BikeMapper._();

  static BikeMapper? _instance;
  static BikeMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = BikeMapper._());
      VehicleMapper.ensureInitialized().addSubMapper(_instance!);
    }
    return _instance!;
  }

  @override
  final String id = 'Bike';

  static String _$brand(Bike v) => v.brand;
  static const Field<Bike, String> _f$brand = Field('brand', _$brand);

  @override
  final MappableFields<Bike> fields = const {#brand: _f$brand};

  @override
  final String discriminatorKey = 'type';
  @override
  final dynamic discriminatorValue = 'Bike';
  @override
  late final ClassMapperBase superMapper = VehicleMapper.ensureInitialized();

  static Bike _instantiate(DecodingData data) {
    return Bike(data.dec(_f$brand));
  }

  @override
  final Function instantiate = _instantiate;

  static Bike fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<Bike>(map);
  }

  static Bike fromJson(String json) {
    return ensureInitialized().decodeJson<Bike>(json);
  }
}

mixin BikeMappable {
  String toJson() {
    return BikeMapper.ensureInitialized().encodeJson<Bike>(this as Bike);
  }

  Map<String, dynamic> toMap() {
    return BikeMapper.ensureInitialized().encodeMap<Bike>(this as Bike);
  }

  BikeCopyWith<Bike, Bike, Bike> get copyWith =>
      _BikeCopyWithImpl<Bike, Bike>(this as Bike, $identity, $identity);
  @override
  String toString() {
    return BikeMapper.ensureInitialized().stringifyValue(this as Bike);
  }

  @override
  bool operator ==(Object other) {
    return BikeMapper.ensureInitialized().equalsValue(this as Bike, other);
  }

  @override
  int get hashCode {
    return BikeMapper.ensureInitialized().hashValue(this as Bike);
  }
}

extension BikeValueCopy<$R, $Out> on ObjectCopyWith<$R, Bike, $Out> {
  BikeCopyWith<$R, Bike, $Out> get $asBike =>
      $base.as((v, t, t2) => _BikeCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class BikeCopyWith<$R, $In extends Bike, $Out>
    implements VehicleCopyWith<$R, $In, $Out> {
  @override
  $R call({String? brand});
  BikeCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _BikeCopyWithImpl<$R, $Out> extends ClassCopyWithBase<$R, Bike, $Out>
    implements BikeCopyWith<$R, Bike, $Out> {
  _BikeCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<Bike> $mapper = BikeMapper.ensureInitialized();
  @override
  $R call({String? brand}) =>
      $apply(FieldCopyWithData({if (brand != null) #brand: brand}));
  @override
  Bike $make(CopyWithData data) => Bike(data.get(#brand, or: $value.brand));

  @override
  BikeCopyWith<$R2, Bike, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _BikeCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

class GarageMapper extends ClassMapperBase<Garage> {
  GarageMapper._();

  static GarageMapper? _instance;
  static GarageMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = GarageMapper._());
      VehicleMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'Garage';

  static List<Vehicle> _$vehicles(Garage v) => v.vehicles;
  static const Field<Garage, List<Vehicle>> _f$vehicles = Field(
    'vehicles',
    _$vehicles,
  );

  @override
  final MappableFields<Garage> fields = const {#vehicles: _f$vehicles};
  @override
  final bool ignoreNull = true;

  static Garage _instantiate(DecodingData data) {
    return Garage(data.dec(_f$vehicles));
  }

  @override
  final Function instantiate = _instantiate;

  static Garage fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<Garage>(map);
  }

  static Garage fromJson(String json) {
    return ensureInitialized().decodeJson<Garage>(json);
  }
}

mixin GarageMappable {
  String toJson() {
    return GarageMapper.ensureInitialized().encodeJson<Garage>(this as Garage);
  }

  Map<String, dynamic> toMap() {
    return GarageMapper.ensureInitialized().encodeMap<Garage>(this as Garage);
  }

  GarageCopyWith<Garage, Garage, Garage> get copyWith =>
      _GarageCopyWithImpl<Garage, Garage>(this as Garage, $identity, $identity);
  @override
  String toString() {
    return GarageMapper.ensureInitialized().stringifyValue(this as Garage);
  }

  @override
  bool operator ==(Object other) {
    return GarageMapper.ensureInitialized().equalsValue(this as Garage, other);
  }

  @override
  int get hashCode {
    return GarageMapper.ensureInitialized().hashValue(this as Garage);
  }
}

extension GarageValueCopy<$R, $Out> on ObjectCopyWith<$R, Garage, $Out> {
  GarageCopyWith<$R, Garage, $Out> get $asGarage =>
      $base.as((v, t, t2) => _GarageCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class GarageCopyWith<$R, $In extends Garage, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<$R, Vehicle, VehicleCopyWith<$R, Vehicle, Vehicle>> get vehicles;
  $R call({List<Vehicle>? vehicles});
  GarageCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _GarageCopyWithImpl<$R, $Out> extends ClassCopyWithBase<$R, Garage, $Out>
    implements GarageCopyWith<$R, Garage, $Out> {
  _GarageCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<Garage> $mapper = GarageMapper.ensureInitialized();
  @override
  ListCopyWith<$R, Vehicle, VehicleCopyWith<$R, Vehicle, Vehicle>>
  get vehicles => ListCopyWith(
    $value.vehicles,
    (v, t) => v.copyWith.$chain(t),
    (v) => call(vehicles: v),
  );
  @override
  $R call({List<Vehicle>? vehicles}) =>
      $apply(FieldCopyWithData({if (vehicles != null) #vehicles: vehicles}));
  @override
  Garage $make(CopyWithData data) =>
      Garage(data.get(#vehicles, or: $value.vehicles));

  @override
  GarageCopyWith<$R2, Garage, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _GarageCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

