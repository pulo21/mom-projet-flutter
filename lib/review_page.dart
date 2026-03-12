import 'package:flutter/material.dart';

class ReviewTransferPage extends StatelessWidget {
  const ReviewTransferPage({super.key});

  @override
  Widget build(BuildContext context) {

    // Scaffold provides the basic structure of the page
    return Scaffold(

      backgroundColor: Colors.white,

      // APP BAR AT THE TOP
      appBar: AppBar(
        backgroundColor: Colors.white,

        // removes shadow
        elevation: 0,

        // back arrow button
        leading: IconButton(

          // when pressed, go back to previous page
          onPressed: () {
            Navigator.pop(context);
          },

          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.black,
          ),
        ),
      ),

      // PAGE BODY
      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // PAGE TITLE
            const Text(
              "Review Transfer",

              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            // RECIPIENT CARD
            Container(

              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Colors.grey.shade100,

                borderRadius: BorderRadius.circular(16),
              ),

              child: Row(

                children: [

                  // Profile avatar
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.grey.shade300,
                    child: const Icon(Icons.person),
                  ),

                  const SizedBox(width: 15),

                  // Name + relation
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: const [

                      Text(
                        "Hussain Omar",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),

                      Text(
                        "Brother",
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // TRANSFER DETAILS TITLE
            const Text(
              "Transfer Details",

              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // AMOUNT ROW
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: const [

                Text(
                  "Amount",
                  style: TextStyle(fontSize: 16),
                ),

                Text(
                  "\$500",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // FEE ROW
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: const [

                Text(
                  "Transfer Fee",
                  style: TextStyle(fontSize: 16),
                ),

                Text(
                  "\$5",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // TOTAL ROW
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: const [

                Text(
                  "Total",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  "\$505",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const Spacer(),

            // CONFIRM BUTTON
            SizedBox(

              width: double.infinity,

              child: ElevatedButton(

                onPressed: () {
                  // action when confirming transfer
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff839b3f),

                  padding: const EdgeInsets.symmetric(vertical: 16),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),

                child: const Text(
                  "Confirm Transfer",

                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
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