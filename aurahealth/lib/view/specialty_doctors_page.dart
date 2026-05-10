// import 'package:aurahealth/model/doctor_model.dart';
// import 'package:aurahealth/view/doctor_details_page.dart';
// import 'package:flutter/material.dart';

// class SpecialtyDoctorsPage extends StatelessWidget {
//   final String title;
//   final List<Doctors> doctors;

//   const SpecialtyDoctorsPage({
//     super.key,
//     required this.title,
//     required this.doctors,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(title),
//       ),
//       body: doctors.isEmpty
//           ? const Center(
//               child: Text("No Doctors Found"),
//             )
//           : ListView.builder(
//               itemCount: doctors.length,
//               itemBuilder:
//                   (context, index) {
//                 final item = doctors[index];

//                 return Card(
//                   child: ListTile(
//                     title: Text(item.name),
//                     subtitle: Text(
//                       item.specialties.first,
//                     ),
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) =>
//                               DoctorDetailsPage(
//                             doctor: item,
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 );
//               },
//             ),
//     );
//   }
// }

import 'package:aurahealth/model/doctor_model.dart';
import 'package:aurahealth/view/doctor_details_page.dart';
import 'package:flutter/material.dart';

class SpecialtyDoctorsPage extends StatelessWidget {
  final String title;
  final List<Doctors> doctors;

  const SpecialtyDoctorsPage({
    super.key,
    required this.title,
    required this.doctors,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50, // 🔵 soft blue background

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.blue, // 🔵 main blue
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),

      body: doctors.isEmpty
          ? const Center(
              child: Text(
                "No Doctors Found",
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: doctors.length,
              itemBuilder: (context, index) {
                final item = doctors[index];

                return Card(
                  elevation: 3,
                  color: Colors.white,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),

                    /// 🔵 Avatar
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue,
                      child: Text(
                        item.name.isNotEmpty
                            ? item.name.substring(0, 1)
                            : "D",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),

                    title: Text(
                      item.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    subtitle: Text(
                      item.specialties.first,
                      style: TextStyle(color: Colors.grey.shade600),
                    ),

                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Colors.blue,
                    ),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DoctorDetailsPage(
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