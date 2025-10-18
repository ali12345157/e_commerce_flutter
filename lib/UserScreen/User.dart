import 'package:e_commerce_flutter/Animations/Colors.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce_flutter/API/ApiManager.dart';
import 'package:e_commerce_flutter/API/AddressResponse.dart';

class AddAddressScreen extends StatefulWidget {
  static const String id = 'add_address_screen';

  const AddAddressScreen({super.key});

  @override
  State<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _detailsController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();

  bool isLoading = false;

  Future<void> addAddress() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
    });

    try {
      var token = await ApiService.getToken();

      AddressResponse response = await ApiService.addAddress(
        name: _nameController.text.trim(),
        details: _detailsController.text.trim(),
        phone: _phoneController.text.trim(),
        city: _cityController.text.trim(),
        token: token??"",
      );

      if (response.status == "success") {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text((response.results?.toString() ?? "Address added successfully") ),
            backgroundColor: AppColors.primaryColor,
          ),
        );
        _formKey.currentState!.reset();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Failed to add address"),
            backgroundColor: AppColors.primaryColor,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error: $e"),
          backgroundColor: AppColors.primaryColor,
        ),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _detailsController.dispose();
    _phoneController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("Add New Address",style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.primaryColor,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextField(_nameController, "Name", Icons.home),
              const SizedBox(height: 12),
              _buildTextField(_detailsController, "Details", Icons.description),
              const SizedBox(height: 12),
              _buildTextField(
                _phoneController,
                "Phone",
                Icons.phone,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 12),
              _buildTextField(_cityController, "City", Icons.location_city),
              const SizedBox(height: 24),
              isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton.icon(
                icon:  Icon(Icons.add_location_alt,color: Colors.white),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                label: const Text(
                  "Add Address",
                  style: TextStyle(fontSize: 18,color: Colors.white),
                ),
                onPressed: addAddress,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller,
      String label,
      IconData icon, {
        TextInputType keyboardType = TextInputType.text,
      }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return "Please enter $label";
        }
        return null;
      },
    );
  }
}
