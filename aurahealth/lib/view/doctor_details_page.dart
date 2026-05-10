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

              color: isDarkMode
                  ? Colors.black
                  : Colors.white,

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

    return Padding(

      padding:
          const EdgeInsets.symmetric(
        vertical: 8,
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

      margin:
          const EdgeInsets.symmetric(
        horizontal: 15,
      ),

      padding:
          const EdgeInsets.all(15),

      decoration: BoxDecoration(

        color: isDarkMode
            ? Colors.grey.shade900
            : Colors.white,

        borderRadius:
            BorderRadius.circular(15),

        boxShadow: [

          BoxShadow(
            color: isDarkMode
                ? Colors.black26
                : Colors.grey.shade200,

            blurRadius: 8,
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

      backgroundColor:
          isDarkMode
              ? Colors.black
              : Colors.lightBlue[50],

      appBar: AppBar(
        leading: IconButton(
  icon: const Icon(Icons.arrow_back),
  onPressed: () {
    Navigator.pop(context);
  },
),
        backgroundColor:
            Colors.lightBlue,

        title: const Text(
          "Doctor Details",

          style: TextStyle(
            color: Colors.white,
          ),
        ),

        actions: [

          StatefulBuilder(

            builder: (context, setState) {

              bool isFav =
                  favoriteDoctors.any(
                (d) =>
                    d.id ==
                    widget.doctor.id,
              );

              return IconButton(

                icon: Icon(
                  isFav
                      ? Icons.favorite
                      : Icons.favorite_border,

                  color: Colors.red,
                ),

                onPressed: () {

                  setState(() {

                    if (isFav) {

                      favoriteDoctors
                          .removeWhere(
                        (d) =>
                            d.id ==
                            widget.doctor.id,
                      );

                    } else {

                      favoriteDoctors
                          .add(widget.doctor);
                    }
                  });

                  ScaffoldMessenger.of(
                          context)
                      .showSnackBar(

                    SnackBar(
                      content: Text(
                        isFav
                            ? "Removed from Favorites"
                            : "Added to Favorites",
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(

        child: Column(

          children: [

            Container(

              width: double.infinity,

              padding:
                  const EdgeInsets.all(20),

              decoration:
                  const BoxDecoration(

                gradient: LinearGradient(
                  colors: [
                    Colors.lightBlue,
                    Colors.blueAccent,
                  ],
                ),

                borderRadius:
                    BorderRadius.only(
                  bottomLeft:
                      Radius.circular(25),

                  bottomRight:
                      Radius.circular(25),
                ),
              ),

              child: Column(

                children: [

                  CircleAvatar(

                    radius: 45,

                    backgroundColor:
                        Colors.white,

                    child: Text(

                      widget.doctor.name
                              .isNotEmpty
                          ? widget.doctor.name
                              .substring(0, 1)
                          : "D",

                      style:
                          const TextStyle(
                        color:
                            Colors.lightBlue,
                        fontSize: 30,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  Text(

                    widget.doctor.name,

                    style:
                        const TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 5,
                  ),

                  Text(

                    widget.doctor
                        .specialties
                        .join(", "),

                    style:
                        const TextStyle(
                      color:
                          Colors.white70,
                    ),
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

                child: ElevatedButton(

                  onPressed: () =>
                      showBookingSheet(
                    context,
                  ),

                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        Colors.lightBlue,

                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(
                              15),
                    ),
                  ),

                  child: const Text(
                    "Book Appointment",

                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}