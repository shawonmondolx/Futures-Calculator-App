import 'package:btc_calculator/Core/Api_Services.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:http/http.dart' as http;
import 'dart:async';

class HomeController extends GetxController {
  // =========================
  // EXISTING VARIABLES
  // =========================

  RxBool isloadingPrice = RxBool(false);
  late final WebViewController chartWebController;

  // Margin Mode: Isolated / Cross
  RxString groupOption = RxString('Isolated');

  // Order Type: Market / Limit
  RxString groupOption2 = RxString('Market');

  // List of all trading pairs
  RxList<String> allPairs = [
    "BTC/USDT",
    "ETH/USDT",
    "BNB/USDT",
    "SOL/USDT",
    "XRP/USDT",
    "ADA/USDT",
    "DOGE/USDT",
    "AVAX/USDT",
    "TRX/USDT",
    "DOT/USDT",
    "MATIC/USDT",
    "LTC/USDT",
    "SHIB/USDT",
    "LINK/USDT",
    "BCH/USDT",
    "ATOM/USDT",
    "XLM/USDT",
    "UNI/USDT",
    "NEAR/USDT",
    "ICP/USDT",
    "APT/USDT",
    "ARB/USDT",
    "OP/USDT",
    "SAND/USDT",
    "MANA/USDT",
    "APE/USDT",
    "FTM/USDT",
    "GALA/USDT",
    "OG/USDT",
    "PSG/USDT",
    "BAR/USDT",
    "CITY/USDT",
    "ATM/USDT",
  ].obs;

  RxInt selectedLeverage = 1.obs;
  RxInt selectedIndex = 0.obs;

  var selectedPair = 'BTC/USDT'.obs;
  var filteredPairs = <String>[].obs;

  // Live Market Price
  RxString currentPrice = RxString('');

  // =========================
  // NEW INPUT VARIABLES
  // =========================

  /// Initial Margin (USDT)
  RxDouble initialMargin = 0.0.obs;

  /// Available Margin (USDT) – Cross only
  RxDouble availableMargin = 0.0.obs;

  /// Entry Price (USDT) – Limit only
  RxDouble entryPrice = 0.0.obs;

  /// Exit Price (USDT)
  RxDouble exitPrice = 0.0.obs;

  // =========================
  // OUTPUT VARIABLES (LONG & SHORT)
  // =========================

  /// LONG outputs
  RxDouble longPnl = 0.0.obs;
  RxDouble longRoi = 0.0.obs; // This is a percentage (%)
  RxDouble longLiqPrice = 0.0.obs;
  RxBool isLongNegative = false.obs;

  /// SHORT outputs
  RxDouble shortPnl = 0.0.obs;
  RxDouble shortRoi = 0.0.obs; // This is a percentage (%)
  RxDouble shortLiqPrice = 0.0.obs;
  RxBool isShortNegative = false.obs;

  // =========================
  // CONSTANTS
  // =========================

  /// Maintenance Margin Rate (0.5%)
  static const double maintenanceMarginRate = 0.005;

  Timer? priceTimer;

  // =========================
  // INIT
  // =========================

  @override
  void onInit() {
    super.onInit();
    filteredPairs.value = List.from(allPairs);

    chartWebController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..loadRequest(
        Uri.parse('https://www.tradingview.com/chart/?symbol=NASDAQ:AAPL'),
      );

    startPriceAutoUpdate();
  }

  // =========================
  // FILTER PAIRS
  // =========================

