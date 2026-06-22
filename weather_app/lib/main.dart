import 'package:flutter/material.dart';

// ==================== MI PALETA DE COLORES ====================

const Color primaryCorporativeColor = Color.fromARGB(255, 56, 0, 134);
const Color secondaryCorporativeColor = Color.fromARGB(255, 55, 212, 194);
const Color lightBackColor = Color.fromARGB(255, 255, 246, 246);
const Color darkBackColor = Color.fromARGB(255, 9, 0, 3);

const TextStyle bodyTextStyle = TextStyle(
	fontSize: 48,
	fontWeight: FontWeight.bold,
	color: primaryCorporativeColor,
);

// ==================== MAIN ====================
void main() {
	runApp(const MyApp());
}


// ==================== STATELESS APP ====================

class MyApp extends StatelessWidget {
	const MyApp({super.key});

	@override
	Widget build(BuildContext context) {
		return MaterialApp(
			title: 'Weather App',
			debugShowCheckedModeBanner: false,
			theme: ThemeData.dark().copyWith(
				primaryColor: secondaryCorporativeColor,
				scaffoldBackgroundColor: darkBackColor,
			),
			home: const WeatherHomeScreen(),
		);
	}
}


// ==================== APP WIDGET ====================

class WeatherHomeScreen extends StatefulWidget {
	const WeatherHomeScreen({super.key});

	@override
	State<WeatherHomeScreen> createState() => _WeatherHomeScreenState();
}

class _WeatherHomeScreenState extends State<WeatherHomeScreen> {
	
	// ==================== MIS VARIABLES ====================
	String	_searchText = "";
	bool	_isGeolocation = false;
	int		_currentIndex = 0; 

	late final PageController _pageController;
	final TextEditingController _searchController = TextEditingController();
	final List<String> _tabNames = ["Currently", "Today", "Weekly"];
	final List<IconData> _tabIcons = [
		Icons.cloud_outlined,
		Icons.today_outlined,
		Icons.calendar_month_outlined,
	];


	// ==================== INICIALIZACIÓN ====================

	@override
	void initState() {
	super.initState();
	_pageController = PageController();
	}
	@override
	void dispose() {
	_searchController.dispose();
	_pageController.dispose();
	super.dispose();
	}


	// ==================== ACCIONES DE NAVEGACIÓN ====================

	void _onSearchSubmitted(String value) {
		setState(() {
			_searchText = value.trim();
			_isGeolocation = false;
		});
	}

	void _onGeolocationPressed() {
		setState(() {
			_isGeolocation = true;
			_searchText = "";
		});
	}

	String _getDisplayText() {
		if (_isGeolocation) {	return "Geolocation";	}
		else if (_searchText.isNotEmpty) {	return _searchText;	}
		return "";
	}


	// ==================== INTERFAZ ====================

	@override
	Widget build(BuildContext context) {
		final displayText = _getDisplayText();

		return Scaffold(
			// ==================== BARRA SUPERIOR (App Bar) ====================
			appBar: AppBar(
				backgroundColor: primaryCorporativeColor,
				elevation: 0,
				title: Container(
					height: 40,
					decoration: BoxDecoration(
						color: darkBackColor.withValues(alpha: 0.1),
						borderRadius: BorderRadius.circular(12),
					),
					child: TextField(
		 				controller: _searchController,
						textAlignVertical: TextAlignVertical.center,
						style: const TextStyle(color: lightBackColor),
						decoration: InputDecoration(
							hintText: "Search location...",
							hintStyle: TextStyle(color: lightBackColor),
							suffixIcon: IconButton(icon: const Icon(Icons.search, color: lightBackColor),
				onPressed: () {
				  _onSearchSubmitted(_searchController.text,);
				},
			  ),
							border: InputBorder.none,
							contentPadding: EdgeInsets.symmetric(horizontal: 16),
						),
						onSubmitted: _onSearchSubmitted,
					),
				),
				actions: [
					IconButton(
						icon: const Icon(Icons.my_location),
						onPressed: _onGeolocationPressed,
					),
				],
			),

			// ==================== CUERPO CENTRAL (Body) ====================
			body: SafeArea(
				child: Column(
					children: [
						Expanded(
							child: PageView(
								controller: _pageController,

								onPageChanged: (index) {
								setState(() {
									_currentIndex = index;
								});
								},

								children: [
								Center(
									child: Text(
                    displayText.isNotEmpty ? "Currently - $displayText" : "Currently",
                    style: displayText == "Geolocation" ? bodyTextStyle.copyWith(fontSize: 24) : bodyTextStyle,
									),
								),

								Center(
									child: Text(
								  	displayText.isNotEmpty ? "Today - $displayText" : "Today",
                    style: displayText == "Geolocation" ? bodyTextStyle.copyWith(fontSize: 24) : bodyTextStyle,
									),
								),

								Center(
									child: Text(
								  	displayText.isNotEmpty ? "Weekly - $displayText" : "Weekly",
                    style: displayText == "Geolocation" ? bodyTextStyle.copyWith(fontSize: 24) : bodyTextStyle,
									),
									),
								],
							),
						),
					],
				),
			),

			// ==================== BARRA DE NAVEGACIÓN (Bottom Bar) ====================

			bottomNavigationBar: BottomNavigationBar(
				currentIndex: _currentIndex,
				onTap: (index) {
					setState(() {
						_currentIndex = index;
					});

					_pageController.animateToPage(
						index,
						duration: const Duration(milliseconds: 300),
						curve: Curves.easeInOut,
					);
				},
				backgroundColor: primaryCorporativeColor,
				selectedItemColor: secondaryCorporativeColor,
				unselectedItemColor: lightBackColor,
				
				items: List.generate(3, (index) {
					return BottomNavigationBarItem(
						icon: Icon(_tabIcons[index]),
						label: _tabNames[index],
					);
				}),
			),
		);
	}
}
