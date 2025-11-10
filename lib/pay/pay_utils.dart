import 'dart:async';
import 'dart:io';

import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:mika/bean/pay_order_data.dart';
import 'package:mika/net/api.dart';
import 'package:tobias/tobias.dart'; // 导入插件
import 'package:wechat_kit/wechat_kit_platform_interface.dart';

///支付工具类
class PayUtils {
  StreamSubscription<WechatResp>? _respSubs;
  Tobias? mTobias;

  ///微信支付
  payWithWx(
      PayOrderData orderData, Function(int code, String? msg)? callback) async {
    if (orderData.result == null) {
      callback?.call(-1, '获取订单失败');
      return;
    }
    final wxPayData = orderData.result!;
    // 注册微信应用
    await WechatKitPlatform.instance.registerApp(
      appId: wxPayData.appid,
      universalLink: "https://mika.meizhuangji.cn/mika/",
    );
    _respSubs?.cancel();
    _respSubs = WechatKitPlatform.instance.respStream().listen((data) {
      if (data is WechatPayResp) {
        callback?.call(data.errorCode, data.errorMsg);
      }
    }, onDone: () {
      _respSubs?.cancel();
    });
    // 检查微信是否已安装
    bool isWechatInstalled = await WechatKitPlatform.instance.isInstalled();
    if (!isWechatInstalled) {
      callback?.call(-1, '微信未安装');
      _respSubs?.cancel();
      return;
    }

    try {
      // 调用微信支付
      await WechatKitPlatform.instance.pay(
        appId: wxPayData.appid ?? '',
        partnerId: wxPayData.partnerid ?? '',
        prepayId: wxPayData.prepayid ?? '',
        package: wxPayData.package ?? '',
        nonceStr: wxPayData.noncestr ?? '',
        timeStamp: wxPayData.timestamp ?? '',
        sign: wxPayData.sign ?? '',
      );
    } catch (e) {
      callback?.call(-1, e.toString());
      _respSubs?.cancel();
      return;
    }
  }

  ///支付宝支付
  payWithZFB(
      PayOrderData orderData, Function(int code, String? msg)? callback) async {
    if (orderData.body?.isNotEmpty != true) {
      callback?.call(-1, '获取订单失败');
      return;
    }
    mTobias ??= Tobias();
// 检查支付宝是否安装
    bool isInstalled = await mTobias!.isAliPayInstalled;
    if (!isInstalled) {
      callback?.call(-1, '支付宝未安装');
      return;
    }

    String orderInfo = orderData.body!;

// 调用支付
    Map payResult = await mTobias!.pay(orderInfo);

// 处理支付结果
    if (payResult['resultStatus'] == '9000') {
      // 支付成功
      callback?.call(0, '支付成功');
    } else if (payResult['resultStatus'] == '6001') {
      // 用户取消支付
      callback?.call(-1, '取消支付');
    } else {
      // 支付失败
      callback?.call(-1, '支付失败');
    }
  }

  StreamSubscription<List<PurchaseDetails>>? _subscription;

