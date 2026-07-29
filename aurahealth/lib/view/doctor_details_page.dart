import 'dart:convert';

import 'package:aurahealth/data/app_data.dart';
import 'package:aurahealth/data/notification_helper.dart';
import 'package:aurahealth/model/doctor_model.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DoctorDetailsPage extends StatefulWidget {

  final Doctors doctor;

  const DoctorDetailsPage({
    super.key,
    required this.doctor,
  });

  @override
  State<DoctorDetailsPage> createState() =>
      _DoctorDetailsPageState();
}

class _DoctorDetailsPageState
    extends State<DoctorDetailsPage> {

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

  void showBookingSheet(BuildContext context) {

    List<String> times = [

      "08:00 AM","08:30 AM","09:00 AM","09:30 AM",
      "10:00 AM","10:30 AM","11:00 AM","11:30 AM",
      "12:00 PM","12:30 PM","01:00 PM","01:30 PM",
      "02:00 PM","02:30 PM","03:00 PM","03:30 PM",
      "04:00 PM","04:30 PM","05:00 PM","05:30 PM",
      "06:00 PM","06:30 PM","07:00 PM","07:30 PM",
    ];

    String selectedDate = "";
    String selectedTime = "";

    showModalBottomSheet(

      context: context,

      isScrollControlled: true,

      shape: const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(
          top: Radius.circular(25),
        ),
      ),

      builder: (_) {

        return StatefulBuilder(

          builder: (context, setState) {

            return Container(

              height: 680,

              padding:
                  const EdgeInsets.all(16),

              decoration: BoxDecoration(
  color: isDarkMode
      ? const Color(0xff0F172A)
      : Colors.white,

  borderRadius:
      const BorderRadius.vertical(
    top: Radius.circular(30),
  ),
),
                  

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Row(

                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,

                    children: [

                      Text(
                        "Book Appointment",

                        style: TextStyle(
                          fontSize: 22,
                          fontWeight:
                              FontWeight.bold,

                          color: isDarkMode
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),

                      IconButton(
                        onPressed: () =>
                            Navigator.pop(context),

                        icon: Icon(
                          Icons.close,

                          color: isDarkMode
                              ? Colors.white
                              : Colors.black,
                        ),
                      )
                    ],
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Choose Date",

                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.w600,

                      color: isDarkMode
                          ? Colors.white
                          : Colors.black,
                    ),
                  ),

                  const SizedBox(height: 12),

                  GestureDetector(

                    onTap: () async {

                      DateTime? pickedDate =
                          await showDatePicker(

                        context: context,

                        initialDate:
                            DateTime.now(),

                        firstDate:
                            DateTime.now(),

                        lastDate:
                            DateTime(2030),

                        builder:
                            (context, child) {

                          return Theme(

                            data: ThemeData.light()
                                .copyWith(

                              colorScheme:
                                  const ColorScheme.light(
                                primary:
                                    Colors.lightBlue,
                              ),
                            ),

                            child: child!,
                          );
                        },
                      );

                      if (pickedDate != null) {

                        setState(() {

                          selectedDate =
                              "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
                        });
                      }
                    },

                    child: Container(

                      width: double.infinity,

                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 16,
                      ),

                      decoration: BoxDecoration(

                        color: isDarkMode
                            ? Colors.grey.shade900
                            : Colors.white,

                        borderRadius:
                            BorderRadius.circular(15),

                        border: Border.all(
                          color:
                              Colors.grey.shade300,
                        ),
                      ),

                      child: Row(

                        mainAxisAlignment:
                            MainAxisAlignment
                                .spaceBetween,

                        children: [

                          Text(

                            selectedDate.isEmpty
                                ? "Select Appointment Date"
                                : selectedDate,

                            style: TextStyle(
                              fontSize: 15,

                              color:
                                  selectedDate.isEmpty
                                      ? Colors.grey
                                      : isDarkMode
                                          ? Colors.white
                                          : Colors.black,
                            ),
                          ),

                          const Icon(
                            Icons.calendar_month,
                            color:
                                Colors.lightBlue,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    "Choose Time",

                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.w600,

                      color: isDarkMode
                          ? Colors.white
                          : Colors.black,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Expanded(

                    child: GridView.builder(

                      itemCount: times.length,

                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        childAspectRatio: 2.2,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                      ),

                      itemBuilder:
                          (context, index) {

                        bool selected =
                            selectedTime ==
                                times[index];

                        return GestureDetector(

                          onTap: () {

                            setState(() {

                              selectedTime =
                                  times[index];
                            });
                          },

                          child: Container(

                            decoration:
                                BoxDecoration(

                              color: selected
                                  ? Colors.lightBlue
                                  : isDarkMode
                                      ? Colors.grey
                                          .shade900
                                      : Colors.white,

                              borderRadius:
                                  BorderRadius
                                      .circular(30),

                              border: Border.all(
                                color: Colors
                                    .grey.shade300,
                              ),
                            ),

                            child: Center(

                              child: Text(

                                times[index],

                                style: TextStyle(
                                  fontSize: 12,

                                  color: selected
                                      ? Colors.white
                                      : isDarkMode
                                          ? Colors.white
                                          : Colors.black,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  SizedBox(

                    width: double.infinity,
                    height: 52,

                    child: ElevatedButton(

                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor:
                            Colors.lightBlue,

                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(
                                  30),
                        ),
                      ),

                      onPressed: () async {

                        if (selectedDate
                                .isNotEmpty &&
                            selectedTime
                                .isNotEmpty) {

                          bookingList.add({

                            "doctor":
                                widget.doctor.name,

                            "date":
                                selectedDate,

                            "time":
                                selectedTime,

                            "id":
                                widget.doctor.id,

                            "npi": widget
                                .doctor.npi
                                .toString(),

                            "gender":
                                widget.doctor.gender,

                            "phone":
                                widget.doctor.phone,

                            "credentials":
                                widget.doctor
                                    .credentials,

                            "specialties":
                                widget.doctor
                                    .specialties
                                    .join(", "),

                            "city":
                                widget.doctor
                                    .address.city,

                            "state":
                                widget.doctor
                                    .address.state,
                          });

                          await addNotification(
                            "Appointment booked with ${widget.doctor.name} on $selectedDate at $selectedTime",
                          );

                          if (context.mounted) {

                            Navigator.pop(
                                context);

                            ScaffoldMessenger.of(
                                    context)
                                .showSnackBar(

                              const SnackBar(
                                content: Text(
                                  "Appointment Booked",
                                ),
                              ),
                            );
                          }
                        }
                      },

                      child: const Text(
                        "Proceed to Check out",

                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget detailTile(
    String title,
    String value,
  ) {

     return Container(
  margin:
      const EdgeInsets.symmetric(
    vertical: 6,
  ),

  padding:
      const EdgeInsets.symmetric(
    horizontal: 15,
    vertical: 14,
  ),

  decoration: BoxDecoration(
    color: isDarkMode
        ? Colors.grey.shade800
        : Colors.grey.shade100,

    borderRadius:
        BorderRadius.circular(15),
  ),

  child: Row(
        children: [

          SizedBox(

            width: 120,

            child: Text(

              title,

              style: const TextStyle(
                fontWeight:
                    FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),

          Expanded(
            child: Text(

              value,

              style: TextStyle(
                color: isDarkMode
                    ? Colors.white
                    : Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCard(
  List<Widget> children,
) {
  return Container(
    margin: const EdgeInsets.symmetric(
      horizontal: 15,
    ),

    padding: const EdgeInsets.all(20),

    decoration: BoxDecoration(
      color: isDarkMode
          ? Colors.grey.shade900
          : Colors.white,

      borderRadius:
          BorderRadius.circular(25),

      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(.08),
          blurRadius: 15,
          offset: const Offset(0, 6),
        ),
      ],
    ),

    child: Column(
      children: children,
    ),
  );
}

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: isDarkMode
    ? const Color(0xff0F172A)
    : const Color(0xffF8FAFC),

      appBar: AppBar(
  elevation: 0,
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

  title: const Text(
    "Doctor Details",
    style: TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
    ),
  ),

  actions: [
  Container(
    margin: const EdgeInsets.only(
      right: 12,
      top: 8,
      bottom: 8,
    ),
    decoration: const BoxDecoration(
      color: Colors.white24,
      shape: BoxShape.circle,
    ),
    child: IconButton(
      icon: Icon(
        favoriteDoctors.any(
          (d) => d.id == widget.doctor.id,
        )
            ? Icons.favorite
            : Icons.favorite_border,
        color: Colors.white,
      ),
      onPressed: () async {
  bool isFav = favoriteDoctors.any(
    (d) => d.id == widget.doctor.id,
  );

  setState(() {
    if (isFav) {
      favoriteDoctors.removeWhere(
        (d) => d.id == widget.doctor.id,
      );
    } else {
      favoriteDoctors.add(widget.doctor);
    }
  });

  // SAVE TO SHAREDPREFERENCES
  final prefs = await SharedPreferences.getInstance();

  List<String> data = favoriteDoctors
      .map((e) => jsonEncode({
            "id": e.id,
            "npi": e.npi,
            "name": e.name,
            "gender": e.gender,
            "phone": e.phone,
            "credentials": e.credentials,
            "specialties": e.specialties,
            "address": {
              "city": e.address.city,
              "state": e.address.state,
            }
          }))
      .toList();

  await prefs.setStringList(
    "favorites",
    data,
  );

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        isFav
            ? "Removed from Favorites"
            : "Added to Favorites",
      ),
    ),
  );
},
    ),
  ),
],
),

      body: SingleChildScrollView(

        child: Column(

          children: [

            Container(
  margin: const EdgeInsets.all(15),

  padding: const EdgeInsets.all(25),

  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(30),

    gradient: const LinearGradient(
      colors: [
        Color(0xff2563EB),
        Color(0xff06B6D4),
      ],
    ),

    boxShadow: [
      BoxShadow(
        color: Colors.blue.withOpacity(.25),
        blurRadius: 20,
        offset: const Offset(0, 10),
      ),
    ],
  ),

  child: Column(
    children: [

      Container(
        width: 95,
        height: 95,

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(50),
        ),

        child: Center(
          child: Text(
            widget.doctor.name.isNotEmpty
                ? widget.doctor.name[0]
                : "D",

            style: const TextStyle(
              color: Color(0xff2563EB),
              fontSize: 38,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),

      const SizedBox(height: 15),

      Text(
        widget.doctor.name,
        textAlign: TextAlign.center,

        style: const TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 8),

      Text(
        widget.doctor.specialties.join(", "),
        textAlign: TextAlign.center,

        style: const TextStyle(
          color: Colors.white70,
        ),
      ),

      const SizedBox(height: 15),

      Row(
        mainAxisAlignment:
            MainAxisAlignment.center,

        children: const [

          Icon(
            Icons.star,
            color: Colors.amber,
          ),

          SizedBox(width: 5),

          Text(
            "4.8 Rating",
            style: TextStyle(
              color: Colors.white,
            ),
          ),
        ],
      ),
    ],
  ),
),

            const SizedBox(height: 20),

            buildCard([

              detailTile(
                "ID",
                widget.doctor.id,
              ),

              detailTile(
                "NPI",
                widget.doctor.npi
                    .toString(),
              ),

              detailTile(
                "Gender",
                widget.doctor.gender,
              ),

              detailTile(
                "Phone",
                widget.doctor.phone,
              ),

              detailTile(
                "Credentials",
                widget.doctor.credentials,
              ),
            ]),

            const SizedBox(height: 15),

            buildCard([

              detailTile(
                "Specialties",

                widget.doctor.specialties
                    .join(", "),
              ),

              detailTile(
                "City",
                widget.doctor.address.city,
              ),

              detailTile(
                "State",
                widget.doctor.address.state,
              ),
            ]),

            const SizedBox(height: 25),

            Padding(

              padding:
                  const EdgeInsets.symmetric(
                horizontal: 15,
              ),

              child: SizedBox(

                width: double.infinity,
                height: 55,

                child: Container(
  height: 60,

  decoration: BoxDecoration(
    gradient: const LinearGradient(
      colors: [
        Color(0xff2563EB),
        Color(0xff06B6D4),
      ],
    ),

    borderRadius:
        BorderRadius.circular(18),

    boxShadow: [
      BoxShadow(
        color: Colors.blue.withOpacity(.25),
        blurRadius: 15,
      ),
    ],
  ),

  child: ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor:
          Colors.transparent,

      shadowColor:
          Colors.transparent,

      shape:
          RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(
                18),
      ),
    ),

    onPressed: () =>
        showBookingSheet(context),

    child: const Text(
      "Book Appointment",
      style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 16,
      ),
    ),
  ),
)
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}