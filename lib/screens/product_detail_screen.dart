import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product_model.dart';
import '../providers/product_provider.dart';

class ProductDetailScreen extends StatefulWidget {
  final int productId;

  const ProductDetailScreen({super.key, required this.productId});

  @override
  State<ProductDetailScreen> createState() =>
      _ProductDetailScreenState();
}

class _ProductDetailScreenState
    extends State<ProductDetailScreen> {
  bool isEditMode = false;

  late TextEditingController titleCtrl;
  late TextEditingController priceCtrl;
  late TextEditingController descCtrl;

  @override
  void initState() {
    super.initState();
    titleCtrl = TextEditingController();
    priceCtrl = TextEditingController();
    descCtrl = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: FutureBuilder<Product>(
          future: Provider.of<ProductProvider>(
            context,
            listen: false,
          ).fetchProductDetails(widget.productId),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(
                  child: CircularProgressIndicator());
            }

            final product = snapshot.data!;

            return Column(
              children: [
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(30),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment
                                .spaceBetween,
                            children: [
                              _iconButton(
                                Icons.arrow_back,
                                    () => Navigator.pop(context),
                              ),
                              IconButton(
                                icon: const Icon(Icons.edit),
                                onPressed: () {
                                  setState(() {
                                    titleCtrl.text =
                                        product.title;
                                    priceCtrl.text =
                                        product.price.toString();
                                    descCtrl.text =
                                        product.description;
                                    isEditMode = !isEditMode;
                                  });
                                },
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),
                          Row(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Center(
                                  child: Container(
                                    height: 220,
                                    decoration:
                                    const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color:
                                      Color(0xFFF5F5F5),
                                    ),
                                    padding:
                                    const EdgeInsets.all(24),
                                    child: Image.network(
                                      product.thumbnail,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ),
                              Column(
                                children: [
                                  _sideIcon(true),
                                  _sideIcon(false),
                                  _sideIcon(false),
                                ],
                              )
                            ],
                          ),

                          const SizedBox(height: 20),

                          /// PRICE
                          Text(
                            "\$ ${product.price}.99",
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),

                          const SizedBox(height: 12),

                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  product.title,
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight:
                                    FontWeight.w700,
                                  ),
                                ),
                              ),
                              Container(
                                padding:
                                const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.pink.shade100,
                                  borderRadius:
                                  BorderRadius.circular(
                                      10),
                                ),
                                child: const Text(
                                  "Best Seller",
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.pink),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          const Text(
                            "About the item",
                            style: TextStyle(
                                color: Colors.grey),
                          ),

                          const SizedBox(height: 14),

                          Row(
                            children: [
                              Container(
                                padding:
                                const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8),
                                decoration: BoxDecoration(
                                  color:
                                  const Color(0xFFEDEBFF),
                                  borderRadius:
                                  BorderRadius.circular(
                                      20),
                                ),
                                child: const Text(
                                  "Full Specification",
                                  style: TextStyle(
                                      color: Colors.blue),
                                ),
                              ),
                              const SizedBox(width: 16),
                              const Text("Reviews",
                                  style: TextStyle(
                                      color: Colors.grey)),
                            ],
                          ),

                          const SizedBox(height: 16),

                          Text(
                            product.description,
                            style: const TextStyle(
                              fontSize: 14,
                              height: 1.5,
                              color: Colors.grey,
                            ),
                          ),


                          if (isEditMode)
                            _editSection(product),

                          const SizedBox(height: 20),

                          _addressCard(),
                        ],
                      ),
                    ),
                  ),
                ),


                _addToCartBar(),
              ],
            );
          },
        ),
      ),
    );
  }



  Widget _iconButton(IconData icon, VoidCallback onTap) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4F4),
        borderRadius: BorderRadius.circular(12),
      ),
      child: IconButton(icon: Icon(icon), onPressed: onTap),
    );
  }

  Widget _sideIcon(bool active) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      height: 44,
      width: 44,
      decoration: BoxDecoration(
        color: active
            ? const Color(0xFFDFF5EF)
            : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: const Icon(Icons.headphones),
    );
  }

  Widget _editSection(Product product) {
    return Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F7),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Edit Product",
            style:
            TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 14),
          _editField("Title", titleCtrl),
          _editField("Price", priceCtrl,
              keyboardType: TextInputType.number),
          _editField("Description", descCtrl, maxLines: 3),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () =>
                      setState(() => isEditMode = false),
                  child: const Text("Cancel"),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                    const Color(0xFF6A1B9A),
                  ),
                  onPressed: () async {
                    await Provider.of<ProductProvider>(
                      context,
                      listen: false,
                    ).updateProduct(
                      product.id,
                      titleCtrl.text,
                      int.parse(priceCtrl.text),
                      descCtrl.text,
                    );

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content:
                          Text("Product updated successfully")),
                    );

                    setState(() => isEditMode = false);
                  },
                  child: const Text("Save"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _editField(
      String label,
      TextEditingController controller, {
        int maxLines = 1,
        TextInputType keyboardType = TextInputType.text,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _addressCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F7),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: const [
          CircleAvatar(
            backgroundColor: Colors.black,
            child:
            Text("Jam", style: TextStyle(color: Colors.white)),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Aghmashenebeli Ave 75",
                    style:
                    TextStyle(fontWeight: FontWeight.w600)),
                Text("1 Item is in the way",
                    style: TextStyle(
                        fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          Icon(Icons.chevron_right),
        ],
      ),
    );
  }

  Widget _addToCartBar() {
    return Container(
      height: 80,
      decoration: const BoxDecoration(
        color: Color(0xFF6A1B9A),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.shopping_cart, color: Colors.white),
            SizedBox(width: 10),
            Text(
              "ADD TO CART",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