  ///发起苹果支付
  payApple(String productId, String orderId,
      Function(int code, String? msg)? callback) async {
    final productDetails = await queryProductDetails({productId});
    final productDetail = productDetails?.first;
    if (productDetail == null) {
      callback?.call(-1, '获取商品详情失败');
      return;
    }
    final purchaseUpdated = InAppPurchase.instance.purchaseStream;
    _subscription?.cancel();

    ///如果冷启动监听有，那么取消其监听，防止重复处理
    _respSubsFirst?.cancel();
    _respSubsFirst = null;
    _subscription = purchaseUpdated?.listen((purchaseDetailsList) async {
      print("苹果支付 purchaseDetails ");
      for (PurchaseDetails purchaseDetails in purchaseDetailsList) {
        print("苹果支付 purchaseDetails :${purchaseDetails.status}");
        switch (purchaseDetails.status) {
          case PurchaseStatus.pending:
            // 购买正在处理中（例如，等待确认）
            break;
          case PurchaseStatus.purchased:
          case PurchaseStatus.restored:
            // 购买成功或恢复购买成功
            // !!!重要：必须进行收据验证!!!
            // 对于iOS，验证 purchaseDetails.verificationData.serverVerificationData
            // 对于Android，验证 purchaseDetails.verificationData.data 和 signature
            // 验证最好在你自己的服务器上进行，以确保安全:cite[8]。
            // 无论验证是否通过，都告知应用商店已完成处理（Android尤其重要）

            if (purchaseDetails.productID == productId &&
                purchaseDetails.purchaseID?.isNotEmpty == true) {
              try {
                // 验证成功
                final result = await Api.postWithBase((client) =>
                    client.appleSuccess(purchaseDetails.purchaseID!));
                if (result?.code == 200) {
                  // 告诉应用商店已完成处理
                  InAppPurchase.instance.completePurchase(purchaseDetails);
                  callback?.call(0, '支付成功');
                } else {
                  callback?.call(-1, '支付出错确认失败}');
                }
              } catch (e) {
                print(e);
                callback?.call(-1, '支付出错:${e.toString()}');
              }
            }
            break;
          case PurchaseStatus.error:
            // 购买过程中出现错误
            callback?.call(-1, '支付出错');
            break;
          case PurchaseStatus.canceled:
            // 用户取消了购买
            callback?.call(-1, '支付取消');
            break;
        }
      }
    }, onDone: () {
      _subscription?.cancel();

      print("苹果支付 ondone");
    }, onError: (error) {
      print("苹果支付 error：${error.toString()}");
      // handle error here.
    });

    final PurchaseParam purchaseParam = PurchaseParam(
        productDetails: productDetail, applicationUserName: orderId);
    // 根据商品类型选择购买方法
    // 对于消耗品（Consumable）
    try {
      final result = await InAppPurchase.instance
          .buyConsumable(purchaseParam: purchaseParam);
    } catch (e) {
      print(e);
      callback?.call(-1, '支付取消');
      print("苹果支付 buyConsumable :error :${e.toString()}");
    }
    // 或对于非消耗品（Non-Consumable）和订阅（Subscription）
    // await _iap.buyNonConsumable(purchaseParam: purchaseParam);
  }

  ///查询商品详情
  Future<List<ProductDetails>?> queryProductDetails(
      Set<String> productIds) async {
    ProductDetailsResponse response =
        await InAppPurchase.instance.queryProductDetails(productIds);
    if (response.notFoundIDs.isNotEmpty) {
      return null;
    }
    List<ProductDetails> products = response.productDetails;
    // 现在你可以在UI中显示这些商品信息（标题、描述、价格等）
    return products;
  }

  ///确认订单是否成功
  Future<bool> confirmOrder(String orderID) async {
    int count = 0;
    while (true) {
      try {
        final result = await Api.post((client) => client.orderStatus(orderID));
        if (result?.status == 1) {
          return true;
        }
      } catch (e) {
        print(e);
      }
      count++;
      if (count > 10) {
        return false;
      }
      await Future.delayed(const Duration(seconds: 3));
    }
  }

  void dispose() {
    _respSubs?.cancel();
    _subscription?.cancel();
  }

  static StreamSubscription<List<PurchaseDetails>>? _respSubsFirst;

  ///处理苹果账户恢复购买
  static handleAppPayPurchase() async {
    if (!Platform.isIOS) {
      return;
    }
    _respSubsFirst = InAppPurchase.instance.purchaseStream?.listen(
        (purchaseDetailsList) async {
      for (PurchaseDetails purchaseDetails in purchaseDetailsList) {
        switch (purchaseDetails.status) {
          case PurchaseStatus.pending:
            // 购买正在处理中（例如，等待确认）
            break;
          case PurchaseStatus.purchased:
          case PurchaseStatus.restored:
            // 购买成功或恢复购买成功
            // !!!重要：必须进行收据验证!!!
            // 对于iOS，验证 purchaseDetails.verificationData.serverVerificationData
            // 对于Android，验证 purchaseDetails.verificationData.data 和 signature
            // 验证最好在你自己的服务器上进行，以确保安全:cite[8]。
            // 无论验证是否通过，都告知应用商店已完成处理（Android尤其重要）

            if (purchaseDetails.purchaseID?.isNotEmpty == true) {
              try {
                // 验证成功
                final result = await Api.postWithBase((client) =>
                    client.appleSuccess(purchaseDetails.purchaseID!));
                if (result?.code == 200) {
                  // 告诉应用商店已完成处理
                  InAppPurchase.instance.completePurchase(purchaseDetails);
                }
              } catch (e) {
                print(e);
              }
            }
            break;
          case PurchaseStatus.error:
            // 购买过程中出现错误
            break;
          case PurchaseStatus.canceled:
            // 用户取消了购买
            break;
        }
      }
      _respSubsFirst?.cancel();
      _respSubsFirst = null;
    }, onDone: () {
      _respSubsFirst?.cancel();
      _respSubsFirst = null;
    }, onError: (error) {
      // handle error here.
    });
  }
}
