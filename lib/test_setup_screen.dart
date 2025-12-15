import 'package:flutter/material.dart';
import 'package:ucis_app/constants/app_colors.dart';
import 'package:ucis_app/question_screen.dart';

class TestSetupScreen extends StatefulWidget {
  @override
  _TestSetupScreenState createState() => _TestSetupScreenState();
}

class _TestSetupScreenState extends State<TestSetupScreen> {
  String testType = 'video';
  String answerType = 'audio';
  String questionCount = '10';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: AppBar(
      //   title: Text('Test Setup'),
      //   backgroundColor: AppColors.primary,
      //   foregroundColor: AppColors.textLight,
      //   elevation: 0,
      // ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.0),
          child: Column(
            children: [_buildHeader(), SizedBox(height: 24), _buildSetupForm()],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Text(
          'Test Setup',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryDark,
          ),
        ),
        SizedBox(height: 16),
        Text(
          'Customize your practice test for the best experience',
          style: TextStyle(
            fontSize: 16,
            color: AppColors.textDark,
            height: 1.5,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildSetupForm() {
    return Column(
      children: [
        _buildDropdownField(
          label: 'Test Format',
          value: testType,
          items: [
            DropdownMenuItem(
              value: 'video',
              child: Text('Video-based Questions'),
            ),
            DropdownMenuItem(
              value: 'mcq',
              child: Text('Multiple Choice (MCQ)'),
            ),
            DropdownMenuItem(
              value: 'written',
              child: Text('Written Questions'),
            ),
          ],
          onChanged: (value) => setState(() => testType = value!),
        ),
        SizedBox(height: 24),
        _buildDropdownField(
          label: 'Answer Format',
          value: answerType,
          items: [
            DropdownMenuItem(value: 'audio', child: Text('Voice Response')),

            DropdownMenuItem(value: 'text', child: Text('Type Your Answer')),
          ],
          onChanged: (value) => setState(() => answerType = value!),
        ),
        SizedBox(height: 24),
        _buildDropdownField(
          label: 'Number of Questions',
          value: questionCount,
          items: [
            DropdownMenuItem(value: '10', child: Text('10 Questions')),
            DropdownMenuItem(value: '20', child: Text('20 Questions')),
            DropdownMenuItem(value: '50', child: Text('50 Questions')),
            DropdownMenuItem(
              value: '100',
              child: Text('Full Test (100 Questions)'),
            ),
          ],
          onChanged: (value) => setState(() => questionCount = value!),
        ),
        SizedBox(height: 32),
        _buildStartTestButton(),
        SizedBox(height: 12),
        _buildAdvancedSettingsButton(),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String value,
    required List<DropdownMenuItem<String>> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryDark,
          ),
        ),
        SizedBox(height: 8),
        Material(
          elevation: 2,
          borderRadius: BorderRadius.circular(12),
          color: Colors.white, // 👈 White background
          child: DropdownButtonFormField<String>(
            value: value,
            items: items,
            onChanged: onChanged,
            icon: Icon(Icons.arrow_drop_down, color: Colors.black),
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.accent, width: 2),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              fillColor: Colors.white,
              filled: true,
            ),
            dropdownColor: Colors.white,
            style: TextStyle(color: Colors.black),
          ),
        ),
      ],
    );
  }

  Widget _buildStartTestButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => QuestionScreen()));
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.textLight,
          padding: EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 4,
        ),
        child: Text(
          'Start Practice Test',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Widget _buildAdvancedSettingsButton() {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: BorderSide(color: AppColors.primary),
          padding: EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          'Advanced Settings',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
