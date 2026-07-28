import 'package:flutter/material.dart';

import 'home_screen.dart';


// ============================================================
// SELF DRIVE RENTAL SCREEN
// ============================================================

class SelfDriveRentalScreen
    extends StatefulWidget {

  const SelfDriveRentalScreen({
    super.key,
  });


  @override
  State<SelfDriveRentalScreen>
      createState() =>
          _SelfDriveRentalScreenState();
}


class _SelfDriveRentalScreenState
    extends State<SelfDriveRentalScreen> {


  // ==========================================================
  // SELECTED CAR
  // ==========================================================

  Car? selectedCar;


  // ==========================================================
  // DATES
  // ==========================================================

  DateTime? pickupDate;

  DateTime? returnDate;


  // ==========================================================
  // FILTER
  // ==========================================================

  String selectedFilter = 'All';


  // ==========================================================
  // FILTERED CARS
  // ==========================================================

  List<Car> get filteredCars {

    return dummyCars.where((car) {

      final bool matchesFilter =
          selectedFilter == 'All' ||
          car.type == selectedFilter;

      return matchesFilter &&
          car.available;

    }).toList();
  }


  // ==========================================================
  // PICK DATE
  // ==========================================================

  Future<void> _selectDate({
    required bool isPickup,
  }) async {

    final DateTime now =
        DateTime.now();


    final DateTime? picked =
        await showDatePicker(

      context: context,

      firstDate:
          now,

      lastDate:
          DateTime(
        now.year + 2,
      ),

      initialDate:
          isPickup
              ? pickupDate ?? now
              : returnDate ??
                  pickupDate ??
                  now,

      builder:
          (
        context,
        child,
      ) {

        return Theme(

          data:
              Theme.of(
            context,
          ).copyWith(

            colorScheme:
                const ColorScheme.light(

              primary:
                  kPrimary,
            ),
          ),

          child:
              child!,
        );
      },
    );


    if (picked == null) {
      return;
    }


    setState(() {

      if (isPickup) {

        pickupDate =
            picked;

        // Agar return date pickup se pehle ho
        // to usko reset kar dein

        if (
            returnDate != null &&
            returnDate!.isBefore(
              picked,
            )) {

          returnDate =
              null;
        }

      } else {

        if (
            pickupDate != null &&
            picked.isBefore(
              pickupDate!,
            )) {

          ScaffoldMessenger.of(
            context,
          ).showSnackBar(

            const SnackBar(

              content:
                  Text(
                'Return date cannot be before pickup date.',
              ),
            ),
          );

          return;
        }

        returnDate =
            picked;
      }
    });
  }


  // ==========================================================
  // CALCULATE DAYS
  // ==========================================================

  int get rentalDays {

    if (
        pickupDate == null ||
        returnDate == null) {

      return 0;
    }


    final int days =
        returnDate!
            .difference(
              pickupDate!,
            )
            .inDays;


    // Same day rental = 1 day

    return days <= 0
        ? 1
        : days;
  }


  // ==========================================================
  // TOTAL PRICE
  // ==========================================================

  double get totalPrice {

    if (selectedCar == null) {
      return 0;
    }


    final int days =
        rentalDays == 0
            ? 1
            : rentalDays;


    return selectedCar!.pricePerDay *
        days;
  }


  // ==========================================================
  // DATE FORMAT
  // ==========================================================

  String _formatDate(
    DateTime? date,
  ) {

    if (date == null) {
      return 'Select date';
    }


    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }


  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(
    BuildContext context,
  ) {

    final size =
        MediaQuery.of(
      context,
    ).size;


    final bool isWide =
        size.width > 700;


    final double hPad =
        isWide
            ? size.width * 0.12
            : 20;


    return Scaffold(

      backgroundColor:
          Colors.white,


      // ======================================================
      // APP BAR
      // ======================================================

      appBar:
          AppBar(

        backgroundColor:
            Colors.white,

        elevation:
            0,

        centerTitle:
            true,

        leading:
            IconButton(

          icon:
              const Icon(
            Icons.arrow_back,
            color:
                kPrimary,
          ),

          onPressed:
              () =>
                  Navigator.pop(
            context,
          ),
        ),

        title:
            const Text(

          'Self-Drive Rental',

          style:
              TextStyle(

            color:
                kPrimary,

            fontSize:
                20,

            fontWeight:
                FontWeight.w800,
          ),
        ),
      ),


      // ======================================================
      // BODY
      // ======================================================

      body:
          SingleChildScrollView(

        padding:
            EdgeInsets.fromLTRB(
          hPad,
          10,
          hPad,
          30,
        ),

        child:
            Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [


            // =================================================
            // INTRO CARD
            // =================================================

            Container(

              width:
                  double.infinity,

              padding:
                  const EdgeInsets.all(
                18,
              ),

              decoration:
                  BoxDecoration(

                color:
                    const Color(
                  0xFFEAF1F2,
                ),

                borderRadius:
                    BorderRadius.circular(
                  18,
                ),
              ),

              child:
                  const Row(

                children: [

                  Icon(

                    Icons.directions_car,

                    color:
                        kPrimary,

                    size:
                        34,
                  ),

                  SizedBox(
                    width:
                        12,
                  ),

                  Expanded(

                    child:
                        Text(

                      'Choose your car, select your rental dates, and enjoy the freedom to drive yourself.',

                      style:
                          TextStyle(

                        color:
                            kPrimary,

                        fontSize:
                            14,

                        height:
                            1.4,

                        fontWeight:
                            FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),


            const SizedBox(
              height:
                  24,
            ),


            // =================================================
            // RENTAL DATES
            // =================================================

            const Text(

              'Rental Period',

              style:
                  TextStyle(

                fontSize:
                    18,

                fontWeight:
                    FontWeight.w800,

                color:
                    Color(
                  0xFF1F2937,
                ),
              ),
            ),

            const SizedBox(
              height:
                  12,
            ),


            Row(

              children: [

                Expanded(

                  child:
                      _DateCard(

                    title:
                        'Pickup Date',

                    date:
                        _formatDate(
                      pickupDate,
                    ),

                    icon:
                        Icons.calendar_today_outlined,

                    onTap:
                        () =>
                            _selectDate(
                      isPickup:
                          true,
                    ),
                  ),
                ),

                const SizedBox(
                  width:
                      12,
                ),

                Expanded(

                  child:
                      _DateCard(

                    title:
                        'Return Date',

                    date:
                        _formatDate(
                      returnDate,
                    ),

                    icon:
                        Icons.event_available_outlined,

                    onTap:
                        () =>
                            _selectDate(
                      isPickup:
                          false,
                    ),
                  ),
                ),
              ],
            ),


            const SizedBox(
              height:
                  24,
            ),


            // =================================================
            // CAR FILTER
            // =================================================

            const Text(

              'Choose a Car',

              style:
                  TextStyle(

                fontSize:
                    18,

                fontWeight:
                    FontWeight.w800,

                color:
                    Color(
                  0xFF1F2937,
                ),
              ),
            ),

            const SizedBox(
              height:
                  10,
            ),


            SizedBox(

              height:
                  40,

              child:
                  ListView.builder(

                scrollDirection:
                    Axis.horizontal,

                itemCount:
                    carTypeFilters.length,

                itemBuilder:
                    (
                  context,
                  index,
                ) {

                  final filter =
                      carTypeFilters[index];

                  final bool isSelected =
                      filter ==
                          selectedFilter;

                  return Padding(

                    padding:
                        const EdgeInsets.only(
                      right:
                          8,
                    ),

                    child:
                        ChoiceChip(

                      label:
                          Text(
                        filter,
                      ),

                      selected:
                          isSelected,

                      selectedColor:
                          kPrimary,

                      backgroundColor:
                          const Color(
                        0xFFF3F4F6,
                      ),

                      labelStyle:
                          TextStyle(

                        color:
                            isSelected
                                ? Colors.white
                                : const Color(
                                    0xFF374151,
                                  ),

                        fontWeight:
                            FontWeight.w600,

                        fontSize:
                            13,
                      ),

                      onSelected:
                          (_) {

                        setState(() {

                          selectedFilter =
                              filter;

                          // Filter change par
                          // selected car reset

                          selectedCar =
                              null;
                        });
                      },
                    ),
                  );
                },
              ),
            ),


            const SizedBox(
              height:
                  14,
            ),


            // =================================================
            // AVAILABLE CARS
            // =================================================

            ...filteredCars.map(

              (car) {

                final bool isSelected =
                    selectedCar ==
                        car;

                return Padding(

                  padding:
                      const EdgeInsets.only(
                    bottom:
                        12,
                  ),

                  child:
                      GestureDetector(

                    onTap:
                        () {

                      setState(() {

                        selectedCar =
                            car;
                      });
                    },

                    child:
                        Container(

                      padding:
                          const EdgeInsets.all(
                        14,
                      ),

                      decoration:
                          BoxDecoration(

                        color:
                            isSelected
                                ? kPrimary.withValues(
                                    alpha:
                                        0.07,
                                  )
                                : const Color(
                                    0xFFFAFAFA,
                                  ),

                        borderRadius:
                            BorderRadius.circular(
                          16,
                        ),

                        border:
                            Border.all(

                          color:
                              isSelected
                                  ? kPrimary
                                  : const Color(
                                      0xFFE5E7EB,
                                    ),

                          width:
                              isSelected
                                  ? 1.8
                                  : 1,
                        ),
                      ),

                      child:
                          Row(

                        children: [

                          Container(

                            width:
                                58,

                            height:
                                58,

                            decoration:
                                BoxDecoration(

                              color:
                                  kPrimary.withValues(
                                alpha:
                                    0.08,
                              ),

                              borderRadius:
                                  BorderRadius.circular(
                                14,
                              ),
                            ),

                            child:
                                const Icon(

                              Icons.directions_car,

                              color:
                                  kPrimary,

                              size:
                                  30,
                            ),
                          ),

                          const SizedBox(
                            width:
                                12,
                          ),

                          Expanded(

                            child:
                                Column(

                              crossAxisAlignment:
                                  CrossAxisAlignment.start,

                              children: [

                                Text(

                                  car.name,

                                  style:
                                      const TextStyle(

                                    fontSize:
                                        15,

                                    fontWeight:
                                        FontWeight.w700,
                                  ),
                                ),

                                const SizedBox(
                                  height:
                                      4,
                                ),

                                Text(

                                  '${car.type} • ${car.seats} Seats • ${car.transmission}',

                                  style:
                                      const TextStyle(

                                    fontSize:
                                        11.5,

                                    color:
                                        kGreyText,
                                  ),
                                ),

                                const SizedBox(
                                  height:
                                      6,
                                ),

                                Text(

                                  'Rs. ${car.pricePerDay.toInt()} / day',

                                  style:
                                      const TextStyle(

                                    fontSize:
                                        13,

                                    fontWeight:
                                        FontWeight.w700,

                                    color:
                                        kPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Icon(

                            isSelected
                                ? Icons.check_circle
                                : Icons.radio_button_unchecked,

                            color:
                                isSelected
                                    ? kPrimary
                                    : kGreyText,

                            size:
                                24,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),


            const SizedBox(
              height:
                  12,
            ),


            // =================================================
            // BOOKING SUMMARY
            // =================================================

            if (
                selectedCar != null)

              Container(

                width:
                    double.infinity,

                padding:
                    const EdgeInsets.all(
                  16,
                ),

                decoration:
                    BoxDecoration(

                  color:
                      const Color(
                    0xFFF8FAFA,
                  ),

                  borderRadius:
                      BorderRadius.circular(
                    16,
                  ),

                  border:
                      Border.all(

                    color:
                        const Color(
                      0xFFE5E7EB,
                    ),
                  ),
                ),

                child:
                    Column(

                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    const Text(

                      'Booking Summary',

                      style:
                          TextStyle(

                        fontSize:
                            16,

                        fontWeight:
                            FontWeight.w800,

                        color:
                            kPrimary,
                      ),
                    ),

                    const SizedBox(
                      height:
                          12,
                    ),

                    _SummaryRow(

                      label:
                          'Selected Car',

                      value:
                          selectedCar!.name,
                    ),

                    _SummaryRow(

                      label:
                          'Rental Days',

                      value:
                          rentalDays == 0
                              ? 'Select dates'
                              : '$rentalDays day(s)',
                    ),

                    _SummaryRow(

                      label:
                          'Total Amount',

                      value:
                          rentalDays == 0
                              ? 'Select dates'
                              : 'Rs. ${totalPrice.toInt()}',
                    ),
                  ],
                ),
              ),


            const SizedBox(
              height:
                  20,
            ),


            // =================================================
            // CONTINUE BUTTON
            // =================================================

            SizedBox(

              width:
                  double.infinity,

              height:
                  54,

              child:
                  ElevatedButton(

                style:
                    ElevatedButton.styleFrom(

                  backgroundColor:
                      kPrimary,

                  elevation:
                      0,

                  shape:
                      RoundedRectangleBorder(

                    borderRadius:
                        BorderRadius.circular(
                      14,
                    ),
                  ),
                ),

                onPressed:

                    selectedCar == null ||
                            pickupDate == null ||
                            returnDate == null

                        ? null

                        : () {

                            ScaffoldMessenger
                                .of(
                              context,
                            ).showSnackBar(

                              const SnackBar(

                                content:
                                    Text(
                                  'Booking flow will be connected with database soon.',
                                ),
                              ),
                            );
                          },

                child:
                    const Text(

                  'Continue to Booking',

                  style:
                      TextStyle(

                    color:
                        Colors.white,

                    fontSize:
                        16,

                    fontWeight:
                        FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// ============================================================
// DATE CARD
// ============================================================

class _DateCard
    extends StatelessWidget {

  final String title;

  final String date;

  final IconData icon;

  final VoidCallback onTap;


  const _DateCard({

    required this.title,

    required this.date,

    required this.icon,

    required this.onTap,
  });


  @override
  Widget build(
    BuildContext context,
  ) {

    return GestureDetector(

      onTap:
          onTap,

      child:
          Container(

        padding:
            const EdgeInsets.all(
          14,
        ),

        decoration:
            BoxDecoration(

          color:
              const Color(
            0xFFF8FAFA,
          ),

          borderRadius:
              BorderRadius.circular(
            14,
          ),

          border:
              Border.all(

            color:
                const Color(
              0xFFE5E7EB,
            ),
          ),
        ),

        child:
            Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            Row(

              children: [

                Icon(

                  icon,

                  color:
                      kPrimary,

                  size:
                      18,
                ),

                const SizedBox(
                  width:
                      6,
                ),

                Expanded(

                  child:
                      Text(

                    title,

                    style:
                        const TextStyle(

                      fontSize:
                          12,

                      color:
                          kGreyText,

                      fontWeight:
                          FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(
              height:
                  8,
            ),

            Text(

              date,

              style:
                  const TextStyle(

                fontSize:
                    13,

                color:
                    kPrimary,

                fontWeight:
                    FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// ============================================================
// SUMMARY ROW
// ============================================================

class _SummaryRow
    extends StatelessWidget {

  final String label;

  final String value;


  const _SummaryRow({

    required this.label,

    required this.value,
  });


  @override
  Widget build(
    BuildContext context,
  ) {

    return Padding(

      padding:
          const EdgeInsets.only(
        bottom:
            8,
      ),

      child:
          Row(

        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

        children: [

          Text(

            label,

            style:
                const TextStyle(

              fontSize:
                  13,

              color:
                  kGreyText,
            ),
          ),

          Flexible(

            child:
                Text(

              value,

              textAlign:
                  TextAlign.right,

              style:
                  const TextStyle(

                fontSize:
                    13,

                fontWeight:
                    FontWeight.w700,

                color:
                    Color(
                  0xFF1F2937,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}