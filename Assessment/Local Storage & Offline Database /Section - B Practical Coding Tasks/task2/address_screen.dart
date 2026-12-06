import 'package:flutter/material.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {

  // Form Key
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final addressController = TextEditingController();
  final phoneController = TextEditingController();

  // Store submitted data
  String submittedAddress = '';
  String submittedPhone = '';

  // Dispose controllers
  @override
  void dispose() {
    addressController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  // Submit Function
  void submitForm() {
    if (_formKey.currentState!.validate()) {

      setState(() {
        submittedAddress = addressController.text.trim();
        submittedPhone = phoneController.text;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Address submitted successfully!'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Delivery Address'),
        backgroundColor: Colors.orange,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              'Enter Delivery Details',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // Form
            Form(
              key: _formKey,

              child: Column(
                children: [

                  // Address Field
                  TextFormField(
                    controller: addressController,

                    decoration: const InputDecoration(
                      labelText: 'Delivery Address',
                      hintText: 'Enter your full address',
                      prefixIcon: Icon(Icons.location_on),
                      border: OutlineInputBorder(),
                    ),

                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter delivery address';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  // Phone Number Field
                  TextFormField(
                    controller: phoneController,
                    keyboardType: TextInputType.number,
                    maxLength: 10,

                    decoration: const InputDecoration(
                      labelText: 'Phone Number',
                      hintText: 'Enter 10 digit phone number',
                      prefixIcon: Icon(Icons.phone),
                      border: OutlineInputBorder(),
                      counterText: '',
                    ),

                    validator: (value) {
                      if (value == null ||
                          !RegExp(r'^[0-9]{10}$').hasMatch(value)) {
                        return 'Enter a valid 10-digit phone number';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  // Submit Button
                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton(
                      onPressed: submitForm,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(15),
                      ),

                      child: const Text(
                        'Submit Address',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Confirmation Summary
            if (submittedAddress.isNotEmpty)

              Card(
                elevation: 4,
                color: Colors.orange.shade50,

                child: Padding(
                  padding: const EdgeInsets.all(20),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      const Text(
                        'Delivery Confirmation',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Text(
                        'Address: $submittedAddress',
                        style: const TextStyle(fontSize: 16),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        'Phone Number: $submittedPhone',
                        style: const TextStyle(fontSize: 16),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        'Your delivery details have been saved successfully.',
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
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
