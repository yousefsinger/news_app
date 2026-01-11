import 'package:flutter/material.dart';
import 'package:news_appp/di/di_injectable.dart';
import 'package:news_appp/models/category_model.dart';
import 'package:news_appp/ui/home/category/categort_details_view_model.dart';
import 'package:news_appp/ui/home/category/source_tap_wedgit.dart';
import 'package:provider/provider.dart';


class CategoryDetails extends StatefulWidget {
  // static const String routeName ='category_details';
  CategoryModel categoryModel;

  CategoryDetails({super.key, required this.categoryModel});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    viewModel.getSources(widget.categoryModel.id);
  }
  CategoryDetailsViewModel viewModel = getIt<CategoryDetailsViewModel>();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (context) => viewModel,
        child: Consumer<CategoryDetailsViewModel>(
            builder: (context, viewModel, child) {
              if(viewModel.errorMessage !=null){
                return Column(children: [
                  Text(viewModel.errorMessage!),
                ElevatedButton(
                    onPressed: () {
                    viewModel.getSources(widget.categoryModel.id);
                    },
                    child: Text('try again'))
              ],
            );
          }
          if (viewModel.sourcesList == null) {
           return const Center(
              child: CircularProgressIndicator(
                color: Colors.black,
              ),
            );
          }else{
            return SourceTapWedgit(sourcesList: viewModel.sourcesList!);
          }
        }));
  }
}