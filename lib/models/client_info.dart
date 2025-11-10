class ClientInfo {
  String name;
  String address;
  String reference;

  ClientInfo({this.name = '', this.address = '', this.reference = ''});

  Map<String, dynamic> toJson() {
    return {'name': name, 'address': address, 'reference': reference};
  }

  factory ClientInfo.fromJson(Map<String, dynamic> json) {
    return ClientInfo(
      name: json['name'] ?? '',
      address: json['address'] ?? '',
      reference: json['reference'] ?? '',
    );
  }

  ClientInfo copyWith({String? name, String? address, String? reference}) {
    return ClientInfo(
      name: name ?? this.name,
      address: address ?? this.address,
      reference: reference ?? this.reference,
    );
  }
}
