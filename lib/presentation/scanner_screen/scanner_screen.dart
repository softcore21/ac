import 'dart:math';

import 'package:ac/core/utils/app_export.dart';

class QRScanPage extends StatefulWidget {
  const QRScanPage({super.key});

  @override
  State<QRScanPage> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<QRScanPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _lineController;

  final MobileScannerController _scannerController = MobileScannerController(
    torchEnabled: false,
  );

  bool _isProcessing = false;
  bool _flashOn = false;
  Customer? customer;

  @override
  void initState() {
    super.initState();

    _loadCustomer();
    _lineController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  void _loadCustomer() {
    final data = Customer.fromJson(AppPreferences.instance.loginData);
    setState(() {
      customer = data;
    });
  }

  @override
  void dispose() {
    _lineController.dispose();
    _scannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<BarcodeViewModel>();
    final size = MediaQuery.of(context).size;
    final scanSize = min(size.width * 0.75, 280).toDouble();

    return Scaffold(
      body: Stack(
        children: [
          /// CAMERA
          MobileScanner(
            controller: _scannerController,
            fit: BoxFit.cover,
            onDetect: _onBarcodeDetected,
          ),

          /// DARK OVERLAY
          _overlay(scanSize),

          /// SCAN FRAME
          Center(
            child: SizedBox(
              width: scanSize,
              height: scanSize,
              child: Stack(children: [_scanCorners(), _animatedLine(scanSize)]),
            ),
          ),

          /// LOADER
          if (vm.barcodeLoading)
            Container(
              color: Colors.black.withOpacity(0.6),
              child: const Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            ),

          /// FLASH BUTTON
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Center(
              child: IconButton(
                iconSize: 32,
                color: Colors.white,
                icon: Icon(_flashOn ? Icons.flash_on : Icons.flash_off),
                onPressed: () {
                  setState(() => _flashOn = !_flashOn);
                  _scannerController.toggleTorch();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ================================
  /// 🔥 QR DETECTED
  /// ================================
  void _onBarcodeDetected(BarcodeCapture capture) async {
    if (_isProcessing) return;

    final value = capture.barcodes.first.rawValue;
    if (value == null) return;

    int length = value.length;

    if(!value.startsWith('-',length-4)) {
      print('invalid barcode');
      return;
    }

    _isProcessing = true;

    final vm = context.read<BarcodeViewModel>();

    await vm.getScannedCodeData(
      value: value,
      supplierCode: customer?.customerCode ?? '',
    );

    if (!mounted) return;

    if (vm.error) {
      _isProcessing = false;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to fetch barcode data")),
      );
      return;
    }

    /// ✅ SUCCESS

    /*    _scannerController.stop();*/

    /// OR navigate:
    AppNavigator.push(AppRoutes.quantityScreen, arguments: vm.designs);
  }

  /// OVERLAY
  Widget _overlay(double scanSize) {
    return Stack(
      children: [

        Center(
          child: Container(
            width: scanSize,
            height: scanSize,
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ],
    );
  }

  /// ANIMATED LINE
  Widget _animatedLine(double scanSize) {
    return AnimatedBuilder(
      animation: _lineController,
      builder: (_, __) {
        return Positioned(
          top: _lineController.value * (scanSize - 2),
          left: 0,
          right: 0,
          child: Container(
            height: 2,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  Colors.greenAccent,
                  Colors.transparent,
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  /// CORNERS
  Widget _scanCorners() {
    return Stack(
      children: [
        _corner(top: 0, left: 0),
        _corner(top: 0, right: 0, rotate: 90),
        _corner(bottom: 0, left: 0, rotate: -90),
        _corner(bottom: 0, right: 0, rotate: 180),
      ],
    );
  }

  Widget _corner({
    double? top,
    double? left,
    double? right,
    double? bottom,
    double rotate = 0,
  }) {
    return Positioned(
      top: top,
      left: left,
      right: right,
      bottom: bottom,
      child: Transform.rotate(
        angle: rotate * pi / 180,
        child: CustomPaint(size: const Size(40, 40), painter: _CornerPainter()),
      ),
    );
  }
}

/// CORNER PAINTER
class _CornerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..moveTo(0, size.height)
      ..lineTo(0, 0)
      ..lineTo(size.width, 0);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
