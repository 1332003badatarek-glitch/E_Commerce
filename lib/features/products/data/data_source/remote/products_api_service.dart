import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../../core/network/api_constants.dart';
import '../../models/product_details_response_model.dart';
import '../../models/products_response_model.dart';

part 'products_api_service.g.dart';

@RestApi()
abstract class ProductsApiService {
  factory ProductsApiService(Dio dio, {String? baseUrl}) = _ProductsApiService;

  @GET(ApiConstants.products)
  Future<ProductsResponseModel> getProducts(
    @Queries() Map<String, dynamic> queries,
  );

  @GET('${ApiConstants.products}/{id}')
  Future<ProductDetailsResponseModel> getProductDetails(
    @Path('id') String productId,
  );
}
