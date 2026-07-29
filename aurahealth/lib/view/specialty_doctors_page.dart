import 'package:aurahealth/model/doctor_model.dart';
import 'package:aurahealth/view/doctor_details_page.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SpecialtyDoctorsPage extends StatefulWidget {
  final String title;
  final List<Doctors> doctors;

  const SpecialtyDoctorsPage({
    super.key,
    required this.title,
    required this.doctors,
  });

  @override
  State<SpecialtyDoctorsPage> createState() =>
      _SpecialtyDoctorsPageState();
}

class _SpecialtyDoctorsPageState
    extends State<SpecialtyDoctorsPage> {

  bool isDarkMode = false;

  @override
  void initState() {
    super.initState();
    loadTheme();
  }

  Future<void> loadTheme() async {
    final prefs =
        await SharedPreferences.getInstance();

    setState(() {
      isDarkMode =
          prefs.getBool("isDark") ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDarkMode
          ? const Color(0xff0F172A)
          : const Color(0xffF8FAFC),

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.white,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        backgroundColor: Colors.transparent,

        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xff2563EB),
                Color(0xff06B6D4),
              ],
            ),
          ),
        ),

        title: Text(
          widget.title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),

      body: widget.doctors.isEmpty
          ? Center(
              child: Text(
                "No Doctors Found",
                style: TextStyle(
                  fontSize: 16,
                  color: isDarkMode
                      ? Colors.white
                      : Colors.black,
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: widget.doctors.length,
              itemBuilder: (context, index) {
                final item =
                    widget.doctors[index];

                return Container(
                  margin:
                      const EdgeInsets.only(
                    bottom: 12,
                  ),

                  decoration: BoxDecoration(
                    color: isDarkMode
                        ? Colors.grey.shade900
                        : Colors.white,

                    borderRadius:
                        BorderRadius.circular(
                            20),

                    boxShadow: [
                      BoxShadow(
                        color:
                            Colors.black.withOpacity(
                                .06),
                        blurRadius: 12,
                        offset:
                            const Offset(0, 4),
                      ),
                    ],
                  ),

                  child: ListTile(
                    contentPadding:
                        const EdgeInsets.all(
                            15),

                    leading: Container(
                      width: 55,
                      height: 55,

                      decoration:
                          const BoxDecoration(
                        gradient:
                            LinearGradient(
                          colors: [
                            Color(0xff2563EB),
                            Color(0xff06B6D4),
                          ],
                        ),
                        shape:
                            BoxShape.circle,
                      ),

                      child: Center(
                        child: Text(
                          item.name.isNotEmpty
                              ? item.name[0]
                              : "D",

                          style:
                              const TextStyle(
                            color:
                                Colors.white,
                            fontWeight:
                                FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ),
                    ),

                    title: Text(
                      item.name,
                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                        fontSize: 16,
                        color: isDarkMode
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),

                    subtitle: Padding(
                      padding:
                          const EdgeInsets.only(
                              top: 5),
                      child: Text(
                        item.specialties
                                .isNotEmpty
                            ? item.specialties
                                .first
                            : "",
                        style: TextStyle(
                          color: isDarkMode
                              ? Colors.white70
                              : Colors
                                  .grey.shade600,
                        ),
                      ),
                    ),

                    trailing: Container(
                      width: 35,
                      height: 35,

                      decoration:
                          BoxDecoration(
                        color: isDarkMode
                            ? Colors
                                .grey.shade800
                            : const Color(
                                0xffDBEAFE),

                        borderRadius:
                            BorderRadius
                                .circular(10),
                      ),

                      child: const Icon(
                        Icons
                            .arrow_forward_ios,
                        size: 16,
                        color:
                            Color(0xff2563EB),
                      ),
                    ),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              DoctorDetailsPage(
                            doctor: item,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}