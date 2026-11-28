import 'package:flutter/material.dart';

void main() => runApp(const CineBookApp());

const Color bg = Color(0xFF0B1020);
const Color panel = Color(0xFF171F33);
const Color accent = Color(0xFFFF4D6D);
const Color muted = Color(0xFF9AA5BD);
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class Movie {
  final String title, genre, duration, rating, description, poster;
  final List<Color> colors;

  const Movie({
    required this.title,
    required this.genre,
    required this.duration,
    required this.rating,
    required this.description,
    required this.poster,
    required this.colors,
  });
}

const List<Movie> movies = [
  Movie(
    title: 'The Last Galaxy',
    genre: 'Sci-Fi • Adventure',
    duration: '2h 18m',
    rating: '8.7',
    description:
        'A daring crew travels beyond the edge of known space to uncover a signal that could change humanity forever.',
    poster: 'https://images.unsplash.com/photo-1440404653325-ab127d49adc1?w=900',
    colors: [Color(0xFF253B80), Color(0xFF10172E)],
  ),
  Movie(
    title: 'Midnight Run',
    genre: 'Action • Thriller',
    duration: '1h 56m',
    rating: '8.2',
    description:
        'One night, one city, and one impossible mission. A race against time begins when a secret package goes missing.',
    poster: 'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=900',
    colors: [Color(0xFF7B2D26), Color(0xFF24151F)],
  ),
  Movie(
    title: 'The Hidden Garden',
    genre: 'Drama • Family',
    duration: '2h 05m',
    rating: '7.9',
    description:
        'A young photographer returns home and discovers that the smallest memories can lead to the biggest adventures.',
    poster: 'https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?w=900',
    colors: [Color(0xFF39745A), Color(0xFF172D2A)],
  ),
  Movie(
    title: 'Ocean of Dreams',
    genre: 'Fantasy • Romance',
    duration: '2h 11m',
    rating: '8.4',
    description:
        'Two strangers meet beside the sea and discover a mysterious world hidden beneath the waves.',
    poster: 'https://images.unsplash.com/photo-1518837695005-2083093ee35b?w=900',
    colors: [Color(0xFF176B87), Color(0xFF10233D)],
  ),
];

class Booking {
  final Movie movie;
  final String date, showtime, bookingId;
  final List<String> seats;
  final int total;

  const Booking({
    required this.movie,
    required this.date,
    required this.showtime,
    required this.bookingId,
    required this.seats,
    required this.total,
  });
}

class CineBookApp extends StatefulWidget {
  const CineBookApp({super.key});

  @override
  State<CineBookApp> createState() => _CineBookAppState();
}

class _CineBookAppState extends State<CineBookApp> {
  int selectedTab = 0;
  final List<Booking> bookings = [];

  void openMovie(Movie movie) {
    navigatorKey.currentState!.push(
      MaterialPageRoute(
        builder: (_) => MovieDetailsPage(
          movie: movie,
          onBook: (date, time) => openSeats(movie, date, time),
        ),
      ),
    );
  }

