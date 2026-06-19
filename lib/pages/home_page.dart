import 'package:flutter/material.dart';
import '../models/mahasiswa.dart';
import '../services/api_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState
    extends State<HomePage> {
  List<Mahasiswa> mahasiswa = [];

  final nimController =
      TextEditingController();

  final namaController =
      TextEditingController();

  int? selectedId;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    mahasiswa =
        await ApiService.getMahasiswa();

    setState(() {});
  }

  Future<void> simpanData() async {
    bool berhasil;

    if (selectedId == null) {
      berhasil =
          await ApiService.tambahMahasiswa(
        nim: nimController.text,
        nama: namaController.text,
      );
    } else {
      berhasil =
          await ApiService.updateMahasiswa(
        id: selectedId!,
        nim: nimController.text,
        nama: namaController.text,
      );
    }

    if (berhasil) {
      nimController.clear();
      namaController.clear();
      selectedId = null;

      await loadData();
    }
  }

  Future<void> hapusData(int id) async {
    bool berhasil =
        await ApiService.deleteMahasiswa(
      id,
    );

    if (berhasil) {
      await loadData();
    }
  }

  void editData(Mahasiswa mhs) {
    selectedId = mhs.id;

    nimController.text = mhs.nim;
    namaController.text = mhs.nama;

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "DATA MAHASISWA ATMA LUHUR",
        ),
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(16),

        child: Column(
          children: [

            TextField(
              controller:
                  nimController,
              decoration:
                  const InputDecoration(
                hintText: "NIM",
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(
              height: 10,
            ),

            TextField(
              controller:
                  namaController,
              decoration:
                  const InputDecoration(
                hintText: "Nama",
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(
              height: 10,
            ),

            SizedBox(
              width:
                  double.infinity,
              child: ElevatedButton(
                onPressed:
                    simpanData,

                child: Text(
                  selectedId ==
                          null
                      ? "Simpan"
                      : "Update",
                ),
              ),
            ),

            const SizedBox(
              height: 15,
            ),

            Expanded(
              child:
                  ListView.builder(
                itemCount:
                    mahasiswa.length,

                itemBuilder:
                    (context,
                        index) {
                  final item =
                      mahasiswa[
                          index];

                  return Card(
                    child:
                        ListTile(
                      leading:
                          CircleAvatar(
                        child: Text(
                          item.id
                              .toString(),
                        ),
                      ),

                      title: Text(
                        item.nama,
                      ),

                      subtitle:
                          Text(
                        item.nim,
                      ),

                      trailing:
                          Row(
                        mainAxisSize:
                            MainAxisSize
                                .min,

                        children: [

                          IconButton(
                            icon:
                                const Icon(
                              Icons
                                  .edit,
                              color: Color.fromARGB(255, 13, 32, 48),
                            ),
                            onPressed:
                                () {
                              editData(
                                  item);
                            },
                          ),

                          IconButton(
                            icon:
                                const Icon(
                              Icons
                                  .delete,
                              color: Colors
                                  .red,
                            ),
                            onPressed:
                                () {
                              hapusData(
                                  item.id);
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}