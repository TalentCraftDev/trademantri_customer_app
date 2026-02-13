import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:multiple_stream_builder/multiple_stream_builder.dart';
import 'package:trapp/src/ApiDataProviders/index.dart';
import 'package:trapp/src/models/index.dart';

import 'index.dart';

class ProductItemDetailPage extends StatelessWidget {
  final StoreModel? storeModel;
  final String? type;
  final ProductModel? productModel;
  final ServiceModel? serviceModel;
  final String? storeId;
  final String? itemId;
  final bool isForCart;

  ProductItemDetailPage({
    this.storeModel,
    this.productModel,
    this.serviceModel,
    this.storeId,
    this.itemId,
    @required this.type,
    this.isForCart = false,
  });

  @override
  Widget build(BuildContext context) {
    if (productModel == null && serviceModel == null && itemId != null && storeModel == null && storeId != null) {
      Stream<dynamic> storeStream = Stream.fromFuture(StoreApiProvider.getStoreData(id: storeId));
      Stream<dynamic> itemStream;
      if (type == "products") {
        itemStream = Stream.fromFuture(ProductApiProvider.getProduct(id: itemId));
      } else {
        itemStream = Stream.fromFuture(ServiceApiProvider.getService(id: itemId));
      }

      return StreamBuilder2<dynamic, dynamic>(
        streams: StreamTuple2(storeStream, itemStream),
        builder: (context, snapshots) {
          if (!snapshots.snapshot1.hasData || !snapshots.snapshot2.hasData) {
            return Scaffold(body: Center(child: CupertinoActivityIndicator()));
          }
          if (type == "products") {
            return ProductDetailView(
              storeModel: StoreModel.fromJson(snapshots.snapshot1.data["data"]),
              productModel: ProductModel.fromJson(snapshots.snapshot2.data["data"]),
              type: type,
              isForCart: isForCart,
            );
          } else {
            return ServiceDetailView(
              storeModel: StoreModel.fromJson(snapshots.snapshot1.data["data"]),
              serviceModel: ServiceModel.fromJson(snapshots.snapshot2.data["data"]),
              type: type,
              isForCart: isForCart,
            );
          }
        },
      );
    } else {
      if (type == "products") {
        return ProductDetailView(
          storeModel: storeModel,
          productModel: productModel,
          type: type,
          isForCart: isForCart,
        );
      } else {
        return ServiceDetailView(
          storeModel: storeModel,
          serviceModel: serviceModel,
          type: type,
          isForCart: isForCart,
        );
      }
    }
  }
}
