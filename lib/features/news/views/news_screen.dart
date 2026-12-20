import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class NewsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // 3 tabs
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.deepOrangeAccent,
          title: Text("Burning Man News"),
          bottom: const TabBar(
            labelColor: Colors.white, // Active tab text color
            unselectedLabelColor: Colors.white70, // Inactive tab text color
            indicatorColor: Colors.white, // Indicator color
            indicatorWeight: 3.0, // Thickness of the tab indicator
            tabs: [
              Tab(text: "📅 Dates"),
              Tab(text: "📰 News"),
              Tab(text: "🎟️ Tickets"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            DatesTab(),    // 📅 Dates Tab Content
            NewsTab(),     // 📰 News Tab Content
            TicketsTab(),  // 🎟️ Tickets Tab Content
          ],
        ),
      ),
    );
  }
}

// 📅 Dates Tab Content

class DatesTab extends StatelessWidget {
  final List<Map<String, String>> events = [
    {
      "title": "🎟️ Black Rock City 2025 Ticket Sale",
      "date": "February 12, 2025",
      "description": "Registration is open NOW for the February 12 Black Rock City 2025 Ticket Sale!"
    },
    {
      "title": "🎨 Art Department Office Hours",
      "date": "February 06, 2025",
      "description": "Monthly meeting to discuss upcoming art installations."
    },
    {
      "title": "🚗 Mutant Vehicles Office Hours",
      "date": "February 07, 2025",
      "description": "Discussion for Mutant Vehicle applications and requirements."
    },
    {
      "title": "🔥 Witch’s Tit (Minnesota)",
      "date": "February 13 - February 16, 2025",
      "description": "A regional Burning Man-inspired event."
    },
    {
      "title": "⛄ FrostBurn (Pittsburgh, Pennsylvania)",
      "date": "February 13 - January 17, 2025",
      "description": "Winter burn event for creative expression."
    },
    {
      "title": "🌍 BWB Worldwide Call | Regenerative Disaster Response",
      "date": "February 18, 2025",
      "description": "Virtual discussion on transforming communities through disaster response."
    },
    {
      "title": "🎭 Fuego Austral (Argentina)",
      "date": "February 28 - March 03, 2025",
      "description": "An artistic and immersive Burning Man regional event."
    },
    {
      "title": "🎭 Blazing Swan (Australia)",
      "date": "April 16 - April 22, 2025",
      "description": "A regional event celebrating creativity and self-expression."
    },
    {
      "title": "🔥 AfrikaBurn (South Africa)",
      "date": "April 29 - May 04, 2025",
      "description": "A large-scale Burning Man event in Africa."
    },
    {
      "title": "🎵 Element 11 – 'Neon Nexus' (Utah)",
      "date": "June 18 - June 22, 2025",
      "description": "Utah’s regional burn with a futuristic theme."
    },
    {
      "title": "🏕️ Black Rock City 2025: 'Tomorrow Today' (Nevada)",
      "date": "August 24 - September 01, 2025",
      "description": "The main Burning Man event, bringing the community together in the desert."
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: ListView.builder(
        itemCount: events.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 📅 Circular Date Display
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.deepOrangeAccent,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _extractDay(events[index]["date"]!),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // 📌 Event Details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          events[index]["title"]!,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          events[index]["description"]!,
                          style: const TextStyle(fontSize: 14, color: Colors.black87),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          events[index]["date"]!,
                          style: const TextStyle(
                            color: Colors.redAccent,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// Extracts only the **day number** from the date string
  String _extractDay(String date) {
    final RegExp regExp = RegExp(r'\d+');
    final match = regExp.firstMatch(date);
    return match != null ? match.group(0)! : "??";
  }
}


// 📰 News Tab Content

class NewsTab extends StatelessWidget {
  final List<Map<String, String>> newsData = [
    {
      "title": "Everything You Need to Know About Burning Man 2025 Tickets",
      "description": "Introducing Expanded Ticket Pricing and an Easier Path for YOU to Go to Burning Man",
      "image": "https://burningman.org/wp-content/uploads/tickets-e1738625511918.jpeg",
      "url": "https://journal.burningman.org/2025/02/black-rock-city/ticketing/2025ticketinfo/?_gl=1*w2zscv*_ga*NzIwOTQ5MTQzLjE3Mzc3OTkzNDE.*_ga_FWW1ZLL84X*MTczOTUxNjAxMy4zLjAuMTczOTUxNjAxMy4wLjAuMA..*_ga_411YJ8ZFDE*MTczOTUxNjAxNC4xMS4wLjE3Mzk1MTYwMTQuMC4wLjA.*_ga_4334FXWCMM*MTczOTUxNjAxNC4xMS4wLjE3Mzk1MTYwMTQuMC4wLjA.",
    },
    {
      "title": "☀️ Tomorrow Today Together",
      "description": "Adapting to Challenges, Gratitude for the Community, and Looking Forward to the Best Burning Man Ever",
      "image": "https://journal.burningman.org/wp-content/uploads/2025/01/ManBase23-1024x579.png",
      "url": "https://journal.burningman.org/2025/01/news/global-news/tomorrow-today-together/?_gl=1*2lrmax*_ga*NzIwOTQ5MTQzLjE3Mzc3OTkzNDE.*_ga_FWW1ZLL84X*MTczOTUxNjAxMy4zLjAuMTczOTUxNjAxOC4wLjAuMA..*_ga_411YJ8ZFDE*MTczOTUxNjAxNC4xMS4xLjE3Mzk1MTYwMjAuMC4wLjA.*_ga_4334FXWCMM*MTczOTUxNjAxNC4xMS4xLjE3Mzk1MTYwMjAuMC4wLjA.",
    },
    {
      "title": "Prepare to Marvel at the Man Pavilion Design for BRC 2025",
      "description": "Presenting “The World Fair of Unity\" by Mark Rivera",
      "image": "https://burningman.org/wp-content/uploads/4-manpavilion_rivera_groundlevel_sunset-1536x864-1.png",
      "url": "https://journal.burningman.org/2025/02/burning-man-arts/brc-art/a-pavilion-for-tomorrow-today/?_gl=1*8m3fzd*_ga*NzIwOTQ5MTQzLjE3Mzc3OTkzNDE.*_ga_FWW1ZLL84X*MTczOTUxNjAxMy4zLjAuMTczOTUxNjA0Ni4wLjAuMA..*_ga_411YJ8ZFDE*MTczOTUxNjAxNC4xMS4xLjE3Mzk1MTYwNDcuMC4wLjA.*_ga_4334FXWCMM*MTczOTUxNjAxNC4xMS4xLjE3Mzk1MTYwNDcuMC4wLjA.",
    },
    {
      "title": "Introducing the 2025 Black Rock City Temple",
      "description": "How Miguel Arraiz's Temple Embodies the Philosophy of Radical Acceptance",
      "image": "https://burningman.org/wp-content/uploads/Temple-of-the-Deep-by-Miguel-Arraiz-night-render-by-Arqueha-e1738625460800.jpg",
      "url": "https://journal.burningman.org/2025/01/black-rock-city/building-brc/introducing-the-2025-temple/?_gl=1*1ycjtx6*_ga*NzIwOTQ5MTQzLjE3Mzc3OTkzNDE.*_ga_FWW1ZLL84X*MTczOTUxNjAxMy4zLjAuMTczOTUxNjA4NS4wLjAuMA..*_ga_411YJ8ZFDE*MTczOTUxNjAxNC4xMS4xLjE3Mzk1MTYwODUuMC4wLjA.*_ga_4334FXWCMM*MTczOTUxNjAxNC4xMS4xLjE3Mzk1MTYwODUuMC4wLjA.",
    },
    {
      "title": "Listen to the Latest Burning Man LIVE Podcast Episode",
      "description": "Experiments from BRC for Disaster Relief",
      "image": "https://burningman.org/wp-content/uploads/BML104.HomeTile.JRS_.V2.jpg",
      "url": "https://burningman.org/podcast/will-heegaard-and-footprint-project-from-brc-to-ngo/",
    },
    {
      "title": "Burners Responding to the Los Angeles Fires",
      "description": "BWB Shares Info About Burner-led Groups Like Footprint Project and Solar Punks Club Helping on the Ground",
      "image": "https://burningman.org/wp-content/uploads/Screenshot-2025-02-03-at-3.38.14%E2%80%AFPM-e1738625309390.png",
      "url": "https://burnerswithoutborders.org/projects/burners-responding-la-fires-2025/",
    },
  ];

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: newsData.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(8.0),
            elevation: 4.0,
            child: InkWell(
              onTap: () => _launchURL(newsData[index]['url']!),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(8.0)),
                    child: Image.network(
                      newsData[index]['image']!,
                      width: double.infinity,
                      height: 180,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        width: double.infinity,
                        height: 180,
                        color: Colors.grey[300],
                        child: const Icon(Icons.broken_image, size: 80, color: Colors.grey),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          newsData[index]['title']!,
                          style: const TextStyle(
                            fontSize: 18.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          newsData[index]['description']!,
                          style: const TextStyle(fontSize: 14.0),
                        ),
                        const SizedBox(height: 10),
                        GestureDetector(
                          onTap: () => _launchURL(newsData[index]['url']!),
                          child: Text(
                            "Read more",
                            style: TextStyle(
                              color: Colors.blue,
                              decoration: TextDecoration.underline,
                              fontSize: 14.0,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}




// 🎟️ Tickets Tab Content


class TicketsTab extends StatefulWidget {
  @override
  _TicketsTabState createState() => _TicketsTabState();
}

class _TicketsTabState extends State<TicketsTab> {
  List<bool> isExpanded = List.generate(11, (index) => false); // Track expanded state

  final List<Map<String, dynamic>> ticketInfo = [
    {
      "title": "BLACK ROCK CITY 2025 TICKET PRICES",
      "description": "Building Black Rock City is a Communal Effort! These ticket prices are scaled to make Black Rock City accessible to all who wish to participate...",
      "prices": [
        {"price": "\$3,000", "desc": "Illuminating the playa with generosity—creating generational magic!"},
        {"price": "\$1,500", "desc": "Embracing the Gifting principle—helping more participants access BRC."},
        {"price": "\$950", "desc": "Supporting art grants and Black Rock City operational costs."},
        {"price": "\$750", "desc": "Covering all operational costs for one participant—you!"},
        {"price": "\$650", "desc": "Putting Communal Effort into practice—bringing creativity to BRC."},
        {"price": "\$550", "desc": "Making participation possible for creative souls like you."}
      ]
    },
    {
      "title": "TICKET TERMS & CONDITIONS",
      "description": "Before buying a ticket, read the terms carefully:\n"
          "- Each sale has a separate period & requires prior registration.\n"
          "- Burner Profile is NOT needed for public ticket sales.\n"
          "- Tickets are sold on a first-come, first-served basis.\n"
          "- Vehicle passes must be bought along with event tickets.\n"
          "- Only one order per person AND per credit/debit card is allowed.\n"
          "- MasterCard & Visa are accepted, along with Apple Pay & Google Pay.\n"
          "- Resale is allowed at face value + fees. Overpriced resales will be canceled."
    },
    {
      "title": "VEHICLE PASSES",
      "description": "Rules and pricing for vehicle entry passes:\n"
      "- All vehicles driving into Black Rock City are required to have a current vehicle pass displayed in the windshield. Motorcycles and towed vehicles are exempt from the vehicle pass requirement.\n"
      "- Vehicle passes do not allow a vehicle to drive within Black Rock City. When you reach your camp, you are expected to park your car for the duration.\n"
      "- Vehicle passes will be available for \$150 plus applicable fees in each of the ticket sales, but quantities are limited.\n"
      "- In all sales, vehicle passes must be purchased in conjunction with event tickets and may not be purchased in excess of one (1) vehicle pass per two (2) tickets.\n"
    },
    {"title": "KIDS TICKETS", "description": "Special ticketing information for children."},
    {"title": "RENAISSANCE CHAMPION PROGRAM", "description": "Support programs for ticket accessibility."},
    {"title": "RESILIENCE PROGRAM", "description": "Community-driven ticket support initiatives."},
    {"title": "SECURE TICKET EXCHANGE PROGRAM (STEP)", "description": "Official resale program for secure ticket transfers."},
    {"title": "TICKET DELIVERY, FEES, AND TAXES", "description": "Additional costs associated with ticket purchases."},
    {"title": "TICKET INSURANCE", "description": "Coverage options and protections for ticket buyers."},
    {"title": "FRAUD PREVENTION AND THIRD PARTY BUYER INFO", "description": "How to avoid scams and buy safely."},
    {"title": "FREQUENTLY ASKED QUESTIONS", "description": "Answers to common queries about Burning Man tickets."},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: ticketInfo.length,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.all(8.0),
          elevation: 4.0,
          child: Column(
            children: [
              InkWell(
                onTap: () {
                  setState(() {
                    isExpanded[index] = !isExpanded[index];
                  });
                },
                onDoubleTap: () {
                  setState(() {
                    isExpanded[index] = false;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          ticketInfo[index]['title']!,
                          style: const TextStyle(
                            fontSize: 18.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Icon(
                        isExpanded[index]
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: Colors.blue,
                      ),
                    ],
                  ),
                ),
              ),
              if (isExpanded[index])
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ticketInfo[index]['description']!,
                        style: const TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500),
                      ),
                      if (ticketInfo[index].containsKey('prices'))
                        Column(
                          children: (ticketInfo[index]['prices'] as List<dynamic>)
                              .map(
                                (price) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${price['price']}: ",
                                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                                  ),
                                  Expanded(
                                    child: Text(
                                      price['desc']!,
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                              .toList(),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}






