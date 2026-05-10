class doctor {
  List<Doctors> doctors;

  doctor({required this.doctors});

  factory doctor.fromJson(Map<String, dynamic> json) {
    return doctor(
      doctors: json["doctors"] != null
          ? List<Doctors>.from(
              json["doctors"].map((x) => Doctors.fromJson(x)),
            )
          : [],
    );
  }
}

class Doctors {
  final String id;
  final int npi;
  final String name;
  final String gender;
  final String phone;
  final Address address;
  final String credentials;
  final List<String> specialties;

  Doctors({
    required this.id,
    required this.npi,
    required this.name,
    required this.gender,
    required this.phone,
    required this.address,
    required this.credentials,
    required this.specialties,
  });

  factory Doctors.fromJson(Map<String, dynamic> json) {
    return Doctors(
      id: json["id"]?.toString() ?? "",
      npi: int.tryParse(json["npi"].toString()) ?? 0,
      name: json["name"]?.toString() ?? "",
      gender: json["gender"]?.toString() ?? "",
      phone: json["phone"]?.toString() ?? "",
      address: json["address"] != null
          ? Address.fromJson(json["address"])
          : Address.empty(),
      credentials: json["credentials"]?.toString() ?? "",
      specialties: json["specialties"] != null
          ? List<String>.from(json["specialties"])
          : [],
    );
  }
}

class Address {
  final String city;
  final String state;

  Address({required this.city, required this.state});

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      city: json["city"]?.toString() ?? "",
      state: json["state"]?.toString() ?? "",
    );
  }

  factory Address.empty() => Address(city: "", state: "");
}