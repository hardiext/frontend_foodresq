import 'dart:developer' as developer;
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:warungly/core/auth/token_service.dart';

class AddProdukScreen extends StatefulWidget {
  const AddProdukScreen({super.key});

  @override
  State<AddProdukScreen> createState() => _AddProdukScreenState();
}

class _AddProdukScreenState extends State<AddProdukScreen> {
  // Controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _discountController = TextEditingController();
  final TextEditingController _availabilityController = TextEditingController();

  // Image variables
  File? _imageFile;
  final ImagePicker _picker = ImagePicker();
  bool _isPublishing = false;
  double _calculatedSellingPrice = 0.0;
  
  // Dummy image options
  bool _useDummyImage = true;
  String? _selectedDummyImage;
  bool _useLocalDummy = false; // true = local assets, false = internet

  // Form selections
  String? _selectedCategory;
  String _selectedPickup = 'Segera - 2 Jam';
  String _selectedStatus = 'Active';

  // Dropdown options
  final List<String> _categories = ['Makanan Berat', 'Camilan', 'Minuman', 'Roti & Kue'];
  final List<String> _pickupOptions = ['Segera - 2 Jam', '2 - 4 Jam', 'Besok Hari'];
  final List<String> _statusOptions = ['Active', 'Draft/Non-Active'];

  // 🔥 INTERNET DUMMY IMAGES (from Unsplash)
  final List<String> _internetDummyImages = [
    'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400&h=300&fit=crop', // Burger
    'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=400&h=300&fit=crop', // Pizza
    'https://images.unsplash.com/photo-1586190848861-99aa4a171e90?w=400&h=300&fit=crop', // Sushi
    'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=400&h=300&fit=crop', // Salad
    'https://images.unsplash.com/photo-1551024601-bec78aea704b?w=400&h=300&fit=crop', // Drink
    'https://images.unsplash.com/photo-1587668178277-295251f900ce?w=400&h=300&fit=crop', // Cake
    'https://images.unsplash.com/photo-1563805042-7684c019e1cb?w=400&h=300&fit=crop', // Ice Cream
    'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=400&h=300&fit=crop', // Steak
  ];

  // 🔥 LOCAL DUMMY IMAGES (assets/images/dummy/)
  final List<String> _localDummyImages = [
    'assets/images/dummy/burger.jpg',
    'assets/images/dummy/pizza.jpg',
    'assets/images/dummy/sushi.jpg',
    'assets/images/dummy/salad.jpg',
    'assets/images/dummy/drink.jpg',
    'assets/images/dummy/cake.jpg',
    'assets/images/dummy/icecream.jpg',
    'assets/images/dummy/steak.jpg',
  ];

  // Get current dummy list based on source
  List<String> get _currentDummyList => _useLocalDummy ? _localDummyImages : _internetDummyImages;

  @override
  void initState() {
    super.initState();
    _priceController.addListener(_calculatePrice);
    _discountController.addListener(_calculatePrice);
    // Set random dummy image by default
    _selectedDummyImage = _currentDummyList[DateTime.now().millisecondsSinceEpoch % _currentDummyList.length];
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _discountController.dispose();
    _availabilityController.dispose();
    super.dispose();
  }

  void _calculatePrice() {
    double originalPrice = double.tryParse(_priceController.text.replaceAll('.', '')) ?? 0.0;
    double discountPercent = double.tryParse(_discountController.text) ?? 0.0;

    if (discountPercent > 0 && discountPercent <= 100) {
      setState(() {
        _calculatedSellingPrice = originalPrice - (originalPrice * (discountPercent / 100));
      });
    } else {
      setState(() {
        _calculatedSellingPrice = originalPrice;
      });
    }
  }

