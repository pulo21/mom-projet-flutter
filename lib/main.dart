import 'package:flutter/material.dart';
import 'review_page.dart';

void main() {
  // Ensures Flutter is fully initialized before the app runs
  WidgetsFlutterBinding.ensureInitialized();

  // Starts the application and loads MyApp widget
  runApp(const MyApp());
}
// MyApp is the root (first widget) of the entire application
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    // MaterialApp provides the main structure of a Flutter app
    return MaterialApp(
      title: 'Flutter Demo',

      // Theme controls colors and visual style of the app
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),

      // The first screen that opens in the app
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

// MyHomePage is a StatefulWidget because the UI could change later
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // Title variable passed to this page
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// This is where the logic and UI of the page live
class _MyHomePageState extends State<MyHomePage> {

  // LIST of frequent user initials
  // We will use this to automatically generate avatar circles
  List<String> frequentUsers = [
    "D",
    "J",
    "S",
    "R",
    "K",
  ];

  // LIST of recipients with their name and relation
  // Each item is a Map with two keys: name and relation
  List<Map<String, String>> recipients = [
    {"name": "Hussain Omar", "relation": "Brother"},
    {"name": "Jane Cooper", "relation": "Sister"},
    {"name": "Kathryn Murphy", "relation": "Cousin"},
    {"name": "Robert Fox", "relation": "Friend"},
    {"name": "Esther Howard", "relation": "Others"},
  ];

  @override
  Widget build(BuildContext context) {

    // Scaffold creates the basic page structure
    return Scaffold(

      // Setting the background color of the page
      backgroundColor: Colors.white,

      // APP BAR AT THE TOP
      appBar: AppBar(
        backgroundColor: Colors.white,

        // Removes the shadow under the AppBar
        elevation: 0,

        // Left side icon
        leading: IconButton(

          // Currently no action when pressed
          onPressed: null,

          icon: const Icon(
            Icons.arrow_back_ios,
            size: 25,
            color: Colors.black,
          ),
        ),
      ),

      // BODY OF THE PAGE
      body: SingleChildScrollView(

        // Allows the page to scroll vertically
        child: Column(

          // Aligns children to the left
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // SECTION: TITLE AND SEARCH BAR
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 10, right: 20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  // Main title text
                  const Text(
                    "Who are you sending to ?",

                    style: TextStyle(
                      fontSize: 35,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // SEARCH INPUT FIELD
                  TextField(
                    decoration: InputDecoration(

                      // Placeholder text inside search field
                      hintText: "Name, email, phone number",

                      // Search icon inside the field
                      prefixIcon: const Icon(Icons.search, size: 30),

                      // Rounded border for the search field
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),

                        borderSide: BorderSide(
                          color: Colors.grey.shade100,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // FREQUENT RECIPIENTS TITLE ROW
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 16),

              child: Row(

                // Places elements on opposite sides
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: const [

                  Text(
                    "Frequents recipients",

                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),

                  Text(
                    "See all",

                    style: TextStyle(
                      fontSize: 16.50,
                      fontWeight: FontWeight.w900,
                      color: Color(0xff839b3f),
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // HORIZONTAL LIST OF AVATARS
            SizedBox(
              height: 80,

              child: ListView.builder(

                // Makes the list scroll left to right
                scrollDirection: Axis.horizontal,

                // Number of avatars equals number of items in frequentUsers
                itemCount: frequentUsers.length,

                // This function builds each avatar
                itemBuilder: (context, index) {

                  return Padding(
                    padding: const EdgeInsets.only(left: 20),

                    // Circle avatar widget
                    child: CircleAvatar(
                      radius: 30,

                      backgroundColor: Colors.grey.shade300,

                      // Display the initial from the list
                      child: Text(
                        frequentUsers[index],

                        style: const TextStyle(fontSize: 20),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 30),

            // MY RECIPIENTS TITLE
            const Padding(
              padding: EdgeInsets.only(left: 20),

              child: Text(
                "My Recipients",

                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 10),

            // RECIPIENT LIST
            ListView.builder(

              // Prevents conflict with SingleChildScrollView
              shrinkWrap: true,

              // Disables scrolling inside this list
              physics: const NeverScrollableScrollPhysics(),

              // Number of recipient cards
              itemCount: recipients.length,

              // Builds each card
              itemBuilder: (context, index) {

                // Stores the current person data
                final person = recipients[index];

                return Container(

                  margin: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),

                  padding: const EdgeInsets.all(12),

                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,

                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: Row(

                    // Pushes button to the right side
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [

                      Row(
                        children: [

                          // Avatar icon
                          CircleAvatar(
                            radius: 25,
                            backgroundColor: Colors.grey.shade300,
                            child: const Icon(Icons.person),
                          ),

                          const SizedBox(width: 10),

                          // Name + relation
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [

                              Text(
                                person["name"]!,

                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),

                              Text(
                                person["relation"]!,

                                style: const TextStyle(
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      // SEND BUTTON
                      ElevatedButton(

                        onPressed: () {

                            // Navigator.push opens a new page
                            Navigator.push(
                              context,

                              // MaterialPageRoute defines the page transition
                              MaterialPageRoute(

                                // This tells Flutter which page to open
                                builder: (context) => const ReviewTransferPage(),

                              ),
                            );

                          },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          elevation: 0,
                        ),

                        child: const Text(
                          "Send",
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}