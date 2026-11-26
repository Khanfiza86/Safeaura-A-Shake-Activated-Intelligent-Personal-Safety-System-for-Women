// lib/screens/home/contacts_screen.dart
// Manage emergency contacts — clean reference-style UI

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../services/app_provider.dart';
import '../../models/contact_model.dart';
import '../../widgets/app_widgets.dart';

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: false,

        title: const Text(
          'Emergency Contacts',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),

        actions: [
          IconButton(
            icon: const Icon(
              Icons.add_rounded,
              color: Color(0xFF57489E),
              size: 28,
            ),
            onPressed: () => _showAddContactSheet(context),
          ),

          const SizedBox(width: 8),
        ],
      ),

      body: Consumer<ContactsProvider>(
        builder: (context, provider, _) {
          final contacts = provider.contacts;

          return ListView(
            padding: const EdgeInsets.fromLTRB(
              20,
              8,
              20,
              30,
            ),

            children: [
              // ============================================================
              // CONTACTS LIST
              // ============================================================

              Container(
                width: double.infinity,

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),

                child: Column(
                  children: [
                    // ========================================================
                    // EMPTY STATE
                    // ========================================================

                    if (contacts.isEmpty)
                      const Padding(
                        padding: EdgeInsets.all(40),

                        child: Column(
                          children: [
                            Icon(
                              Icons.people_outline_rounded,
                              size: 45,
                              color: AppColors.textHint,
                            ),

                            SizedBox(height: 12),

                            Text(
                              'No emergency contacts yet',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),

                            SizedBox(height: 5),

                            Text(
                              'Add a contact for emergency alerts.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      )

                    // ========================================================
                    // CONTACT LIST
                    // ========================================================

                    else
                      ...List.generate(
                        contacts.length,
                        (index) {
                          final contact = contacts[index];

                          return Column(
                            children: [
                              _ContactRow(
                                contact: contact,

                                // DELETE AVAILABLE EVEN WITH 1 CONTACT
                                canDelete: true,

                                onEdit: () =>
                                    _showEditContactSheet(
                                  context,
                                  contact,
                                  provider,
                                ),

                                onDelete: () =>
                                    _confirmDelete(
                                  context,
                                  provider,
                                  contact,
                                ),
                              ),

                              if (index != contacts.length - 1)
                                Padding(
                                  padding: const EdgeInsets.only(
                                    left: 82,
                                    right: 18,
                                  ),

                                  child: Divider(
                                    height: 1,
                                    thickness: 0.8,
                                    color: AppColors.border
                                        .withOpacity(0.6),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),

                    // ========================================================
                    // ADD CONTACT BUTTON
                    // ========================================================

                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        18,
                        20,
                        18,
                        14,
                      ),

                      child: SizedBox(
                        width: double.infinity,
                        height: 52,

                        child: ElevatedButton(
                          onPressed: () =>
                              _showAddContactSheet(context),

                          style:
                              ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color(0xFF57489E),

                            foregroundColor:
                                Colors.white,

                            elevation: 0,

                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(
                                12,
                              ),
                            ),
                          ),

                          child: const Text(
                            'Add Contact',

                            style: TextStyle(
                              fontSize: 14,
                              fontWeight:
                                  FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),

                    // ========================================================
                    // IMPORT FROM CONTACTS
                    // ========================================================

                    Padding(
                      padding:
                          const EdgeInsets.only(
                        bottom: 20,
                      ),

                      child: TextButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context)
                              .showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Contact import can be connected here.',
                              ),
                            ),
                          );
                        },

                        icon: const Icon(
                          Icons.contacts_outlined,
                          color:
                              Color(0xFF57489E),
                          size: 20,
                        ),

                        label: const Text(
                          'Import from Contacts',

                          style: TextStyle(
                            color:
                                Color(0xFF57489E),
                            fontSize: 13,
                            fontWeight:
                                FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // =========================================================================
  // ADD CONTACT
  // =========================================================================

  void _showAddContactSheet(
    BuildContext context,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,

      builder: (_) =>
          _AddContactFormSheet(
        onSave: (contact) {
          context
              .read<ContactsProvider>()
              .addContact(contact);

          Navigator.pop(context);
        },
      ),
    );
  }

  // =========================================================================
  // EDIT CONTACT
  // =========================================================================

  void _showEditContactSheet(
    BuildContext context,
    ContactModel contact,
    ContactsProvider provider,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,

      builder: (_) =>
          _ContactFormSheet(
        existingContact: contact,

        onSave: (updated) {
          provider.updateContact(updated);
          Navigator.pop(context);
        },
      ),
    );
  }

  // =========================================================================
  // DELETE CONTACT
  // =========================================================================

  void _confirmDelete(
    BuildContext context,
    ContactsProvider provider,
    ContactModel contact,
  ) {
    showDialog(
      context: context,

      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(
            AppRadius.lg,
          ),
        ),

        title: const Text(
          'Remove Contact?',
          style: TextStyle(
            fontWeight: FontWeight.w700,
          ),
        ),

        content: Text(
          'Remove ${contact.name} from your emergency contacts?',

          style: const TextStyle(
            fontSize: 14,
          ),
        ),

        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pop(context),

            child: const Text(
              'Cancel',

              style: TextStyle(
                color:
                    AppColors.textSecondary,
              ),
            ),
          ),

          TextButton(
            onPressed: () {
              provider.removeContact(
                contact.id,
              );

              Navigator.pop(context);
            },

            child: const Text(
              'Remove',

              style: TextStyle(
                color:
                    AppColors.emergency,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// CONTACT ROW
// =============================================================================

class _ContactRow
    extends StatelessWidget {
  final ContactModel contact;
  final bool canDelete;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _ContactRow({
    required this.contact,
    required this.canDelete,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        18,
        14,
        18,
      ),

      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.center,

        children: [
          // ================================================================
          // AVATAR
          // ================================================================

          AppAvatar(
            initials: contact.initials,
            color: contact.avatarColor,
            size: 50,
          ),

          const SizedBox(width: 14),

          // ================================================================
          // CONTACT DETAILS
          // ================================================================

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [
                Text(
                  contact.name,

                  maxLines: 1,
                  overflow:
                      TextOverflow.ellipsis,

                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight:
                        FontWeight.w700,
                    color:
                        AppColors.textPrimary,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  contact.relationship,

                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight:
                        FontWeight.w500,
                    color:
                        AppColors.textSecondary,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  contact.phone,

                  style: const TextStyle(
                    fontSize: 12,
                    color:
                        AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 6),

          // ================================================================
          // EDIT + DELETE
          // ================================================================

          Row(
            mainAxisSize:
                MainAxisSize.min,

            children: [
              // EDIT
              IconButton(
                onPressed: onEdit,

                padding:
                    const EdgeInsets.all(6),

                constraints:
                    const BoxConstraints(
                  minWidth: 36,
                  minHeight: 36,
                ),

                icon: const Icon(
                  Icons.edit_outlined,
                  size: 19,
                  color:
                      Color(0xFF57489E),
                ),
              ),

              // DELETE
              if (canDelete)
                IconButton(
                  onPressed: onDelete,

                  padding:
                      const EdgeInsets.all(6),

                  constraints:
                      const BoxConstraints(
                    minWidth: 36,
                    minHeight: 36,
                  ),

                  icon: const Icon(
                    Icons
                        .delete_outline_rounded,
                    size: 19,
                    color:
                        AppColors.emergency,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// NEW ADD CONTACT FORM
// =============================================================================

class _AddContactFormSheet
    extends StatefulWidget {
  final void Function(
    ContactModel,
  ) onSave;

  const _AddContactFormSheet({
    required this.onSave,
  });

  @override
  State<_AddContactFormSheet>
      createState() =>
          _AddContactFormSheetState();
}

class _AddContactFormSheetState
    extends State<_AddContactFormSheet> {
  final _formKey =
      GlobalKey<FormState>();

  late TextEditingController
      _nameCtrl;

  late TextEditingController
      _phoneCtrl;

  String _relationship =
      'Family';

  Color _selectedColor =
      const Color(0xFF7C5CFF);

  final _colors = [
    const Color(0xFF7C5CFF),
    const Color(0xFFFF6B9A),
    const Color(0xFF19B887),
    const Color(0xFFFF9900),
    const Color(0xFF4285F4),
    const Color(0xFFFF3D5A),
  ];

  final _relationships = [
    'Family',
    'Mother',
    'Father',
    'Sister',
    'Brother',
    'Spouse',
    'Friend',
    'Best Friend',
    'Colleague',
    'Other',
  ];

  @override
  void initState() {
    super.initState();

    _nameCtrl =
        TextEditingController();

    _phoneCtrl =
        TextEditingController();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();

    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!
        .validate()) {
      return;
    }

    final contact =
        ContactModel(
      id:
          'c${DateTime.now().millisecondsSinceEpoch}',

      name:
          _nameCtrl.text.trim(),

      phone:
          _phoneCtrl.text.trim(),

      relationship:
          _relationship,

      avatarColor:
          _selectedColor,
    );

    widget.onSave(contact);
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      decoration:
          const BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),

      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 20,

        bottom:
            MediaQuery.of(context)
                    .viewInsets
                    .bottom +
                20,
      ),

      child: Form(
        key: _formKey,

        child:
            SingleChildScrollView(
          child: Column(
            mainAxisSize:
                MainAxisSize.min,

            crossAxisAlignment:
                CrossAxisAlignment
                    .start,

            children: [
              // Handle
              Center(
                child: Container(
                  width: 34,
                  height: 4,

                  decoration:
                      BoxDecoration(
                    color:
                        const Color(
                      0xFFE8E4F2,
                    ),

                    borderRadius:
                        BorderRadius
                            .circular(
                      10,
                    ),
                  ),
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              // Title
              const Text(
                'Add Contact',

                style: TextStyle(
                  fontSize: 18,
                  fontWeight:
                      FontWeight.w700,
                  color:
                      Color(0xFF242238),
                ),
              ),

              const SizedBox(
                height: 18,
              ),

              // Avatar Color
              const Text(
                'Avatar Color',

                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight:
                      FontWeight.w500,
                  color:
                      Color(0xFF77748A),
                ),
              ),

              const SizedBox(
                height: 8,
              ),

              Row(
                children:
                    _colors.map(
                  (color) {
                    final selected =
                        color.value ==
                            _selectedColor
                                .value;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedColor =
                              color;
                        });
                      },

                      child: Container(
                        width: 28,
                        height: 28,

                        margin:
                            const EdgeInsets
                                .only(
                          right: 10,
                        ),

                        decoration:
                            BoxDecoration(
                          color: color,
                          shape:
                              BoxShape
                                  .circle,

                          border:
                              Border.all(
                            color: selected
                                ? const Color(
                                    0xFF242238,
                                  )
                                : Colors
                                    .transparent,

                            width: 2,
                          ),
                        ),

                        child: selected
                            ? const Icon(
                                Icons.check,
                                color:
                                    Colors.white,
                                size: 15,
                              )
                            : null,
                      ),
                    );
                  },
                ).toList(),
              ),

              const SizedBox(
                height: 16,
              ),

              // Full Name
              const Text(
                'Full Name',

                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight:
                      FontWeight.w500,
                  color:
                      Color(0xFF77748A),
                ),
              ),

              const SizedBox(
                height: 6,
              ),

              TextFormField(
                controller:
                    _nameCtrl,

                style:
                    const TextStyle(
                  fontSize: 13,
                  color:
                      Color(0xFF3A3748),
                ),

                decoration:
                    InputDecoration(
                  hintText:
                      'Enter full name',

                  hintStyle:
                      const TextStyle(
                    fontSize: 13,
                    color:
                        Color(0xFFAAA7B8),
                  ),

                  prefixIcon:
                      const Icon(
                    Icons
                        .person_outline_rounded,
                    size: 18,
                    color:
                        Color(0xFFAAA7B8),
                  ),

                  filled: true,
                  fillColor:
                      Colors.white,

                  contentPadding:
                      const EdgeInsets
                          .symmetric(
                    horizontal: 14,
                    vertical: 14,
                  ),

                  border:
                      OutlineInputBorder(
                    borderRadius:
                        BorderRadius
                            .circular(
                      11,
                    ),

                    borderSide:
                        const BorderSide(
                      color:
                          Color(0xFFE2DDF0),
                    ),
                  ),

                  enabledBorder:
                      OutlineInputBorder(
                    borderRadius:
                        BorderRadius
                            .circular(
                      11,
                    ),

                    borderSide:
                        const BorderSide(
                      color:
                          Color(0xFFE2DDF0),
                    ),
                  ),

                  focusedBorder:
                      OutlineInputBorder(
                    borderRadius:
                        BorderRadius
                            .circular(
                      11,
                    ),

                    borderSide:
                        const BorderSide(
                      color:
                          Color(0xFF57489E),
                      width: 1.3,
                    ),
                  ),
                ),

                validator:
                    (value) {
                  if (value == null ||
                      value
                          .trim()
                          .isEmpty) {
                    return 'Enter name';
                  }

                  return null;
                },
              ),

              const SizedBox(
                height: 14,
              ),

              // Phone Number
              const Text(
                'Phone Number',

                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight:
                      FontWeight.w500,
                  color:
                      Color(0xFF77748A),
                ),
              ),

              const SizedBox(
                height: 6,
              ),

              TextFormField(
                controller:
                    _phoneCtrl,

                keyboardType:
                    TextInputType
                        .phone,

                style:
                    const TextStyle(
                  fontSize: 13,
                  color:
                      Color(0xFF3A3748),
                ),

                decoration:
                    InputDecoration(
                  hintText:
                      '+91 XXXXX XXXXX',

                  hintStyle:
                      const TextStyle(
                    fontSize: 13,
                    color:
                        Color(0xFFAAA7B8),
                  ),

                  prefixIcon:
                      const Icon(
                    Icons.phone_rounded,
                    size: 18,
                    color:
                        Color(0xFFAAA7B8),
                  ),

                  filled: true,
                  fillColor:
                      Colors.white,

                  contentPadding:
                      const EdgeInsets
                          .symmetric(
                    horizontal: 14,
                    vertical: 14,
                  ),

                  border:
                      OutlineInputBorder(
                    borderRadius:
                        BorderRadius
                            .circular(
                      11,
                    ),

                    borderSide:
                        const BorderSide(
                      color:
                          Color(0xFFE2DDF0),
                    ),
                  ),

                  enabledBorder:
                      OutlineInputBorder(
                    borderRadius:
                        BorderRadius
                            .circular(
                      11,
                    ),

                    borderSide:
                        const BorderSide(
                      color:
                          Color(0xFFE2DDF0),
                    ),
                  ),

                  focusedBorder:
                      OutlineInputBorder(
                    borderRadius:
                        BorderRadius
                            .circular(
                      11,
                    ),

                    borderSide:
                        const BorderSide(
                      color:
                          Color(0xFF57489E),
                      width: 1.3,
                    ),
                  ),
                ),

                validator:
                    (value) {
                  if (value == null ||
                      value
                          .trim()
                          .isEmpty) {
                    return 'Enter phone number';
                  }

                  if (value
                          .replaceAll(
                            RegExp(
                              r'[^0-9]',
                            ),
                            '',
                          )
                          .length <
                      10) {
                    return 'Enter a valid phone number';
                  }

                  return null;
                },
              ),

              const SizedBox(
                height: 14,
              ),

              // Relationship
              const Text(
                'Relationship',

                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight:
                      FontWeight.w500,
                  color:
                      Color(0xFF77748A),
                ),
              ),

              const SizedBox(
                height: 6,
              ),

              Container(
                height: 46,

                decoration:
                    BoxDecoration(
                  color:
                      Colors.white,

                  borderRadius:
                      BorderRadius
                          .circular(
                    11,
                  ),

                  border:
                      Border.all(
                    color:
                        const Color(
                      0xFFE2DDF0,
                    ),
                  ),
                ),

                padding:
                    const EdgeInsets
                        .symmetric(
                  horizontal: 12,
                ),

                child:
                    DropdownButtonHideUnderline(
                  child:
                      DropdownButton<
                          String>(
                    value:
                        _relationship,

                    isExpanded:
                        true,

                    icon:
                        const Icon(
                      Icons
                          .keyboard_arrow_down_rounded,
                      size: 20,
                      color:
                          Color(0xFFAAA7B8),
                    ),

                    style:
                        const TextStyle(
                      fontSize: 13,
                      color:
                          Color(0xFF3A3748),
                    ),

                    items:
                        _relationships
                            .map(
                      (
                        relationship,
                      ) =>
                          DropdownMenuItem<
                              String>(
                        value:
                            relationship,

                        child:
                            Text(
                          relationship,
                        ),
                      ),
                    ).toList(),

                    onChanged:
                        (value) {
                      if (value !=
                          null) {
                        setState(() {
                          _relationship =
                              value;
                        });
                      }
                    },
                  ),
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              // Add Contact Button
              SizedBox(
                width:
                    double.infinity,

                height: 52,

                child:
                    ElevatedButton(
                  onPressed:
                      _save,

                  style:
                      ElevatedButton
                          .styleFrom(
                    backgroundColor:
                        const Color(
                      0xFF57489E,
                    ),

                    foregroundColor:
                        Colors.white,

                    elevation: 0,

                    shadowColor:
                        Colors.transparent,

                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius
                              .circular(
                        11,
                      ),
                    ),
                  ),

                  child:
                      const Text(
                    'Add Contact',

                    style:
                        TextStyle(
                      fontSize: 13,
                      fontWeight:
                          FontWeight.w700,
                      color:
                          Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(
                height: 4,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// ORIGINAL EDIT CONTACT FORM
// =============================================================================

class _ContactFormSheet
    extends StatefulWidget {
  final ContactModel?
      existingContact;

  final void Function(
    ContactModel,
  ) onSave;

  const _ContactFormSheet({
    this.existingContact,
    required this.onSave,
  });

  @override
  State<_ContactFormSheet>
      createState() =>
          _ContactFormSheetState();
}

class _ContactFormSheetState
    extends State<_ContactFormSheet> {
  final _formKey =
      GlobalKey<FormState>();

  late TextEditingController
      _nameCtrl;

  late TextEditingController
      _phoneCtrl;

  String _relationship =
      'Family';

  Color _selectedColor =
      const Color(0xFF57489E);

  final _relationships = [
    'Mother',
    'Father',
    'Sister',
    'Brother',
    'Spouse',
    'Friend',
    'Best Friend',
    'Colleague',
    'Other',
  ];

  final _colors = [
    AppColors.primary,
    AppColors.secondary,
    AppColors.success,
    AppColors.warning,
    AppColors.info,
    AppColors.emergency,
  ];

  @override
  void initState() {
    super.initState();

    final c =
        widget.existingContact;

    _nameCtrl =
        TextEditingController(
      text: c?.name ?? '',
    );

    _phoneCtrl =
        TextEditingController(
      text: c?.phone ?? '',
    );

    _relationship =
        c?.relationship ??
            'Family';

    _selectedColor =
        c?.avatarColor ??
            const Color(
              0xFF57489E,
            );
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();

    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!
        .validate()) {
      return;
    }

    final contact =
        ContactModel(
      id:
          widget.existingContact
                  ?.id ??
              'c${DateTime.now().millisecondsSinceEpoch}',

      name:
          _nameCtrl.text.trim(),

      phone:
          _phoneCtrl.text.trim(),

      relationship:
          _relationship,

      avatarColor:
          _selectedColor,
    );

    widget.onSave(contact);
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final isEdit =
        widget.existingContact !=
            null;

    return Container(
      decoration:
          const BoxDecoration(
        color:
            AppColors.surface,

        borderRadius:
            BorderRadius.vertical(
          top: Radius.circular(
            AppRadius.xl,
          ),
        ),
      ),

      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,

        bottom:
            MediaQuery.of(context)
                    .viewInsets
                    .bottom +
                24,
      ),

      child: Form(
        key: _formKey,

        child:
            SingleChildScrollView(
          child: Column(
            mainAxisSize:
                MainAxisSize.min,

            crossAxisAlignment:
                CrossAxisAlignment
                    .start,

            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,

                  decoration:
                      BoxDecoration(
                    color:
                        AppColors.border,

                    borderRadius:
                        BorderRadius
                            .circular(
                      2,
                    ),
                  ),
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              Text(
                isEdit
                    ? 'Edit Contact'
                    : 'Add Emergency Contact',

                style:
                    const TextStyle(
                  fontSize: 20,
                  fontWeight:
                      FontWeight.w700,
                  color:
                      AppColors.textPrimary,
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              const Text(
                'Avatar Color',

                style:
                    TextStyle(
                  fontSize: 13,
                  fontWeight:
                      FontWeight.w600,
                  color:
                      AppColors
                          .textSecondary,
                ),
              ),

              const SizedBox(
                height: 8,
              ),

              Row(
                children:
                    _colors.map(
                  (c) {
                    final selected =
                        c.value ==
                            _selectedColor
                                .value;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedColor =
                              c;
                        });
                      },

                      child:
                          AnimatedContainer(
                        duration:
                            const Duration(
                          milliseconds:
                              200,
                        ),

                        margin:
                            const EdgeInsets
                                .only(
                          right: 10,
                        ),

                        width: 34,
                        height: 34,

                        decoration:
                            BoxDecoration(
                          color: c,
                          shape:
                              BoxShape
                                  .circle,

                          border:
                              Border.all(
                            color: selected
                                ? AppColors
                                    .textPrimary
                                : Colors
                                    .transparent,

                            width: 2.5,
                          ),
                        ),

                        child: selected
                            ? const Icon(
                                Icons.check,
                                color:
                                    Colors.white,
                                size: 16,
                              )
                            : null,
                      ),
                    );
                  },
                ).toList(),
              ),

              const SizedBox(
                height: 18,
              ),

              AppTextField(
                label:
                    'Full Name',

                hint:
                    'e.g. Anjali Sharma',

                controller:
                    _nameCtrl,

                prefixIcon:
                    const Icon(
                  Icons
                      .person_outline_rounded,
                  size: 20,
                  color:
                      AppColors.textHint,
                ),

                validator: (v) {
                  if (v == null ||
                      v
                          .trim()
                          .isEmpty) {
                    return 'Enter Name';
                  }

                  return null;
                },
              ),

              const SizedBox(
                height: 16,
              ),

              AppTextField(
                label:
                    'Phone Number',

                hint:
                    '+91 XXXXX XXXXX',

                controller:
                    _phoneCtrl,

                keyboardType:
                    TextInputType.phone,

                prefixIcon:
                    const Icon(
                  Icons.phone_rounded,
                  size: 20,
                  color:
                      AppColors.textHint,
                ),

                validator: (v) {
                  if (v == null ||
                      v
                          .trim()
                          .isEmpty) {
                    return 'Enter Phone Number';
                  }

                  if (v
                          .replaceAll(
                            RegExp(
                              r'[^0-9]',
                            ),
                            '',
                          )
                          .length <
                      10) {
                    return 'Enter a Valid Phone Number';
                  }

                  return null;
                },
              ),

              const SizedBox(
                height: 16,
              ),

              Column(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [
                  const Text(
                    'Relationship',

                    style:
                        TextStyle(
                      fontSize: 13,
                      fontWeight:
                          FontWeight.w600,
                      color:
                          AppColors
                              .textSecondary,
                    ),
                  ),

                  const SizedBox(
                    height: 6,
                  ),

                  Container(
                    decoration:
                        BoxDecoration(
                      color:
                          AppColors
                              .surface,

                      borderRadius:
                          BorderRadius
                              .circular(
                        AppRadius.md,
                      ),

                      border:
                          Border.all(
                        color:
                            AppColors
                                .border,
                      ),
                    ),

                    padding:
                        const EdgeInsets
                            .symmetric(
                      horizontal: 14,
                    ),

                    child:
                        DropdownButtonHideUnderline(
                      child:
                          DropdownButton<
                              String>(
                        value:
                            _relationship,

                        isExpanded:
                            true,

                        icon:
                            const Icon(
                          Icons
                              .keyboard_arrow_down_rounded,
                          color:
                              AppColors
                                  .textHint,
                        ),

                        style:
                            const TextStyle(
                          fontSize: 15,
                          color:
                              AppColors
                                  .textPrimary,
                        ),

                        items:
                            _relationships
                                .map(
                          (r) =>
                              DropdownMenuItem(
                            value: r,
                            child:
                                Text(r),
                          ),
                        ).toList(),

                        onChanged:
                            (v) {
                          if (v !=
                              null) {
                            setState(() {
                              _relationship =
                                  v;
                            });
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(
                height: 24,
              ),

              SizedBox(
                width:
                    double.infinity,

                height: 52,

                child:
                    ElevatedButton(
                  onPressed:
                      _save,

                  style:
                      ElevatedButton
                          .styleFrom(
                    backgroundColor:
                        const Color(
                      0xFF57489E,
                    ),

                    foregroundColor:
                        Colors.white,

                    elevation: 0,

                    shadowColor:
                        Colors.transparent,

                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius
                              .circular(
                        12,
                      ),
                    ),
                  ),

                  child: Text(
                    isEdit
                        ? 'Update Contact'
                        : 'Add Contact',

                    style:
                        const TextStyle(
                      fontSize: 14,
                      fontWeight:
                          FontWeight.w700,
                      color:
                          Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(
                height: 8,
              ),
            ],
          ),
        ),
      ),
    );
  }
}