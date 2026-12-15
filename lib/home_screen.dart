
import 'dart:developer';

import 'package:cv_generator_app/cv_model.dart';
import 'package:material_ui/material_ui.dart';
import 'cv_preview_screen.dart';
class ExperienceControllers {
  final jobTitleController = TextEditingController();
  final companyController = TextEditingController();
  void dispose() {
    jobTitleController.dispose();
    companyController.dispose();
  }
}
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  final formKey = GlobalKey<FormState>();
  final summaryController = TextEditingController();
  final nameController = TextEditingController();
  final skillsController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final locationController = TextEditingController();
  final languageController = TextEditingController();
  final certificateController = TextEditingController();
  final organizationController = TextEditingController();
  final linkedInController = TextEditingController();
  final gitHubController = TextEditingController();
  final portfolioController = TextEditingController();
  List<ExperienceControllers> experiences = [ExperienceControllers()];
  String? selectedLevel;
  String? selectedCategory;
  final List<String> proficiencyLevels = ['Beginner', 'Intermediate', 'Advanced', 'Native'];
  final List<String> categories = ['Tech', 'Design', 'Marketing', 'Finance'];
  void addExperience() {
    setState(() {
      experiences.add(ExperienceControllers());
    });
  }
  void removeExperience(int index) {
    setState(() {
      experiences[index].dispose();
      experiences.removeAt(index);
    });
  }
  String? validateSummary(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Summary is required';
    }
    if (value.trim().length < 20) {
      return 'At least 20 characters required';
    }
    return null;
  }
  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Full name is required';
    }
    if (value.trim().length < 3) {
      return 'At least 3 characters required';
    }
    if (!RegExp(r"^[a-zA-Z\u0600-\u06FF\s'-]+$").hasMatch(value.trim())) {
      return 'Enter a valid name';
    }
    return null;
  }
  String? validateSkills(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Skills are required';
    }
    if (value.trim().length < 3) {
      return 'At least 3 characters required';
    }
    return null;
  }
  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }
    final regex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if (!regex.hasMatch(value.trim())) {
      return 'Enter a valid email';
    }
    return null;
  }
  String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone is required';
    }
    final phone = value.replaceAll(RegExp(r'[\s()+-]'), '');
    if (!RegExp(r'^\d+$').hasMatch(phone)) {
      return 'Numbers only';
    }
    if (phone.length < 10 || phone.length > 15) {
      return 'Enter 10-15 digits';
    }
    return null;
  }
  String? validateLocation(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Location is required';
    }
    if (value.trim().length < 3) {
      return 'At least 3 characters required';
    }
    return null;
  }
  String? validateLanguage(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Language is required';
    }
    return null;
  }
  String? validateJobTitle(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Job title is required';
    }
    return null;
  }
  String? validateCompany(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Company is required';
    }
    return null;
  }
  String? validateCertificate(String? value) {
    if (value != null && value.trim().isNotEmpty && organizationController.text.trim().isEmpty) {
      return 'Enter the organization';
    }
    return null;
  }
  String? validateOrganization(String? value) {
    if (value != null && value.trim().isNotEmpty && certificateController.text.trim().isEmpty) {
      return 'Enter the certificate name';
    }
    return null;
  }
  String? validateUrl(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }
    final uri = Uri.tryParse(value.trim());
    if (uri == null || !uri.hasAuthority || !(uri.scheme == 'https' || uri.scheme == 'http') || !uri.host.contains('.')) {
      return 'Enter a valid URL';
    }
    return null;
  }
  void submitCV() {
    if (!formKey.currentState!.validate()) {
      return;
    }
    if (selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select a category')));
      return;
    }
    if (selectedLevel == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select proficiency level')));
      return;
    }
    final cvData = CVModel(
      summary: summaryController.text.trim(),
      fullName: nameController.text.trim(),
      skills: skillsController.text.trim(),
      category: selectedCategory!,
      email: emailController.text.trim(),
      phone: phoneController.text.trim(),
      location: locationController.text.trim(),
      languageName: languageController.text.trim(),
      proficiencyLevel: selectedLevel!,
      experiences: experiences.map((experience) {
        return WorkExperience(
          jobTitle: experience.jobTitleController.text.trim(),
          companyName: experience.companyController.text.trim(),
        );
      }).toList(),
      certificateName: certificateController.text.trim(),
      issuingOrganization: organizationController.text.trim(),
      linkedIn: linkedInController.text.trim(),
      gitHub: gitHubController.text.trim(),
      portfolio: portfolioController.text.trim(),
    );
    log('Summary: ${cvData.summary}');
    log('Full Name: ${cvData.fullName}');
    log('Skills: ${cvData.skills}');
    log('Category: ${cvData.category}');
    log('Email: ${cvData.email}');
    log('Phone: ${cvData.phone}');
    log('Location: ${cvData.location}');
    log('Language: ${cvData.languageName}');
    log('Level: ${cvData.proficiencyLevel}');
    log('Certificate: ${cvData.certificateName}');
    log('Organization: ${cvData.issuingOrganization}');
    log('LinkedIn: ${cvData.linkedIn}');
    log('GitHub: ${cvData.gitHub}');
    log('Portfolio: ${cvData.portfolio}');
    Navigator.push(context, MaterialPageRoute(builder: (context) => CVPreviewScreen(cv: cvData)));
  }
  @override
  void dispose() {
    summaryController.dispose();
    nameController.dispose();
    skillsController.dispose();
    emailController.dispose();
    phoneController.dispose();
    locationController.dispose();
    languageController.dispose();
    certificateController.dispose();
    organizationController.dispose();
    linkedInController.dispose();
    gitHubController.dispose();
    portfolioController.dispose();
    for (var experience in experiences) {
      experience.dispose();
    }
    super.dispose();
  }
  Widget buildTextField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required IconData icon,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: Colors.blue, size: 21),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Colors.grey)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Colors.teal, width: 2)),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Colors.red)),
        focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Colors.red, width: 2)),
      ),
    );
  }
  Widget sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Text(title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Colors.blue)),
      ),
    );
  }
  Widget buildLevelDropdown() {
    return DropdownButtonFormField<String>(
      initialValue: selectedLevel,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: 'Level',
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      ),
      items: proficiencyLevels.map((level) {
        return DropdownMenuItem(value: level, child: Text(level, overflow: TextOverflow.ellipsis));
      }).toList(),
      onChanged: (value) {
        setState(() {
          selectedLevel = value;
        });
      },
      validator: (value) {
        if (value == null) {
          return 'Select level';
        }
        return null;
      },
    );
  }
  Widget buildExperienceField(int index) {
    final experience = experiences[index];
    return Padding(
      key: ObjectKey(experience),
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: buildTextField(
              label: 'Job Title',
              hint: 'Developer',
              controller: experience.jobTitleController,
              icon: Icons.work,
              validator: validateJobTitle,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: buildTextField(
              label: 'Company Name',
              hint: 'Company',
              controller: experience.companyController,
              icon: Icons.business,
              validator: validateCompany,
            ),
          ),
          if (experiences.length > 1)
            IconButton(
              onPressed: () => removeExperience(index),
              icon: const Icon(Icons.delete, color: Colors.red),
            ),
        ],
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Create Your CV', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              sectionTitle('Personal Information'),
              buildTextField(label: 'Summary', hint: 'Enter a Summary About Yourself', controller: summaryController, icon: Icons.description, validator: validateSummary, maxLines: 3),
              const SizedBox(height: 10),
              buildTextField(label: 'Full Name', hint: 'Enter Your Full Name', controller: nameController, icon: Icons.person, validator: validateName),
              const SizedBox(height: 10),
              buildTextField(label: 'Skills', hint: 'Enter Your Professional Skills', controller: skillsController, icon: Icons.shopping_bag, validator: validateSkills),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.grey)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: categories.map((category) {
                    final isSelected = selectedCategory == category;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedCategory = category;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                        decoration: BoxDecoration(
                          border: Border.all(color: isSelected ? Colors.blue : Colors.grey),
                          borderRadius: BorderRadius.circular(14),
                          color: isSelected ? Colors.blue : Colors.grey.withOpacity(0.2),
                        ),
                        child: Text(category, style: TextStyle(color: isSelected ? Colors.white : Colors.black)),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 10),
              buildTextField(label: 'Email', hint: 'Enter Your Email', controller: emailController, icon: Icons.email, validator: validateEmail, keyboardType: TextInputType.emailAddress),
              const SizedBox(height: 10),
              buildTextField(label: 'Phone', hint: 'Enter Your Phone Number', controller: phoneController, icon: Icons.phone, validator: validatePhone, keyboardType: TextInputType.phone),
              const SizedBox(height: 10),
              buildTextField(label: 'Location', hint: 'Enter Your Location', controller: locationController, icon: Icons.location_on, validator: validateLocation),
              sectionTitle('Languages'),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: buildTextField(label: 'Language Name', hint: 'English', controller: languageController, icon: Icons.language, validator: validateLanguage)),
                  const SizedBox(width: 10),
                  Expanded(child: buildLevelDropdown()),
                ],
              ),
              sectionTitle('Work Experience'),
              ...List.generate(experiences.length, (index) => buildExperienceField(index)),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: addExperience,
                  icon: const Icon(Icons.add),
                  label: const Text('Add Experience'),
                ),
              ),
              sectionTitle('Certifications'),
              buildTextField(label: 'Certificate Name', hint: 'Enter Certificate Name', controller: certificateController, icon: Icons.workspace_premium, validator: validateCertificate),
              const SizedBox(height: 10),
              buildTextField(label: 'Issuing Organization', hint: 'Enter Organization Name', controller: organizationController, icon: Icons.school, validator: validateOrganization),
              sectionTitle('Social Links'),
              buildTextField(label: 'LinkedIn', hint: 'https://linkedin.com/in/username', controller: linkedInController, icon: Icons.link, validator: validateUrl, keyboardType: TextInputType.url),
              const SizedBox(height: 10),
              buildTextField(label: 'GitHub', hint: 'https://github.com/username', controller: gitHubController, icon: Icons.code, validator: validateUrl, keyboardType: TextInputType.url),
              const SizedBox(height: 10),
              buildTextField(label: 'Portfolio', hint: 'https://yourportfolio.com', controller: portfolioController, icon: Icons.web, validator: validateUrl, keyboardType: TextInputType.url),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: submitCV,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  child: const Text('Create CV', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}
