import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:packmeup/models/travel_group.dart';
import 'package:packmeup/repositories/group_repo.dart';

const _kBase = Color(0xFF1B2754);
const _kDark = Color(0xFF0A1026);
const _kLight = Color(0xFF2C3C7A);
const _kInset = Color(0xFF141D40);
const _kShadowDark = Color(0xFF090E21);
const _kShadowLight = Color(0xFF2B3B75);
const _kAccent = Color(0xFF3D6EF8);
const _kAccentGlow = Color(0xFF5B8BFF);
const _kTextPrimary = Colors.white;
const _kTextSecondary = Colors.white60;
const _kGreen = Color(0xFF22C55E);
const _kRed = Color(0xFFEF4444);
const _kOrange = Color(0xFFF59E0B);

class _DayItineraryInput {
  final TextEditingController titleCtrl = TextEditingController();
  final TextEditingController descriptionCtrl = TextEditingController();
}

class AppStyles {
  static BoxDecoration get embossDeco => BoxDecoration(
    color: _kBase,
    borderRadius: BorderRadius.circular(16),
    border: Border.all(color: Colors.white.withOpacity(0.28), width: 0.8),
    boxShadow: [
      const BoxShadow(color: _kDark, blurRadius: 6, offset: Offset(3, 3)),
      BoxShadow(color: _kLight.withOpacity(0.9), blurRadius: 6, offset: const Offset(-3, -3)),
    ],
  );

  static BoxDecoration get embossCircleDeco => BoxDecoration(
    color: _kBase,
    shape: BoxShape.circle,
    border: Border.all(color: Colors.white.withOpacity(0.28), width: 0.8),
    boxShadow: [
      const BoxShadow(color: _kDark, blurRadius: 6, offset: Offset(3, 3)),
      BoxShadow(color: _kLight.withOpacity(0.9), blurRadius: 6, offset: const Offset(-3, -3)),
    ],
  );

  static BoxDecoration get debossDeco => BoxDecoration(
    color: _kInset,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: Colors.white.withOpacity(0.08), width: 0.8),
    boxShadow: [
      const BoxShadow(color: _kDark, blurRadius: 4, offset: Offset(-2, -2)),
      BoxShadow(color: _kLight.withOpacity(0.6), blurRadius: 4, offset: const Offset(2, 2)),
    ],
  );

  static BoxDecoration get debossCircleDeco => BoxDecoration(
    color: _kInset,
    shape: BoxShape.circle,
    border: Border.all(color: Colors.white.withOpacity(0.08), width: 0.8),
    boxShadow: [
      const BoxShadow(color: _kDark, blurRadius: 4, offset: Offset(-2, -2)),
      BoxShadow(color: _kLight.withOpacity(0.6), blurRadius: 4, offset: const Offset(2, 2)),
    ],
  );

  static BoxDecoration get cardDeco => BoxDecoration(
    color: _kBase,
    borderRadius: BorderRadius.circular(24),
    border: Border.all(color: Colors.white.withOpacity(0.20)),
    boxShadow: [
      BoxShadow(color: _kShadowDark.withOpacity(0.9), blurRadius: 16, spreadRadius: -4, offset: const Offset(8, 8)),
      BoxShadow(color: _kShadowLight.withOpacity(0.7), blurRadius: 14, spreadRadius: -4, offset: const Offset(-8, -8)),
    ],
  );

  static BoxDecoration accentButtonDeco({double radius = 28}) => BoxDecoration(
    borderRadius: BorderRadius.circular(radius),
    gradient: const LinearGradient(
      colors: [_kAccentGlow, _kAccent],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    boxShadow: [
      BoxShadow(color: _kAccent.withOpacity(0.45), blurRadius: 16, offset: const Offset(0, 6)),
      BoxShadow(color: _kDark.withOpacity(0.8), blurRadius: 6, offset: const Offset(3, 3)),
    ],
  );

  static BoxDecoration get sectionCardDeco => BoxDecoration(
    color: _kBase,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: Colors.white.withOpacity(0.18), width: 0.8),
    boxShadow: [
      const BoxShadow(color: _kDark, blurRadius: 10, spreadRadius: -2, offset: Offset(5, 5)),
      BoxShadow(color: _kLight.withOpacity(0.8), blurRadius: 10, spreadRadius: -2, offset: const Offset(-5, -5)),
    ],
  );

  static BoxDecoration focusedDebossDeco({bool focused = false}) => BoxDecoration(
    color: _kInset,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(
      color: focused ? _kAccent.withOpacity(0.8) : Colors.white.withOpacity(0.08),
      width: focused ? 1.4 : 0.8,
    ),
    boxShadow: focused
        ? [
      BoxShadow(color: _kAccent.withOpacity(0.18), blurRadius: 8, offset: const Offset(0, 2)),
      const BoxShadow(color: _kDark, blurRadius: 4, offset: Offset(-2, -2)),
      BoxShadow(color: _kLight.withOpacity(0.6), blurRadius: 4, offset: const Offset(2, 2)),
    ]
        : [
      const BoxShadow(color: _kDark, blurRadius: 4, offset: Offset(-2, -2)),
      BoxShadow(color: _kLight.withOpacity(0.6), blurRadius: 4, offset: const Offset(2, 2)),
    ],
  );
}

class CreateGroup extends ConsumerStatefulWidget {
  const CreateGroup({super.key});

  @override
  ConsumerState<CreateGroup> createState() => _CreateGroupState();
}

class _CreateGroupState extends ConsumerState<CreateGroup> {
  final Set<String> _selectedTripTypes = {};
  final Set<String> _selectedAccommodations = {};
  final Set<String> _selectedTransports = {};
  bool _isPublishing = false;
  int _currentStep = 1;
  File? _localImageFile;
  final ImagePicker _picker = ImagePicker();
  late TravelGroup _travelGroup;

  late TextEditingController _groupNameCtrl;
  late TextEditingController _descCtrl;
  late TextEditingController _destinationCtrl;
  late TextEditingController _startCityCtrl;
  late TextEditingController _endDestCtrl;
  late TextEditingController _routeCtrl;
  late TextEditingController _priceCtrl;
  late TextEditingController _advanceCtrl;
  late TextEditingController _emergencyNameCtrl;
  late TextEditingController _emergencyPhoneCtrl;

  final List<_DayItineraryInput> _itineraryInputs = [];
  bool _agreedToTerms = false;

  @override
  void initState() {
    super.initState();
    _travelGroup = TravelGroup(
      maxMembers: 10,
      inclusions: List.from(TravelGroup.defaultInclusions),
      exclusions: List.from(TravelGroup.defaultExclusions),
    );

    _groupNameCtrl = TextEditingController();
    _descCtrl = TextEditingController();
    _destinationCtrl = TextEditingController();
    _startCityCtrl = TextEditingController();
    _endDestCtrl = TextEditingController();
    _routeCtrl = TextEditingController();
    _priceCtrl = TextEditingController();
    _advanceCtrl = TextEditingController();
    _emergencyNameCtrl = TextEditingController();
    _emergencyPhoneCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _groupNameCtrl.dispose();
    _descCtrl.dispose();
    _destinationCtrl.dispose();
    _startCityCtrl.dispose();
    _endDestCtrl.dispose();
    _routeCtrl.dispose();
    _priceCtrl.dispose();
    _advanceCtrl.dispose();
    _emergencyNameCtrl.dispose();
    _emergencyPhoneCtrl.dispose();
    for (var input in _itineraryInputs) {
      input.titleCtrl.dispose();
      input.descriptionCtrl.dispose();
    }
    super.dispose();
  }

