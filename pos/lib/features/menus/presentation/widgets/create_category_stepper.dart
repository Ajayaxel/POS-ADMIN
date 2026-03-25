import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pos/features/menus/domain/entities/menu_category_entity.dart';
import 'package:pos/features/menus/domain/usecases/category_params.dart';
import 'package:pos/features/menus/presentation/bloc/menus_bloc.dart';
import 'package:pos/features/menus/presentation/bloc/menus_event.dart';
import 'package:pos/features/menus/presentation/bloc/menus_state.dart';
import 'package:pos/themes/appcolors.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class CreateCategoryStepper extends StatefulWidget {
  final String uniqueId;
  final MenuCategoryEntity? category;
  final VoidCallback onBack;

  const CreateCategoryStepper({
    super.key,
    required this.uniqueId,
    this.category,
    required this.onBack,
  });

  @override
  State<CreateCategoryStepper> createState() => _CreateCategoryStepperState();
}

class _CreateCategoryStepperState extends State<CreateCategoryStepper> {
  int _currentStep = 1;
  final int _totalSteps = 2;

  final _nameController = TextEditingController();
  final _slugController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  int? _selectedParentId;
  bool _isActive = true;
  XFile? _imageFile;

  @override
  void initState() {
    super.initState();
    context.read<MenusBloc>().add(FetchCategoryFormData(widget.uniqueId));

    if (widget.category != null) {
      _nameController.text = widget.category!.name;
      _slugController.text = widget.category!.name.toLowerCase().replaceAll(
        ' ',
        '-',
      ); // Fallback slug
      _isActive = widget.category!.isActive;
      _selectedParentId = widget.category!.parentId;
    }

    _nameController.addListener(() {
      if (widget.category == null) {
        _slugController.text = _nameController.text.toLowerCase().replaceAll(
          ' ',
          '-',
        );
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _slugController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < _totalSteps) {
      setState(() => _currentStep++);
    } else {
      _submit();
    }
  }

  void _previousStep() {
    if (_currentStep > 1) {
      setState(() => _currentStep--);
    } else {
      widget.onBack();
    }
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 70,
      );
      if (image != null) {
        setState(() {
          _imageFile = image;
        });
      }
    } catch (e) {
      debugPrint('Error picking image: $e');
    }
  }

