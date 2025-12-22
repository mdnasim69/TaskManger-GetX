import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:taskmanager/App/AppColors.dart';
import 'package:taskmanager/View/Screens/SignIn_screen.dart';
import 'package:taskmanager/View/Widgets/BackgroundWidget.dart';
import 'package:taskmanager/View/Widgets/TM_AppBar.dart';

import '../Widgets/AuthButton.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  static String name = "/UpdateProfileScreen";

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  ImagePicker imagePicker = ImagePicker();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  XFile? image;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:TM_AppBar(ShowUpdateProfile:false,),
      body: Body(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 64),
              Text(
                "Update Profile:",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 32),
              Fields(),
              SizedBox(height: 8),
              AuthButton(
                text: 'Update',
                ontap: () {
                  if (_formKey.currentState!.validate()) {}
                },
              ),
              SizedBox(height: 64),
            ],
          ),
        ),
      ),
    );
  }

  Widget Fields() {
    return Column(
      children: [
        GestureDetector(
          onTap:PickImage,
          child: SizedBox(
            height: 50,
            child: Row(
              children: [
                Container(
                  alignment: Alignment.center,
                  width: 100,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      bottomLeft: Radius.circular(8),
                    ),
                  ),
                  child: Text("Photo"),
                ),
                Expanded(
                  child: Container(height: 50,
                    alignment: Alignment.centerLeft,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(8),
                        topRight: Radius.circular(8),
                      ),
                      border: Border.all(
                        color: AppColors.themeColors1,
                        width: 1.5,
                      ),
                    ),
                    child: Text(
                      image == null ? "  No Item Selected" : "   ${image!.name}",
                      style: TextStyle(overflow: TextOverflow.ellipsis),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 8),
        TextFormField(
          controller: _emailController,
          validator: (String? value) {
            if (value!.isEmpty) {
              return 'Enter your email';
            }
            return null;
          },
          decoration: InputDecoration(hintText: 'Email'),
        ),
        SizedBox(height: 8),
        TextFormField(
          controller: _firstNameController,
          validator: (String? value) {
            if (value!.isEmpty) {
              return 'Enter your first name';
            }
            return null;
          },
          decoration: InputDecoration(hintText: 'First Name'),
        ),
        SizedBox(height: 8),
        TextFormField(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          controller: _lastNameController,
          validator: (String? value) {
            if (value!.isEmpty) {
              return 'Enter your last name';
            }
            return null;
          },
          decoration: InputDecoration(hintText: 'Last Name'),
        ),
        SizedBox(height: 8),
        TextFormField(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          controller: _mobileController,
          validator: (String? value) {
            if (value!.isEmpty) {
              return 'Enter your mobile number';
            }
            return null;
          },
          decoration: InputDecoration(hintText: 'Mobile'),
        ),
        SizedBox(height: 8),
        TextFormField(
          controller: _passwordController,
          validator: (String? value) {
            if (value!.isEmpty) {
              return 'Enter your password';
            }
            if (value.length < 6) {
              return 'your password must be at lest 6 character';
            }
            return null;
          },
          decoration: InputDecoration(hintText: 'Password'),
        ),
      ],
    );
  }

  Widget Body({required Widget child}) {
    return SvgBackground(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          alignment: Alignment.center,
          child: SingleChildScrollView(child: child),
        ),
      ),
    );
  }

  void PickImage() async {
    XFile? pickedImage = await imagePicker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedImage != null) {
      image = pickedImage;
      setState(() {});
    }
  }

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _mobileController.dispose();
    _passwordController.dispose();
    _emailController.dispose();
  }
}
