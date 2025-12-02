import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import 'package:smartify/components/customtextfild.dart';
import 'package:smartify/components/sized_higth.dart';
import 'package:smartify/constants.dart';
import 'package:smartify/cubit/create_store_saller_cubit.dart';
import 'package:smartify/cubit/create_store_saller_state.dart';

class CreateStoreSallerScreen extends StatefulWidget {
  const CreateStoreSallerScreen({super.key});

  @override
  _CreateStoreSallerScreenState createState() =>
      _CreateStoreSallerScreenState();
}

class _CreateStoreSallerScreenState extends State<CreateStoreSallerScreen> {
  final TextEditingController storeNameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  File? storeImage;

  @override
  void dispose() {
    storeNameController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final pickedFile =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        storeImage = File(pickedFile.path);
      });
    }
  }

  void submitStore(BuildContext context) {
    if (storeNameController.text.isEmpty ||
        descriptionController.text.isEmpty ||
        storeImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text("Please fill all fields and select an image")),
      );
      return;
    }

    context.read<StoreCubit>().createStore(
          storeNameController.text,
          descriptionController.text,
          storeImage!,
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => StoreCubit(),
      child: BlocConsumer<StoreCubit, StoreState>(
        listener: (context, state) {
          if (state is StoreSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Store Created Successfully!")),
            );
          } else if (state is StoreErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error)),
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: const Text("Create Store"),
              backgroundColor: Colors.white,
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Customtextfild(
                      label: 'Store Name',
                      validator: (val) =>
                          val.isEmpty ? 'Enter store name' : null,
                      keyboardType: TextInputType.name,
                      obscure: false,
                      controller: storeNameController,
                    ),
                    SizedHeight(sized: 0.02),
                    Customtextfild(
                      label: 'Description',
                      validator: (val) =>
                          val.isEmpty ? 'Enter description' : null,
                      keyboardType: TextInputType.name,
                      obscure: false,
                      controller: descriptionController,
                    ),
                    SizedHeight(sized: 0.02),
                    storeImage == null
                        ? const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              "No image selected",
                              style: TextStyle(fontSize: 15),
                            ),
                          )
                        : Image.file(storeImage!, height: 150),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed: _pickImage,
                      icon: const Icon(Icons.image, color: Colors.white),
                      label: const Text("Pick Store Image"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorblue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            vertical: 15, horizontal: 20),
                      ),
                    ),
                    const SizedBox(height: 20),
                    state is StoreLoadingState
                        ? const Center(child: CircularProgressIndicator())
                        : ElevatedButton(
                            onPressed: () => submitStore(context),
                            child: const Text("Create Store"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: colorblue,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 15, horizontal: 128),
                            ),
                          ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