  void filterPairs(String query) {
    if (query.isEmpty) {
      filteredPairs.value = List.from(allPairs);
    } else {
      filteredPairs.value = allPairs
          .where((pair) => pair.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
  }

  // =========================
  // GET LIVE PRICE
  // =========================

  Future<void> getPrice() async {
    isloadingPrice.value = true;
    try {
      final symbol = selectedPair.value.replaceAll('/', '');
      final res = await http.get(Uri.parse('${ApiServices.liveUrl}$symbol'));

      if (res.statusCode == 200) {
        final priceString = res.body.split('"price":"');
        if (priceString.length > 1) {
          final priceValue = priceString[1].split('"');
          if (priceValue.isNotEmpty) {
            final row = double.tryParse(priceValue[0]);
            if (row != null && row > 0) {
              currentPrice.value = row.toString();
              calculateFutures();
            }
          }
        }
      }
    } catch (e) {
      print('Error fetching price: $e');
    } finally {
      isloadingPrice.value = false;
    }
  }

  // =========================
  // AUTO PRICE UPDATE
  // =========================

  void startPriceAutoUpdate() {
    getPrice();
    priceTimer = Timer.periodic(
      const Duration(seconds: 4),
      (timer) => getPrice(),
    );
  }

  @override
  void onClose() {
    priceTimer?.cancel();
    super.onClose();
  }

  // =========================
  // FUTURES CALCULATOR LOGIC
  // =========================

  void calculateFutures() {
    /*
     =========================
     1️⃣ ENTRY PRICE
     =========================
     */
    double usedEntryPrice;

    if (groupOption2.value == 'Market') {
      usedEntryPrice = double.tryParse(currentPrice.value) ?? 0;
    } else {
      usedEntryPrice = entryPrice.value;
    }

    if (usedEntryPrice <= 0 || initialMargin.value <= 0) {
      // Reset all values to 0 when inputs are invalid
      longPnl.value = 0.0;
      longRoi.value = 0.0;
      longLiqPrice.value = 0.0;
      isLongNegative.value = false;
      shortPnl.value = 0.0;
      shortRoi.value = 0.0;
      shortLiqPrice.value = 0.0;
      isShortNegative.value = false;
      return;
    }

    /*
     =========================
     2️⃣ POSITION SIZE
     =========================
     */
    final positionSize =
        (initialMargin.value * selectedLeverage.value) / usedEntryPrice;

    /*
     =========================
     3️⃣ LIQUIDATION PRICE (1x = 0)
     =========================
     */
    if (selectedLeverage.value == 1) {
      // 🔥 No liquidation at 1x leverage
      longLiqPrice.value = 0.0;
      shortLiqPrice.value = 0.0;
    } else {
      // Calculate max loss for leverage > 1
      double maxLoss;

      if (groupOption.value == 'Cross') {
        maxLoss = availableMargin.value > 0
            ? availableMargin.value
            : initialMargin.value;
      } else {
        maxLoss = initialMargin.value;
      }

      final lossPerUnit = maxLoss / positionSize;

      longLiqPrice.value = double.parse(
        (usedEntryPrice - lossPerUnit).toStringAsFixed(2),
      );
      shortLiqPrice.value = double.parse(
        (usedEntryPrice + lossPerUnit).toStringAsFixed(2),
      );
    }

    /*
     =========================
     4️⃣ LONG CALCULATION
     =========================
     Formula:
     - PnL (USDT) = (Exit Price - Entry Price) × Position Size
     - ROI (%) = (PnL / Initial Margin) × 100
     =========================
     */
    if (exitPrice.value > 0) {
      final lpnl = (exitPrice.value - usedEntryPrice) * positionSize;

      longPnl.value = double.parse(lpnl.toStringAsFixed(2));

      // ROI = Return on Investment as percentage
      longRoi.value = double.parse(
        ((lpnl / initialMargin.value) * 100).toStringAsFixed(2),
      );

      isLongNegative.value = lpnl < 0;
    } else {
      longPnl.value = 0.0;
      longRoi.value = 0.0;
      isLongNegative.value = false;
    }

    /*
     =========================
     5️⃣ SHORT CALCULATION
     =========================
     Formula:
     - PnL (USDT) = (Entry Price - Exit Price) × Position Size
     - ROI (%) = (PnL / Initial Margin) × 100
     =========================
     */
    if (exitPrice.value > 0) {
      final spnl = (usedEntryPrice - exitPrice.value) * positionSize;

      shortPnl.value = double.parse(spnl.toStringAsFixed(2));

      // ROI = Return on Investment as percentage
      shortRoi.value = double.parse(
        ((spnl / initialMargin.value) * 100).toStringAsFixed(2),
      );

      isShortNegative.value = spnl < 0;
    } else {
      shortPnl.value = 0.0;
      shortRoi.value = 0.0;
      isShortNegative.value = false;
    }
  }

  // =========================
  // HELPER METHOD TO RESET CALCULATIONS
  // =========================

  void resetCalculations() {
    initialMargin.value = 0.0;
    availableMargin.value = 0.0;
    entryPrice.value = 0.0;
    exitPrice.value = 0.0;
    selectedLeverage.value = 1;

    longPnl.value = 0.0;
    longRoi.value = 0.0;
    longLiqPrice.value = 0.0;
    shortPnl.value = 0.0;
    shortRoi.value = 0.0;
    shortLiqPrice.value = 0.0;
  }
}
