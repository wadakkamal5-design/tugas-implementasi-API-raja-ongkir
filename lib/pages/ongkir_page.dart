import 'package:flutter/material.dart';
import '../services/rajaongkir_service.dart';

class OngkirPage extends StatefulWidget {
  const OngkirPage({super.key});

  @override
  State<OngkirPage> createState() => _OngkirPageState();
}

class _OngkirPageState extends State<OngkirPage> {
  final RajaOngkirService service = RajaOngkirService();

  final TextEditingController beratController =
      TextEditingController();

  List provinces = [];

  List originCities = [];
  List destinationCities = [];

  String? selectedOriginProvince;
  String? selectedOriginCity;

  String? selectedDestinationProvince;
  String? selectedDestinationCity;

  bool isLoadingProvince = true;
  bool isLoadingOriginCity = false;
  bool isLoadingDestinationCity = false;

  double totalBerat = 0;

  @override
  void initState() {
    super.initState();
    loadProvinces();
  }

  Future<void> loadProvinces() async {
    try {
      final result = await service.getProvinces();

      setState(() {
        provinces = result;
        isLoadingProvince = false;
      });
    } catch (e) {
      setState(() {
        isLoadingProvince = false;
      });
    }
  }

  Future<void> loadOriginCity(String provinceId) async {
    setState(() {
      isLoadingOriginCity = true;
      originCities = [];
      selectedOriginCity = null;
    });

    try {
      final result = await service.getCities(provinceId);

      setState(() {
        originCities = result;
        isLoadingOriginCity = false;
      });
    } catch (e) {
      setState(() {
        isLoadingOriginCity = false;
      });
    }
  }

  Future<void> loadDestinationCity(String provinceId) async {
    setState(() {
      isLoadingDestinationCity = true;
      destinationCities = [];
      selectedDestinationCity = null;
    });

    try {
      final result = await service.getCities(provinceId);

      setState(() {
        destinationCities = result;
        isLoadingDestinationCity = false;
      });
    } catch (e) {
      setState(() {
        isLoadingDestinationCity = false;
      });
    }
  }

  Widget buildDropdown({
    required String label,
    required String? value,
    required List items,
    required Function(String?) onChanged,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      items: items.map<DropdownMenuItem<String>>((item) {
        return DropdownMenuItem<String>(
          value: item['id'].toString(),
          child: Text(item['name']),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }

  @override
  void dispose() {
    beratController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cek Ongkir RajaOngkir"),
        centerTitle: true,
      ),
      body: isLoadingProvince
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  const Text(
                    "ASAL",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  buildDropdown(
                    label: "Provinsi Asal",
                    value: selectedOriginProvince,
                    items: provinces,
                    onChanged: (value) {
                      setState(() {
                        selectedOriginProvince = value;
                      });

                      if (value != null) {
                        loadOriginCity(value);
                      }
                    },
                  ),

                  const SizedBox(height: 15),

                  isLoadingOriginCity
                      ? const Center(
                          child:
                              CircularProgressIndicator(),
                        )
                      : buildDropdown(
                          label: "Kota Asal",
                          value: selectedOriginCity,
                          items: originCities,
                          onChanged: (value) {
                            setState(() {
                              selectedOriginCity =
                                  value;
                            });
                          },
                        ),

                  const SizedBox(height: 30),

                  const Divider(),

                  const SizedBox(height: 30),

                  const Text(
                    "TUJUAN",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  buildDropdown(
                    label: "Provinsi Tujuan",
                    value:
                        selectedDestinationProvince,
                    items: provinces,
                    onChanged: (value) {
                      setState(() {
                        selectedDestinationProvince =
                            value;
                      });

                      if (value != null) {
                        loadDestinationCity(value);
                      }
                    },
                  ),

                  const SizedBox(height: 15),

                  isLoadingDestinationCity
                      ? const Center(
                          child:
                              CircularProgressIndicator(),
                        )
                      : buildDropdown(
                          label: "Kota Tujuan",
                          value:
                              selectedDestinationCity,
                          items: destinationCities,
                          onChanged: (value) {
                            setState(() {
                              selectedDestinationCity =
                                  value;
                            });
                          },
                        ),

                  const SizedBox(height: 25),

                  TextField(
                    controller: beratController,
                    keyboardType:
                        TextInputType.number,
                    decoration:
                        const InputDecoration(
                      labelText:
                          "Berat Barang (gram)",
                      border:
                          OutlineInputBorder(),
                      prefixIcon:
                          Icon(Icons.scale),
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          totalBerat =
                              double.tryParse(
                                    beratController
                                        .text,
                                  ) ??
                                  0;
                        });
                      },
                      child: const Text(
                        "Hitung Berat",
                        style: TextStyle(
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      border: Border.all(
                        color: Colors.blue,
                      ),
                      borderRadius:
                          BorderRadius.circular(
                        10,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "HASIL",
                          style: TextStyle(
                            fontWeight:
                                FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Text(
                          "Total Berat : ${totalBerat.toStringAsFixed(0)} gram",
                          style:
                              const TextStyle(
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}