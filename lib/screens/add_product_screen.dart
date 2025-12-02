import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import 'package:smartify/components/customtextfild.dart';
import 'package:smartify/constants.dart';
import 'package:smartify/cubit/add_product_saller_cubit.dart';
import 'package:smartify/cubit/add_product_saller_state.dart';

class AddProductSallerScreen extends StatefulWidget {
  @override
  _AddProductSallerScreenState createState() => _AddProductSallerScreenState();
}

class _AddProductSallerScreenState extends State<AddProductSallerScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();
  // final TextEditingController colorController = TextEditingController();
  final TextEditingController sizeController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  File? coverImage;
  List<File> images = [];

  Future<void> pickCoverImage() async {
    final pickedFile =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        coverImage = File(pickedFile.path);
      });
    }
  }

  Future<void> pickMultipleImages() async {
    final pickedFiles = await ImagePicker().pickMultiImage();
    if (pickedFiles.isNotEmpty) {
      setState(() {
        images.addAll(pickedFiles.map((e) => File(e.path)));
      });
    }
  }

  void submitProduct() {
    if (nameController.text.isEmpty ||
        descriptionController.text.isEmpty ||
        categoryController.text.isEmpty ||
        sizeController.text.isEmpty ||
        quantityController.text.isEmpty ||
        priceController.text.isEmpty ||
        coverImage == null ||
        images.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please fill all fields and select images")),
      );
      return;
    }

    print("Product Name: ${nameController.text}");
    print("Description: ${descriptionController.text}");
    print("Category: ${categoryController.text}");
    //   print("Color: ${colorController.text}");
    print("Size: ${sizeController.text}");
    print("Quantity: ${quantityController.text}");
    print("Price: ${priceController.text}");
    print("Cover Image: ${coverImage!.path}");
    print("Images: ${images.map((e) => e.path).toList()}");

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Product Added Successfully!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddProductCubit(),
      child: Scaffold(
        appBar: AppBar(
          title: Text("Add Product"),
          backgroundColor: Colors.white,
        ),
        body: BlocConsumer<AddProductCubit, AddProductState>(
          listener: (context, state) {
            if (state is AddProductError) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(state.message)));
            }
            if (state is AddProductSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Product Added Successfully!")));
            }
          },
          builder: (context, state) {
            //   var cubit = context.read<AddProductCubit>();

            return Scaffold(
              backgroundColor: Colors.white,
              body: Padding(
                padding: EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // TextField(
                      //     controller: _nameController,
                      //     decoration: InputDecoration(labelText: "Product Name")),
                      Customtextfild(
                        label: 'Prdouct Name',
                        validator: (val) => val.isEmpty ? 'Product name' : null,
                        keyboardType: TextInputType.name,
                        obscure: false,
                        controller: nameController,
                      ),
                      // TextField(
                      //     controller: descriptionController,
                      //     decoration: InputDecoration(labelText: "Description"),
                      //     maxLines: 3),
                      Customtextfild(
                        label: 'Description',
                        validator: (val) => val.isEmpty ? 'Description' : null,
                        keyboardType: TextInputType.name,
                        obscure: false,
                        controller: descriptionController,
                      ),
                      // TextField(
                      //     controller: categoryController,
                      //     decoration: InputDecoration(labelText: "Category")),
                      Customtextfild(
                        label: 'Category',
                        validator: (val) => val.isEmpty ? 'Category' : null,
                        keyboardType: TextInputType.name,
                        obscure: false,
                        controller: categoryController,
                      ),
                      // TextField(
                      //     controller: colorController,
                      //     decoration: InputDecoration(labelText: "Color")),
                      // Customtextfild(
                      //   label: 'Color',
                      //   validator: (val) => val.isEmpty ? 'Color' : null,
                      //   keyboardType: TextInputType.none,
                      //   obscure: false,
                      //   controller: colorController,
                      // ),
                      // TextField(
                      //     controller: sizeController,
                      //     decoration: InputDecoration(labelText: "Size")),
                      Customtextfild(
                        label: 'Size',
                        validator: (val) => val.isEmpty ? 'Size' : null,
                        keyboardType: TextInputType.name,
                        obscure: false,
                        controller: sizeController,
                      ),
                      // TextField(
                      //     controller: quantityController,
                      //     decoration: InputDecoration(labelText: "Quantity"),
                      //     keyboardType: TextInputType.number),
                      Customtextfild(
                        label: 'Quantity',
                        validator: (val) => val.isEmpty ? 'Quantity' : null,
                        keyboardType: TextInputType.number,
                        obscure: false,
                        controller: quantityController,
                      ),
                      // TextField(
                      //     controller: priceController,
                      //     decoration: InputDecoration(labelText: "Price"),
                      //     keyboardType: TextInputType.number),
                      Customtextfild(
                        label: 'Price',
                        validator: (val) => val.isEmpty ? 'Price' : null,
                        keyboardType: TextInputType.number,
                        obscure: false,
                        controller: priceController,
                      ),
                      SizedBox(height: 10),
                      coverImage == null
                          ? Text("No cover image selected")
                          : Image.file(coverImage!, height: 150),
                      ElevatedButton.icon(
                        onPressed: pickCoverImage,
                        icon: Icon(
                          Icons.image,
                          color: Colors.white,
                        ),
                        label: Text("Pick Cover Image"),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: colorblue,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(
                                vertical: 15, horizontal: 20)),
                      ),

                      SizedBox(height: 10),
                      Text("Additional Images"),
                      Wrap(
                        children: images
                            .map((image) => Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Image.file(image, height: 80),
                                ))
                            .toList(),
                      ),
                      ElevatedButton.icon(
                        onPressed: pickMultipleImages,
                        icon: Icon(
                          Icons.image,
                          color: Colors.white,
                        ),
                        label: Text("Pick More Images"),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: colorblue,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(
                                vertical: 15, horizontal: 20)),
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: submitProduct,
                        child: Text("Add Product"),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: colorblue,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(
                                vertical: 15, horizontal: 128)),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