  Future<void> _selectDateTime() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF5BB76A),
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      if (!mounted) return;
      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (pickedTime != null) {
        final DateTime fullDateTime = DateTime(
          pickedDate.year,
          pickedDate.month,
          pickedDate.day,
          pickedTime.hour,
          pickedTime.minute,
        );

        String formattedDate = 
            "${fullDateTime.year}-${fullDateTime.month.toString().padLeft(2, '0')}-${fullDateTime.day.toString().padLeft(2, '0')} "
            "${fullDateTime.hour.toString().padLeft(2, '0')}:${fullDateTime.minute.toString().padLeft(2, '0')}:00";

        setState(() {
          _availabilityController.text = formattedDate;
        });
      }
    }
  }

  Future<void> _pickImage() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 70,
      );
      if (pickedFile != null) {
        setState(() {
          _imageFile = File(pickedFile.path);
          _useDummyImage = false;
        });
      }
    } catch (e) {
      _showSnackBar('Gagal mengakses galeri: $e', Colors.red);
    }
  }

  void _toggleDummySource() {
    setState(() {
      _useLocalDummy = !_useLocalDummy;
      _selectedDummyImage = _currentDummyList[DateTime.now().millisecondsSinceEpoch % _currentDummyList.length];
    });
  }

  void _selectDummyImage() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          height: 450,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Pilih Gambar Dummy',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      Text(
                        _useLocalDummy ? '📁 Local' : '🌐 Internet',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          _useLocalDummy ? Icons.public : Icons.folder,
                          color: const Color(0xFF5BB76A),
                        ),
                        onPressed: _toggleDummySource,
                        tooltip: 'Toggle dummy source',
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                _useLocalDummy 
                  ? 'Menggunakan gambar dari asset lokal' 
                  : 'Menggunakan gambar dari internet',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: _currentDummyList.length,
                  itemBuilder: (context, index) {
                    final imageUrl = _currentDummyList[index];
                    final isSelected = _selectedDummyImage == imageUrl;
                    
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedDummyImage = imageUrl;
                          _useDummyImage = true;
                          _imageFile = null;
                        });
                        Navigator.pop(context);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isSelected ? const Color(0xFF5BB76A) : Colors.grey.shade300,
                            width: isSelected ? 3 : 1,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: _useLocalDummy
                              ? Image.asset(
                                  imageUrl,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      color: Colors.grey.shade200,
                                      child: const Icon(Icons.image_not_supported),
                                    );
                                  },
                                )
                              : Image.network(
                                  imageUrl,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      color: Colors.grey.shade200,
                                      child: const Icon(Icons.image_not_supported),
                                    );
                                  },
                                ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _publishProduk() async {
    if (_nameController.text.isEmpty) {
      _showSnackBar('Nama produk tidak boleh kosong!', Colors.red);
      return;
    }
    if (_priceController.text.isEmpty) {
      _showSnackBar('Harga produk mohon diisi!', Colors.red);
      return;
    }
    if (_availabilityController.text.isEmpty) {
      _showSnackBar('Waktu kedaluwarsa mohon diisi!', Colors.red);
      return;
    }

    setState(() {
      _isPublishing = true;
    });

    try {
      String? token = await TokenService.getToken();
      
      if (token == null) {
        _showSnackBar('Token tidak ditemukan. Silakan login ulang.', Colors.red);
        setState(() => _isPublishing = false);
        return;
      }

      final String apiUrl = 'http://192.168.100.80:8080/api/store/products';
      String generatedId = 'PRD-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
      double origPrice = double.tryParse(_priceController.text.replaceAll('.', '')) ?? 0.0;
      double finalPrice = _calculatedSellingPrice > 0 ? _calculatedSellingPrice : origPrice;
      double discPercent = double.tryParse(_discountController.text) ?? 0.0;

      String combinedCondition = 
          'Kategori: ${_selectedCategory ?? "Umum"} | Pengambilan: $_selectedPickup | Status: $_selectedStatus | Diskon: ${discPercent.toStringAsFixed(1)}%';

      // Create multipart request
      var request = http.MultipartRequest('POST', Uri.parse(apiUrl));
      
      // Add headers
      request.headers['Authorization'] = 'Bearer $token';
      
      // Add fields
      request.fields['product_id'] = generatedId;
      request.fields['name'] = _nameController.text;
      request.fields['price'] = finalPrice.toString();
      request.fields['condition_info'] = combinedCondition;
      request.fields['expired_at'] = _availabilityController.text;

      // 🔥 IMAGE HANDLING
      if (_useDummyImage && _selectedDummyImage != null) {
        try {
          if (_useLocalDummy) {
            // Load from local assets
            final ByteData byteData = await rootBundle.load(_selectedDummyImage!);
            final List<int> imageBytes = byteData.buffer.asUint8List();
            
            final tempDir = await Directory.systemTemp.createTemp();
            final tempFile = File('${tempDir.path}/dummy_image.jpg');
            await tempFile.writeAsBytes(imageBytes);
            
            request.files.add(
              await http.MultipartFile.fromPath(
                'image',
                tempFile.path,
                filename: 'dummy_product.jpg',
              ),
            );
            developer.log('✅ Local dummy image added', name: "foodresq.seller");
          } else {
            // Download from internet
            final response = await http.get(Uri.parse(_selectedDummyImage!));
            if (response.statusCode == 200) {
              final tempDir = await Directory.systemTemp.createTemp();
              final tempFile = File('${tempDir.path}/dummy_image.jpg');
              await tempFile.writeAsBytes(response.bodyBytes);
              
              request.files.add(
                await http.MultipartFile.fromPath(
                  'image',
                  tempFile.path,
                  filename: 'dummy_product.jpg',
                ),
              );
              developer.log('✅ Internet dummy image added', name: "foodresq.seller");
            }
          }
        } catch (e) {
          developer.log('Error loading dummy image: $e', name: "foodresq.seller");
        }
      } else if (_imageFile != null) {
        request.files.add(await http.MultipartFile.fromPath(
          'image',
          _imageFile!.path,
        ));
        developer.log('✅ Real image added', name: "foodresq.seller");
      }

      developer.log("📤 Sending to: $apiUrl", name: "foodresq.seller");
      developer.log("📦 Fields: ${request.fields}", name: "foodresq.seller");
      developer.log("📎 Files: ${request.files.length}", name: "foodresq.seller");
      developer.log("🖼️ Using dummy: $_useDummyImage", name: "foodresq.seller");
      developer.log("📁 Dummy source: ${_useLocalDummy ? 'Local' : 'Internet'}", name: "foodresq.seller");

      // Send request
      var streamedResponse = await request.send().timeout(const Duration(seconds: 30));
      var response = await http.Response.fromStream(streamedResponse);

      if (!mounted) return;
      setState(() {
        _isPublishing = false;
      });

      developer.log("📥 Response Status: ${response.statusCode}", name: "foodresq.seller");
      developer.log("📥 Response Body: ${response.body}", name: "foodresq.seller");

      if (response.statusCode == 201 || response.statusCode == 200) {
        _showSnackBar('✅ Produk berhasil dipublikasikan!', const Color(0xFF5BB76A));
        Navigator.pop(context, true);
      } else {
        String errorMessage = response.body;
        try {
          var jsonResponse = Map<String, dynamic>.from({});
          errorMessage = jsonResponse['message'] ?? response.body;
        } catch (_) {}
        
        _showSnackBar('❌ Gagal (${response.statusCode}): $errorMessage', Colors.red);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isPublishing = false;
      });
      developer.log("❌ Error: $e", name: "foodresq.seller");
      _showSnackBar('❌ Error: ${e.toString()}', Colors.red);
    }
  }

  void _showSnackBar(String message, Color backgroundColor) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: backgroundColor,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Tambah Produk Baru', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline, color: Colors.grey),
            onPressed: () {
              _showSnackBar(
                'Upload gambar real atau gunakan dummy image dari local/internet',
                Colors.grey.shade700,
              );
            },
          ),
        ],
      ),
      body: _isPublishing
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF5BB76A))),
                  SizedBox(height: 16),
                  Text("Sedang memproses & mengunggah gambar produk...")
                ],
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image Upload Section
                  Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.grey.shade50,
                        ),
                        child: _imageFile != null
                            ? Column(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.file(_imageFile!, height: 160, width: double.infinity, fit: BoxFit.cover),
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      TextButton.icon(
                                        onPressed: _pickImage,
                                        icon: const Icon(Icons.refresh, color: Color(0xFF5BB76A)),
                                        label: const Text("Ganti Foto", style: TextStyle(color: Color(0xFF5BB76A))),
                                      ),
                                      const SizedBox(width: 8),
                                      TextButton.icon(
                                        onPressed: () {
                                          setState(() {
                                            _imageFile = null;
                                            _useDummyImage = true;
                                            _selectedDummyImage = _currentDummyList[
                                              DateTime.now().millisecondsSinceEpoch % _currentDummyList.length
                                            ];
                                          });
                                        },
                                        icon: const Icon(Icons.close, color: Colors.red),
                                        label: const Text("Hapus", style: TextStyle(color: Colors.red)),
                                      ),
                                    ],
                                  ),
                                ],
                              )
                            : _useDummyImage && _selectedDummyImage != null
                                ? Column(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: _useLocalDummy
                                            ? Image.asset(
                                                _selectedDummyImage!,
                                                height: 160,
                                                width: double.infinity,
                                                fit: BoxFit.cover,
                                                errorBuilder: (context, error, stackTrace) {
                                                  return Container(
                                                    height: 160,
                                                    color: Colors.grey.shade200,
                                                    child: const Icon(Icons.image_not_supported, size: 50),
                                                  );
                                                },
                                              )
                                            : Image.network(
                                                _selectedDummyImage!,
                                                height: 160,
                                                width: double.infinity,
                                                fit: BoxFit.cover,
                                                errorBuilder: (context, error, stackTrace) {
                                                  return Container(
                                                    height: 160,
                                                    color: Colors.grey.shade200,
                                                    child: const Icon(Icons.image_not_supported, size: 50),
                                                  );
                                                },
                                              ),
                                      ),
                                      const SizedBox(height: 8),
                                      // Row(
                                      //   mainAxisAlignment: MainAxisAlignment.center,
                                      //   children: [
                                      //     TextButton.icon(
                                      //       onPressed: _selectDummyImage,
                                      //       icon: const Icon(Icons.refresh, color: Color(0xFF5BB76A)),
                                      //       label: const Text("Ganti Dummy", style: TextStyle(color: Color(0xFF5BB76A))),
                                      //     ),
                                      //     const SizedBox(width: 8),
                                      //     TextButton.icon(
                                      //       onPressed: _pickImage,
                                      //       icon: const Icon(Icons.upload, color: Color(0xFF5BB76A)),
                                      //       label: const Text("Upload Real", style: TextStyle(color: Color(0xFF5BB76A))),
                                      //     ),
                                      //   ],
                                      // ),
                                    ],
                                  )
                                : Column(
                                    children: [
                                      const Icon(Icons.image_outlined, color: Color(0xFF5BB76A), size: 42),
                                      const SizedBox(height: 8),
                                      const Text("Pilih Gambar Produk", style: TextStyle(fontWeight: FontWeight.bold)),
                                      const SizedBox(height: 4),
                                      Text("Upload real atau gunakan dummy", style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
                                      const SizedBox(height: 12),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          OutlinedButton(
                                            onPressed: _pickImage,
                                            style: OutlinedButton.styleFrom(side: BorderSide(color: Colors.grey.shade300)),
                                            child: const Text("Upload Gambar", style: TextStyle(color: Colors.black)),
                                          ),
                                          const SizedBox(width: 8),
                                          OutlinedButton(
                                            onPressed: _selectDummyImage,
                                            style: OutlinedButton.styleFrom(side: BorderSide(color: Colors.grey.shade300)),
                                            child: const Text("Gunakan Dummy", style: TextStyle(color: Colors.black)),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                      ),
                      // Dummy image indicator
                      // if (_useDummyImage && _selectedDummyImage != null)
                      //   Padding(
                      //     padding: const EdgeInsets.only(top: 8.0),
                      //     child: Container(
                      //       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      //       decoration: BoxDecoration(
                      //         color: Colors.orange.shade50,
                      //         borderRadius: BorderRadius.circular(12),
                      //         border: Border.all(color: Colors.orange.shade200),
                      //       ),
                      //       child: Text(
                      //         '📷 Menggunakan gambar dummy (${_useLocalDummy ? "Local" : "Internet"})',
                      //         style: TextStyle(color: Colors.orange.shade700, fontSize: 12),
                      //       ),
                      //     ),
                      //   ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Product Name
                  const Text("Nama Produk", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      hintText: "Contoh: Burger Ngawi Pacitan Super Crispy",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Price & Discount Row
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("Harga Normal (Rp)", style: TextStyle(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 6),
                            TextField(
                              controller: _priceController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hintText: "Masukkan nominal",
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("Diskon (%)", style: TextStyle(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 6),
                            TextField(
                              controller: _discountController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hintText: "Contoh: 10",
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (_calculatedSellingPrice > 0)
                    Text(
                      "Harga Jual Akhir Seller: Rp ${_calculatedSellingPrice.toStringAsFixed(0)}",
                      style: const TextStyle(color: Color(0xFF5BB76A), fontWeight: FontWeight.bold),
                    ),
                  const SizedBox(height: 16),

                  // Category
                  const Text("Kategori Makanan", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    value: _selectedCategory,
                    hint: const Text("Pilih Kategori"),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    items: _categories.map((cat) => DropdownMenuItem(value: cat, child: Text(cat))).toList(),
                    onChanged: (val) => setState(() => _selectedCategory = val),
                  ),
                  const SizedBox(height: 16),

                  // Pickup Method
                  const Text("Metode Pengambilan", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    value: _selectedPickup,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    items: _pickupOptions.map((opt) => DropdownMenuItem(value: opt, child: Text(opt))).toList(),
                    onChanged: (val) => setState(() => _selectedPickup = val!),
                  ),
                  const SizedBox(height: 16),

                  // Expiration Date
                  const Text("Batas Waktu Layak Konsumsi", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _availabilityController,
                    readOnly: true,
                    onTap: _selectDateTime,
                    decoration: InputDecoration(
                      hintText: "Pilih tanggal & waktu",
                      suffixIcon: const Icon(Icons.calendar_today_outlined, size: 20, color: Color(0xFF5BB76A)),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Status
                  const Text("Status Visibilitas Produk", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    value: _selectedStatus,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    items: _statusOptions.map((status) => DropdownMenuItem(value: status, child: Text(status))).toList(),
                    onChanged: (val) => setState(() => _selectedStatus = val!),
                  ),
                  const SizedBox(height: 32),

                  // Publish Button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _publishProduk,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF5BB76A),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text(
                        'Publish Produk Sekarang',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}