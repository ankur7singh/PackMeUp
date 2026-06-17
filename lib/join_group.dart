import 'package:flutter/material.dart';
import 'package:packmeup/models/joined_group_isar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:packmeup/models/travel_group.dart';
import 'package:packmeup/repositories/joined_group_repo.dart';
import 'joined_group.dart';

const _kBackground = Color(0xFF1B2754);
const _kInset = Color(0xFF111A3A);
const _kShadowDark = Color(0xFF0A1026);
const _kShadowLight = Color(0xFF2C3C7A);
const _kAccent = Color(0xFF4A7DFF);
const _kTextPrimary = Colors.white;
const _kTextSecondary = Colors.white70;

BoxDecoration _neumorphicDeco({double radius = 16, bool isCircle = false}) => BoxDecoration(
  color: _kBackground,
  shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
  borderRadius: isCircle ? null : BorderRadius.circular(radius),
  boxShadow: [
    const BoxShadow(color: _kShadowDark, blurRadius: 6, offset: Offset(3, 3)),
    BoxShadow(color: _kShadowLight.withOpacity(0.8), blurRadius: 6, offset: const Offset(-3, -3)),
  ],
);

BoxDecoration _neumorphicInsetDeco({double radius = 12, bool isCircle = false, bool isSelected = false}) => BoxDecoration(
  color: isSelected ? _kInset.withOpacity(0.8) : _kInset,
  shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
  borderRadius: isCircle ? null : BorderRadius.circular(radius),
  border: Border.all(color: isSelected ? _kAccent.withOpacity(0.5) : Colors.white.withOpacity(0.05)),
  boxShadow: const [
    BoxShadow(color: _kShadowDark, blurRadius: 4, offset: Offset(2, 2)),
    BoxShadow(color: _kShadowLight, blurRadius: 4, offset: Offset(-2, -2)),
  ],
);