  void openSeats(Movie movie, String date, String time) {
    navigatorKey.currentState!.push(
      MaterialPageRoute(
        builder: (_) => SeatSelectionPage(
          movie: movie,
          date: date,
          showtime: time,
          onConfirm: (booking) {
            setState(() => bookings.insert(0, booking));
            navigatorKey.currentState!.pushReplacement(
              MaterialPageRoute(
                builder: (_) => BookingConfirmationPage(booking: booking),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      title: 'CineBook',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: accent,
          surface: panel,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: Scaffold(
        body: SafeArea(
          child: IndexedStack(
            index: selectedTab,
            children: [
              HomePage(onMovieTap: openMovie),
              MyBookingsPage(bookings: bookings),
            ],
          ),
        ),
        bottomNavigationBar: NavigationBar(
          backgroundColor: panel,
          indicatorColor: accent.withOpacity(0.18),
          selectedIndex: selectedTab,
          onDestinationSelected: (index) =>
              setState(() => selectedTab = index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.movie_outlined),
              selectedIcon: Icon(Icons.movie),
              label: 'Movies',
            ),
            NavigationDestination(
              icon: Icon(Icons.confirmation_number_outlined),
              selectedIcon: Icon(Icons.confirmation_number),
              label: 'My bookings',
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  final ValueChanged<Movie> onMovieTap;
  const HomePage({super.key, required this.onMovieTap});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController searchController = TextEditingController();
  String query = '';
  String category = 'All';

  List<Movie> get filteredMovies {
    return movies.where((movie) {
      final matchesSearch = movie.title.toLowerCase().contains(query.toLowerCase());
      final matchesCategory = category == 'All' || movie.genre.toLowerCase().contains(category.toLowerCase());
      return matchesSearch && matchesCategory;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: accent,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: const Icon(Icons.local_movies, color: Colors.white),
                    ),
                    const SizedBox(width: 10),
                    const Text('CineBook', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
                    const Spacer(),
                    const CircleAvatar(
                      backgroundColor: panel,
                      child: Icon(Icons.person_outline, color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                const Text('Hello, movie lover 👋', style: TextStyle(color: muted, fontSize: 14)),
                const SizedBox(height: 5),
                const Text('What would you like to watch?',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 18),
                TextField(
                  controller: searchController,
                  onChanged: (value) => setState(() => query = value),
                  decoration: InputDecoration(
                    hintText: 'Search movies...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: panel,
                    contentPadding: const EdgeInsets.symmetric(vertical: 15),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                const Text('Now showing', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                const SizedBox(height: 13),
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: ['All', 'Action', 'Sci-Fi', 'Drama', 'Fantasy'].map((item) {
                      final active = category == item;
                      return Padding(
                        padding: const EdgeInsets.only(right: 9),
                        child: ChoiceChip(
                          label: Text(item),
                          selected: active,
                          onSelected: (_) => setState(() => category = item),
                          selectedColor: accent,
                          backgroundColor: panel,
                          labelStyle: TextStyle(
                            color: active ? Colors.white : muted,
                            fontWeight: FontWeight.w600,
                          ),
                          side: BorderSide.none,
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (filteredMovies.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(child: Text('No movies found. Try another search.')),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final movie = filteredMovies[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: MovieCard(movie: movie, onTap: () => widget.onMovieTap(movie)),
                  );
                },
                childCount: filteredMovies.length,
              ),
            ),
          ),
      ],
    );
  }
}

class MovieCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;
  const MovieCard({super.key, required this.movie, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        height: 158,
        decoration: BoxDecoration(
          color: panel,
          borderRadius: BorderRadius.circular(18),
        ),
        clipBehavior: Clip.antiAlias,
        child: Row(
          children: [
            SizedBox(
              width: 112,
              height: double.infinity,
              child: MoviePoster(movie: movie),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(movie.title, maxLines: 1, overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 7),
                    Text(movie.genre, style: const TextStyle(color: muted, fontSize: 12)),
                    const SizedBox(height: 7),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Color(0xFFFFC857), size: 17),
                        const SizedBox(width: 4),
                        Text(movie.rating, style: const TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(width: 12),
                        const Icon(Icons.schedule, color: muted, size: 15),
                        const SizedBox(width: 4),
                        Text(movie.duration, style: const TextStyle(color: muted, fontSize: 12)),
                      ],
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        const Text('View details', style: TextStyle(color: accent, fontWeight: FontWeight.bold)),
                        const Spacer(),
                        const Icon(Icons.arrow_forward_rounded, color: accent, size: 19),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MoviePoster extends StatelessWidget {
  final Movie movie;
  const MoviePoster({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      movie.poster,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: movie.colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        child: const Center(child: Icon(Icons.movie, size: 48, color: Colors.white70)),
      ),
    );
  }
}

class MovieDetailsPage extends StatefulWidget {
  final Movie movie;
  final void Function(String date, String time) onBook;
  const MovieDetailsPage({super.key, required this.movie, required this.onBook});

  @override
  State<MovieDetailsPage> createState() => _MovieDetailsPageState();
}

class _MovieDetailsPageState extends State<MovieDetailsPage> {
  int selectedDate = 0;
  String selectedTime = '06:30 PM';
  final dates = const ['Today\n30 Oct', 'Tomorrow\n31 Oct', 'Sun\n01 Nov'];
  final times = const ['10:30 AM', '01:45 PM', '06:30 PM', '09:45 PM'];

  @override
  Widget build(BuildContext context) {
    final movie = widget.movie;
    return Scaffold(
      appBar: AppBar(title: const Text('Movie details'), backgroundColor: bg),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: SizedBox(height: 235, child: MoviePoster(movie: movie)),
          ),
          const SizedBox(height: 20),
          Text(movie.title, style: const TextStyle(fontSize: 27, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('${movie.genre}  •  ${movie.duration}', style: const TextStyle(color: muted)),
          const SizedBox(height: 12),
          Row(children: [
            const Icon(Icons.star, color: Color(0xFFFFC857)),
            const SizedBox(width: 5),
            Text('${movie.rating}/10', style: const TextStyle(fontWeight: FontWeight.bold)),
          ]),
          const SizedBox(height: 15),
          Text(movie.description, style: const TextStyle(color: muted, height: 1.5)),
          const SizedBox(height: 26),
          const Text('Select date', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(
            children: List.generate(dates.length, (index) {
              final active = selectedDate == index;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => selectedDate = index),
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    decoration: BoxDecoration(
                      color: active ? accent : panel,
                      borderRadius: BorderRadius.circular(13),
                      border: Border.all(color: active ? accent : Colors.white12),
                    ),
                    child: Text(dates[index], textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white,
                        height: 1.4, fontSize: 12)),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 25),
          const Text('Select showtime', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: times.map((time) {
              final active = selectedTime == time;
              return ChoiceChip(
                label: Text(time),
                selected: active,
                onSelected: (_) => setState(() => selectedTime = time),
                selectedColor: accent,
                backgroundColor: panel,
                side: BorderSide(color: active ? accent : Colors.white12),
              );
            }).toList(),
          ),
          const SizedBox(height: 28),
          SizedBox(
            height: 54,
            child: FilledButton(
              style: FilledButton.styleFrom(backgroundColor: accent),
              onPressed: () => widget.onBook(dates[selectedDate].replaceAll('\n', ' '), selectedTime),
              child: const Text('Choose seats  →', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}

class SeatSelectionPage extends StatefulWidget {
  final Movie movie;
  final String date, showtime;
  final ValueChanged<Booking> onConfirm;

  const SeatSelectionPage({
    super.key,
    required this.movie,
    required this.date,
    required this.showtime,
    required this.onConfirm,
  });

  @override
  State<SeatSelectionPage> createState() => _SeatSelectionPageState();
}

class _SeatSelectionPageState extends State<SeatSelectionPage> {
  static const int pricePerSeat = 180;
  final Set<String> selectedSeats = {};
  final Set<String> occupiedSeats = {'A3', 'A4', 'B6', 'C2', 'C3', 'D7', 'E5', 'F1', 'F2', 'G8', 'H4'};
  final List<String> rows = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H'];

  int get total => selectedSeats.length * pricePerSeat;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select your seats'), backgroundColor: bg),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
            child: Column(
              children: [
                Text(widget.movie.title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                const SizedBox(height: 5),
                Text('${widget.date}  •  ${widget.showtime}', style: const TextStyle(color: muted)),
                const SizedBox(height: 26),
                Container(
                  width: double.infinity,
                  height: 7,
                  decoration: BoxDecoration(
                    color: Colors.lightBlueAccent,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [BoxShadow(color: Colors.lightBlueAccent.withOpacity(0.35), blurRadius: 12)],
                  ),
                ),
                const SizedBox(height: 8),
                const Text('SCREEN THIS WAY', style: TextStyle(color: muted, fontSize: 10, letterSpacing: 3)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                child: Column(
                  children: rows.map((row) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(width: 20, child: Text(row, style: const TextStyle(color: muted))),
                          const SizedBox(width: 5),
                          ...List.generate(8, (index) {
                            final seat = '$row${index + 1}';
                            final occupied = occupiedSeats.contains(seat);
                            final selected = selectedSeats.contains(seat);
                            final color = occupied ? const Color(0xFF41495A) : selected ? accent : const Color(0xFF244A61);
                            return GestureDetector(
                              onTap: occupied ? null : () {
                                setState(() {
                                  if (selected) {
                                    selectedSeats.remove(seat);
                                  } else {
                                    selectedSeats.add(seat);
                                  }
                                });
                              },
                              child: Container(
                                width: 29,
                                height: 29,
                                margin: const EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  color: color,
                                  borderRadius: const BorderRadius.vertical(top: Radius.circular(8), bottom: Radius.circular(4)),
                                  border: Border.all(color: selected ? Colors.white : Colors.white10),
                                ),
                                child: Center(child: Text('${index + 1}', style: const TextStyle(fontSize: 9, color: Colors.white))),
                              ),
                            );
                          }),
                          const SizedBox(width: 5),
                          SizedBox(width: 20, child: Text(row, style: const TextStyle(color: muted))),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 18,
              runSpacing: 10,
              children: const [
                SeatLegend(color: Color(0xFF244A61), label: 'Available'),
                SeatLegend(color: accent, label: 'Selected'),
                SeatLegend(color: Color(0xFF41495A), label: 'Occupied'),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 22),
            decoration: const BoxDecoration(color: panel, borderRadius: BorderRadius.vertical(top: Radius.circular(22))),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('${selectedSeats.length} seat(s) selected', style: const TextStyle(color: muted)),
                      const SizedBox(height: 4),
                      Text('₹$total', style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: accent, padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15)),
                  onPressed: selectedSeats.isEmpty ? null : () {
                    final sortedSeats = selectedSeats.toList()..sort();
                    final booking = Booking(
                      movie: widget.movie,
                      date: widget.date,
                      showtime: widget.showtime,
                      bookingId: 'CB${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
                      seats: sortedSeats,
                      total: total,
                    );
                    widget.onConfirm(booking);
                  },
                  child: const Text('Continue'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SeatLegend extends StatelessWidget {
  final Color color;
  final String label;
  const SeatLegend({super.key, required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Container(width: 13, height: 13, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4))),
      const SizedBox(width: 6),
      Text(label, style: const TextStyle(color: muted, fontSize: 11)),
    ]);
  }
}

class BookingConfirmationPage extends StatelessWidget {
  final Booking booking;
  const BookingConfirmationPage({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Booking confirmed'), automaticallyImplyLeading: false, backgroundColor: bg),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(color: Colors.green.withOpacity(0.15), shape: BoxShape.circle),
              child: const Icon(Icons.check_circle, color: Colors.green, size: 58),
            ),
            const SizedBox(height: 20),
            const Text('You’re all set!', style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Your movie booking has been created.', style: TextStyle(color: muted)),
            const SizedBox(height: 28),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(20)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(booking.movie.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const Divider(height: 25),
                  BookingLine(label: 'Booking ID', value: booking.bookingId),
                  BookingLine(label: 'Date', value: booking.date),
                  BookingLine(label: 'Showtime', value: booking.showtime),
                  BookingLine(label: 'Seats', value: booking.seats.join(', ')),
                  BookingLine(label: 'Tickets', value: '${booking.seats.length}'),
                  const Divider(height: 25),
                  BookingLine(label: 'Total amount', value: '₹${booking.total}', bold: true),
                ],
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: accent),
                onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                child: const Text('Back to home'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BookingLine extends StatelessWidget {
  final String label, value;
  final bool bold;
  const BookingLine({super.key, required this.label, required this.value, this.bold = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Text(label, style: const TextStyle(color: muted)),
          const Spacer(),
          Flexible(
            child: Text(value, textAlign: TextAlign.right,
              style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.w600, fontSize: bold ? 18 : 14)),
          ),
        ],
      ),
    );
  }
}

class MyBookingsPage extends StatelessWidget {
  final List<Booking> bookings;
  const MyBookingsPage({super.key, required this.bookings});

  @override
  Widget build(BuildContext context) {
    if (bookings.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.confirmation_number_outlined, size: 65, color: muted),
            SizedBox(height: 14),
            Text('No bookings yet', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text('Your movie tickets will appear here.', style: TextStyle(color: muted)),
          ],
        ),
      );
    }

    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(20, 25, 20, 18),
            child: Text('My bookings', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final booking = bookings[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(17)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(booking.movie.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text('${booking.date} • ${booking.showtime}', style: const TextStyle(color: muted)),
                      const SizedBox(height: 6),
                      Text('Seats: ${booking.seats.join(', ')}', style: const TextStyle(color: muted)),
                      const Divider(height: 22),
                      Row(children: [
                        Text('ID: ${booking.bookingId}', style: const TextStyle(color: muted, fontSize: 11)),
                        const Spacer(),
                        Text('₹${booking.total}', style: const TextStyle(color: accent, fontWeight: FontWeight.bold, fontSize: 17)),
                      ]),
                    ],
                  ),
                );
              },
              childCount: bookings.length,
            ),
          ),
        ),
      ],
    );
  }
}
