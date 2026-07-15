import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled4/features/navigationBar/home/products/product_cubit.dart';
import 'package:untitled4/helpers/app_colors.dart';
class Products extends StatefulWidget {
  const Products({super.key});

  @override
  State<Products> createState() => _ProductsState();
}

class _ProductsState extends State<Products> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading) {
          return Center(child: CircularProgressIndicator());
        }
        if (state is HomeFailure) {
          return Center(child: Text(state.message));
        }
        if (state is HomeSuccess) {
          return SizedBox(
            height: 190,
            child: GridView.builder(
              itemCount: state.products.length,
              scrollDirection: Axis.horizontal,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
              ),
              itemBuilder: (context, index) => GestureDetector(
                onTap: () {},
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      child: Container(margin: EdgeInsets.symmetric(horizontal: 0),
                        color: AppColors.fillFormField,
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [Image.network(
                            state.products[index].images.first,height: 150,
                          ),
                            Text(state.products[index].title, maxLines: 1),
                            Text("\$ ${state.products[index].price}",style: TextStyle(color: AppColors.primaryColor),),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
        return SizedBox();
      },
    );
  }
}