  void _submit() {
    final params = CategoryParams(
      id: widget.category?.id,
      name: _nameController.text,
      slug: _slugController.text,
      isActive: _isActive,
      parentId: _selectedParentId,
      image: _imageFile?.path,
    );

    if (widget.category == null) {
      context.read<MenusBloc>().add(
        CreateCategoryEvent(uniqueId: widget.uniqueId, params: params),
      );
    } else {
      context.read<MenusBloc>().add(
        UpdateCategoryEvent(
          uniqueId: widget.uniqueId,
          categoryId: widget.category!.id,
          params: params,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextButton.icon(
                onPressed: _previousStep,
                icon: const Icon(
                  Icons.arrow_back_ios,
                  size: 16,
                  color: Colors.black87,
                ),
                label: Text(
                  'Back',
                  style: GoogleFonts.lato(
                    color: Colors.black87,
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
                ),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 0),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
              Expanded(child: Center(child: _buildStepperIndicator())),
              const Opacity(
                opacity: 0,
                child: Padding(
                  padding: EdgeInsets.only(left: 32),
                  child: Text('Back', style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 60),
          Expanded(
            child: SingleChildScrollView(
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: _buildCurrentStep(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
          Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [_buildNextButton()],
              ),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildStepperIndicator() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(_totalSteps, (index) {
        int step = index + 1;
        bool isCompleted = _currentStep > step;
        bool isActive = _currentStep == step;

        return Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isActive || isCompleted
                    ? AppColors.redColor
                    : const Color(0xFFE0E0E0),
                boxShadow: isActive
                    ? [
                        BoxShadow(
                          color: AppColors.redColor.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : [],
              ),
              child: Center(
                child: isCompleted
                    ? const Icon(Icons.check, color: Colors.white, size: 20)
                    : Text(
                        '$step',
                        style: GoogleFonts.lato(
                          color: isActive || isCompleted
                              ? Colors.white
                              : const Color(0xFF828282),
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
              ),
            ),
            if (index < _totalSteps - 1)
              Container(
                width: 60,
                height: 2,
                color: isCompleted
                    ? AppColors.redColor
                    : const Color(0xFFE0E0E0),
              ),
          ],
        );
      }),
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 1:
        return _buildStep1();
      case 2:
        return _buildStep2();
      default:
        return _buildStep1();
    }
  }

  Widget _buildStep1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Category Details',
          style: GoogleFonts.lato(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Set the name and basic details for your category.',
          style: GoogleFonts.lato(fontSize: 16, color: const Color(0xFF828282)),
        ),
        const SizedBox(height: 48),
        _buildInputField('Category Name', 'e.g. Desserts', _nameController),
        const SizedBox(height: 24),
        _buildInputField('Slug', 'desserts', _slugController),
        const SizedBox(height: 24),
        _buildParentDropdown(),
        const SizedBox(height: 32),
        Row(
          children: [
            Text(
              'Category Status',
              style: GoogleFonts.lato(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            Switch(
              value: _isActive,
              onChanged: (v) => setState(() => _isActive = v),
              activeColor: AppColors.redColor,
            ),
            Text(
              _isActive ? 'Active' : 'Inactive',
              style: GoogleFonts.lato(
                color: _isActive ? Colors.green : Colors.red,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _buildImageUpload(),
      ],
    );
  }

  Widget _buildStep2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Summary & Review',
          style: GoogleFonts.lato(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Please review the details before saving.',
          style: GoogleFonts.lato(fontSize: 16, color: const Color(0xFF828282)),
        ),
        const SizedBox(height: 48),
        _buildReviewRow('Name', _nameController.text),
        _buildReviewRow('Slug', _slugController.text),
        _buildReviewRow('Status', _isActive ? 'Active' : 'Inactive'),
        if (_imageFile != null) _buildReviewRow('Image', _imageFile!.name),
      ],
    );
  }

  Widget _buildInputField(
    String label,
    String hint,
    TextEditingController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.lato(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: controller,
          style: GoogleFonts.lato(fontSize: 16),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.lato(color: const Color(0xFFBDBDBD)),
            filled: true,
            fillColor: const Color(0xFFF7F8FA),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 18,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(
                color: AppColors.redColor,
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildParentDropdown() {
    return BlocBuilder<MenusBloc, MenusState>(
      builder: (context, state) {
        List<dynamic> categories = [];
        if (state is MenusLoaded && state.categoryFormData != null) {
          categories = state.categoryFormData!.categories;
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Parent Category (Optional)',
              style: GoogleFonts.lato(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F8FA),
                borderRadius: BorderRadius.circular(16),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  isExpanded: true,
                  hint: Text(
                    'None',
                    style: GoogleFonts.lato(color: const Color(0xFFBDBDBD)),
                  ),
                  value: _selectedParentId,
                  items: [
                    const DropdownMenuItem<int>(
                      value: null,
                      child: Text('None'),
                    ),
                    ...categories.map((cat) {
                      return DropdownMenuItem<int>(
                        value: cat.id,
                        child: Text(
                          cat.name,
                          style: GoogleFonts.lato(fontSize: 16),
                        ),
                      );
                    }).toList(),
                  ],
                  onChanged: (v) => setState(() => _selectedParentId = v),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildImageUpload() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Category Image',
          style: GoogleFonts.lato(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: _pickImage,
          child: Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFF7F8FA),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFFE0E0E0),
                style: BorderStyle.solid,
              ),
              image: _imageFile != null
                  ? DecorationImage(
                      image: FileImage(File(_imageFile!.path)),
                      fit: BoxFit.cover,
                    )
                  : null,
            ),
            child: _imageFile == null
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.cloud_upload_outlined,
                        size: 48,
                        color: AppColors.redColor,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Click to upload category image',
                        style: GoogleFonts.lato(
                          color: Colors.grey,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  )
                : Container(
                    padding: const EdgeInsets.all(8),
                    alignment: Alignment.topRight,
                    child: CircleAvatar(
                      backgroundColor: Colors.white.withOpacity(0.8),
                      child: IconButton(
                        icon: const Icon(Icons.close, color: Colors.red),
                        onPressed: () => setState(() => _imageFile = null),
                      ),
                    ),
                  ),
          ),
        ),
      ],
    );
  }

  Widget _buildReviewRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Text(
            label,
            style: GoogleFonts.lato(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: GoogleFonts.lato(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextButton() {
    return ElevatedButton(
      onPressed: _nextStep,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.redColor,
        padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 4,
        shadowColor: AppColors.redColor.withOpacity(0.4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _currentStep == _totalSteps
                ? (widget.category == null
                      ? 'Create Category'
                      : 'Update Category')
                : 'Next',
            style: GoogleFonts.lato(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 12),
          Icon(
            _currentStep == _totalSteps ? Icons.check : Icons.arrow_forward,
            color: Colors.white,
            size: 20,
          ),
        ],
      ),
    );
  }
}