  void _toggleTripType(String type) {
    setState(() {
      _selectedTripTypes.contains(type) ? _selectedTripTypes.remove(type) : _selectedTripTypes.add(type);
      _travelGroup = _travelGroup.copyWith(tripType: _selectedTripTypes.join(', '));
    });
  }

  void _toggleAccommodation(String acc) {
    setState(() {
      _selectedAccommodations.contains(acc) ? _selectedAccommodations.remove(acc) : _selectedAccommodations.add(acc);
      _travelGroup = _travelGroup.copyWith(accommodation: _selectedAccommodations.join(', '));
    });
  }

  void _toggleTransport(String trans) {
    setState(() {
      _selectedTransports.contains(trans) ? _selectedTransports.remove(trans) : _selectedTransports.add(trans);
      _travelGroup = _travelGroup.copyWith(transport: _selectedTransports.join(', '));
    });
  }

  void _nextStep() {
    if (_currentStep < 5) setState(() => _currentStep++);
  }

  void _prevStep() {
    if (_currentStep > 1) setState(() => _currentStep--);
  }

  String _fmtDate(DateTime? d) => d == null ? '' : '${d.day} ${_monthName(d.month)}, ${d.year}';

  String _monthName(int m) => const ['', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'][m];

  void _syncItineraryInputs() {
    final days = _travelGroup.numberOfDays;
    if (_itineraryInputs.length < days) {
      for (int i = _itineraryInputs.length; i < days; i++) {
        final input = _DayItineraryInput();
        if (i == 0) {
          input.titleCtrl.text = "Arrival & Check-in";
        } else if (i == days - 1 && days > 1) {
          input.titleCtrl.text = "Departure";
        } else {
          input.titleCtrl.text = "Sightseeing & Exploration";
        }
        _itineraryInputs.add(input);
      }
    } else if (_itineraryInputs.length > days) {
      while (_itineraryInputs.length > days) {
        final removed = _itineraryInputs.removeLast();
        removed.titleCtrl.dispose();
        removed.descriptionCtrl.dispose();
      }
    }
  }

  Future<void> _pickDate(BuildContext ctx, bool isStart) async {
    final initial = isStart ? (_travelGroup.startDate ?? DateTime.now()) : (_travelGroup.endDate ?? DateTime.now());
    final first = isStart ? DateTime(2024) : (_travelGroup.startDate ?? DateTime(2024));
    final picked = await showDatePicker(
      context: ctx,
      initialDate: initial,
      firstDate: first,
      lastDate: DateTime(2030),
      builder: (ctx, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: const ColorScheme.dark(
            primary: _kAccent,
            surface: _kBase,
            onSurface: Colors.white,
          ),
          dialogBackgroundColor: _kBase,
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          final currentEnd = _travelGroup.endDate;
          if (currentEnd != null && currentEnd.isBefore(picked)) {
            _travelGroup = _travelGroup.copyWith(startDate: picked, clearEndDate: true);
          } else {
            _travelGroup = _travelGroup.copyWith(startDate: picked);
          }
        } else {
          _travelGroup = _travelGroup.copyWith(endDate: picked);
        }
        _syncItineraryInputs();
      });
    }
  }

  void _showPicker(BuildContext ctx, String title, List<String> options, String current, ValueChanged<String> onSelect) {
    showModalBottomSheet(
      context: ctx,
      backgroundColor: _kBase,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Row(
              children: [
                Text(title, style: const TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
                const Spacer(),
                GestureDetector(
                  onTap: () => Navigator.pop(ctx),
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: AppStyles.debossCircleDeco,
                    child: const Icon(Icons.close, color: _kTextSecondary, size: 16),
                  ),
                ),
              ],
            ),
          ),
          const Divider(color: Colors.white12, height: 1),
          ...options.map((opt) {
            final sel = opt == current;
            return GestureDetector(
              onTap: () {
                onSelect(opt);
                Navigator.pop(ctx);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                color: sel ? _kAccent.withOpacity(0.12) : Colors.transparent,
                child: Row(
                  children: [
                    Text(opt,
                        style: TextStyle(
                          color: sel ? _kAccentGlow : _kTextPrimary,
                          fontSize: 15,
                          fontWeight: sel ? FontWeight.w600 : FontWeight.normal,
                        )),
                    const Spacer(),
                    if (sel) const Icon(Icons.check, color: _kAccentGlow, size: 18),
                  ],
                ),
              ),
            );
          }).toList(),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  void _addItem(bool isInclusion) {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: _kBase,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          isInclusion ? 'Add Inclusion' : 'Add Exclusion',
          style: const TextStyle(color: _kTextPrimary, fontWeight: FontWeight.bold),
        ),
        content: Container(
          decoration: AppStyles.debossDeco,
          child: TextField(
            controller: ctrl,
            autofocus: true,
            style: const TextStyle(color: _kTextPrimary),
            decoration: const InputDecoration(
              hintText: 'Enter item...',
              hintStyle: TextStyle(color: _kTextSecondary),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: _kTextSecondary)),
          ),
          TextButton(
            onPressed: () {
              final val = ctrl.text.trim();
              if (val.isNotEmpty) {
                setState(() {
                  if (isInclusion) {
                    _travelGroup = _travelGroup.copyWith(inclusions: List<String>.from(_travelGroup.inclusions)..add(val));
                  } else {
                    _travelGroup = _travelGroup.copyWith(exclusions: List<String>.from(_travelGroup.exclusions)..add(val));
                  }
                });
              }
              Navigator.pop(context);
            },
            child: const Text('Add', style: TextStyle(color: _kAccentGlow, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _removeItem(bool isInclusion, int index) {
    setState(() {
      if (isInclusion) {
        _travelGroup = _travelGroup.copyWith(inclusions: List<String>.from(_travelGroup.inclusions)..removeAt(index));
      } else {
        _travelGroup = _travelGroup.copyWith(exclusions: List<String>.from(_travelGroup.exclusions)..removeAt(index));
      }
    });
  }

  void _pickGroupImage() {
    final ctrl = TextEditingController(text: _travelGroup.imageUrl);
    final size = MediaQuery.sizeOf(context);
    final sampleImages = [
      'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?q=80&w=600',
      'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?q=80&w=600',
      'https://images.unsplash.com/photo-1470071459604-3b5ec3a7fe05?q=80&w=600',
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: _kBase,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(ctx).viewInsets.bottom + 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Choose Group Banner Photo', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: () async {
                final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
                if (image != null) {
                  setState(() {
                    _localImageFile = File(image.path);
                    _travelGroup = _travelGroup.copyWith(clearImageUrl: true);
                  });
                  Navigator.pop(ctx);
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: AppStyles.debossDeco,
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.photo_library_outlined, color: _kAccentGlow, size: 20),
                    SizedBox(width: 10),
                    Text('Upload from Gallery', style: TextStyle(color: _kTextPrimary, fontSize: 15, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text('Or select a preset aesthetic:', style: TextStyle(color: _kTextSecondary, fontSize: 13)),
            const SizedBox(height: 12),
            SizedBox(
              height: size.height * 0.1,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: sampleImages.length,
                itemBuilder: (context, idx) => GestureDetector(
                  onTap: () {
                    setState(() {
                      _localImageFile = null;
                      _travelGroup = _travelGroup.copyWith(imageUrl: sampleImages[idx]);
                    });
                    Navigator.pop(ctx);
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 12),
                    width: size.width * 0.3,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(image: NetworkImage(sampleImages[idx]), fit: BoxFit.cover),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Or paste custom image web URL:', style: TextStyle(color: _kTextSecondary, fontSize: 13)),
            const SizedBox(height: 8),
            Container(
              decoration: AppStyles.debossDeco,
              child: TextField(
                controller: ctrl,
                style: const TextStyle(color: _kTextPrimary),
                decoration: const InputDecoration(
                  hintText: 'https://example.com/image.jpg',
                  hintStyle: TextStyle(color: Colors.white24, fontSize: 14),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancel', style: TextStyle(color: _kTextSecondary)),
                ),
                TextButton(
                  onPressed: () {
                    final txt = ctrl.text.trim();
                    setState(() {
                      if (txt.isEmpty) {
                        _travelGroup = _travelGroup.copyWith(clearImageUrl: true);
                      } else {
                        _localImageFile = null;
                        _travelGroup = _travelGroup.copyWith(imageUrl: txt);
                      }
                    });
                    Navigator.pop(ctx);
                  },
                  child: const Text('Confirm', style: TextStyle(color: _kAccentGlow, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _publishGroup() async {
    if (!_agreedToTerms) return;

    setState(() => _isPublishing = true);

    try {
      final updatedGroup = _travelGroup.copyWith(
        groupName: _groupNameCtrl.text.trim(),
        description: _descCtrl.text.trim(),
        destination: _destinationCtrl.text.trim(),
        startCity: _startCityCtrl.text.trim(),
        endDestination: _endDestCtrl.text.trim(),
        route: _routeCtrl.text.trim(),
        price: double.tryParse(_priceCtrl.text.trim()) ?? 0.0,
        advance: double.tryParse(_advanceCtrl.text.trim()) ?? 0.0,
        itinerary: _itineraryInputs
            .map((dayInput) => DayItinerary(
          title: dayInput.titleCtrl.text.trim(),
          description: dayInput.descriptionCtrl.text.trim(),
        ))
            .toList(),
        emergencyContact: EmergencyContact(
          name: _emergencyNameCtrl.text.trim(),
          phone: _emergencyPhoneCtrl.text.trim(),
        ),
      );

      await ref.read(groupRepositoryProvider).createGroup(updatedGroup);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Group published successfully!')),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to publish group: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isPublishing = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBase,
      appBar: AppBar(
        backgroundColor: _kBase,
        elevation: 0,
        leading: Center(
          child: GestureDetector(
            onTap: () {
              if (_currentStep > 1) {
                _prevStep();
              } else {
                Navigator.pop(context);
              }
            },
            child: Container(
              width: 44,
              height: 44,
              decoration: AppStyles.embossCircleDeco,
              child: const Icon(Icons.arrow_back_ios_new, color: _kTextPrimary, size: 16),
            ),
          ),
        ),
        title: Column(
          children: [
            const Text('Create Group', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 2),
            Text('Step $_currentStep of 5', style: const TextStyle(color: _kTextSecondary, fontSize: 12)),
          ],
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildStepper(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_currentStep == 1) _buildStep1(),
                  if (_currentStep == 2) _buildStep2(),
                  if (_currentStep == 3) _buildStep3(),
                  if (_currentStep == 4) _buildStep4(),
                  if (_currentStep == 5) _buildStep5(),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _currentStep == 5 ? null : _buildBottomNav(),
    );
  }

  Widget _buildStepper() {
    final steps = ['Basic Info', 'Trip Details', 'Itinerary', 'Rules & Safety', 'Review'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(steps.length, (index) {
          final stepNum = index + 1;
          final isActive = stepNum == _currentStep;
          final isPast = stepNum < _currentStep;
          return Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                        child: Container(
                          height: 4,
                          decoration: index == 0
                              ? null
                              : (isPast || isActive
                              ? BoxDecoration(
                            borderRadius: BorderRadius.circular(2),
                            gradient: LinearGradient(
                              colors: [_kAccent.withOpacity(0.5), _kAccentGlow.withOpacity(0.3)],
                            ),
                          )
                              : AppStyles.debossDeco.copyWith(borderRadius: BorderRadius.circular(2))),
                        )),
                    const SizedBox(width: 4),
                    Container(
                      width: 36,
                      height: 36,
                      decoration: isActive
                          ? AppStyles.embossCircleDeco.copyWith(
                        gradient: const LinearGradient(
                          colors: [_kAccentGlow, _kAccent],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        border: Border.all(color: Colors.white.withOpacity(0.30), width: 1),
                        boxShadow: [
                          BoxShadow(color: _kAccent.withOpacity(0.5), blurRadius: 10, offset: const Offset(0, 4)),
                          const BoxShadow(color: _kDark, blurRadius: 4, offset: Offset(3, 3)),
                        ],
                      )
                          : isPast
                          ? AppStyles.embossCircleDeco.copyWith(
                        border: Border.all(color: _kAccent.withOpacity(0.4), width: 0.8),
                      )
                          : AppStyles.debossCircleDeco,
                      alignment: Alignment.center,
                      child: isPast
                          ? const Icon(Icons.check, color: _kAccentGlow, size: 16)
                          : Text('$stepNum',
                          style: TextStyle(
                              color: isActive ? Colors.white : _kTextSecondary, fontSize: 14, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                        child: Container(
                          height: 4,
                          decoration: index == steps.length - 1 ? null : AppStyles.debossDeco.copyWith(borderRadius: BorderRadius.circular(2)),
                        )),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  steps[index],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: isActive ? _kTextPrimary : _kTextSecondary,
                    fontSize: 11,
                    fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      color: _kBase,
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
      child: SafeArea(
        child: Row(
          children: [
            if (_currentStep > 1) ...[
              Expanded(
                flex: 1,
                child: GestureDetector(
                  onTap: _prevStep,
                  child: Container(
                    height: 56,
                    decoration: AppStyles.embossDeco.copyWith(borderRadius: BorderRadius.circular(28)),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.arrow_back_ios_new, color: _kTextPrimary, size: 16),
                        SizedBox(width: 8),
                        Text('Back', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
            ],
            Expanded(
              flex: 2,
              child: GestureDetector(
                onTap: _nextStep,
                child: Container(
                  height: 56,
                  decoration: AppStyles.accentButtonDeco(radius: 28),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Next', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                      SizedBox(width: 10),
                      Icon(Icons.arrow_forward_outlined, color: Colors.white, size: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep1() {
    final size = MediaQuery.sizeOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Basic Info', style: TextStyle(color: _kTextPrimary, fontSize: 26, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
        const SizedBox(height: 6),
        const Text('Tell us about your travel group', style: TextStyle(color: _kTextSecondary, fontSize: 14)),
        const SizedBox(height: 24),
        GestureDetector(
          onTap: _pickGroupImage,
          child: Container(
            height: size.height * 0.22,
            width: double.infinity,
            decoration: AppStyles.cardDeco,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: (_localImageFile == null && (_travelGroup.imageUrl == null || _travelGroup.imageUrl!.isEmpty))
                  ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: size.width * 0.14,
                    height: size.width * 0.14,
                    decoration: AppStyles.debossCircleDeco,
                    child: const Icon(Icons.add_a_photo_outlined, color: _kAccentGlow, size: 22),
                  ),
                  const SizedBox(height: 12),
                  const Text('Add Group Photo', style: TextStyle(color: _kTextPrimary, fontSize: 15, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  const Text('Upload an image for your trip banner', style: TextStyle(color: _kTextSecondary, fontSize: 12)),
                ],
              )
                  : Stack(
                children: [
                  Positioned.fill(
                    child: _localImageFile != null
                        ? Image.file(
                      _localImageFile!,
                      fit: BoxFit.cover,
                    )
                        : Image.network(
                      _travelGroup.imageUrl!,
                      fit: BoxFit.cover,
                      loadingBuilder: (ctx, child, prog) => prog == null
                          ? child
                          : Center(child: CircularProgressIndicator(color: _kAccent.withOpacity(0.5))),
                      errorBuilder: (ctx, err, stack) => const Center(
                        child: Icon(Icons.broken_image_outlined, color: _kRed, size: 36),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.55),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white.withOpacity(0.2), width: 0.8),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.camera_alt_outlined, color: Colors.white, size: 14),
                          SizedBox(width: 6),
                          Text('Change Photo', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 28),
        _buildTextFieldLabel('Group Name *'),
        _buildFocusedTextField(
          controller: _groupNameCtrl,
          hint: 'e.g. Valley of Flowers Trek',
          prefixIcon: Icons.people_alt_outlined,
        ),
        const SizedBox(height: 20),
        _buildTextFieldLabel('Trip Type'),
        Padding(
          padding: const EdgeInsets.only(bottom: 8, top: 4),
          child: Row(
            children: [
              Expanded(child: _buildSelectableBox('Trekking', Icons.hiking, _selectedTripTypes.contains('Trekking'), () => _toggleTripType('Trekking'))),
              const SizedBox(width: 8),
              Expanded(child: _buildSelectableBox('Backpack', Icons.backpack_outlined, _selectedTripTypes.contains('Backpacking'), () => _toggleTripType('Backpacking'))),
              const SizedBox(width: 8),
              Expanded(child: _buildSelectableBox('Camping', Icons.park_outlined, _selectedTripTypes.contains('Camping'), () => _toggleTripType('Camping'))),
              const SizedBox(width: 8),
              Expanded(child: _buildSelectableBox('Road Trip', Icons.directions_car_outlined, _selectedTripTypes.contains('Road Trip'), () => _toggleTripType('Road Trip'))),
            ],
          ),
        ),
        const SizedBox(height: 24),
        _buildTextFieldLabel('Category'),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              _buildSelectablePill('🏔  Mountains', 'Mountains', _travelGroup.category == 'Mountains', () => setState(() => _travelGroup = _travelGroup.copyWith(category: 'Mountains'))),
              _buildSelectablePill('🏝  Beaches', 'Beaches', _travelGroup.category == 'Beaches', () => setState(() => _travelGroup = _travelGroup.copyWith(category: 'Beaches'))),
              _buildSelectablePill('🏙  Cities', 'Cities', _travelGroup.category == 'Cities', () => setState(() => _travelGroup = _travelGroup.copyWith(category: 'Cities'))),
              _buildSelectablePill('🌲  Forests', 'Forests', _travelGroup.category == 'Forests', () => setState(() => _travelGroup = _travelGroup.copyWith(category: 'Forests'))),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStep2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Trip Details', style: TextStyle(color: _kTextPrimary, fontSize: 26, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
        const SizedBox(height: 6),
        const Text('When and where is the trip?', style: TextStyle(color: _kTextSecondary, fontSize: 14)),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: AppStyles.sectionCardDeco,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Destination Details', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              _buildTextFieldLabel('Destination *'),
              _buildFocusedTextField(controller: _destinationCtrl, hint: 'e.g. Valley of Flowers, Uttarakhand'),
              const SizedBox(height: 20),
              _buildTextFieldLabel('Starting City *'),
              _buildFocusedTextField(controller: _startCityCtrl, hint: 'e.g. Rishikesh'),
              const SizedBox(height: 20),
              _buildTextFieldLabel('End Destination *'),
              _buildFocusedTextField(controller: _endDestCtrl, hint: 'e.g. Valley of Flowers'),
              const SizedBox(height: 20),
              _buildTextFieldLabel('Route (Optional)'),
              _buildFocusedTextField(controller: _routeCtrl, hint: 'e.g. Rishikesh → Joshimath → ...', maxLines: 2),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: AppStyles.sectionCardDeco,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Schedule', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              _buildTextFieldLabel('Start Date *'),
              _buildDateTile(context, isStart: true),
              const SizedBox(height: 20),
              _buildTextFieldLabel('End Date *'),
              _buildDateTile(context, isStart: false),
              const SizedBox(height: 20),
              _buildTextFieldLabel('Total Duration'),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
                decoration: AppStyles.debossDeco,
                child: Text(
                  _travelGroup.totalDuration.isEmpty ? 'Auto-calculated' : _travelGroup.totalDuration,
                  style: TextStyle(
                    color: _travelGroup.totalDuration.isEmpty ? _kTextSecondary.withOpacity(0.4) : _kTextPrimary,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: AppStyles.sectionCardDeco,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Capacity & Price', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Maximum Members', style: TextStyle(color: _kTextSecondary, fontSize: 14)),
                  Row(
                    children: [
                      _buildNeuIconButton(Icons.remove, () => setState(() {
                        if (_travelGroup.maxMembers > 1) {
                          _travelGroup = _travelGroup.copyWith(maxMembers: _travelGroup.maxMembers - 1);
                        }
                      })),
                      Container(
                        width: 54,
                        height: 40,
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        alignment: Alignment.center,
                        decoration: AppStyles.debossDeco,
                        child: Text('${_travelGroup.maxMembers}', style: const TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                      _buildNeuIconButton(Icons.add, () => setState(() {
                        _travelGroup = _travelGroup.copyWith(maxMembers: _travelGroup.maxMembers + 1);
                      })),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Current Seats Available', style: TextStyle(color: _kTextSecondary, fontSize: 13)),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: _kGreen.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: _kGreen.withOpacity(0.3), width: 0.8),
                    ),
                    child: Text('${_travelGroup.maxMembers} Seats', style: const TextStyle(color: _kGreen, fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _buildTextFieldLabel('Price Per Person *'),
              _buildFocusedTextField(controller: _priceCtrl, hint: '₹ 0', prefixIcon: Icons.currency_rupee, keyboardType: TextInputType.number),
              const SizedBox(height: 20),
              _buildTextFieldLabel('Booking Amount (Advance)'),
              _buildFocusedTextField(controller: _advanceCtrl, hint: '₹ 0', prefixIcon: Icons.currency_rupee, keyboardType: TextInputType.number),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: AppStyles.sectionCardDeco,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Trip Preferences', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              _buildTextFieldLabel('Difficulty Level'),
              Padding(
                padding: const EdgeInsets.only(bottom: 20, top: 4),
                child: Row(
                  children: [
                    Expanded(child: _buildSelectablePillOutline('Easy', Icons.sentiment_satisfied, _travelGroup.difficulty == 'Easy', () => setState(() => _travelGroup = _travelGroup.copyWith(difficulty: 'Easy')))),
                    const SizedBox(width: 8),
                    Expanded(child: _buildSelectablePillOutline('Moderate', Icons.terrain, _travelGroup.difficulty == 'Moderate', () => setState(() => _travelGroup = _travelGroup.copyWith(difficulty: 'Moderate')))),
                    const SizedBox(width: 8),
                    Expanded(child: _buildSelectablePillOutline('Difficult', Icons.filter_hdr, _travelGroup.difficulty == 'Difficult', () => setState(() => _travelGroup = _travelGroup.copyWith(difficulty: 'Difficult')))),
                  ],
                ),
              ),
              _buildTextFieldLabel('Fitness Requirement'),
              _buildTappableDropdown(
                text: _travelGroup.fitnessLevel.isEmpty ? 'Select Fitness Level' : _travelGroup.fitnessLevel,
                onTap: () => _showPicker(
                  context,
                  'Fitness Requirement',
                  ['No Fitness Required', 'Mild Fitness', 'Moderate Fitness', 'High Fitness', 'Athlete Level'],
                  _travelGroup.fitnessLevel,
                      (v) => setState(() => _travelGroup = _travelGroup.copyWith(fitnessLevel: v)),
                ),
              ),
              const SizedBox(height: 20),
              _buildTextFieldLabel('Accommodation'),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    Expanded(child: _buildSelectableBox('Hotel', Icons.domain, _selectedAccommodations.contains('Hotel'), () => _toggleAccommodation('Hotel'))),
                    const SizedBox(width: 8),
                    Expanded(child: _buildSelectableBox('Hostel', Icons.apartment, _selectedAccommodations.contains('Hostel'), () => _toggleAccommodation('Hostel'))),
                    const SizedBox(width: 8),
                    Expanded(child: _buildSelectableBox('Camping', Icons.landscape, _selectedAccommodations.contains('Camping'), () => _toggleAccommodation('Camping'))),
                    const SizedBox(width: 8),
                    Expanded(child: _buildSelectableBox('Homestay', Icons.house_siding, _selectedAccommodations.contains('Homestay'), () => _toggleAccommodation('Homestay'))),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _buildTextFieldLabel('Transportation'),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    _buildSelectableBox('Bus', Icons.directions_bus_outlined, _selectedTransports.contains('Bus'), () => _toggleTransport('Bus'), width: 80, margin: const EdgeInsets.only(right: 12)),
                    _buildSelectableBox('Train', Icons.directions_transit_outlined, _selectedTransports.contains('Train'), () => _toggleTransport('Train'), width: 80, margin: const EdgeInsets.only(right: 12)),
                    _buildSelectableBox('Flight', Icons.flight_takeoff, _selectedTransports.contains('Flight'), () => _toggleTransport('Flight'), width: 80, margin: const EdgeInsets.only(right: 12)),
                    _buildSelectableBox('Drive', Icons.directions_car_outlined, _selectedTransports.contains('Self Drive'), () => _toggleTransport('Self Drive'), width: 80, margin: const EdgeInsets.only(right: 12)),
                    _buildSelectableBox('Bike', Icons.two_wheeler, _selectedTransports.contains('Bike'), () => _toggleTransport('Bike'), width: 80, margin: const EdgeInsets.only(right: 12)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStep3() {
    final totalDays = _travelGroup.numberOfDays;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Itinerary & Inclusions', style: TextStyle(color: _kTextPrimary, fontSize: 26, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
        const SizedBox(height: 6),
        const Text("Map out your trip timeline and inclusions", style: TextStyle(color: _kTextSecondary, fontSize: 14)),
        const SizedBox(height: 24),
        const Text('Day-by-Day Itinerary Plan', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        if (totalDays == 0)
          Container(
            padding: const EdgeInsets.all(24),
            width: double.infinity,
            decoration: AppStyles.debossDeco,
            child: const Column(
              children: [
                Icon(Icons.calendar_month_outlined, color: _kTextSecondary, size: 36),
                SizedBox(height: 12),
                Text(
                  'No dates selected. Go back to Step 2 and choose your starting and ending dates to populate the daily schedule structure.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: _kTextSecondary, fontSize: 13, height: 1.5),
                ),
              ],
            ),
          )
        else
          ...List.generate(totalDays, (index) {
            final dayInput = _itineraryInputs[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 20),
              padding: const EdgeInsets.all(20),
              decoration: AppStyles.sectionCardDeco,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: AppStyles.embossCircleDeco.copyWith(
                          gradient: const LinearGradient(colors: [_kAccentGlow, _kAccent]),
                        ),
                        alignment: Alignment.center,
                        child: Text('${index + 1}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                      ),
                      const SizedBox(width: 12),
                      Text('Day ${index + 1} Plan', style: const TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildTextFieldLabel('Day Theme / Heading *'),
                  _buildFocusedTextField(
                    controller: dayInput.titleCtrl,
                    hint: 'e.g., Exploration Tour, Sightseeing, Base Camp Trek...',
                  ),
                  const SizedBox(height: 16),
                  _buildTextFieldLabel('Activities & Schedule *'),
                  _buildFocusedTextField(
                    controller: dayInput.descriptionCtrl,
                    hint: 'e.g., 09:00 AM Breakfast\n11:00 AM Guided Exploration\n07:00 PM Dinner Gathering',
                    maxLines: 4,
                  ),
                ],
              ),
            );
          }),
        const SizedBox(height: 24),
        _buildListContainer(title: "What's Included", items: _travelGroup.inclusions, isIncluded: true),
        const SizedBox(height: 24),
        _buildListContainer(title: "What's Excluded", items: _travelGroup.exclusions, isIncluded: false),
      ],
    );
  }

  Widget _buildStep4() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Rules & Safety', style: TextStyle(color: _kTextPrimary, fontSize: 26, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
        const SizedBox(height: 6),
        const Text('Set guidelines for your group', style: TextStyle(color: _kTextSecondary, fontSize: 14)),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: AppStyles.sectionCardDeco,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Group Rules', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              _buildTextFieldLabel('Age Limit'),
              _buildTappableDropdown(
                text: _travelGroup.ageLimit.isEmpty ? 'Select Age Range' : _travelGroup.ageLimit,
                onTap: () => _showPicker(
                  context,
                  'Age Limit',
                  ['All Ages', '10 - 20 Years', '10 - 30 Years', '10 - 43 Years', '18 - 40 Years', '18+ Years', '21+ Years'],
                  _travelGroup.ageLimit,
                      (v) => setState(() => _travelGroup = _travelGroup.copyWith(ageLimit: v)),
                ),
              ),
              const SizedBox(height: 20),
              _buildTextFieldLabel('Group Type'),
              Row(
                children: [
                  Expanded(child: _buildGroupTypeBox('Male', Icons.male, _travelGroup.groupType == 'Male', () => setState(() => _travelGroup = _travelGroup.copyWith(groupType: 'Male')))),
                  const SizedBox(width: 12),
                  Expanded(child: _buildGroupTypeBox('Female', Icons.female, _travelGroup.groupType == 'Female', () => setState(() => _travelGroup = _travelGroup.copyWith(groupType: 'Female')))),
                  const SizedBox(width: 12),
                  Expanded(child: _buildGroupTypeBox('Mixed', Icons.people, _travelGroup.groupType == 'Mixed', () => setState(() => _travelGroup = _travelGroup.copyWith(groupType: 'Mixed')))),
                ],
              ),
              const SizedBox(height: 24),
              _buildToggleRow('Smoking Allowed?', _travelGroup.smokingAllowed, (v) => setState(() => _travelGroup = _travelGroup.copyWith(smokingAllowed: v))),
              _buildToggleRow('Alcohol Allowed?', _travelGroup.alcoholAllowed, (v) => setState(() => _travelGroup = _travelGroup.copyWith(alcoholAllowed: v))),
              _buildToggleRow('Pets Allowed?', _travelGroup.petsAllowed, (v) => setState(() => _travelGroup = _travelGroup.copyWith(petsAllowed: v))),
              _buildToggleRow('Solo Travelers Allowed?', _travelGroup.soloAllowed, (v) => setState(() => _travelGroup = _travelGroup.copyWith(soloAllowed: v))),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: AppStyles.sectionCardDeco,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Safety Information', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              _buildTextFieldLabel('Emergency Contact Name *'),
              _buildFocusedTextField(controller: _emergencyNameCtrl, hint: 'Full name'),
              const SizedBox(height: 20),
              _buildTextFieldLabel('Emergency Contact Number *'),
              _buildFocusedTextField(
                controller: _emergencyPhoneCtrl,
                hint: '+91 XXXXX XXXXX',
                prefixIcon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 20),
              _buildToggleRow('First Aid Available?', _travelGroup.firstAidAvailable, (v) => setState(() => _travelGroup = _travelGroup.copyWith(firstAidAvailable: v))),
              _buildToggleRow('Guide Provided?', _travelGroup.guideProvided, (v) => setState(() => _travelGroup = _travelGroup.copyWith(guideProvided: v))),
              _buildToggleRow('Insurance Included?', _travelGroup.insuranceIncluded, (v) => setState(() => _travelGroup = _travelGroup.copyWith(insuranceIncluded: v))),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStep5() {
    final size = MediaQuery.sizeOf(context);
    final price = _priceCtrl.text.trim().isEmpty ? '—' : '₹ ${_priceCtrl.text.trim()}';
    final advance = _advanceCtrl.text.trim().isEmpty ? '—' : '₹ ${_advanceCtrl.text.trim()}';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Review & Publish', style: TextStyle(color: _kTextPrimary, fontSize: 26, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
        const SizedBox(height: 6),
        const Text('Review your group details before publishing', style: TextStyle(color: _kTextSecondary, fontSize: 14)),
        const SizedBox(height: 24),
        const Text('Group Preview', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: AppStyles.sectionCardDeco,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: (_localImageFile == null && (_travelGroup.imageUrl == null || _travelGroup.imageUrl!.isEmpty))
                        ? Container(
                      width: size.width * 0.22,
                      height: size.width * 0.22,
                      decoration: AppStyles.debossDeco,
                      child: const Icon(Icons.image_outlined, color: _kTextSecondary, size: 28),
                    )
                        : _localImageFile != null
                        ? Image.file(
                      _localImageFile!,
                      width: size.width * 0.22,
                      height: size.width * 0.22,
                      fit: BoxFit.cover,
                    )
                        : Image.network(
                      _travelGroup.imageUrl!,
                      width: size.width * 0.22,
                      height: size.width * 0.22,
                      fit: BoxFit.cover,
                      errorBuilder: (ctx, err, stack) => Container(
                        width: size.width * 0.22,
                        height: size.width * 0.22,
                        decoration: AppStyles.debossDeco,
                        child: const Icon(Icons.broken_image_outlined, color: _kRed, size: 24),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _groupNameCtrl.text.trim().isEmpty ? 'Untitled Group' : _groupNameCtrl.text.trim(),
                          style: const TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _destinationCtrl.text.trim().isEmpty ? 'No destination set' : _destinationCtrl.text.trim(),
                          style: const TextStyle(color: _kTextSecondary, fontSize: 12),
                        ),
                        const SizedBox(height: 12),
                        if (_travelGroup.tripType.isNotEmpty)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: AppStyles.debossDeco.copyWith(borderRadius: BorderRadius.circular(8)),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.hiking, color: _kOrange, size: 14),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(_travelGroup.tripType, overflow: TextOverflow.ellipsis, style: const TextStyle(color: _kOrange, fontSize: 11, fontWeight: FontWeight.w600)),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: _buildIconTextItem(Icons.calendar_today_outlined, _travelGroup.startDate == null ? '— Start' : _fmtDate(_travelGroup.startDate))),
                  Expanded(child: _buildIconTextItem(Icons.access_time, _travelGroup.totalDuration.isEmpty ? '— Duration' : _travelGroup.totalDuration)),
                  Expanded(child: _buildIconTextItem(Icons.people_alt_outlined, '${_travelGroup.maxMembers} Members')),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                _priceCtrl.text.trim().isEmpty ? '₹ — / person' : '$price / person',
                style: const TextStyle(color: _kGreen, fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        if (_travelGroup.numberOfDays > 0) ...[
          const Text('Timeline Overview', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: AppStyles.sectionCardDeco,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(_itineraryInputs.length, (idx) {
                final item = _itineraryInputs[idx];
                final isLast = idx == _itineraryInputs.length - 1;
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          decoration: const BoxDecoration(color: _kAccent, shape: BoxShape.circle),
                          alignment: Alignment.center,
                          child: Text('${idx + 1}', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                        ),
                        if (!isLast)
                          Container(
                            width: 1.5,
                            height: 50,
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            color: Colors.white12,
                          ),
                      ],
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.titleCtrl.text.trim().isEmpty ? 'Day ${idx + 1} Plan' : item.titleCtrl.text.trim(),
                            style: const TextStyle(color: _kTextPrimary, fontSize: 14, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.descriptionCtrl.text.trim().isEmpty ? 'No description added yet.' : item.descriptionCtrl.text.trim(),
                            style: const TextStyle(color: _kTextSecondary, fontSize: 12, height: 1.4),
                          ),
                          if (!isLast) const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ],
                );
              }),
            ),
          ),
          const SizedBox(height: 32),
        ],
        const Text('Organizer Details', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: AppStyles.sectionCardDeco,
          child: Column(
            children: [
              Row(
                children: [
                  Stack(
                    children: [
                      const CircleAvatar(
                        radius: 26,
                        backgroundImage: NetworkImage('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?q=80&w=200'),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(color: _kBase, shape: BoxShape.circle),
                          child: const Icon(Icons.check_circle, color: _kGreen, size: 14),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _emergencyNameCtrl.text.trim().isEmpty ? 'Your Name' : _emergencyNameCtrl.text.trim(),
                          style: const TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Text('Verified Organizer', style: TextStyle(color: _kGreen.withOpacity(0.9), fontSize: 12, fontWeight: FontWeight.w500)),
                            const SizedBox(width: 4),
                            Icon(Icons.verified, color: _kGreen.withOpacity(0.9), size: 14),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 36,
                    height: 36,
                    decoration: AppStyles.debossCircleDeco,
                    child: const Icon(Icons.edit_outlined, color: _kTextSecondary, size: 18),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: AppStyles.debossDeco,
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.phone_outlined, color: _kGreen, size: 16),
                            SizedBox(width: 8),
                            Text('Phone Verified', style: TextStyle(color: _kTextSecondary, fontSize: 13)),
                          ],
                        ),
                      )),
                  const SizedBox(width: 12),
                  Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: AppStyles.debossDeco,
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.verified_user_outlined, color: _kGreen, size: 16),
                            SizedBox(width: 8),
                            Text('ID Verified', style: TextStyle(color: _kTextSecondary, fontSize: 13)),
                          ],
                        ),
                      )),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        const Text('Summary', style: TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: AppStyles.sectionCardDeco,
          child: Column(
            children: [
              _buildSummaryRow('Destination', _destinationCtrl.text.trim().isEmpty ? '—' : _destinationCtrl.text.trim()),
              _buildSummaryRow('Dates', (_travelGroup.startDate == null && _travelGroup.endDate == null) ? '—' : '${_fmtDate(_travelGroup.startDate)} – ${_fmtDate(_travelGroup.endDate)}'),
              _buildSummaryRow('Members', '${_travelGroup.maxMembers}'),
              _buildSummaryRow('Price', price),
              _buildSummaryRow('Advance', advance),
              _buildSummaryRow('Trip Type', _travelGroup.tripType.isEmpty ? '—' : _travelGroup.tripType),
              _buildSummaryRow('Difficulty', _travelGroup.difficulty.isEmpty ? '—' : _travelGroup.difficulty, isLast: true),
            ],
          ),
        ),
        const SizedBox(height: 32),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () => setState(() => _agreedToTerms = !_agreedToTerms),
              child: Container(
                width: 24,
                height: 24,
                margin: const EdgeInsets.only(top: 2, right: 12),
                decoration: _agreedToTerms
                    ? AppStyles.embossDeco.copyWith(
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: _kAccent.withOpacity(0.8), width: 1.4),
                )
                    : AppStyles.debossDeco.copyWith(borderRadius: BorderRadius.circular(6)),
                child: _agreedToTerms ? const Icon(Icons.check, color: _kAccentGlow, size: 16) : null,
              ),
            ),
            Expanded(
              child: RichText(
                text: const TextSpan(
                  text: 'I agree to the ',
                  style: TextStyle(color: _kTextSecondary, fontSize: 13, height: 1.5),
                  children: [
                    TextSpan(text: 'Terms & Conditions', style: TextStyle(color: _kAccentGlow, fontWeight: FontWeight.w600)),
                    TextSpan(text: ' and '),
                    TextSpan(text: 'Community Guidelines', style: TextStyle(color: _kAccentGlow, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        GestureDetector(
          onTap: (_agreedToTerms && !_isPublishing) ? _publishGroup : null,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 60,
            width: double.infinity,
            decoration: _agreedToTerms ? AppStyles.accentButtonDeco(radius: 30) : AppStyles.debossDeco.copyWith(borderRadius: BorderRadius.circular(30)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (_isPublishing)
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                  )
                else
                  Icon(Icons.rocket_launch_outlined, color: _agreedToTerms ? Colors.white : _kTextSecondary.withOpacity(0.4), size: 20),
                const SizedBox(width: 10),
                Text(_isPublishing ? 'Publishing...' : 'Publish Group',
                    style: TextStyle(
                      color: _agreedToTerms ? Colors.white : _kTextSecondary.withOpacity(0.4),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    )),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextFieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, left: 4),
      child: RichText(
        text: TextSpan(
          text: label.replaceAll(' *', ''),
          style: const TextStyle(color: _kTextSecondary, fontSize: 13, fontWeight: FontWeight.w600),
          children: [
            if (label.contains('*')) const TextSpan(text: ' *', style: TextStyle(color: Colors.redAccent)),
          ],
        ),
      ),
    );
  }

  Widget _buildFocusedTextField({
    required TextEditingController controller,
    String? hint,
    IconData? prefixIcon,
    int maxLines = 1,
    bool showCounter = false,
    int? maxLength,
    TextInputType? keyboardType,
  }) {
    return _FocusedTextFieldWidget(
      controller: controller,
      hint: hint,
      prefixIcon: prefixIcon,
      maxLines: maxLines,
      showCounter: showCounter,
      maxLength: maxLength,
      keyboardType: keyboardType,
    );
  }

  Widget _buildTappableDropdown({required String text, required VoidCallback onTap}) {
    final isPlaceholder = text.startsWith('Select');
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: AppStyles.debossDeco,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(text,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: isPlaceholder ? _kTextSecondary.withOpacity(0.4) : _kTextPrimary,
                    fontSize: 15,
                  )),
            ),
            const Icon(Icons.keyboard_arrow_down, color: _kTextSecondary, size: 22),
          ],
        ),
      ),
    );
  }

  Widget _buildDateTile(BuildContext ctx, {required bool isStart}) {
    final date = isStart ? _travelGroup.startDate : _travelGroup.endDate;
    final label = date == null ? 'Tap to select' : _fmtDate(date);
    return GestureDetector(
      onTap: () => _pickDate(ctx, isStart),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: date != null
            ? AppStyles.focusedDebossDeco(focused: false).copyWith(
          border: Border.all(color: _kAccent.withOpacity(0.5), width: 1.2),
        )
            : AppStyles.debossDeco,
        child: Row(
          children: [
            Icon(Icons.calendar_today_outlined, color: date != null ? _kAccentGlow : _kTextSecondary, size: 18),
            const SizedBox(width: 12),
            Text(label,
                style: TextStyle(
                  color: date != null ? _kTextPrimary : _kTextSecondary.withOpacity(0.4),
                  fontSize: 15,
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildNeuIconButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: AppStyles.embossDeco.copyWith(borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, color: _kTextPrimary, size: 20),
      ),
    );
  }

  Widget _buildSelectableBox(String label, IconData icon, bool isSelected, VoidCallback onTap, {double? width, EdgeInsetsGeometry? margin}) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: width,
        height: 86,
        margin: margin,
        decoration: isSelected
            ? AppStyles.embossDeco.copyWith(
          border: Border.all(color: _kAccent.withOpacity(0.8), width: 1.4),
          boxShadow: [
            BoxShadow(color: _kAccent.withOpacity(0.25), blurRadius: 10, offset: const Offset(0, 4)),
            const BoxShadow(color: _kDark, blurRadius: 6, offset: Offset(3, 3)),
            BoxShadow(color: _kLight.withOpacity(0.9), blurRadius: 6, offset: const Offset(-3, -3)),
          ],
        )
            : AppStyles.debossDeco,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isSelected ? _kAccentGlow : _kTextSecondary, size: 28),
            const SizedBox(height: 8),
            Text(label,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: isSelected ? _kTextPrimary : _kTextSecondary,
                  fontSize: 11,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectablePill(String text, String category, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: isSelected
            ? AppStyles.embossDeco.copyWith(
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: _kAccent.withOpacity(0.8), width: 1.4),
          boxShadow: [
            BoxShadow(color: _kAccent.withOpacity(0.22), blurRadius: 10, offset: const Offset(0, 4)),
            const BoxShadow(color: _kDark, blurRadius: 6, offset: Offset(3, 3)),
            BoxShadow(color: _kLight.withOpacity(0.9), blurRadius: 6, offset: const Offset(-3, -3)),
          ],
        )
            : AppStyles.debossDeco.copyWith(borderRadius: BorderRadius.circular(24)),
        child: Text(text,
            style: TextStyle(
              color: isSelected ? _kTextPrimary : _kTextSecondary,
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            )),
      ),
    );
  }

  Widget _buildSelectablePillOutline(String label, IconData icon, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
        decoration: isSelected
            ? AppStyles.embossDeco.copyWith(
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: _kAccent.withOpacity(0.8), width: 1.4),
          boxShadow: [
            BoxShadow(color: _kAccent.withOpacity(0.22), blurRadius: 10, offset: const Offset(0, 4)),
            const BoxShadow(color: _kDark, blurRadius: 6, offset: Offset(3, 3)),
            BoxShadow(color: _kLight.withOpacity(0.9), blurRadius: 6, offset: const Offset(-3, -3)),
          ],
        )
            : AppStyles.debossDeco.copyWith(borderRadius: BorderRadius.circular(24)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isSelected ? _kAccentGlow : _kTextSecondary, size: 16),
            const SizedBox(width: 6),
            Flexible(
              child: Text(label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: isSelected ? _kTextPrimary : _kTextSecondary,
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  )),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListContainer({required String title, required List<String> items, required bool isIncluded}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppStyles.sectionCardDeco,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          ...List.generate(
              items.length,
                  (i) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _buildListItem(items[i], isIncluded, i),
              )),
          const SizedBox(height: 4),
          Center(
            child: GestureDetector(
              onTap: () => _addItem(isIncluded),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.add, color: _kAccentGlow, size: 18),
                  SizedBox(width: 6),
                  Text('Add More', style: TextStyle(color: _kAccentGlow, fontSize: 14, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListItem(String text, bool isIncluded, int index) {
    return Dismissible(
      key: Key('${isIncluded ? 'inc' : 'exc'}_$index\_$text'),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: _kRed.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.delete_outline, color: _kRed, size: 20),
      ),
      onDismissed: (_) => _removeItem(isIncluded, index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: AppStyles.debossDeco,
        child: Row(
          children: [
            Icon(Icons.drag_indicator, color: _kTextSecondary.withOpacity(0.4), size: 18),
            const SizedBox(width: 10),
            Icon(Icons.assignment_outlined, color: _kTextSecondary.withOpacity(0.5), size: 18),
            const SizedBox(width: 10),
            Expanded(child: Text(text, style: const TextStyle(color: _kTextPrimary, fontSize: 14))),
            Icon(
              isIncluded ? Icons.check_circle : Icons.cancel,
              color: isIncluded ? _kGreen : _kRed,
              size: 20,
            ),
            const SizedBox(width: 12),
            GestureDetector(
              onTap: () => _removeItem(isIncluded, index),
              child: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: _kRed.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close, color: _kRed, size: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGroupTypeBox(String label, IconData? icon, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 48,
        decoration: isSelected
            ? AppStyles.embossDeco.copyWith(
          border: Border.all(color: _kAccent.withOpacity(0.8), width: 1.4),
          boxShadow: [
            BoxShadow(color: _kAccent.withOpacity(0.22), blurRadius: 10, offset: const Offset(0, 4)),
            const BoxShadow(color: _kDark, blurRadius: 6, offset: Offset(3, 3)),
            BoxShadow(color: _kLight.withOpacity(0.9), blurRadius: 6, offset: const Offset(-3, -3)),
          ],
        )
            : AppStyles.debossDeco,
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, color: isSelected ? _kAccentGlow : _kTextSecondary, size: 16),
              const SizedBox(width: 6),
            ],
            Text(label,
                style: TextStyle(
                  color: isSelected ? _kTextPrimary : _kTextSecondary,
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleRow(String label, bool value, ValueChanged<bool> onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(label, style: const TextStyle(color: _kTextSecondary, fontSize: 14))),
          SizedBox(
            height: 30,
            child: Switch(
              value: value,
              onChanged: onChanged,
              activeColor: Colors.white,
              activeTrackColor: _kAccent,
              inactiveThumbColor: Colors.white,
              inactiveTrackColor: _kDark.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIconTextItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: _kTextSecondary, size: 16),
        const SizedBox(width: 6),
        Expanded(child: Text(text, overflow: TextOverflow.ellipsis, style: const TextStyle(color: _kTextSecondary, fontSize: 12))),
      ],
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isLast = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 2, child: Text(label, style: const TextStyle(color: _kTextSecondary, fontSize: 14))),
          Expanded(
            flex: 3,
            child: Text(value, textAlign: TextAlign.right, style: const TextStyle(color: _kTextPrimary, fontSize: 14, fontWeight: FontWeight.w500)),
          ),
        ],
      ),
    );
  }
}

class _FocusedTextFieldWidget extends StatefulWidget {
  final TextEditingController controller;
  final String? hint;
  final IconData? prefixIcon;
  final int maxLines;
  final bool showCounter;
  final int? maxLength;
  final TextInputType? keyboardType;

  const _FocusedTextFieldWidget({
    Key? key,
    required this.controller,
    this.hint,
    this.prefixIcon,
    this.maxLines = 1,
    this.showCounter = false,
    this.maxLength,
    this.keyboardType,
  }) : super(key: key);

  @override
  State<_FocusedTextFieldWidget> createState() => _FocusedTextFieldWidgetState();
}

class _FocusedTextFieldWidgetState extends State<_FocusedTextFieldWidget> {
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      decoration: AppStyles.focusedDebossDeco(focused: _focusNode.hasFocus),
      child: Stack(
        children: [
          TextField(
            controller: widget.controller,
            focusNode: _focusNode,
            maxLines: widget.maxLines,
            maxLength: widget.maxLength,
            keyboardType: widget.keyboardType,
            style: const TextStyle(color: _kTextPrimary, fontSize: 15),
            onTapOutside: (PointerDownEvent event) {
              _focusNode.unfocus();
            },
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: TextStyle(color: _kTextSecondary.withOpacity(0.4), fontSize: 15),
              prefixIcon: widget.prefixIcon != null ? Icon(widget.prefixIcon, color: _kTextSecondary, size: 20) : null,
              border: InputBorder.none,
              counterText: '',
              contentPadding: EdgeInsets.symmetric(horizontal: 18, vertical: widget.maxLines > 1 ? 16 : 18),
            ),
            onChanged: (_) => setState(() {}),
          ),
          if (widget.showCounter && widget.maxLength != null)
            Positioned(
              bottom: 10,
              right: 14,
              child: Text(
                '${widget.controller.text.length}/${widget.maxLength}',
                style: TextStyle(color: _kTextSecondary.withOpacity(0.5), fontSize: 11),
              ),
            ),
        ],
      ),
    );
  }
}