import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:total_x/controllers/location_provider.dart';
import 'package:total_x/core/constants/spacing_constants.dart';
import 'package:total_x/enums/enum_age.dart';
import 'package:total_x/models/user_model.dart';
import 'package:total_x/views/widgets/search_bar.dart';
import 'package:total_x/views/widgets/text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  AgeFilter _selectedAgeFilter = AgeFilter.all;
  //bool _isFilteringByAge = false;
  String _searchQuery = '';

  List<UserModel> _filterByName() {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return _users;

    return _users
        .where((user) => user.name.toLowerCase().startsWith(query))
        .toList();
  }

  List<UserModel> _filterByAge(List<UserModel> sourceList) {
    return sourceList.where((user) {
      switch (_selectedAgeFilter) {
        case AgeFilter.all:
          return true;
        case AgeFilter.above25:
          return user.age > 25;
        case AgeFilter.below25:
          return user.age < 25;
      }
    }).toList();
  }

  List<UserModel> get _searchQueryResult {
    final nameFiltered = _filterByName();
    return _filterByAge(nameFiltered);
  }

  final List<UserModel> _users = const [
    UserModel(
      name: 'Martin Dokidis',
      age: 24,
      image: 'https://i.pravatar.cc/150?img=47',
    ),
    UserModel(
      name: 'Marilyn Rosser',
      age: 21,
      image: 'https://i.pravatar.cc/150?img=12',
    ),
    UserModel(
      name: 'Cristofer Lipshutz',
      age: 27,
      image: 'https://i.pravatar.cc/150?img=12',
    ),
    UserModel(
      name: 'Wilson Botosh',
      age: 28,
      image: 'https://i.pravatar.cc/150?img=12',
    ),
    UserModel(
      name: 'Anika Saris',
      age: 34,
      image: 'https://i.pravatar.cc/150?img=24',
    ),
    UserModel(
      name: 'Phillip Gouse',
      age: 34,
      image: 'https://i.pravatar.cc/150?img=24',
    ),
    UserModel(
      name: 'Wilson Bergson',
      age: 31,
      image: 'https://i.pravatar.cc/150?img=44',
    ),
    UserModel(
      name: 'Cristofer Lipshutz',
      age: 33,
      image: 'https://i.pravatar.cc/150?img=12',
    ),
    UserModel(
      name: 'Wilson Botosh',
      age: 19,
      image: 'https://i.pravatar.cc/150?img=12',
    ),
    UserModel(
      name: 'Anika Saris',
      age: 18,
      image: 'https://i.pravatar.cc/150?img=24',
    ),
    UserModel(
      name: 'Cristofer Lipshutz',
      age: 38,
      image: 'https://i.pravatar.cc/150?img=12',
    ),
    UserModel(
      name: 'Wilson Botosh',
      age: 34,
      image: 'https://i.pravatar.cc/150?img=12',
    ),
    UserModel(
      name: 'Anika Saris',
      age: 34,
      image: 'https://i.pravatar.cc/150?img=24',
    ),
  ];

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LocationProvider>().startLocationUpdates();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEBEBEB),
      appBar: _buidAppBar(context),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildsearchBar(),
              kHeight10,
              customText(
                  text: 'Users Lists',
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF000000)),
              kHeight10,
              _buildUserLists(_searchQueryResult),
            ],
          ),
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(10),
        child: FloatingActionButton(
          onPressed: () {
            Navigator.pushNamed(context, '/add_user');
          },
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32),
          ),
          backgroundColor: Colors.black,
          child: const Icon(
            Icons.add,
            color: Colors.white,
            size: 35,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildsearchBar() {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: SearchBarWidget(
            onSearchChanged: (query) {
              setState(() {
                _searchQuery = query;
                //_isFilteringByAge = false;
              });
            },
          ),
        ),
        kWidth4,
        SizedBox(
          width: 32,
          height: 32,
          child: Material(
            color: const Color(0xFF100E09),
            borderRadius: BorderRadius.circular(8),
            child: InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () async {
                _onFilterButtonTap();
         
              },
              child: const Icon(
                Icons.filter_list,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _onFilterButtonTap() async {
  final AgeFilter? chosenFilter = await _showAgeSortDialog(
    initialFilter: _selectedAgeFilter,
  );

  if (chosenFilter != null && mounted) {
    debugPrint('Chosen filter: $chosenFilter');
    setState(() {
      _selectedAgeFilter = chosenFilter;
      //_isFilteringByAge = true;
    });
  }
}

Future<AgeFilter?> _showAgeSortDialog({required AgeFilter initialFilter}) {
  AgeFilter tempFilter = initialFilter;

  return showDialog<AgeFilter>(
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            title: Text(
              'Sort',
              style: GoogleFonts.montserrat(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildAgeRadioTile(
                  title: 'All',
                  value: AgeFilter.all,
                  groupValue: tempFilter,
                  onChanged: (value) {
                    if (value != null) {
                      setDialogState(() => tempFilter = value);
                    }
                  },
                ),
                _buildAgeRadioTile(
                  title: 'Age above 25',
                  value: AgeFilter.above25,
                  groupValue: tempFilter,
                  onChanged: (value) {
                    if (value != null) {
                      setDialogState(() => tempFilter = value);
                    }
                  },
                ),
                _buildAgeRadioTile(
                  title: 'Age below 25',
                  value: AgeFilter.below25,
                  groupValue: tempFilter,
                  onChanged: (value) {
                    if (value != null) {
                      setDialogState(() => tempFilter = value);
                    }
                  },
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  'Cancel',
                  style: GoogleFonts.montserrat(
                    color: const Color(0xFF6B707A),
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, tempFilter),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF100E09),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  'Apply',
                  style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          );
        },
      );
    },
  );
}

  Widget _buildAgeRadioTile({
    required String title,
    required AgeFilter value,
    required AgeFilter groupValue,
    required ValueChanged<AgeFilter?> onChanged,
  }) {
    return RadioListTile<AgeFilter>(
      contentPadding: EdgeInsets.zero,
      value: value,
      groupValue: groupValue,
      onChanged: onChanged,
      title: Text(
        title,
        style: GoogleFonts.montserrat(fontSize: 15),
      ),
    );
  }
}

// appbar

PreferredSizeWidget _buidAppBar(BuildContext context) {
  return AppBar(
    toolbarHeight: 70,
    backgroundColor: Colors.black,
    automaticallyImplyLeading: false,
    title: Consumer<LocationProvider>(
      builder: (context, locationProvider, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.location_on,
              size: 15,
              color: Colors.white,
            ),
            const SizedBox(width: 5),
            Flexible(
              child: Text(
                style: GoogleFonts.montserrat(
                  fontSize: 14,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
                locationProvider.currentCity ?? 'Loading location...',
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        );
      },
    ),
  );
}

// userlistview
Widget _buildUserLists(List<UserModel> users) {
  if (users.isEmpty) {
    return const Expanded(
      child: Center(
        child: Text('No users found'),
      ),
    );
  }

  return Expanded(
    child: ListView.builder(
      itemCount: users.length,
      itemBuilder: (context, index) {
        final user = users[index];
        return Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(user.image),
            ),
            title: customText(
              text: user.name,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF000000),
            ),
            subtitle: customText(
              text: 'Age: ${user.age}',
              fontSize: 12,
              fontWeight: FontWeight.normal,
              color: Color(0xFF666666),
            ),
          ),
        );
      },
    ),
  );
}
