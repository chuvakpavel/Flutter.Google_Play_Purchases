import 'dart:async';
import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SubscriptionManager with ChangeNotifier {
  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  StreamSubscription<List<PurchaseDetails>>? _purchaseStreamSubscription;
  bool _isSubscribed = false;
  bool _hasLifetimeAccess = false;

  bool get isSubscribed => _isSubscribed || _hasLifetimeAccess;

  final Set<String> _subscriptionIds = {
    'standard_monthly',
    'premium_yearly',
  };

  final String _lifetimeAccessId = 'lifetime_access';

  SubscriptionManager() {
    _initInAppPurchase();
  }

  Future<void> _initInAppPurchase() async {
    final bool isAvailable = await _inAppPurchase.isAvailable();
    if (!isAvailable) {
      _isSubscribed = false;
      _hasLifetimeAccess = false;
      notifyListeners();
      return;
    }

    _purchaseStreamSubscription = _inAppPurchase.purchaseStream.listen(
          (purchaseDetailsList) {
        _listenToPurchaseUpdated(purchaseDetailsList);
      },
      onDone: () {
        _purchaseStreamSubscription?.cancel();
      },
      onError: (error) {
        print('In-app purchase error: $error');
        _isSubscribed = false;
        _hasLifetimeAccess = false;
        notifyListeners();
      },
    );
  }

  Future<void> checkSubscriptionStatus() async {
    await _inAppPurchase.restorePurchases();
    await _loadLocalSubscriptionStatus();
  }

  void _listenToPurchaseUpdated(List<PurchaseDetails> purchaseDetailsList) {
    for (var purchase in purchaseDetailsList) {
      if (purchase.pendingCompletePurchase) {
        _inAppPurchase.completePurchase(purchase);
      }

      if (_subscriptionIds.contains(purchase.productID)) {
        _setSubscriptionStatus(purchase.status == PurchaseStatus.purchased);
      } else if (purchase.productID == _lifetimeAccessId) {
        _setLifetimeAccessStatus(purchase.status == PurchaseStatus.purchased);
      }
    }
  }

  Future<void> _setSubscriptionStatus(bool status) async {
    _isSubscribed = status;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_subscribed', status);
    notifyListeners();
  }

  Future<void> _setLifetimeAccessStatus(bool status) async {
    _hasLifetimeAccess = status;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('has_lifetime_access', status);
    notifyListeners();
  }

  Future<void> _loadLocalSubscriptionStatus() async {
    final prefs = await SharedPreferences.getInstance();
    _isSubscribed = prefs.getBool('is_subscribed') ?? false;
    _hasLifetimeAccess = prefs.getBool('has_lifetime_access') ?? false;
    notifyListeners();
  }

  @override
  void dispose() {
    _purchaseStreamSubscription?.cancel();
    super.dispose();
  }
}