BoxDecoration get _neuGradientBtnDeco => BoxDecoration(
  borderRadius: BorderRadius.circular(16),
  gradient: const LinearGradient(
    colors: [_kAccent, Color(0xFF2A5EE8)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  ),
  boxShadow: [
    BoxShadow(
      color: _kAccent.withOpacity(0.4),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ],
);

class JoinGroupScreen extends ConsumerStatefulWidget {
  final TravelGroup group;
  const JoinGroupScreen({super.key, required this.group});

  @override
  ConsumerState<JoinGroupScreen> createState() => _JoinGroupScreenState();
}

class _JoinGroupScreenState extends ConsumerState<JoinGroupScreen> {
  final _nameCtrl = TextEditingController();
  final _ageCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emergencyCtrl = TextEditingController();
  final _pickupCtrl = TextEditingController();
  final _medicalCtrl = TextEditingController();
  final _allergiesCtrl = TextEditingController();
  final _bioCtrl = TextEditingController();

  String _roomType = 'Single';
  String _diet = 'Veg';
  String _fitness = 'Moderate';
  final Set<String> _travelPrefs = {'Adventure', 'Sightseeing'};

  bool _agreeRules = false;
  bool _agreeCancel = false;
  bool _agreeTerms = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _ageCtrl.dispose();
    _phoneCtrl.dispose();
    _emergencyCtrl.dispose();
    _pickupCtrl.dispose();
    _medicalCtrl.dispose();
    _allergiesCtrl.dispose();
    _bioCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final cardWidth2Col = (screenWidth - 40 - 16) / 2;
    final cardWidth3Col = (screenWidth - 40 - 32) / 3;

    return Scaffold(
      backgroundColor: _kBackground,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopAppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeaderIntro(),
                    const SizedBox(height: 32),

                    _buildSectionHeader(Icons.person, 'Personal Details'),
                    _buildLabel('Full Name'),
                    _NeumorphicTextField(controller: _nameCtrl, icon: Icons.person_outline, hint: 'Enter your full name'),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildLabel('Age'),
                              _NeumorphicTextField(controller: _ageCtrl, icon: Icons.calendar_today, hint: 'Age', keyboardType: TextInputType.number),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildLabel('Phone Number'),
                              _NeumorphicTextField(controller: _phoneCtrl, icon: Icons.phone, hint: 'Phone number', keyboardType: TextInputType.phone),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),

                    _buildSectionHeader(Icons.medical_services, 'Emergency Contact'),
                    _buildLabel('Emergency Contact Number'),
                    _NeumorphicTextField(controller: _emergencyCtrl, icon: Icons.call, hint: 'Enter emergency number', keyboardType: TextInputType.phone),
                    const SizedBox(height: 28),

                    _buildSectionHeader(Icons.work_outline, 'Travel Details'),
                    _buildLabel('Pickup Location'),
                    _NeumorphicTextField(controller: _pickupCtrl, icon: Icons.location_on_outlined, hint: 'Enter pickup location', suffixIcon: Icons.my_location),
                    const SizedBox(height: 20),

                    _buildLabel('Preferred Room Type'),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        _buildSelectCard(Icons.person_outline, 'Single', _roomType == 'Single', () => setState(() => _roomType = 'Single'), cardWidth2Col),
                        _buildSelectCard(Icons.people_outline, 'Double', _roomType == 'Double', () => setState(() => _roomType = 'Double'), cardWidth2Col),
                        _buildSelectCard(Icons.groups_outlined, 'Triple', _roomType == 'Triple', () => setState(() => _roomType = 'Triple'), cardWidth2Col),
                        _buildSelectCard(Icons.single_bed_outlined, 'Dormitory', _roomType == 'Dorm', () => setState(() => _roomType = 'Dorm'), cardWidth2Col),
                      ],
                    ),
                    const SizedBox(height: 20),

                    _buildLabel('Dietary Preference'),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        _buildSelectCard(Icons.eco_outlined, 'Veg', _diet == 'Veg', () => setState(() => _diet = 'Veg'), cardWidth3Col),
                        _buildSelectCard(Icons.set_meal_outlined, 'Non-Veg', _diet == 'Non-Veg', () => setState(() => _diet = 'Non-Veg'), cardWidth3Col),
                        _buildSelectCard(Icons.energy_savings_leaf_outlined, 'Vegan', _diet == 'Vegan', () => setState(() => _diet = 'Vegan'), cardWidth3Col),
                        _buildSelectCard(Icons.pan_tool_outlined, 'Jain', _diet == 'Jain', () => setState(() => _diet = 'Jain'), cardWidth3Col),
                        _buildSelectCard(Icons.more_horiz, 'Other', _diet == 'Other', () => setState(() => _diet = 'Other'), cardWidth3Col),
                      ],
                    ),
                    const SizedBox(height: 20),

                    _buildLabel('Travel Preferences (Select all that apply)'),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        _buildChip(Icons.landscape, 'Adventure'),
                        _buildChip(Icons.camera_alt_outlined, 'Sightseeing'),
                        _buildChip(Icons.photo_camera_back, 'Photography'),
                        _buildChip(Icons.beach_access_outlined, 'Relaxed Travel'),
                        _buildChip(Icons.music_note, 'Nightlife'),
                      ],
                    ),
                    const SizedBox(height: 32),

                    _buildSectionHeader(Icons.favorite_border, 'Health & Safety'),
                    _buildLabel('Medical Conditions (Optional)'),
                    _NeumorphicTextField(controller: _medicalCtrl, icon: Icons.medical_information_outlined, hint: 'Enter any medical conditions', maxLines: 3),
                    const SizedBox(height: 20),

                    _buildLabel('Allergies (Optional)'),
                    _NeumorphicTextField(controller: _allergiesCtrl, icon: Icons.health_and_safety_outlined, hint: 'Enter any allergies'),
                    const SizedBox(height: 20),

                    _buildLabel('Fitness Level'),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        _buildSelectCard(Icons.directions_walk, 'Beginner', _fitness == 'Beginner', () => setState(() => _fitness = 'Beginner'), cardWidth3Col),
                        _buildSelectCard(Icons.hiking, 'Moderate', _fitness == 'Moderate', () => setState(() => _fitness = 'Moderate'), cardWidth3Col),
                        _buildSelectCard(Icons.directions_run, 'Active', _fitness == 'Active', () => setState(() => _fitness = 'Active'), cardWidth3Col),
                      ],
                    ),
                    const SizedBox(height: 32),

                    _buildSectionHeader(Icons.person_pin, 'About You'),
                    _buildLabel('Profile Picture'),
                    _buildProfileUpload(),
                    const SizedBox(height: 20),

                    _buildLabel('Short Bio'),
                    _NeumorphicTextField(controller: _bioCtrl, icon: Icons.chat_bubble_outline, hint: 'Tell the group a little about yourself...', maxLines: 4, showCounter: true),
                    const SizedBox(height: 32),

                    _buildSectionHeader(Icons.shield_outlined, 'Group Agreement'),
                    _buildCheckbox('I accept the group rules and guidelines', _agreeRules, (v) => setState(() => _agreeRules = v!)),
                    _buildCheckbox('I accept the cancellation policy', _agreeCancel, (v) => setState(() => _agreeCancel = v!)),
                    _buildCheckbox('I accept the terms and conditions', _agreeTerms, (v) => setState(() => _agreeTerms = v!)),

                    const SizedBox(height: 40),
                    _buildJoinButton(),
                    const SizedBox(height: 16),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.security, color: _kTextSecondary, size: 14),
                        const SizedBox(width: 6),
                        Text(
                          'Your information is safe with us and will only be\nshared with group admins.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: _kTextSecondary.withOpacity(0.7), fontSize: 11),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopAppBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            width: 44, height: 44,
            decoration: _neumorphicDeco(radius: 12),
            child: const Icon(Icons.arrow_back, color: Colors.white70, size: 20),
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderIntro() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Join Group', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
              const SizedBox(height: 8),
              Text('Fill in your details to join this group and\nstart your journey together.', style: TextStyle(color: _kTextSecondary.withOpacity(0.8), fontSize: 13, height: 1.4)),
            ],
          ),
        ),
        Container(
          width: 80, height: 80,
          decoration: _neumorphicInsetDeco(isCircle: true),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(Icons.groups, size: 48, color: _kAccent.withOpacity(0.3)),
              Icon(Icons.groups, size: 48, color: _kAccent.withOpacity(0.8)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: _neumorphicInsetDeco(radius: 8),
            child: Icon(icon, color: _kAccent, size: 18),
          ),
          const SizedBox(width: 12),
          Text(title, style: const TextStyle(color: _kTextPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(text, style: const TextStyle(color: _kTextPrimary, fontSize: 13, fontWeight: FontWeight.w500)),
    );
  }

  Widget _buildSelectCard(IconData icon, String label, bool isSelected, VoidCallback onTap, double width) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: isSelected ? _neumorphicInsetDeco(radius: 12, isSelected: true) : _neumorphicDeco(radius: 12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isSelected ? _kAccent : _kTextSecondary, size: 22),
            const SizedBox(height: 6),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(label, textAlign: TextAlign.center, style: TextStyle(color: isSelected ? _kAccent : _kTextSecondary, fontSize: 11, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChip(IconData icon, String label) {
    final isSelected = _travelPrefs.contains(label);
    return GestureDetector(
      onTap: () => setState(() {
        isSelected ? _travelPrefs.remove(label) : _travelPrefs.add(label);
      }),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: isSelected ? _neumorphicInsetDeco(radius: 12, isSelected: true) : _neumorphicDeco(radius: 12),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isSelected ? _kAccent : _kTextSecondary, size: 16),
            const SizedBox(width: 8),
            Text(label, style: TextStyle(color: isSelected ? _kAccent : _kTextSecondary, fontSize: 12, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileUpload() {
    return Stack(
      children: [
        Container(
          width: 80, height: 80,
          decoration: _neumorphicInsetDeco(isCircle: true),
          child: Icon(Icons.people, color: _kAccent.withOpacity(0.5), size: 40),
        ),
        Positioned(
          bottom: 0, right: 0,
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: _neumorphicDeco(isCircle: true),
            child: const Icon(Icons.edit, color: _kAccent, size: 14),
          ),
        ),
      ],
    );
  }

  Widget _buildCheckbox(String label, bool isChecked, ValueChanged<bool?> onChanged) {
    return GestureDetector(
      onTap: () => onChanged(!isChecked),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: _neumorphicDeco(radius: 12),
        child: Row(
          children: [
            Container(
              width: 20, height: 20,
              decoration: BoxDecoration(
                color: isChecked ? _kAccent : Colors.transparent,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: isChecked ? _kAccent : _kTextSecondary.withOpacity(0.5), width: 1.5),
              ),
              child: isChecked ? const Icon(Icons.check, size: 14, color: Colors.white) : null,
            ),
            const SizedBox(width: 16),
            Expanded(child: Text(label, style: const TextStyle(color: _kTextSecondary, fontSize: 13))),
          ],
        ),
      ),
    );
  }

  Widget _buildJoinButton() {
    final bool canSubmit = _agreeRules && _agreeCancel && _agreeTerms && _nameCtrl.text.isNotEmpty;

    return GestureDetector(
      onTap: canSubmit ? () async {
        final newApp = JoinedGroup()
          ..groupFirestoreId = widget.group.firestoreId ?? ''
          ..name = _nameCtrl.text
          ..age = _ageCtrl.text
          ..phone = _phoneCtrl.text
          ..emergencyContact = _emergencyCtrl.text
          ..roomType = _roomType
          ..diet = _diet
          ..fitness = _fitness;

        await ref.read(joinedGroupRepositoryProvider).joinGroup(newApp);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Request sent successfully!')));
          Navigator.pop(context);
        }
      } : null,
      child: Container(
        height: 56,
        width: double.infinity,
        decoration: canSubmit
            ? _neuGradientBtnDeco
            : _neumorphicDeco(radius: 16).copyWith(color: _kBackground.withOpacity(0.5)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.groups, color: canSubmit ? Colors.white : _kTextSecondary.withOpacity(0.3), size: 20),
            const SizedBox(width: 10),
            Text('Join Group', style: TextStyle(color: canSubmit ? Colors.white : _kTextSecondary.withOpacity(0.3), fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

class _NeumorphicTextField extends StatefulWidget {
  final TextEditingController controller;
  final IconData icon;
  final String hint;
  final IconData? suffixIcon;
  final int maxLines;
  final TextInputType keyboardType;
  final bool showCounter;

  const _NeumorphicTextField({
    required this.controller,
    required this.icon,
    required this.hint,
    this.suffixIcon,
    this.maxLines = 1,
    this.keyboardType = TextInputType.text,
    this.showCounter = false,
  });

  @override
  State<_NeumorphicTextField> createState() => _NeumorphicTextFieldState();
}

class _NeumorphicTextFieldState extends State<_NeumorphicTextField> {
  @override
  void initState() {
    super.initState();
    if (widget.showCounter) {
      widget.controller.addListener(() => setState(() {}));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: _neumorphicInsetDeco(radius: 12),
      child: Stack(
        children: [
          TextField(
            controller: widget.controller,
            style: const TextStyle(color: Colors.white, fontSize: 14),
            maxLines: widget.maxLines,
            keyboardType: widget.keyboardType,
            maxLength: widget.showCounter ? 200 : null,
            decoration: InputDecoration(
              prefixIcon: Padding(
                padding: EdgeInsets.symmetric(horizontal: 14, vertical: widget.maxLines > 1 ? 16 : 0),
                child: Icon(widget.icon, color: Colors.white38, size: 18),
              ),
              prefixIconConstraints: const BoxConstraints(minWidth: 46),
              suffixIcon: widget.suffixIcon != null
                  ? Icon(widget.suffixIcon, color: Colors.white38, size: 18)
                  : null,
              hintText: widget.hint,
              hintStyle: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 13),
              border: InputBorder.none,
              counterText: '',
              contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            ),
          ),
          if (widget.showCounter)
            Positioned(
              bottom: 12, right: 16,
              child: Text(
                '${widget.controller.text.length}/200',
                style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 11),
              ),
            ),
        ],
      ),
    );
  }
}